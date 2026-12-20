#!/usr/bin/env python3
# Corrected linear disassembler for the 27.0.1 AppleAVE2 __TEXT_EXEC slice.
# The earlier script kept partial llvm-mc output and then appended a full
# fallback for malformed chunks, which duplicated/overlapped addresses.
import subprocess, json, bisect, os
from pathlib import Path

raw = Path('work/ave2_text_exec_2701.bin').read_bytes()
start = 0xfffffff00856b9b0
LLVM_MC = os.environ.get('LLVM_MC', str(Path.home() / 'theos/toolchain/linux/iphone/bin/llvm-mc'))
out = []
bad = []
chunk = 0x8000

for off in range(0, len(raw), chunk):
    c = raw[off:off + chunk]
    expected = len(c) // 4
    toks = ' '.join(f'0x{b:02x}' for b in c)
    p = subprocess.run([LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
                       input=toks, capture_output=True, text=True)
    lines = [ln.strip() for ln in p.stdout.splitlines()
             if ln.strip() and not ln.strip().startswith('.')]
    if p.returncode != 0 or len(lines) != expected:
        bad.append((off, len(c), p.returncode, len(lines), expected))
        fixed = []
        # Decode the malformed chunk in 64-byte groups; fall back to
        # single instructions only when a group fails.
        for j in range(0, len(c), 64):
            cc = c[j:j + 64]
            want = len(cc) // 4
            t = ' '.join(f'0x{b:02x}' for b in cc)
            q = subprocess.run([LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
                               input=t, capture_output=True, text=True)
            l2 = [ln.strip() for ln in q.stdout.splitlines()
                  if ln.strip() and not ln.strip().startswith('.')]
            if q.returncode == 0 and len(l2) == want:
                fixed.extend(l2)
            else:
                for k in range(0, len(cc), 4):
                    word = cc[k:k + 4]
                    one = ' '.join(f'0x{b:02x}' for b in word)
                    r = subprocess.run([LLVM_MC, '--disassemble', '--triple=arm64e-apple-darwin'],
                                       input=one, capture_output=True, text=True)
                    l3 = [ln.strip() for ln in r.stdout.splitlines()
                          if ln.strip() and not ln.strip().startswith('.')]
                    if r.returncode == 0 and len(l3) == 1:
                        fixed.append(l3[0])
                    else:
                        fixed.append(f'.word 0x{int.from_bytes(word, "little"):08x}')
        lines = fixed
    if len(lines) != expected:
        raise SystemExit(f'chunk at {off:#x}: got {len(lines)} insns, expected {expected}')
    for i, ins in enumerate(lines):
        out.append((start + off + 4 * i, ins))

print('total', len(out), 'badchunks', bad)
expected_total = len(raw) // 4
assert len(out) == expected_total, (len(out), expected_total)
assert len({a for a, _ in out}) == expected_total

sym = json.load(open('inputs/27.0.1_24A446.kernelcache.decoded.symbols.json'))
items = sorted((int(a), n) for a, n in sym.items() if start <= int(a) < start + len(raw))
syms = {a: n for a, n in items}
addrs = [a for a, _ in items]

def near(t):
    i = bisect.bisect_right(addrs, t) - 1
    if i < 0:
        return ''
    b, n = items[i]
    return n + (f'+0x{t-b:x}' if t != b else '')

branch_ops = {'b', 'bl', 'b.eq', 'b.ne', 'b.lt', 'b.gt', 'b.le', 'b.ge',
              'b.hs', 'b.lo', 'b.hi', 'b.ls', 'cbz', 'cbnz', 'tbz', 'tbnz',
              'b.al', 'b.mi', 'b.pl', 'b.vs', 'b.vc'}
import re
with open('work/ave2_text_exec_2701_fixed.asm', 'w') as f:
    for a, ins in out:
        if a in syms:
            f.write(f'\n00000000{a:016x} <{syms[a]}>:\n')
        extra = ''
        if ins.split()[0] in branch_ops:
            m = re.findall(r'#(-?\d+)', ins)
            if m:
                tgt = a + int(m[-1])
                extra = f' ; -> {tgt:#x} {near(tgt)}'
        f.write(f'{a:016x}: {ins}\t{extra}\n' if extra else f'{a:016x}: {ins}\n')
print('wrote work/ave2_text_exec_2701_fixed.asm')
