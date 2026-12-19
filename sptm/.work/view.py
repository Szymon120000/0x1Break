#!/usr/bin/env python3
import re,sys
sys.path.insert(0,'tools'); from macho import MachO
VERS={
 '2701':('inputs/d84ap/v2701/sptm.t8122.release.bin','.work/sptm_2701_llvm.asm'),
 '2721':('inputs/d84ap/v2721/sptm.t8122.release.bin','.work/sptm_2721_llvm.asm'),
}
_cache={}
def load(ver):
    if ver in _cache: return _cache[ver]
    path,asm=VERS[ver]
    m=MachO(path)
    ins=[]
    for ln in open(asm):
        mm=re.match(r'^([0-9a-f]{16}):\s+([0-9a-f]{8})\s+(\S+)\s*(.*)$',ln)
        if mm:
            ins.append((int(mm.group(1),16),mm.group(2),mm.group(3),mm.group(4).strip()))
    _cache[ver]=(m,ins)
    return m,ins
def annotate(ver,start,end,annotate_all=True):
    m,ins=load(ver)
    sub=[x for x in ins if start<=x[0]<end]
    regs={}
    out=[]
    for idx,(a,raw,mn,ops) in enumerate(sub):
        note=''
        if mn=='adrp':
            mm=re.match(r'(x\d+), 0x([0-9a-f]+)',ops)
            if mm:
                regs[mm.group(1)]=int(mm.group(2),16)
                note=f'page {int(mm.group(2),16):#x}'
        elif mn=='add':
            mm=re.match(r'(x\d+), (x\d+|sp), #0x([0-9a-f]+)',ops)
            if mm and mm.group(2) in regs:
                v=(regs[mm.group(2)]+int(mm.group(3),16))&((1<<64)-1)
                regs[mm.group(1)]=v
                s=m.read_cstr(v,140)
                if s: note=f'-> {v:#x} STR={s!r}'
                else: note=f'-> {v:#x}'
            elif mm:
                regs.pop(mm.group(1),None)
        elif mn in ('ldr','ldrb','ldrh','ldrsh','ldrsw','ldur','ldurb','ldurh'):
            mm=re.match(r'([xw]\d+), \[(x\d+|sp)(?:, #(-?0x[0-9a-f]+))?\]',ops)
            if mm:
                rd,rn,imm=mm.groups()
                if imm:
                    off=int(imm,16)
                    if rn in regs:
                        v=regs[rn]+off
                        s=m.read_cstr(v,120)
                        if s: note=f'[...] -> {v:#x} STR={s!r}'
                        elif 0xfffffff027000000<=v<0xfffffff027120000: note=f'[...] -> {v:#x}'
                regs.pop('x'+rd[1:],None)
        elif mn in ('str','strb','strh','stur','sturb','sturh','stp','ldp','casab','casalb','caslb','casp','cas','ldaxr','stxr','stlr','ldar'):
            mm=re.match(r'([xw]\d+), \[(x\d+|sp)(?:, #(-?0x[0-9a-f]+))?\]',ops)
            if mn in ('stp','ldp'):
                mm=None
            if mm:
                rn=mm.group(2)
                if rn in regs and mm.group(3):
                    v=regs[rn]+int(mm.group(3),16)
                    if 0xfffffff027000000<=v<0xfffffff027120000: note=f'[...] -> {v:#x}'
            if mn=='ldp':
                mm2=re.match(r'([xw]\d+), ([xw]\d+), \[(x\d+|sp)(?:, #(-?0x[0-9a-f]+))?\]',ops)
                if mm2:
                    for r in (mm2.group(1),mm2.group(2)): regs.pop('x'+r[1:],None)
        elif mn in ('mov','movz','movk','movn','mrs','mrrs','ubfx','sbfx','lsr','lsl','asr','and','orr','eor','csel','csinc','csinv','csneg','mul','madd','msub','umull','smull','div','udiv','sdiv','sxtw','uxtb','uxth','bic','extr','rev','clz','rbit'):
            mm=re.match(r'([xw]\d+),',ops)
            if mm: regs.pop('x'+mm.group(1)[1:],None)
        if mn in ('b','bl','b.eq','b.ne','b.lo','b.ls','b.hs','b.hi','b.ge','b.lt','b.gt','b.le','b.mi','b.pl','cbz','cbnz','tbz','tbnz','blraa','blrab','blr','braa','brab'):
            if mn!='bl' and mn!='b' and mn.startswith('b') and mn not in ('b.eq','b.ne'):
                # clear tracked constants at branches conservatively
                pass
            if mn in ('b','bl') or mn.startswith('b.'):
                mm=re.search(r'0x([0-9a-f]+)',ops)
                if mm: note=(note+' ' if note else '')+f'target={int(mm.group(1),16):#x}'
            elif mn in ('cbz','cbnz','tbz','tbnz'):
                mm=re.search(r'0x([0-9a-f]+)',ops)
                if mm: note=(note+' ' if note else '')+f'target={int(mm.group(1),16):#x}'
        if mn in ('ret','retab'):
            note=note or 'RET'
        # clear modified first reg for simple ops
        if mn in ('ldr','ldrb','ldrh','ldrsh','ldrsw','ldur','ldurb','ldurh','mov','movz','movk','movn','mrs','mrrs','add','sub','and','orr','eor','ubfx','sbfx','lsr','lsl','asr','csel','umull','mul','madd','msub','sxtw','uxtb','uxth','bic','extr','rev','clz','rbit'):
            mm=re.match(r'([xw]\d+),',ops)
            if mm:
                r='x'+mm.group(1)[1:]
                # keep if we set it in this instruction
                if not (mn=='adrp' or (mn=='add' and 'regs' in locals() and r in regs)):
                    pass
        out.append((a,raw,mn,ops,note))
    return out
def main():
    ver=sys.argv[1]; start=int(sys.argv[2],0); end=int(sys.argv[3],0)
    lim=int(sys.argv[4]) if len(sys.argv)>4 else 100000
    lines=annotate(ver,start,end)
    for i,(a,raw,mn,ops,note) in enumerate(lines[:lim]):
        s=f'{a:#x}: {mn:8s} {ops}'
        if note: s+=f'  ; {note}'
        print(s)
if __name__=='__main__': main()
