#!/usr/bin/env python3
"""Print the fixed AppleAVE2 disassembly between two virtual addresses."""
import re
import sys
from pathlib import Path

ASM = str(Path(__file__).resolve().parents[2] / "work/ave2_text_exec_2701_fixed.asm")

def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: show.py START END (hex, inclusive)")
    start, end = (int(x, 16) & ((1 << 64) - 1) for x in sys.argv[1:3])
    for line in open(ASM, errors="replace"):
        m = re.match(r"^([0-9a-f]{16}):", line)
        if not m:
            continue
        a = int(m.group(1), 16)
        if a < start:
            continue
        if a > end:
            break
        print(line, end="")

if __name__ == "__main__":
    main()
