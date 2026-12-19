#!/usr/bin/env python3
"""Layout-aware semantic diff for the D84AP SmartIO firmware images.

The 27.0.1 -> 27.2.1 SmartIO ASCv6 comparison has three layout effects that a
naive token diff mistakes for semantic changes:

* a single 4-byte instruction is inserted at __text VA 0xc918, shifting all
  following code VAs by +4;
* the following data sections have different start VAs (and __const grows);
* PC-relative code/data references use those moved VAs.

This module resolves ADRP/ADD/ADR/memory/branch operands to canonical 27.0.1
layout addresses before comparing instructions.  It also excludes the
non-code metadata blob embedded in __text at [0x1204, 0x1294), which is parsed
as instructions by a linear disassembler but is data, not code.

Only read-only parsing/disassembly is performed.
"""
from __future__ import annotations

import argparse
import difflib
import json
import re
import struct
import sys
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from annotate import parse_disassembly  # noqa: E402
from kdisasm import disassemble_llvm, find_llvm_objdump  # noqa: E402
from macho import MachO  # noqa: E402
from patchdiff import is_branch, normalize_for_diff  # noqa: E402

DATA_BLOB_START = 0x1204
DATA_BLOB_END = 0x1294
TEXT_INSERTION_VA = 0xC918
TEXT_INSERTION_SIZE = 4
PSEUDO_TEXT_SYMBOLS = {"_UUID", "_SH_DATA_SEGS"}

LC_SYMTAB = 0x2
N_TYPE_MASK = 0x0E
N_SECT = 0x0E


@dataclass(frozen=True)
class SmartIOSymbol:
    index: int
    strx: int
    n_type: int
    n_sect: int
    n_desc: int
    value: int
    name: str
    section: str | None

    @property
    def is_text(self) -> bool:
        return self.section == "__TEXT,__text"


@dataclass(frozen=True)
class NormInsn:
    side: str
    raw_addr: int
    canon_addr: int | tuple
    mnemonic: str
    text: str
    raw: str

    def record(self) -> dict:
        return {
            "side": self.side,
            "raw_addr": hex(self.raw_addr),
            "canon_addr": _json_addr(self.canon_addr),
            "text": self.text,
        }


def parse_symtab(image: MachO) -> list[SmartIOSymbol]:
    """Decode LC_SYMTAB/nlist_64 entries without invoking external tools."""
    data = image.data
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    symtab = None
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == LC_SYMTAB:
            symtab = struct.unpack_from("<IIII", data, off + 8)
            break
        off += cmdsize
    if symtab is None:
        return []
    symoff, nsyms, stroff, strsize = symtab
    section_names: dict[int, str] = {}
    for i, sec in enumerate(image.sections, 1):
        section_names[i] = f"{sec.segname},{sec.name}"
    out: list[SmartIOSymbol] = []
    for i in range(nsyms):
        strx, n_type, n_sect, n_desc, n_value = struct.unpack_from(
            "<IBBHQ", data, symoff + 16 * i
        )
        start = stroff + strx
        end = data.find(b"\0", start, stroff + strsize)
        if end < 0:
            raise ValueError(f"{image.path}: unterminated symbol name at {start:#x}")
        name = data[start:end].decode("latin1")
        out.append(
            SmartIOSymbol(
                index=i,
                strx=strx,
                n_type=n_type,
                n_sect=n_sect,
                n_desc=n_desc,
                value=n_value,
                name=name,
                section=section_names.get(n_sect),
            )
        )
    return out


def _json_addr(value: int | tuple) -> str:
    if isinstance(value, int):
        return f"0x{value:x}"
    kind, addr = value
    return f"{kind}@0x{addr:x}"


def _branch_target(insn) -> int | None:
    m = insn.mnemonic
    if not (m in ("b", "bl", "cbz", "cbnz", "tbz", "tbnz") or m.startswith("b.")):
        return None
    ops = _clean_operands(insn.operands)
    parts = [p.strip() for p in ops.split(",")]
    if not parts:
        return None
    return _parse_int(parts[-1])


def _parse_int(token: str) -> int | None:
    m = re.fullmatch(
        r"#?\s*(-?(?:0x[0-9a-fA-F]+|\d+))", token.strip().strip(",")
    )
    if not m:
        return None
    try:
        return int(m.group(1), 0)
    except ValueError:
        return None


