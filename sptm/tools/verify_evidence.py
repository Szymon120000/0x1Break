#!/usr/bin/env python3
"""Independent static verifier for the D84AP SPTM evidence bundle.

This tool does not call the evidence generator. It re-parses the read-only
D84AP SPTM/SmartIO/DeviceTree images and parent kernelcaches with the low-level
tools, re-derives the raw facts, and compares every generated evidence file
against the independently recomputed values. It also re-runs both the GAPF
patchdiff and the layout-aware SmartIO semantic diff.

Scope: static analysis only. No live device, kernel R/W, KASLR slide, or
runtime value is used or asserted.
"""
from __future__ import annotations

import hashlib
import json
import os
import re
import struct
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
ROOT = TOOLS.parent
sys.path.insert(0, str(TOOLS))
os.chdir(ROOT)

from dtparse import DeviceTree  # noqa: E402
from kdisasm import find_llvm_objdump  # noqa: E402
from macho import MachO, load_symbols  # noqa: E402
from patchdiff import run_diff  # noqa: E402
from smartio_semantic import (  # noqa: E402
    PSEUDO_TEXT_SYMBOLS,
    parse_symtab,
    semantic_diff,
    text_function_groups,
)

LLVM_OBJDUMP = (
    str(Path.home() / ".local/share/swiftly/toolchains/6.4.1/usr/bin/llvm-objdump")
)
LLVM = find_llvm_objdump(LLVM_OBJDUMP)

TARGET = {
    "device": "iPhone 15 Pro Max",
    "apple_model": "iPhone16,2",
    "board": "D84AP",
    "soc": "A17 Pro (H15.h)",
    "ios": "27.0.1 (24A446)",
    "sptm_version": "820.0.22",
    "appleave2_version": "913.43.1",
    "mte": False,
}
SCOPE = {
    "static_analysis_only": True,
    "live_device_validation": False,
    "kernel_rw_primitive_available": False,
    "kaslr_leak_available": False,
    "runtime_values": "unknown; see docs/fill.md",
    "no_runtime_value_is_asserted": True,
}
V_OLD = "27.0.1"
V_NEW = "27.2.1"

SPTM_A = "inputs/d84ap/v2701/sptm.t8122.release.bin"
SPTM_B = "inputs/d84ap/v2721/sptm.t8122.release.bin"
SMARTIO_A = "inputs/d84ap/v2701/SmartIOFirmware_ASCv6.bin"
SMARTIO_B = "inputs/d84ap/v2721/SmartIOFirmware_ASCv6.bin"
DT_A = "inputs/d84ap/v2701/DeviceTree.d84ap.bin"
DT_B = "inputs/d84ap/v2721/DeviceTree.d84ap.bin"
KC_A = "../inputs/27.0.1_24A446.kernelcache.decoded"
KC_B = "../inputs/27.2_24B119.kernelcache.decoded"
KCSYM_A = "../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json"
KCSYM_B = "../inputs/27.2_24B119.kernelcache.decoded.symbols.json"

SPTM_BASE = 0xFFFFFFF027004000
DESC_BASE = 0xFFFFFFF0270913A0

EXPECTED_OUTPUTS = [
    ".work/smartio_trace.json",
    ".work/smartio_trace.md",
    "evidence/devicetree.json",
    "evidence/patchdiff_disable_2701_vs_2721.json",
    "evidence/patchdiff_enable_2701_vs_2721.json",
    "evidence/smartio_dma.json",
    "evidence/smartio_firmware.json",
    "evidence/sptm_gapf.json",
    "evidence/sptm_violation.json",
]
EXPECTED_EVIDENCE = ["manifest.json"] + [
    p.split("/", 1)[1] for p in EXPECTED_OUTPUTS if p.startswith("evidence/")
]

# name, relative path, exact size, exact sha256, uuid (or None)
INPUT_SPECS = [
    ("sptm_2701", SPTM_A, 1212448,
     "057ebf185f43c6eee453f868cee4791a1ae2076497d1bc4bf73c0f837ca0e839",
     "ECD42FC1-59A0-3594-ABD1-9755A0A5D2DA"),
    ("sptm_2721", SPTM_B, 1212448,
     "d96bd1c8f454235051b9cca7802f6415c1838febe460a68f190888f029c7af55",
     "1A61BD1C-B182-305B-AF5B-7BF1DF6A584C"),
    ("smartio_2701", SMARTIO_A, 1140592,
     "3ae134fd6465d40bb2fe67a41fec22a13a6dd1ad7b4d692f9418762cc6e66a39",
     "B45CBA9A-0ABA-3339-88EC-9C01E59C7976"),
    ("smartio_2721", SMARTIO_B, 1140592,
     "a89c6534ba5509e41368b342404ad8d1f2203dab932fe20e7dbaac9ea4c7585f",
     "9556A6F5-789E-370C-B507-2787255C8D39"),
    ("devicetree_2701", DT_A, 293568,
     "684df728dd257c2e9a11c422277b1066c26b066b89aa8e539b06abcd5d17168b", None),
    ("devicetree_2721", DT_B, 293528,
     "567a4398cb92946f5597b998926ceb5d42afd459acebb7d588c1aa4fca2999d4", None),
    ("kernelcache_2701", KC_A, 73023488,
     "71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243",
     "4060C064-49CF-CA7A-653B-8AE3B2524400"),
    ("kernelcache_2721", KC_B, 73351168,
     "81d0d980adc3d05bbcfb013f2d2e676ef0ceea1974f664dc4f9d59c6dc01a254",
     "527E5CB5-555D-8E6C-5355-296208968DE6"),
    ("kernelcache_symbols_2701", KCSYM_A, 3217920,
     "528c5033e32a5da68220a8e7968e8950deaf48f4fdccbe7b1181d99491a27f51", None),
    ("kernelcache_symbols_2721", KCSYM_B, 3253081,
     "33080df8c65d5381c434e989b5b5153e677ddfbec79614db3553143d80147fb5", None),
]

CHECK_COUNT = 0
FORBIDDEN = ("/home/", "/tmp/", "nottelling", "/Users/", "/private/", "/var/", "/opt/")


def check(cond: bool, msg: str) -> None:
    global CHECK_COUNT
    if not cond:
        raise AssertionError(msg)
    CHECK_COUNT += 1


def eq(got, exp, msg: str) -> None:
    global CHECK_COUNT
    if got != exp:
        raise AssertionError(f"{msg}\n  got: {got!r}\n  exp: {exp!r}")
    CHECK_COUNT += 1


def hx(value: int) -> str:
    return f"{value:#x}"


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def load_json(rel: str):
    return json.loads((ROOT / rel).read_text(encoding="utf-8"))


def scan_forbidden(rel: str, text: str) -> None:
    for token in FORBIDDEN:
        check(token not in text, f"{rel}: forbidden absolute-path token {token!r}")
    check("\r" not in text, f"{rel}: CR character present")


def check_relative_path(rel: str, what: str) -> None:
    check(isinstance(rel, str) and bool(rel), f"{what}: empty path")
    check(not rel.startswith("/"), f"{what}: absolute path {rel!r}")
    check(not re.match(r"^[A-Za-z]:", rel), f"{what}: drive path {rel!r}")
    check("\\" not in rel, f"{what}: backslash path {rel!r}")
    for token in FORBIDDEN:
        check(token not in rel, f"{what}: forbidden path token in {rel!r}")


def verify_manifest() -> dict:
    manifest_rel = "evidence/manifest.json"
    raw = (ROOT / manifest_rel).read_text(encoding="utf-8")
    manifest = json.loads(raw)
    eq(raw, json.dumps(manifest, indent=2, sort_keys=True, ensure_ascii=True) + "\n",
       f"{manifest_rel}: not canonical sorted pretty JSON")
    scan_forbidden(manifest_rel, raw)
    eq(manifest["schema"], "sptm.evidence_manifest.v1", "manifest schema")
    eq(manifest["generator"], "tools/gen_evidence.py", "manifest generator")
    eq(manifest["verifier"], "tools/verify_evidence.py", "manifest verifier")
    eq(manifest["target"], TARGET, "manifest target")
    eq(manifest["scope"], SCOPE, "manifest scope")
    eq(manifest["output_count"], len(EXPECTED_OUTPUTS), "manifest output_count")

    inputs = manifest["inputs"]
    eq([r.get("name") for r in inputs], [s[0] for s in INPUT_SPECS],
       "manifest input names/order")
    for rec, (name, rel, size, exp_sha, exp_uuid) in zip(inputs, INPUT_SPECS):
        eq(rec.get("name"), name, f"input {name} name")
        eq(rec.get("path"), rel, f"input {name} path")
        check_relative_path(rel, f"input {name} path")
        eq(rec.get("sha256"), exp_sha, f"input {name} sha256 field")
        eq(rec.get("size"), size, f"input {name} size field")
        data = (ROOT / rel).read_bytes()
        eq(len(data), size, f"input {name} actual size")
        eq(sha256(data), exp_sha, f"input {name} actual sha256")
        if name.startswith("devicetree_"):
            eq(rec.get("format"), "apple-devicetree-payload", f"{name} format")
            check("uuid" not in rec, f"{name}: unexpected uuid")
        elif name.startswith("kernelcache_symbols_"):
            eq(rec.get("format"), "flat-json-symbol-map", f"{name} format")
            check("uuid" not in rec, f"{name}: unexpected uuid")
        else:
            m = MachO(ROOT / rel)
            eq(rec.get("uuid"), exp_uuid, f"input {name} uuid field")
            eq(m.uuid, exp_uuid, f"input {name} actual uuid")
            eq(m.sha256, exp_sha, f"input {name} MachO sha256")

    outputs = manifest["outputs"]
    eq([r.get("path") for r in outputs], sorted(EXPECTED_OUTPUTS),
       "manifest output path list")
    check("evidence/manifest.json" not in [r.get("path") for r in outputs],
          "manifest must exclude itself from outputs")
    for rec in outputs:
        rel = rec["path"]
        check_relative_path(rel, f"output {rel}")
        data = (ROOT / rel).read_bytes()
        eq(rec.get("sha256"), sha256(data), f"manifest sha256 for {rel}")
        eq(rec.get("size"), len(data), f"manifest size for {rel}")

    eq(sorted(p.name for p in (ROOT / "evidence").iterdir()),
       sorted(EXPECTED_EVIDENCE), "evidence directory file set")
    check(isinstance(manifest.get("notes"), list) and manifest["notes"],
          "manifest notes present")
    return manifest


def check_json_files() -> None:
    json_files = ["evidence/manifest.json"] + [
        p for p in EXPECTED_OUTPUTS if p.endswith(".json")
    ]
    for rel in json_files:
        raw = (ROOT / rel).read_text(encoding="utf-8")
        obj = json.loads(raw)
        eq(raw, json.dumps(obj, indent=2, sort_keys=True, ensure_ascii=True) + "\n",
           f"{rel}: not canonical sorted pretty JSON")
        scan_forbidden(rel, raw)
        # No generation timestamps or wall-clock fields.
        def walk_keys(node):
            if isinstance(node, dict):
                for k, v in node.items():
                    kl = str(k).lower()
                    check("timestamp" not in kl and kl not in ("generated_at", "created_at"),
                          f"{rel}: timestamp-like key {k!r}")
                    walk_keys(v)
            elif isinstance(node, list):
                for item in node:
                    walk_keys(item)
        walk_keys(obj)
    md_rel = ".work/smartio_trace.md"
    md = (ROOT / md_rel).read_text(encoding="utf-8")
    scan_forbidden(md_rel, md)
    check("\r" not in md and md.endswith("\n"), f"{md_rel}: newline/CR issue")


# ---------------------------------------------------------------------------
# DeviceTree evidence


