#!/usr/bin/env python3
"""Disassemble and annotate an address range from an Apple Mach-O image.

Engines:
  llvm : feed the Mach-O directly to LLVM 21's llvm-objdump.  Required for
         SPTM/SmartIO because older GNU objdump cannot decode CAS/PAuth.
  gnu  : extract raw bytes from segments and disassemble with raw-binary GNU
         objdump.  This is the reliable path for the 73 MB kernelcache where
         LLVM objdump's Mach-O symbol/section handling can emit no code.
  auto : use gnu for images >= 16 MiB or paths named *.kernelcache*, else llvm.
"""
from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from annotate import annotate, parse_disassembly  # noqa: E402
from macho import MachO, load_labels  # noqa: E402

DEFAULT_LLVM_OBJDUMP = (
    str(Path.home() / ".local/share/swiftly/toolchains/6.4.1/usr/bin/llvm-objdump")
)


def find_llvm_objdump(explicit: str | None = None) -> str:
    candidates = [
        explicit,
        os.environ.get("LLVM_OBJDUMP"),
        DEFAULT_LLVM_OBJDUMP,
        shutil.which("llvm-objdump"),
    ]
    for c in candidates:
        if c and Path(c).exists():
            return c
    raise RuntimeError("llvm-objdump not found; pass --llvm-objdump or set LLVM_OBJDUMP")


def find_gnu_objdump(explicit: str | None = None) -> str:
    candidates = [explicit, os.environ.get("GNU_OBJDUMP"), "aarch64-linux-gnu-objdump"]
    for c in candidates:
        if c and shutil.which(c):
            return c
    raise RuntimeError("aarch64-linux-gnu-objdump not found; pass --gnu-objdump")


def disassemble_llvm(
    image: MachO, start: int, stop: int, llvm_objdump: str | None = None
) -> list:
    objdump = find_llvm_objdump(llvm_objdump)
    cmd = [
        objdump,
        "-d",
        f"--start-address={start:#x}",
        f"--stop-address={stop:#x}",
        str(image.path),
    ]
    proc = subprocess.run(cmd, check=True, capture_output=True, text=True)
    return parse_disassembly(proc.stdout, "llvm")


def disassemble_gnu(
    image: MachO, start: int, stop: int, gnu_objdump: str | None = None
):
    if stop <= start:
        return []
    objdump = find_gnu_objdump(gnu_objdump)
    data = image.read_va(start, stop - start)
    with tempfile.NamedTemporaryFile(prefix="kc-", suffix=".bin") as tf:
        tf.write(data)
        tf.flush()
        cmd = [
            objdump,
            "-D",
            "-b",
            "binary",
            "-m",
            "aarch64",
            f"--adjust-vma={start:#x}",
            tf.name,
        ]
        proc = subprocess.run(cmd, check=True, capture_output=True, text=True)
    return parse_disassembly(proc.stdout, "gnu")


def choose_engine(image: MachO, requested: str) -> str:
    if requested != "auto":
        return requested
    if image.path.stat().st_size >= 16 * 1024 * 1024 or "kernelcache" in image.path.name:
        return "gnu"
    return "llvm"


def disassemble_range(
    image_path: str | Path,
    start: int,
    stop: int,
    *,
    engine: str = "auto",
    symbols_path: str | Path | None = None,
    labels_path: str | Path | None = None,
    llvm_objdump: str | None = None,
    gnu_objdump: str | None = None,
    do_annotate: bool = True,
):
    image = MachO(image_path)
    engine = choose_engine(image, engine)
    if engine == "llvm":
        insns = disassemble_llvm(image, start, stop, llvm_objdump)
    else:
        insns = disassemble_gnu(image, start, stop, gnu_objdump)
    if not do_annotate:
        return image, insns, None
    labels: dict[int, str] = {}
    if symbols_path:
        labels.update(load_labels(symbols_path))
    if labels_path:
        labels.update(load_labels(labels_path))
    annotated = annotate(insns, image, labels)
    return image, insns, annotated


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description="Annotated Mach-O disassembler")
    ap.add_argument("image", help="Mach-O image path")
    ap.add_argument("start", help="start VA (hex)")
    ap.add_argument("stop", help="stop VA (hex, exclusive)")
    ap.add_argument("--symbols", help="symbol JSON {hex_addr: name}")
    ap.add_argument("--labels", help="additional label JSON")
    ap.add_argument("--engine", choices=["auto", "llvm", "gnu"], default="auto")
    ap.add_argument("--llvm-objdump")
    ap.add_argument("--gnu-objdump")
    ap.add_argument("--raw", action="store_true", help="do not annotate")
    args = ap.parse_args(argv[1:])
    start, stop = int(args.start, 0), int(args.stop, 0)
    image = MachO(args.image)
    engine = choose_engine(image, args.engine)
    if engine == "llvm":
        insns = disassemble_llvm(image, start, stop, args.llvm_objdump)
    else:
        insns = disassemble_gnu(image, start, stop, args.gnu_objdump)
    if args.raw:
        for insn in insns:
            print(f"{insn.addr:016x}: {insn.text}")
        return 0
    labels: dict[int, str] = {}
    if args.symbols:
        labels.update(load_labels(args.symbols))
    if args.labels:
        labels.update(load_labels(args.labels))
    for item in annotate(insns, image, labels):
        print(item.line())
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
