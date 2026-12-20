#!/usr/bin/env python3
"""Generate deterministic, static-only evidence for the D84AP SPTM analysis.

All inputs are read-only.  The generator asserts the exact input SHA-256s and
re-derives every reported raw fact directly from the supplied images before
writing relative, sorted-key JSON under evidence/ and trace outputs under
.work/.  No device interaction, kernel R/W, KASLR leak or runtime value is
obtained here.
"""
from __future__ import annotations

import hashlib
import json
import os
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

SPTM_BASE = 0xFFFFFFF027004000
SPTM_GATE_VA = 0xFFFFFFF027101369
SPTM_MAP_SLOT_VA = 0xFFFFFFF027101380
DESC_TABLE_BASE = 0xFFFFFFF0270913A0
CLASS0_TABLE_VA = 0xFFFFFFF02701E8B8
CLASSFF_TABLE_VA = 0xFFFFFFF02701EC40
CLASS6_DESCRIPTOR_VA = 0xFFFFFFF027091440
CLASS7_DESCRIPTOR_VA = 0xFFFFFFF027091460

V_OLD = "27.0.1"
V_NEW = "27.2.1"

# name, relative path (from sptm/), expected size, expected sha256, uuid
INPUT_SPECS = [
    (
        "sptm_2701",
        "inputs/d84ap/v2701/sptm.t8122.release.bin",
        1212448,
        "057ebf185f43c6eee453f868cee4791a1ae2076497d1bc4bf73c0f837ca0e839",
        "ECD42FC1-59A0-3594-ABD1-9755A0A5D2DA",
    ),
    (
        "sptm_2721",
        "inputs/d84ap/v2721/sptm.t8122.release.bin",
        1212448,
        "d96bd1c8f454235051b9cca7802f6415c1838febe460a68f190888f029c7af55",
        "1A61BD1C-B182-305B-AF5B-7BF1DF6A584C",
    ),
    (
        "smartio_2701",
        "inputs/d84ap/v2701/SmartIOFirmware_ASCv6.bin",
        1140592,
        "3ae134fd6465d40bb2fe67a41fec22a13a6dd1ad7b4d692f9418762cc6e66a39",
        "B45CBA9A-0ABA-3339-88EC-9C01E59C7976",
    ),
    (
        "smartio_2721",
        "inputs/d84ap/v2721/SmartIOFirmware_ASCv6.bin",
        1140592,
        "a89c6534ba5509e41368b342404ad8d1f2203dab932fe20e7dbaac9ea4c7585f",
        "9556A6F5-789E-370C-B507-2787255C8D39",
    ),
    (
        "devicetree_2701",
        "inputs/d84ap/v2701/DeviceTree.d84ap.bin",
        293568,
        "684df728dd257c2e9a11c422277b1066c26b066b89aa8e539b06abcd5d17168b",
        None,
    ),
    (
        "devicetree_2721",
        "inputs/d84ap/v2721/DeviceTree.d84ap.bin",
        293528,
        "567a4398cb92946f5597b998926ceb5d42afd459acebb7d588c1aa4fca2999d4",
        None,
    ),
    (
        "kernelcache_2701",
        "../inputs/27.0.1_24A446.kernelcache.decoded",
        73023488,
        "71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243",
        "4060C064-49CF-CA7A-653B-8AE3B2524400",
    ),
    (
        "kernelcache_2721",
        "../inputs/27.2_24B119.kernelcache.decoded",
        73351168,
        "81d0d980adc3d05bbcfb013f2d2e676ef0ceea1974f664dc4f9d59c6dc01a254",
        "527E5CB5-555D-8E6C-5355-296208968DE6",
    ),
    (
        "kernelcache_symbols_2701",
        "../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json",
        3217920,
        "528c5033e32a5da68220a8e7968e8950deaf48f4fdccbe7b1181d99491a27f51",
        None,
    ),
    (
        "kernelcache_symbols_2721",
        "../inputs/27.2_24B119.kernelcache.decoded.symbols.json",
        3253081,
        "33080df8c65d5381c434e989b5b5153e677ddfbec79614db3553143d80147fb5",
        None,
    ),
]

SCOPE = {
    "static_analysis_only": True,
    "live_device_validation": False,
    "kernel_rw_primitive_available": False,
    "kaslr_leak_available": False,
    "runtime_values": "unknown; see docs/fill.md",
    "no_runtime_value_is_asserted": True,
}


def hx(value: int) -> str:
    return f"{value:#x}"


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def validate_inputs() -> tuple[list[dict], dict[str, MachO]]:
    records: list[dict] = []
    machos: dict[str, MachO] = {}
    for name, relpath, exp_size, exp_sha, exp_uuid in INPUT_SPECS:
        path = ROOT / relpath
        data = path.read_bytes()
        assert len(data) == exp_size, f"{name}: size {len(data)} != {exp_size}"
        got_sha = sha256_bytes(data)
        assert got_sha == exp_sha, f"{name}: sha256 {got_sha} != {exp_sha}"
        rec = {"name": name, "path": relpath, "sha256": got_sha, "size": len(data)}
        if name.startswith("devicetree_"):
            rec["format"] = "apple-devicetree-payload"
            records.append(rec)
            continue
        if not name.startswith("kernelcache_symbols_"):
            macho = MachO(path)
            if exp_uuid is not None:
                assert macho.uuid == exp_uuid, f"{name}: uuid {macho.uuid} != {exp_uuid}"
                rec["uuid"] = macho.uuid
            machos[name] = macho
        else:
            rec["format"] = "flat-json-symbol-map"
        records.append(rec)
    return records, machos


def write_json(relpath: str, obj: object) -> None:
    text = json.dumps(obj, indent=2, sort_keys=True, ensure_ascii=True) + "\n"
    assert "/home/" not in text and "/tmp/" not in text and "nottelling" not in text
    dest = ROOT / relpath
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(text, encoding="utf-8")


def write_text(relpath: str, text: str) -> None:
    assert "/home/" not in text and "/tmp/" not in text and "nottelling" not in text
    dest = ROOT / relpath
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(text, encoding="utf-8")


def section_record(m: MachO, seg: str, name: str) -> dict:
    sec = m.section(seg, name)
    assert sec is not None, f"missing section {seg},{name}"
    return {
        "addr": hx(sec.addr),
        "size": hx(sec.size),
        "offset": hx(sec.offset),
        "flags": hx(sec.flags),
        "sha256": sha256_bytes(m.section_bytes(seg, name)),
    }


