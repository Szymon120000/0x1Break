#!/usr/bin/env python3
"""Content-aligned diff of two AArch64 functions or address ranges.

Designed for stripped Mach-O images (SPTM 27.0.1 vs 27.2.1, SmartIO ASCv6).
It disassembles each range with the appropriate engine, resolves PC-relative
string references for human context, normalizes branch targets, and reports
the changed instruction blocks as text or JSON.
"""
from __future__ import annotations

import argparse
import difflib
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from annotate import AnnotatedInsn, annotate, parse_disassembly  # noqa: E402
from kdisasm import (  # noqa: E402
    choose_engine,
    disassemble_gnu,
    disassemble_llvm,
    find_gnu_objdump,
    find_llvm_objdump,
)
from macho import MachO, load_labels  # noqa: E402

BRANCH_MNEMONICS = {"b", "bl", "cbz", "cbnz", "tbz", "tbnz"}


def is_branch(mnemonic: str) -> bool:
    return mnemonic in BRANCH_MNEMONICS or mnemonic.startswith("b.")


def normalize_for_diff(insn) -> str:
    m = insn.mnemonic
    ops = insn.operands
    ops = ops.split("<", 1)[0].split(";", 1)[0].strip()
    if is_branch(m):
        if m in ("tbz", "tbnz"):
            # keep register/bit, normalize final target
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) >= 3:
                ops = ", ".join(parts[:-1] + ["TARGET"])
        elif m in ("cbz", "cbnz"):
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) >= 2:
                ops = ", ".join(parts[:-1] + ["TARGET"])
        else:
            ops = "TARGET"
    elif m == "adrp":
        ops = re.sub(r"0x[0-9a-fA-F]+", "PAGE", ops)
    # Collapse runs of whitespace and LLVM's immediate spacing.
    ops = re.sub(r"\s+", " ", ops)
    return f"{m} {ops}".strip()


def disassemble_image_range(
    image_path: str,
    start: int | None,
    stop: int | None,
    *,
    engine: str,
    symbols: str | None,
    labels: str | None,
    llvm_objdump: str | None,
    gnu_objdump: str | None,
):
    image = MachO(image_path)
    eng = choose_engine(image, engine)
    if start is None:
        raise ValueError("start address required")
    full_insns = None
    if stop is None:
        # Disassemble the text section range to locate the next function start.
        if eng == "llvm":
            text_sec = image.section("__TEXT_EXEC", "__text") or image.section("__TEXT", "__text")
        else:
            text_sec = image.section("__TEXT_EXEC", "__text")
        if text_sec is None:
            raise ValueError(f"{image_path}: no __text section to auto-detect function end")
        full_insns = (
            disassemble_llvm(image, text_sec.addr, text_sec.addr + text_sec.size, llvm_objdump)
            if eng == "llvm"
            else disassemble_gnu(image, text_sec.addr, text_sec.addr + text_sec.size, gnu_objdump)
        )
        idx = None
        for i, ins in enumerate(full_insns):
            if ins.addr == start:
                idx = i
                break
        if idx is None:
            raise ValueError(f"{image_path}: start {start:#x} not found in disassembly")
        stop = None
        for ins in full_insns[idx + 1 :]:
            if ins.mnemonic == "pacibsp":
                stop = ins.addr
                break
        if stop is None:
            stop = text_sec.addr + text_sec.size
        insns = [i for i in full_insns if start <= i.addr < stop]
    else:
        if eng == "llvm":
            insns = disassemble_llvm(image, start, stop, llvm_objdump)
        else:
            insns = disassemble_gnu(image, start, stop, gnu_objdump)
    label_map: dict[int, str] = {}
    if symbols:
        label_map.update(load_labels(symbols))
    if labels:
        label_map.update(load_labels(labels))
    ann = annotate(insns, image, label_map)
    return image, ann, start, stop, eng


def insn_record(item: AnnotatedInsn) -> dict:
    return {
        "addr": f"0x{item.insn.addr:x}",
        "mnemonic": item.insn.mnemonic,
        "text": item.insn.text,
        "note": item.note,
    }


