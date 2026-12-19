#!/usr/bin/env python3
"""Annotate AArch64 disassembly text with PC-relative string/data references.

This is shared by kdisasm.py and patchdiff.py.  It accepts both LLVM objdump
(``llvm-objdump -d``) and GNU objdump output and never executes target code.
"""
from __future__ import annotations

import argparse
import bisect
import re
import sys
from dataclasses import dataclass
from pathlib import Path

from macho import MachO, load_labels

ADDR_RE = re.compile(r"^\s*([0-9a-f]+):\s*(.*)$")
LLVM_BODY_RE = re.compile(r"^([0-9a-f]{8})\s*(.*)$")
GNU_BODY_RE = re.compile(r"^\t?((?:[0-9a-f]{2} )+)\t?(.*)$")


@dataclass(frozen=True)
class Insn:
    addr: int
    raw: str
    mnemonic: str
    operands: str
    source_line: str

    @property
    def text(self) -> str:
        return f"{self.mnemonic} {self.operands}".strip()


@dataclass
class AnnotatedInsn:
    insn: Insn
    note: str = ""
    target: int | None = None
    target_label: str | None = None
    mem_va: int | None = None

    def line(self, width: int = 56) -> str:
        body = f"{self.insn.addr:016x}: {self.insn.text}"
        if self.note:
            return f"{body:{width}s} ; {self.note}"
        return body


def parse_llvm_line(line: str) -> Insn | None:
    m = ADDR_RE.match(line)
    if not m:
        return None
    addr = int(m.group(1), 16)
    body = m.group(2).strip()
    bm = LLVM_BODY_RE.match(body)
    if bm:
        raw = bm.group(1)
        rest = bm.group(2).strip()
    else:
        raw = ""
        rest = body
    if not rest:
        return Insn(addr, raw, "<raw>", "", line.rstrip("\n"))
    # LLVM may separate mnemonic and operands with spaces or tabs.
    parts = rest.split(None, 1)
    mnemonic = parts[0]
    operands = parts[1].strip() if len(parts) > 1 else ""
    # Drop trailing instruction comments emitted by LLVM, e.g. "; =0x1".
    if ";" in operands and mnemonic not in ("add",):
        operands = operands.split(";", 1)[0].strip()
    return Insn(addr, raw, mnemonic, operands, line.rstrip("\n"))


def parse_objdump_line(line: str) -> Insn | None:
    m = ADDR_RE.match(line)
    if not m:
        return None
    addr = int(m.group(1), 16)
    body = m.group(2)
    raw = ""
    rest = body.strip()
    # GNU objdump aarch64 text:
    #   <addr>:\t<word> \t<mnemonic>\t<operands>
    # Raw-binary mode prints one 32-bit word per instruction too, while the
    # older hex-byte form prints "xx xx xx xx \t<mnemonic>\t<operands>".
    if "\t" in body:
        left, right = body.split("\t", 1)
        left_s = left.strip()
        if re.fullmatch(r"[0-9a-f]{8}", left_s):
            raw = left_s
            rest = right.strip()
        elif left_s and re.fullmatch(r"(?:[0-9a-f]{2})(?: [0-9a-f]{2})*", left_s):
            raw = left_s.replace(" ", "")
            rest = right.strip()
    if not rest:
        return Insn(addr, raw, "<raw>", "", line.rstrip("\n"))
    rest = re.sub(r"\s*//.*$", "", rest).strip()
    if not rest:
        return Insn(addr, raw, "<raw>", "", line.rstrip("\n"))
    parts = re.split(r"\s+", rest, maxsplit=1)
    mnemonic = parts[0]
    # GNU objdump renders prefixed mnemonics with tabs between mnemonic and
    # operand list; normalize that split done above.
    operands = parts[1].strip() if len(parts) > 1 else ""
    return Insn(addr, raw, mnemonic, operands, line.rstrip("\n"))


def parse_disassembly(text: str, fmt: str = "auto") -> list[Insn]:
    out: list[Insn] = []
    for line in text.splitlines():
        if fmt in ("auto", "llvm"):
            insn = parse_llvm_line(line)
        else:
            insn = None
        if insn is None and fmt in ("auto", "gnu"):
            insn = parse_objdump_line(line)
        if insn is not None:
            out.append(insn)
    if fmt == "llvm":
        out = [i for i in out if not (i.mnemonic == "<raw>" and i.raw == "")] or out
    return out


class LabelTable:
    def __init__(self, labels: dict[int, str]):
        self.labels = labels
        self.keys = sorted(labels)

    def describe(self, addr: int) -> str:
        if not self.labels:
            return f"@{addr:#x}"
        i = bisect.bisect_right(self.keys, addr) - 1
        if i < 0:
            return f"@{addr:#x}"
        base = self.keys[i]
        name = self.labels[base]
        off = addr - base
        return f"{name}+{off:#x}" if off else name