DT_TARGET_PATHS = [
    "/device-tree",
    "/device-tree/baseband",
    "/device-tree/product",
    "/device-tree/arm-io/sio",
    "/device-tree/arm-io/sio/iop-sio-nub",
    "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
    "/device-tree/arm-io/dart-sio",
    "/device-tree/arm-io/dart-sio/mapper-sio",
    "/device-tree/arm-io/dart-sio/mapper-aes",
    "/device-tree/arm-io/dart-sio/mapper-admac",
    "/device-tree/arm-io/admac-sio",
    "/device-tree/arm-io/sgx",
]
DT_COUNTS = {
    V_OLD: {
        "/device-tree": (23, 24), "/device-tree/product": (99, 6),
        "/device-tree/arm-io/sio": (16, 1),
        "/device-tree/arm-io/sio/iop-sio-nub": (6, 1),
        "/device-tree/arm-io/sio/iop-sio-nub/sio-dma": (4, 0),
        "/device-tree/arm-io/dart-sio": (16, 3),
        "/device-tree/arm-io/dart-sio/mapper-sio": (6, 0),
        "/device-tree/arm-io/dart-sio/mapper-aes": (6, 0),
        "/device-tree/arm-io/dart-sio/mapper-admac": (6, 0),
        "/device-tree/arm-io/admac-sio": (17, 0),
        "/device-tree/arm-io/sgx": (65, 0),
    },
    V_NEW: {
        "/device-tree": (23, 24), "/device-tree/product": (98, 6),
        "/device-tree/arm-io/sio": (16, 1),
        "/device-tree/arm-io/sio/iop-sio-nub": (6, 1),
        "/device-tree/arm-io/sio/iop-sio-nub/sio-dma": (4, 0),
        "/device-tree/arm-io/dart-sio": (16, 3),
        "/device-tree/arm-io/dart-sio/mapper-sio": (6, 0),
        "/device-tree/arm-io/dart-sio/mapper-aes": (6, 0),
        "/device-tree/arm-io/dart-sio/mapper-admac": (6, 0),
        "/device-tree/arm-io/admac-sio": (17, 0),
        "/device-tree/arm-io/sgx": (65, 0),
    },
}
DT_PHANDLES = {
    "/device-tree/arm-io/sio": 0x67,
    "/device-tree/arm-io/sio/iop-sio-nub": 0x68,
    "/device-tree/arm-io/sio/iop-sio-nub/sio-dma": 0x69,
    "/device-tree/arm-io/dart-sio": 0x6A,
    "/device-tree/arm-io/dart-sio/mapper-sio": 0x6B,
    "/device-tree/arm-io/dart-sio/mapper-aes": 0x6C,
    "/device-tree/arm-io/dart-sio/mapper-admac": 0x6D,
    "/device-tree/arm-io/admac-sio": 0xEF,
}
GMMU_KEYS = [
    "issue-gmmu-tlbis-at-retype",
    "verify-gmmu-tlbis-at-sync",
    "gmmu-tlbi-verification-reg",
    "gmmu-tlbi-verification-bit",
]


def dt_prop_rec(p) -> dict:
    return {
        "length": p.length,
        "is_string": bool(p.is_string),
        "raw_len_field": hx(p.raw_len_field),
        "value_hex": p.value.hex(),
    }


def dt_cstr(p) -> str:
    return p.value.split(b"\0", 1)[0].decode("latin1")


def verify_devicetree() -> None:
    ev = load_json("evidence/devicetree.json")
    eq(ev["schema"], "sptm.devicetree.v1", "devicetree schema")
    eq(ev["target"], TARGET, "devicetree target")
    eq(ev["scope"], SCOPE, "devicetree scope")
    eq(sorted(ev["versions"]), [V_OLD, V_NEW], "devicetree versions")
    walks = {}
    by_paths = {}
    for ver, rel in [(V_OLD, DT_A), (V_NEW, DT_B)]:
        dt = DeviceTree(ROOT / rel)
        nodes = list(dt.walk())
        walks[ver] = nodes
        by_path = dict(nodes)
        by_paths[ver] = by_path
        eq(len(nodes), 379, f"{ver} DT node count")
        prop_count = sum(len(n.props) for _, n in nodes)
        str_count = sum(1 for _, n in nodes for p in n.props if p.is_string)
        raw_sum = sum(p.raw_len_field for _, n in nodes for p in n.props)
        eq(prop_count, 4703 if ver == V_OLD else 4702, f"{ver} DT property count")
        eq(str_count, 95, f"{ver} DT string-flagged count")
        eq(hx(raw_sum), "0x2f8001d2a6" if ver == V_OLD else "0x2f8001d2a2",
           f"{ver} DT raw length sum")

        target_nodes = {}
        for path in DT_TARGET_PATHS:
            check(path in by_path, f"{ver} missing DT path {path}")
            node = by_path[path]
            if path in DT_COUNTS[ver]:
                eq((node.nprops, node.nchildren), DT_COUNTS[ver][path],
                   f"{ver} {path} counts")
            target_nodes[path] = {
                "offset": hx(node.offset),
                "nprops": node.nprops,
                "nchildren": node.nchildren,
                "properties": {p.name: dt_prop_rec(p) for p in node.props},
            }
        no_string_paths = {
            "/device-tree/arm-io/sio",
            "/device-tree/arm-io/sio/iop-sio-nub",
            "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
            "/device-tree/arm-io/dart-sio",
            "/device-tree/arm-io/dart-sio/mapper-sio",
            "/device-tree/arm-io/dart-sio/mapper-aes",
            "/device-tree/arm-io/dart-sio/mapper-admac",
            "/device-tree/arm-io/admac-sio",
            "/device-tree/arm-io/sgx",
        }
        for path in no_string_paths:
            check(not any(p.is_string for p in by_path[path].props),
                  f"{ver} {path}: unexpected string-flagged property")

        gmmu = {}
        for key in GMMU_KEYS:
            hits = []
            for path, node in nodes:
                for p in node.props:
                    if p.name == key:
                        hits.append({"path": path, **dt_prop_rec(p)})
            hits.sort(key=lambda item: item["path"])
            gmmu[key] = hits
        eq([h["path"] for h in gmmu["issue-gmmu-tlbis-at-retype"]],
           ["/device-tree/arm-io/sgx"], f"{ver} issue-gmmu locations")
        eq(gmmu["issue-gmmu-tlbis-at-retype"][0]["value_hex"], "01000000",
           f"{ver} issue-gmmu value")
        for key in ("verify-gmmu-tlbis-at-sync", "gmmu-tlbi-verification-reg",
                    "gmmu-tlbi-verification-bit"):
            eq(gmmu[key], [], f"{ver} {key} must be absent")
        for key in GMMU_KEYS:
            eq(ev["versions"][ver]["gmmu_properties"][key], gmmu[key],
               f"{ver} gmmu_properties {key}")

        by_phandle = {}
        for path, node in nodes:
            p = node.prop_map().get("AAPL,phandle")
            if p is not None and p.length == 4:
                val = p.as_u32()
                check(val not in by_phandle, f"{ver} duplicate phandle {val:#x}")
                by_phandle[val] = path
        for path, exp_ph in DT_PHANDLES.items():
            eq(by_phandle.get(exp_ph), path, f"{ver} phandle {exp_ph:#x}")
        resolutions = []
        for path in ["/device-tree/arm-io/sio", "/device-tree/arm-io/admac-sio"]:
            p = by_path[path].prop_map()["iommu-parent"]
            parent_ph = p.as_u32()
            resolutions.append({
                "node": path,
                "property": "iommu-parent",
                "value_hex": p.value.hex(),
                "phandle": hx(parent_ph),
                "resolved_node": by_phandle.get(parent_ph),
            })
        eq(resolutions[0]["resolved_node"],
           "/device-tree/arm-io/dart-sio/mapper-sio",
           f"{ver} sio iommu-parent resolution")
        eq(resolutions[1]["resolved_node"],
           "/device-tree/arm-io/dart-sio/mapper-admac",
           f"{ver} admac-sio iommu-parent resolution")

        root_props = by_path["/device-tree"].prop_map()
        prod_props = by_path["/device-tree/product"].prop_map()
        identity = {
            "root.target-type": dt_cstr(root_props["target-type"]),
            "root.target-sub-type": dt_cstr(root_props["target-sub-type"]),
            "root.compatible": dt_cstr(root_props["compatible"]),
            "root.model": dt_cstr(root_props["model"]),
            "product.unique-model": dt_cstr(prod_props["unique-model"]),
            "product.product-description": dt_cstr(prod_props["product-description"]),
            "product.product-name": dt_cstr(prod_props["product-name"]),
            "product.sub-product-type": dt_cstr(prod_props["sub-product-type"]),
            "product.fdr-product-type": dt_cstr(prod_props["fdr-product-type"]),
        }
        eq(identity, {
            "root.target-type": "D84",
            "root.target-sub-type": "D84AP",
            "root.compatible": "D84AP",
            "root.model": "iPhone16,2",
            "product.unique-model": "D84AP",
            "product.product-description": "iPhone 15 Pro Max",
            "product.product-name": "iPhone 15 Pro Max",
            "product.sub-product-type": "iPhone16,2",
            "product.fdr-product-type": "iPhone16,2",
        }, f"{ver} DT identity")

        verdict = {
            "path": rel,
            "sha256": sha256(dt.data),
            "size": len(dt.data),
            "node_count": len(nodes),
            "property_count": prop_count,
            "string_flagged_property_count": str_count,
            "raw_length_field_sum": hx(raw_sum),
            "identity": identity,
            "nodes": target_nodes,
            "gmmu_properties": gmmu,
            "selected_phandles": {
                hx(v): k for k, v in sorted(DT_PHANDLES.items(), key=lambda kv: kv[1])
            },
            "iommu_parent_resolution": resolutions,
        }
        eq(ev["versions"][ver], verdict, f"{ver} devicetree version record")

    paths_a = [p for p, _ in walks[V_OLD]]
    paths_b = [p for p, _ in walks[V_NEW]]
    eq(paths_a, paths_b, "DT node path lists")
    diffs = []
    for path in paths_a:
        pm_a = by_paths[V_OLD][path].prop_map()
        pm_b = by_paths[V_NEW][path].prop_map()
        for name in sorted(set(pm_a) | set(pm_b)):
            pa, pb = pm_a.get(name), pm_b.get(name)
            if pa is None:
                diffs.append({"path": path, "name": name, "kind": "b_only",
                              "b": dt_prop_rec(pb)})
            elif pb is None:
                diffs.append({"path": path, "name": name, "kind": "a_only",
                              "a": dt_prop_rec(pa)})
            elif (pa.value != pb.value or pa.raw_len_field != pb.raw_len_field
                  or pa.is_string != pb.is_string):
                diffs.append({"path": path, "name": name, "kind": "changed",
                              "a": dt_prop_rec(pa), "b": dt_prop_rec(pb)})
    eq(sorted((d["path"], d["name"], d["kind"]) for d in diffs), sorted([
        ("/device-tree", "time-stamp", "changed"),
        ("/device-tree", "device-tree-tag", "changed"),
        ("/device-tree/baseband", "imeisv", "changed"),
        ("/device-tree/product", "has-virtualization", "a_only"),
    ]), "DT property diff key set")
    eq(ev["property_differences"], diffs, "DT property_differences list")
    eq(ev["property_difference_count"], 4, "DT property difference count")
    notes = " ".join(ev.get("notes", []))
    check("static" in notes.lower() and "does not prove runtime registration" in notes,
          "DT notes must state static-only topology caveat")


# ---------------------------------------------------------------------------
# SPTM GAPF layout / anchors


