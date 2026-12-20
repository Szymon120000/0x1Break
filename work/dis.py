#!/usr/bin/env python3
"""Safe chunked AArch64 disassembler for decoded kernelcaches."""
from __future__ import annotations
import bisect
import json
import os
import re
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
from kern import Kernel

LLVM_MC = os.environ.get(
    'LLVM_MC', str(Path.home() / 'theos/toolchain/linux/iphone/bin/llvm-mc')
)
DEFAULT_KC = ROOT / 'inputs/27.0.1_24A446.kernelcache.decoded'


def disasm_chunk(raw: bytes, timeout: float = 2.0) -> list[str] | None:
    tokens = ' '.join(f'0x{b:02x}' for b in raw)
    try:
        p = subprocess.run(
            [LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
            input=tokens, capture_output=True, text=True, timeout=timeout,
        )
    except subprocess.TimeoutExpired:
        return None
    if p.returncode != 0:
        return None
    return [ln.strip() for ln in p.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]


def disasm_safe(raw: bytes, chunk_insns: int = 16, timeout: float = 2.0) -> list[tuple[int, str]]:
    raw = raw[:len(raw) - (len(raw) % 4)]
    out = []
    for off in range(0, len(raw), chunk_insns * 4):
        c = raw[off:off + chunk_insns * 4]
        lines = disasm_chunk(c, timeout)
        if lines is None or len(lines) != len(c) // 4:
            lines = []
            for i in range(0, len(c), 4):
                one = disasm_chunk(c[i:i+4], 0.5)
                if one and len(one) == 1:
                    lines.append(one[0])
                else:
                    lines.append(f'.word 0x{struct.unpack("<I", c[i:i+4])[0]:08x}')
        out.extend(lines)
    return out


def load_symbols(kc: Path):
    sym = json.load(open(str(kc) + '.symbols.json'))
    items = sorted((int(a), n) for a, n in sym.items())
    addrs = [a for a, _ in items]
    return items, addrs


def near_symbol(items, addrs, a):
    i = bisect.bisect_right(addrs, a) - 1
    if i < 0:
        return ''
    base, name = items[i]
    return name + ('' if a == base else f'+0x{a-base:x}')


def annotate(kc: Path, start: int, end: int, chunk: int = 16):
    k = Kernel(kc)
    items, addrs = load_symbols(kc)
    raw = k.read(start, end - start)
    for i, ins in enumerate(disasm_safe(raw, chunk, 2.0)):
        a = start + 4 * i
        extra = ''
        m = re.match(r'(bl|b|b\.\w+|cbz|cbnz|tbz|tbnz)\s', ins)
        if m:
            imms = re.findall(r'#(-?\d+)', ins)
            if imms:
                tgt = a + int(imms[-1])
                extra = f' ; -> {tgt:#x} {near_symbol(items, addrs, tgt)}'
        print(f'{a:#x}: {ins}{extra}')


if __name__ == '__main__':
    kc = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_KC
    start = int(sys.argv[2], 16)
    end = int(sys.argv[3], 16)
    annotate(kc, start, end)
