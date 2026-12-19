#!/usr/bin/env python3
"""Read-only AArch64 xref scanner for the decoded XNU kernelcache."""
import sys, struct, argparse
sys.path.insert(0, 'sptm/tools')
from macho import MachO

def sx(v, bits):
    return v - (1 << bits) if (v & (1 << (bits - 1))) else v

def scan(image, targets, scan_len=0x80000000):
    m = MachO(image)
    segs = [s for s in m.segments if s.name in ('__TEXT_EXEC', '__TEXT', '__PRELINK_TEXT') and s.filesize]
    for seg in segs:
        data = m.read_va(seg.vmaddr, seg.filesize)
        n = len(data)
        for i in range(0, n - 20, 4):
            pc = seg.vmaddr + i
            w = struct.unpack_from('<I', data, i)[0]
            # direct BL
            if (w & 0xfc000000) == 0x94000000:
                imm = sx(w & 0x03ffffff, 26) << 2
                tgt = pc + imm
                if tgt in targets:
                    print(f'BL   {pc:#x} -> {tgt:#x} {targets[tgt]}')
            # ADRP
            if (w & 0x9f000000) == 0x90000000:
                rd = w & 31
                immlo = (w >> 29) & 3
                immhi = (w >> 5) & 0x7ffff
                imm = sx((immhi << 2) | immlo, 21) << 12
                page = (pc & ~0xfff) + imm
                # next 4 insns add immediate / ldr
                for j in range(1, 5):
                    if i + j*4 + 4 > n: break
                    w2 = struct.unpack_from('<I', data, i + j*4)[0]
                    # ADD (immediate), 64-bit, Rn=rd
                    if (w2 & 0xffc00000) == 0x91000000 and ((w2 >> 5) & 31) == rd:
                        imm12 = (w2 >> 10) & 0xfff
                        sh = (w2 >> 22) & 1
                        rdn = w2 & 31
                        tgt = page + (imm12 << (12 if sh else 0))
                        if tgt in targets:
                            print(f'ADDR {pc:#x} (add {pc+j*4:#x}, r{rdn}) -> {tgt:#x} {targets[tgt]}')
                    # LDR unsigned imm 64-bit Rn=rd
                    if (w2 & 0xffc00000) == 0xf9400000 and ((w2 >> 5) & 31) == rd:
                        imm12 = (w2 >> 10) & 0xfff
                        slot = page + imm12*8
                        try:
                            raw = struct.unpack('<Q', m.read_va(slot, 8))[0]
                        except Exception:
                            continue
                        tgt = 0xfffffff007004000 + (raw & 0xffffffff)
                        if tgt in targets:
                            print(f'GOT  {pc:#x} (ldr {pc+j*4:#x}) slot={slot:#x} raw={raw:#x} -> {tgt:#x} {targets[tgt]}')

if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--image', default='inputs/27.0.1_24A446.kernelcache.decoded')
    ap.add_argument('targets', nargs='+', help='hex addresses or addr=name')
    a = ap.parse_args()
    targets = {}
    for t in a.targets:
        if '=' in t:
            k, v = t.split('=', 1); targets[int(k, 16)] = v
        else:
            targets[int(t, 16)] = ''
    scan(a.image, targets)