def _clean_operands(operands: str) -> str:
    s = operands.split(";", 1)[0].split("//", 1)[0]
    s = re.sub(r"\s*<[^>]*>", "", s)
    s = re.sub(r"\s+", " ", s.strip())
    s = re.sub(r"\s*,\s*", ", ", s)
    return s.strip().rstrip(",").strip()


def _reg_key(reg: str) -> str:
    if reg.startswith("w"):
        return "x" + reg[1:]
    return reg


class SmartIOLayout:
    """Map 27.2.1 addresses back to 27.0.1 canonical addresses."""

    def __init__(
        self,
        a_image: MachO,
        b_image: MachO,
        insertion_va: int = TEXT_INSERTION_VA,
        blob: tuple[int, int] = (DATA_BLOB_START, DATA_BLOB_END),
    ):
        self.a = a_image
        self.b = b_image
        self.insertion_va = insertion_va
        self.blob = blob
        self.a_secs = {(s.segname, s.name): s for s in a_image.sections}
        self.b_secs = {(s.segname, s.name): s for s in b_image.sections}
        self.data_maps: list = []
        self.zero_maps: list = []
        for bsec in b_image.sections:
            key = (bsec.segname, bsec.name)
            asec = self.a_secs.get(key)
            if asec is None:
                continue
            if key == ("__TEXT", "__text"):
                continue
            if bsec.size == 0:
                self.zero_maps.append((bsec, asec))
            else:
                self.data_maps.append((bsec, asec))
        self.b_text = b_image.section("__TEXT", "__text")
        self.a_text = a_image.section("__TEXT", "__text")
        if self.b_text is None or self.a_text is None:
            raise ValueError("SmartIO image has no __TEXT,__text section")
        if self.b_text.size - self.a_text.size != TEXT_INSERTION_SIZE:
            raise ValueError(
                "SmartIO __text size delta is not one 4-byte instruction: "
                f"A={self.a_text.size:#x} B={self.b_text.size:#x}"
            )

    @property
    def insertion_end(self) -> int:
        return self.insertion_va + TEXT_INSERTION_SIZE

    def map_addr(self, side: str, addr: int) -> int | tuple:
        addr &= 0xFFFF_FFFF_FFFF_FFFF
        if side == "A":
            return addr
        if side != "B":
            raise ValueError(f"bad side {side!r}")
        if self.insertion_va <= addr < self.insertion_end:
            return ("INSERT", addr)
        if self.b_text.addr <= addr < self.b_text.addr + self.b_text.size:
            if addr >= self.insertion_end:
                return addr - TEXT_INSERTION_SIZE
            return addr
        for bsec, asec in self.data_maps:
            if bsec.addr <= addr < bsec.addr + bsec.size:
                off = addr - bsec.addr
                if off < asec.size:
                    return asec.addr + off
                return ("B_DATA_EXT", addr)
        for bsec, asec in self.zero_maps:
            if addr == bsec.addr:
                return asec.addr
        # From the __DATA segment onward the two SmartIO images have
        # identical section VAs/sizes.  Exact section ends and one-past-
        # segment/zerofill bounds are valid address operands in this code, so
        # treat every address in that unchanged layout region as identity.
        data_start = min(seg.vmaddr for seg in self.b.segments if seg.name == "__DATA")
        if addr >= data_start:
            return addr
        for bseg, aseg in zip(self.b.segments, self.a.segments):
            if bseg.name == aseg.name and bseg.contains_va(addr):
                # Unexplained padding/unmapped section area: do not silently
                # equate it with a different 27.0.1 location.
                return ("B_SEGMENT_UNMAPPED", addr)
        return ("B_UNMAPPED", addr)

    def in_data_blob(self, addr: int) -> bool:
        return self.blob[0] <= addr < self.blob[1]


def _effective_addr(
    layout: SmartIOLayout,
    side: str,
    base: tuple[str, object],
    offset: int,
):
    kind, value = base
    if kind == "page" and isinstance(value, int):
        return layout.map_addr(side, value + offset)
    if kind == "addr" and isinstance(value, int):
        return value + offset
    if kind == "addr" and isinstance(value, tuple):
        return value
    if kind == "raw" and isinstance(value, int):
        return layout.map_addr(side, value + offset)
    return None


