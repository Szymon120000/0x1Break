#!/usr/bin/env python3
"""Exact absolute-address reference resolver over linear SPTM disassembly.

Tracks ADRP/ADD register constants per basic block with CFG meets, then reports
memory accesses and address formations equal to requested targets.
"""
import re
import sys
from collections import defaultdict, deque

sys.path.insert(0, 'tools')
sys.path.insert(0, '.work')
from view import load
from funcmap import functions

BRANCH_UNCOND = {'b'}
BRANCH_COND = {'b.eq', 'b.ne', 'b.lo', 'b.ls', 'b.hs', 'b.hi', 'b.ge', 'b.lt',
               'b.gt', 'b.le', 'b.mi', 'b.pl', 'b.vs', 'b.vc', 'b.hi', 'cbz',
               'cbnz', 'tbz', 'tbnz'}
CALLS = {'bl'}
CALLS_IND = {'blraa', 'blrab', 'blr'}
RETS = {'ret', 'retab', 'br', 'braa', 'brab', 'brk'}
# 27.0.1 fatal/reporting wrappers with no normal return path; 27.2.1 offsets
# are shifted by +0x11b8 (verified in the raw disassembly).
NORETURN = {
    '2701': {0xfffffff0270f448c, 0xfffffff0270f46b0, 0xfffffff0270f47b4,
             0xfffffff0270f47d4, 0xfffffff0270f47e4, 0xfffffff0270f47f4},
    '2721': {0xfffffff0270f5644, 0xfffffff0270f5868, 0xfffffff0270f596c,
             0xfffffff0270f598c, 0xfffffff0270f599c, 0xfffffff0270f59ac},
}
NO_DEST = {'str', 'strb', 'strh', 'stur', 'sturb', 'sturh', 'stp', 'stnp', 'stlr',
           'stxr', 'stlxr', 'st64b', 'cmp', 'cmn', 'tst', 'ccmp', 'ccmn',
           'msr', 'prfm', 'prfum', 'isb', 'dsb', 'dmb', 'bti', 'pacibsp',
           'autibsp', 'hint', 'nop', 'yield', 'wfe', 'wfi', 'sev', 'sevl'}
MEM_RE = re.compile(r'\[([xw]\d+|sp)([^\]]*)\]')
REG = r'[xw]\d+'

def regnorm(r):
    if r in ('wzr', 'xzr'):
        return 'xzr'
    if r.startswith('w'):
        return 'x' + r[1:]
    if r == 'wsp':
        return 'sp'
    return r

def parse_imm(s):
    s = s.strip()
    if s.startswith('#'):
        try:
            return int(s[1:], 0)
        except ValueError:
            return None
    return None

def is_mem_write(mn):
    if mn.startswith('st'):
        return True
    if mn.startswith('cas') or mn.startswith('ldset') or mn.startswith('ldclr') or \
       mn.startswith('ldadd') or mn.startswith('ldeor') or mn.startswith('swp') or \
       mn.startswith('stadd') or mn.startswith('stclr') or mn.startswith('stset') or \
       mn.startswith('steor') or mn.startswith('st64'):
        return True
    return False

def is_mem_read(mn):
    return mn.startswith('ld') or mn in ('cas', 'casp', 'casal', 'casab', 'caslb',
                                         'casalb', 'casl', 'ldsetl', 'ldclrl',
                                         'ldaddl', 'swpal', 'swpalb')

def mem_accesses(mn, ops):
    out = []
    for m in MEM_RE.finditer(ops):
        base = regnorm(m.group(1))
        rest = m.group(2).strip()
        imm = 0
        indexed = False
        if rest:
            # remove leading comma
            r = rest.lstrip(',').strip()
            if r.startswith('#'):
                v = parse_imm(r.split(',')[0])
                if v is None:
                    indexed = True
                else:
                    imm = v
            else:
                indexed = True
        out.append((base, imm, indexed))
    return out

def branch_target(mn, ops):
    # branch targets are full 16-hex-digit VAs; tbz/tbnz bit numbers and
    # llvm-objdump's '<__start+0x...>' delta comments are shorter.
    m = re.search(r'0x([0-9a-f]{16})', ops)
    return int(m.group(1), 16) if m else None

