#!/usr/bin/env python3
"""Deterministic event-table, handler-table, GEXIT/GENTER and dispatcher report.

Reads only the two supplied D84AP SPTM Mach-O images through tools/macho.py.
The output contains no timestamps, host paths, environment data, or runtime
values inferred from file zeros.  Runtime unknowns are written as FILL:.
"""
from __future__ import annotations

import struct
import sys
from collections import Counter, defaultdict
from pathlib import Path

SPTM_DIR = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(SPTM_DIR / "tools"))
from macho import MachO  # noqa: E402

BASE = 0xFFFF_FFF0_2700_4000
TEMPLATE_TABLE = 0xFFFF_FFF0_2709_1FB0
TEXT_EXEC_START = 0xFFFF_FFF0_2709_8000

BUILD_SPECS = {
    "2701": {
        "path": SPTM_DIR / "inputs/d84ap/v2701/sptm.t8122.release.bin",
        "sha256_prefix": "057ebf185f43c6ee",
        "uuid": "ECD42FC1-59A0-3594-ABD1-9755A0A5D2DA",
        "shift": 0x0,
        "table_shift": 0x0,
        "name_shift": 0x0,
        "handler_shift": 0x0,
    },
    "2721": {
        "path": SPTM_DIR / "inputs/d84ap/v2721/sptm.t8122.release.bin",
        "sha256_prefix": "d96bd1c8f4542350",
        "uuid": "1A61BD1C-B182-305B-AF5B-7BF1DF6A584C",
        "shift": 0x10,
        "table_shift": 0x10,
        "name_shift": 0x493,
        "handler_shift": 0xEC4,
    },
}

TABLE_BASES = {
    "handler": 0xFFFF_FFF0_2701_F460,
    "domains": 0xFFFF_FFF0_2701_F578,
    "dispatch_ids": 0xFFFF_FFF0_2701_F5A0,
    "states": 0xFFFF_FFF0_2701_F640,
    "events": 0xFFFF_FFF0_2701_F6F8,
    "cells": 0xFFFF_FFF0_2701_F770,
}
TABLE_SHIFT_KEY = {
    "handler": "table_shift",
    "domains": "table_shift",
    "dispatch_ids": "table_shift",
    "states": "table_shift",
    "events": "table_shift",
    "cells": "table_shift",
}
NAME_TABLE_LENGTHS = {
    "domains": 5,
    "dispatch_ids": 20,
    "states": 23,
    "events": 15,
}
EXPECTED_DOMAIN_NAMES = [
    "SPTM_DOMAIN",
    "XNU_DOMAIN",
    "TXM_DOMAIN",
    "SK_DOMAIN",
    "XNU_HIB_DOMAIN",
]
EXPECTED_DISPATCH_ID_NAMES = [
    "SPTM_DISPATCH_TABLE_XNU_BOOTSTRAP",
    "SPTM_DISPATCH_TABLE_TXM_BOOTSTRAP",
    "SPTM_DISPATCH_TABLE_SK_BOOTSTRAP",
    "SPTM_DISPATCH_TABLE_T8110_DART_XNU",
    "SPTM_DISPATCH_TABLE_T8110_DART_SK",
    "SPTM_DISPATCH_TABLE_SART",
    "SPTM_DISPATCH_TABLE_NVME",
    "SPTM_DISPATCH_TABLE_UAT",
    "SPTM_DISPATCH_TABLE_SHART",
    "SPTM_DISPATCH_TABLE_CPUTRACE",
    "SPTM_DISPATCH_TABLE_HIB",
    "SPTM_DISPATCH_TABLE_GEN3_DART_XNU",
    "SPTM_DISPATCH_TABLE_GEN3_DART_SK",
    "SPTM_DISPATCH_TABLE_T6000_DART_XNU",
    "SPTM_DISPATCH_TABLE_T8020_DART_XNU",
    "SPTM_DISPATCH_TABLE_RESERVED2",
    None,
    None,
    None,
    None,
]
EXPECTED_STATE_NAMES = [
    "STATE_SPTM_BOOTSTRAP",
    "STATE_SK_BOOTSTRAP",
    "STATE_TXM_BOOTSTRAP",
    "STATE_SPTM_CALLED_BY_TXM_BOOTSTRAP",
    "STATE_SPTM_CALLED_BY_SK_BOOTSTRAP",
    "STATE_XNU",
    "STATE_XNU_GUEST",
    "STATE_XNU_HIB",
    "STATE_TXM_CALLED_BY_XNU",
    "STATE_TXM_SAVE_CONTEXT",
    "STATE_TXM_CALLED_BY_SPTM",
    "STATE_SPTM_CALLED_BY_XNU",
    "STATE_SPTM_CALLED_BY_XNU_HIB",
    "STATE_XNU_HANDLE_SPTM_EXCEPTION",
    "STATE_SPTM_CALLED_BY_TXM",
    "STATE_SPTM_CALLED_BY_SK",
    "STATE_SK_CALLED_BY_XNU",
    "STATE_SK_CALLED_BY_SPTM_HIB",
    "STATE_SK_EXCEPTION",
    "STATE_XNU_PANIC",
    "STATE_PANIC_SPTM_CALLED_BY_XNU",
    "STATE_DISPATCH_PANIC_SPIN",
    "STATE_SPTM_REENTERED_BY_XNU",
]
EXPECTED_EVENT_NAMES = [
    "EVENT_BOOTSTRAP_TXM",
    "EVENT_BOOTSTRAP_SK",
    "EVENT_CALL_SPTM",
    "EVENT_CALL_TXM",
    "EVENT_CALL_SK",
    "EVENT_RETURN",
    "EVENT_EXCEPTION",
    "EVENT_CONTEXT_SAVED",
    "EVENT_RESUME_SPTM",
    "EVENT_PANIC",
    "EVENT_RESUME_TO_PANIC_CALL",
    "EVENT_PANIC_SPIN",
    "EVENT_ENTER_GUEST",
    "EVENT_EXIT_GUEST",
    "EVENT_CALL_SPTM_HIB",
]

EXPECTED_HANDLER_COLS = {
    1: (0, 4, 5, 6),
    2: (0, 1, 2, 3),
    3: (0, 1, 2, 3),
}
EXPECTED_HANDLER_TARGETS_2701 = {
    0xFFFF_FFF0_270E_4510,
    0xFFFF_FFF0_270E_4658,
    0xFFFF_FFF0_270E_46A0,
    0xFFFF_FFF0_270E_4820,
    0xFFFF_FFF0_270E_483C,
    0xFFFF_FFF0_270E_4860,
    0xFFFF_FFF0_270E_48A4,
    0xFFFF_FFF0_270E_48DC,
    0xFFFF_FFF0_270E_48F8,
    0xFFFF_FFF0_270E_4918,
    0xFFFF_FFF0_270E_493C,
    0xFFFF_FFF0_270E_495C,
}