def _store_addr(regs: dict[str, tuple[str, object]], reg: str, value) -> None:
    if reg.startswith("w"):
        regs.pop(_reg_key(reg), None)
        return
    if isinstance(value, int):
        regs[reg] = ("addr", value)
    else:
        regs.pop(reg, None)


def _clear_reg(regs: dict[str, tuple[str, object]], reg: str) -> None:
    regs.pop(_reg_key(reg), None)


DEST_WRITING_MNEMONICS = (
    "ldr",
    "ldp",
    "ldur",
    "ldxr",
    "ldaxr",
    "ldarb",
    "ldarh",
    "ldar",
    "ldrb",
    "ldrh",
    "ldrsb",
    "ldrsh",
    "ldrsw",
    "ldtr",
    "ldtrb",
    "ldtrh",
    "ldtrsb",
    "ldtrsh",
    "ldtrsw",
    "ldraa",
    "ldrab",
    "prfm",
)

NO_DEST_EXACT = {
    "cmp",
    "cmn",
    "tst",
    "bti",
    "ret",
    "retaa",
    "retab",
    "eret",
    "eretaa",
    "eretab",
    "drps",
    "nop",
    "brk",
    "hlt",
    "svc",
    "hvc",
    "smc",
    "dmb",
    "dsb",
    "isb",
    "clrex",
    "wfe",
    "wfi",
    "sev",
    "sevl",
    "yield",
    "msr",
    "sys",
    "sysl",
    "dc",
    "ic",
    "tlbi",
    "at",
    "udf",
}


def _is_no_dest(mnemonic: str) -> bool:
    m = mnemonic
    if m in NO_DEST_EXACT:
        return True
    if m.startswith("st") or m.startswith("cas"):
        return True
    if m.startswith("pac") or m.startswith("aut") or m.startswith("xpac"):
        return True
    if m in ("b", "bl", "br", "blr", "braa", "brab", "braaz", "brabz"):
        return True
    if m.startswith("b.") or m in ("cbz", "cbnz", "tbz", "tbnz"):
        return True
    if m.startswith("prfm"):
        return True
    return False


def _normalize_memory_operand(
    ops: str, side: str, layout: SmartIOLayout, regs: dict[str, tuple[str, object]]
) -> tuple[str, dict | None]:
    """Canonicalize an immediate-offset memory operand and report writeback."""
    pattern = re.compile(
        r"\[(?P<base>[xw]\d+)(?:,\s*(?P<off>#?-?(?:0x[0-9a-fA-F]+|\d+)))?\]"
    )
    m = pattern.search(ops)
    if not m:
        return ops, None
    base_name = m.group("base")
    base = regs.get(_reg_key(base_name))
    off = _parse_int(m.group("off")) if m.group("off") else 0
    if base is None or off is None:
        return ops, None
    eff = _effective_addr(layout, side, base, off)
    if eff is None:
        return ops, None
    display = _json_addr(eff)
    replacement = f"[{base_name}+ADDR:{display}]"
    suffix = m.end()
    writeback = None
    if suffix < len(ops) and ops[suffix] == "!":
        writeback = eff
        replacement += "!"
        suffix += 1
    info = {
        "base": base_name,
        "effective": eff,
        "writeback": writeback,
        "m": m,
        "suffix": suffix,
    }
    new_ops = ops[: m.start()] + replacement + ops[suffix:]
    # Post-index writeback, e.g. [x8], #0x8.
    if suffix < len(ops):
        post = ops[suffix:]
        pm = re.fullmatch(r",\s*(#?-?(?:0x[0-9a-fA-F]+|\d+))", post)
        if pm:
            p_off = _parse_int(pm.group(1))
            if p_off is not None and state_is_address(base):
                # The operand kept its numeric post-index expression; only
                # the base register tracking needs updating after the access.
                info["writeback"] = _effective_addr(layout, side, base, p_off)
    return new_ops, info


def state_is_address(state: tuple[str, object]) -> bool:
    return state[0] in ("addr", "page")