GAPF_ANCHORS = {
    V_OLD: {
        "enable": (0xFFFFFFF0270C5D34, 0xFFFFFFF0270C7334, 1408,
                   "7f2303d5", "31b50094", "a1ba0094", "7f2303d5"),
        "disable": (0xFFFFFFF0270C7620, 0xFFFFFFF0270C80C4, 681,
                    "7f2303d5", "cdb10094", "66b40094", "7f2303d5"),
    },
    V_NEW: {
        "enable": (0xFFFFFFF0270C68F8, 0xFFFFFFF0270C8078, 1504,
                   "7f2303d5", "4eb60094", "1ebc0094", "7f2303d5"),
        "disable": (0xFFFFFFF0270C8364, 0xFFFFFFF0270C8FC4, 792,
                    "7f2303d5", "7bb20094", "83b50094", "7f2303d5"),
    },
}
GAPF_CRITICAL = {
    V_OLD: {
        0xFFFFFFF0270C5D7C: "08f83ed5",  # enable: mrs S3_6_C15_C8_0
        0xFFFFFFF0270C5D80: "e8a200b4",  # enable: cbz
        0xFFFFFFF0270C5D84: "28fb3ed5",  # enable: mrs S3_6_C15_C11_1
        0xFFFFFFF0270C5DA0: "68de2f91",  # enable: add x8,x19,#0xbf7
        0xFFFFFFF0270C5DA4: "097dea08",  # enable: casab state lock
        0xFFFFFFF0270C5DA8: "5f010071",  # enable: cmp w10,#0
        0xFFFFFFF0270C5DAC: "a1a90054",  # enable: b.ne
        0xFFFFFFF0270C6024: "08a54d39",  # enable: ldrb [x8,#0x369] global gate
        0xFFFFFFF0270C6028: "28070036",  # enable: tbz global gate
        0xFFFFFFF0270C602C: "68427039",  # enable: ldrb [x19,#0xc10] state gate
        0xFFFFFFF0270C6030: "88010036",  # enable: tbz state gate
        0xFFFFFFF0270C6038: "08c141f9",  # enable: ldr x8,[x8,#0x380]
        0xFFFFFFF0270C603C: "695a7039",  # enable: ldrb map index
        0xFFFFFFF0270C6040: "0911098b",  # enable: add x9,x8,x9,lsl#4 stride 0x10
        0xFFFFFFF0270C6044: "281d4079",  # enable: ldrh active +0xe
        0xFFFFFFF0270C6048: "0a050011",  # enable: add w10,w8,#1 (old+1)
        0xFFFFFFF0270C604C: "2a1d0079",  # enable: strh active+1 before max check
        0xFFFFFFF0270C6050: "29194079",  # enable: ldrh max +0xc
        0xFFFFFFF0270C6054: "3f212a6b",  # enable: cmp max,active+1
        0xFFFFFFF0270C6058: "638c0054",  # enable: b.lo
        0xFFFFFFF0270C605C: "c8050035",  # enable: cbnz
        0xFFFFFFF0270C7B7C: "08a54d39",  # disable: global gate
        0xFFFFFFF0270C7B84: "68427039",  # disable: state gate
        0xFFFFFFF0270C7B90: "08c141f9",  # disable: map ptr
        0xFFFFFFF0270C7B98: "0811098b",  # disable: stride 0x10
        0xFFFFFFF0270C7B9C: "091d4079",  # disable: ldrh active
        0xFFFFFFF0270C7BA0: "29050051",  # disable: sub w9,w9,#1
        0xFFFFFFF0270C7BA4: "091d0079",  # disable: strh
        0xFFFFFFF0270C7BA8: "3f3d0072",  # disable: tst w9,#0xffff
        0xFFFFFFF0270C7BAC: "41daff54",  # disable: b.ne
    },
    V_NEW: {
        0xFFFFFFF0270C6940: "08f83ed5",  # enable: mrs
        0xFFFFFFF0270C6944: "a8a900b4",  # enable: cbz
        0xFFFFFFF0270C6948: "28fb3ed5",  # enable: mrs
        0xFFFFFFF0270C6BE8: "08a54d39",  # enable: ldrb global gate
        0xFFFFFFF0270C6BEC: "c8060036",  # enable: tbz global gate
        0xFFFFFFF0270C6BF0: "68427039",  # enable: ldrb state gate
        0xFFFFFFF0270C6BF4: "48220036",  # enable: tbz state gate
        0xFFFFFFF0270C6BF8: "08f83ed5",  # enable: mrs
        0xFFFFFFF0270C6BFC: "286500b4",  # enable: cbz
        0xFFFFFFF0270C6C20: "4ac141f9",  # enable: map ptr
        0xFFFFFFF0270C6C24: "6b5a7039",  # enable: map index
        0xFFFFFFF0270C6C28: "6b050b8b",  # enable: index*3
        0xFFFFFFF0270C6C2C: "4a0d0b8b",  # enable: stride 0x18
        0xFFFFFFF0270C6C30: "4a410091",  # enable: add entry lock +0x10
        0xFFFFFFF0270C6C34: "487de908",  # enable: casab entry lock
        0xFFFFFFF0270C6C38: "3f010071",  # enable: cmp
        0xFFFFFFF0270C6C3C: "419e0054",  # enable: b.ne
        0xFFFFFFF0270C6C40: "68427039",  # enable: post-lock gate ldrb
        0xFFFFFFF0270C6C44: "68920036",  # enable: tbz post-lock gate
        0xFFFFFFF0270C6C4C: "08c141f9",  # enable: map ptr
        0xFFFFFFF0270C6C50: "695a7039",  # enable: map index
        0xFFFFFFF0270C6C54: "2905098b",  # enable: index*3
        0xFFFFFFF0270C6C58: "080d098b",  # enable: stride 0x18
        0xFFFFFFF0270C6C5C: "091d4079",  # enable: ldrh active
        0xFFFFFFF0270C6C60: "0a194079",  # enable: ldrh max
        0xFFFFFFF0270C6C64: "3f010a6b",  # enable: cmp active,max
        0xFFFFFFF0270C6C68: "62920054",  # enable: b.hs
        0xFFFFFFF0270C6C6C: "2a050011",  # enable: add w10,w9,#1
        0xFFFFFFF0270C6C70: "0a1d0079",  # enable: strh active+1
        0xFFFFFFF0270C6C74: "29580034",  # enable: cbz old
        0xFFFFFFF0270C6CB4: "3ffdaa08",  # enable: caslb entry unlock
        0xFFFFFFF0270C7FFC: "00c0a052",  # enable: mov w0,#0x6000000
        0xFFFFFFF0270C8000: "6bb60094",  # enable: bl violation wrapper
        0xFFFFFFF0270C83E0: "68de2f91",  # enable: add state lock
        0xFFFFFFF0270C83E4: "097dea08",  # enable: casab state lock
        0xFFFFFFF0270C88C0: "08a54d39",  # disable: ldrb global gate
        0xFFFFFFF0270C88C4: "68050036",  # disable: tbz global gate
        0xFFFFFFF0270C88C8: "68427039",  # disable: ldrb state gate
        0xFFFFFFF0270C88CC: "88050036",  # disable: tbz state gate
        0xFFFFFFF0270C88D0: "08f83ed5",  # disable: mrs
        0xFFFFFFF0270C88D4: "480e00b4",  # disable: cbz
        0xFFFFFFF0270C88F8: "8ac141f9",  # disable: map ptr
        0xFFFFFFF0270C88FC: "6b5a7039",  # disable: map index
        0xFFFFFFF0270C8908: "4a410091",  # disable: add entry lock +0x10
        0xFFFFFFF0270C890C: "487de908",  # disable: casab entry lock
        0xFFFFFFF0270C8910: "3f010071",  # disable: cmp
        0xFFFFFFF0270C8914: "01320054",  # disable: b.ne
        0xFFFFFFF0270C8918: "68427039",  # disable: post-lock gate ldrb
        0xFFFFFFF0270C891C: "c8290036",  # disable: tbz post-lock gate
        0xFFFFFFF0270C8920: "88c141f9",  # disable: map ptr
        0xFFFFFFF0270C8924: "695a7039",  # disable: map index
        0xFFFFFFF0270C8928: "2905098b",  # disable: index*3
        0xFFFFFFF0270C892C: "080d098b",  # disable: stride 0x18
        0xFFFFFFF0270C8930: "09ed4078",  # disable: ldrh active pre-index
        0xFFFFFFF0270C8934: "292a0034",  # disable: cbz old -> counter-zero log
        0xFFFFFFF0270C8938: "29050051",  # disable: sub w9,w9,#1
        0xFFFFFFF0270C893C: "09010079",  # disable: strh
        0xFFFFFFF0270C8940: "3f3d0072",  # disable: tst
        0xFFFFFFF0270C8A6C: "3ffdaa08",  # disable: caslb entry unlock
    },
}