# Exact event-target groups for 27.0.1, checked against the decoded table.
EXPECTED_GROUPS_2701 = {
    0xFFFF_FFF0_270E_3734: {(0, 0)},
    0xFFFF_FFF0_270E_3720: {(0, 1)},
    0xFFFF_FFF0_2709_B550: {(0, 9), (2, 9), (3, 9), (4, 9)},
    0xFFFF_FFF0_2709_A2AC: {
        (1, 2), (2, 2), (5, 2), (5, 12), (5, 14),
        (6, 13), (7, 2), (8, 2), (16, 2), (19, 2),
    },
    0xFFFF_FFF0_2709_B050: {(1, 5)},
    0xFFFF_FFF0_2709_B59C: {(1, 9)},
    0xFFFF_FFF0_2709_AFB0: {(2, 5)},
    0xFFFF_FFF0_2709_AB48: {(3, 5), (14, 5)},
    0xFFFF_FFF0_2709_ABF0: {(4, 5), (15, 5)},
    0xFFFF_FFF0_2709_A038: {(5, 3), (11, 3)},
    0xFFFF_FFF0_2709_A16C: {(5, 4), (12, 4)},
    0xFFFF_FFF0_2709_B5E8: {
        (5, 11), (6, 11), (7, 11), (8, 11), (10, 11), (11, 11),
        (12, 11), (13, 11), (14, 11), (15, 11), (16, 11), (17, 11),
        (22, 11),
    },
    0xFFFF_FFF0_2709_A528: {
        (6, 5), (8, 5), (11, 5), (12, 5), (16, 5), (20, 5), (22, 5),
    },
    0xFFFF_FFF0_2709_A1CC: {(8, 6)},
    0xFFFF_FFF0_270E_3690: {
        (6, 6), (9, 7), (11, 6), (16, 7), (20, 6),
    },
    0xFFFF_FFF0_2709_AD6C: {(10, 5), (17, 5)},
    0xFFFF_FFF0_2709_A384: {(13, 2)},
    0xFFFF_FFF0_2709_A6A8: {(13, 8), (13, 10)},
    0xFFFF_FFF0_2709_B230: {(14, 9)},
    0xFFFF_FFF0_2709_B288: {(15, 9)},
    0xFFFF_FFF0_2709_B2AC: {(16, 9)},
    0xFFFF_FFF0_2709_B310: {(17, 9)},
    0xFFFF_FFF0_2709_B330: {
        (6, 9), (8, 9), (10, 9), (11, 9), (12, 9), (20, 9), (22, 9),
    },
}
EXPECTED_CHANGED_CELLS = {
    (0, 0): 0xFFFF_FFF0_270E_45F8,
    (0, 1): 0xFFFF_FFF0_270E_45E4,
    (6, 6): 0xFFFF_FFF0_270E_4554,
    (9, 7): 0xFFFF_FFF0_270E_4554,
    (11, 6): 0xFFFF_FFF0_270E_4554,
    (16, 7): 0xFFFF_FFF0_270E_4554,
    (20, 6): 0xFFFF_FFF0_270E_4554,
}

EXTRACT_RANGES = [
    (0xFFFF_FFF0_2709_A038, 0xFFFF_FFF0_2709_A474),
    (0xFFFF_FFF0_2709_A474, 0xFFFF_FFF0_2709_A6A8),
    (0xFFFF_FFF0_2709_A6A8, 0xFFFF_FFF0_2709_AB48),
    (0xFFFF_FFF0_2709_AB48, 0xFFFF_FFF0_2709_AF68),
    (0xFFFF_FFF0_2709_AF68, 0xFFFF_FFF0_2709_B0F8),
    (0xFFFF_FFF0_2709_B0F8, 0xFFFF_FFF0_2709_B550),
    (0xFFFF_FFF0_2709_B550, 0xFFFF_FFF0_2709_B710),
    (0xFFFF_FFF0_2709_C480, 0xFFFF_FFF0_2709_C5E8),
]
EXPECTED_GEXIT_ALIGNED = [
    0xFFFF_FFF0_2709_A5E4,
    0xFFFF_FFF0_2709_A8B8,
    0xFFFF_FFF0_2709_AA54,
    0xFFFF_FFF0_2709_AFAC,
    0xFFFF_FFF0_2709_B54C,
    0xFFFF_FFF0_2709_C5E0,
]
EXPECTED_GEXIT_UNALIGNED = {
    "2701": [
        0xFFFF_FFF0_270B_1AB6,
        0xFFFF_FFF0_270C_0426,
        0xFFFF_FFF0_270C_E17E,
        0xFFFF_FFF0_270C_EAA2,
        0xFFFF_FFF0_270C_F89E,
        0xFFFF_FFF0_270D_FF8A,
    ],
    "2721": [
        0xFFFF_FFF0_270B_241A,
        0xFFFF_FFF0_270C_0FEA,
        0xFFFF_FFF0_270C_EFDE,
        0xFFFF_FFF0_270C_F912,
        0xFFFF_FFF0_270D_0716,
        0xFFFF_FFF0_270E_0E56,
    ],
}
EXPECTED_POST_GEXIT = {
    0xFFFF_FFF0_2709_A5E4: 0xD503_249F,  # bti j
    0xFFFF_FFF0_2709_A8B8: 0xF100_043F,  # cmp x1, #1
    0xFFFF_FFF0_2709_AA54: 0xD503_245F,  # bti c
    0xFFFF_FFF0_2709_AFAC: 0xD503_249F,  # bti j
    0xFFFF_FFF0_2709_B54C: 0xD503_249F,  # bti j
    0xFFFF_FFF0_2709_C5E0: 0x0000_0000,  # zero word; terminal
}
EXPECTED_GENTER = 0xFFFF_FFF0_270A_4C2C
EXPECTED_POST_GENTER = 0xD503_245F  # bti c at 0xfffffff0270a4c30
EXPECTED_GENTER_BRANCH = {
    "2701": (0xFFFF_FFF0_270B_4BA4, 0xFFFF_FFF0_270A_4C30, 0x17FF_C023),
    "2721": (0xFFFF_FFF0_270B_5634, 0xFFFF_FFF0_270A_4C30, 0x17FF_BD7F),
}
EXPECTED_BOUNDARY_BRANCHES = [
    (0xFFFF_FFF0_2709_A790, 0xFFFF_FFF0_2709_A8BC, 0x5400_0961, "b.ne"),
    (0xFFFF_FFF0_2709_B32C, 0xFFFF_FFF0_2709_B2AC, 0x17FF_FFE0, "b"),
    (0xFFFF_FFF0_2709_B474, 0xFFFF_FFF0_2709_B5E8, 0x1400_005D, "b"),
    (0xFFFF_FFF0_2709_C47C, 0xFFFF_FFF0_2709_C478, 0x17FF_FFFF, "b"),
    (0xFFFF_FFF0_270F_8000, 0xFFFF_FFF0_2709_C144, 0x17FE_9051, "b"),
    (0xFFFF_FFF0_270F_8200, 0xFFFF_FFF0_2709_C37C, 0x17FE_905F, "b"),
]
EXPECTED_SETUP_WORDS = {
    0xFFFF_FFF0_270A_4C50: 0x9117_A042,  # add x2, x2, #0x5e8
    0xFFFF_FFF0_270A_4C54: 0xD51E_F822,  # msr s3_6_c15_c8_1, x2
}


