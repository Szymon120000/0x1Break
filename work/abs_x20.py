import re, sys
from collections import defaultdict
lines=open('work/plugin2701_full.asm').read().splitlines()
start=next(i for i,l in enumerate(lines) if l.startswith('00000002bd64b3f0'))
end=next(i for i,l in enumerate(lines) if i>start and l.startswith('00000002bd64e3b0'))
insns=[]
for i in range(start,end):
    m=re.match(r'^\s*([0-9a-f]+):\s+(\S+)\s*(.*)$',lines[i])
    if not m: continue
    a=int(m.group(1),16); op=m.group(2); rest=m.group(3).split(';')[0].strip()
    insns.append((a,op,rest))
addr2idx={a:i for i,(a,_,_) in enumerate(insns)}

class V(tuple): pass
def S(off): return ('S',off)
def SP(off): return ('SP',off)
def P(k): return ('P',k)
def C(v): return ('C',v)
UNK=('U',)
def addv(v,imm):
    if v==UNK: return UNK
    if v[0] in ('S','SP','C'): return (v[0],v[1]+imm)
    if v[0]=='P': return ('PA',v[1],imm)
    return UNK
def add2(a,b):
    if a==UNK or b==UNK: return UNK
    if a[0]=='S' and b[0]=='C': return ('S',a[1]+b[1])
    if b[0]=='S' and a[0]=='C': return ('S',b[1]+a[1])
    if a[0]=='SP' and b[0]=='C': return ('SP',a[1]+b[1])
    if b[0]=='SP' and a[0]=='C': return ('SP',b[1]+a[1])
    if a[0]=='C' and b[0]=='C': return ('C',a[1]+b[1])
    return UNK

def parse_imm(s):
    s=s.strip().lstrip('#')
    try: return int(s,0)
    except: return None

def regname(s):
    s=s.strip()
    return s if re.match(r'^[xw]\d+$',s) else None

def norm(r):
    if r and r.startswith('w'): return 'x'+r[1:]
    return r

def memop(rest):
    # returns base reg, offset, post? for simple [xN, #imm]
    m=re.search(r'\[(x\d+|sp)(?:,\s*#(-?\d+|0x[0-9a-f]+))?\]',rest)
    if not m: return None
    base=('sp' if m.group(1)=='sp' else m.group(1))
    off=int(m.group(2),0) if m.group(2) else 0
    return base,off

