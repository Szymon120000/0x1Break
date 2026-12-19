#!/usr/bin/env python3
import re,sys
sys.path.insert(0,'tools'); from macho import MachO
from view import load, VERS

def get_bbs(ver,start,end):
    m,ins=load(ver)
    ins=[x for x in ins if start<=x[0]<end]
    addrs={x[0]:i for i,x in enumerate(ins)}
    targets=set()
    branch_mns={'b','bl','b.eq','b.ne','b.lo','b.ls','b.hs','b.hi','b.ge','b.lt','b.gt','b.le','b.mi','b.pl','cbz','cbnz','tbz','tbnz','ret','retab','blraa','blrab','blr','braa','brab'}
    for i,(a,raw,mn,ops) in enumerate(ins):
        if mn in branch_mns:
            # terminator if unconditional/conditional branch/ret (bl not)
            if mn not in ('bl','blraa','blrab','blr') and i+1<len(ins):
                targets.add(ins[i+1][0])
            if mn not in ('bl','blraa','blrab','blr'):
                mm=re.search(r'0x([0-9a-f]+)',ops)
                if mm:
                    t=int(mm.group(1),16)
                    if start<=t<end: targets.add(t)
    starts=[ins[0][0]]+sorted(t for t in targets if t in addrs and t!=ins[0][0])
    # build blocks
    bbs=[]
    for si,st in enumerate(starts):
        idx=addrs[st]
        ei=addrs[starts[si+1]] if si+1<len(starts) else len(ins)
        if ei<=idx: continue
        bbs.append((idx,ei))
    return m,ins,bbs

def str_for_insn(m,ins,i):
    # returns list of string refs via recent adrp/add within same block? do immediate lookahead
    a,raw,mn,ops=ins[i]
    res=[]
    if mn=='adrp':
        mm=re.match(r'(x\d+), 0x([0-9a-f]+)',ops)
        if mm:
            rd=mm.group(1); page=int(mm.group(2),16)
            for j in range(i+1,min(i+4,len(ins))):
                a2,raw2,mn2,ops2=ins[j]
                mm2=re.match(r'('+rd+r'), ('+rd+r'), #0x([0-9a-f]+)',ops2)
                if mn2=='add' and mm2:
                    s=m.read_cstr(page+int(mm2.group(3),16),150)
                    if s: res.append(s)
                    break
                if re.match(rd+r'\b',ops2) and mn2!='add': break
    return res

def main():
    ver=sys.argv[1]; start=int(sys.argv[2],0); end=int(sys.argv[3],0)
    m,ins,bbs=get_bbs(ver,start,end)
    print(f'{ver} {start:#x}..{end:#x} insns={len(ins)} bbs={len(bbs)}')
    for bi,(idx,ei) in enumerate(bbs):
        blk=ins[idx:ei]
        st=blk[0][0]; en=blk[-1][0]
        term=blk[-1]
        calls=[]; strs=[]; special=[]; writes=[]
        for k in range(idx,ei):
            a,raw,mn,ops=ins[k]
            if mn in ('bl','blraa','blrab','blr'):
                mm=re.search(r'0x([0-9a-f]+)',ops)
                calls.append(f'{a:#x}->{mm.group(1) if mm else ops}')
            for s in str_for_insn(m,ins,k):
                if s not in strs: strs.append(s)
            if mn.startswith(('cas','ldaxr','stlxr','stlr','ldar','dmb','dsb','isb','mrs','msr','sys','smc','hvc')) or mn in ('ldapr','stlur','stlurb'):
                special.append(f'{a:#x}:{mn} {ops}')
            if mn in ('str','strb','strh','stur','sturb','sturh','stp') and ('[sp' not in ops):
                writes.append(f'{a:#x}:{mn} {ops}')
        # only print branch target of terminator
        tline=''
        if term[2] not in ('ret','retab'):
            tline=f'{term[2]} {term[3]}'
        print(f'BB{bi:03d} {st:#x}-{en:#x} ({ei-idx:3d}) end: {tline}')
        if calls: print('   calls:', '; '.join(calls))
        if strs: print('   strs:', ' | '.join(repr(x) for x in strs))
        if special: print('   spec:', '; '.join(special))
        if writes: print('   wr:', '; '.join(writes[:14]) + (' ...' if len(writes)>14 else ''))
if __name__=='__main__': main()