def align_blocks(data: bytes, start: int, end: int):
    for off in range(start, end - 3, 4):
        yield off, struct.unpack_from("<I", data, off)[0]


def decode_branch(w: int, pc: int):
    if (w & 0xFC00_0000) == 0x1400_0000:
        imm = w & 0x03FF_FFFF
        if imm & (1 << 25):
            imm -= 1 << 26
        return "b", (pc + (imm << 2)) & 0xFFFF_FFFF_FFFF_FFFF
    if (w & 0xFC00_0000) == 0x9400_0000:
        imm = w & 0x03FF_FFFF
        if imm & (1 << 25):
            imm -= 1 << 26
        return "bl", (pc + (imm << 2)) & 0xFFFF_FFFF_FFFF_FFFF
    if (w & 0xFF00_0010) == 0x5400_0000:
        imm = (w >> 5) & 0x7FFFF
        if imm & (1 << 18):
            imm -= 1 << 19
        cond = ("eq", "ne", "cs", "cc", "mi", "pl", "vs", "vc",
                "hi", "ls", "ge", "lt", "gt", "le", "al", "nv")[w & 0xF]
        return f"b.{cond}", (pc + (imm << 2)) & 0xFFFF_FFFF_FFFF_FFFF
    if (w & 0x7E00_0000) == 0x3400_0000:
        imm = (w >> 5) & 0x7FFFF
        if imm & (1 << 18):
            imm -= 1 << 19
        return "cbz/cbnz", (pc + (imm << 2)) & 0xFFFF_FFFF_FFFF_FFFF
    if (w & 0x7E00_0000) == 0x3600_0000:
        imm = (w >> 5) & 0x3FFF
        if imm & (1 << 13):
            imm -= 1 << 14
        return "tbz/tbnz", (pc + (imm << 2)) & 0xFFFF_FFFF_FFFF_FFFF
    return None


def ptr_meta(q: int) -> str:
    if not q:
        return "zero"
    return (
        f"a={((q >> 63) & 1)} b={((q >> 62) & 1)} "
        f"next={((q >> 51) & 0x7FF):#05x} key={((q >> 49) & 3)} "
        f"addrdiv={((q >> 48) & 1)} div={((q >> 32) & 0xFFFF):#06x}"
    )


def decode_static(q: int) -> int:
    return BASE + (q & 0xFFFF_FFFF) if q else 0


def qword(m: MachO, va: int) -> int:
    return struct.unpack("<Q", m.read_va(va, 8))[0]


def word(m: MachO, va: int) -> int:
    return struct.unpack("<I", m.read_va(va, 4))[0]


class Report:
    def __init__(self):
        self.lines: list[str] = []
        self.checks: list[str] = []
        self.assert_count = 0

    def out(self, s: str = "") -> None:
        self.lines.append(s)

    def check(self, cond: bool, name: str) -> None:
        self.assert_count += 1
        if not cond:
            raise AssertionError(f"FAILED: {name}")
        self.checks.append(name)

    def eq(self, got, want, name: str) -> None:
        if got != want:
            raise AssertionError(f"FAILED: {name}: got {got!r}, want {want!r}")
        self.assert_count += 1
        self.checks.append(name)


def load_build(tag: str, rep: Report):
    spec = BUILD_SPECS[tag]
    m = MachO(spec["path"])
    rep.check(m.sha256.startswith(spec["sha256_prefix"]), f"{tag}: SHA-256 prefix")
    rep.eq(m.uuid, spec["uuid"], f"{tag}: UUID")
    seg0 = m.segments[0]
    rep.eq(seg0.name, "__TEXT", f"{tag}: first segment __TEXT")
    rep.eq(seg0.vmaddr, BASE, f"{tag}: __TEXT base")
    seg_exec = next(s for s in m.segments if s.name == "__TEXT_EXEC")
    rep.eq(seg_exec.vmaddr, TEXT_EXEC_START, f"{tag}: __TEXT_EXEC base")
    return {"tag": tag, "spec": spec, "macho": m, "seg_exec": seg_exec}


def read_names(rep: Report, ctx):
    tag, m, spec = ctx["tag"], ctx["macho"], ctx["spec"]
    tables = {}
    for name, n in NAME_TABLE_LENGTHS.items():
        base = TABLE_BASES[name] + spec[TABLE_SHIFT_KEY[name]]
        rows = []
        for i in range(n):
            raw = qword(m, base + 8 * i)
            target = decode_static(raw)
            text = m.read_cstr(target) if raw else None
            rows.append((raw, target, text))
        tables[name] = rows
    rep.eq([r[2] for r in tables["domains"]], EXPECTED_DOMAIN_NAMES,
           f"{tag}: domain names")
    rep.eq([r[2] for r in tables["dispatch_ids"]], EXPECTED_DISPATCH_ID_NAMES,
           f"{tag}: dispatch ID names")
    rep.eq([r[2] for r in tables["states"]], EXPECTED_STATE_NAMES,
           f"{tag}: state names")
    rep.eq([r[2] for r in tables["events"]], EXPECTED_EVENT_NAMES,
           f"{tag}: event names")
    return tables


def read_handler_table(rep: Report, ctx):
    tag, m, spec = ctx["tag"], ctx["macho"], ctx["spec"]
    base = TABLE_BASES["handler"] + spec[TABLE_SHIFT_KEY["handler"]]
    rows = []
    for r in range(5):
        row = []
        for c in range(7):
            raw = qword(m, base + r * 0x38 + c * 8)
            row.append((raw, decode_static(raw)))
        rows.append(row)
    nonzero_cols = {
        r: tuple(c for c in range(7) if rows[r][c][0])
        for r in range(5) if any(rows[r][c][0] for c in range(7))
    }
    rep.eq(nonzero_cols, EXPECTED_HANDLER_COLS, f"{tag}: handler row/column map")
    targets = {raw_dec[1] for row in rows for raw_dec in row if raw_dec[0]}
    want = (EXPECTED_HANDLER_TARGETS_2701 if tag == "2701"
            else {t + 0xEC4 for t in EXPECTED_HANDLER_TARGETS_2701})
    rep.eq(targets, want, f"{tag}: handler target set")
    for row in rows:
        for raw, target in row:
            if raw:
                rep.check(((raw >> 63) & 1) == 1, f"{tag}: handler auth bit set")
                rep.check((raw & 0xFFFF_FFFF) == (target - BASE),
                          f"{tag}: handler decoded target offset")
    return rows


