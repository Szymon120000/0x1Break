#!/usr/bin/env python3
import subprocess,time,json,bisect,os
from pathlib import Path
raw=Path('work/ave2_text_exec_2701.bin').read_bytes()
start=0xfffffff00856b9b0
LLVM_MC=os.environ.get('LLVM_MC', str(Path.home()/'theos/toolchain/linux/iphone/bin/llvm-mc'))
out=[]; bad=0
chunk=0x8000
for off in range(0,len(raw),chunk):
    c=raw[off:off+chunk]
    toks=' '.join(f'0x{b:02x}' for b in c)
    p=subprocess.run([LLVM_MC,'--disassemble','--triple=arm64e-apple-darwin'],input=toks,capture_output=True,text=True)
    lines=[ln.strip() for ln in p.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]
    if p.returncode!=0 or len(lines)!=len(c)//4:
        print('BAD chunk',hex(off),p.returncode,len(lines),len(c)//4,p.stderr[:200],file=__import__('sys').stderr)
        bad+=1
        # fall back per-insn 16-byte chunks
        for j in range(0,len(c),64):
            cc=c[j:j+64]
            t=' '.join(f'0x{b:02x}' for b in cc)
            q=subprocess.run([LLVM_MC,'--disassemble','--triple=arm64e-apple-darwin'],input=t,capture_output=True,text=True)
            l2=[ln.strip() for ln in q.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]
            if q.returncode!=0 or len(l2)!=len(cc)//4:
                for k in range(0,len(cc),4):
                    one=' '.join(f'0x{b:02x}' for b in cc[k:k+4])
                    r=subprocess.run([LLVM_MC,'--disassemble','--triple=arm64e-apple-darwin'],input=one,capture_output=True,text=True)
                    l3=[ln.strip() for ln in r.stdout.splitlines() if ln.strip() and not ln.strip().startswith('.')]
                    l2.append(l3[0] if r.returncode==0 and len(l3)==1 else f'.word 0x{int.from_bytes(cc[k:k+4],'little'):08x}')
            lines.extend(l2)
    for i,ins in enumerate(lines):
        out.append((start+off+4*i,ins))
print('total',len(out),'badchunks',bad)
# annotate branches and function names
sym=json.load(open('inputs/27.0.1_24A446.kernelcache.decoded.symbols.json'))
items=sorted((int(a),n) for a,n in sym.items() if start<=int(a)<start+len(raw))
syms={a:n for a,n in items}
addrs=[a for a,_ in items]
def near(t):
    i=bisect.bisect_right(addrs,t)-1
    if i<0:return ''
    b,n=items[i]
    return n+(f'+0x{t-b:x}' if t!=b else '')
with open('work/ave2_text_exec_2701.asm','w') as f:
    for a,ins in out:
        if a in syms:
            f.write(f'\n00000000{a:016x} <{syms[a]}>:\n')
        extra=''
        if ins.split()[0] in ('b','bl','b.eq','b.ne','b.lt','b.gt','b.le','b.ge','b.hs','b.lo','b.hi','b.ls','cbz','cbnz','tbz','tbnz','b.al','b.mi','b.pl','b.vs','b.vc'):
            import re
            m=re.findall(r'#(-?\d+)',ins)
            if m:
                tgt=a+int(m[-1]); extra=f' ; -> {tgt:#x} {near(tgt)}'
        f.write(f'{a:016x}: {ins}\t{extra}\n' if extra else f'{a:016x}: {ins}\n')
