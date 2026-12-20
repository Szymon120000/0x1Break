#!/usr/bin/env python3
import sys,json,bisect,re,struct
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kern import Kernel
from disasm import disasm

def load(inp):
    k=Kernel(inp)
    sym={int(a):n for a,n in json.load(open(inp+".symbols.json")).items()}
    return k,sym,sorted(sym)

def near(sa,sym,a):
    i=bisect.bisect_right(sa,a)-1
    if i<0: return ""
    b=sa[i]
    return sym[b]+("" if b==a else f"+{a-b:#x}")

def show(k,sa,sym,va,sz):
    for a,ins in disasm(k,va,sz):
        out=ins
        m=re.match(r'(bl|b|b\.\w+)\s+#(-?\d+)',ins)
        if m:
            tgt=a+int(m.group(2))
            out=f"{ins:<30} ; -> {tgt:#x} {near(sa,sym,tgt)}"
        print(f"{a:#x}: {out}")

def rawbl(k,va):
    w=struct.unpack('<I',k.read(va,4))[0]
    if (w & 0xfc000000)==0x94000000:
        imm=w&0x3ffffff
        if imm&0x2000000: imm-=0x4000000
        return va+imm*4
    return None

if __name__=='__main__':
    inp=sys.argv[1]; va=int(sys.argv[2],16); sz=int(sys.argv[3],16)
    k,sym,sa=load(inp); show(k,sa,sym,va,sz)