def read_cells(rep: Report, ctx):
    tag, m, spec = ctx["tag"], ctx["macho"], ctx["spec"]
    base = TABLE_BASES["cells"] + spec[TABLE_SHIFT_KEY["cells"]]
    cells = {}
    for s in range(23):
        for e in range(15):
            off = base + s * 0x1E0 + e * 0x20
            vals = struct.unpack("<QQQQ", m.read_va(off, 0x20))
            cells[(s, e)] = {
                "raw": vals,
                "target": decode_static(vals[1]),
                "nonzero": any(vals),
            }
    nonzero = {k: v for k, v in cells.items() if v["nonzero"]}
    rep.eq(len(cells), 345, f"{tag}: event table slot count")
    rep.eq(len(nonzero), 69, f"{tag}: event nonzero cell count")
    rep.eq(Counter(v["raw"][3] for v in nonzero.values()),
           Counter({0: 54, 1: 14, 3: 1}), f"{tag}: q3 flags distribution")
    rep.eq([k for k, v in nonzero.items() if v["raw"][3] == 3],
           [(5, 3)], f"{tag}: sole q3==3 cell")
    allowed_targets = set(EXPECTED_GROUPS_2701)
    if tag == "2721":
        allowed_targets |= set(EXPECTED_CHANGED_CELLS.values())
    for k, v in nonzero.items():
        q0, q1, q2, q3 = v["raw"]
        rep.check(q0 < 0x17, f"{tag}: q0 next state range {k}")
        rep.check(q2 <= 4, f"{tag}: q2 domain selector range {k}")
        rep.check((q1 >> 63) & 1 == 1, f"{tag}: q1 auth metadata {k}")
        rep.check(((q1 >> 32) & 0xFFFF) == 0xD7E1,
                  f"{tag}: q1 diversity metadata {k}")
        rep.check(v["target"] in allowed_targets, f"{tag}: target group {k}")
    groups = defaultdict(set)
    for (s, e), v in nonzero.items():
        groups[v["target"]].add((s, e))
    if tag == "2701":
        want_groups = EXPECTED_GROUPS_2701
    else:
        want_groups = defaultdict(set)
        for target, slots in EXPECTED_GROUPS_2701.items():
            for slot in slots:
                want_groups[EXPECTED_CHANGED_CELLS.get(slot, target)].add(slot)
        want_groups = dict(want_groups)
    rep.eq(dict(groups), want_groups, f"{tag}: exact event target groups")
    return cells


def render_names(rep: Report, tag: str, tables):
    for name in ("domains", "dispatch_ids", "states", "events"):
        rows = tables[name]
        rep.out(f"[{tag}] {name} table ({len(rows)} entries)")
        for i, (raw, target, text) in enumerate(rows):
            if raw:
                rep.out(
                    f"  [{i:2d}] raw={raw:#018x} target={target:#018x} "
                    f"str={text!r} meta=({ptr_meta(raw)})"
                )
            else:
                rep.out(f"  [{i:2d}] raw=0x0000000000000000 target=0x0 str=None meta=(zero)")
        rep.out()


def render_handler(rep: Report, tag: str, rows):
    rep.out(f"[{tag}] handler table 5x7 stride 0x38 (12 nonzero of 35)")
    for r, row in enumerate(rows):
        for c, (raw, target) in enumerate(row):
            if raw:
                rep.out(
                    f"  [{r},{c}] raw={raw:#018x} target={target:#018x} "
                    f"meta=({ptr_meta(raw)})"
                )
            else:
                rep.out(f"  [{r},{c}] zero")
    rep.out()


def render_cells_all(rep: Report, tag: str, cells):
    rep.out(f"[{tag}] full event table 23 states x 15 events = 345 slots")
    for s in range(23):
        for e in range(15):
            v = cells[(s, e)]
            q0, q1, q2, q3 = v["raw"]
            if v["nonzero"]:
                rep.out(
                    f"  [{s:02d},{e:02d}] q0={q0:#018x} q1={q1:#018x} "
                    f"q2={q2:#018x} q3={q3:#018x} target={v['target']:#018x}"
                )
            else:
                rep.out(
                    f"  [{s:02d},{e:02d}] q0=0x0000000000000000 "
                    "q1=0x0000000000000000 q2=0x0000000000000000 "
                    "q3=0x0000000000000000 target=0x0"
                )
    rep.out()


def render_cells_nonzero(rep: Report, tag: str, cells):
    nonzero = {k: v for k, v in cells.items() if v["nonzero"]}
    groups = defaultdict(list)
    for (s, e), v in sorted(nonzero.items()):
        groups[v["target"]].append((s, e))
    rep.out(f"[{tag}] 69 nonzero event cells (q0=next state, q1=+8 target, "
            "q2=+0x10 domain selector, q3=+0x18 flags)")
    for (s, e), v in sorted(nonzero.items()):
        q0, q1, q2, q3 = v["raw"]
        rep.out(
            f"  [{s:02d},{e:02d}] state={EXPECTED_STATE_NAMES[s]} "
            f"event={EXPECTED_EVENT_NAMES[e]} q0={q0:#x} q1={q1:#018x} "
            f"q2={q2:#x} q3={q3:#x} target={v['target']:#018x} "
            f"meta=({ptr_meta(q1)})"
        )
    rep.out()
    rep.out(f"[{tag}] event target groups ({len(groups)} unique targets)")
    for target in sorted(groups):
        slots = sorted(groups[target])
        coord = " ".join(f"({s},{e})" for s, e in slots)
        rep.out(f"  target={target:#018x} count={len(slots)} cells={coord}")
    rep.out()


def template_bytes(ctx):
    m = ctx["macho"]
    return [m.read_va(TEMPLATE_TABLE + row * 0x40 + 0x20, 1)[0]
            for row in range(8)]


def scan_gexit_genter(ctx):
    m, tag = ctx["macho"], ctx["tag"]
    seg = ctx["seg_exec"]
    data = m.data
    start, end = seg.fileoff, seg.fileoff + seg.filesize
    aligned_gexit, aligned_genter, imm_nonzero = [], [], []
    for off, w in align_blocks(data, start, end):
        va = seg.vmaddr + (off - start)
        if w == 0x0020_1400:
            aligned_gexit.append(va)
        if w == 0x0020_1420:
            aligned_genter.append(va)
        if (w & 0xFFFF_FFE0) == 0x0020_1420 and w != 0x0020_1420:
            imm_nonzero.append((va, w))
    unaligned_gexit, unaligned_genter = [], []
    for pat, out in ((b"\x00\x14\x20\x00", unaligned_gexit),
                     (b"\x20\x14\x20\x00", unaligned_genter)):
        pos = start
        while True:
            pos = data.find(pat, pos, end)
            if pos < 0:
                break
            va = seg.vmaddr + (pos - start)
            if (va & 3) != 0:
                out.append(va)
            pos += 1
    post = {va: word(m, va + 4) for va in aligned_gexit}
    return {
        "aligned_gexit": aligned_gexit,
        "unaligned_gexit": unaligned_gexit,
        "aligned_genter": aligned_genter,
        "unaligned_genter": unaligned_genter,
        "imm_nonzero": imm_nonzero,
        "post": post,
    }


