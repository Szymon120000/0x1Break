#!/usr/bin/env python3
import re,sys
sys.path.insert(0,'tools')
from macho import MachO
VER={'2701':('inputs/d84ap/v2701/sptm.t8122.release.bin','.work/sptm_2701_llvm.asm'),
     '2721':('inputs/d84ap/v2721/sptm.t8122.release.bin','.work/sptm_2721_llvm.asm')}
def load(ver):
    p,a=VER[ver]; m=MachO(p)
    ins=[]
    for ln in open(a):
        mm=re.match(r'^([0-9a-f]{16}):\s+([0-9a-f]{8})\s+(\S+)\s*(.*)$',ln)
        if mm: ins.append((int(mm.group(1),16),mm.group(2),mm.group(3),mm.group(4).strip()))
    return m,ins
def functions(ver):
    m,ins=load(ver)
    starts=[]
    term_prev={'ret','retab','b','brk','eret','<unknown>'}
    for i,(a,raw,mn,ops) in enumerate(ins):
        if mn=='pacibsp':
            starts.append(i)
        elif mn=='bti' and (i==0 or ins[i-1][2] in term_prev):
            # leaf function entry (bti landing pad after a terminator)
            starts.append(i)
    # each starts to next start (or end)
    out=[]
    for k,si in enumerate(starts):
        ei=starts[k+1] if k+1<len(starts) else len(ins)
        out.append((si,ei))
    return m,ins,out
def strs_in(m,ins,si,ei):
    res=[]; pages={}
    for i in range(si,ei):
        a,raw,mn,ops=ins[i]
        if mn=='adrp':
            mm=re.match(r'(x\d+), 0x([0-9a-f]+)',ops)
            if mm: pages[mm.group(1)]=int(mm.group(2),16)
        elif mn=='add':
            mm=re.match(r'(x\d+), (x\d+), #0x([0-9a-f]+)',ops)
            if mm and mm.group(2) in pages:
                v=pages[mm.group(2)]+int(mm.group(3),16)
                s=m.read_cstr(v,180)
                if s and len(s)>1 and all(32<=ord(c)<127 for c in s) and s not in res:
                    res.append((v,s))
    return res
def calls_in(ins,si,ei):
    res=[]
    for i in range(si,ei):
        a,raw,mn,ops=ins[i]
        if mn in ('bl','blraa','blrab','blr'):
            mm=re.search(r'0x([0-9a-f]+)',ops)
            t=mm.group(1) if mm else ops
            res.append((a,mn,t))
    return res
if __name__=='__main__':
    ver=sys.argv[1]
    lo=int(sys.argv[2],0) if len(sys.argv)>2 else 0
    hi=int(sys.argv[3],0) if len(sys.argv)>3 else 1<<64
    m,ins,fs=functions(ver)
    for si,ei in fs:
        st=ins[si][0]; en=ins[ei-1][0]
        if not (lo<=st<hi): continue
        ss=strs_in(m,ins,si,ei)
        names=[s for v,s in ss if re.match(r'^[A-Za-z_][A-Za-z0-9_\.]*$',s) and len(s)>4]
        bl=sum(1 for i in range(si,ei) if ins[i][2]=='bl')
        br=sum(1 for i in range(si,ei) if ins[i][2] in ('ret','retab'))
        print(f'{st:#x}-{en:#x} ins={ei-si} bl={bl} ret={br} names={names[:6]}')
