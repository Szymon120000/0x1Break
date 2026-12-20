#!/usr/bin/env python3
"""Disassemble a VA range from the extracted 27.0.1 dyld shared cache.

The A2S table used by this cache has a 0x24-byte header followed by packed
12-byte records: u64 address, u32 string-table offset.  Records are sorted by
address.  This script decodes control-flow and ADRP operands directly so it
does not depend on the synthetic addresses llvm-mc prints for raw bytes.
"""
from __future__ import annotations

import bisect
import mmap
import os
import re
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DSC = ROOT / 'work/dsc2701/24A446__iPhone17,3'
INFO = ROOT / 'work/dsc2701_info.txt'
A2S_PATH = DSC / 'dyld_shared_cache_arm64e.a2s'
LLVM_MC = __import__('os').environ.get('LLVM_MC', str(Path.home() / 'theos/toolchain/linux/iphone/bin/llvm-mc'))


def load_maps():
    cur = 'base'
    maps = []
    for line in INFO.read_text().splitlines():
        m = re.match(r'> Cache \(\.(.*?)\)', line)
        if m:
            cur = '.' + m.group(1)
            continue
        parts = [p.strip() for p in line.split('|')]
        if len(parts) >= 6 and parts[0].startswith('__') and parts[4].startswith('0x') and parts[5].startswith('0x'):
            seg = parts[0]
            size = int(parts[3].split()[0], 16)
            addr = int(parts[4], 16)
            off = int(parts[5], 16)
            path = DSC / ('dyld_shared_cache_arm64e' + (cur if cur != 'base' else ''))
            maps.append((addr, addr + size, off, path, seg, cur))
    maps.sort()
    return maps


MAPS = load_maps()
MAP_STARTS = [m[0] for m in MAPS]


def locate(va):
    i = bisect.bisect_right(MAP_STARTS, va) - 1
    if i >= 0:
        a, b, off, path, seg, cur = MAPS[i]
        if a <= va < b:
            return path, off + (va - a), seg, cur
    return None


def read_va(va, n):
    r = locate(va)
    if not r:
        raise ValueError(f'unmapped VA {va:#x}')
    path, foff, seg, cur = r
    with open(path, 'rb') as f:
        f.seek(foff)
        return f.read(n)


class A2S:
    def __init__(self):
        self.f = open(A2S_PATH, 'rb')
        self.m = mmap.mmap(self.f.fileno(), 0, access=mmap.ACCESS_READ)
        self.strbase = 0xf13ea68
        self.recbase = 0x24
        self.n = (self.strbase - self.recbase) // 12
        self.addrs = None

    def rec(self, i):
        return struct.unpack_from('<QI', self.m, self.recbase + i * 12)

    def cstr(self, off):
        e = self.m.find(b'\0', self.strbase + off)
        return self.m[self.strbase + off:e].decode('utf-8', 'replace')

    def lower_bound(self, addr):
        lo, hi = 0, self.n
        while lo < hi:
            mid = (lo + hi) // 2
            if self.rec(mid)[0] < addr:
                lo = mid + 1
            else:
                hi = mid
        return lo

    def near(self, addr):
        i = self.lower_bound(addr)
        if i >= self.n:
            return None
        a, off = self.rec(i)
        if a != addr:
            if i == 0:
                return None
            i -= 1
            a, off = self.rec(i)
        return a, self.cstr(off)

    def exact(self, addr):
        i = self.lower_bound(addr)
        if i < self.n and self.rec(i)[0] == addr:
            a, off = self.rec(i)
            return self.cstr(off)
        return None

    def after(self, addr):
        i = self.lower_bound(addr)
        if i < self.n and self.rec(i)[0] == addr:
            i += 1
        if i < self.n:
            a, off = self.rec(i)
            return a, self.cstr(off)
        return None

    def named(self, addr):
        i = self.lower_bound(addr)
        if i >= self.n:
            return ''
        a, off = self.rec(i)
        name = self.cstr(off)
        if a == addr:
            return name
        if i == 0:
            return ''
        pa, poff = self.rec(i - 1)
        return self.cstr(poff) + f'+0x{addr-pa:x}'


A2S_TAB = A2S()


def disasm_raw(raw):
    raw = raw[:len(raw) - (len(raw) % 4)]
    toks = ' '.join(f'0x{b:02x}' for b in raw)
    p = subprocess.run([LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
                       input=toks, capture_output=True, text=True)
    lines = [ln.strip() for ln in p.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]
    if p.returncode != 0 or len(lines) != len(raw) // 4:
        lines = []
        for i in range(0, len(raw), 4):
            t = ' '.join(f'0x{b:02x}' for b in raw[i:i+4])
            q = subprocess.run([LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
                               input=t, capture_output=True, text=True)
            l2 = [ln.strip() for ln in q.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]
            lines.append(l2[0] if q.returncode == 0 and len(l2) == 1 else f'.word 0x{struct.unpack("<I",raw[i:i+4])[0]:08x}')
    return lines


def sext(v, bits):
    return v - (1 << bits) if v & (1 << (bits - 1)) else v


def decode_target(pc, word, mnem):
    op = mnem.split()[0]
    if op in ('b', 'bl'):
        imm = seint=(word & 0x03ffffff)
        imm = sext(imm, 26) * 4
        return pc + imm, 'B' if op == 'b' else 'BL'
    if op.startswith('b.'):
        imm = sext((word >> 5) & 0x7ffff, 19) * 4
        return pc + imm, 'COND'
    if op in ('cbz', 'cbnz'):
        imm = sext((word >> 5) & 0x7ffff, 19) * 4
        return pc + imm, 'CB'
    if op in ('tbz', 'tbnz'):
        imm = sext((word >> 5) & 0x3fff, 14) * 4
        return pc + imm, 'TB'
    if op == 'adrp':
        imm = ((word >> 5) & 0x7ffff) << 2 | ((word >> 29) & 3)
        imm = sext(imm, 21)
        return (pc & ~0xfff) + (imm << 12), 'ADRP'
    if op == 'adr':
        imm = ((word >> 5) & 0x7ffff) << 2 | ((word >> 29) & 3)
        imm = sext(imm, 21)
        return pc + imm, 'ADR'
    if op.startswith('ldr') and 'literal' not in op:
        # LDR (literal): bits 27..24 == 0110, bit 31 may be 0; also LDRSW/PRFM.
        if (word & 0x3b000000) == 0x18000000:
            imm = sext((word >> 5) & 0x7ffff, 19) * 4
            return pc + imm, 'LIT'
    return None, None


def annotate(start, end, symbols=None):
    raw = read_va(start, end - start)
    lines = disasm_raw(raw)
    out = []
    for i, mnem in enumerate(lines):
        pc = start + i * 4
        word = struct.unpack_from('<I', raw, i * 4)[0]
        ann = ''
        tgt, kind = decode_target(pc, word, mnem)
        if tgt is not None:
            if kind in ('BL', 'B', 'COND', 'CB', 'TB'):
                ann = f' ; -> {tgt:#x} {A2S_TAB.named(tgt)}'
            elif kind in ('ADRP', 'ADR', 'LIT'):
                ann = f' ; @ {tgt:#x} {A2S_TAB.named(tgt)}'
        if symbols and pc in symbols:
            out.append(f'\n{symbols[pc]}:')
        out.append(f'{pc:#x}:  {mnem}{ann}')
    return '\n'.join(out)


if __name__ == '__main__':
    start = int(sys.argv[1], 16)
    end = int(sys.argv[2], 16)
    print(annotate(start, end))
