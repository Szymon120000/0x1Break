#!/usr/bin/env python3
"""Regenerate the full 24-writer/236-read bootstrap-stage reference catalogs.

Reads the corrected exact-reference resolver in .work/exact_refs.py rather than
the stale 21-writer snapshots.  Instruction sequences are delimited by ' || '
so inline LLVM disassembly comments (which themselves contain ' ; ') cannot be
mistaken for separators.
"""
import sys, re
sys.path.insert(0, '.work')
sys.path.insert(0, 'tools')
from view import load
from funcmap import functions, strs_in
from exact_refs import analyze, NORETURN

TARGET = 0xfffffff0271061c0
TARGET_SLOT = 0xfffffff0271011c0

# (writer VA -> (mask text, bit text, duplicate-branch target or None))
META = {
 '2701': {
  0xfffffff0270b1d98: ('(old & 2) + 2 (dynamic 0x2/0x4)', 'bit1->bit2 progression', 0xfffffff0270b1de0),
  0xfffffff0270b1f94: ('0x2000', 'bit13', 0xfffffff0270b2010),
  0xfffffff0270b2380: ('0x20000', 'bit17', 0xfffffff0270b2428),
  0xfffffff0270b2f14: ('0x1', 'bit0', 0xfffffff0270b4388),
  0xfffffff0270b4094: ('0x8', 'bit3', 0xfffffff0270b4480),
  0xfffffff0270b42f4: ('0x40000', 'bit18', 0xfffffff0270b4488),
  0xfffffff0270b4f70: ('0x8000', 'bit15', 0xfffffff0270b5060),
  0xfffffff0270b5b54: ('0x10000', 'bit16', 0xfffffff0270b5be0),
  0xfffffff0270b5c9c: ('0x4000', 'bit14', 0xfffffff0270b5cd8),
  0xfffffff0270bbb40: ('0x800000', 'bit23', 0xfffffff0270bbb90),
  0xfffffff0270d38f8: ('caller x0=0x1000 (observed call 0xfffffff0270b5860)', 'bit12', 0xfffffff0270d3908),
  0xfffffff0270d5e00: ('0x10', 'bit4', 0xfffffff0270d92c0),
  0xfffffff0270d6014: ('0x20', 'bit5', 0xfffffff0270d92c8),
  0xfffffff0270d7310: ('0x1000000', 'bit24', 0xfffffff0270d9394),
  0xfffffff0270d7670: ('0x40', 'bit6', 0xfffffff0270d93d4),
  0xfffffff0270d7cb4: ('0x100', 'bit8', 0xfffffff0270d9400),
  0xfffffff0270d8f64: ('0x80000', 'bit19', 0xfffffff0270d9670),
  0xfffffff0270d8fd8: ('0x200', 'bit9', 0xfffffff0270d9690),
  0xfffffff0270da278: ('0x200000', 'bit21', 0xfffffff0270dc54c),
  0xfffffff0270dbc68: ('0x100000', 'bit20', 0xfffffff0270dc5a8),
  0xfffffff0270dbcac: ('0x80', 'bit7', 0xfffffff0270dc5b0),
  0xfffffff0270dbf78: ('0x400', 'bit10', 0xfffffff0270dc5b8),
  0xfffffff0270dc130: ('0x800', 'bit11', 0xfffffff0270dc5f0),
  0xfffffff0270dcdb4: ('0x400000', 'bit22', 0xfffffff0270dce10),
 },
 '2721': {
  0xfffffff0270b26fc: ('(old & 2) + 2 (dynamic 0x2/0x4)', 'bit1->bit2 progression', 0xfffffff0270b2744),
  0xfffffff0270b28f8: ('0x2000', 'bit13', 0xfffffff0270b2974),
  0xfffffff0270b2ce4: ('0x20000', 'bit17', 0xfffffff0270b2d8c),
  0xfffffff0270b3878: ('0x1', 'bit0', 0xfffffff0270b4df0),
  0xfffffff0270b4afc: ('0x8', 'bit3', 0xfffffff0270b4f10),
  0xfffffff0270b4d5c: ('0x40000', 'bit18', 0xfffffff0270b4f18),
  0xfffffff0270b5a00: ('0x8000', 'bit15', 0xfffffff0270b5af0),
  0xfffffff0270b65e4: ('0x10000', 'bit16', 0xfffffff0270b6670),
  0xfffffff0270b672c: ('0x4000', 'bit14', 0xfffffff0270b6768),
  0xfffffff0270bc85c: ('0x800000', 'bit23', 0xfffffff0270bc8ac),
  0xfffffff0270d4794: ('caller x0=0x1000 (observed call 0xfffffff0270b62f0)', 'bit12', 0xfffffff0270d47a4),
  0xfffffff0270d6c9c: ('0x10', 'bit4', 0xfffffff0270da15c),
  0xfffffff0270d6eb0: ('0x20', 'bit5', 0xfffffff0270da164),
  0xfffffff0270d81ac: ('0x1000000', 'bit24', 0xfffffff0270da230),
  0xfffffff0270d850c: ('0x40', 'bit6', 0xfffffff0270da270),
  0xfffffff0270d8b50: ('0x100', 'bit8', 0xfffffff0270da29c),
  0xfffffff0270d9e00: ('0x80000', 'bit19', 0xfffffff0270da50c),
  0xfffffff0270d9e74: ('0x200', 'bit9', 0xfffffff0270da52c),
  0xfffffff0270db114: ('0x200000', 'bit21', 0xfffffff0270dd3e8),
  0xfffffff0270dcb04: ('0x100000', 'bit20', 0xfffffff0270dd444),
  0xfffffff0270dcb48: ('0x80', 'bit7', 0xfffffff0270dd44c),
  0xfffffff0270dce14: ('0x400', 'bit10', 0xfffffff0270dd454),
  0xfffffff0270dcfcc: ('0x800', 'bit11', 0xfffffff0270dd48c),
  0xfffffff0270ddc50: ('0x400000', 'bit22', 0xfffffff0270ddcac),
 },
}