def normalize_stream(
    image: MachO,
    insns: list,
    side: str,
    layout: SmartIOLayout,
    *,
    entry_points: set[int] | None = None,
) -> list[NormInsn]:
    """Canonicalize a decoded instruction stream to 27.0.1 semantics."""
    entries = entry_points or set()
    branch_targets: set[int] = set()
    for insn in insns:
        t = _branch_target(insn)
        if t is not None:
            branch_targets.add(t)
    regs: dict[str, tuple[str, object]] = {}
    out: list[NormInsn] = []
    prev_addr: int | None = None

    for insn in insns:
        if layout.in_data_blob(insn.addr):
            prev_addr = None
            continue
        if prev_addr is not None and insn.addr != prev_addr + 4:
            regs.clear()
        if (
            insn.addr in entries
            or insn.addr in branch_targets
            or insn.mnemonic in ("bti", "pacibsp", "paciasp", "pacibsp")
        ):
            regs.clear()
        prev_addr = insn.addr

        m = insn.mnemonic
        ops = _clean_operands(insn.operands)
        canon_addr = layout.map_addr(side, insn.addr)
        rendered = f"{m} {ops}".strip()

        if m in ("<unknown>", "<raw>", ".long", ".word"):
            out.append(
                NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw)
            )
            continue

        if m == "adrp":
            mm = re.fullmatch(r"([xw]\d+),\s*(.+)", ops)
            if mm:
                rd, rest = mm.group(1), mm.group(2).strip()
                page = _parse_int(rest)
                if page is not None:
                    # LLVM prints the already-resolved absolute page base.
                    if rest.startswith("#"):
                        page = (insn.addr & ~0xFFF) + (page << 12)
                    page &= ~0xFFF
                    if not rd.startswith("w"):
                        regs[rd] = ("page", page)
                    else:
                        _clear_reg(regs, rd)
                    rendered = f"adrp {rd}, 0x{page:x}"
                else:
                    _clear_reg(regs, rd)
            out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
            continue

        if m == "adr":
            mm = re.fullmatch(r"([xw]\d+),\s*(.+)", ops)
            if mm:
                rd = mm.group(1)
                target = _parse_int(mm.group(2))
                if target is not None:
                    c = layout.map_addr(side, target)
                    _store_addr(regs, rd, c if isinstance(c, int) else None)
                    rendered = f"adr {rd}, ADDR:{_json_addr(c)}"
                    out.append(
                        NormInsn(
                            side, insn.addr, canon_addr, m, rendered, insn.raw
                        )
                    )
                    continue
                _clear_reg(regs, rd)
            out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
            continue

        if m in ("add", "sub"):
            mm = re.fullmatch(
                r"(?P<rd>[xw]\d+),\s*(?P<rn>[xw]\d+),\s*"
                r"(?P<imm>#?-?(?:0x[0-9a-fA-F]+|\d+))"
                r"(?:\s*,\s*lsl\s*(?P<sh>#?\d+))?",
                ops,
            )
            if mm:
                rd, rn = mm.group("rd"), mm.group("rn")
                imm = int(mm.group("imm").lstrip("#"), 0)
                sh = int(mm.group("sh").lstrip("#"), 0) if mm.group("sh") else 0
                imm_shifted = imm << sh
                base = regs.get(_reg_key(rn))
                if base is not None and not rn.startswith("w"):
                    delta = imm_shifted if m == "add" else -imm_shifted
                    eff = _effective_addr(layout, side, base, delta)
                    if eff is not None:
                        _store_addr(regs, rd, eff)
                        rendered = (
                            f"{m} {rd}, {rn}, #ADDR:{_json_addr(eff)}"
                        )
                        out.append(
                            NormInsn(
                                side,
                                insn.addr,
                                canon_addr,
                                m,
                                rendered,
                                insn.raw,
                            )
                        )
                        continue
                _clear_reg(regs, rd)
            else:
                # Register/shifted-register add/sub: destination unknown.
                dm = re.match(r"([xw]\d+)\s*,", ops)
                if dm:
                    _clear_reg(regs, dm.group(1))
            out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
            continue

        if m == "mov":
            mm = re.fullmatch(r"(?P<rd>[xw]\d+),\s*(?P<rn>[xw]\d+)", ops)
            if mm:
                rd, rn = mm.group("rd"), mm.group("rn")
                if rd.startswith("x") and rn.startswith("x") and rn in regs:
                    regs[rd] = regs[rn]
                else:
                    _clear_reg(regs, rd)
            else:
                dm = re.match(r"([xw]\d+)\s*,", ops)
                if dm:
                    _clear_reg(regs, dm.group(1))
            out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
            continue

        # Direct branches: canonicalize target, preserve earlier operands.
        if is_branch(m):
            parts = [p.strip() for p in ops.split(",")]
            target = _parse_int(parts[-1]) if parts else None
            if target is not None:
                c = layout.map_addr(side, target)
                # A branch in 27.2.1 may target the inserted instruction's
                # address (0xc918).  For control-flow target comparison that
                # address is canonical 0xc918; the inserted instruction itself
                # is reported separately and excluded from pairing.
                if isinstance(c, tuple) and c[0] == "INSERT":
                    c = c[1]
                parts[-1] = f"ADDR:{_json_addr(c)}"
                rendered = f"{m} {', '.join(parts)}".strip()
            out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
            continue

        # Loads/stores with a memory operand.  This also handles LDP/STP and
        # byte/halfword/width variants while preserving register widths.
        new_ops, mem_info = _normalize_memory_operand(ops, side, layout, regs)
        if mem_info is not None:
            base_reg = mem_info["base"]
            # Writeback changes the base register.  Destination load clearing
            # below still wins when a load writes the same register.
            if mem_info["writeback"] is not None:
                _store_addr(regs, base_reg, mem_info["writeback"])
            if m.startswith("ld") or m in ("prfm",):
                if m == "prfm":
                    pass
                elif m.startswith("ldp") or m.startswith("ldnp"):
                    regs_parts = re.match(r"([xw]\d+)\s*,\s*([xw]\d+)", ops)
                    if regs_parts:
                        _clear_reg(regs, regs_parts.group(1))
                        _clear_reg(regs, regs_parts.group(2))
                else:
                    dm = re.match(r"([xw]\d+)\s*,", ops)
                    if dm:
                        _clear_reg(regs, dm.group(1))
            elif m.startswith("ldr"):
                pass
            out.append(
                NormInsn(
                    side,
                    insn.addr,
                    canon_addr,
                    m,
                    f"{m} {new_ops}".strip(),
                    insn.raw,
                )
            )
            continue

        # Literal LDR/PRFM operands, e.g. "ldr x3, 0x878 <...>".
        if m.startswith("ldr") or m.startswith("ldrsw") or m.startswith("prfm"):
            lm = re.fullmatch(r"([xw]\d+),\s*(0x[0-9a-fA-F]+|\d+)", ops)
            if lm:
                target = _parse_int(lm.group(2))
                if target is not None:
                    c = layout.map_addr(side, target)
                    if not m.startswith("prfm"):
                        _clear_reg(regs, lm.group(1))
                    rendered = f"{m} {lm.group(1)}, ADDR:{_json_addr(c)}"
                    out.append(
                        NormInsn(
                            side, insn.addr, canon_addr, m, rendered, insn.raw
                        )
                    )
                    continue

        # Generic destination invalidation for all other instructions.
        if not _is_no_dest(m):
            dm = re.match(r"([xw]\d+)\s*,", ops)
            if dm:
                _clear_reg(regs, dm.group(1))
            if m.startswith("ldp") or m.startswith("ldnp"):
                rest = ops.split(",", 2)
                if len(rest) >= 2:
                    _clear_reg(regs, rest[1].strip())
            if m.startswith("cas") and "x" in ops:
                # CAS writes its comparison value to the first source reg;
                # conservatively clear it.
                dm2 = re.match(r"([xw]\d+)\s*,", ops)
                if dm2:
                    _clear_reg(regs, dm2.group(1))

        out.append(NormInsn(side, insn.addr, canon_addr, m, rendered, insn.raw))
    return out