def collect_entry_refs(ctx):
    m, seg = ctx["macho"], ctx["seg_exec"]
    ranges = EXTRACT_RANGES
    entries = {}
    for lo, hi in ranges:
        for va in range(lo, hi, 4):
            w = word(m, va)
            if w in (0xD503_249F, 0xD503_245F, 0xD503_237F):
                entries[va] = {
                    0xD503_249F: "bti j",
                    0xD503_245F: "bti c",
                    0xD503_237F: "pacibsp",
                }[w]
    refs = []
    data = m.data
    start, end = seg.fileoff, seg.fileoff + seg.filesize
    for off, w in align_blocks(data, start, end):
        pc = seg.vmaddr + (off - start)
        dec = decode_branch(w, pc)
        if not dec:
            continue
        kind, tgt = dec
        if any(lo <= tgt < hi for lo, hi in ranges):
            if not any(lo <= pc < hi for lo, hi in ranges):
                refs.append((pc, kind, tgt))
                continue
        if pc in {x[0] for x in EXPECTED_BOUNDARY_BRANCHES}:
            refs.append((pc, kind, tgt))
    return entries, refs


def main():
    rep = Report()
    rep.out("D84AP SPTM event table, dispatcher, GEXIT/GENTER deterministic report")
    rep.out("=" * 76)
    rep.out("Generated by .work/gen_event_table_report.py using tools/macho.py only.")
    rep.out("Static file-image analysis only; no live device, no runtime values.")
    rep.out("All runtime unknowns are FILL: and are never replaced by file zeros.")
    rep.out("")

    builds = {tag: load_build(tag, rep) for tag in ("2701", "2721")}
    names = {tag: read_names(rep, builds[tag]) for tag in builds}
    handlers = {tag: read_handler_table(rep, builds[tag]) for tag in builds}
    cells = {tag: read_cells(rep, builds[tag]) for tag in builds}
    tbytes = {tag: template_bytes(builds[tag]) for tag in builds}
    scans = {tag: scan_gexit_genter(builds[tag]) for tag in builds}
    entries = {}
    ext_refs = {}
    for tag in builds:
        entries[tag], ext_refs[tag] = collect_entry_refs(builds[tag])

    rep.out("1. Binary identity and table bases")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        ctx, spec = builds[tag], BUILD_SPECS[tag]
        m = ctx["macho"]
        rep.out(f"[{tag}] sha256={m.sha256}")
        rep.out(f"[{tag}] uuid={m.uuid}")
        rep.out(f"[{tag}] __TEXT base={BASE:#018x} file_size={len(m.data):#x}")
        rep.out(f"[{tag}] table base shift=+{spec['shift']:#x}")
        for name in ("handler", "domains", "dispatch_ids", "states", "events", "cells"):
            va = TABLE_BASES[name] + spec[TABLE_SHIFT_KEY[name]]
            rep.out(f"[{tag}] {name}_table_va={va:#018x}")
        rep.out(f"[{tag}] template_table_va={TEMPLATE_TABLE:#018x} "
                f"domain_file_bytes={[hex(x) for x in tbytes[tag]]}")
    rep.out("  template row domain source byte at template+row*0x40+0x20 is "
            "0x00 in both file images; runtime domain is FILL:.")
    rep.eq(tbytes["2701"], [0] * 8, "2701: template domain file bytes zero")
    rep.eq(tbytes["2721"], [0] * 8, "2721: template domain file bytes zero")
    for tag in ("2701", "2721"):
        rep.eq(builds[tag]["macho"].segments[1].name, "__DATA_CONST",
               f"{tag}: second segment __DATA_CONST")
    rep.out()

    rep.out("2. Full name tables: raw qwords and decoded static string targets")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        render_names(rep, tag, names[tag])

    rep.out("3. Handler table 5x7, raw qwords and decoded static targets")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        render_handler(rep, tag, handlers[tag])

    rep.out("4. Full event tables (all 345 cells per build)")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        render_cells_all(rep, tag, cells[tag])

    rep.out("5. Nonzero event cells (69 per build) and target groups")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        render_cells_nonzero(rep, tag, cells[tag])

    rep.out("6. Cross-build identity and exact 27.0.1 -> 27.2.1 diff")
    rep.out("-" * 76)
    for name in ("domains", "dispatch_ids", "states", "events"):
        a, b = names["2701"][name], names["2721"][name]
        for i, (ra, rb) in enumerate(zip(a, b)):
            rep.eq(ra[2], rb[2], f"name {name}[{i}] string identical")
            if ra[0]:
                rep.eq(ra[0] >> 32, rb[0] >> 32,
                       f"name {name}[{i}] high metadata identical")
                rep.eq((rb[0] & 0xFFFF_FFFF) - (ra[0] & 0xFFFF_FFFF), 0x493,
                       f"name {name}[{i}] raw low32 delta +0x493")
    for r in range(5):
        for c in range(7):
            ra, ta = handlers["2701"][r][c]
            rb, tb = handlers["2721"][r][c]
            rep.eq(bool(ra), bool(rb), f"handler[{r},{c}] occupancy identical")
            if ra:
                rep.eq(ra >> 32, rb >> 32, f"handler[{r},{c}] high metadata identical")
                rep.eq((rb & 0xFFFF_FFFF) - (ra & 0xFFFF_FFFF), 0xEC4,
                       f"handler[{r},{c}] target delta +0xec4")
                rep.eq(tb, ta + 0xEC4, f"handler[{r},{c}] decoded target +0xec4")
    changed = []
    for key in cells["2701"]:
        a, b = cells["2701"][key], cells["2721"][key]
        rep.eq(a["nonzero"], b["nonzero"], f"cell {key} occupancy identical")
        if not a["nonzero"]:
            rep.eq(b["raw"], a["raw"], f"cell {key} zero slot identical")
            continue
        rep.eq(a["raw"][0], b["raw"][0], f"cell {key} q0 identical")
        rep.eq(a["raw"][2], b["raw"][2], f"cell {key} q2 identical")
        rep.eq(a["raw"][3], b["raw"][3], f"cell {key} q3 identical")
        rep.eq(a["raw"][1] >> 32, b["raw"][1] >> 32,
               f"cell {key} q1 high metadata identical")
        delta = (b["raw"][1] & 0xFFFF_FFFF) - (a["raw"][1] & 0xFFFF_FFFF)
        if delta != 0:
            rep.eq(delta, 0xEC4, f"cell {key} q1 delta +0xec4")
            changed.append(key)
    rep.eq(sorted(changed), sorted(EXPECTED_CHANGED_CELLS),
           "exactly seven event cells changed")
    for key, want_target in sorted(EXPECTED_CHANGED_CELLS.items()):
        rep.eq(cells["2721"][key]["target"], want_target,
               f"changed cell {key} new static target")
    rep.out("Name raw low32 targets shift by +0x493 in 27.2.1; decoded names identical.")
    rep.out("Handler targets: all 12 nonzero targets shift by +0xec4.")
    rep.out("Event cells: 62 nonzero cells raw-identical; exactly 7 cells differ only "
            "in q1 low32/target with delta +0xec4; all zero slots identical.")
    for key, want_target in sorted(EXPECTED_CHANGED_CELLS.items()):
        old = cells["2701"][key]["target"]
        oldraw = cells["2701"][key]["raw"][1]
        newraw = cells["2721"][key]["raw"][1]
        rep.out(f"  changed cell={key} 2701_raw={oldraw:#018x} "
                f"target={old:#018x} -> 2721_raw={newraw:#018x} "
                f"target={want_target:#018x}")
    rep.out()

    rep.out("7. Dispatcher, token, handler-selector and table semantics [STATIC]")
    rep.out("-" * 76)
    rep.out("  Source: annotated disassembly of 27.0.1 0x270e2e9c..0x270e3690;")
    rep.out("  27.2.1 dispatch code shifts by +0xec4 (entry 0x270e30cc -> 0x270e3f90),")
    rep.out("  table bases shift +0x10, handler targets +0xec4. Exact runtime values")
    rep.out("  of globals, heap tables, per-CPU context and authenticated pointers are FILL:.")
    rep.out("")
    rep.out("  7.1 Event table cell layout and dispatch entry [STATIC]")
    rep.out("    - Cell address = cells_base + state*0x1e0 + event*0x20;")
    rep.out("      cells_base=0xfffffff02701f770 (27.2.1 0xfffffff02701f780).")
    rep.out("    - Cell q0 byte0 = next state (<0x17); q1 = target at +8 (auth qword,")
    rep.out("      nonzero, low32 decodes with __TEXT base); q2 byte0 = domain selector")
    rep.out("      at +0x10; q3 = flags qword at +0x18 (bit0 token-derived path,")
    rep.out("      bit1 per-CPU/hop path).")
    rep.out("    - Dispatch entry 0x270e30cc: reads S3_6_C15_C8_0; if zero uses")
    rep.out("      TPIDR_EL2 as context pointer, else S3_6_C15_C11_1. Reads state byte")
    rep.out("      [ctx+0xb30], requires <0x17; event id x0 < 0xf. Cell address applies")
    rep.out("      dyld auth-rebase XOR term 0xc8a2<<48 when high address bits mismatch.")
    rep.out("    - Loads next state q0 byte0 (<0x17), target q1 (nonzero), domain byte")
    rep.out("      q2 and flags q3. Writes q2 byte0 to [ctx+0xb00].")
    rep.out("    - Global gate byte [0xfffffff0271041a8] bit0: when set, compares u16")
    rep.out("      [0xfffffff0271041aa] with u16 [ctx+0x14b8]; mismatch is fatal at")
    rep.out("      0x270e3418. File image values are not runtime values; both reads FILL:.")
    rep.out("    - Final dispatch at 0x270e3674..0x270e3688: x0=x19 (event metadata x1),")
    rep.out("      x1=x25 (token-derived secondary target or 0), x16=x23 (cell target),")
    rep.out("      w17=0xd7e1, braa x16,x17. Writes next state w22 to [ctx+0xb30].")
    rep.out("")
    rep.out("  7.2 Flag bit0: token-derived target path [STATIC]")
    rep.out("    - Takes x20=x19 (caller metadata/token). Table selector x9=bits55:48.")
    rep.out("      If x9 in {1,2}, uses qword pointer slot [0xfffffff027091e60];")
    rep.out("      otherwise uses static table base 0xfffffff027091500.")
    rep.out("    - Row stride 0x1e0 (row=x9). Entry index = byte4 + 2*(byte4&0xff),")
    rep.out("      where byte4=bits39:32 of metadata (from ubxf x20,#32,#8 and")
    rep.out("      uxtb#1 of x24=x20>>32; equivalent to 3*byte4).")
    rep.out("    - Tests mask qword [entry+8] bit (domain byte at ctx+0xb00); bit clear")
    rep.out("      is fatal at 0x270e3558. On pass x25 = qword [entry] (secondary target).")
    rep.out("    - [0xfffffff027091e60], table contents, masks and targets are runtime FILL:.")
    rep.out("")
    rep.out("  7.3 Flag bit1: per-CPU/hop path [STATIC]")
    rep.out("    - Requires [ctx+0xb38]==1 else fatal at 0x270e33f4; x20=[ctx+0xb40].")
    rep.out("    - Uses bounds globals [0xfffffff0270921c8] and [0xfffffff0270921d0];")
    rep.out("      either helper 0x270dfcc0(x20) (fallback 0xfffffff027102040) or")
    rep.out("      table base [0xfffffff0270914f0] + ((x20-start)>>14)*0x10; reads")
    rep.out("      selector byte +2. Selector == 0x2e branches to 0x270e3664:")
    rep.out("      bl 0x270d3b64(x20); str x0,[ctx+0xb40]; strb w22,[ctx+0xb30];")
    rep.out("      final braa. Other selector values go through validation/fatal path at")
    rep.out("      0x270e3308 using dispatch-table and endpoint lookups.")
    rep.out("    - [0x270921c8], [0x270921d0], [0x270914f0] and per-CPU state are runtime FILL:.")
    rep.out("")
    rep.out("  7.4 Helper tables and related entrypoints [STATIC]")
    rep.out("    - 0x270e2e9c dispatch-table lookup: accepts id 0..0x13; ids 0x10..0x13")
    rep.out("      return INVALID_DISPATCH_TABLE_ID instead of a table entry; table at")
    rep.out("      0x2701f5a0 (27.2.1 +0x10). 27.2.1 helper at 0x270e3d60.")
    rep.out("    - 0x270e3070 endpoint lookup: table id <=0x13, endpoint id <=0x3f;")
    rep.out("      reads endpoint-table pointer [0x27091e68+table*0x10], entry stride")
    rep.out("      0x18, returns qword [entry+0x10] or INVALID_ENDPOINT_ID. 27.2.1")
    rep.out("      helper at 0x270e3f34. Pointer table is runtime FILL:.")
    rep.out("    - 0x270e3b34 dispatch_cmd_call_from_xnu_handler maps command 0x1b->12,")
    rep.out("      0x1c->13, checks global byte [0x270921e8] bit0 and calls dispatch.")
    rep.out("    - 0x270e3cd4 stores event byte to [ctx+0x1120] and dispatches event 6.")
    rep.out("    - 0x270e3690 handle_exception_action requires vector type byte")
    rep.out("      [ctx+0x1120] < 4 and callback [0x270914f8] nonzero, then branches")
    rep.out("      0x270e3718 -> 0x2709a76c.")
    rep.out("    - Target wrappers: 0x270e3720 -> bl 0x2709b0a4 (cell (0,1));")
    rep.out("      0x270e3734 -> bl 0x2709aa58 (cell (0,0)).")
    rep.out("    - Panic/exception target strings: 0x2709b550 [PANIC DURING BOOTSTRAP],")
    rep.out("      0x2709b59c [SK BOOTSTRAP PANIC], 0x2709b5e8 panic-spin dsb/wfe,")
    rep.out("      0x2709b5f8 branches to 0x270e3cd4.")
    rep.out("")
    rep.out("  7.5 Runtime FILL: derivations (never file zeros or guesses)")
    rep.out("    - Guard global gate [0x271041a8] bit0 and u16 [0x271041aa]: obtain a")
    rep.out("      validated live SPTM slide; read 1 byte at 0x271041a8+slide and 2 bytes")
    rep.out("      at 0x271041aa+slide with a validated kread after mapping; record bits")
    rep.out("      and compare to [S3_6_C15_C11_1+0x14b8] observed in the same CPU context.")
    rep.out("    - Per-CPU [ctx+0x14b8], [ctx+0xb00], [ctx+0xb30], [ctx+0xb38],")
    rep.out("      [ctx+0xb40] and S3_6_C15_C8_0/C11_1/TPIDR_EL2: derive only from a")
    rep.out("      validated in-SPTM/EL2 execution observation or adapter; record CPU,")
    rep.out("      context pointer, widths and before/after values; do not infer from host")
    rep.out("      or file bytes of uninitialized/zero storage.")
    rep.out("    - [0x27091e60] pointer slot, [0x27091500] table entries, masks/targets:")
    rep.out("      add validated slide, read qword at 0x27091e60+slide with kread64;")
    rep.out("      require canonical/readable pointer; read each runtime table entry with")
    rep.out("      validated width and record row index, index, mask and target; require")
    rep.out("      target canonical and callable only after independent validation.")
    rep.out("    - [0x270921c8], [0x270921d0], [0x270914f0], [0x27091e68], [0x270914f8]:")
    rep.out("      read each qword at static_va+slide with validated kread64; require")
    rep.out("      canonical/aligned values and monotonic bounds; endpoint pointer table")
    rep.out("      and slot contents must be read live, never from file zeros.")
    rep.out("    - [0x270921e8]&1, [0x270921b0], [0x270921b1]: read each byte at")
    rep.out("      static_va+slide with validated kread8; record observed value and")
    rep.out("      associated call path; file zero is not a runtime claim.")
    rep.out("    - Template domain bytes at template+row*0x40+0x20: file image bytes are")
    rep.out("      all 0x00 in both builds; runtime template rows/domain selectors are")
    rep.out("      FILL: and must be read from the relocated runtime template table.")
    rep.out("    - Handler/name/cell raw qwords: raw file qwords are recorded verbatim;")
    rep.out("      decoded targets above are static low32 interpretations. Runtime dyld")
    rep.out("      chained fixup, relocation and authentication state are FILL: and must")
    rep.out("      be executed/observed by the runtime loader; do not substitute file")
    rep.out("      raw qwords as resolved runtime pointers.")
    rep.out("    - Handler row selection uses template+0x20 domain and token top byte<7")
    rep.out("      (columns); nonzero handler rows 1/2/3 columns as printed. Runtime")
    rep.out("      domain byte is FILL:; file matrix occupancy is static only.")
    rep.out("")

    rep.out("8. GEXIT/GENTER aligned/unaligned scans and terminal block classification")
    rep.out("-" * 76)
    for tag in ("2701", "2721"):
        sc = scans[tag]
        rep.eq(sc["aligned_gexit"], EXPECTED_GEXIT_ALIGNED, f"{tag}: aligned GEXIT list")
        rep.eq(sc["unaligned_gexit"], EXPECTED_GEXIT_UNALIGNED[tag],
               f"{tag}: unaligned GEXIT byte-pattern")

    for tag in ("2701", "2721"):
        sc = scans[tag]
        rep.eq(sc["aligned_genter"], [EXPECTED_GENTER], f"{tag}: aligned GENTER")
        rep.eq(sc["imm_nonzero"], [], f"{tag}: no aligned GENTER nonzero imm5")
        rep.eq(sc["unaligned_genter"], [], f"{tag}: no unaligned GENTER pattern")
        rep.eq(sc["post"], EXPECTED_POST_GEXIT, f"{tag}: post-GEXIT boundary words")
        rep.eq(word(builds[tag]["macho"], EXPECTED_GENTER + 4),
               EXPECTED_POST_GENTER, f"{tag}: post-GENTER boundary word")
        for site in sc["aligned_gexit"]:
            w = sc["post"][site]
            rep.check(w != 0 or site == 0xFFFF_FFF0_2709_C5E0,
                      f"{tag}: post-GEXIT word non-instruction only at final zero")
        src, tgt, wwant = EXPECTED_GENTER_BRANCH[tag]
        w = word(builds[tag]["macho"], src)
        dec = decode_branch(w, src)
        rep.eq(w, wwant, f"{tag}: GENTER branch word")
        rep.eq(dec, ("b", tgt), f"{tag}: GENTER branch target 0x270a4c30")
        for addr, wwant in EXPECTED_SETUP_WORDS.items():
            rep.eq(word(builds[tag]["macho"], addr), wwant,
                   f"{tag}: setup word {addr:#x}")
    for tag in ("2701", "2721"):
        rep.out(f"[{tag}] __TEXT_EXEC scan range={builds[tag]['seg_exec'].vmaddr:#018x} "
                f"size={builds[tag]['seg_exec'].filesize:#x}")
        sc = scans[tag]
        rep.out(f"[{tag}] aligned GEXIT 0x00201400 count={len(sc['aligned_gexit'])}: "
                + " ".join(f"{x:#018x}" for x in sc["aligned_gexit"]))
        rep.out(f"[{tag}] unaligned GEXIT byte-pattern count={len(sc['unaligned_gexit'])}: "
                + " ".join(f"{x:#018x}" for x in sc["unaligned_gexit"]))
        rep.out(f"[{tag}] aligned GENTER 0x00201420 count={len(sc['aligned_genter'])}: "
                + " ".join(f"{x:#018x}" for x in sc["aligned_genter"]))
        rep.out(f"[{tag}] aligned GENTER nonzero-imm5 count={len(sc['imm_nonzero'])}")
        rep.out(f"[{tag}] unaligned GENTER byte-pattern count={len(sc['unaligned_genter'])}")
        rep.out(f"[{tag}] post-GEXIT words: " + ", ".join(
            f"{site:#018x}->{w:#010x}" for site, w in sorted(sc["post"].items())))
    rep.out("")
    rep.out("Terminal/boundary classification (identical raw words in both builds):")
    rep.out("  No post-GEXIT instruction is a linear fallthrough successor: GEXIT is")
    rep.out("  terminal. The following words are boundary/entry instructions only.")
    boundary_notes = {
        0xFFFF_FFF0_2709_A5E4: (
            "post word 0x2709a5e8 = bti j (0xd503249f). Not a linear successor; "
            "address 0x2709a5e8 is installed in S3_6_C15_C8_1 by setup at "
            "0x270a4c50..0x270a4c54 (add x2,#0x5e8; msr S3_6_C15_C8_1,x2). "
            "No direct b/bl callers found."
        ),
        0xFFFF_FFF0_2709_A8B8: (
            "post word 0x2709a8bc = cmp x1,#1 (0xf100043f), explicit branch "
            "target of b.ne at 0x2709a790 (0x54000961 -> 0x2709a8bc); "
            "continuation within function 0x2709a76c, not GEXIT fallthrough."
        ),
        0xFFFF_FFF0_2709_AA54: (
            "post word 0x2709aa58 = bti c (0xd503245f), function entry called "
            "by bl 0x270e3740 (27.0.1) / bl 0x270e4604 (27.2.1); independent entry."
        ),
        0xFFFF_FFF0_2709_AFAC: (
            "post word 0x2709afb0 = bti j (0xd503249f), event cell target "
            "(2,5); independent event landing pad."
        ),
        0xFFFF_FFF0_2709_B54C: (
            "post word 0x2709b550 = bti j (0xd503249f), event cell target "
            "(0,9),(2,9),(3,9),(4,9); [PANIC DURING BOOTSTRAP] landing pad."
        ),
        0xFFFF_FFF0_2709_C5E0: (
            "post word 0x2709c5e4 = 0x00000000 and 0x2709c5e8 = 0x00000000; "
            "terminal zero boundary, not an instruction or fallthrough."
        ),
    }
    for site in EXPECTED_GEXIT_ALIGNED:
        w = EXPECTED_POST_GEXIT[site]
        rep.out(f"  GEXIT {site:#018x} word=0x00201400 -> next={site + 4:#018x} "
                f"word={w:#010x}")
        rep.out(f"    {boundary_notes[site]}")
    w = EXPECTED_POST_GENTER
    rep.out(f"  GENTER {EXPECTED_GENTER:#018x} word=0x00201420 -> next="
            f"{EXPECTED_GENTER + 4:#018x} word={w:#010x} bti c")
    rep.out("    Independent function entry reached by b from "
            "0x270b4ba4 (27.0.1, word 0x17ffc023) / "
            "0x270b5634 (27.2.1, word 0x17ffbd7f); not GENTER fallthrough.")
    rep.out("")
    rep.out("Boundary branch instructions (raw word decode; identical both builds):")
    for src, tgt, wwant, kind in EXPECTED_BOUNDARY_BRANCHES:
        for tag in ("2701", "2721"):
            w = word(builds[tag]["macho"], src)
            dec = decode_branch(w, src)
            rep.eq(w, wwant, f"{tag}: boundary branch word {src:#x}")
            rep.eq(dec, (kind, tgt), f"{tag}: boundary branch target {src:#x}")
        rep.out(f"  {src:#018x} {kind:<6} word={wwant:#010x} -> {tgt:#018x}")
    rep.out("")
    rep.out("Extracted block entry classification (both builds identical entries;")
    rep.out("external direct branch/call references are listed per build):")
    rep.eq(entries["2701"], entries["2721"], "GEXIT extraction entries identical both builds")
    rep.eq(Counter(entries["2701"].values()),
           Counter({"bti j": 22, "bti c": 8, "pacibsp": 3}),
           "GEXIT entry kind counts 22 bti-j / 8 bti-c / 3 pacibsp")
    event_targets = defaultdict(list)
    for (s, e), v in sorted(cells["2701"].items()):
        if v["nonzero"]:
            event_targets[v["target"]].append((s, e))
    for va in sorted(entries["2701"]):
        kind = entries["2701"][va]
        w = word(builds["2701"]["macho"], va)
        cells_at = event_targets.get(va, [])
        refs2701 = sorted((pc, rk) for pc, rk, tgt in ext_refs["2701"] if tgt == va)
        refs2721 = sorted((pc, rk) for pc, rk, tgt in ext_refs["2721"] if tgt == va)
        rep.eq([x[1] for x in refs2701], [x[1] for x in refs2721],
               f"external ref kinds match for entry {va:#x}")
        rep.eq(len(refs2701), len(refs2721),
               f"external ref count match for entry {va:#x}")
        notes = []
        if cells_at:
            notes.append("event cells=" + ",".join(f"({s},{e})" for s, e in cells_at))
        if va == 0xFFFF_FFF0_2709_A5E8:
            notes.append("registered landing pad in S3_6_C15_C8_1; no direct b/bl")
        if va == 0xFFFF_FFF0_2709_A474:
            notes.append("exception callback entry")
        if va == 0xFFFF_FFF0_2709_B5F8:
            notes.append("branches 0x270e3cd4")
        rep.out(f"  {va:#018x} word={w:#010x} entry={kind}"
                + (f" notes={' | '.join(notes)}" if notes else ""))
        if refs2701:
            rep.out("    2701 refs: " + ", ".join(f"{rk}@{pc:#x}" for pc, rk in refs2701))
            rep.out("    2721 refs: " + ", ".join(f"{rk}@{pc:#x}" for pc, rk in refs2721))
    rep.out("")
    rep.out("External branch/call map into extracted GEXIT blocks:")
    for tag in ("2701", "2721"):
        rep.out(f"  [{tag}] {len(ext_refs[tag])} external refs")
        for pc, rk, tgt in sorted(ext_refs[tag]):
            rep.out(f"    {rk}@{pc:#018x} -> {tgt:#018x}")
    # Compare target multisets across builds: only caller displacements shifted.
    mt2701 = Counter(tgt for _, _, tgt in ext_refs["2701"])
    mt2721 = Counter(tgt for _, _, tgt in ext_refs["2721"])
    rep.eq(mt2701, mt2721, "external GEXIT ref target multisets identical across builds")
    rep.eq(
        Counter(rk for _, rk, _ in ext_refs["2701"]),
        Counter(rk for _, rk, _ in ext_refs["2721"]),
        "external GEXIT ref kind multisets identical across builds",
    )
    rep.eq(
        len(ext_refs["2701"]),
        len(ext_refs["2721"]),
        "external GEXIT ref counts identical across builds",
    )
    rep.out("")
    rep.out("27.2.1 GEXIT/GENTER differences are branch-displacement-only for the")
    rep.out("scanned instruction words and external call sites; GEXIT/GENTER addresses,")
    rep.out("post-boundary words, and all block entry words are identical. The GENTER")
    rep.out("branch source moves 0x270b4ba4 -> 0x270b5634 with target unchanged 0x270a4c30.")
    rep.out("")

    rep.out("9. Assertions")
    rep.out("-" * 76)
    for name in rep.checks:
        rep.out(f"  PASS {name}")
    rep.out(f"  TOTAL {rep.assert_count} assertion checks passed")
    rep.out(f"  Output is deterministic: sha256 of report = {__import__('hashlib').sha256((chr(10).join(rep.lines) + chr(10)).encode()).hexdigest()}")
    rep.out("")

    out_path = SPTM_DIR / ".work/event_table_report.txt"
    out_path.write_text("\n".join(rep.lines) + "\n")
    print(f"wrote {out_path} ({len(rep.lines)} lines, {rep.assert_count} assertions)")


if __name__ == "__main__":
    main()
