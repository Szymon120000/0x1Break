import re,sys
sys.path.insert(0,'tools')
from macho import MachO

def annotate(ver,path,asm,start,end,global_ranges,out):
    m=MachO(path); sec=m.section('__TEXT','__cstring'); cbase=sec.addr; cdata=m.section_bytes('__TEXT','__cstring')
    def cstr(va):
        off=va-cbase
        if 0<=off<len(cdata):
            e=cdata.find(b'\0',off)
            if e>off and e-off<160:
                try:
                    s=cdata[off:e].decode()
                    if all(0x20<=ord(c)<0x7f for c in s): return s
                except Exception: pass
        return None
    ins=[]
    for ln in open(asm):
        mm=re.match(r'^([0-9a-f]{16}):\s+([0-9a-f]{8})\s+(\S+)\s*(.*)$',ln)
        if mm:
            a=int(mm.group(1),16)
            if start<=a<end: ins.append((a,mm.group(2),mm.group(3),mm.group(4)))
    regs={}
    lines=[]
    for a,raw,mn,ops in ins:
        ann=[]
        if mn=='adrp':
            mm=re.match(r'(x\d+), 0x([0-9a-f]+)',ops)
            if mm: regs[mm.group(1)]=int(mm.group(2),16)
        elif mn=='add':
            mm=re.match(r'(x\d+), (x\d+), #0x([0-9a-f]+)',ops)
            if mm and mm.group(2) in regs:
                v=(regs[mm.group(2)]+int(mm.group(3),16))&((1<<64)-1)
                regs[mm.group(1)]=v
                cs=cstr(v)
                if cs: ann.append('STR='+repr(cs))
                for lo,hi,name in global_ranges:
                    if lo<=v<hi: ann.append(f'{name}={v:#x}')
            elif mm and mm.group(2)=='sp':
                regs.pop(mm.group(1),None)
            elif mm:
                regs.pop(mm.group(1),None)
        elif mn in ('ldr','ldrb','ldrh','ldrsh','ldrsw','str','strb','strh','stur','sturb','sturh','ldur','ldurb','ldurh','ldp','stp','casp','casab','caslb','casalb','casl'):
            mm=re.match(r'(?:w\d+|x\d+|s\d+|d\d+|q\d+), \[(x\d+|sp)(?:, #(0x[0-9a-f]+))?\]',ops)
            if mm and mm.group(1) in regs:
                v=regs[mm.group(1)]+(int(mm.group(2),16) if mm.group(2) else 0)
                for lo,hi,name in global_ranges:
                    if lo<=v<hi: ann.append(f'{name}={v:#x}')
                for lo,hi,name in global_ranges:
                    if lo<=v<hi: ann.append(f'{name}@{v:#x}')
                # recognize ldrb on state
                if any(s in name for s in ()):
                    pass
        elif mn.startswith('bl'):
            mm=re.match(r'0x([0-9a-f]+)',ops)
            if mm: ann.append('CALL='+hex(int(mm.group(1),16)))
        # offset recognition based on ops literal text
        offnotes=[]
        for off,label in [('#0x369','gate_global'),('#0x368','g368'),('#0x36c','g36c'),('#0x370','g370'),('#0x37c','g37c'),('#0x380','g380'),('#0x378','g378'),('#0x388','g388'),('#0xc10','state_gate'),('#0xc16','state_index'),('#0xbf7','state_lock'),('#0xc]','entry_plus_c'),('#0xe]','entry_plus_e'),('#0x10]','entry_lock')]:
            if off in ops: offnotes.append(label)
        # clear dest for general writes
        if mn not in ('adrp','add','ldr','ldrb','ldrh','ldrsh','ldrsw','ldur','ldurb','ldurh','ldp','cmp','cmn','tst','tbz','tbnz','cbz','cbnz','b','bl','ret','retab','b.eq','b.ne','b.lo','b.ls','b.hs','b.hi','b.ge','b.lt','b.gt','b.le','b.pl','b.mi','str','strb','strh','stur','sturb','sturh','stp','casab','caslb','casalb','casl'):
            mm=re.match(r'([xw]\d+),',ops)
            if mm: regs.pop('x'+mm.group(1)[1:],None)
        else:
            # for load instructions the destination gets overwritten; clear unless symbolically just set by add
            if mn in ('ldr','ldrb','ldrh','ldrsh','ldrsw','ldur','ldurb','ldurh'):
                mm=re.match(r'([xw]\d+),',ops)
                if mm:
                    # if loading from our tracked global page? clear always, we only need adrp/add pair
                    regs.pop('x'+mm.group(1)[1:],None)
        if ann or offnotes:
            lines.append(f'{a:#x}: {mn:8s} {ops:48s} ; {" ".join(offnotes+ann)}')
    Path=open(out,'w'); Path.write('\n'.join(lines)+'\n'); Path.close(); print(out,len(lines))
if __name__=='__main__':
    annotate('2701','inputs/d84ap/v2701/sptm.t8122.release.bin','.work/sptm_2701_llvm.asm',0xfffffff0270cc164,0xfffffff0270cd018,[(0xfffffff027101300,0xfffffff0271013c0,'G'),(0xfffffff0270908d0,0xfffffff027090950,'T')],'.work/annot_2701_init_globals.txt')
    annotate('2721','inputs/d84ap/v2721/sptm.t8122.release.bin','.work/sptm_2721_llvm.asm',0xfffffff0270ccfc0,0xfffffff0270cde7c,[(0xfffffff027101300,0xfffffff0271013c0,'G'),(0xfffffff0270908d0,0xfffffff027090950,'T')],'.work/annot_2721_init_globals.txt')
    annotate('2701','inputs/d84ap/v2701/sptm.t8122.release.bin','.work/sptm_2701_llvm.asm',0xfffffff0270cd018,0xfffffff0270d04a8,[(0xfffffff027101300,0xfffffff0271013c0,'G'),(0xfffffff0270908d0,0xfffffff027090950,'T')],'.work/annot_2701_inst_globals.txt')
    annotate('2721','inputs/d84ap/v2721/sptm.t8122.release.bin','.work/sptm_2721_llvm.asm',0xfffffff0270cde7c,0xfffffff0270d1344,[(0xfffffff027101300,0xfffffff0271013c0,'G'),(0xfffffff0270908d0,0xfffffff027090950,'T')],'.work/annot_2721_inst_globals.txt')
