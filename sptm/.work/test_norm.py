import sys,re,difflib
sys.path.insert(0,'tools')
from macho import MachO
from kdisasm import disassemble_llvm,find_llvm_objdump

class Layout:
 def __init__(self,A,B,insert_addr):
  self.A=A; self.B=B; self.ins=insert_addr
  self.asecs={ (s.segname,s.name):s for s in A.sections if s.size }
  self.bsecs={ (s.segname,s.name):s for s in B.sections if s.size }
  self.asegs={ s.name:s for s in A.segments if s.vmsize }
  self.bsegs={ s.name:s for s in B.segments if s.vmsize }
  self.sec_order=list(self.bsecs.items())
 def canon(self,side,addr):
  if side=='A': return ('A',addr)
  # sections including endpoint, prefer exact containing section
  for k,bs in self.sec_order:
   asec=self.asecs.get(k)
   if not asec: continue
   if bs.addr <= addr <= bs.addr+bs.size:
    off=addr-bs.addr
    if k==('__TEXT','__text'):
     if addr>=self.ins+4: off-=4
     return ('A',asec.addr+off)
    if k==('__TEXT','__cstring'):
     return ('A',asec.addr+off)
    if k==('__TEXT','__const'):
     if off < 0x284: aoff=off
     elif off < 0x2a8: aoff=off
     elif off >= 0x2b8: aoff=off-0x10
     else: return ('B_CONST_STR',off)
     return ('A',asec.addr+aoff)
    if k==('__TEXT','_rtk_mtab'):
     return ('A',asec.addr+off)
    if bs.addr==asec.addr and bs.size==asec.size:
     return ('A',asec.addr+off)
    return ('A',asec.addr+off)
  for name,bs in self.bsegs.items():
   asg=self.asegs.get(name)
   if asg and bs.vmaddr <= addr <= bs.vmaddr+bs.vmsize:
    off=addr-bs.vmaddr
    return ('A',asg.vmaddr+off)
  return ('B_UNMAPPED',addr)

def parse_int(s):
 m=re.fullmatch(r'#?\s*(-?(?:0x[0-9a-fA-F]+|\d+))',s.strip())
 if not m: return None
 try: return int(m.group(1),0)
 except: return None

DIRECT_BRANCH={'b','bl','cbz','cbnz','tbz','tbnz'}
def is_direct_branch(m):
 return m in DIRECT_BRANCH or m.startswith('b.')

def clean_operands(op):
 return op.split('<',1)[0].split(';',1)[0].split('//',1)[0].strip().rstrip(',').strip()