def run_diff(
    a_bin: str,
    a_start: int,
    a_stop: int | None,
    b_bin: str,
    b_start: int,
    b_stop: int | None,
    *,
    engine: str = "auto",
    a_symbols: str | None = None,
    b_symbols: str | None = None,
    a_labels: str | None = None,
    b_labels: str | None = None,
    llvm_objdump: str | None = None,
    gnu_objdump: str | None = None,
    context: int = 0,
):
    if engine == "gnu":
        find_gnu_objdump(gnu_objdump)
    elif engine in ("llvm", "auto"):
        if engine == "llvm" or not (
            Path(a_bin).stat().st_size >= 16 * 1024 * 1024 or "kernelcache" in Path(a_bin).name
        ):
            find_llvm_objdump(llvm_objdump)
    _, a_items, a_start, a_stop, a_eng = disassemble_image_range(
        a_bin, a_start, a_stop, engine=engine, symbols=a_symbols, labels=a_labels,
        llvm_objdump=llvm_objdump, gnu_objdump=gnu_objdump,
    )
    _, b_items, b_start, b_stop, b_eng = disassemble_image_range(
        b_bin, b_start, b_stop, engine=engine, symbols=b_symbols, labels=b_labels,
        llvm_objdump=llvm_objdump, gnu_objdump=gnu_objdump,
    )
    a_tokens = [normalize_for_diff(x.insn) for x in a_items]
    b_tokens = [normalize_for_diff(x.insn) for x in b_items]
    sm = difflib.SequenceMatcher(None, a_tokens, b_tokens, autojunk=False)
    opcodes = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        opcodes.append(
            {
                "tag": tag,
                "a_indices": [i1, i2],
                "b_indices": [j1, j2],
                "a": [insn_record(x) for x in a_items[i1:i2]],
                "b": [insn_record(x) for x in b_items[j1:j2]],
            }
        )
    result = {
        "a": {
            "binary": str(a_bin),
            "engine": a_eng,
            "start": f"0x{a_start:x}",
            "stop": f"0x{a_stop:x}",
            "instructions": len(a_items),
        },
        "b": {
            "binary": str(b_bin),
            "engine": b_eng,
            "start": f"0x{b_start:x}",
            "stop": f"0x{b_stop:x}",
            "instructions": len(b_items),
        },
        "ratio": sm.ratio(),
        "changed_blocks": len(opcodes),
        "blocks": opcodes,
    }
    return result, a_items, b_items, a_tokens, b_tokens, sm


def print_text(result, a_items, b_items, a_tokens, b_tokens, sm, max_blocks=None, context=0):
    a = result["a"]
    b = result["b"]
    print(
        f"=== A {a['start']}..{a['stop']} ({a['instructions']} insns)  "
        f"B {b['start']}..{b['stop']} ({b['instructions']} insns)  ratio={result['ratio']:.4f}"
    )
    blocks = [op for op in sm.get_opcodes() if op[0] != "equal"]
    if max_blocks is not None:
        blocks = blocks[:max_blocks]
    for idx, (tag, i1, i2, j1, j2) in enumerate(blocks):
        print(f"--- block {idx} {tag} A[{i1}:{i2}] B[{j1}:{j2}]")
        if context:
            for k in range(max(0, i1 - context), min(len(a_items), i2 + context)):
                print(f"  A {a_items[k].line()}")
            for k in range(max(0, j1 - context), min(len(b_items), j2 + context)):
                print(f"  B {b_items[k].line()}")
        else:
            for k in range(i1, i2):
                print(f"  A {a_items[k].line()}")
            for k in range(j1, j2):
                print(f"  B {b_items[k].line()}")


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description="Diff two AArch64 functions/ranges")
    ap.add_argument("--a-bin", required=True)
    ap.add_argument("--a-start", required=True)
    ap.add_argument("--a-stop")
    ap.add_argument("--b-bin", required=True)
    ap.add_argument("--b-start", required=True)
    ap.add_argument("--b-stop")
    ap.add_argument("--a-symbols")
    ap.add_argument("--b-symbols")
    ap.add_argument("--a-labels")
    ap.add_argument("--b-labels")
    ap.add_argument("--symbols", help="apply one symbol JSON to both sides")
    ap.add_argument("--labels", help="apply one label JSON to both sides")
    ap.add_argument("--engine", choices=["auto", "llvm", "gnu"], default="auto")
    ap.add_argument("--llvm-objdump")
    ap.add_argument("--gnu-objdump")
    ap.add_argument("--json-out")
    ap.add_argument("--max-blocks", type=int)
    ap.add_argument("--context", type=int, default=0)
    args = ap.parse_args(argv[1:])
    if args.symbols:
        args.a_symbols = args.a_symbols or args.symbols
        args.b_symbols = args.b_symbols or args.symbols
    if args.labels:
        args.a_labels = args.a_labels or args.labels
        args.b_labels = args.b_labels or args.labels
    a_start = int(args.a_start, 0)
    b_start = int(args.b_start, 0)
    a_stop = int(args.a_stop, 0) if args.a_stop else None
    b_stop = int(args.b_stop, 0) if args.b_stop else None
    result, a_items, b_items, a_tokens, b_tokens, sm = run_diff(
        args.a_bin, a_start, a_stop, args.b_bin, b_start, b_stop,
        engine=args.engine, a_symbols=args.a_symbols, b_symbols=args.b_symbols,
        a_labels=args.a_labels, b_labels=args.b_labels,
        llvm_objdump=args.llvm_objdump, gnu_objdump=args.gnu_objdump, context=args.context,
    )
    if args.json_out:
        Path(args.json_out).write_text(json.dumps(result, indent=2) + "\n")
    print_text(result, a_items, b_items, a_tokens, b_tokens, sm,
               max_blocks=args.max_blocks, context=args.context)
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