def gapf_anchor(m: MachO, start: int, stop: int, exp_count: int,
                first: str, last: str, pre: str, post: str) -> dict:
    eq((stop - start) % 4, 0, f"{hx(start)} anchor alignment")
    eq((stop - start) // 4, exp_count, f"{hx(start)} anchor instruction count")
    got = (m.read_va(start, 4).hex(), m.read_va(stop - 4, 4).hex(),
           m.read_va(start - 4, 4).hex(), m.read_va(stop, 4).hex())
    eq(got, (first, last, pre, post), f"{hx(start)} anchor boundary words")
    return {
        "start": hx(start), "stop": hx(stop), "instruction_count": exp_count,
        "first_word_bytes": first, "last_word_bytes": last,
        "preceding_word_bytes": pre, "following_word_bytes": post,
    }


def section_record(m: MachO, seg: str, name: str) -> dict:
    sec = m.section(seg, name)
    check(sec is not None, f"{m.path}: missing section {seg},{name}")
    return {"addr": hx(sec.addr), "size": hx(sec.size), "offset": hx(sec.offset),
            "flags": hx(sec.flags), "sha256": sha256(m.section_bytes(seg, name))}


def bl_target(m: MachO, va: int) -> int:
    w = struct.unpack("<I", m.read_va(va, 4))[0]
    eq(w & 0xFC000000, 0x94000000, f"{hx(va)}: expected BL instruction")
    imm = w & 0x03FFFFFF
    if imm & 0x02000000:
        imm -= 0x04000000
    return va + imm * 4


def verify_sptm_gapf() -> None:
    ev = load_json("evidence/sptm_gapf.json")
    eq(ev["schema"], "sptm.sptm_gapf.v1", "gapf schema")
    eq(ev["target"], TARGET, "gapf target")
    eq(ev["scope"], SCOPE, "gapf scope")
    eq(ev["static_layout"], {
        "image_base": hx(SPTM_BASE),
        "global_gate_va": "0xfffffff027101369",
        "global_gate_offset_from_image_base": hx(0xFFFFFFF027101369 - SPTM_BASE),
        "global_map_slot_va": "0xfffffff027101380",
        "global_map_slot_offset_from_image_base": hx(0xFFFFFFF027101380 - SPTM_BASE),
        "state_lock_offset": "0xbf7",
        "state_gate_offset": "0xc10",
        "state_map_index_offset": "0xc16",
        "entry_max_offset": "0xc",
        "entry_active_offset": "0xe",
        "entry_lock_offset_2721": "0x10",
        "violation_dispatch_wrapper_2721": "0xfffffff0270f59ac",
    }, "gapf static_layout")

    for ver, rel in [(V_OLD, SPTM_A), (V_NEW, SPTM_B)]:
        m = MachO(ROOT / rel)
        ver_ev = ev["versions"][ver]
        eq(ver_ev["path"], rel, f"{ver} gapf path")
        eq(ver_ev["sha256"], m.sha256, f"{ver} gapf sha")
        eq(ver_ev["size"], len(m.data), f"{ver} gapf size")
        eq(ver_ev["uuid"], m.uuid, f"{ver} gapf uuid")
        eq(ver_ev["sections"], {
            "__TEXT_EXEC,__text": section_record(m, "__TEXT_EXEC", "__text"),
            "__TEXT,__cstring": section_record(m, "__TEXT", "__cstring"),
            "__DATA,__data": section_record(m, "__DATA", "__data"),
            "__DATA,__bss": section_record(m, "__DATA", "__bss"),
        }, f"{ver} gapf sections")
        gate = m.read_va(0xFFFFFFF027101369, 1)
        slot = m.read_va(0xFFFFFFF027101380, 8)
        eq(gate, b"\x00", f"{ver} global gate file byte")
        eq(slot, b"\x00" * 8, f"{ver} global map slot file bytes")
        eq(ver_ev["file_bytes"], {
            "global_gate_byte_va": "0xfffffff027101369",
            "global_gate_byte_hex": gate.hex(),
            "global_map_slot_va": "0xfffffff027101380",
            "global_map_slot_hex": slot.hex(),
        }, f"{ver} gapf file_bytes")

        anchors = {}
        for kind in ("enable", "disable"):
            start, stop, count, first, last, pre, post = GAPF_ANCHORS[ver][kind]
            anchors[kind] = gapf_anchor(m, start, stop, count, first, last, pre, post)
            eq(ver_ev[kind], anchors[kind], f"{ver} gapf {kind} anchor")
        eq(ver_ev["entry_stride"], "0x10" if ver == V_OLD else "0x18",
           f"{ver} entry stride")
        eq(ver_ev["has_entry_lock"], ver == V_NEW, f"{ver} has_entry_lock")
        eq(ver_ev["entry_lock_offset"], None if ver == V_OLD else "0x10",
           f"{ver} entry lock offset")

        insns = ver_ev["verified_instructions"]
        seen = set()
        prev_va = -1
        for rec in insns:
            va = int(rec["va"], 16)
            raw = bytes.fromhex(rec["bytes"])
            check(va not in seen, f"{ver}: duplicate verified instruction {rec['va']}")
            check(va > prev_va, f"{ver}: verified instructions not sorted by VA")
            seen.add(va)
            prev_va = va
            eq(m.read_va(va, len(raw)).hex(), rec["bytes"],
               f"{ver}: raw bytes at {rec['va']}")
            check(isinstance(rec.get("role"), str) and rec["role"],
                  f"{ver}: missing role for {rec['va']}")
        crit = GAPF_CRITICAL[ver]
        for va, raw in crit.items():
            check(va in seen, f"{ver}: critical instruction {hx(va)} missing")
            rec = next(r for r in insns if r["va"] == hx(va))
            eq(rec["bytes"], raw, f"{ver}: critical bytes at {hx(va)}")
            eq(m.read_va(va, 4).hex(), raw, f"{ver}: file critical bytes {hx(va)}")
        check(any(i["bytes"] == "08a54d39" and "0x369" in i["role"] for i in insns),
              f"{ver}: global gate ldrb #0x369 not recorded")
        check(any(i["bytes"] == "68427039" and "0xc10" in i["role"] for i in insns),
              f"{ver}: state gate ldrb #0xc10 not recorded")
        if ver == V_OLD:
            eq(ver_ev["log_targets"], {}, "27.0.1 gapf log targets")
            check(not any(i["bytes"] == "487de908" for i in insns),
                  "27.0.1 must not contain per-entry casab")
        else:
            eq(ver_ev["log_targets"], {
                "0xfffffff0270c7e90": {"bytes": "680240f9",
                                       "role": "27.2.1 max-inconsistency log target"},
                "0xfffffff0270c8e78": {"bytes": "680240f9",
                                       "role": "27.2.1 counter-zero inconsistency log target"},
                "0xfffffff0270c8e54": {"bytes": "680240f9",
                                       "role": "27.2.1 config-inconsistency log target"},
            }, "27.2.1 gapf log targets")
            for va_s, rec in ver_ev["log_targets"].items():
                eq(m.read_va(int(va_s, 16), 4).hex(), rec["bytes"],
                   f"27.2.1 log target bytes at {va_s}")
            eq(bl_target(m, 0xFFFFFFF0270C8000), 0xFFFFFFF0270F59AC,
               "27.2.1 violation dispatch wrapper BL target")
            check("0xbf7" in next(i["role"] for i in insns
                                  if i["va"] == "0xfffffff0270c83e0"),
                  "27.2.1 state lock offset annotation")
    notes = " ".join(ev.get("notes", []))
    check("KASLR" in notes and "unresolved" in notes,
          "gapf notes must state KASLR/runtime-value caveats")


# ---------------------------------------------------------------------------
# SPTM violation resolver / tables


DESC_EXPECTED = {
    V_OLD: {1: (0, 0), 2: (0x1AEC8, 0x400000), 3: (0x1AF98, 0x400000),
            4: (0x1B088, 0x800000), 5: (0, 0), 6: (0x1B208, 0x800000),
            7: (0, 0), 8: (0x1B3A8, 0x13C00000), 9: (0, 0)},
    V_NEW: {1: (0, 0), 2: (0x1AEC8, 0x400000), 3: (0x1AF98, 0x400000),
            4: (0x1B090, 0x800000), 5: (0, 0), 6: (0x1B210, 0x800000),
            7: (0, 0), 8: (0x1B3B8, 0x13C00000), 9: (0, 0)},
}
GMMU_EXPECTED = {
    V_OLD: {
        "issue-gmmu-tlbis-at-retype": ["0xfffffff027005b25"],
        "verify-gmmu-tlbis-at-sync": [],
        "gmmu-tlbi-verification-reg": [],
        "gmmu-tlbi-verification-bit": [],
        "enforce_iommu_id_valid": ["0xfffffff02701412b"],
    },
    V_NEW: {
        "issue-gmmu-tlbis-at-retype": ["0xfffffff027005c24"],
        "verify-gmmu-tlbis-at-sync": ["0xfffffff027005c3f"],
        "gmmu-tlbi-verification-reg": ["0xfffffff027005c59"],
        "gmmu-tlbi-verification-bit": ["0xfffffff027005d04"],
        "enforce_iommu_id_valid": ["0xfffffff0270145be"],
    },
}


def read_cstr_checked(m: MachO, va: int) -> str:
    s = m.read_cstr(va)
    check(s is not None, f"{m.path}: no string at {hx(va)}")
    return s


def exact_cstring_vas(m: MachO, text: str) -> list[int]:
    needle = text.encode("ascii") + b"\0"
    out = []
    start = 0
    while True:
        idx = m.data.find(needle, start)
        if idx < 0:
            break
        va = None
        for seg in m.segments:
            if seg.fileoff <= idx < seg.fileoff + seg.filesize:
                va = seg.vmaddr + (idx - seg.fileoff)
                break
        check(va is not None, f"{m.path}: no segment for file offset {idx:#x}")
        out.append(va)
        start = idx + 1
    return out


def extract_string_table(m: MachO, base_va: int, exp_count: int | None = None) -> dict:
    entries = []
    idx = 0
    while True:
        va = base_va + idx * 8
        off, flags = struct.unpack("<II", m.read_va(va, 8))
        if off == 0 and flags == 0:
            terminator = hx(va)
            break
        entries.append({
            "index": idx,
            "entry_va": hx(va),
            "string_offset": hx(off),
            "string_va": hx(SPTM_BASE + off),
            "flags": hx(flags),
            "string": read_cstr_checked(m, SPTM_BASE + off),
        })
        idx += 1
        check(idx < 512, f"{hx(base_va)}: unterminated string table")
    if exp_count is not None:
        eq(len(entries), exp_count, f"{hx(base_va)} string table entry count")
    return {"base_va": hx(base_va), "entries": entries, "terminator_va": terminator}


def verify_sptm_violation() -> None:
    ev = load_json("evidence/sptm_violation.json")
    eq(ev["schema"], "sptm.sptm_violation.v1", "violation schema")
    eq(ev["target"], TARGET, "violation target")
    eq(ev["scope"], SCOPE, "violation scope")
    di = ev["dispatch_interpretation"]
    eq(di["runtime_dispatch_proven"], False, "runtime dispatch must be unproven")
    check("Static" in di["claim_scope"] and "does not prove runtime" in di["claim_scope"],
          "dispatch claim_scope must be static-only")
    check("zero for all classes 1..9" in di["descriptor_flag_bytes_in_file"],
          "descriptor flag caveat")
    check("runtime initialization" in di["resolver_guard"],
          "resolver guard caveat")
    check("27.2.1" in di["static_string_table_evidence"]
          and "VIOLATION_T8110_DART_UNGANG_GAPF_RACE" in di["static_string_table_evidence"],
          "string table summary")
    check("both D84AP DeviceTrees lack" in di["gmmu_gate_evidence"],
          "GMMU gate caveat")

    for ver, rel, c6_base, c6_count in [
        (V_OLD, SPTM_A, 0xFFFFFFF02701F268, 41),
        (V_NEW, SPTM_B, 0xFFFFFFF02701F270, 42),
    ]:
        m = MachO(ROOT / rel)
        ver_ev = ev["versions"][ver]
        eq(ver_ev["path"], rel, f"{ver} violation path")
        eq(ver_ev["sha256"], m.sha256, f"{ver} violation sha")
        eq(ver_ev["size"], len(m.data), f"{ver} violation size")
        eq(ver_ev["uuid"], m.uuid, f"{ver} violation uuid")

        descs = []
        for cls in range(1, 10):
            va = DESC_BASE + (cls - 1) * 0x20
            raw = m.read_va(va, 0x20)
            low, high = struct.unpack_from("<II", raw, 8)
            eq((low, high), DESC_EXPECTED[ver][cls],
               f"{ver} descriptor class {cls} words")
            eq(raw[0], 0, f"{ver} descriptor class {cls} flag byte file value")
            descs.append({
                "class": cls,
                "descriptor_va": hx(va),
                "flag_byte": hx(raw[0]),
                "raw_32_bytes": raw.hex(),
                "low32_at_plus8": hx(low),
                "high32_at_plus12": hx(high),
                "u64_at_plus8": hx(low | (high << 32)),
                "populated": bool(low or high),
                "resolved_string_table_va": hx(SPTM_BASE + low + 0x60)
                if (low or high) else None,
            })
        eq(descs[5]["descriptor_va"], "0xfffffff027091440",
           f"{ver} class6 descriptor VA")
        eq(descs[6]["descriptor_va"], "0xfffffff027091460",
           f"{ver} class7 descriptor VA")
        eq(m.read_va(0xFFFFFFF027091460, 0x20), b"\x00" * 0x20,
           f"{ver} class7 descriptor must be zero")
        eq(m.read_va(0xFFFFFFF027091440, 0x20)[0], 0,
           f"{ver} class6 descriptor flag byte")
        table_va = SPTM_BASE + DESC_EXPECTED[ver][6][0] + 0x60
        eq(table_va, c6_base, f"{ver} class6 string table address")
        desc_table = {
            "base_va": hx(DESC_BASE),
            "entry_stride": "0x20",
            "classes": descs,
            "class6_descriptor_va": "0xfffffff027091440",
            "class7_descriptor_zero_va": "0xfffffff027091460",
            "pointer_to_string_table_delta": "0x60",
            "all_descriptor_flag_bytes_zero_in_file": True,
        }
        eq(ver_ev["descriptor_table"], desc_table,
           f"{ver} descriptor_table record")
        # Cross-check evidence descriptor mapping -> string table VA.
        c6_desc = next(d for d in ver_ev["descriptor_table"]["classes"] if d["class"] == 6)
        eq(int(c6_desc["resolved_string_table_va"], 16), c6_base,
           f"{ver} class6 descriptor resolved string table")

        c0 = extract_string_table(m, 0xFFFFFFF02701E8B8, 54)
        eq(c0["terminator_va"], "0xfffffff02701ea68", f"{ver} class0 terminator")
        eq(c0["entries"][0]["string"], "VIOLATION_INVALID_PT", f"{ver} class0[0]")
        eq(c0["entries"][52]["string"], "VIOLATION_SIGN_ILLEGAL_KEY",
           f"{ver} class0[52]")
        eq(c0["entries"][53]["string"], "VIOLATION_AUTH_ILLEGAL_KEY",
           f"{ver} class0[53]")
        eq(c0["entries"][53]["flags"], "0x200000", f"{ver} class0[53] flags")
        check(all(e["flags"] == "0x100000" for e in c0["entries"][:53]),
              f"{ver} class0[0..52] flags")
        eq(ver_ev["class0_table"], c0, f"{ver} class0_table record")

        cff_entries = []
        for idx in range(3):
            va = 0xFFFFFFF02701EC40 + idx * 8
            off, flags = struct.unpack("<II", m.read_va(va, 8))
            cff_entries.append({
                "index": idx,
                "entry_va": hx(va),
                "string_offset": hx(off),
                "string_va": hx(SPTM_BASE + off),
                "flags": hx(flags),
                "string": read_cstr_checked(m, SPTM_BASE + off),
            })
        eq([e["string"] for e in cff_entries], [
            "VIOLATION_INVALID_IO_PADDR",
            "VIOLATION_INVALID_DT_RANGE",
            "VIOLATION_INVALID_RESTRICTED_IO_PADDR",
        ], f"{ver} classff strings")
        check(all(e["flags"] == "0x100000" for e in cff_entries),
              f"{ver} classff flags")
        follow_va = 0xFFFFFFF02701EC40 + 3 * 8
        follow_raw = m.read_va(follow_va, 8)
        check(follow_raw != b"\x00" * 8,
              f"{ver} classff following qword must not be a zero terminator")
        cff = {
            "base_va": "0xfffffff02701ec40",
            "entries": cff_entries,
            "following_qword_va": hx(follow_va),
            "following_qword_hex": follow_raw.hex(),
            "following_qword_is_not_an_entry": True,
        }
        eq(ver_ev["classff_table"], cff, f"{ver} classff_table record")

        c6 = extract_string_table(m, c6_base, c6_count)
        if ver == V_OLD:
            eq(c6["terminator_va"], "0xfffffff02701f3b0", "27.0.1 class6 terminator")
            eq(c6["entries"][0]["string"], "VIOLATION_T8110_DART_RACE",
               "27.0.1 class6[0]")
            eq(c6["entries"][39]["string"],
               "VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED",
               "27.0.1 class6[39]")
            eq(c6["entries"][40]["string"], "CPUTRACE", "27.0.1 class6[40]")
            eq(c6["entries"][40]["flags"], "0x200000", "27.0.1 CPU trace flags")
            check(all(e["flags"] == "0x100000" for e in c6["entries"][:40]),
                  "27.0.1 class6 flags [0..39]")
            check(all("UNGANG_GAPF" not in e["string"] for e in c6["entries"]),
                  "27.0.1 must not contain UNGANG_GAPF string")
            key = {"class": 6, "index": 39,
                   "string": c6["entries"][39]["string"],
                   "string_va": c6["entries"][39]["string_va"],
                   "flags": c6["entries"][39]["flags"]}
        else:
            eq(c6["terminator_va"], "0xfffffff02701f3c0", "27.2.1 class6 terminator")
            eq(c6["entries"][0]["string"], "VIOLATION_T8110_DART_RACE",
               "27.2.1 class6[0]")
            eq(c6["entries"][39]["string"],
               "VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED",
               "27.2.1 class6[39]")
            eq(c6["entries"][40]["string"],
               "VIOLATION_T8110_DART_UNGANG_GAPF_RACE", "27.2.1 class6[40]")
            eq(c6["entries"][40]["flags"], "0x100000", "27.2.1 class6[40] flags")
            eq(c6["entries"][40]["string_va"], "0xfffffff02700b0b1",
               "27.2.1 class6[40] string VA")
            eq(c6["entries"][41]["string"], "CPUTRACE", "27.2.1 class6[41]")
            eq(c6["entries"][41]["flags"], "0x200000", "27.2.1 CPU trace flags")
            check(all(e["flags"] == "0x100000" for e in c6["entries"][:41]),
                  "27.2.1 class6 flags [0..40]")
            key = {"class": 6, "index": 40,
                   "string": c6["entries"][40]["string"],
                   "string_va": c6["entries"][40]["string_va"],
                   "flags": c6["entries"][40]["flags"]}
        eq(ver_ev["class6_table"], c6, f"{ver} class6_table record")
        eq(ver_ev["class6_gapf_mapping"], key, f"{ver} class6_gapf_mapping")

        gmmu = {}
        for text, exp_vas in GMMU_EXPECTED[ver].items():
            got_vas = exact_cstring_vas(m, text)
            eq([hx(v) for v in got_vas], exp_vas, f"{ver} string VAs for {text!r}")
            gmmu[text] = {"present": bool(got_vas), "vas": [hx(v) for v in got_vas]}
        eq(ver_ev["gmmu_tlbi_strings"], gmmu, f"{ver} gmmu_tlbi_strings")
        if ver == V_NEW:
            all_blob = m.data
            # UNGANG_GAPF_RACE only in 27.2.1 string table evidence.
            check(b"VIOLATION_T8110_DART_UNGANG_GAPF_RACE\0" in all_blob,
                  "27.2.1 must contain UNGANG_GAPF violation string")
        else:
            check(b"VIOLATION_T8110_DART_UNGANG_GAPF_RACE" not in m.data,
                  "27.0.1 must not contain UNGANG_GAPF violation string")

        anchors = {}
        if ver == V_OLD:
            va_res, va_wrap, va_log = (0xFFFFFFF0270F46B0, 0xFFFFFFF0270F47F4,
                                       0xFFFFFFF0270F47B4)
            guards = [(0xFFFFFFF0270F4754, "6c014039",
                       "ldrb w12,[x11] descriptor flag byte"),
                      (0xFFFFFFF0270F4758, "0c020036",
                       "tbz w12,#0 descriptor flag test")]
        else:
            va_res, va_wrap, va_log = (0xFFFFFFF0270F5868, 0xFFFFFFF0270F59AC,
                                       0xFFFFFFF0270F596C)
            guards = [(0xFFFFFFF0270F590C, "6c014039",
                       "ldrb w12,[x11] descriptor flag byte"),
                      (0xFFFFFFF0270F5910, "0c020036",
                       "tbz w12,#0 descriptor flag test")]
        raw_res = ("7f2303d5f657bda9f44f01a9fd7b02a9fd830091ff032cd1"
                   "f30302aaf40301aa")
        raw_wrap = ("7f2303d5ff8300d1fd7b01a9fd430091e10302aaa8430091"
                    "e80700f9a2430091")
        raw_log = ("7f2303d5ff8300d1fd7b01a9fd430091a8430091e80700f9"
                   "a14300912fffff97")
        for va, raw in [(va_res, raw_res), (va_wrap, raw_wrap), (va_log, raw_log)]:
            eq(m.read_va(va, 32).hex(), raw, f"{ver} resolver anchor {hx(va)}")
        anchors = {
            "resolver": {"va": hx(va_res), "first_32_bytes": raw_res},
            "wrapper": {"va": hx(va_wrap), "first_32_bytes": raw_wrap},
            "logger": {"va": hx(va_log), "first_32_bytes": raw_log},
            "descriptor_guard": [
                {"va": hx(va), "bytes": raw, "role": role}
                for va, raw, role in guards
            ],
        }
        for va, raw, _role in guards:
            eq(m.read_va(va, len(raw) // 2).hex(), raw,
               f"{ver} descriptor guard raw bytes at {hx(va)}")
        eq(ver_ev["resolver_anchors"], anchors, f"{ver} resolver_anchors")

        verdict = {
            "path": rel,
            "sha256": m.sha256,
            "size": len(m.data),
            "uuid": m.uuid,
            "descriptor_table": desc_table,
            "class0_table": c0,
            "classff_table": cff,
            "class6_table": c6,
            "class6_gapf_mapping": key,
            "resolver_anchors": anchors,
            "gmmu_tlbi_strings": gmmu,
        }
        eq(ver_ev, verdict, f"{ver} full violation version record")


# ---------------------------------------------------------------------------
# GAPF patchdiff


def verify_patchdiff() -> None:
    specs = [
        ("evidence/patchdiff_enable_2701_vs_2721.json", "enable",
         0xFFFFFFF0270C5D34, 0xFFFFFFF0270C7334,
         0xFFFFFFF0270C68F8, 0xFFFFFFF0270C8078,
         (1408, 1504, 126, {"replace": 114, "insert": 8, "delete": 4},
          0.8173076923076923)),
        ("evidence/patchdiff_disable_2701_vs_2721.json", "disable",
         0xFFFFFFF0270C7620, 0xFFFFFFF0270C80C4,
         0xFFFFFFF0270C8364, 0xFFFFFFF0270C8FC4,
         (681, 792, 88, {"replace": 85, "insert": 3, "delete": 0},
          0.7970128988458928)),
    ]
    for rel, func, a_s, a_e, b_s, b_e, exp in specs:
        ev = load_json(rel)
        eq(ev["schema"], "sptm.gapf_patchdiff.v1", f"{rel} schema")
        eq(ev["function"], func, f"{rel} function")
        eq(ev["scope"], SCOPE, f"{rel} scope")
        result = run_diff(SPTM_A, a_s, a_e, SPTM_B, b_s, b_e,
                          engine="llvm", llvm_objdump=LLVM)[0]
        eq(ev["diff"], result, f"{rel} recomputed diff")
        eq(result["a"]["binary"], SPTM_A, f"{rel} A relative binary path")
        eq(result["b"]["binary"], SPTM_B, f"{rel} B relative binary path")
        eq(result["a"]["engine"], "llvm", f"{rel} A engine")
        eq(result["b"]["engine"], "llvm", f"{rel} B engine")
        eq(result["a"]["start"], hx(a_s), f"{rel} A start")
        eq(result["a"]["stop"], hx(a_e), f"{rel} A stop")
        eq(result["b"]["start"], hx(b_s), f"{rel} B start")
        eq(result["b"]["stop"], hx(b_e), f"{rel} B stop")
        exp_a, exp_b, exp_blocks, exp_kinds, exp_ratio = exp
        eq(result["a"]["instructions"], exp_a, f"{rel} A instruction count")
        eq(result["b"]["instructions"], exp_b, f"{rel} B instruction count")
        eq(result["changed_blocks"], exp_blocks, f"{rel} changed_blocks")
        eq(len(result["blocks"]), exp_blocks, f"{rel} blocks length")
        eq(result["ratio"], exp_ratio, f"{rel} diff ratio")
        kinds = {"replace": 0, "insert": 0, "delete": 0}
        for block in result["blocks"]:
            check(block["tag"] in kinds, f"{rel} unknown block tag {block['tag']!r}")
            kinds[block["tag"]] += 1
        eq(kinds, exp_kinds, f"{rel} block kind counts")
        eq(ev["summary"], {
            "a_instructions": exp_a, "b_instructions": exp_b,
            "ratio": exp_ratio, "changed_blocks": exp_blocks,
            "block_kind_counts": exp_kinds,
        }, f"{rel} summary")


# ---------------------------------------------------------------------------
# SmartIO firmware static layout / deltas / semantic diff


def symtab_info(m: MachO) -> dict:
    off = 32
    for _ in range(m.ncmds):
        cmd, cmdsize = struct.unpack_from("<II", m.data, off)
        if cmd == 2:
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", m.data, off + 8)
            return {"symoff": hx(symoff), "nsyms": nsyms,
                    "stroff": hx(stroff), "strsize": strsize}
        off += cmdsize
    raise AssertionError("LC_SYMTAB not found")


def verify_smartio_firmware() -> None:
    ev = load_json("evidence/smartio_firmware.json")
    eq(ev["schema"], "sptm.smartio_firmware.v1", "smartio firmware schema")
    eq(ev["target"], TARGET, "smartio firmware target")
    eq(ev["scope"], SCOPE, "smartio firmware scope")
    ma = MachO(ROOT / SMARTIO_A)
    mb = MachO(ROOT / SMARTIO_B)
    expected_version_specs = {
        V_OLD: (SMARTIO_A, ma, "B45CBA9A-0ABA-3339-88EC-9C01E59C7976",
                0x19740, "RTKit_release-3514.0.15.release", 0x2A8, 0x2B8),
        V_NEW: (SMARTIO_B, mb, "9556A6F5-789E-370C-B507-2787255C8D39",
                0x19744, "RTKit_armv8_chinook_Oz_flto-3514.40.18.release",
                0x2B8, 0x2C8),
    }
    rebuilt_versions = {}
    for ver in (V_OLD, V_NEW):
        rel, m, exp_uuid, abort_va, ver_str, tail1, tail2 = expected_version_specs[ver]
        eq(m.uuid, exp_uuid, f"{ver} SmartIO uuid")
        segs = [{"name": s.name, "vmaddr": hx(s.vmaddr), "vmsize": hx(s.vmsize),
                 "fileoff": hx(s.fileoff), "filesize": hx(s.filesize)}
                for s in m.segments]
        eq(len(segs), 3, f"{ver} SmartIO segment count")
        secs = [{"segname": s.segname, "name": s.name, "addr": hx(s.addr),
                 "size": hx(s.size), "offset": hx(s.offset), "flags": hx(s.flags),
                 "sha256": sha256(m.section_bytes(s.segname, s.name))}
                for s in m.sections]
        eq(len(secs), 22, f"{ver} SmartIO section count")
        syms = parse_symtab(m)
        groups = text_function_groups(syms)
        text_syms = [s for s in syms if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS]
        eq(len(syms), 154, f"{ver} SmartIO symbol count")
        eq(len(text_syms), 65, f"{ver} SmartIO text symbol count")
        eq(len(groups), 60, f"{ver} SmartIO unique text ranges")
        aliases = [{"addr": hx(addr), "names": names}
                   for addr, names in sorted(groups.items()) if len(names) > 1]
        eq([a["addr"] for a in aliases], ["0x8634", "0x86ac", "0x87c8"],
           f"{ver} SmartIO alias addresses")
        by_name = {s.name: s for s in syms}
        expected_key_values = {
            "_RTK_thread_create": 0xC2A8,
            "_RTK_abort": abort_va,
            "_RTK_enable_all_interrupts": 0x9198,
            "_UUID": 0x1204,
            "_SH_DATA_SEGS": 0x1244,
        }
        key_symbols = {}
        for name, val in expected_key_values.items():
            s = by_name[name]
            eq(s.value, val, f"{ver} {name} value")
            eq(s.section, "__TEXT,__text", f"{ver} {name} section")
            key_symbols[name] = {"value": hx(s.value), "section": s.section}
        csec = m.section("__TEXT", "__const")
        check(csec is not None, f"{ver} missing __TEXT,__const")
        cdata = m.section_bytes("__TEXT", "__const")
        v_off = cdata.find(ver_str.encode("ascii"))
        eq(v_off, 0x284, f"{ver} const version string offset")
        eq(cdata.find(b"tTxEhTTR"), tail1, f"{ver} const tail1 offset")
        eq(cdata.find(b"tTDPhTTR"), tail2, f"{ver} const tail2 offset")
        version = {
            "path": rel,
            "sha256": m.sha256,
            "size": len(m.data),
            "uuid": m.uuid,
            "segments": segs,
            "sections": secs,
            "symtab": symtab_info(m),
            "symbols_total": len(syms),
            "text_symbols": len(text_syms),
            "unique_text_function_ranges": len(groups),
            "aliases": aliases,
            "key_symbols": key_symbols,
            "const_section": {
                "addr": hx(csec.addr),
                "size": hx(csec.size),
                "version_string_offset": hx(v_off),
                "version_string": ver_str,
                "tail_strings": [
                    {"offset": hx(tail1), "text": "tTxEhTTR"},
                    {"offset": hx(tail2), "text": "tTDPhTTR"},
                ],
            },
        }
        rebuilt_versions[ver] = version
        eq(ev["versions"][ver], version, f"{ver} SmartIO version record")

    # Embedded data blob [0x1204, 0x1294) at file offset 0x2204.
    tsec = ma.section("__TEXT", "__text")
    check(tsec is not None and tsec.offset == 0x1000, "SmartIO __text offset")
    blob_off = tsec.offset + 0x1204
    eq(blob_off, 0x2204, "SmartIO data blob file offset")
    blob_a = ma.data[blob_off:blob_off + 0x90]
    blob_b = mb.data[blob_off:blob_off + 0x90]
    eq(sha256(blob_a), "e2e0b5fbbae3b34370df7800e3fe123232519ccefdb2ebb88551fb2ed1172132",
       "SmartIO blob A sha")
    eq(sha256(blob_b), "49fc5b71745c692bcaa4b16c17294c6a6ef8e61994a6cff9eab9fa0b30bc35bf",
       "SmartIO blob B sha")
    bdiff = [{"offset": hx(i), "a": f"{x:02x}", "b": f"{y:02x}"}
             for i, (x, y) in enumerate(zip(blob_a, blob_b)) if x != y]
    eq(len(bdiff), 17, "SmartIO blob differing byte count")
    eq(bdiff[0], {"offset": "0x8", "a": "c4", "b": "d4"}, "SmartIO blob first diff")
    eq([int(d["offset"], 16) for d in bdiff[1:]], list(range(0x10, 0x20)),
       "SmartIO blob UUID diff offsets")
    blob = {
        "start_va": "0x1204", "end_exclusive_va": "0x1294",
        "file_offset": hx(blob_off), "size": 0x90,
        "sha256": {V_OLD: sha256(blob_a), V_NEW: sha256(blob_b)},
        "hex": {V_OLD: blob_a.hex(), V_NEW: blob_b.hex()},
        "differing_bytes": bdiff, "differing_byte_count": len(bdiff),
    }
    eq(ev["data_blob"], blob, "SmartIO data_blob record")

    # Qword deltas in moved data sections.
    qspec = {
        "__TEXT,_rtk_mtab": ("__TEXT", "_rtk_mtab", 82, 74, {"+0x4": 74}, 74),
        "__DATA,__const": ("__DATA", "__const", 139, 26, {"+0x4": 26}, 26),
        "__DATA,__data": ("__DATA", "__data", 746, 286,
                          {"+0x4": 274, "+0x20": 12}, 292),
    }
    qdeltas = {}
    for key, (seg, name, exp_qwords, exp_diffq, exp_deltas, exp_diffbytes) in qspec.items():
        da = ma.section_bytes(seg, name)
        db = mb.section_bytes(seg, name)
        eq(len(da), len(db), f"{key} section lengths")
        check(len(da) % 8 == 0, f"{key} qword alignment")
        qa = struct.unpack(f"<{len(da)//8}Q", da)
        qb = struct.unpack(f"<{len(db)//8}Q", db)
        eq(len(qa), exp_qwords, f"{key} qword count")
        diffq = 0
        dc: dict[str, int] = {}
        for x, y in zip(qa, qb):
            if x != y:
                diffq += 1
                delta = y - x
                dkey = f"+{delta:#x}" if delta >= 0 else f"-{abs(delta):#x}"
                dc[dkey] = dc.get(dkey, 0) + 1
        eq(diffq, exp_diffq, f"{key} differing qword count")
        eq(dc, exp_deltas, f"{key} qword delta counts")
        diffbytes = sum(1 for x, y in zip(da, db) if x != y)
        eq(diffbytes, exp_diffbytes, f"{key} differing byte count")
        qdeltas[key] = {
            "a_section_sha256": sha256(da), "b_section_sha256": sha256(db),
            "qword_count": exp_qwords, "differing_qword_count": diffq,
            "delta_counts": dc, "differing_byte_count": diffbytes,
        }
    eq(ev["data_qword_deltas"], qdeltas, "SmartIO data_qword_deltas record")

    # Helper at 0x91a0 and BL call sites.
    helper_va = 0x91A0
    helper28 = "484238d51f057ef2a0000054084238d51f0140f2e0179f1ac0035fd6"
    expected_sites = {
        V_OLD: [(0xC710, "a4f2ff97"), (0xE44C, "55ebff97"), (0xE624, "dfeaff97"),
                (0x11DB4, "fbdcff97"), (0x123E0, "70dbff97"), (0x13B70, "8cd5ff97"),
                (0x14628, "ded2ff97"), (0x16EC4, "b7c8ff97"), (0x1A3C4, "77bbff97")],
        V_NEW: [(0xC710, "a4f2ff97"), (0xC918, "22f2ff97"), (0xE450, "54ebff97"),
                (0xE628, "deeaff97"), (0x11DB8, "fadcff97"), (0x123E4, "6fdbff97"),
                (0x13B74, "8bd5ff97"), (0x1462C, "ddd2ff97"), (0x16EC8, "b6c8ff97"),
                (0x1A3C8, "76bbff97")],
    }
    rebuilt_helper = {}
    for ver, m in [(V_OLD, ma), (V_NEW, mb)]:
        eq(m.read_va(helper_va, 28).hex(), helper28, f"{ver} helper 0x91a0 bytes")
        next4 = m.read_va(helper_va + 28, 4).hex()
        eq(next4, "9e420014" if ver == V_OLD else "9f420014",
           f"{ver} helper following 4 bytes")
        tbytes = m.section_bytes("__TEXT", "__text")
        sites = []
        for idx in range(0, len(tbytes) - 3, 4):
            w = struct.unpack_from("<I", tbytes, idx)[0]
            if (w & 0xFC000000) == 0x94000000:
                imm = w & 0x03FFFFFF
                if imm & 0x02000000:
                    imm -= 0x04000000
                if idx + imm * 4 == helper_va:
                    sites.append((idx, tbytes[idx:idx + 4].hex()))
        eq(sites, expected_sites[ver], f"{ver} helper BL call sites")
        rebuilt_helper[ver] = {
            "va": hx(helper_va), "bytes_28": helper28,
            "following_4_bytes": next4,
            "following_8_bytes": m.read_va(helper_va + 28, 8).hex(),
            "call_sites": [{"va": hx(va), "bytes": raw, "target": hx(helper_va)}
                           for va, raw in sites],
            "call_site_count": len(sites),
        }
    eq(ev["helper_0x91a0"], rebuilt_helper, "SmartIO helper_0x91a0 record")
    eq(ev["helper_0x91a0"][V_OLD]["call_site_count"], 9, "SmartIO 27.0.1 helper sites")
    eq(ev["helper_0x91a0"][V_NEW]["call_site_count"], 10, "SmartIO 27.2.1 helper sites")
    check(all(r["va"] != "0xc918" for r in ev["helper_0x91a0"][V_OLD]["call_sites"]),
          "27.0.1 helper sites must not include 0xc918")
    check(any(r["va"] == "0xc918" and r["bytes"] == "22f2ff97"
              for r in ev["helper_0x91a0"][V_NEW]["call_sites"]),
          "27.2.1 helper sites must include 0xc918 insertion BL")

    # Layout-aware semantic diff re-run independently.
    sem = semantic_diff(SMARTIO_A, SMARTIO_B, llvm_objdump=LLVM)
    eq(ev["semantic_diff"], sem, "SmartIO semantic_diff recomputation")
    eq(sem["schema"], "sptm.smartio_semantic.v1", "SmartIO semantic schema")
    eq(sem["layout"], {
        "a_text_start": "0x0", "a_text_size": "0x1a4dc",
        "b_text_start": "0x0", "b_text_size": "0x1a4e0",
        "insertion_va": "0xc918", "insertion_size": "0x4",
        "data_blob_start": "0x1204", "data_blob_end_exclusive": "0x1294",
        "b_to_a_section_offsets": {
            "__TEXT,__cstring": "-0x4", "__TEXT,__const": "-0x10",
            "__TEXT,_rtk_mtab": "-0x20",
        },
    }, "SmartIO semantic layout")
    eq(sem["a"], {"symbols_total": 154, "text_symbols": 65,
                  "unique_function_ranges": 60, "raw_instructions": 26110,
                  "normalized_instructions": 26097}, "SmartIO semantic A counts")
    eq(sem["b"], {"symbols_total": 154, "text_symbols": 65,
                  "unique_function_ranges": 60, "raw_instructions": 26111,
                  "normalized_instructions": 26098}, "SmartIO semantic B counts")
    exp_insertion = {
        "canon_addr": "INSERT@0xc918", "function": "_RTK_thread_create",
        "function_offset": "0x670", "raw_addr": "0xc918",
        "raw_bits": "97fff222", "side": "B", "text": "bl ADDR:0x91a0",
    }
    eq(sem["insertions"], [exp_insertion], "SmartIO sole semantic insertion")
    eq(sem["paired_instructions"], 26097, "SmartIO paired instructions")
    eq(sem["equal_instructions"], 26097, "SmartIO equal instructions")
    eq(sem["residual_count"], 0, "SmartIO residual count")
    eq(sem["residual_differences"], [], "SmartIO residual differences")
    naive = sem["naive_patchdiff"]
    eq(naive["a_unique_function_ranges"], 60, "SmartIO naive A ranges")
    eq(naive["b_unique_function_ranges"], 60, "SmartIO naive B ranges")
    eq(naive["changed_function_count"], 22, "SmartIO naive changed functions")
    eq(naive["changed_block_count"], 303, "SmartIO naive changed blocks")
    eq(naive["differing_instruction_count"], 341, "SmartIO naive differing insns")
    changed_by_name = {}
    for item in naive["changed_functions"]:
        for name in item["names"]:
            changed_by_name[name] = item
    check("_RTK_thread_create" in changed_by_name and "_RTK_abort" in changed_by_name,
          "SmartIO naive must flag _RTK_thread_create and _RTK_abort")
    eq((changed_by_name["_RTK_thread_create"]["changed_blocks"],
        changed_by_name["_RTK_thread_create"]["differing_instructions"]),
       (5, 6), "SmartIO naive _RTK_thread_create counts")
    eq((changed_by_name["_RTK_abort"]["changed_blocks"],
        changed_by_name["_RTK_abort"]["differing_instructions"]),
       (9, 11), "SmartIO naive _RTK_abort counts")
    eq(ev["semantic_summary"], {
        "schema": sem["schema"], "layout": sem["layout"],
        "insertion_count": len(sem["insertions"]),
        "sole_insertion": sem["insertions"][0],
        "residual_count": sem["residual_count"],
        "paired_instructions": sem["paired_instructions"],
        "naive_changed_function_count": naive["changed_function_count"],
        "naive_changed_block_count": naive["changed_block_count"],
        "naive_differing_instruction_count": naive["differing_instruction_count"],
    }, "SmartIO semantic_summary record")
    notes = " ".join(ev.get("notes", []))
    check("Layout-aware" in notes and "Naive" in notes,
          "SmartIO firmware notes must explain layout-aware vs naive diff")


# ---------------------------------------------------------------------------
# Kernel SmartIO DMA static trace


KERNEL_SYMS = {
    V_OLD: {
        "OUTLINED_FUNCTION_0": 0xFFFFFFF009653ECC,
        "OUTLINED_FUNCTION_0_3_primary": 0xFFFFFFF0096575A8,
        "getDARTMapping_cold1": 0xFFFFFFF00965D93C,
        "setupMapRanges": 0xFFFFFFF00965785C,
        "setupMapRanges_helper": 0xFFFFFFF009657B2C,
        "shared_mapping_helper": 0xFFFFFFF0096576B0,
        "sendTunables": 0xFFFFFFF009657BE8,
        "populateShimPowerGateProperties": 0xFFFFFFF009657F1C,
        "setupShims": 0xFFFFFFF009658118,
        "setupDevices": 0xFFFFFFF009658424,
        "sendPSRegisters": 0xFFFFFFF0096586A0,
        "sendSIORegisters": 0xFFFFFFF0096588F0,
        "sendPowerConfig": 0xFFFFFFF009658BDC,
        "T8110DART_start": 0xFFFFFFF009693818,
        "T8110DART_setup": 0xFFFFFFF009694270,
        "T8110DART_dartSetup": 0xFFFFFFF009695388,
        "T8110DART_dartSetupInstance": 0xFFFFFFF009696A4C,
        "T8110DART_apfSetupInstance": 0xFFFFFFF009696ED8,
        "T8110DART_gapfSetup": 0xFFFFFFF0096978BC,
        "T8110DART_registerMapper": 0xFFFFFFF009698BC0,
        "T8110DART_setTranslation": 0xFFFFFFF009699B30,
        "T8110DART_validatePersistentTTBRs": 0xFFFFFFF0096A236C,
    },
    V_NEW: {
        "OUTLINED_FUNCTION_0": 0xFFFFFFF00969A31C,
        "OUTLINED_FUNCTION_0_3_primary": 0xFFFFFFF00969D9F8,
        "getDARTMapping_cold1": 0xFFFFFFF0096A3D8C,
        "setupMapRanges": 0xFFFFFFF00969DCAC,
        "setupMapRanges_helper": 0xFFFFFFF00969DF7C,
        "shared_mapping_helper": 0xFFFFFFF00969DB00,
        "sendTunables": 0xFFFFFFF00969E038,
        "populateShimPowerGateProperties": 0xFFFFFFF00969E36C,
        "setupShims": 0xFFFFFFF00969E568,
        "setupDevices": 0xFFFFFFF00969E874,
        "sendPSRegisters": 0xFFFFFFF00969EAF0,
        "sendSIORegisters": 0xFFFFFFF00969ED40,
        "sendPowerConfig": 0xFFFFFFF00969F02C,
        "T8110DART_start": 0xFFFFFFF0096D9C78,
        "T8110DART_setup": 0xFFFFFFF0096DA6D8,
        "T8110DART_dartSetup": 0xFFFFFFF0096DB7F0,
        "T8110DART_dartSetupInstance": 0xFFFFFFF0096DCEB4,
        "T8110DART_apfSetupInstance": 0xFFFFFFF0096DD340,
        "T8110DART_gapfSetup": 0xFFFFFFF0096DDD24,
        "T8110DART_registerMapper": 0xFFFFFFF0096DF248,
        "T8110DART_setTranslation": 0xFFFFFFF0096E01B8,
        "T8110DART_validatePersistentTTBRs": 0xFFFFFFF0096E8AAC,
    },
}
KERNEL_NAMES = {
    "OUTLINED_FUNCTION_0": "_OUTLINED_FUNCTION_0",
    "OUTLINED_FUNCTION_0_3_primary": "_OUTLINED_FUNCTION_0_3",
    "getDARTMapping_cold1": "__ZN19AppleSmartIOControl15_getDARTMappingEyyRP12IODMACommand.cold.1",
    "setupMapRanges": "__ZN19AppleSmartIOControl14setupMapRangesEv",
    "setupMapRanges_helper": None,
    "shared_mapping_helper": None,
    "sendTunables": "__ZN19AppleSmartIOControl12sendTunablesEv",
    "populateShimPowerGateProperties": "__ZN19AppleSmartIOControl31populateShimPowerGatePropertiesEv",
    "setupShims": "__ZN19AppleSmartIOControl10setupShimsEv",
    "setupDevices": "__ZN19AppleSmartIOControl12setupDevicesEv",
    "sendPSRegisters": "__ZN19AppleSmartIOControl15sendPSRegistersEv",
    "sendSIORegisters": "__ZN19AppleSmartIOControl16sendSIORegistersEv",
    "sendPowerConfig": "__ZN19AppleSmartIOControl15sendPowerConfigEv",
    "T8110DART_start": "__ZN14AppleT8110DART5startEP9IOService",
    "T8110DART_setup": "__ZN14AppleT8110DART6_setupER19t8110dart_init_data",
    "T8110DART_dartSetup": "__ZN14AppleT8110DART10_dartSetupER19t8110dart_init_data",
    "T8110DART_dartSetupInstance": "__ZN14AppleT8110DART18_dartSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data",
    "T8110DART_apfSetupInstance": "__ZN14AppleT8110DART17_apfSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data",
    "T8110DART_gapfSetup": "__ZN14AppleT8110DART10_gapfSetupEv",
    "T8110DART_registerMapper": "__ZN14AppleT8110DART14registerMapperEP12IODARTMapperj",
    "T8110DART_setTranslation": "__ZN14AppleT8110DART14setTranslationEjjjj",
    "T8110DART_validatePersistentTTBRs": "__ZNK14AppleT8110DART24_validatePersistentTTBRsEv",
}
KERNEL_STRINGS = {
    V_OLD: {"map-range": 0xFFFFFFF0077A4527, "dmashim": 0xFFFFFFF0077A4792,
            "device-type": 0xFFFFFFF0077A483F,
            "enable-shim-power-gating": 0xFFFFFFF0077A46E7,
            "shim-power-gate": 0xFFFFFFF0077A4700},
    V_NEW: {"map-range": 0xFFFFFFF0077B0F37, "dmashim": 0xFFFFFFF0077B11A2,
            "device-type": 0xFFFFFFF0077B124F,
            "enable-shim-power-gating": 0xFFFFFFF0077B10F7,
            "shim-power-gate": 0xFFFFFFF0077B1110},
}
KERNEL_TABLES = {
    V_OLD: (0xFFFFFFF0080904D8, "98d7d80000001000b846360400001000"),
    V_NEW: (0xFFFFFFF0080A2AC8, "e0d8d9000000100098073b0400001000"),
}
KERNEL_CALLS = {
    V_OLD: [
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF009654254, "d50c0094", "OUTLINED_FUNCTION_0_3_primary"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00965425C, "800d0094", "setupMapRanges"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF009654264, "610e0094", "sendTunables"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00965426C, "0d110094", "sendPSRegisters"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF009654274, "9f110094", "sendSIORegisters"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00965427C, "58120094", "sendPowerConfig"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF009654284, "a50f0094", "setupShims"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00965428C, "66100094", "setupDevices"),
        ("setupMapRanges", 0xFFFFFFF00965788C, "a8000094", "setupMapRanges_helper"),
        ("setupMapRanges", 0xFFFFFFF009657A84, "0bffff97", "shared_mapping_helper"),
        ("setupShims", 0xFFFFFFF00965814C, "74ffff97", "populateShimPowerGateProperties"),
        ("setupShims", 0xFFFFFFF009658154, "76feff97", "setupMapRanges_helper"),
        ("setupShims", 0xFFFFFFF009658354, "d7fcff97", "shared_mapping_helper"),
        ("setupDevices", 0xFFFFFFF00965844C, "b8fdff97", "setupMapRanges_helper"),
        ("populateShimPowerGateProperties", 0xFFFFFFF009657F70, "effeff97", "setupMapRanges_helper"),
        ("populateShimPowerGateProperties", 0xFFFFFFF009657FB8, "ddfeff97", "setupMapRanges_helper"),
        ("T8110DART_start", 0xFFFFFFF009693D78, "3e010094", "T8110DART_setup"),
        ("T8110DART_start", 0xFFFFFFF009693D84, "81050094", "T8110DART_dartSetup"),
        ("T8110DART_start", 0xFFFFFFF009693DC0, "230b0094", "T8110DART_dartSetupInstance"),
        ("T8110DART_start", 0xFFFFFFF009693E64, "1d0c0094", "T8110DART_apfSetupInstance"),
        ("T8110DART_start", 0xFFFFFFF009693E7C, "900e0094", "T8110DART_gapfSetup"),
    ],
    V_NEW: [
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6A4, "d50c0094", "OUTLINED_FUNCTION_0_3_primary"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6AC, "800d0094", "setupMapRanges"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6B4, "610e0094", "sendTunables"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6BC, "0d110094", "sendPSRegisters"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6C4, "9f110094", "sendSIORegisters"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6CC, "58120094", "sendPowerConfig"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6D4, "a50f0094", "setupShims"),
        ("OUTLINED_FUNCTION_0", 0xFFFFFFF00969A6DC, "66100094", "setupDevices"),
        ("setupMapRanges", 0xFFFFFFF00969DCDC, "a8000094", "setupMapRanges_helper"),
        ("setupMapRanges", 0xFFFFFFF00969DED4, "0bffff97", "shared_mapping_helper"),
        ("setupShims", 0xFFFFFFF00969E59C, "74ffff97", "populateShimPowerGateProperties"),
        ("setupShims", 0xFFFFFFF00969E5A4, "76feff97", "setupMapRanges_helper"),
        ("setupShims", 0xFFFFFFF00969E7A4, "d7fcff97", "shared_mapping_helper"),
        ("setupDevices", 0xFFFFFFF00969E89C, "b8fdff97", "setupMapRanges_helper"),
        ("populateShimPowerGateProperties", 0xFFFFFFF00969E3C0, "effeff97", "setupMapRanges_helper"),
        ("populateShimPowerGateProperties", 0xFFFFFFF00969E408, "ddfeff97", "setupMapRanges_helper"),
        ("T8110DART_start", 0xFFFFFFF0096DA1D8, "40010094", "T8110DART_setup"),
        ("T8110DART_start", 0xFFFFFFF0096DA1E4, "83050094", "T8110DART_dartSetup"),
        ("T8110DART_start", 0xFFFFFFF0096DA220, "250b0094", "T8110DART_dartSetupInstance"),
        ("T8110DART_start", 0xFFFFFFF0096DA2C4, "1f0c0094", "T8110DART_apfSetupInstance"),
        ("T8110DART_start", 0xFFFFFFF0096DA2DC, "920e0094", "T8110DART_gapfSetup"),
    ],
}


