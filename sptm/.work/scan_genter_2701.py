#!/usr/bin/env python3
"""Scan the 27.0.1 D84AP kernelcache for SPTM GENTER wrapper sites.

Writes a deterministic report to stdout: wrapper VA, selector, guard/fallback
choice, nearest symbols, and call sites of the wrapper (direct bl sites found
in __TEXT_EXEC/__PRELINK_TEXT).  Read-only analysis.
"""
import bisect
import json
import re
import struct
import sys

sys.path.insert(0, 'tools')
from macho import MachO

KC = '../inputs/27.0.1_24A446.kernelcache.decoded'
SYMS = '../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json'

m = MachO(KC)
syms = {int(k): v for k, v in json.load(open(SYMS)).items()}
sym_addrs = sorted(syms)
text_exec = [s for s in m.segments if s.name == '__TEXT_EXEC'][0]

def va_to_off(va):
    return m.vm_to_fileoff(va)

def rd32(va):
    off = va_to_off(va)
    if off is None:
        return None
    return struct.unpack_from('<I', m.data, off)[0]

def decode_adrp(w, pc):
    if (w & 0x9f000000) != 0x90000000:
        return None
    rd = w & 31
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7ffff
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    base = pc & ~0xfff
    return rd, (base + (imm << 12)) & 0xffffffffffffffff

def decode_branch(w, pc):
    if (w & 0xfc000000) == 0x94000000:
        imm = w & 0x3ffffff
        if imm & (1 << 25):
            imm -= 1 << 26
        return 'bl', (pc + (imm << 2)) & 0xffffffffffffffff
    if (w & 0xfc000000) == 0x14000000:
        imm = w & 0x3ffffff
        if imm & (1 << 25):
            imm -= 1 << 26
        return 'b', (pc + (imm << 2)) & 0xffffffffffffffff
    return None

def nearest_sym(va, before=True):
    i = bisect.bisect_right(sym_addrs, va)
    if before and i > 0:
        a = sym_addrs[i-1]
        return a, syms[a], va - a
    if not before and i < len(sym_addrs):
        a = sym_addrs[i]
        return a, syms[a], a - va
    return None

def sym_at(va):
    # exact or nearest preceding <= 8 bytes
    r = nearest_sym(va)
    if r and r[2] <= 8:
        return r
    return None

# Find all GENTER (0x00201420) instructions in __TEXT_EXEC.
segs = [s for s in m.segments if s.name in ('__TEXT_EXEC', '__PRELINK_TEXT')]
genter = []
for seg in segs:
    off = seg.fileoff
    end = off + seg.filesize
    data = m.data
    pat = b'\x20\x14\x20\x00'
    i = off
    while True:
        j = data.find(pat, i, end)
        if j < 0:
            break
        va = seg.vmaddr + (j - off)
        genter.append(va)
        i = j + 1

print(f'GENTER occurrences in {[s.name for s in segs]}: {len(genter)}')

# For each GENTER, locate the wrapper header (pacibsp within preceding 0x80 bytes)
# and decode the selector movz x16,#imm and guard loads.
rows = []
for gva in genter:
    # Find the wrapper start: nearest preceding pacibsp (0xd503237f) or
    # stp x29,x30,[sp,#-16]! (0xa9bf7bfd) whose preceding word is pacibsp.
    start = None
    for back in range(4, 0x90, 4):
        w = rd32(gva - back)
        if w == 0xa9bf7bfd:
            prev = rd32(gva - back - 4)
            if prev == 0xd503237f:
                start = gva - back - 4
                break
            start = gva - back
            break
        if w == 0xd503237f:
            start = gva - back
            break
    if start is None:
        start = gva - 0x20
    # selector: scan window start..gva for movz/movk x16 sequences
    sel = None
    movz_count = 0
    for a in range(start, gva, 4):
        w = rd32(a)
        if w is None:
            continue
        # movz x16,#imm16 : sf=1 opc=10 100101 hw(2) imm16 Rd
        if (w & 0xffe0001f) == 0xd2800010:
            sel = (w >> 5) & 0xffff
            movz_count += 1
        elif (w & 0xffe0001f) == 0xf2800010 and sel is not None:
            # movk x16,#imm16,lsl #shift
            hw = (w >> 21) & 3
            imm = ((w >> 5) & 0xffff) << (16 * hw)
            sel &= ~(0xffff << (16 * hw))
            sel |= imm
    # identify guard ADRP target 0xfffffff007d93000 in window
    guard = False
    guard_off = None
    for a in range(start - 0x20, gva + 0x20, 4):
        w = rd32(a)
        if w is None:
            continue
        d = decode_adrp(w, a)
        if d and d[0] == 8 and d[1] == 0xfffffff007d93000:
            guard = True
            guard_off = a
    # find final bl target after GENTER within next 0x20 bytes
    next_bl = None
    for a in range(gva + 4, gva + 0x24, 4):
        w = rd32(a)
        if w is None:
            continue
        br = decode_branch(w, a)
        if br and br[0] == 'bl':
            next_bl = br[1]
            break
    r = nearest_sym(start)
    sname = r[1] if r and r[2] <= 0x10 else None
    rows.append((start, gva, sel, movz_count, guard, next_bl, sname,
                 (r[0], r[1], r[2]) if r else None))