def fmt_insn(x):
    a, raw, mn, ops = x
    return f'{a:#x}:{mn} {ops}'

def slice_seq(ins, idx, lo, hi, center=None, before=6, after=6):
    out = []
    for j in range(max(lo, idx - before), min(hi, idx + after + 1)):
        s = fmt_insn(ins[j])
        if j == center:
            s = '*' + s
        out.append(s)
    return ' || '.join(out)

def main():
    refs_out, sem_out, rep_out = [], [], []
    for ver in ('2701', '2721'):
        m, ins = load(ver)
        _, _, fs = functions(ver)
        addr_idx = {x[0]: i for i, x in enumerate(ins)}
        # map each instruction index to its function range
        f_range = {}
        f_start_of = {}
        for si, ei in fs:
            for j in range(si, ei):
                f_range[j] = (si, ei)
                f_start_of[j] = ins[si][0]
        res = analyze(ver, [TARGET])
        rows = sorted(set(res[TARGET]))
        reads = [r for r in rows if r[4] == 'read']
        writes = [r for r in rows if r[4] == 'write']
        addrs = [r for r in rows if r[4] == 'addr']
        assert len(writes) == 24, (ver, len(writes))
        assert len(reads) == 236, (ver, len(reads))
        assert len(addrs) == 104, (ver, len(addrs))
        assert set(r[1] for r in writes) == set(META[ver]), ver
        refs_out.append(f'==== {ver} writes {len(writes)} reads {len(reads)} addrs {len(addrs)} target {TARGET:#x} (delimiter " || ")')
        for fstart, a, mn, ops, kind in sorted(reads + writes, key=lambda r: (0 if r[4] == 'read' else 1, r[1])):
            j = addr_idx[a]
            si, ei = f_range[j]
            if kind == 'read':
                nxt = ins[j + 1] if j + 1 < ei else None
                ctx = fmt_insn(ins[j]) + (' || ' + fmt_insn(nxt) if nxt else '')
            else:
                ctx = slice_seq(ins, j, si, ei, center=j)
            refs_out.append(f'{"R" if kind == "read" else "W"} {a:#x} fn={ins[si][0]:#x} :: {ctx}')
        refs_out.append('')
        sem_out.append('############################## ' + ver)
        rep_out.append('############################## ' + ver)
        for fstart, a, mn, ops, kind in sorted(writes, key=lambda r: r[1]):
            j = addr_idx[a]
            si, ei = f_range[j]
            mask, bit, dup = META[ver][a]
            fn_start, fn_end = ins[si][0], ins[ei - 1][0]
            prev = slice_seq(ins, j, si, ei, before=6, after=0)
            post = slice_seq(ins, j, si, ei, before=0, after=6)
            strs = [s for _, s in strs_in(m, ins, si, ei)]
            calls = []
            for k in range(si, ei):
                _, _, kmn, kops = ins[k]
                if kmn == 'bl':
                    mm = re.search(r'0x([0-9a-f]+)', kops)
                    if mm:
                        t = int(mm.group(1), 16)
                        if t in NORETURN[ver]:
                            calls.append(f'{ins[k][0]:#x}->{t:#x}')
            sems = [
                f'W {a:#x} fn {fn_start:#x}-{fn_end:#x} instr={mn} {ops}',
                f' MASK: {mask}',
                f' BIT: {bit}',
                f' DUP_TARGET: {dup:#x}' if dup else ' DUP_TARGET: none',
                f' FATAL_CALLS: {", ".join(calls) if calls else "none"}',
                f' PRE: {prev}',
                f' POST: {post}',
                f' STR: {" | ".join(strs)}',
                '',
            ]
            sem_out.extend(sems)
            rep_out.append(
                f'=== {ver} write {a:#x} func {fn_start:#x}-{fn_end:#x} '
                f'rs={"x9" if mn == "ldsetl" and ops.endswith("[x8]") and False else (ops.split(",")[0].strip())} '
                f'mask={mask} bit={bit} dup={dup:#x} fatal_calls={len(calls)}')
            rep_out.append('   strings: ' + ' | '.join(strs))
            rep_out.append('')
    open('.work/stage_refs_detail.txt', 'w').write('\n'.join(refs_out).rstrip() + '\n')
    open('.work/stage_writer_semantics.txt', 'w').write('\n'.join(sem_out).rstrip() + '\n')
    open('.work/stage_writers_report.txt', 'w').write('\n'.join(rep_out).rstrip() + '\n')
    print('regenerated stage_refs_detail.txt, stage_writer_semantics.txt, stage_writers_report.txt')

if __name__ == '__main__':
    main()
