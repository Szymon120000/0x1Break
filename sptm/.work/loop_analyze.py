#!/usr/bin/env python3
"""Intraprocedural CFG/SCC loop analysis for SPTM functions.

Uses .work/sptm_*_llvm.asm via view.load.  Known always-noreturn calls have no
fallthrough edge; conditional/may-noreturn calls fall through.  Reports
reachable SCCs containing cycles.
"""
import re, sys
sys.path.insert(0,'.work'); sys.path.insert(0,'tools')
from view import load
from funcmap import functions

NORETURN = {
 '2701': {0xfffffff0270f448c,0xfffffff0270f46b0,0xfffffff0270f47b4,
          0xfffffff0270f47d4,0xfffffff0270f47e4,0xfffffff0270f47f4},
 '2721': {0xfffffff0270f5644,0xfffffff0270f5868,0xfffffff0270f596c,
          0xfffffff0270f598c,0xfffffff0270f599c,0xfffffff0270f59ac},
}

def parse_target(ops):
    m = re.search(r'\b0x([0-9a-f]+)\b', ops)
    return int(m.group(1),16) if m else None

def analyze_range(ver, lo, hi):
    m,ins=load(ver)
    sub=[x for x in ins if lo<=x[0]<hi]
    addrs={x[0]:i for i,x in enumerate(sub)}
    nodes=set()
    succ={a:set() for a,_,_,_ in sub}
    # executable instruction addresses sequential
    idx={a:i for i,(a,_,_,_) in enumerate(sub)}
    for i,(a,raw,mn,ops) in enumerate(sub):
        normal_fall = i+1<len(sub)
        if mn in ('ret','retab','br','brk','eret','<unknown>'):
            continue
        if mn=='b':
            t=parse_target(ops)
            if t in addrs: succ[a].add(t)
            continue
        if mn in ('b.eq','b.ne','b.lo','b.ls','b.hs','b.hi','b.ge','b.lt','b.gt','b.le','b.mi','b.pl'):
            t=parse_target(ops)
            if t in addrs: succ[a].add(t)
            if normal_fall: succ[a].add(sub[i+1][0])
            continue
        if mn in ('cbz','cbnz','tbz','tbnz'):
            t=parse_target(ops)
            if t in addrs: succ[a].add(t)
            if normal_fall: succ[a].add(sub[i+1][0])
            continue
        if mn=='bl':
            t=parse_target(ops)
            if t in NORETURN[ver]:
                continue
            if normal_fall: succ[a].add(sub[i+1][0])
            continue
        # ordinary instruction, blraa/blr etc
        if normal_fall: succ[a].add(sub[i+1][0])
    # reachable from function entry
    entry=sub[0][0]
    reach=set(); stack=[entry]
    while stack:
        x=stack.pop()
        if x in reach: continue
        reach.add(x)
        stack.extend(succ.get(x,()))
    # Tarjan SCC on reachable
    index=0; indices={}; low={}; on=set(); st=[]; sccs=[]
    sys.setrecursionlimit(20000)
    def strong(v):
        nonlocal index
        indices[v]=low[v]=index; index+=1; st.append(v); on.add(v)
        for w in succ.get(v,()):
            if w not in reach: continue
            if w not in indices:
                strong(w); low[v]=min(low[v],low[w])
            elif w in on:
                low[v]=min(low[v],indices[w])
        if low[v]==indices[v]:
            comp=[]
            while True:
                w=st.pop(); on.remove(w); comp.append(w)
                if w==v: break
            sccs.append(sorted(comp))
    for v in sorted(reach):
        if v not in indices: strong(v)
    cyc=[]
    for comp in sccs:
        if len(comp)>1 or (len(comp)==1 and comp[0] in succ.get(comp[0],())):
            cyc.append(comp)
    return sub, reach, succ, cyc

def fmt_range(sub, addrs):
    return f'{min(addrs):#x}..{max(addrs):#x}'

def report(ver, lo, hi, name=''):
    sub,reach,succ,cyc=analyze_range(ver,lo,hi)
    print(f'=== {ver} {name} {lo:#x}..{hi:#x} ins={len(sub)} reachable={len(reach)} loops={len(cyc)}')
    by={a:(raw,mn,ops) for a,raw,mn,ops in sub}
    for comp in cyc:
        cset=set(comp)
        # back edges within comp
        backs=[]
        for a in comp:
            for t in succ[a]:
                if t in cset:
                    ra=by[a][1]
                    if ra in ('b','b.eq','b.ne','b.lo','b.ls','b.hs','b.hi','b.ge','b.lt','b.gt','b.le','b.mi','b.pl','cbz','cbnz','tbz','tbnz'):
                        if t<=a: backs.append((a,ra,by[a][2],t))
        print(f'  SCC n={len(comp)} range={fmt_range(sub,comp)} back_edges={len(backs)}')
        for b in backs[:12]:
            print(f'    back {b[0]:#x} {b[1]} {b[2]} -> {b[3]:#x}')

if __name__=='__main__':
    names={'2701':{
      'powerup':(0xfffffff0270c5d34,0xfffffff0270c7334),
      'powerdown':(0xfffffff0270c7620,0xfffffff0270c80c4),
      'controller':(0xfffffff0270c2640,0xfffffff0270c298c),
      'poller':(0xfffffff0270c298c,0xfffffff0270c2c00),
      'giant_verify':(0xfffffff0270c46c8,0xfffffff0270c59ec),
      'H1':(0xfffffff0270c59ec,0xfffffff0270c5b04),
      'H2':(0xfffffff0270c5b04,0xfffffff0270c5c20),
      'H3':(0xfffffff0270c5c20,0xfffffff0270c5d34),
      'H4':(0xfffffff0270c37f4,0xfffffff0270c397c),
      'H4_loop_caller':(0xfffffff0270c3748,0xfffffff0270c37f4),
    },'2721':{
      'powerup':(0xfffffff0270c68f8,0xfffffff0270c8078),
      'powerdown':(0xfffffff0270c8364,0xfffffff0270c8fc4),
      'controller':(0xfffffff0270c3204,0xfffffff0270c3550),
      'poller':(0xfffffff0270c3550,0xfffffff0270c37c8),
      'giant_verify':(0xfffffff0270c528c,0xfffffff0270c65b0),
      'H1':(0xfffffff0270c65b0,0xfffffff0270c66c8),
      'H2':(0xfffffff0270c66c8,0xfffffff0270c67e4),
      'H3':(0xfffffff0270c67e4,0xfffffff0270c68f8),
      'H4':(0xfffffff0270c43b8,0xfffffff0270c4540),
      'H4_loop_caller':(0xfffffff0270c430c,0xfffffff0270c43b8),
    }}
    for ver in ('2701','2721'):
        for name,(lo,hi) in names[ver].items():
            report(ver,lo,hi,name)