print(f'wrappers with selector: {sum(1 for r in rows if r[2] is not None)}')
print(f'with guard adrp: {sum(1 for r in rows if r[4])}')
print(f'with next bl=0xa78fa50: {sum(1 for r in rows if r[5] == 0xfffffff00a78fa50)}')
print('\nNon-wrapper/odd GENTER sites:')
for r in rows:
    if r[2] is None or not r[4] or r[5] != 0xfffffff00a78fa50:
        print(f'  start={r[0]:#x} genter={r[1]:#x} sel={r[2]} n={r[3]} guard={r[4]} bl={r[5] and hex(r[5])} sym={r[6]}')

# Group by selector.
by_sel = {}
for r in rows:
    if r[2] is not None and r[4] and r[5] == 0xfffffff00a78fa50:
        by_sel.setdefault(r[2], []).append(r)

print(f'\nDistinct wrapper selectors: {len(by_sel)}')
print('selector  count  wrapper-start(s)               nearest-symbol')
for sel in sorted(by_sel):
    rs = by_sel[sel]
    starts = ', '.join(hex(r[0]) for r in rs)
    names = []
    for r in rs:
        nm = r[6] or (r[7][1] + f'+{r[7][2]:#x}' if r[7] else '?')
        names.append(f'{nm} (genter {r[1]:#x})')
    print(f'{sel:#06x}   {len(rs):2d}   {starts:44s}  {"; ".join(names)}')

# Find direct call sites of each wrapper in executable segments.
# First build wrapper start -> selector map, and also include +4 (after pacibsp) targets.
wrapper_by_start = {}
for r in rows:
    start, genter, sel = r[0], r[1], r[2]
    for target in {start, start + 4}:
        wrapper_by_start.setdefault(target, []).append(r)

print('\nDirect call sites (bl) into wrappers (in __TEXT_EXEC + __PRELINK_TEXT):')
callers = {}
for seg in ( [s for s in m.segments if s.name == '__TEXT_EXEC'][0],
             [s for s in m.segments if s.name == '__PRELINK_TEXT'][0] ):
    off = seg.fileoff
    for i in range(seg.fileoff, seg.fileoff + seg.filesize, 4):
        w = struct.unpack_from('<I', m.data, i)[0]
        if (w & 0xfc000000) != 0x94000000:
            continue
        imm = w & 0x3ffffff
        if imm & (1 << 25):
            imm -= 1 << 26
        pc = seg.vmaddr + (i - seg.fileoff)
        tgt = pc + (imm << 2)
        if tgt in wrapper_by_start:
            callers.setdefault(tgt, []).append(pc)

for sel in sorted(by_sel):
    for r in by_sel[sel]:
        start = r[0]
        cts = []
        for t in (start, start + 4):
            cts.extend(callers.get(t, []))
        cts = sorted(set(cts))
        print(f'sel {sel:#06x} wrapper {start:#x} calls={len(cts)}')
        for c in cts:
            nr = nearest_sym(c)
            nm = nr[1] + f'+{nr[2]:#x}' if nr else '?'
            print(f'    from {c:#x} {nm}')