def norm_stream(im, insns, side, layout, symbols):
 regs={}
 out=[]; prev=None
 targets=set()
 for i in insns:
  if is_direct_branch(i.mnemonic):
   parts=[p.strip() for p in clean_operands(i.operands).split(',')]
   if parts:
    t=parse_int(parts[-1])
    if t is not None: targets.add(t)
 for ins in insns:
  if (prev is not None and ins.addr != prev+4) or ins.addr in targets or ins.mnemonic in ('bti','pacibsp'):
   regs.clear()
  prev=ins.addr
  m=ins.mnemonic; raw_ops=clean_operands(ins.operands)
  ops=raw_ops
  if is_direct_branch(m):
   parts=[p.strip() for p in ops.split(',')]
   if parts:
    tgt=parse_int(parts[-1])
    if tgt is not None:
     c=layout.canon(side,tgt)
     parts[-1]=('0x%x'%c[1]) if c[0]=='A' else str(c)
    ops=', '.join(parts)
  elif m=='adr':
   parts=[p.strip() for p in ops.split(',')]
   if len(parts)==2:
    t=parse_int(parts[1])
    if t is not None:
     c=layout.canon(side,t); parts[1]=('0x%x'%c[1]) if c[0]=='A' else str(c)
     regs[parts[0]]=('abs',t); ops=', '.join(parts)
  elif m=='adrp':
   parts=[p.strip() for p in ops.split(',')]
   if len(parts)==2:
    p=parse_int(parts[1])
    if p is not None: regs[parts[0]]=('page',p)
  elif m in ('add','sub'):
   mm=re.match(r'(?P<rd>[xw]\d+)\s*,\s*(?P<rn>[xw]\d+)\s*,\s*(?P<imm>#?-?(?:0x[0-9a-fA-F]+|\d+))\s*(?P<tail>,\s*lsl\s*#?(?P<sh>\d+))?$',ops)
   if mm:
    rd,rn,imm=mm.group('rd'),mm.group('rn'),int(mm.group('imm').lstrip('#'),0)
    shift = int(mm.group('sh')) if mm.group('sh') else 0
    imm_shifted = imm << shift
    base=regs.get(rn)
    if base is not None:
     val=base[1]+imm_shifted if m=='add' else base[1]-imm_shifted
     c=layout.canon(side,val); ct=('0x%x'%c[1]) if c[0]=='A' else str(c)
     ops=f'{rd}, {rn}, #ADDR:{ct}'
     if not shift: regs[rd]=('abs',val)
     else: regs.pop(rd,None)
    else:
     regs.pop(rd,None)
   else:
    mm=re.match(r'([xw]\d+)\s*,',ops)
    if mm: regs.pop(mm.group(1),None)
  elif m=='mov':
   mm=re.match(r'([xw]\d+)\s*,\s*([xw]\d+)$',ops)
   if mm:
    rd,rn=mm.group(1),mm.group(2)
    if rn in regs: regs[rd]=regs[rn]
    else: regs.pop(rd,None)
   else:
    mm=re.match(r'([xw]\d+)\s*,',ops)
    if mm: regs.pop(mm.group(1),None)
  else:
   mm=re.search(r'\[([xw]\d+)(?:,\s*(#?[^,\]]+))?\]',ops)
   if mm:
    base=regs.get(mm.group(1)); rest=mm.group(2)
    if base is not None and (rest is None or parse_int(rest) is not None):
     off=parse_int(rest) if rest else 0
     val=base[1]+off; c=layout.canon(side,val); ct=('0x%x'%c[1]) if c[0]=='A' else str(c)
     ops=ops[:mm.start()]+f'[{mm.group(1)}+ADDR:{ct}]'+ops[mm.end():]
   if m.startswith('ldr') or m=='prfm':
    mm=re.match(r'([xw]\d+)\s*,\s*(0x[0-9a-fA-F]+|\d+)(?:\s*,\s*(.*))?$',ops)
    if mm:
     t=parse_int(mm.group(2)); c=layout.canon(side,t); ct=('0x%x'%c[1]) if c[0]=='A' else str(c)
     ops=f'{mm.group(1)}, ADDR:{ct}'+(f', {mm.group(3)}' if mm.group(3) else '')
   no_dest = (m.startswith('st') or m.startswith('pac') or m.startswith('aut') or
              m in ('cmp','cmn','tst','bti','ret','retab','nop','prfm','brk') or
              m.startswith('cas') or m.startswith('br') or m.startswith('blra') or m.startswith('bra') or m.startswith('svc') or m.startswith('hvc') or m.startswith('smc'))
   if not no_dest:
    mo=re.match(r'([xw]\d+)\s*,',ops)
    if mo: regs.pop(mo.group(1),None)
  out.append((ins.addr, f'{m} {ops}'.strip()))
 return out

A=MachO('inputs/d84ap/v2701/SmartIOFirmware_ASCv6.bin'); B=MachO('inputs/d84ap/v2721/SmartIOFirmware_ASCv6.bin'); o=find_llvm_objdump()
ia=[i for i in disassemble_llvm(A,0,A.section('__TEXT','__text').size,o) if not (0x1204<=i.addr<0x1294)]
ib=[i for i in disassemble_llvm(B,0,B.section('__TEXT','__text').size,o) if not (0x1204<=i.addr<0x1294)]
lay=Layout(A,B,0xc918)
na=norm_stream(A,ia,'A',lay,{}); nb=norm_stream(B,ib,'B',lay,{})
nb2=[x for x in nb if x[0]!=0xc918]
print(len(na),len(nb2))
diffs=[]
for (aa,ta),(bb,tb) in zip(na,nb2):
 cb=lay.canon('B',bb)[1]
 if ta!=tb or aa!=cb:
  diffs.append((hex(aa),ta,hex(bb),tb,hex(cb)))
print('residual',len(diffs))
for d in diffs[:100]: print(d)
