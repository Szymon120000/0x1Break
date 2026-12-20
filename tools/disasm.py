#!/usr/bin/env python3
"""Disassemble a virtual-address range of a decoded fileset kernelcache."""
from __future__ import annotations

import subprocess
import sys

import os
from pathlib import Path

from kern import Kernel

LLVM_MC = os.environ.get(
    "LLVM_MC", str(Path.home() / "theos/toolchain/linux/iphone/bin/llvm-mc")
)


def disasm(k: Kernel, va: int, size: int) -> list[tuple[int, str]]:
    raw = k.read(va, size)
    raw += b"\0" * ((-len(raw)) % 4)
    tokens = " ".join(f"0x{b:02x}" for b in raw)
    p = subprocess.run(
        [LLVM_MC, "--disassemble", "--triple=arm64e-apple-darwin"],
        input=tokens, capture_output=True, text=True, check=True,
    )
    insns = [ln.strip() for ln in p.stdout.splitlines() if ln.strip() and not ln.strip().startswith(".")]
    return [(va + 4 * i, ins) for i, ins in enumerate(insns)]


if __name__ == "__main__":
    k = Kernel(sys.argv[1])
    start = int(sys.argv[2], 16)
    end = int(sys.argv[3], 16)
    for a, ins in disasm(k, start, end - start):
        print(f"{a:#x}: {ins}")