def disassemble_text(image: MachO, llvm_objdump: str | None = None) -> list:
    sec = image.section("__TEXT", "__text")
    if sec is None:
        raise ValueError(f"{image.path}: no __TEXT,__text section")
    return disassemble_llvm(image, sec.addr, sec.addr + sec.size, llvm_objdump)


def text_function_groups(symbols: list[SmartIOSymbol]) -> dict[int, list[str]]:
    groups: dict[int, list[str]] = {}
    for sym in symbols:
        if sym.is_text and sym.name not in PSEUDO_TEXT_SYMBOLS:
            groups.setdefault(sym.value, []).append(sym.name)
    for names in groups.values():
        names.sort()
    return groups


def _naive_function_diff(
    layout: SmartIOLayout,
    a_syms: list[SmartIOSymbol],
    b_syms: list[SmartIOSymbol],
    a_by_addr: dict,
    b_by_addr: dict,
) -> dict:
    """Reproduce the naive per-function patchdiff.normalize_for_diff result."""
    a_groups = text_function_groups(a_syms)
    b_groups = text_function_groups(b_syms)
    b_name_to_start: dict[str, int] = {}
    for start, names in b_groups.items():
        for name in names:
            b_name_to_start[name] = start
    b_starts = sorted(b_groups)
    changed = []
    total_blocks = 0
    total_differing = 0
    for a_start in sorted(a_groups):
        names = a_groups[a_start]
        b_starts_for_names = {b_name_to_start.get(n) for n in names}
        if len(b_starts_for_names) != 1 or None in b_starts_for_names:
            raise ValueError(
                f"cannot pair function groups by symbol names at {a_start:#x}: {names}"
            )
        b_start = next(iter(b_starts_for_names))
        a_next = next((s for s in sorted(a_groups) if s > a_start), layout.a_text.addr + layout.a_text.size)
        b_next_idx = b_starts.index(b_start) + 1
        b_end = (
            b_starts[b_next_idx]
            if b_next_idx < len(b_starts)
            else layout.b_text.addr + layout.b_text.size
        )
        a_tokens = []
        for addr in range(a_start, a_next, 4):
            if layout.in_data_blob(addr) or addr not in a_by_addr:
                continue
            a_tokens.append(normalize_for_diff(a_by_addr[addr]))
        b_tokens = []
        for addr in range(b_start, b_end, 4):
            if layout.in_data_blob(addr) or addr not in b_by_addr:
                continue
            if layout.insertion_va <= addr < layout.insertion_end:
                continue
            b_tokens.append(normalize_for_diff(b_by_addr[addr]))
        sm = difflib.SequenceMatcher(None, a_tokens, b_tokens, autojunk=False)
        ops = [op for op in sm.get_opcodes() if op[0] != "equal"]
        if not ops:
            continue
        differing = sum(max(i2 - i1, j2 - j1) for _tag, i1, i2, j1, j2 in ops)
        changed.append(
            {
                "a_va": hex(a_start),
                "b_va": hex(b_start),
                "names": names,
                "changed_blocks": len(ops),
                "differing_instructions": differing,
            }
        )
        total_blocks += len(ops)
        total_differing += differing
    return {
        "a_unique_function_ranges": len(a_groups),
        "b_unique_function_ranges": len(b_groups),
        "changed_function_count": len(changed),
        "changed_block_count": total_blocks,
        "differing_instruction_count": total_differing,
        "changed_functions": changed,
    }