def apply(state, op, rest):
    st=dict(state)
    # normalize some alias ops
    if op in ('mov','movz','movk','movn'):
        parts=[p.strip() for p in rest.split(',')]
        if len(parts)>=2 and regname(parts[0]):
            d=norm(regname(parts[0])); src=norm(regname(parts[1])) if regname(parts[1]) else None
            if src: st[d]=st.get(src,UNK)
            else:
                imm=parse_imm(parts[1])
                if op=='mov' and imm is not None:
                    if len(parts)>=4: st[d]=UNK
                    else: st[d]=C(imm)
                elif op=='movz': st[d]=C(imm) if imm is not None else UNK
                elif op=='movk': st[d]=UNK
                else: st[d]=UNK
        return st
    if op in ('add','adds','sub','subs'):
        parts=[p.strip() for p in rest.split(',')]
        if len(parts)>=2 and regname(parts[0]):
            d=norm(regname(parts[0]))
            s=norm(regname(parts[1])) if regname(parts[1]) else None
            sv=st.get(s,UNK) if s else UNK
            if len(parts)==3:
                imm=parse_imm(parts[2])
                if imm is not None:
                    st[d]=addv(sv, imm if op.startswith('add') else -imm)
                else:
                    r2=norm(regname(parts[2]))
                    if r2: st[d]=add2(sv, st.get(r2,UNK))
                    else: st[d]=UNK
            else:
                # add xD,xS,xM, lsl #n etc
                toks=rest.split(',')
                if len(toks)>=3:
                    r2=norm(regname(toks[2]))
                    sh=0
                    if len(toks)>=4 and 'lsl' in toks[3]:
                        sh=parse_imm(toks[3].split('#')[-1]) or 0
                    v2=st.get(r2,UNK) if r2 else UNK
                    if v2!=UNK and v2[0]=='C': v2=C(v2[1]<<sh)
                    elif v2!=UNK and v2[0] in ('S','SP'): pass
                    st[d]=add2(sv,v2)
                else: st[d]=UNK
        return st
    if op in ('ldr','ldur','ldrb','ldrh','ldrsw','ldrsb','ldrsh','ldurb','ldurh','ldursw'):
        m=re.match(r'^(x\d+|w\d+),\s*(.*)$',rest)
        if m and regname(m.group(1)):
            d=norm(regname(m.group(1)))
            mo=memop(m.group(2))
            if mo:
                base,off=mo
                bv=st.get(base,UNK)
                if bv!=UNK:
                    addr=addv(bv,off)
                    if addr[0]=='SP': st[d]=st.get(('M',('SP',addr[1])),UNK)
                    elif addr[0]=='S': st[d]=('SM',addr[1])
                    else: st[d]=UNK
                else: st[d]=UNK
            else: st[d]=UNK
        return st
    if op in ('ldp','ldnp'):
        parts=[p.strip() for p in rest.split(',')]
        if len(parts)>=3 and regname(parts[0]) and regname(parts[1]):
            d1=norm(regname(parts[0])); d2=norm(regname(parts[1]))
            mo=memop(rest)
            if mo:
                base,off=mo; bv=st.get(base,UNK)
                if bv!=UNK:
                    addr=addv(bv,off)
                    if addr[0]=='SP':
                        st[d1]=st.get(('M',('SP',addr[1])),UNK)
                        st[d2]=st.get(('M',('SP',addr[1]+8)),UNK)
                    elif addr[0]=='S':
                        st[d1]=('SM',addr[1]); st[d2]=('SM',addr[1]+8)
                    else: st[d1]=UNK; st[d2]=UNK
                else: st[d1]=UNK; st[d2]=UNK
            else: st[d1]=UNK; st[d2]=UNK
        return st
    if op in ('str','stur','strb','strh','sturb','sturh'):
        m=re.match(r'^(x\d+|w\d+|xzr|wzr),\s*(.*)$',rest)
        if m:
            src=norm(regname(m.group(1))) if regname(m.group(1)) else None
            sv=st.get(src,UNK) if src else C(0)
            mo=memop(m.group(2))
            if mo:
                base,off=mo; bv=st.get(base,UNK)
                if bv!=UNK:
                    addr=addv(bv,off)
                    if addr[0]=='SP': st[('M',('SP',addr[1]))]=sv
                    elif addr[0]=='S': pass
        return st
    if op in ('stp','stnp'):
        parts=[p.strip() for p in rest.split(',')]
        if len(parts)>=3:
            s1=st.get(norm(regname(parts[0])),C(0)) if regname(parts[0]) else C(0)
            s2=st.get(norm(regname(parts[1])),C(0)) if regname(parts[1]) else C(0)
            mo=memop(rest)
            if mo:
                base,off=mo; bv=st.get(base,UNK)
                if bv!=UNK:
                    addr=addv(bv,off)
                    if addr[0]=='SP':
                        st[('M',('SP',addr[1]))]=s1; st[('M',('SP',addr[1]+8))]=s2
        return st
    if op in ('bl','blr'):
        for r in list(st):
            if isinstance(r,str) and r.startswith('x'):
                n=int(r[1:])
                if n<=18: st.pop(r,None)
        return st
    if op in ('adrp',):
        parts=[p.strip() for p in rest.split(',')]
        if len(parts)>=2 and regname(parts[0]):
            st[norm(regname(parts[0]))]=('ADRP',parts[1])
        return st
    if op.startswith('b') and op not in ('br','ret','bic','bfi'):
        # not touching regs
        return st
    if op.startswith(('cmp','tst','ccmp','fcmp','cbz','cbnz','tbz','tbnz','csel','cset','csinc','csinv','csneg','cinc','cneg')):
        # csel writes first operand (could be x20!) -> mark unknown for dst if x reg and writes
        if op.startswith(('csel','cset','csinc','csinv','csneg','cinc','cneg')):
            d=rest.split(',')[0].strip()
            if regname(d): st[norm(regname(d))]=UNK
        return st
    # default: clobber first operand if x/w reg
    d=rest.split(',')[0].strip()
    if regname(d) and not op.startswith(('st','cmp','tst','cb','tb','b.')):
        st[norm(regname(d))]=UNK
    return st

# merge state widen
def merge(a,b):
    if a is None: return dict(b)
    out={}
    for k in set(a)|set(b):
        va=a.get(k,UNK); vb=b.get(k,UNK)
        out[k]=va if va==vb else UNK
    return out

init={}
init['x0']=P(0); init['x1']=P(1); init['x19']=P(0); init['x20']=P(1); init['sp']=SP(0)
from collections import deque
work=deque([(0,init)])
seen={}  # addr -> state
preds=defaultdict(list)
while work:
    idx,state=work.popleft()
    if idx<0 or idx>=len(insns): continue
    a,op,rest=insns[idx]
    if a in seen:
        ns=merge(seen[a],state)
        if ns==seen[a]: continue
        seen[a]=ns
    else:
        seen[a]=state
    ns=apply(state,op,rest)
    # successors
    succ=[]
    if op in ('b','b.eq','b.ne','b.lt','b.gt','b.le','b.ge','b.lo','b.hi','b.ls','b.hs','b.mi','b.pl','b.vs','b.vc','b.al','b.nv'):
        m=re.search(r'0x([0-9a-f]+)',rest)
        if m:
            t=int(m.group(1),16)
            if t in addr2idx: succ.append(addr2idx[t])
            # unconditional only target
            if op=='b': pass
            else: succ.append(idx+1)
        else: succ.append(idx+1)
    elif op in ('cbz','cbnz','tbz','tbnz'):
        m=re.search(r'0x([0-9a-f]+)',rest)
        if m:
            t=int(m.group(1),16)
            if t in addr2idx: succ.append(addr2idx[t])
        succ.append(idx+1)
    elif op in ('ret','retab','br','blr'):
        pass
    else:
        succ.append(idx+1)
    for s in succ:
        if s<len(insns):
            sa=insns[s][0]
            # record pred
            preds[sa].append((a,state))
            work.append((s,ns))

def show(v):
    return v
for target in [0x2bd64ce40,0x2bd64cf38,0x2bd64d038,0x2bd64d05c,0x2bd64d174,0x2bd64d180,0x2bd64d184]:
    st=seen.get(target)
    print(hex(target), {k:st.get(k) for k in ['x19','x20','x26','x27','x28']} if st else None)