def _first_int(s: str) -> int | None:
    m = re.search(r"-?(?:0x[0-9a-fA-F]+|\d+)", s)
    if not m:
        return None
    return int(m.group(0), 0)


def _strip_comment(operands: str) -> str:
    # Keep bracketed memory operands but drop LLVM's trailing "<...>" annotation
    # and "; =..." comments (and GNU's "// ..." annotations) when parsing
    # immediates.
    return (
        operands.split("<", 1)[0]
        .split(";", 1)[0]
        .split("//", 1)[0]
        .strip()
    )


def annotate(
    insns: list[Insn],
    image: MachO,
    labels: dict[int, str] | None = None,
    include_raw_note: bool = True,
) -> list[AnnotatedInsn]:
    table = LabelTable(labels or {})
    regs: dict[str, int] = {}
    result: list[AnnotatedInsn] = []

    def set_x(reg: str, val: int):
        if reg.startswith("w"):
            reg = "x" + reg[1:]
        regs[reg] = val & 0xFFFF_FFFF_FFFF_FFFF

    def get_x(reg: str) -> int | None:
        if reg.startswith("w"):
            reg = "x" + reg[1:]
        return regs.get(reg)

    def drop_x(reg: str):
        if reg.startswith("w"):
            reg = "x" + reg[1:]
        regs.pop(reg, None)

    for insn in insns:
        m = insn.mnemonic
        ops = insn.operands
        clean_ops = _strip_comment(ops)
        note = ""
        target: int | None = None
        target_label: str | None = None
        mem_va: int | None = None

        if m in ("<raw>", "<unknown>"):
            if include_raw_note:
                note = "raw/non-code word"
            result.append(AnnotatedInsn(insn, note))
            continue

        # ADRP sets an absolute page base in both LLVM and GNU output.  Also
        # accept a raw #imm form (page delta) just in case.
        if m == "adrp":
            mm = re.match(r"([xw]\d+)\s*,\s*(.*)$", clean_ops)
            if mm:
                rd, rest = mm.group(1), mm.group(2).strip()
                val = _first_int(rest)
                if val is not None:
                    if rest.startswith("#") and abs(val) < (1 << 31):
                        base = (insn.addr & ~0xFFF) + (val << 12)
                    else:
                        base = val & ~0xFFF
                    set_x(rd, base)
                    if image.contains_va(base):
                        note = f"page @{base:#x}"
                else:
                    drop_x(rd)
            result.append(AnnotatedInsn(insn, note))
            continue

        if m in ("add", "sub") and not clean_ops.startswith("s"):
            mm = re.match(r"([xw]\d+)\s*,\s*([xw]\d+)\s*,\s*(#?[^,]+)$", clean_ops)
            if mm:
                rd, rn, imm_s = mm.group(1), mm.group(2), mm.group(3).strip()
                # Ignore shifted-register forms.
                if re.fullmatch(r"#?-?(?:0x[0-9a-fA-F]+|\d+)", imm_s):
                    imm = int(imm_s.lstrip("#"), 0)
                    base = get_x(rn)
                    if base is not None:
                        val = base + imm if m == "add" else base - imm
                        set_x(rd, val)
                        if image.contains_va(val):
                            s = image.read_cstr(val)
                            if s:
                                note = f'STR "{s[:140]}" @{val:#x}'
                            else:
                                sec = next(
                                    (
                                        s
                                        for s in image.sections
                                        if s.addr <= val < s.addr + s.size
                                    ),
                                    None,
                                )
                                if sec is not None:
                                    note = f"DATA {sec.segname},{sec.name} @{val:#x}+{val - sec.addr:#x}"
                                else:
                                    note = f"ADDR @{val:#x}"
                    else:
                        drop_x(rd)
                    result.append(AnnotatedInsn(insn, note))
                    continue
            # shifted-register or other add: destination is clobbered unless rd == rn.
            mm = re.match(r"([xw]\d+)\s*,", clean_ops)
            if mm:
                rd = mm.group(1)
                rest = clean_ops.split(",", 1)[1]
                rn = rest.split(",", 1)[0].strip()
                if rd != rn:
                    drop_x(rd)

        if m in ("mov",):
            mm = re.match(r"([xw]\d+)\s*,\s*([xw]\d+)$", clean_ops)
            if mm:
                src = get_x(mm.group(2))
                if src is not None:
                    set_x(mm.group(1), src)
                else:
                    drop_x(mm.group(1))
            else:
                mm = re.match(r"([xw]\d+)\s*,", clean_ops)
                if mm:
                    drop_x(mm.group(1))
            result.append(AnnotatedInsn(insn, note))
            continue

        # Memory accesses with a tracked base register.
        if m in (
            "ldr", "str", "ldrb", "strb", "ldrh", "strh", "ldrsw", "ldrsb",
            "ldrsh", "ldur", "stur", "ldurb", "sturb", "ldurh", "sturh",
            "ldp", "stp", "ldxr", "stxr", "ldaxr", "stlxr", "cas", "casa",
            "casab", "caslb", "casal", "casl", "casb", "casah", "casah",
        ):
            mm = re.search(r"\[([xw]\d+)(?:,\s*#?(-?(?:0x[0-9a-fA-F]+|\d+)))?\]", clean_ops)
            if mm:
                base_reg = mm.group(1)
                off = int(mm.group(2), 0) if mm.group(2) else 0
                base = get_x(base_reg)
                if base is not None:
                    mem_va = (base + off) & 0xFFFF_FFFF_FFFF_FFFF
                    note = f"MEM @{mem_va:#x}"
                    if m.startswith("ld") and m not in ("ldp",) and image.contains_va(mem_va):
                        size_map = {
                            "ldrb": 1, "ldrsb": 1, "ldrh": 2, "ldrsh": 2,
                            "ldr": 8, "ldrsw": 4, "ldur": 8, "ldurb": 1, "ldurh": 2,
                            "ldxr": 8, "ldaxr": 8,
                        }
                        sz = size_map.get(m)
                        if sz:
                            try:
                                raw_val = image.read_va(mem_va, sz)
                                val = int.from_bytes(raw_val, "little")
                                note += f" = {val:#x}"
                            except ValueError:
                                pass
            # Writes invalidate destination register for load instructions.
            if m.startswith("ld") or m in ("cas", "casa", "casab", "caslb", "casal", "casl", "casb", "casah"):
                mm = re.match(r"([xw]\d+)", clean_ops)
                if mm:
                    drop_x(mm.group(1))
            # stp/... write multiple regs; base regs unchanged.
            result.append(AnnotatedInsn(insn, note, mem_va=mem_va))
            continue

        # Control flow: resolve branch targets and annotate with labels.
        if m in ("bl", "b", "br", "blr", "blraa", "braa") or m.startswith("b.") or m in ("cbz", "cbnz", "tbz", "tbnz"):
            # Absolute target is the first hex operand that looks like an address
            # or the first immediate after the register for cbz/tbz.
            cand = None
            if m in ("tbz", "tbnz"):
                # tbz/tbnz have the branch target as their final operand; the
                # first immediate is the tested bit number.
                matches = re.findall(r"0x[0-9a-fA-F]+", clean_ops)
                if len(matches) >= 2:
                    cand = int(matches[-1], 16)
            elif m in ("cbz", "cbnz"):
                mm = re.search(r",\s*(#?(?:0x[0-9a-fA-F]+|\d+))", clean_ops)
                if mm:
                    cand = int(mm.group(1).lstrip("#"), 0)
            else:
                mm = re.search(r"(?:0x[0-9a-fA-F]+)", clean_ops)
                if mm:
                    cand = int(mm.group(0), 0)
                elif m in ("bl", "b"):
                    mm = re.match(r"([0-9a-fA-F]+)", clean_ops)
                    if mm:
                        cand = int(mm.group(1), 16)
            if cand is not None:
                target = cand
                if m in ("bl", "b") or m.startswith("b.") or m in ("cbz", "cbnz", "tbz", "tbnz"):
                    target_label = table.describe(cand)
                    note = target_label
            result.append(AnnotatedInsn(insn, note, target=target, target_label=target_label))
            continue

        # Default: invalidate an explicit destination register.
        mm = re.match(r"([xw]\d+)\s*(?:,|$)", clean_ops)
        if mm and m not in ("cmp", "cmn", "tst", "ccmp", "ccmn", "prfm"):
            drop_x(mm.group(1))
        result.append(AnnotatedInsn(insn, note))

    return result


def format_annotated(items: list[AnnotatedInsn], width: int = 56) -> str:
    return "\n".join(item.line(width) for item in items)


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description="Annotate AArch64 disassembly text")
    ap.add_argument("asm", help="disassembly text file (or - for stdin)")
    ap.add_argument("--image", required=True, help="Mach-O backing image")
    ap.add_argument("--symbols", help="symbol/label JSON {hex_addr: name}")
    ap.add_argument("--format", choices=["auto", "llvm", "gnu"], default="auto")
    args = ap.parse_args(argv[1:])

    text = sys.stdin.read() if args.asm == "-" else Path(args.asm).read_text()
    image = MachO(args.image)
    items = parse_disassembly(text, args.format)
    labels = load_labels(args.symbols) if args.symbols else {}
    for item in annotate(items, image, labels):
        print(item.line())
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
