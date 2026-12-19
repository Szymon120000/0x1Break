#!/usr/bin/env python3
import re
from pathlib import Path
src=Path('work/plugin2701_full.asm').read_text().splitlines()
cur='?'; fn_start=None
regs={}
out=[]
targets=[]
def note(t,a,rw,fn,op,args,raw):
    if t is not None:
        out.append((t,a,rw,fn,op,args))
for i,l in enumerate(src):
    mh=re.match(r'^([0-9a-f]{16}) <(.*)>:',l)
    if mh:
        cur=mh.group(2); fn_start=int(mh.group(1),16); regs={'x0':0}; continue
    mi=re.match(r'^\s*([0-9a-f]+):\s+([a-z0-9_.]+)\s*(.*)$',l)
    if not mi: continue
    a=int(mi.group(1),16); op=mi.group(2); rest=mi.group(3); args=rest.split(';')[0].strip()
    if op=='mov':
        m=re.match(r'(x\d+),\s*(x\d+)$',args)
        if m:
            d,s=m.groups()
            if s in regs: regs[d]=regs[s]
            else: regs.pop(d,None)
        else:
            regs.pop(args.split(',')[0].strip(),None)
    elif op=='add':
        m=re.match(r'(x\d+),\s*(x\d+),\s*#(0x[0-9a-f]+|\d+)(?:,\s*lsl #(\d+))?$',args)
        if m:
            d,s,imm,sh=m.groups(); imm=int(imm,0); sh=int(sh) if sh else 0
            if s in regs: regs[d]=regs[s]+(imm<<sh)
            else: regs.pop(d,None)
        else:
            d=args.split(',')[0].strip()
            # add xD, xS, xM, lsl etc unknown
            regs.pop(d,None)
    elif op in ('sub','subs'):
        m=re.match(r'(x\d+),\s*(x\d+),\s*#(0x[0-9a-f]+|\d+)(?:,\s*lsl #(\d+))?$',args)
        if m:
            d,s,imm,sh=m.groups(); imm=int(imm,0); sh=int(sh) if sh else 0
            if s in regs: regs[d]=regs[s]-(imm<<sh)
            else: regs.pop(d,None)
        else:
            d=args.split(',')[0].strip(); regs.pop(d,None)
    elif op.startswith(('ldr','ldur','ldp','ldnp','ldrb','ldrh','ldrsw','ldrsb','ldrsh','ldurb','ldurh','ldursw','ldxr','ldaxr')):
        # memory reads, record before clobber
        for mm in re.finditer(r'\[(x\d+)(?:,\s*#(-?\d+|0x[0-9a-f]+))?\]',args):
            b,off=mm.groups(); off=int(off,0) if off else 0
            if b in regs:
                t=regs[b]+off
                if 0<=t<0x20000: note(t,a,'R',cur,op,args,rest)
        # clobber destination regs (first part before comma)
        m=re.match(r'(x\d+)(?:,\s*x\d+)?,\s*\[',args)
        if m:
            if op.startswith('ldp'):
                regs.pop(m.group(1),None); regs.pop('x'+str(int(m.group(1)[1:])+1),None)
            else: regs.pop(m.group(1),None)
    elif op.startswith(('str','stur','stp','stnp','strb','strh','sturb','sturh','stxr','stlxr')):
        for mm in re.finditer(r'\[(x\d+)(?:,\s*#(-?\d+|0x[0-9a-f]+))?\]',args):
            b,off=mm.groups(); off=int(off,0) if off else 0
            if b in regs:
                t=regs[b]+off
                if 0<=t<0x20000: note(t,a,'W',cur,op,args,rest)
    elif op in ('bl','blr'):
        # tie functions clobber caller-saved regs
        for r in list(regs):
            if r not in ('x19','x20','x21','x22','x23','x24','x25','x26','x27','x28','x29','x30','sp'):
                regs.pop(r,None)
    elif op in ('ret','retab'):
        regs={}
    elif op.startswith(('cbz','cbnz','tbz','tbnz','b.','b ','cmp','tst','ccmp','csel','csinc','cset','csinv','csneg')):
        pass
    elif op.startswith(('movk','movz','movn','adrp','adr','movi','dup','dup.','ld1','ldr.','ldp.','fmov','fmul','fadd','fsub','fdiv','scvtf','ucvtf','fcvtzs','fcvtzu','sxtw','uxtw','extr','ubfx','sbfx','lsl','lsr','asr','and','orr','eor','bic','ands','mvn','neg','mul','madd','msub','smull','umull','smulh','umulh','clz','rbit','rev','rev16','rev32','cinc','cneg','csetm','tst','mrs','msr')):
        d=args.split(',')[0].strip()
        if d.startswith('x'): regs.pop(d,None)
    else:
        d=args.split(',')[0].strip()
        if d.startswith('x'): regs.pop(d,None)

# write all accesses sorted by pINS offset
with open('work/scan_plugin2701_pins.txt','w') as f:
    for t,a,rw,fn,op,args in sorted(out):
        f.write(f'pINS+0x{t:04x} ({t}) {rw} {a:x} {fn} :: {op} {args}\n')
# interesting direct targets
for lo,hi,label in [(0x11c00,0x13300,'blob'),(0x0,0x2000,'low')]:
    print(f'=== {label} unique offset/op/rw ===')
    seen=set()
    for t,a,rw,fn,op,args in sorted(out):
        if lo<=t<hi:
            k=(t,rw,fn)
            if k in seen: continue
            seen.add(k)
            print(f'0x{t:x} {rw} {fn} {op} {args}')
