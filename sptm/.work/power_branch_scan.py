import re,sys
sys.path.insert(0,'.work')
from view import load
for ver,label,lo,hi in [
 ('2701','POWERUP',0xfffffff0270c5d34,0xfffffff0270c7330),
 ('2701','POWERDOWN',0xfffffff0270c7620,0xfffffff0270c80c8),
 ('2721','POWERUP',0xfffffff0270c68f8,0xfffffff0270c8078),
 ('2721','POWERDOWN',0xfffffff0270c8364,0xfffffff0270c8fc8),
]:
 m,ins=load(ver)
 sub=[x for x in ins if lo<=x[0]<hi]
 print(f'==== {ver} {label} {lo:#x}..{hi:#x} n={len(sub)}')
 # loops: backward branch
 for i,(a,raw,mn,ops) in enumerate(sub):
  mm=re.search(r'0x([0-9a-f]+)',ops)
  if mm and mn.startswith('b') and mn not in ('bl','blraa','blrab','blr'):
   t=int(mm.group(1),16)
   if lo<=t<a:
    print(f'BACK {a:#x} {mn} {ops}')
  if mn in ('ret','retab'):
   print(f'RET  {a:#x} {mn}')
  if mn=='bl':
   t=int(mm.group(1),16) if mm else None
   if t in (0xfffffff0270f47b4,0xfffffff0270f47f4,0xfffffff0270f448c):
    print(f'FATAL {a:#x} bl {t:#x}')