def analyze(ver, targets):
    m, ins = load(ver)
    noreturn = NORETURN[ver]
    # function boundaries from funcmap
    _, _, fs = functions(ver)
    # index instructions by address for quick lookup
    addrs = [x[0] for x in ins]
    addr_to_idx = {a: i for i, a in enumerate(addrs)}
    results = defaultdict(list)
    tset = set(targets)

    for si, ei in fs:
        f_ins = ins[si:ei]
        if not f_ins:
            continue
        fstart = f_ins[0][0]
        # identify leaders
        leaders = {0}
        for i, (a, raw, mn, ops) in enumerate(f_ins):
            if mn in BRANCH_UNCOND or mn in BRANCH_COND:
                t = branch_target(mn, ops)
                if t is not None and fstart <= t < f_ins[-1][0] + 4:
                    j = addr_to_idx.get(t)
                    # ensure same function
                    if j is not None and si <= j < ei:
                        leaders.add(j - si)
            if mn in RETS or mn == 'b':
                if i + 1 < len(f_ins):
                    leaders.add(i + 1)
            if mn in BRANCH_COND:
                if i + 1 < len(f_ins):
                    leaders.add(i + 1)
            if mn == 'bl' and branch_target(mn, ops) in noreturn:
                if i + 1 < len(f_ins):
                    leaders.add(i + 1)
        leaders = sorted(leaders)
        bidx = {off: k for k, off in enumerate(leaders)}
        blocks = []
        for k, off in enumerate(leaders):
            end = leaders[k + 1] if k + 1 < len(leaders) else len(f_ins)
            blocks.append((off, end))
        # CFG successors
        succ = [[] for _ in blocks]
        for k, (off, end) in enumerate(blocks):
            lasta, raw, mn, ops = f_ins[end - 1]
            # find terminator (maybe last insn is not branch)
            if mn == 'b':
                t = branch_target(mn, ops)
                if t in addr_to_idx and si <= addr_to_idx[t] < ei:
                    j = addr_to_idx[t] - si
                    if j in bidx:
                        succ[k].append(bidx[j])
            elif mn in BRANCH_COND:
                t = branch_target(mn, ops)
                if t in addr_to_idx and si <= addr_to_idx[t] < ei:
                    j = addr_to_idx[t] - si
                    if j in bidx:
                        succ[k].append(bidx[j])
                if k + 1 < len(blocks):
                    succ[k].append(k + 1)
            elif mn in RETS:
                pass
            elif mn == 'bl' and branch_target(mn, ops) in noreturn:
                pass
            else:
                if k + 1 < len(blocks):
                    succ[k].append(k + 1)
        # transfer function over a block
        def transfer(k, st, record=False):
            st = dict(st)
            off, end = blocks[k]
            for i in range(off, end):
                a, raw, mn, ops = f_ins[i]
                # record memory accesses based on pre-instruction state
                for base, imm, indexed in mem_accesses(mn, ops):
                    if base in st and st[base] is not None and not indexed:
                        ea = st[base] + imm
                        if ea in tset:
                            kind = 'write' if is_mem_write(mn) else ('read' if is_mem_read(mn) else 'mem')
                            if record:
                                results[ea].append((fstart, a, mn, ops, kind))
                # record address formation
                if mn == 'adrp':
                    m2 = re.match(rf'({REG}), 0x([0-9a-f]+)', ops)
                    if m2:
                        st[regnorm(m2.group(1))] = int(m2.group(2), 16)
                elif mn in ('add', 'sub'):
                    m2 = re.match(rf'({REG}), ({REG}|sp), #(-?0x[0-9a-f]+)', ops)
                    if m2:
                        d, s, imm = regnorm(m2.group(1)), regnorm(m2.group(2)), int(m2.group(3), 16)
                        if mn == 'sub':
                            imm = -imm
                        if s in st and st[s] is not None:
                            v = (st[s] + imm) & ((1 << 64) - 1)
                            st[d] = v
                            if v in tset and record:
                                results[v].append((fstart, a, mn, ops, 'addr'))
                        else:
                            st.pop(d, None)
                elif mn == 'mov':
                    m2 = re.match(rf'({REG}), ({REG})', ops)
                    if m2:
                        d, s = regnorm(m2.group(1)), regnorm(m2.group(2))
                        if s in st:
                            st[d] = st[s]
                        else:
                            st.pop(d, None)
                    else:
                        m2 = re.match(rf'({REG}), #?(-?0x[0-9a-f]+)', ops)
                        if m2:
                            st[regnorm(m2.group(1))] = int(m2.group(2), 16) & ((1 << 64) - 1)
                        else:
                            m2 = re.match(rf'({REG}),', ops)
                            if m2:
                                st.pop(regnorm(m2.group(1)), None)
                elif mn in ('movz', 'movn', 'movk'):
                    m2 = re.match(rf'({REG}),', ops)
                    if m2:
                        st.pop(regnorm(m2.group(1)), None)
                elif mn in ('ldp', 'ldnp'):
                    m2 = re.match(rf'({REG}), ({REG}),', ops)
                    if m2:
                        st.pop(regnorm(m2.group(1)), None)
                        st.pop(regnorm(m2.group(2)), None)
                elif mn in RETS or mn == 'brk':
                    pass
                elif mn in CALLS or mn in CALLS_IND:
                    for r in range(0, 19):
                        st.pop(f'x{r}', None)
                elif mn in NO_DEST or mn.startswith('b') or mn in ('cbz', 'cbnz', 'tbz', 'tbnz'):
                    # branches may use dest-like first reg, do not clobber
                    pass
                else:
                    m2 = re.match(rf'({REG}),', ops)
                    if m2 and m2.group(1) not in ('wzr', 'xzr'):
                        st.pop(regnorm(m2.group(1)), None)
            return st

        # forward dataflow with meet: value known only if all preds agree
        states = [None] * len(blocks)
        states[0] = {}
        q = deque([0])
        while q:
            k = q.popleft()
            out = transfer(k, states[k])
            for s in succ[k]:
                inc = states[s]
                if inc is None:
                    states[s] = dict(out)
                    q.append(s)
                else:
                    new = {}
                    for r, v in inc.items():
                        if r in out and out[r] == v:
                            new[r] = v
                    if new != inc:
                        states[s] = new
                        q.append(s)
        # record with fixpoint states; note outputs may have changed after first visit
        for k, st in enumerate(states):
            if st is not None:
                transfer(k, st, record=True)
    return results


def main():
    tvals = [int(x, 0) for x in sys.argv[2:]]
    ver = sys.argv[1]
    res = analyze(ver, tvals)
    for t in tvals:
        print(f'==== {ver} target {t:#018x}')
        rows = sorted(set(res.get(t, [])))
        for fstart, a, mn, ops, kind in rows:
            print(f'{kind:5s} {a:#x} {mn:8s} {ops:45s} func={fstart:#x}')
        print(f'-- {len(rows)} refs')

if __name__ == '__main__':
    main()