def read_checked(m: MachO, va: int, raw_hex: str) -> bytes:
    raw = m.read_va(va, len(raw_hex) // 2)
    assert raw.hex() == raw_hex, f"{m.path}: {va:#x} is {raw.hex()}, expected {raw_hex}"
    return raw


def cstrings_in_section(m: MachO, seg: str, name: str, needle: bytes) -> list[int]:
    sec = m.section(seg, name)
    assert sec is not None
    data = m.section_bytes(seg, name)
    out = []
    start = 0
    target = needle + b"\0"
    while True:
        idx = data.find(target, start)
        if idx < 0:
            break
        out.append(sec.addr + idx)
        start = idx + 1
    return out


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
        assert va is not None
        out.append(va)
        start = idx + 1
    return out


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

DT_EXPECTED_COUNTS = {
    V_OLD: {
        "/device-tree": (23, 24),
        "/device-tree/baseband": None,
        "/device-tree/product": (99, 6),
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
        "/device-tree": (23, 24),
        "/device-tree/baseband": None,
        "/device-tree/product": (98, 6),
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


def prop_record(prop) -> dict:
    return {
        "length": prop.length,
        "is_string": bool(prop.is_string),
        "raw_len_field": hx(prop.raw_len_field),
        "value_hex": prop.value.hex(),
    }


def cstr_value(prop) -> str:
    return prop.value.split(b"\0", 1)[0].decode("latin1")


def gen_devicetree() -> dict:
    dts = {
        V_OLD: DeviceTree("inputs/d84ap/v2701/DeviceTree.d84ap.bin"),
        V_NEW: DeviceTree("inputs/d84ap/v2721/DeviceTree.d84ap.bin"),
    }
    versions: dict[str, dict] = {}
    walks: dict[str, list] = {}
    for ver, dt in dts.items():
        nodes = [(path, node) for path, node in dt.walk()]
        walks[ver] = nodes
        by_path = dict(nodes)
        assert len(nodes) == 379
        prop_count = sum(len(n.props) for _, n in nodes)
        str_count = sum(1 for _, n in nodes for p in n.props if p.is_string)
        raw_sum = sum(p.raw_len_field for _, n in nodes for p in n.props)
        if ver == V_OLD:
            assert prop_count == 4703 and str_count == 95 and raw_sum == 0x2F8001D2A6
        else:
            assert prop_count == 4702 and str_count == 95 and raw_sum == 0x2F8001D2A2

        target_nodes = {}
        for path in DT_TARGET_PATHS:
            assert path in by_path, f"{ver}: missing {path}"
            node = by_path[path]
            exp = DT_EXPECTED_COUNTS[ver][path]
            if exp is not None:
                assert (node.nprops, node.nchildren) == exp, (
                    f"{ver} {path}: {(node.nprops, node.nchildren)} != {exp}"
                )
            target_nodes[path] = {
                "offset": hx(node.offset),
                "nprops": node.nprops,
                "nchildren": node.nchildren,
                "properties": {p.name: prop_record(p) for p in node.props},
            }

        # Check the DART path nodes carry no string-flag properties.
        for path in [
            "/device-tree/arm-io/sio",
            "/device-tree/arm-io/sio/iop-sio-nub",
            "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
            "/device-tree/arm-io/dart-sio",
            "/device-tree/arm-io/dart-sio/mapper-sio",
            "/device-tree/arm-io/dart-sio/mapper-aes",
            "/device-tree/arm-io/dart-sio/mapper-admac",
            "/device-tree/arm-io/admac-sio",
            "/device-tree/arm-io/sgx",
        ]:
            assert not any(p.is_string for p in by_path[path].props), f"{ver} {path}: string flag"

        gmmu = {}
        for key in [
            "issue-gmmu-tlbis-at-retype",
            "verify-gmmu-tlbis-at-sync",
            "gmmu-tlbi-verification-reg",
            "gmmu-tlbi-verification-bit",
        ]:
            hits = []
            for path, node in nodes:
                for p in node.props:
                    if p.name == key:
                        hits.append({"path": path, **prop_record(p)})
            hits.sort(key=lambda item: item["path"])
            gmmu[key] = hits
        assert [h["path"] for h in gmmu["issue-gmmu-tlbis-at-retype"]] == [
            "/device-tree/arm-io/sgx"
        ]
        assert gmmu["issue-gmmu-tlbis-at-retype"][0]["value_hex"] == "01000000"
        assert gmmu["verify-gmmu-tlbis-at-sync"] == []
        assert gmmu["gmmu-tlbi-verification-reg"] == []
        assert gmmu["gmmu-tlbi-verification-bit"] == []

        by_phandle = {}
        for path, node in nodes:
            p = node.prop_map().get("AAPL,phandle")
            if p is not None and p.length == 4:
                val = p.as_u32()
                assert val not in by_phandle
                by_phandle[val] = path
        key_phandles = {
            "/device-tree/arm-io/sio": 0x67,
            "/device-tree/arm-io/sio/iop-sio-nub": 0x68,
            "/device-tree/arm-io/sio/iop-sio-nub/sio-dma": 0x69,
            "/device-tree/arm-io/dart-sio": 0x6A,
            "/device-tree/arm-io/dart-sio/mapper-sio": 0x6B,
            "/device-tree/arm-io/dart-sio/mapper-aes": 0x6C,
            "/device-tree/arm-io/dart-sio/mapper-admac": 0x6D,
            "/device-tree/arm-io/admac-sio": 0xEF,
        }
        for path, expected_ph in key_phandles.items():
            assert by_phandle.get(expected_ph) == path, f"{ver} phandle {expected_ph:#x}"
        resolutions = []
        for path in ["/device-tree/arm-io/sio", "/device-tree/arm-io/admac-sio"]:
            p = by_path[path].prop_map()["iommu-parent"]
            parent_ph = p.as_u32()
            resolutions.append(
                {
                    "node": path,
                    "property": "iommu-parent",
                    "value_hex": p.value.hex(),
                    "phandle": hx(parent_ph),
                    "resolved_node": by_phandle.get(parent_ph),
                }
            )
        assert resolutions[0]["resolved_node"] == "/device-tree/arm-io/dart-sio/mapper-sio"
        assert resolutions[1]["resolved_node"] == "/device-tree/arm-io/dart-sio/mapper-admac"

        root_props = by_path["/device-tree"].prop_map()
        prod_props = by_path["/device-tree/product"].prop_map()
        identity = {
            "root.target-type": cstr_value(root_props["target-type"]),
            "root.target-sub-type": cstr_value(root_props["target-sub-type"]),
            "root.compatible": cstr_value(root_props["compatible"]),
            "root.model": cstr_value(root_props["model"]),
            "product.unique-model": cstr_value(prod_props["unique-model"]),
            "product.product-description": cstr_value(prod_props["product-description"]),
            "product.product-name": cstr_value(prod_props["product-name"]),
            "product.sub-product-type": cstr_value(prod_props["sub-product-type"]),
            "product.fdr-product-type": cstr_value(prod_props["fdr-product-type"]),
        }
        assert identity == {
            "root.target-type": "D84",
            "root.target-sub-type": "D84AP",
            "root.compatible": "D84AP",
            "root.model": "iPhone16,2",
            "product.unique-model": "D84AP",
            "product.product-description": "iPhone 15 Pro Max",
            "product.product-name": "iPhone 15 Pro Max",
            "product.sub-product-type": "iPhone16,2",
            "product.fdr-product-type": "iPhone16,2",
        }

        versions[ver] = {
            "path": "inputs/d84ap/v2701/DeviceTree.d84ap.bin"
            if ver == V_OLD
            else "inputs/d84ap/v2721/DeviceTree.d84ap.bin",
            "sha256": sha256_bytes(dt.data),
            "size": len(dt.data),
            "node_count": len(nodes),
            "property_count": prop_count,
            "string_flagged_property_count": str_count,
            "raw_length_field_sum": hx(raw_sum),
            "identity": identity,
            "nodes": target_nodes,
            "gmmu_properties": gmmu,
            "selected_phandles": {hx(v): k for k, v in sorted(key_phandles.items(), key=lambda kv: kv[1])},
            "iommu_parent_resolution": resolutions,
        }

    # Property differences between the two trees.
    paths_a = [p for p, _ in walks[V_OLD]]
    paths_b = [p for p, _ in walks[V_NEW]]
    assert paths_a == paths_b
    diffs = []
    for path in paths_a:
        na = dict(walks[V_OLD])[path]
        nb = dict(walks[V_NEW])[path]
        pm_a = na.prop_map()
        pm_b = nb.prop_map()
        for name in sorted(set(pm_a) | set(pm_b)):
            pa = pm_a.get(name)
            pb = pm_b.get(name)
            if pa is None:
                diffs.append(
                    {
                        "path": path,
                        "name": name,
                        "kind": "b_only",
                        "b": prop_record(pb),
                    }
                )
            elif pb is None:
                diffs.append(
                    {
                        "path": path,
                        "name": name,
                        "kind": "a_only",
                        "a": prop_record(pa),
                    }
                )
            elif (
                pa.value != pb.value
                or pa.raw_len_field != pb.raw_len_field
                or pa.is_string != pb.is_string
            ):
                diffs.append(
                    {
                        "path": path,
                        "name": name,
                        "kind": "changed",
                        "a": prop_record(pa),
                        "b": prop_record(pb),
                    }
                )
    got_diff_keys = sorted((d["path"], d["name"], d["kind"]) for d in diffs)
    expected_diff_keys = sorted(
        [
            ("/device-tree", "time-stamp", "changed"),
            ("/device-tree", "device-tree-tag", "changed"),
            ("/device-tree/baseband", "imeisv", "changed"),
            ("/device-tree/product", "has-virtualization", "a_only"),
        ]
    )
    assert got_diff_keys == expected_diff_keys, got_diff_keys

    return {
        "schema": "sptm.devicetree.v1",
        "target": TARGET,
        "versions": versions,
        "property_differences": diffs,
        "property_difference_count": len(diffs),
        "scope": SCOPE,
        "notes": [
            "Parsed directly from D84AP DeviceTree payloads; all values are static firmware properties.",
            "Static topology shows dart-sio compatible with dart,t8110 and sio/admac-sio iommu-parent phandles resolving to mapper-sio/mapper-admac; this does not prove runtime registration.",
            "The GMMU/TLBI verification properties gated in 27.2.1 SPTM code are absent from both D84AP DeviceTrees; this is absence in firmware data, not a measured runtime value.",
        ],
    }


# ---------------------------------------------------------------------------
# SPTM GAPF layout and anchors


A_INSNS = {
    0xFFFFFFF0270C6024: ("08a54d39", "enable: ldrb w8,[x8,#0x369] (global gate byte)"),
    0xFFFFFFF0270C6028: ("28070036", "enable: tbz w8,#0 -> 0xfffffff0270c610c"),
    0xFFFFFFF0270C602C: ("68427039", "enable: ldrb w8,[x19,#0xc10] (per-state gate bit)"),
    0xFFFFFFF0270C6030: ("88010036", "enable: tbz w8,#0 -> 0xfffffff0270c6060"),
    0xFFFFFFF0270C6038: ("08c141f9", "enable: ldr x8,[x8,#0x380] (global map pointer)"),
    0xFFFFFFF0270C603C: ("695a7039", "enable: ldrb w9,[x19,#0xc16] (map index)"),
    0xFFFFFFF0270C6040: ("0911098b", "enable: add x9,x8,x9,lsl#4 (stride 0x10)"),
    0xFFFFFFF0270C6044: ("281d4079", "enable: ldrh w8,[x9,#0xe] (entry active count)"),
    0xFFFFFFF0270C6048: ("0a050011", "enable: add w10,w8,#1"),
    0xFFFFFFF0270C604C: ("2a1d0079", "enable: strh w10,[x9,#0xe]"),
    0xFFFFFFF0270C6050: ("29194079", "enable: ldrh w9,[x9,#0xc] (entry max)"),
    0xFFFFFFF0270C6054: ("3f212a6b", "enable: cmp w9,w10,uxth"),
    0xFFFFFFF0270C6058: ("638c0054", "enable: b.lo 0xfffffff0270c71e4"),
    0xFFFFFFF0270C605C: ("c8050035", "enable: cbnz w8,0xfffffff0270c6114"),
    0xFFFFFFF0270C5D7C: ("08f83ed5", "enable: mrs x8,S3_6_C15_C8_0"),
    0xFFFFFFF0270C5D80: ("e8a200b4", "enable: cbz x8,0xfffffff0270c71dc"),
    0xFFFFFFF0270C5D84: ("28fb3ed5", "enable: mrs x8,S3_6_C15_C11_1"),
    0xFFFFFFF0270C5DA0: ("68de2f91", "enable: add x8,x19,#0xbf7 (state lock byte)"),
    0xFFFFFFF0270C5DA4: ("097dea08", "enable: casab w10,w9,[x8]"),
    0xFFFFFFF0270C5DA8: ("5f010071", "enable: cmp w10,#0"),
    0xFFFFFFF0270C5DAC: ("a1a90054", "enable: b.ne 0xfffffff0270c72e0"),
    0xFFFFFFF0270C7B7C: ("08a54d39", "disable: ldrb w8,[x8,#0x369] (global gate byte)"),
    0xFFFFFFF0270C7B80: ("88060036", "disable: tbz w8,#0 -> 0xfffffff0270c7c50"),
    0xFFFFFFF0270C7B84: ("68427039", "disable: ldrb w8,[x19,#0xc10] (per-state gate bit)"),
    0xFFFFFFF0270C7B88: ("48010036", "disable: tbz w8,#0 -> 0xfffffff0270c7bb0"),
    0xFFFFFFF0270C7B90: ("08c141f9", "disable: ldr x8,[x8,#0x380] (global map pointer)"),
    0xFFFFFFF0270C7B94: ("695a7039", "disable: ldrb w9,[x19,#0xc16] (map index)"),
    0xFFFFFFF0270C7B98: ("0811098b", "disable: add x8,x8,x9,lsl#4 (stride 0x10)"),
    0xFFFFFFF0270C7B9C: ("091d4079", "disable: ldrh w9,[x8,#0xe] (entry active count)"),
    0xFFFFFFF0270C7BA0: ("29050051", "disable: sub w9,w9,#1"),
    0xFFFFFFF0270C7BA4: ("091d0079", "disable: strh w9,[x8,#0xe]"),
    0xFFFFFFF0270C7BA8: ("3f3d0072", "disable: tst w9,#0xffff"),
    0xFFFFFFF0270C7BAC: ("41daff54", "disable: b.ne 0xfffffff0270c76f4"),
}

B_INSNS = {
    0xFFFFFFF0270C6940: ("08f83ed5", "enable: mrs x8,S3_6_C15_C8_0"),
    0xFFFFFFF0270C6944: ("a8a900b4", "enable: cbz x8,0xfffffff0270c7e78"),
    0xFFFFFFF0270C6948: ("28fb3ed5", "enable: mrs x8,S3_6_C15_C11_1"),
    0xFFFFFFF0270C6BE8: ("08a54d39", "enable: ldrb w8,[x8,#0x369] (global gate byte)"),
    0xFFFFFFF0270C6BEC: ("c8060036", "enable: tbz w8,#0 -> 0xfffffff0270c6cc4"),
    0xFFFFFFF0270C6BF0: ("68427039", "enable: ldrb w8,[x19,#0xc10] (per-state gate bit)"),
    0xFFFFFFF0270C6BF4: ("48220036", "enable: tbz w8,#0 -> 0xfffffff0270c703c"),
    0xFFFFFFF0270C6BF8: ("08f83ed5", "enable: mrs x8,S3_6_C15_C8_0"),
    0xFFFFFFF0270C6BFC: ("286500b4", "enable: cbz x8,0xfffffff0270c78a0"),
    0xFFFFFFF0270C6C00: ("28fb3ed5", "enable: mrs x8,S3_6_C15_C11_1"),
    0xFFFFFFF0270C6C20: ("4ac141f9", "enable: ldr x10,[x10,#0x380] (global map pointer)"),
    0xFFFFFFF0270C6C24: ("6b5a7039", "enable: ldrb w11,[x19,#0xc16] (map index)"),
    0xFFFFFFF0270C6C28: ("6b050b8b", "enable: add x11,x11,x11,lsl#1 (index*3)"),
    0xFFFFFFF0270C6C2C: ("4a0d0b8b", "enable: add x10,x10,x11,lsl#3 (stride 0x18)"),
    0xFFFFFFF0270C6C30: ("4a410091", "enable: add x10,x10,#0x10 (per-entry lock)"),
    0xFFFFFFF0270C6C34: ("487de908", "enable: casab w9,w8,[x10]"),
    0xFFFFFFF0270C6C38: ("3f010071", "enable: cmp w9,#0"),
    0xFFFFFFF0270C6C3C: ("419e0054", "enable: b.ne 0xfffffff0270c8004"),
    0xFFFFFFF0270C6C40: ("68427039", "enable: ldrb w8,[x19,#0xc10] (post-entry-lock gate)"),
    0xFFFFFFF0270C6C44: ("68920036", "enable: tbz w8,#0 -> 0xfffffff0270c7e90"),
    0xFFFFFFF0270C6C4C: ("08c141f9", "enable: ldr x8,[x8,#0x380]"),
    0xFFFFFFF0270C6C50: ("695a7039", "enable: ldrb w9,[x19,#0xc16]"),
    0xFFFFFFF0270C6C54: ("2905098b", "enable: add x9,x9,x9,lsl#1 (index*3)"),
    0xFFFFFFF0270C6C58: ("080d098b", "enable: add x8,x8,x9,lsl#3 (stride 0x18)"),
    0xFFFFFFF0270C6C5C: ("091d4079", "enable: ldrh w9,[x8,#0xe] (active)"),
    0xFFFFFFF0270C6C60: ("0a194079", "enable: ldrh w10,[x8,#0xc] (max)"),
    0xFFFFFFF0270C6C64: ("3f010a6b", "enable: cmp w9,w10"),
    0xFFFFFFF0270C6C68: ("62920054", "enable: b.hs 0xfffffff0270c7eb4"),
    0xFFFFFFF0270C6C6C: ("2a050011", "enable: add w10,w9,#1"),
    0xFFFFFFF0270C6C70: ("0a1d0079", "enable: strh w10,[x8,#0xe]"),
    0xFFFFFFF0270C6C74: ("29580034", "enable: cbz w9,0xfffffff0270c7778"),
    0xFFFFFFF0270C6CAC: ("29410091", "enable: add x9,x9,#0x10 (entry lock)"),
    0xFFFFFFF0270C6CB0: ("ea0308aa", "enable: mov x10,x8"),
    0xFFFFFFF0270C6CB4: ("3ffdaa08", "enable: caslb w10,wzr,[x9]"),
    0xFFFFFFF0270C7FFC: ("00c0a052", "enable: mov w0,#0x6000000 (violation arg)"),
    0xFFFFFFF0270C8000: ("6bb60094", "enable: bl 0xfffffff0270f59ac (violation logger wrapper)"),
    0xFFFFFFF0270C83E0: ("68de2f91", "enable: add x8,x19,#0xbf7 (state lock byte)"),
    0xFFFFFFF0270C83E4: ("097dea08", "enable: casab w10,w9,[x8]"),
    0xFFFFFFF0270C88C0: ("08a54d39", "disable: ldrb w8,[x8,#0x369] (global gate byte)"),
    0xFFFFFFF0270C88C4: ("68050036", "disable: tbz w8,#0 -> 0xfffffff0270c8970"),
    0xFFFFFFF0270C88C8: ("68427039", "disable: ldrb w8,[x19,#0xc10] (per-state gate bit)"),
    0xFFFFFFF0270C88CC: ("88050036", "disable: tbz w8,#0 -> 0xfffffff0270c897c"),
    0xFFFFFFF0270C88D0: ("08f83ed5", "disable: mrs x8,S3_6_C15_C8_0"),
    0xFFFFFFF0270C88D4: ("480e00b4", "disable: cbz x8,0xfffffff0270c8a9c"),
    0xFFFFFFF0270C88D8: ("28fb3ed5", "disable: mrs x8,S3_6_C15_C11_1"),
    0xFFFFFFF0270C88F8: ("8ac141f9", "disable: ldr x10,[x10,#0x380]"),
    0xFFFFFFF0270C88FC: ("6b5a7039", "disable: ldrb w11,[x19,#0xc16]"),
    0xFFFFFFF0270C8908: ("4a410091", "disable: add x10,x10,#0x10 (entry lock)"),
    0xFFFFFFF0270C890C: ("487de908", "disable: casab w9,w8,[x10]"),
    0xFFFFFFF0270C8910: ("3f010071", "disable: cmp w9,#0"),
    0xFFFFFFF0270C8914: ("01320054", "disable: b.ne 0xfffffff0270c8f54"),
    0xFFFFFFF0270C8918: ("68427039", "disable: ldrb w8,[x19,#0xc10] (post-lock gate)"),
    0xFFFFFFF0270C891C: ("c8290036", "disable: tbz w8,#0 -> 0xfffffff0270c8e54"),
    0xFFFFFFF0270C8920: ("88c141f9", "disable: ldr x8,[x8,#0x380]"),
    0xFFFFFFF0270C8924: ("695a7039", "disable: ldrb w9,[x19,#0xc16]"),
    0xFFFFFFF0270C8928: ("2905098b", "disable: add x9,x9,x9,lsl#1"),
    0xFFFFFFF0270C892C: ("080d098b", "disable: add x8,x8,x9,lsl#3 (stride 0x18)"),
    0xFFFFFFF0270C8930: ("09ed4078", "disable: ldrh w9,[x8,#0xe]!"),
    0xFFFFFFF0270C8934: ("292a0034", "disable: cbz w9,0xfffffff0270c8e78"),
    0xFFFFFFF0270C8938: ("29050051", "disable: sub w9,w9,#1"),
    0xFFFFFFF0270C893C: ("09010079", "disable: strh w9,[x8]"),
    0xFFFFFFF0270C8940: ("3f3d0072", "disable: tst w9,#0xffff"),
    0xFFFFFFF0270C8A6C: ("3ffdaa08", "disable: caslb w10,wzr,[x9]"),
}

B_LOGTARGETS = {
    0xFFFFFFF0270C7E90: ("680240f9", "27.2.1 max-inconsistency log target"),
    0xFFFFFFF0270C8E78: ("680240f9", "27.2.1 counter-zero inconsistency log target"),
    0xFFFFFFF0270C8E54: ("680240f9", "27.2.1 config-inconsistency log target"),
}


def gen_sptm_gapf(machos: dict[str, MachO]) -> dict:
    versions = {}
    for ver, key, enable_va, enable_stop, disable_va, disable_stop in [
        (V_OLD, "sptm_2701", 0xFFFFFFF0270C5D34, 0xFFFFFFF0270C7334, 0xFFFFFFF0270C7620, 0xFFFFFFF0270C80C4),
        (V_NEW, "sptm_2721", 0xFFFFFFF0270C68F8, 0xFFFFFFF0270C8078, 0xFFFFFFF0270C8364, 0xFFFFFFF0270C8FC4),
    ]:
        m = machos[key]
        assert m.uuid is not None and m.sha256
        gate_file = m.read_va(SPTM_GATE_VA, 1)
        slot_file = m.read_va(SPTM_MAP_SLOT_VA, 8)
        assert gate_file == b"\x00" * 1
        assert slot_file == b"\x00" * 8
        if ver == V_OLD:
            insns = A_INSNS
            exp_enable = (1408, "7f2303d5", "31b50094", "a1ba0094", "7f2303d5")
            exp_disable = (681, "7f2303d5", "cdb10094", "66b40094", "7f2303d5")
            stride = "0x10"
            has_lock = False
            lock_off = None
            log_targets = {}
        else:
            insns = B_INSNS
            exp_enable = (1504, "7f2303d5", "4eb60094", "1ebc0094", "7f2303d5")
            exp_disable = (792, "7f2303d5", "7bb20094", "83b50094", "7f2303d5")
            stride = "0x18"
            has_lock = True
            lock_off = "0x10"
            log_targets = {
                hx(va): {"bytes": raw, "role": role}
                for va, (raw, role) in sorted(B_LOGTARGETS.items())
            }
            for va, (raw, _role) in B_LOGTARGETS.items():
                assert m.read_va(va, 4).hex() == raw

        def anchor(start: int, stop: int, expected: tuple) -> dict:
            count, first, last, pre, post = expected
            assert stop > start and (stop - start) % 4 == 0
            assert (stop - start) // 4 == count
            got = (
                m.read_va(start, 4).hex(),
                m.read_va(stop - 4, 4).hex(),
                m.read_va(start - 4, 4).hex(),
                m.read_va(stop, 4).hex(),
            )
            assert got == (first, last, pre, post), f"{ver}: anchor mismatch {got}"
            return {
                "start": hx(start),
                "stop": hx(stop),
                "instruction_count": count,
                "first_word_bytes": first,
                "last_word_bytes": last,
                "preceding_word_bytes": pre,
                "following_word_bytes": post,
            }

        verified = []
        for va, (raw, role) in sorted(insns.items()):
            verified.append(
                {"va": hx(va), "bytes": read_checked(m, va, raw).hex(), "role": role}
            )
        if ver == V_NEW:
            # Verify the violation dispatcher call target from raw BL.
            w = struct.unpack("<I", m.read_va(0xFFFFFFF0270C8000, 4))[0]
            assert (w & 0xFC000000) == 0x94000000
            imm = w & 0x03FFFFFF
            if imm & 0x02000000:
                imm -= 0x04000000
            assert 0xFFFFFFF0270C8000 + imm * 4 == 0xFFFFFFF0270F59AC

        versions[ver] = {
            "path": "inputs/d84ap/v2701/sptm.t8122.release.bin"
            if ver == V_OLD
            else "inputs/d84ap/v2721/sptm.t8122.release.bin",
            "sha256": m.sha256,
            "size": len(m.data),
            "uuid": m.uuid,
            "sections": {
                "__TEXT_EXEC,__text": section_record(m, "__TEXT_EXEC", "__text"),
                "__TEXT,__cstring": section_record(m, "__TEXT", "__cstring"),
                "__DATA,__data": section_record(m, "__DATA", "__data"),
                "__DATA,__bss": section_record(m, "__DATA", "__bss"),
            },
            "enable": anchor(enable_va, enable_stop, exp_enable),
            "disable": anchor(disable_va, disable_stop, exp_disable),
            "entry_stride": stride,
            "has_entry_lock": has_lock,
            "entry_lock_offset": lock_off,
            "file_bytes": {
                "global_gate_byte_va": hx(SPTM_GATE_VA),
                "global_gate_byte_hex": gate_file.hex(),
                "global_map_slot_va": hx(SPTM_MAP_SLOT_VA),
                "global_map_slot_hex": slot_file.hex(),
            },
            "verified_instructions": verified,
            "log_targets": log_targets,
        }

    return {
        "schema": "sptm.sptm_gapf.v1",
        "target": TARGET,
        "static_layout": {
            "image_base": hx(SPTM_BASE),
            "global_gate_va": hx(SPTM_GATE_VA),
            "global_gate_offset_from_image_base": hx(SPTM_GATE_VA - SPTM_BASE),
            "global_map_slot_va": hx(SPTM_MAP_SLOT_VA),
            "global_map_slot_offset_from_image_base": hx(SPTM_MAP_SLOT_VA - SPTM_BASE),
            "state_lock_offset": "0xbf7",
            "state_gate_offset": "0xc10",
            "state_map_index_offset": "0xc16",
            "entry_max_offset": "0xc",
            "entry_active_offset": "0xe",
            "entry_lock_offset_2721": "0x10",
            "violation_dispatch_wrapper_2721": "0xfffffff0270f59ac",
        },
        "versions": versions,
        "scope": SCOPE,
        "notes": [
            "All addresses are static link-time VAs. Runtime addresses require an unknown SPTM KASLR slide.",
            "Global gate byte and global map slot are zero in both file images; they are not interpreted as runtime values.",
            "27.0.1 uses stride 0x10 and has no per-entry lock; 27.2.1 uses stride 0x18 and per-entry lock at entry+0x10.",
            "Static gate byte semantics and runtime value are unresolved and are not modeled.",
        ],
    }


# ---------------------------------------------------------------------------
# SPTM violation tables and resolver anchors


DESC_EXPECTED = {
    V_OLD: {
        1: (0, 0),
        2: (0x1AEC8, 0x400000),
        3: (0x1AF98, 0x400000),
        4: (0x1B088, 0x800000),
        5: (0, 0),
        6: (0x1B208, 0x800000),
        7: (0, 0),
        8: (0x1B3A8, 0x13C00000),
        9: (0, 0),
    },
    V_NEW: {
        1: (0, 0),
        2: (0x1AEC8, 0x400000),
        3: (0x1AF98, 0x400000),
        4: (0x1B090, 0x800000),
        5: (0, 0),
        6: (0x1B210, 0x800000),
        7: (0, 0),
        8: (0x1B3B8, 0x13C00000),
        9: (0, 0),
    },
}


def read_cstr_checked(m: MachO, va: int) -> str:
    s = m.read_cstr(va)
    assert s is not None, f"{m.path}: no string at {va:#x}"
    return s


def extract_string_table(m: MachO, base_va: int, expected_entries: int | None) -> dict:
    entries = []
    idx = 0
    while True:
        va = base_va + idx * 8
        raw = m.read_va(va, 8)
        off, flags = struct.unpack("<II", raw)
        if off == 0 and flags == 0:
            terminator = hx(va)
            break
        string_va = SPTM_BASE + off
        entries.append(
            {
                "index": idx,
                "entry_va": hx(va),
                "string_offset": hx(off),
                "string_va": hx(string_va),
                "flags": hx(flags),
                "string": read_cstr_checked(m, string_va),
            }
        )
        idx += 1
        assert idx < 512
    if expected_entries is not None:
        assert len(entries) == expected_entries, (
            f"{base_va:#x}: {len(entries)} entries != {expected_entries}"
        )
    return {"base_va": hx(base_va), "entries": entries, "terminator_va": terminator}


def gen_sptm_violation(machos: dict[str, MachO]) -> dict:
    versions = {}
    anchors = {}
    for ver, key, class6_table_base, expected_class6_count, expected_desc in [
        (V_OLD, "sptm_2701", 0xFFFFFFF02701F268, 41, DESC_EXPECTED[V_OLD]),
        (V_NEW, "sptm_2721", 0xFFFFFFF02701F270, 42, DESC_EXPECTED[V_NEW]),
    ]:
        m = machos[key]
        descs = []
        for cls in range(1, 10):
            va = DESC_TABLE_BASE + (cls - 1) * 0x20
            raw = m.read_va(va, 0x20)
            low, high = struct.unpack_from("<II", raw, 8)
            assert (low, high) == expected_desc[cls], f"{ver} descriptor class {cls}"
            # Every descriptor flag byte is zero in both file images.
            assert raw[0] == 0
            descs.append(
                {
                    "class": cls,
                    "descriptor_va": hx(va),
                    "flag_byte": hx(raw[0]),
                    "raw_32_bytes": raw.hex(),
                    "low32_at_plus8": hx(low),
                    "high32_at_plus12": hx(high),
                    "u64_at_plus8": hx(low | (high << 32)),
                    "populated": bool(low or high),
                    "resolved_string_table_va": hx(SPTM_BASE + low + 0x60)
                    if (low or high)
                    else None,
                }
            )
        class6_desc = descs[5]
        assert class6_desc["descriptor_va"] == hx(CLASS6_DESCRIPTOR_VA)
        class6_table_va = SPTM_BASE + expected_desc[6][0] + 0x60
        assert class6_table_va == class6_table_base
        assert m.read_va(CLASS7_DESCRIPTOR_VA, 0x20) == b"\x00" * 0x20

        c0 = extract_string_table(m, CLASS0_TABLE_VA, 54)
        assert c0["terminator_va"] == "0xfffffff02701ea68"
        assert c0["entries"][0]["string"] == "VIOLATION_INVALID_PT"
        assert c0["entries"][52]["string"] == "VIOLATION_SIGN_ILLEGAL_KEY"
        assert c0["entries"][53]["string"] == "VIOLATION_AUTH_ILLEGAL_KEY"
        assert c0["entries"][53]["flags"] == "0x200000"
        assert all(e["flags"] == "0x100000" for e in c0["entries"][:53])

        # class 0xff: exactly three entries; the following qword is data, not an entry terminator.
        cff_entries = []
        for idx in range(3):
            va = CLASSFF_TABLE_VA + idx * 8
            off, flags = struct.unpack("<II", m.read_va(va, 8))
            cff_entries.append(
                {
                    "index": idx,
                    "entry_va": hx(va),
                    "string_offset": hx(off),
                    "string_va": hx(SPTM_BASE + off),
                    "flags": hx(flags),
                    "string": read_cstr_checked(m, SPTM_BASE + off),
                }
            )
        assert [e["string"] for e in cff_entries] == [
            "VIOLATION_INVALID_IO_PADDR",
            "VIOLATION_INVALID_DT_RANGE",
            "VIOLATION_INVALID_RESTRICTED_IO_PADDR",
        ]
        assert all(e["flags"] == "0x100000" for e in cff_entries)
        cff_follow_va = CLASSFF_TABLE_VA + 3 * 8
        cff_follow_raw = m.read_va(cff_follow_va, 8)
        assert cff_follow_raw != b"\x00" * 8
        cff = {
            "base_va": hx(CLASSFF_TABLE_VA),
            "entries": cff_entries,
            "following_qword_va": hx(cff_follow_va),
            "following_qword_hex": cff_follow_raw.hex(),
            "following_qword_is_not_an_entry": True,
        }

        c6 = extract_string_table(m, class6_table_base, expected_class6_count)
        if ver == V_OLD:
            assert c6["terminator_va"] == "0xfffffff02701f3b0"
            assert c6["entries"][0]["string"] == "VIOLATION_T8110_DART_RACE"
            assert c6["entries"][39]["string"] == "VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED"
            assert c6["entries"][40]["string"] == "CPUTRACE"
            assert c6["entries"][40]["flags"] == "0x200000"
            assert all(e["flags"] == "0x100000" for e in c6["entries"][:40])
            assert all("UNGANG_GAPF" not in e["string"] for e in c6["entries"])
            key_entry = {
                "class": 6,
                "index": 39,
                "string": c6["entries"][39]["string"],
                "string_va": c6["entries"][39]["string_va"],
                "flags": c6["entries"][39]["flags"],
            }
        else:
            assert c6["terminator_va"] == "0xfffffff02701f3c0"
            assert c6["entries"][0]["string"] == "VIOLATION_T8110_DART_RACE"
            assert c6["entries"][39]["string"] == "VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED"
            assert c6["entries"][40]["string"] == "VIOLATION_T8110_DART_UNGANG_GAPF_RACE"
            assert c6["entries"][40]["flags"] == "0x100000"
            assert c6["entries"][40]["string_va"] == "0xfffffff02700b0b1"
            assert c6["entries"][41]["string"] == "CPUTRACE"
            assert c6["entries"][41]["flags"] == "0x200000"
            assert all(e["flags"] == "0x100000" for e in c6["entries"][:41])
            key_entry = {
                "class": 6,
                "index": 40,
                "string": c6["entries"][40]["string"],
                "string_va": c6["entries"][40]["string_va"],
                "flags": c6["entries"][40]["flags"],
            }

        gmmu = {}
        if ver == V_OLD:
            exp_gmmu = {
                "issue-gmmu-tlbis-at-retype": ["0xfffffff027005b25"],
                "verify-gmmu-tlbis-at-sync": [],
                "gmmu-tlbi-verification-reg": [],
                "gmmu-tlbi-verification-bit": [],
                "enforce_iommu_id_valid": ["0xfffffff02701412b"],
            }
        else:
            exp_gmmu = {
                "issue-gmmu-tlbis-at-retype": ["0xfffffff027005c24"],
                "verify-gmmu-tlbis-at-sync": ["0xfffffff027005c3f"],
                "gmmu-tlbi-verification-reg": ["0xfffffff027005c59"],
                "gmmu-tlbi-verification-bit": ["0xfffffff027005d04"],
                "enforce_iommu_id_valid": ["0xfffffff0270145be"],
            }
        for text, exp_vas in exp_gmmu.items():
            got_vas = exact_cstring_vas(m, text)
            assert [hx(v) for v in got_vas] == exp_vas, f"{ver} {text}: {got_vas}"
            gmmu[text] = {"present": bool(got_vas), "vas": [hx(v) for v in got_vas]}

        if ver == V_OLD:
            res_va, wrap_va, log_va = 0xFFFFFFF0270F46B0, 0xFFFFFFF0270F47F4, 0xFFFFFFF0270F47B4
            guard_vas = [0xFFFFFFF0270F4754, 0xFFFFFFF0270F4758]
        else:
            res_va, wrap_va, log_va = 0xFFFFFFF0270F5868, 0xFFFFFFF0270F59AC, 0xFFFFFFF0270F596C
            guard_vas = [0xFFFFFFF0270F590C, 0xFFFFFFF0270F5910]
        resolver_bytes = (
            "7f2303d5f657bda9f44f01a9fd7b02a9fd830091ff032cd1f30302aaf40301aa"
        )
        wrapper_bytes = (
            "7f2303d5ff8300d1fd7b01a9fd430091e10302aaa8430091e80700f9a2430091"
        )
        logger_bytes = (
            "7f2303d5ff8300d1fd7b01a9fd430091a8430091e80700f9a14300912fffff97"
        )
        anchors[ver] = {
            "resolver": {"va": hx(res_va), "first_32_bytes": read_checked(m, res_va, resolver_bytes).hex()},
            "wrapper": {"va": hx(wrap_va), "first_32_bytes": read_checked(m, wrap_va, wrapper_bytes).hex()},
            "logger": {"va": hx(log_va), "first_32_bytes": read_checked(m, log_va, logger_bytes).hex()},
            "descriptor_guard": [
                {"va": hx(guard_vas[0]), "bytes": read_checked(m, guard_vas[0], "6c014039").hex(), "role": "ldrb w12,[x11] descriptor flag byte"},
                {"va": hx(guard_vas[1]), "bytes": read_checked(m, guard_vas[1], "0c020036").hex(), "role": "tbz w12,#0 descriptor flag test"},
            ],
        }

        versions[ver] = {
            "path": "inputs/d84ap/v2701/sptm.t8122.release.bin"
            if ver == V_OLD
            else "inputs/d84ap/v2721/sptm.t8122.release.bin",
            "sha256": m.sha256,
            "size": len(m.data),
            "uuid": m.uuid,
            "descriptor_table": {
                "base_va": hx(DESC_TABLE_BASE),
                "entry_stride": "0x20",
                "classes": descs,
                "class6_descriptor_va": hx(CLASS6_DESCRIPTOR_VA),
                "class7_descriptor_zero_va": hx(CLASS7_DESCRIPTOR_VA),
                "pointer_to_string_table_delta": "0x60",
                "all_descriptor_flag_bytes_zero_in_file": all(d["flag_byte"] == "0x0" for d in descs),
            },
            "class0_table": c0,
            "classff_table": cff,
            "class6_table": c6,
            "class6_gapf_mapping": key_entry,
            "resolver_anchors": anchors[ver],
            "gmmu_tlbi_strings": gmmu,
        }

    return {
        "schema": "sptm.sptm_violation.v1",
        "target": TARGET,
        "versions": versions,
        "dispatch_interpretation": {
            "static_string_table_evidence": "27.2.1 class 6 table entry index 40 is VIOLATION_T8110_DART_UNGANG_GAPF_RACE; 27.0.1 class 6 has 41 entries ending with index 40 CPUTRACE and no UNGANG_GAPF string.",
            "descriptor_flag_bytes_in_file": "zero for all classes 1..9 in both images",
            "resolver_guard": "resolver checks descriptor byte [+0] bit 0 before using the table pointer; runtime initialization of descriptor flags is unresolved from file images alone",
            "runtime_dispatch_proven": False,
            "claim_scope": "Static resolver/string-table mapping evidence only; it does not prove runtime class/index resolution or exploitability.",
            "gmmu_gate_evidence": "27.2.1 contains verify-gmmu-tlbis-at-sync, gmmu-tlbi-verification-reg and gmmu-tlbi-verification-bit strings absent from 27.0.1, while both D84AP DeviceTrees lack those properties; runtime verification enablement is not measured.",
        },
        "scope": SCOPE,
    }


# ---------------------------------------------------------------------------
# GAPF enable/disable patchdiff


def gen_patchdiff(machos: dict[str, MachO], function: str) -> dict:
    a_path = "inputs/d84ap/v2701/sptm.t8122.release.bin"
    b_path = "inputs/d84ap/v2721/sptm.t8122.release.bin"
    if function == "enable":
        a_start, a_stop = 0xFFFFFFF0270C5D34, 0xFFFFFFF0270C7334
        b_start, b_stop = 0xFFFFFFF0270C68F8, 0xFFFFFFF0270C8078
        exp_counts = (1408, 1504, 126, {"replace": 114, "insert": 8, "delete": 4})
        exp_ratio = 0.8173076923076923
    else:
        a_start, a_stop = 0xFFFFFFF0270C7620, 0xFFFFFFF0270C80C4
        b_start, b_stop = 0xFFFFFFF0270C8364, 0xFFFFFFF0270C8FC4
        exp_counts = (681, 792, 88, {"replace": 85, "insert": 3, "delete": 0})
        exp_ratio = 0.7970128988458928
    result = run_diff(
        a_path,
        a_start,
        a_stop,
        b_path,
        b_start,
        b_stop,
        engine="llvm",
        llvm_objdump=LLVM,
    )[0]
    assert result["a"]["binary"] == a_path and result["b"]["binary"] == b_path
    assert result["a"]["engine"] == "llvm" and result["b"]["engine"] == "llvm"
    assert result["a"]["instructions"] == exp_counts[0]
    assert result["b"]["instructions"] == exp_counts[1]
    assert result["changed_blocks"] == exp_counts[2]
    assert result["ratio"] == exp_ratio
    kinds: dict[str, int] = {"replace": 0, "insert": 0, "delete": 0}
    for block in result["blocks"]:
        kinds[block["tag"]] += 1
    assert kinds == exp_counts[3], kinds
    return {
        "schema": "sptm.gapf_patchdiff.v1",
        "function": function,
        "summary": {
            "a_instructions": exp_counts[0],
            "b_instructions": exp_counts[1],
            "ratio": result["ratio"],
            "changed_blocks": exp_counts[2],
            "block_kind_counts": kinds,
        },
        "diff": result,
        "scope": SCOPE,
    }


# ---------------------------------------------------------------------------
# SmartIO firmware static layout / delta / semantic diff


def raw_symtab_info(m: MachO) -> dict:
    ncmds = struct.unpack_from("<I", m.data, 16)[0]
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", m.data, off)
        if cmd == 2:
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", m.data, off + 8)
            return {
                "symoff": hx(symoff),
                "nsyms": nsyms,
                "stroff": hx(stroff),
                "strsize": strsize,
            }
        off += cmdsize
    raise AssertionError("LC_SYMTAB not found")


def bl_target_at(m: MachO, va: int) -> int:
    w = struct.unpack("<I", m.read_va(va, 4))[0]
    assert (w & 0xFC000000) == 0x94000000, f"{va:#x}: not BL"
    imm = w & 0x03FFFFFF
    if imm & 0x02000000:
        imm -= 0x04000000
    return va + imm * 4


def gen_smartio_firmware(machos: dict[str, MachO]) -> dict:
    a = machos["smartio_2701"]
    b = machos["smartio_2721"]
    versions = {}
    for ver, m in [(V_OLD, a), (V_NEW, b)]:
        syms = parse_symtab(m)
        groups = text_function_groups(syms)
        text_syms = [s for s in syms if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS]
        assert len(syms) == 154
        assert len(text_syms) == 65
        assert len(groups) == 60
        aliases = [
            {"addr": hx(addr), "names": names}
            for addr, names in sorted(groups.items())
            if len(names) > 1
        ]
        assert [x["addr"] for x in aliases] == ["0x8634", "0x86ac", "0x87c8"]
        by_name = {s.name: s for s in syms}
        expected_key_symbols = {
            "_RTK_thread_create": (0xC2A8, "__TEXT,__text"),
            "_RTK_abort": (0x19740 if ver == V_OLD else 0x19744, "__TEXT,__text"),
            "_RTK_enable_all_interrupts": (0x9198, "__TEXT,__text"),
            "_UUID": (0x1204, "__TEXT,__text"),
            "_SH_DATA_SEGS": (0x1244, "__TEXT,__text"),
        }
        key_symbols = {}
        for name, (exp_val, exp_sec) in expected_key_symbols.items():
            s = by_name[name]
            assert s.value == exp_val and s.section == exp_sec, (ver, name, s)
            key_symbols[name] = {"value": hx(s.value), "section": s.section}

        segments = []
        for seg in m.segments:
            segments.append(
                {
                    "name": seg.name,
                    "vmaddr": hx(seg.vmaddr),
                    "vmsize": hx(seg.vmsize),
                    "fileoff": hx(seg.fileoff),
                    "filesize": hx(seg.filesize),
                }
            )
        sections = []
        for sec in m.sections:
            sections.append(
                {
                    "segname": sec.segname,
                    "name": sec.name,
                    "addr": hx(sec.addr),
                    "size": hx(sec.size),
                    "offset": hx(sec.offset),
                    "flags": hx(sec.flags),
                    "sha256": sha256_bytes(m.section_bytes(sec.segname, sec.name)),
                }
            )
        assert len(sections) == 22 and len(segments) == 3

        csec = m.section("__TEXT", "__const")
        assert csec is not None
        cdata = m.section_bytes("__TEXT", "__const")
        version_string = (
            b"RTKit_release-3514.0.15.release"
            if ver == V_OLD
            else b"RTKit_armv8_chinook_Oz_flto-3514.40.18.release"
        )
        v_off = cdata.find(version_string)
        assert v_off == 0x284
        t1 = cdata.find(b"tTxEhTTR")
        t2 = cdata.find(b"tTDPhTTR")
        assert (t1, t2) == ((0x2A8, 0x2B8) if ver == V_OLD else (0x2B8, 0x2C8))
        assert csec.offset + v_off >= 0

        versions[ver] = {
            "path": "inputs/d84ap/v2701/SmartIOFirmware_ASCv6.bin"
            if ver == V_OLD
            else "inputs/d84ap/v2721/SmartIOFirmware_ASCv6.bin",
            "sha256": m.sha256,
            "size": len(m.data),
            "uuid": m.uuid,
            "segments": segments,
            "sections": sections,
            "symtab": raw_symtab_info(m),
            "symbols_total": len(syms),
            "text_symbols": len(text_syms),
            "unique_text_function_ranges": len(groups),
            "aliases": aliases,
            "key_symbols": key_symbols,
            "const_section": {
                "addr": hx(csec.addr),
                "size": hx(csec.size),
                "version_string_offset": hx(v_off),
                "version_string": version_string.decode("ascii"),
                "tail_strings": [
                    {"offset": hx(t1), "text": "tTxEhTTR"},
                    {"offset": hx(t2), "text": "tTDPhTTR"},
                ],
            },
        }

    # Embedded data blob in __text: [0x1204, 0x1294), file offset 0x2204.
    text_sec = a.section("__TEXT", "__text")
    assert text_sec is not None and text_sec.offset == 0x1000
    blob_file_off = text_sec.offset + 0x1204
    assert blob_file_off == 0x2204
    blob_a = a.data[blob_file_off : blob_file_off + 0x1294 - 0x1204]
    blob_b = b.data[blob_file_off : blob_file_off + 0x1294 - 0x1204]
    assert len(blob_a) == len(blob_b) == 0x90
    assert sha256_bytes(blob_a) == "e2e0b5fbbae3b34370df7800e3fe123232519ccefdb2ebb88551fb2ed1172132"
    assert sha256_bytes(blob_b) == "49fc5b71745c692bcaa4b16c17294c6a6ef8e61994a6cff9eab9fa0b30bc35bf"
    blob_diff = [
        {"offset": hx(i), "a": f"{x:02x}", "b": f"{y:02x}"}
        for i, (x, y) in enumerate(zip(blob_a, blob_b))
        if x != y
    ]
    assert len(blob_diff) == 17
    assert blob_diff[0] == {"offset": "0x8", "a": "c4", "b": "d4"}
    assert [int(d["offset"], 16) for d in blob_diff[1:]] == list(range(0x10, 0x20))
    blob = {
        "start_va": "0x1204",
        "end_exclusive_va": "0x1294",
        "file_offset": hx(blob_file_off),
        "size": 0x90,
        "sha256": {V_OLD: sha256_bytes(blob_a), V_NEW: sha256_bytes(blob_b)},
        "hex": {V_OLD: blob_a.hex(), V_NEW: blob_b.hex()},
        "differing_bytes": blob_diff,
        "differing_byte_count": len(blob_diff),
    }

    # Data qword deltas.
    qword_deltas = {}
    expected_q = {
        ("__TEXT", "_rtk_mtab"): (82, 74, {"+0x4": 74}, None),
        ("__DATA", "__const"): (139, 26, {"+0x4": 26}, None),
        ("__DATA", "__data"): (746, 286, {"+0x4": 274, "+0x20": 12}, 292),
    }
    for (seg, name), (exp_qwords, exp_diff, exp_deltas, exp_diff_bytes) in expected_q.items():
        da = a.section_bytes(seg, name)
        db = b.section_bytes(seg, name)
        assert len(da) == len(db) and len(da) % 8 == 0
        qa = struct.unpack(f"<{len(da) // 8}Q", da)
        qb = struct.unpack(f"<{len(db) // 8}Q", db)
        assert len(qa) == exp_qwords
        diffs = []
        delta_counts: dict[str, int] = {}
        for idx, (x, y) in enumerate(zip(qa, qb)):
            if x != y:
                delta = y - x
                key = f"+{delta:#x}" if delta >= 0 else f"-{abs(delta):#x}"
                delta_counts[key] = delta_counts.get(key, 0) + 1
                diffs.append({"index": idx, "a": hx(x), "b": hx(y), "delta": key})
        assert len(diffs) == exp_diff
        assert delta_counts == exp_deltas, (seg, name, delta_counts)
        differing_bytes = sum(1 for x, y in zip(da, db) if x != y)
        if exp_diff_bytes is not None:
            assert differing_bytes == exp_diff_bytes
        qword_deltas[f"{seg},{name}"] = {
            "a_section_sha256": sha256_bytes(da),
            "b_section_sha256": sha256_bytes(db),
            "qword_count": exp_qwords,
            "differing_qword_count": len(diffs),
            "delta_counts": delta_counts,
            "differing_byte_count": differing_bytes,
        }

    # Helper at 0x91a0 and direct BL call sites.
    helper_va = 0x91A0
    helper28 = "484238d51f057ef2a0000054084238d51f0140f2e0179f1ac0035fd6"
    helper_info = {}
    expected_calls = {
        V_OLD: [
            (0xC710, "a4f2ff97"),
            (0xE44C, "55ebff97"),
            (0xE624, "dfeaff97"),
            (0x11DB4, "fbdcff97"),
            (0x123E0, "70dbff97"),
            (0x13B70, "8cd5ff97"),
            (0x14628, "ded2ff97"),
            (0x16EC4, "b7c8ff97"),
            (0x1A3C4, "77bbff97"),
        ],
        V_NEW: [
            (0xC710, "a4f2ff97"),
            (0xC918, "22f2ff97"),
            (0xE450, "54ebff97"),
            (0xE628, "deeaff97"),
            (0x11DB8, "fadcff97"),
            (0x123E4, "6fdbff97"),
            (0x13B74, "8bd5ff97"),
            (0x1462C, "ddd2ff97"),
            (0x16EC8, "b6c8ff97"),
            (0x1A3C8, "76bbff97"),
        ],
    }
    for ver, m in [(V_OLD, a), (V_NEW, b)]:
        assert m.read_va(helper_va, 28).hex() == helper28
        next4 = m.read_va(helper_va + 28, 4).hex()
        assert next4 == ("9e420014" if ver == V_OLD else "9f420014")
        # Find every BL whose target is the helper.
        tsec = m.section("__TEXT", "__text")
        assert tsec is not None
        tbytes = m.section_bytes("__TEXT", "__text")
        sites = []
        for idx in range(0, len(tbytes) - 3, 4):
            w = struct.unpack_from("<I", tbytes, idx)[0]
            if (w & 0xFC000000) == 0x94000000:
                imm = w & 0x03FFFFFF
                if imm & 0x02000000:
                    imm -= 0x04000000
                if idx + imm * 4 == helper_va:
                    sites.append((idx, tbytes[idx : idx + 4].hex()))
        assert sites == expected_calls[ver], (ver, sites)
        helper_info[ver] = {
            "va": hx(helper_va),
            "bytes_28": helper28,
            "following_4_bytes": next4,
            "following_8_bytes": m.read_va(helper_va + 28, 8).hex(),
            "call_sites": [{"va": hx(va), "bytes": raw, "target": hx(helper_va)} for va, raw in sites],
            "call_site_count": len(sites),
        }

    # Layout-aware semantic diff (full result embedded for independent replay).
    sem = semantic_diff(
        versions[V_OLD]["path"], versions[V_NEW]["path"], llvm_objdump=LLVM
    )
    assert sem["schema"] == "sptm.smartio_semantic.v1"
    assert sem["layout"] == {
        "a_text_start": "0x0",
        "a_text_size": "0x1a4dc",
        "b_text_start": "0x0",
        "b_text_size": "0x1a4e0",
        "insertion_va": "0xc918",
        "insertion_size": "0x4",
        "data_blob_start": "0x1204",
        "data_blob_end_exclusive": "0x1294",
        "b_to_a_section_offsets": {
            "__TEXT,__cstring": "-0x4",
            "__TEXT,__const": "-0x10",
            "__TEXT,_rtk_mtab": "-0x20",
        },
    }
    assert sem["a"] == {
        "symbols_total": 154,
        "text_symbols": 65,
        "unique_function_ranges": 60,
        "raw_instructions": 26110,
        "normalized_instructions": 26097,
    }
    assert sem["b"] == {
        "symbols_total": 154,
        "text_symbols": 65,
        "unique_function_ranges": 60,
        "raw_instructions": 26111,
        "normalized_instructions": 26098,
    }
    assert sem["insertions"] == [
        {
            "canon_addr": "INSERT@0xc918",
            "function": "_RTK_thread_create",
            "function_offset": "0x670",
            "raw_addr": "0xc918",
            "raw_bits": "97fff222",
            "side": "B",
            "text": "bl ADDR:0x91a0",
        }
    ]
    assert sem["paired_instructions"] == 26097
    assert sem["equal_instructions"] == 26097
    assert sem["residual_count"] == 0 and sem["residual_differences"] == []
    naive = sem["naive_patchdiff"]
    assert naive["a_unique_function_ranges"] == 60
    assert naive["b_unique_function_ranges"] == 60
    assert naive["changed_function_count"] == 22
    assert naive["changed_block_count"] == 303
    assert naive["differing_instruction_count"] == 341
    changed_names = {
        n for item in naive["changed_functions"] for n in item["names"]
    }
    assert "_RTK_thread_create" in changed_names and "_RTK_abort" in changed_names
    for item in naive["changed_functions"]:
        if "_RTK_thread_create" in item["names"]:
            assert item["changed_blocks"] == 5 and item["differing_instructions"] == 6
        if "_RTK_abort" in item["names"]:
            assert item["changed_blocks"] == 9 and item["differing_instructions"] == 11

    return {
        "schema": "sptm.smartio_firmware.v1",
        "target": TARGET,
        "versions": versions,
        "data_blob": blob,
        "data_qword_deltas": qword_deltas,
        "helper_0x91a0": helper_info,
        "semantic_diff": sem,
        "semantic_summary": {
            "schema": sem["schema"],
            "layout": sem["layout"],
            "insertion_count": len(sem["insertions"]),
            "sole_insertion": sem["insertions"][0],
            "residual_count": sem["residual_count"],
            "paired_instructions": sem["paired_instructions"],
            "naive_changed_function_count": naive["changed_function_count"],
            "naive_changed_block_count": naive["changed_block_count"],
            "naive_differing_instruction_count": naive["differing_instruction_count"],
        },
        "scope": SCOPE,
        "notes": [
            "SmartIO firmware binary is distinct from the kernelcache AppleSmartIOControl/AppleT8110DART driver code.",
            "Layout-aware semantic comparison excludes embedded data blob [0x1204,0x1294) and canonicalizes moved section addresses; residual differences are zero and the sole insertion is BL @0xc918 inside _RTK_thread_create.",
            "Naive patchdiff.normalize_for_diff alone is insufficient: it reports 22 changed functions/303 changed blocks/341 differing instructions.",
        ],
    }


# ---------------------------------------------------------------------------
# Kernel SmartIO DMA path static trace


KERNEL_A_SYMBOLS = {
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
}

KERNEL_B_SYMBOLS = {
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
}

KERNEL_SYMBOL_NAMES = {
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
    V_OLD: {
        "map-range": 0xFFFFFFF0077A4527,
        "dmashim": 0xFFFFFFF0077A4792,
        "device-type": 0xFFFFFFF0077A483F,
        "enable-shim-power-gating": 0xFFFFFFF0077A46E7,
        "shim-power-gate": 0xFFFFFFF0077A4700,
    },
    V_NEW: {
        "map-range": 0xFFFFFFF0077B0F37,
        "dmashim": 0xFFFFFFF0077B11A2,
        "device-type": 0xFFFFFFF0077B124F,
        "enable-shim-power-gating": 0xFFFFFFF0077B10F7,
        "shim-power-gate": 0xFFFFFFF0077B1110,
    },
}

KERNEL_GLOBAL_TABLES = {
    V_OLD: (0xFFFFFFF0080904D8, "98d7d80000001000b846360400001000"),
    V_NEW: (0xFFFFFFF0080A2AC8, "e0d8d9000000100098073b0400001000"),
}

# (caller role, site VA, expected bytes, target role)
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


def gen_smartio_dma(machos: dict[str, MachO]) -> tuple[dict, str]:
    trace_versions = {}
    dt = DeviceTree("inputs/d84ap/v2701/DeviceTree.d84ap.bin")
    dt_nodes = dict(dt.walk())
    dt_link = {
        "devicetree": "inputs/d84ap/v2701/DeviceTree.d84ap.bin",
        "sio_node": "/device-tree/arm-io/sio",
        "sio_compatible": cstr_value(dt_nodes["/device-tree/arm-io/sio"].prop_map()["compatible"]),
        "sio_iommu_parent_phandle": hx(dt_nodes["/device-tree/arm-io/sio"].prop_map()["iommu-parent"].as_u32()),
        "resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-sio",
        "dart_node": "/device-tree/arm-io/dart-sio",
        "dart_compatible": cstr_value(dt_nodes["/device-tree/arm-io/dart-sio"].prop_map()["compatible"]),
        "dart_instance": cstr_value(dt_nodes["/device-tree/arm-io/dart-sio"].prop_map()["instance"]),
        "dart_options": hx(dt_nodes["/device-tree/arm-io/dart-sio"].prop_map()["dart-options"].as_u32()),
        "dart_page_size": hx(dt_nodes["/device-tree/arm-io/dart-sio"].prop_map()["page-size"].as_u32()),
        "sio_nub_node": "/device-tree/arm-io/sio/iop-sio-nub",
        "sio_nub_has_no_firmware_service_prop": "no-firmware-service" in dt_nodes["/device-tree/arm-io/sio/iop-sio-nub"].prop_map(),
        "sio_dma_node": "/device-tree/arm-io/sio/iop-sio-nub/sio-dma",
        "sio_dma_compatible": cstr_value(dt_nodes["/device-tree/arm-io/sio/iop-sio-nub/sio-dma"].prop_map()["compatible"]),
        "admac_sio_node": "/device-tree/arm-io/admac-sio",
        "admac_iommu_parent_phandle": hx(dt_nodes["/device-tree/arm-io/admac-sio"].prop_map()["iommu-parent"].as_u32()),
        "admac_resolved_mapper": "/device-tree/arm-io/dart-sio/mapper-admac",
    }

    for ver, kkey, skey, expected_syms in [
        (V_OLD, "kernelcache_2701", "kernelcache_symbols_2701", KERNEL_A_SYMBOLS),
        (V_NEW, "kernelcache_2721", "kernelcache_symbols_2721", KERNEL_B_SYMBOLS),
    ]:
        m = machos[kkey]
        sym_path = (
            "inputs/d84ap"  # placeholder overwritten below
        )
        sym_rel = (
            "../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json"
            if ver == V_OLD
            else "../inputs/27.2_24B119.kernelcache.decoded.symbols.json"
        )
        syms = load_symbols(sym_rel)
        assert len(syms) == (42860 if ver == V_OLD else 43287)
        symbols = []
        for role, va in sorted(expected_syms.items(), key=lambda kv: kv[1]):
            exp_name = KERNEL_SYMBOL_NAMES[role]
            got_name = syms.get(va)
            assert got_name == exp_name, (ver, role, hx(va), got_name, exp_name)
            symbols.append(
                {"role": role, "name": got_name, "address": hx(va), "has_symbol": got_name is not None}
            )

        strings = {}
        for text, va in sorted(KERNEL_STRINGS[ver].items()):
            got = m.read_cstr(va)
            assert got == text, (ver, text, va, got)
            all_vas = exact_cstring_vas(m, text)
            assert va in all_vas, (ver, text, hx(va), [hx(v) for v in all_vas])
            strings[text] = {
                "va": hx(va),
                "string": got,
                "occurrence_count": len(all_vas),
                "all_vas": [hx(v) for v in all_vas],
            }

        table_va, table_hex = KERNEL_GLOBAL_TABLES[ver]
        assert m.read_va(table_va, len(table_hex) // 2).hex() == table_hex

        calls = []
        for caller_role, site, raw_hex, target_role in KERNEL_CALLS[ver]:
            raw = m.read_va(site, 4)
            assert raw.hex() == raw_hex, (ver, hex(site), raw.hex(), raw_hex)
            target_va = expected_syms[target_role]
            got_target = bl_target_at(m, site)
            assert got_target == target_va, (ver, hex(site), hex(got_target), hex(target_va))
            caller_start = expected_syms[caller_role]
            assert caller_start <= site, (ver, caller_role, hex(site), hex(caller_start))
            calls.append(
                {
                    "caller_role": caller_role,
                    "caller_entry_va": hx(caller_start),
                    "site_va": hx(site),
                    "bytes": raw.hex(),
                    "target_role": target_role,
                    "target_va": hx(target_va),
                }
            )
        assert len(calls) == 21

        trace_versions[ver] = {
            "kernelcache": {
                "path": "../inputs/27.0.1_24A446.kernelcache.decoded"
                if ver == V_OLD
                else "../inputs/27.2_24B119.kernelcache.decoded",
                "sha256": m.sha256,
                "size": len(m.data),
                "uuid": m.uuid,
            },
            "symbols_json": {
                "path": sym_rel,
                "symbol_count": len(syms),
                "sha256": sha256_bytes((ROOT / sym_rel).read_bytes()),
                "size": (ROOT / sym_rel).stat().st_size,
            },
            "symbols": symbols,
            "strings": strings,
            "global_data_table": {"va": hx(table_va), "bytes_16": table_hex},
            "direct_calls": calls,
            "call_site_count": len(calls),
        }

    trace = {
        "schema": "sptm.smartio_trace.v1",
        "target": TARGET,
        "scope": SCOPE,
        "devicetree_static_link": dt_link,
        "versions": trace_versions,
        "observed_call_order": {
            "wrapper": [
                "OUTLINED_FUNCTION_0_3_primary (primary function at A 0xfffffff0096575a8 / B 0xfffffff00969d9f8; symbol _OUTLINED_FUNCTION_0_3)",
                "setupMapRanges",
                "sendTunables",
                "sendPSRegisters",
                "sendSIORegisters",
                "sendPowerConfig",
                "setupShims",
                "setupDevices",
            ],
            "dart_start": [
                "T8110DART_setup",
                "T8110DART_dartSetup",
                "T8110DART_dartSetupInstance",
                "T8110DART_apfSetupInstance",
                "T8110DART_gapfSetup",
            ],
        },
        "limits_and_unproven": [
            "No live device trace was captured; runtime registration of D84AP AppleSmartIOControl/SmartIO DMA through AppleT8110DART or SPTM validation is unproven.",
            "Direct BL call sites and symbols are static facts; indirect calls, vtable/PAC-dispatched targets, and runtime call paths are not resolved.",
            "The primary function at A 0xfffffff0096575a8 / B 0xfffffff00969d9f8 has only the synthetic symbol _OUTLINED_FUNCTION_0_3; the _getDARTMapping name is inferred from the matching .cold.1 symbol and call context, not directly exported.",
            "The D84AP DeviceTree node dart-sio declares dart,t8110 and mapper phandles; this is static firmware topology, not proof of runtime driver binding or SPTM awareness.",
            "SPTM violation metadata/table and GMMU/TLBI string evidence in evidence/sptm_violation.json is static; runtime descriptor flag initialization and gating are unresolved.",
            "No claim about exploitability, security outcome, or reachable runtime race is made.",
        ],
        "non_claims": [
            "No kernel R/W primitive is used or demonstrated.",
            "No KASLR slide or runtime kernel address is derived.",
            "SmartIOFirmware_ASCv6.bin is not the kernel driver; this trace concerns the kernelcache driver code.",
        ],
    }

    md = render_trace_markdown(trace)
    return trace, md


def render_trace_markdown(trace: dict) -> str:
    lines = []
    lines.append("# SmartIO DMA path static trace (D84AP / iPhone16,2 / iOS 27.0.1 vs 27.2.1)")
    lines.append("")
    lines.append("Static-only evidence generated from the verified D84AP firmware images and parent kernelcaches.")
    lines.append("No device trace, kernel R/W, KASLR slide, or runtime address is present.")
    lines.append("")
    lines.append("## Inputs")
    lines.append("")
    lines.append("| Version | Kernelcache path | SHA-256 | UUID | Symbols JSON |")
    lines.append("| --- | --- | --- | --- | --- |")
    for ver in [V_OLD, V_NEW]:
        v = trace["versions"][ver]
        k = v["kernelcache"]
        s = v["symbols_json"]
        lines.append(
            f"| {ver} | `{k['path']}` | `{k['sha256']}` | `{k['uuid']}` | `{s['path']}` (`{s['sha256']}`) |"
        )
    lines.append("")
    lines.append("## Static DeviceTree topology")
    lines.append("")
    dt = trace["devicetree_static_link"]
    lines.append(f"- Source: `{dt['devicetree']}`")
    lines.append(
        f"- `{dt['sio_node']}`: compatible `{dt['sio_compatible']}`, `iommu-parent` phandle `{dt['sio_iommu_parent_phandle']}` resolves to `{dt['resolved_mapper']}`."
    )
    lines.append(
        f"- `{dt['dart_node']}`: compatible `{dt['dart_compatible']}`, `instance` `{dt['dart_instance']}`, `dart-options` `{dt['dart_options']}`, `page-size` `{dt['dart_page_size']}`."
    )
    lines.append(
        f"- `{dt['sio_nub_node']}` has `no-firmware-service` property: `{str(dt['sio_nub_has_no_firmware_service_prop']).lower()}`; `{dt['sio_dma_node']}` compatible `{dt['sio_dma_compatible']}`."
    )
    lines.append(
        f"- `{dt['admac_sio_node']}`: `iommu-parent` phandle `{dt['admac_iommu_parent_phandle']}` resolves to `{dt['admac_resolved_mapper']}`."
    )
    lines.append("")
    lines.append("This is static firmware topology only; runtime driver binding and DMA registration are unproven.")
    lines.append("")
    lines.append("## Static kernel call trace")
    lines.append("")
    for ver in [V_OLD, V_NEW]:
        v = trace["versions"][ver]
        lines.append(f"### {ver}")
        lines.append("")
        lines.append("| Role | Symbol | Address |")
        lines.append("| --- | --- | --- |")
        for s in v["symbols"]:
            lines.append(
                f"| `{s['role']}` | `{s['name'] if s['name'] is not None else '(no symbol)'}` | `{s['address']}` |"
            )
        lines.append("")
        lines.append("Direct BL call sites (raw bytes, verified target):")
        lines.append("")
        lines.append("| Caller entry | Caller role | Site VA | Raw bytes | Target role | Target VA |")
        lines.append("| --- | --- | --- | --- | --- | --- |")
        for c in v["direct_calls"]:
            lines.append(
                f"| `{c['caller_entry_va']}` | `{c['caller_role']}` | `{c['site_va']}` | `{c['bytes']}` | `{c['target_role']}` | `{c['target_va']}` |"
            )
        lines.append("")
        lines.append("Static strings:")
        lines.append("")
        lines.append("| String | VA |")
        lines.append("| --- | --- |")
        for text, rec in sorted(v["strings"].items()):
            lines.append(f"| `{text}` | `{rec['va']}` |")
        lines.append("")
        lines.append(
            f"Global data table sample: `{v['global_data_table']['va']}` = `{v['global_data_table']['bytes_16']}` (raw bytes; runtime semantics unresolved)."
        )
        lines.append("")
    lines.append("## Limits and unproven points")
    lines.append("")
    for item in trace["limits_and_unproven"]:
        lines.append(f"- {item}")
    lines.append("")
    lines.append("## Non-claims")
    lines.append("")
    for item in trace["non_claims"]:
        lines.append(f"- {item}")
    lines.append("")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Manifest and main


def main() -> int:
    input_records, machos = validate_inputs()
    outputs: dict[str, object] = {}
    outputs["evidence/devicetree.json"] = gen_devicetree()
    outputs["evidence/sptm_gapf.json"] = gen_sptm_gapf(machos)
    outputs["evidence/sptm_violation.json"] = gen_sptm_violation(machos)
    outputs["evidence/patchdiff_enable_2701_vs_2721.json"] = gen_patchdiff(machos, "enable")
    outputs["evidence/patchdiff_disable_2701_vs_2721.json"] = gen_patchdiff(machos, "disable")
    outputs["evidence/smartio_firmware.json"] = gen_smartio_firmware(machos)
    trace, trace_md = gen_smartio_dma(machos)
    outputs["evidence/smartio_dma.json"] = {
        "schema": "sptm.smartio_dma.v1",
        "target": TARGET,
        "scope": SCOPE,
        "trace": trace,
        "summary": {
            "static_only": True,
            "runtime_validation": "none",
            "direct_call_sites_2701": trace["versions"][V_OLD]["call_site_count"],
            "direct_call_sites_2721": trace["versions"][V_NEW]["call_site_count"],
            "dart_static_node": trace["devicetree_static_link"]["dart_node"],
            "dart_compatible": trace["devicetree_static_link"]["dart_compatible"],
        },
        "limits_and_unproven": trace["limits_and_unproven"],
    }

    for relpath, obj in outputs.items():
        write_json(relpath, obj)
    # Trace outputs are deterministic derivatives of the verified kernel facts.
    write_json(".work/smartio_trace.json", trace)
    write_text(".work/smartio_trace.md", trace_md)

    output_paths = sorted(list(outputs) + [".work/smartio_trace.json", ".work/smartio_trace.md"])
    output_records = []
    for relpath in output_paths:
        data = (ROOT / relpath).read_bytes()
        output_records.append(
            {"path": relpath, "sha256": sha256_bytes(data), "size": len(data)}
        )
    manifest = {
        "schema": "sptm.evidence_manifest.v1",
        "generator": "tools/gen_evidence.py",
        "verifier": "tools/verify_evidence.py",
        "target": TARGET,
        "scope": SCOPE,
        "inputs": input_records,
        "outputs": output_records,
        "output_count": len(output_records),
        "notes": [
            "All paths are relative to sptm/; no timestamps, absolute paths, or live runtime values are included.",
            "Manifest excludes itself; every other generated evidence/trace file is listed with SHA-256 and size.",
            "Static analysis only: no live device validation, kernel R/W, or KASLR leak has occurred.",
        ],
    }
    write_json("evidence/manifest.json", manifest)
    print(f"wrote {len(output_records)} evidence/trace files plus evidence/manifest.json")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