def semantic_diff(
    a_path: str | Path,
    b_path: str | Path,
    *,
    llvm_objdump: str | None = None,
    insertion_va: int = TEXT_INSERTION_VA,
) -> dict:
    a = MachO(a_path)
    b = MachO(b_path)
    objdump = find_llvm_objdump(llvm_objdump)
    layout = SmartIOLayout(a, b, insertion_va)
    a_syms = parse_symtab(a)
    b_syms = parse_symtab(b)
    a_entries = {
        s.value
        for s in a_syms
        if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS
    }
    b_entries = {
        s.value
        for s in b_syms
        if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS
    }
    a_insns = disassemble_text(a, objdump)
    b_insns = disassemble_text(b, objdump)
    a_by_addr = {ins.addr: ins for ins in a_insns}
    b_by_addr = {ins.addr: ins for ins in b_insns}
    a_norm = normalize_stream(a, a_insns, "A", layout, entry_points=a_entries)
    b_norm = normalize_stream(b, b_insns, "B", layout, entry_points=b_entries)

    b_insertions = [
        item
        for item in b_norm
        if isinstance(item.canon_addr, tuple) and item.canon_addr[0] == "INSERT"
    ]
    b_compare = [item for item in b_norm if item not in b_insertions]
    residual: list[dict] = []
    if len(a_norm) != len(b_compare):
        residual.append(
            {
                "kind": "instruction_count_mismatch",
                "a_count": len(a_norm),
                "b_count": len(b_compare),
            }
        )
    paired = min(len(a_norm), len(b_compare))
    equal_count = 0
    for i in range(paired):
        ai, bi = a_norm[i], b_compare[i]
        if ai.canon_addr != bi.canon_addr or ai.text != bi.text:
            residual.append(
                {
                    "kind": "semantic_difference",
                    "index": i,
                    "a": ai.record(),
                    "b": bi.record(),
                }
            )
        else:
            equal_count += 1

    naive = _naive_function_diff(
        layout, a_syms, b_syms, a_by_addr, b_by_addr
    )

    insertion_records = []
    for item in b_insertions:
        sym = nearest_symbol(b_syms, item.raw_addr, text_only=True)
        insertion_records.append(
            {
                **item.record(),
                "function": sym.name if sym else None,
                "function_offset": (
                    f"0x{item.raw_addr - sym.value:x}" if sym else None
                ),
                "raw_bits": item.raw,
            }
        )

    return {
        "schema": "sptm.smartio_semantic.v1",
        "layout": {
            "a_text_start": hex(layout.a_text.addr),
            "a_text_size": hex(layout.a_text.size),
            "b_text_start": hex(layout.b_text.addr),
            "b_text_size": hex(layout.b_text.size),
            "insertion_va": hex(insertion_va),
            "insertion_size": hex(TEXT_INSERTION_SIZE),
            "data_blob_start": hex(layout.blob[0]),
            "data_blob_end_exclusive": hex(layout.blob[1]),
            "b_to_a_section_offsets": {
                f"{bsec.segname},{bsec.name}": hex(asec.addr - bsec.addr)
                for bsec, asec in layout.data_maps
                if bsec.addr != asec.addr
            },
        },
        "a": {
            "symbols_total": len(a_syms),
            "text_symbols": sum(
                1
                for s in a_syms
                if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS
            ),
            "unique_function_ranges": len(text_function_groups(a_syms)),
            "raw_instructions": len(a_insns),
            "normalized_instructions": len(a_norm),
        },
        "b": {
            "symbols_total": len(b_syms),
            "text_symbols": sum(
                1
                for s in b_syms
                if s.is_text and s.name not in PSEUDO_TEXT_SYMBOLS
            ),
            "unique_function_ranges": len(text_function_groups(b_syms)),
            "raw_instructions": len(b_insns),
            "normalized_instructions": len(b_norm),
        },
        "insertions": insertion_records,
        "paired_instructions": paired,
        "equal_instructions": equal_count,
        "residual_differences": residual,
        "residual_count": len(residual),
        "naive_patchdiff": naive,
    }


def nearest_symbol(
    symbols: list[SmartIOSymbol], addr: int, *, text_only: bool = False
) -> SmartIOSymbol | None:
    candidates = [
        s
        for s in symbols
        if s.value <= addr
        and (not text_only or s.is_text)
        and s.name not in PSEUDO_TEXT_SYMBOLS
    ]
    if not candidates:
        return None
    return max(candidates, key=lambda s: s.value)


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("a_image")
    ap.add_argument("b_image")
    ap.add_argument("--llvm-objdump")
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args(argv[1:])
    result = semantic_diff(args.a_image, args.b_image, llvm_objdump=args.llvm_objdump)
    if args.json:
        print(json.dumps(result, indent=2, sort_keys=True))
    else:
        print(
            f"paired={result['paired_instructions']} equal={result['equal_instructions']} "
            f"insertions={len(result['insertions'])} residual={result['residual_count']} "
            f"naive_changed_functions="
            f"{result['naive_patchdiff']['changed_function_count']}"
        )
        for ins in result["insertions"]:
            print(f"insertion {ins['raw_addr']}: {ins['text']}")
        for d in result["residual_differences"][:20]:
            print(json.dumps(d, sort_keys=True))
    return 0 if result["residual_count"] == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