def verify_smartio_dma() -> None:
    ev = load_json("evidence/smartio_dma.json")
    eq(ev["schema"], "sptm.smartio_dma.v1", "smartio_dma schema")
    eq(ev["target"], TARGET, "smartio_dma target")
    eq(ev["scope"], SCOPE, "smartio_dma scope")
    trace = ev["trace"]
    eq(trace["schema"], "sptm.smartio_trace.v1", "smartio trace schema")
    eq(trace["target"], TARGET, "smartio trace target")
    eq(trace["scope"], SCOPE, "smartio trace scope")
    eq(trace, load_json(".work/smartio_trace.json"),
       "evidence/smartio_dma trace vs .work/smartio_trace.json")

    dt = DeviceTree(ROOT / DT_A)
    nodes = dict(dt.walk())
    def cstr(path, name):
        return nodes[path].prop_map()[name].value.split(b"\0", 1)[0].decode("latin1")
    link = {
        "devicetree": DT_A,
        "sio_node": "/device-tree/arm-io/sio",
        "sio_compatible": cstr("/device-tree/arm-io/sio", "compatible"),
        "sio_iommu_parent_phandle": hx(
            nodes["/device-tree/arm-io/sio"].prop_map()["iommu-parent"].as_u32()),
        "resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-sio",
        "dart_node": "/device-tree/arm-io/dart-sio",
        "dart_compatible": cstr("/device-tree/arm-io/dart-sio", "compatible"),
        "dart_instance": cstr("/device-tree/arm-io/dart-sio", "instance"),
        "dart_options": hx(
            nodes["/device-tree/arm-io/dart-sio"].prop_map()["dart-options"].as_u32()),
        "dart_page_size": hx(
            nodes["/device-tree/arm-io/dart-sio"].prop_map()["page-size"].as_u32()),
        "sio_nub_node": "/device-tree/arm-io/sio/iop-sio-nub",
        "sio_nub_has_no_firmware_service_prop":
            "no-firmware-service" in nodes["/device-tree/arm-io/sio/iop-sio-nub"].prop_map(),
        "sio_dma_node": "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
        "sio_dma_compatible": cstr(
            "/device-tree/arm-io/sio/iop-sio-nub/sio-dma", "compatible"),
        "admac_sio_node": "/device-tree/arm-io/admac-sio",
        "admac_iommu_parent_phandle": hx(
            nodes["/device-tree/arm-io/admac-sio"].prop_map()["iommu-parent"].as_u32()),
        "admac_resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-admac",
    }
    eq(link, {
        "devicetree": DT_A, "sio_node": "/device-tree/arm-io/sio",
        "sio_compatible": "iop,ascwrap-v6", "sio_iommu_parent_phandle": "0x6b",
        "resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-sio",
        "dart_node": "/device-tree/arm-io/dart-sio",
        "dart_compatible": "dart,t8110", "dart_instance": "TRAD",
        "dart_options": "0x25", "dart_page_size": "0x4000",
        "sio_nub_node": "/device-tree/arm-io/sio/iop-sio-nub",
        "sio_nub_has_no_firmware_service_prop": True,
        "sio_dma_node": "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
        "sio_dma_compatible": "sio-dma-controller",
        "admac_sio_node": "/device-tree/arm-io/admac-sio",
        "admac_iommu_parent_phandle": "0x6d",
        "admac_resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-admac",
    }, "smartio DMA static DeviceTree link facts")
    p_nfs = nodes["/device-tree/arm-io/sio/iop-sio-nub"].prop_map()["no-firmware-service"]
    eq(p_nfs.length, 0, "no-firmware-service property is empty boolean")
    eq(trace["devicetree_static_link"], link, "trace devicetree_static_link")

    versions = {
        V_OLD: (KC_A, KCSYM_A, 42860),
        V_NEW: (KC_B, KCSYM_B, 43287),
    }
    rebuilt_versions = {}
    for ver, (kc_rel, sym_rel, exp_sym_count) in versions.items():
        m = MachO(ROOT / kc_rel)
        sym_data = (ROOT / sym_rel).read_bytes()
        syms = load_symbols(ROOT / sym_rel)
        eq(len(syms), exp_sym_count, f"{ver} kernelcache symbol map count")
        symbols = []
        for role, va in sorted(KERNEL_SYMS[ver].items(), key=lambda kv: kv[1]):
            got_name = syms.get(va)
            eq(got_name, KERNEL_NAMES[role], f"{ver} symbol {role} at {hx(va)}")
            symbols.append({"role": role, "name": got_name,
                            "address": hx(va), "has_symbol": got_name is not None})
        # Primary _getDARTMapping implementation carries only the synthetic
        # outline symbol; the C++ name appears on the matching .cold.1 symbol.
        eq(syms.get(KERNEL_SYMS[ver]["OUTLINED_FUNCTION_0_3_primary"]),
           "_OUTLINED_FUNCTION_0_3", f"{ver} primary getDART synthetic symbol")
        check(".cold.1" in (syms.get(KERNEL_SYMS[ver]["getDARTMapping_cold1"]) or "")
              and "_getDARTMapping" in syms.get(KERNEL_SYMS[ver]["getDARTMapping_cold1"]),
              f"{ver} getDARTMapping cold symbol name")
        check(syms.get(KERNEL_SYMS[ver]["setupMapRanges_helper"]) is None,
              f"{ver} setupMapRanges helper must have no symbol")
        check(syms.get(KERNEL_SYMS[ver]["shared_mapping_helper"]) is None,
              f"{ver} shared mapping helper must have no symbol")

        strings = {}
        for text, va in sorted(KERNEL_STRINGS[ver].items()):
            got = m.read_cstr(va)
            eq(got, text, f"{ver} static string {text!r} at {hx(va)}")
            all_vas = exact_cstring_vas(m, text)
            check(va in all_vas, f"{ver} {text!r} occurrence list missing {hx(va)}")
            strings[text] = {
                "va": hx(va), "string": got,
                "occurrence_count": len(all_vas),
                "all_vas": [hx(v) for v in all_vas],
            }

        table_va, table_hex = KERNEL_TABLES[ver]
        eq(m.read_va(table_va, len(table_hex) // 2).hex(), table_hex,
           f"{ver} global data table raw bytes")
        table = {"va": hx(table_va), "bytes_16": table_hex}

        calls = []
        for caller_role, site, raw_hex, target_role in KERNEL_CALLS[ver]:
            raw = m.read_va(site, 4)
            eq(raw.hex(), raw_hex, f"{ver} call site bytes at {hx(site)}")
            target_va = KERNEL_SYMS[ver][target_role]
            eq(bl_target(m, site), target_va,
               f"{ver} BL target at {hx(site)} -> {target_role}")
            caller_start = KERNEL_SYMS[ver][caller_role]
            check(caller_start <= site, f"{ver} site {hx(site)} precedes caller")
            calls.append({
                "caller_role": caller_role,
                "caller_entry_va": hx(caller_start),
                "site_va": hx(site), "bytes": raw.hex(),
                "target_role": target_role, "target_va": hx(target_va),
            })
        eq(len(calls), 21, f"{ver} direct call site count")
        check(any(c["caller_role"] == "OUTLINED_FUNCTION_0"
                  and c["target_role"] == "OUTLINED_FUNCTION_0_3_primary"
                  for c in calls),
              f"{ver} wrapper calls primary getDARTMapping function")
        check([c["target_role"] for c in calls
               if c["caller_role"] == "T8110DART_start"] == [
            "T8110DART_setup", "T8110DART_dartSetup",
            "T8110DART_dartSetupInstance", "T8110DART_apfSetupInstance",
            "T8110DART_gapfSetup"], f"{ver} T8110DART::start call sequence")

        verdict = {
            "kernelcache": {"path": kc_rel, "sha256": m.sha256,
                            "size": len(m.data), "uuid": m.uuid},
            "symbols_json": {"path": sym_rel, "symbol_count": len(syms),
                             "sha256": sha256(sym_data), "size": len(sym_data)},
            "symbols": symbols, "strings": strings,
            "global_data_table": table, "direct_calls": calls,
            "call_site_count": len(calls),
        }
        rebuilt_versions[ver] = verdict
        eq(trace["versions"][ver], verdict, f"{ver} trace version record")

    eq(trace["observed_call_order"], {
        "wrapper": [
            "OUTLINED_FUNCTION_0_3_primary (primary function at A 0xfffffff0096575a8 / B 0xfffffff00969d9f8; symbol _OUTLINED_FUNCTION_0_3)",
            "setupMapRanges", "sendTunables", "sendPSRegisters",
            "sendSIORegisters", "sendPowerConfig", "setupShims", "setupDevices",
        ],
        "dart_start": [
            "T8110DART_setup", "T8110DART_dartSetup",
            "T8110DART_dartSetupInstance", "T8110DART_apfSetupInstance",
            "T8110DART_gapfSetup",
        ],
    }, "trace observed_call_order")

    limits = trace["limits_and_unproven"]
    non_claims = trace["non_claims"]
    check(isinstance(limits, list) and len(limits) >= 5, "trace limits list")
    check(isinstance(non_claims, list) and len(non_claims) >= 3, "trace non_claims list")
    lim_text = " ".join(limits)
    for needle in [
        "No live device trace was captured", "unproven",
        "synthetic symbol _OUTLINED_FUNCTION_0_3", "indirect",
        "No claim about exploitability", "SPTM violation metadata",
    ]:
        check(needle in lim_text, f"trace limits missing caveat {needle!r}")
    non_text = " ".join(non_claims)
    for needle in [
        "No kernel R/W primitive", "No KASLR slide",
        "SmartIOFirmware_ASCv6.bin is not the kernel driver",
    ]:
        check(needle in non_text, f"trace non_claims missing caveat {needle!r}")
    eq(ev["limits_and_unproven"], limits, "smartio_dma limits copy")
    eq(ev["summary"], {
        "static_only": True, "runtime_validation": "none",
        "direct_call_sites_2701": 21, "direct_call_sites_2721": 21,
        "dart_static_node": "/device-tree/arm-io/dart-sio",
        "dart_compatible": "dart,t8110",
    }, "smartio_dma summary")

    md = (ROOT / ".work/smartio_trace.md").read_text(encoding="utf-8")
    for needle in [
        "# SmartIO DMA path static trace", KC_A, KC_B,
        "27.0.1", "27.2.1", "dart,t8110",
        "0xfffffff00965785c", "0xfffffff00969dcac",
        "0xfffffff0096575a8", "0xfffffff00969d9f8",
        "No live device trace was captured", "Limits and unproven points",
        "Non-claims", "SPTM violation metadata",
    ]:
        check(needle in md, f".work/smartio_trace.md missing {needle!r}")
    for ver in (V_OLD, V_NEW):
        v = trace["versions"][ver]
        check(v["kernelcache"]["sha256"] in md, f"trace md missing {ver} kc sha")
        check(v["symbols_json"]["sha256"] in md, f"trace md missing {ver} sym sha")
        for s in v["symbols"]:
            check(s["address"] in md and s["role"] in md,
                  f"trace md missing symbol {s['role']} / {s['address']}")
        for c in v["direct_calls"]:
            check(c["site_va"] in md and c["bytes"] in md,
                  f"trace md missing call site {c['site_va']} / {c['bytes']}")
        for text, rec in v["strings"].items():
            check(rec["va"] in md and text in md,
                  f"trace md missing string {text!r} / {rec['va']}")


def main() -> int:
    verify_manifest()
    check_json_files()
    verify_devicetree()
    verify_sptm_gapf()
    verify_sptm_violation()
    verify_patchdiff()
    verify_smartio_firmware()
    verify_smartio_dma()
    print(f"verified evidence bundle: {CHECK_COUNT} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
