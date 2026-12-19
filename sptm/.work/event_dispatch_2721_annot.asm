0xfffffff0270e3d60: bti      c
0xfffffff0270e3d64: mov      x8, x0
0xfffffff0270e3d68: adrp     x0, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3d6c: add      x0, x0, #0x372  ; -> 0xfffffff027015372 STR='INVALID_DISPATCH_TABLE_ID'
0xfffffff0270e3d70: cmp      w8, #0x13
0xfffffff0270e3d74: b.hi     0xfffffff0270e3d94 <__start+0x43a0c>  ; target=0xfffffff0270e3d94
0xfffffff0270e3d78: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3d7c: add      x9, x9, #0x5b0  ; -> 0xfffffff02701f5b0
0xfffffff0270e3d80: mov      w10, w8
0xfffffff0270e3d84: ldr      x8, [x9, w8, uxtw #3]
0xfffffff0270e3d88: and      x9, x10, #0x1c
0xfffffff0270e3d8c: cmp      x9, #0x10
0xfffffff0270e3d90: csel     x0, x0, x8, eq
0xfffffff0270e3d94: ret        ; RET
0xfffffff0270e3d98: pacibsp  
0xfffffff0270e3d9c: sub      sp, sp, #0x90
0xfffffff0270e3da0: stp      x26, x25, [sp, #0x40]
0xfffffff0270e3da4: stp      x24, x23, [sp, #0x50]
0xfffffff0270e3da8: stp      x22, x21, [sp, #0x60]
0xfffffff0270e3dac: stp      x20, x19, [sp, #0x70]
0xfffffff0270e3db0: stp      x29, x30, [sp, #0x80]
0xfffffff0270e3db4: add      x29, sp, #0x80
0xfffffff0270e3db8: mov      x19, x0
0xfffffff0270e3dbc: adrp     x21, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3dc0: ldr      x8, [x21, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e3dc4: ldr      x8, [x8]
0xfffffff0270e3dc8: cbnz     x8, 0xfffffff0270e3e88 <__start+0x43b00>  ; target=0xfffffff0270e3e88
0xfffffff0270e3dcc: adrp     x8, 0xfffffff027106000  ; page 0xfffffff027106000
0xfffffff0270e3dd0: add      x8, x8, #0x1c0  ; -> 0xfffffff0271061c0
0xfffffff0270e3dd4: ldapr    x8, [x8]
0xfffffff0270e3dd8: tbnz     w8, #0x11, 0xfffffff0270e3e80 <__start+0x43af8>  ; target=0x11
0xfffffff0270e3ddc: adrp     x22, 0xfffffff027101000  ; page 0xfffffff027101000
0xfffffff0270e3de0: ldr      w8, [x22, #0x398]  ; [...] -> 0xfffffff027101398
0xfffffff0270e3de4: cbz      w8, 0xfffffff0270e3ecc <__start+0x43b44>  ; target=0xfffffff0270e3ecc
0xfffffff0270e3de8: mov      x23, #0x0       ; =0
0xfffffff0270e3dec: xpaci    x19
0xfffffff0270e3df0: adrp     x24, 0xfffffff027101000  ; page 0xfffffff027101000
0xfffffff0270e3df4: add      x24, x24, #0x3a0  ; -> 0xfffffff0271013a0
0xfffffff0270e3df8: adrp     x20, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3dfc: add      x20, x20, #0x8f1  ; -> 0xfffffff0270158f1 STR='BootKC-rx'
0xfffffff0270e3e00: b        0xfffffff0270e3e10 <__start+0x43a88>  ; target=0xfffffff0270e3e10
0xfffffff0270e3e04: add      x23, x23, #0x1
0xfffffff0270e3e08: cmp      x23, x8
0xfffffff0270e3e0c: b.hs     0xfffffff0270e3ecc <__start+0x43b44>  ; target=0xfffffff0270e3ecc
0xfffffff0270e3e10: add      x9, x23, x23, lsl #2
0xfffffff0270e3e14: add      x25, x24, x9, lsl #3
0xfffffff0270e3e18: eor      x16, x24, x25
0xfffffff0270e3e1c: tst      x16, #0xffc0000000000000
0xfffffff0270e3e20: b.eq     0xfffffff0270e3e28 <__start+0x43aa0>  ; target=0xfffffff0270e3e28
0xfffffff0270e3e24: movk     x25, #0xc8a2, lsl #48
0xfffffff0270e3e28: ldr      x0, [x25]
0xfffffff0270e3e2c: cbz      x0, 0xfffffff0270e3e04 <__start+0x43a7c>  ; target=0xfffffff0270e3e04
0xfffffff0270e3e30: mov      x1, x20
0xfffffff0270e3e34: bl       0xfffffff0270a760c <__start+0x7284>  ; target=0xfffffff0270a760c
0xfffffff0270e3e38: cbz      w0, 0xfffffff0270e3e44 <__start+0x43abc>  ; target=0xfffffff0270e3e44
0xfffffff0270e3e3c: ldr      w8, [x22, #0x398]  ; [...] -> 0xfffffff027101398
0xfffffff0270e3e40: b        0xfffffff0270e3e04 <__start+0x43a7c>  ; target=0xfffffff0270e3e04
0xfffffff0270e3e44: ldr      x8, [x25, #0x18]
0xfffffff0270e3e48: ldr      w9, [x25, #0x20]
0xfffffff0270e3e4c: add      x9, x8, x9, lsl #14
0xfffffff0270e3e50: cmp      x8, x19
0xfffffff0270e3e54: ccmp     x19, x9, #0x2, ls
0xfffffff0270e3e58: b.hs     0xfffffff0270e3eec <__start+0x43b64>  ; target=0xfffffff0270e3eec
0xfffffff0270e3e5c: ldr      x8, [x21, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e3e60: str      x19, [x8]
0xfffffff0270e3e64: ldp      x29, x30, [sp, #0x80]
0xfffffff0270e3e68: ldp      x20, x19, [sp, #0x70]
0xfffffff0270e3e6c: ldp      x22, x21, [sp, #0x60]
0xfffffff0270e3e70: ldp      x24, x23, [sp, #0x50]
0xfffffff0270e3e74: ldp      x26, x25, [sp, #0x40]
0xfffffff0270e3e78: add      sp, sp, #0x90
0xfffffff0270e3e7c: retab      ; RET
0xfffffff0270e3e80: ldr      x8, [x21, #0x4f8]
0xfffffff0270e3e84: ldr      x8, [x8]
0xfffffff0270e3e88: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3e8c: add      x9, x9, #0xc35  ; -> 0xfffffff027014c35 STR='*xnu_exc_return_handler'
0xfffffff0270e3e90: stp      x9, x8, [sp, #0x28]
0xfffffff0270e3e94: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3e98: add      x8, x8, #0xc29  ; -> 0xfffffff027014c29 STR='return_addr'
0xfffffff0270e3e9c: mov      w9, #0x55e      ; =1374
0xfffffff0270e3ea0: stp      x8, x19, [sp, #0x18]
0xfffffff0270e3ea4: str      x9, [sp, #0x10]
0xfffffff0270e3ea8: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3eac: add      x8, x8, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e3eb0: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3eb4: add      x9, x9, #0xc0c  ; -> 0xfffffff027014c0c STR='sptm_register_xnu_exc_return'
0xfffffff0270e3eb8: adrp     x2, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3ebc: add      x2, x2, #0x1fb  ; -> 0xfffffff0270181fb
0xfffffff0270e3ec0: stp      x9, x8, [sp]
0xfffffff0270e3ec4: mov      w0, #0x33       ; =51
0xfffffff0270e3ec8: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e3ecc: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3ed0: add      x8, x8, #0x8f1  ; -> 0xfffffff0270158f1 STR='BootKC-rx'
0xfffffff0270e3ed4: adrp     x9, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e3ed8: add      x9, x9, #0xf7f  ; -> 0xfffffff027011f7f STR='papt_range_find'
0xfffffff0270e3edc: stp      x9, x8, [sp]
0xfffffff0270e3ee0: adrp     x0, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e3ee4: add      x0, x0, #0xf62  ; -> 0xfffffff027011f62 STR='%s: %s PAPT range not found.'
0xfffffff0270e3ee8: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e3eec: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3ef0: add      x8, x8, #0x94e  ; -> 0xfffffff02701594e STR='entry_addr'
0xfffffff0270e3ef4: mov      w9, #0x1        ; =1
0xfffffff0270e3ef8: stp      x8, x19, [sp, #0x28]
0xfffffff0270e3efc: str      x9, [sp, #0x20]
0xfffffff0270e3f00: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3f04: add      x8, x8, #0x2f2  ; -> 0xfffffff0270152f2 STR='caller_domain'
0xfffffff0270e3f08: mov      w9, #0x584      ; =1412
0xfffffff0270e3f0c: stp      x9, x8, [sp, #0x10]
0xfffffff0270e3f10: adrp     x8, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3f14: add      x8, x8, #0xd5d  ; -> 0xfffffff027018d5d STR='sptm_validation.h'
0xfffffff0270e3f18: adrp     x9, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3f1c: add      x9, x9, #0x931  ; -> 0xfffffff027015931 STR='validate_dispatch_entry_addr'
0xfffffff0270e3f20: adrp     x2, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3f24: add      x2, x2, #0x1fb  ; -> 0xfffffff0270181fb
0xfffffff0270e3f28: stp      x9, x8, [sp]
0xfffffff0270e3f2c: mov      w0, #0x2f       ; =47
0xfffffff0270e3f30: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e3f34: bti      c
0xfffffff0270e3f38: cmp      w0, #0x13
0xfffffff0270e3f3c: b.hi     0xfffffff0270e3f84 <__start+0x43bfc>  ; target=0xfffffff0270e3f84
0xfffffff0270e3f40: mov      x8, x0
0xfffffff0270e3f44: adrp     x0, 0xfffffff027016000  ; page 0xfffffff027016000
0xfffffff0270e3f48: add      x0, x0, #0x25  ; -> 0xfffffff027016025 STR='INVALID_ENDPOINT_ID'
0xfffffff0270e3f4c: cmp      w1, #0x3f
0xfffffff0270e3f50: b.hi     0xfffffff0270e3f8c <__start+0x43c04>  ; target=0xfffffff0270e3f8c
0xfffffff0270e3f54: ubfiz    x8, x8, #4, #32
0xfffffff0270e3f58: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3f5c: add      x9, x9, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e3f60: ldr      x8, [x9, x8]
0xfffffff0270e3f64: cbz      x8, 0xfffffff0270e3f8c <__start+0x43c04>  ; target=0xfffffff0270e3f8c
0xfffffff0270e3f68: mov      w9, #0x18       ; =24
0xfffffff0270e3f6c: umull    x9, w1, w9
0xfffffff0270e3f70: add      x10, x8, x9
0xfffffff0270e3f74: ldr      x8, [x10, #0x10]
0xfffffff0270e3f78: cmp      x8, #0x0
0xfffffff0270e3f7c: csel     x0, x0, x8, eq
0xfffffff0270e3f80: ret        ; RET
0xfffffff0270e3f84: adrp     x0, 0xfffffff027016000  ; page 0xfffffff027016000
0xfffffff0270e3f88: add      x0, x0, #0x25  ; -> 0xfffffff027016025 STR='INVALID_ENDPOINT_ID'
0xfffffff0270e3f8c: ret        ; RET
0xfffffff0270e3f90: pacibsp  
0xfffffff0270e3f94: sub      sp, sp, #0xc0
0xfffffff0270e3f98: stp      x26, x25, [sp, #0x70]
0xfffffff0270e3f9c: stp      x24, x23, [sp, #0x80]
0xfffffff0270e3fa0: stp      x22, x21, [sp, #0x90]
0xfffffff0270e3fa4: stp      x20, x19, [sp, #0xa0]
0xfffffff0270e3fa8: stp      x29, x30, [sp, #0xb0]
0xfffffff0270e3fac: add      x29, sp, #0xb0
0xfffffff0270e3fb0: mov      x19, x1
0xfffffff0270e3fb4: mrs      x8, S3_6_C15_C8_0
0xfffffff0270e3fb8: cbz      x8, 0xfffffff0270e421c <__start+0x43e94>  ; target=0xfffffff0270e421c
0xfffffff0270e3fbc: mrs      x21, S3_6_C15_C11_1
0xfffffff0270e3fc0: ldrb     w9, [x21, #0xb30]
0xfffffff0270e3fc4: cmp      x9, #0x17
0xfffffff0270e3fc8: b.hs     0xfffffff0270e4224 <__start+0x43e9c>  ; target=0xfffffff0270e4224
0xfffffff0270e3fcc: cmp      w0, #0xf
0xfffffff0270e3fd0: b.hs     0xfffffff0270e4244 <__start+0x43ebc>  ; target=0xfffffff0270e4244
0xfffffff0270e3fd4: mov      w10, w0
0xfffffff0270e3fd8: lsl      x8, x9, #9
0xfffffff0270e3fdc: sub      x8, x8, x9, lsl #5
0xfffffff0270e3fe0: adrp     x11, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3fe4: add      x11, x11, #0x780  ; -> 0xfffffff02701f780
0xfffffff0270e3fe8: add      x12, x11, x8
0xfffffff0270e3fec: eor      x16, x11, x12
0xfffffff0270e3ff0: tst      x16, #0xffc0000000000000
0xfffffff0270e3ff4: b.eq     0xfffffff0270e3ffc <__start+0x43c74>  ; target=0xfffffff0270e3ffc
0xfffffff0270e3ff8: movk     x12, #0xc8a2, lsl #48
0xfffffff0270e3ffc: add      x8, x12, x10, lsl #5
0xfffffff0270e4000: eor      x16, x12, x8
0xfffffff0270e4004: tst      x16, #0xffc0000000000000
0xfffffff0270e4008: b.eq     0xfffffff0270e4010 <__start+0x43c88>  ; target=0xfffffff0270e4010
0xfffffff0270e400c: movk     x8, #0xc8a2, lsl #48
0xfffffff0270e4010: ldrb     w22, [x8]
0xfffffff0270e4014: cmp      x22, #0x17
0xfffffff0270e4018: b.hs     0xfffffff0270e4264 <__start+0x43edc>  ; target=0xfffffff0270e4264
0xfffffff0270e401c: ldr      x23, [x8, #0x8]
0xfffffff0270e4020: cbz      x23, 0xfffffff0270e4284 <__start+0x43efc>  ; target=0xfffffff0270e4284
0xfffffff0270e4024: ldrb     w12, [x8, #0x10]
0xfffffff0270e4028: ldr      x8, [x8, #0x18]
0xfffffff0270e402c: adrp     x11, 0xfffffff027104000  ; page 0xfffffff027104000
0xfffffff0270e4030: ldrb     w11, [x11, #0x1a8]  ; [...] -> 0xfffffff0271041a8
0xfffffff0270e4034: tbz      w11, #0x0, 0xfffffff0270e404c <__start+0x43cc4>  ; target=0x0
0xfffffff0270e4038: ldrh     w11, [x21, #0x14b8]
0xfffffff0270e403c: adrp     x13, 0xfffffff027104000  ; page 0xfffffff027104000
0xfffffff0270e4040: ldrh     w13, [x13, #0x1aa]  ; [...] -> 0xfffffff0271041aa
0xfffffff0270e4044: cmp      w13, w11
0xfffffff0270e4048: b.ne     0xfffffff0270e42dc <__start+0x43f54>  ; target=0xfffffff0270e42dc
0xfffffff0270e404c: strb     w12, [x21, #0xb00]
0xfffffff0270e4050: tbnz     w8, #0x0, 0xfffffff0270e405c <__start+0x43cd4>  ; target=0x0
0xfffffff0270e4054: mov      x25, #0x0       ; =0
0xfffffff0270e4058: b        0xfffffff0270e4104 <__start+0x43d7c>  ; target=0xfffffff0270e4104
0xfffffff0270e405c: mov      x20, x19
0xfffffff0270e4060: mrs      x9, S3_6_C15_C11_1
0xfffffff0270e4064: ldrb     w9, [x9, #0xb00]
0xfffffff0270e4068: and      x10, x20, #0xff000000000000
0xfffffff0270e406c: mov      x11, #0x1       ; =1
0xfffffff0270e4070: movk     x11, #0x4, lsl #48
0xfffffff0270e4074: cmp      x10, x11
0xfffffff0270e4078: b.hs     0xfffffff0270e432c <__start+0x43fa4>  ; target=0xfffffff0270e432c
0xfffffff0270e407c: and      x10, x20, #0xfc00000000
0xfffffff0270e4080: mov      x11, #0x1       ; =1
0xfffffff0270e4084: movk     x11, #0x13, lsl #32
0xfffffff0270e4088: cmp      x10, x11
0xfffffff0270e408c: b.hs     0xfffffff0270e43a4 <__start+0x4401c>  ; target=0xfffffff0270e43a4
0xfffffff0270e4090: lsr      x24, x20, #32
0xfffffff0270e4094: ubfx     x9, x20, #48, #8
0xfffffff0270e4098: mrs      x10, S3_6_C15_C11_1
0xfffffff0270e409c: ldrb     w10, [x10, #0xb00]
0xfffffff0270e40a0: sub      w11, w9, #0x1
0xfffffff0270e40a4: cmp      w11, #0x1
0xfffffff0270e40a8: b.hi     0xfffffff0270e40d0 <__start+0x43d48>  ; target=0xfffffff0270e40d0
0xfffffff0270e40ac: adrp     x11, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e40b0: ldr      x11, [x11, #0xe60]  ; [...] -> 0xfffffff027091e60
0xfffffff0270e40b4: ubfx     x12, x20, #32, #8
0xfffffff0270e40b8: add      x12, x12, w24, uxtb #1
0xfffffff0270e40bc: lsl      x13, x9, #9
0xfffffff0270e40c0: sub      x13, x13, x9, lsl #5
0xfffffff0270e40c4: add      x14, x11, x13
0xfffffff0270e40c8: add      x11, x14, x12, lsl #3
0xfffffff0270e40cc: b        0xfffffff0270e40f0 <__start+0x43d68>  ; target=0xfffffff0270e40f0
0xfffffff0270e40d0: ubfx     x11, x20, #32, #8
0xfffffff0270e40d4: add      x11, x11, w24, uxtb #1
0xfffffff0270e40d8: lsl      x12, x9, #9
0xfffffff0270e40dc: sub      x12, x12, x9, lsl #5
0xfffffff0270e40e0: adrp     x13, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e40e4: add      x13, x13, #0x500  ; -> 0xfffffff027091500
0xfffffff0270e40e8: add      x14, x13, x12
0xfffffff0270e40ec: add      x11, x14, x11, lsl #3
0xfffffff0270e40f0: ldr      x25, [x11, #0x8]
0xfffffff0270e40f4: lsr      x12, x25, x10
0xfffffff0270e40f8: tbz      w12, #0x0, 0xfffffff0270e441c <__start+0x44094>  ; target=0x0
0xfffffff0270e40fc: ldr      x25, [x11]
0xfffffff0270e4100: cbz      x25, 0xfffffff0270e4494 <__start+0x4410c>  ; target=0xfffffff0270e4494
0xfffffff0270e4104: tbz      w8, #0x1, 0xfffffff0270e4534 <__start+0x441ac>  ; target=0x1
0xfffffff0270e4108: ldr      x8, [x21, #0xb38]
0xfffffff0270e410c: cmp      x8, #0x1
0xfffffff0270e4110: b.ne     0xfffffff0270e42b8 <__start+0x43f30>  ; target=0xfffffff0270e42b8
0xfffffff0270e4114: ldr      x20, [x21, #0xb40]
0xfffffff0270e4118: adrp     x24, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff0270e411c: ldr      x8, [x24, #0x1c8]  ; [...] -> 0xfffffff0270921c8
0xfffffff0270e4120: adrp     x26, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff0270e4124: ldr      x9, [x26, #0x1d0]  ; [...] -> 0xfffffff0270921d0
0xfffffff0270e4128: subs     x8, x20, x8
0xfffffff0270e412c: ccmp     x20, x9, #0x2, hs
0xfffffff0270e4130: b.lo     0xfffffff0270e4150 <__start+0x43dc8>  ; target=0xfffffff0270e4150
0xfffffff0270e4134: mov      x0, x20
0xfffffff0270e4138: bl       0xfffffff0270e0b8c <__start+0x40804>  ; target=0xfffffff0270e0b8c
0xfffffff0270e413c: adrp     x8, 0xfffffff027102000  ; page 0xfffffff027102000
0xfffffff0270e4140: add      x8, x8, #0x40  ; -> 0xfffffff027102040
0xfffffff0270e4144: cmp      x0, #0x0
0xfffffff0270e4148: csel     x8, x8, x0, eq
0xfffffff0270e414c: b        0xfffffff0270e4160 <__start+0x43dd8>  ; target=0xfffffff0270e4160
0xfffffff0270e4150: lsr      x8, x8, #14
0xfffffff0270e4154: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e4158: ldr      x9, [x9, #0x4f0]  ; [...] -> 0xfffffff0270914f0
0xfffffff0270e415c: add      x8, x9, w8, uxtw #4
0xfffffff0270e4160: ldrb     w8, [x8, #0x2]
0xfffffff0270e4164: cmp      w8, #0x2e
0xfffffff0270e4168: b.eq     0xfffffff0270e4528 <__start+0x441a0>  ; target=0xfffffff0270e4528
0xfffffff0270e416c: ldr      x8, [x24, #0x1c8]  ; [...] -> 0xfffffff0270921c8
0xfffffff0270e4170: ldr      x9, [x26, #0x1d0]  ; [...] -> 0xfffffff0270921d0
0xfffffff0270e4174: subs     x8, x20, x8
0xfffffff0270e4178: ccmp     x20, x9, #0x2, hs
0xfffffff0270e417c: b.lo     0xfffffff0270e419c <__start+0x43e14>  ; target=0xfffffff0270e419c
0xfffffff0270e4180: mov      x0, x20
0xfffffff0270e4184: bl       0xfffffff0270e0b8c <__start+0x40804>  ; target=0xfffffff0270e0b8c
0xfffffff0270e4188: adrp     x8, 0xfffffff027102000  ; page 0xfffffff027102000
0xfffffff0270e418c: add      x8, x8, #0x40  ; -> 0xfffffff027102040
0xfffffff0270e4190: cmp      x0, #0x0
0xfffffff0270e4194: csel     x8, x8, x0, eq
0xfffffff0270e4198: b        0xfffffff0270e41ac <__start+0x43e24>  ; target=0xfffffff0270e41ac
0xfffffff0270e419c: lsr      x8, x8, #14
0xfffffff0270e41a0: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e41a4: ldr      x9, [x9, #0x4f0]  ; [...] -> 0xfffffff0270914f0
0xfffffff0270e41a8: add      x8, x9, w8, uxtw #4
0xfffffff0270e41ac: ldrb     w23, [x8, #0x2]
0xfffffff0270e41b0: ubfx     x8, x19, #48, #8
0xfffffff0270e41b4: cmp      w8, #0x4
0xfffffff0270e41b8: b.hi     0xfffffff0270e42d0 <__start+0x43f48>  ; target=0xfffffff0270e42d0
0xfffffff0270e41bc: ubfx     x8, x19, #48, #3
0xfffffff0270e41c0: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e41c4: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e41c8: ldr      x24, [x9, x8, lsl #3]
0xfffffff0270e41cc: ubfx     x21, x19, #32, #8
0xfffffff0270e41d0: mov      x0, x21
0xfffffff0270e41d4: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e41d8: mov      x22, x0
0xfffffff0270e41dc: and      w1, w19, #0xff
0xfffffff0270e41e0: mov      x0, x21
0xfffffff0270e41e4: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e41e8: stp      x22, x0, [sp, #0x30]
0xfffffff0270e41ec: stp      x23, x24, [sp, #0x20]
0xfffffff0270e41f0: mov      w8, #0x4e7      ; =1255
0xfffffff0270e41f4: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e41f8: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e41fc: stp      x8, x20, [sp, #0x10]
0xfffffff0270e4200: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4204: add      x8, x8, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e4208: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e420c: add      x2, x2, #0xaf9  ; -> 0xfffffff027014af9
0xfffffff0270e4210: stp      x8, x9, [sp]
0xfffffff0270e4214: mov      w0, #0x30       ; =48
0xfffffff0270e4218: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e421c: mrs      x21, TPIDR_EL2
0xfffffff0270e4220: b        0xfffffff0270e3fc0 <__start+0x43c38>  ; target=0xfffffff0270e3fc0
0xfffffff0270e4224: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4228: add      x8, x8, #0x576  ; -> 0xfffffff027015576 STR='INVALID_DISPATCH_STATE'
0xfffffff0270e422c: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4230: add      x9, x9, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e4234: stp      x9, x8, [sp]
0xfffffff0270e4238: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e423c: add      x0, x0, #0x980  ; -> 0xfffffff027014980 STR='%s: invalid state: %s'
0xfffffff0270e4240: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e4244: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4248: add      x8, x8, #0x7b0  ; -> 0xfffffff0270157b0 STR='INVALID_EVENT_TYPE'
0xfffffff0270e424c: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4250: add      x9, x9, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e4254: stp      x9, x8, [sp]
0xfffffff0270e4258: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e425c: add      x0, x0, #0x9ad  ; -> 0xfffffff0270149ad STR='%s: invalid event type: %s'
0xfffffff0270e4260: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e4264: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4268: add      x8, x8, #0x576  ; -> 0xfffffff027015576 STR='INVALID_DISPATCH_STATE'
0xfffffff0270e426c: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4270: add      x9, x9, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e4274: stp      x9, x8, [sp]
0xfffffff0270e4278: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e427c: add      x0, x0, #0x9c8  ; -> 0xfffffff0270149c8 STR='%s: invalid next state: %s'
0xfffffff0270e4280: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e4284: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4288: add      x8, x8, #0x650  ; -> 0xfffffff02701f650
0xfffffff0270e428c: ldr      x8, [x8, x9, lsl #3]
0xfffffff0270e4290: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4294: add      x9, x9, #0x708  ; -> 0xfffffff02701f708
0xfffffff0270e4298: ldr      x9, [x9, x10, lsl #3]
0xfffffff0270e429c: adrp     x10, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e42a0: add      x10, x10, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e42a4: stp      x9, x19, [sp, #0x10]
0xfffffff0270e42a8: stp      x10, x8, [sp]
0xfffffff0270e42ac: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e42b0: add      x0, x0, #0x9e3  ; -> 0xfffffff0270149e3 STR='%s: invalid state transition - no action set for the transition. current_state: %s, event_type: %s, event_metadata: %#llx'
0xfffffff0270e42b4: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e42b8: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e42bc: add      x9, x9, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e42c0: stp      x9, x8, [sp]
0xfffffff0270e42c4: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e42c8: add      x0, x0, #0xabf  ; -> 0xfffffff027014abf STR='%s: Invalid hop detected when transitioning XNU->TXM %llu'
0xfffffff0270e42cc: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e42d0: adrp     x24, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e42d4: add      x24, x24, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e42d8: b        0xfffffff0270e41cc <__start+0x43e44>  ; target=0xfffffff0270e41cc
0xfffffff0270e42dc: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e42e0: add      x8, x8, #0x708  ; -> 0xfffffff02701f708
0xfffffff0270e42e4: ldr      x8, [x8, x10, lsl #3]
0xfffffff0270e42e8: adrp     x10, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e42ec: add      x10, x10, #0x650  ; -> 0xfffffff02701f650
0xfffffff0270e42f0: ldr      x9, [x10, x9, lsl #3]
0xfffffff0270e42f4: ldr      x10, [x10, x22, lsl #3]
0xfffffff0270e42f8: stp      x9, x10, [sp, #0x30]
0xfffffff0270e42fc: stp      x8, x19, [sp, #0x20]
0xfffffff0270e4300: mov      w8, #0x4b6      ; =1206
0xfffffff0270e4304: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4308: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e430c: stp      x8, x11, [sp, #0x10]
0xfffffff0270e4310: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4314: add      x8, x8, #0x996  ; -> 0xfffffff027014996 STR='dispatch_state_machine'
0xfffffff0270e4318: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e431c: add      x2, x2, #0xa5d  ; -> 0xfffffff027014a5d
0xfffffff0270e4320: stp      x8, x9, [sp]
0xfffffff0270e4324: mov      w0, #0x5b       ; =91
0xfffffff0270e4328: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e432c: ubfx     x8, x20, #48, #8
0xfffffff0270e4330: ubfx     x10, x20, #32, #8
0xfffffff0270e4334: and      x11, x20, #0xff
0xfffffff0270e4338: mov      w12, #0x5       ; =5
0xfffffff0270e433c: adrp     x13, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4340: add      x13, x13, #0x31f  ; -> 0xfffffff02701531f STR='5U'
0xfffffff0270e4344: stp      x13, x12, [sp, #0x58]
0xfffffff0270e4348: str      x11, [sp, #0x50]
0xfffffff0270e434c: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4350: add      x11, x11, #0x313  ; -> 0xfffffff027015313 STR='endpoint_id'
0xfffffff0270e4354: stp      x10, x11, [sp, #0x40]
0xfffffff0270e4358: adrp     x10, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e435c: add      x10, x10, #0x30a  ; -> 0xfffffff02701530a STR='table_id'
0xfffffff0270e4360: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4364: add      x11, x11, #0x300  ; -> 0xfffffff027015300 STR='domain_id'
0xfffffff0270e4368: stp      x8, x10, [sp, #0x30]
0xfffffff0270e436c: stp      x9, x11, [sp, #0x20]
0xfffffff0270e4370: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4374: add      x8, x8, #0x2f2  ; -> 0xfffffff0270152f2 STR='caller_domain'
0xfffffff0270e4378: mov      w9, #0xf9       ; =249
0xfffffff0270e437c: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e4380: add      x10, x10, #0xd5d  ; -> 0xfffffff027018d5d STR='sptm_validation.h'
0xfffffff0270e4384: stp      x9, x8, [sp, #0x10]
0xfffffff0270e4388: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e438c: add      x8, x8, #0x2d9  ; -> 0xfffffff0270152d9 STR='validate_dispatch_target'
0xfffffff0270e4390: adrp     x2, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e4394: add      x2, x2, #0x108  ; -> 0xfffffff027018108
0xfffffff0270e4398: stp      x8, x10, [sp]
0xfffffff0270e439c: mov      w0, #0x2c       ; =44
0xfffffff0270e43a0: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e43a4: ubfx     x8, x20, #48, #8
0xfffffff0270e43a8: ubfx     x10, x20, #32, #8
0xfffffff0270e43ac: and      x11, x20, #0xff
0xfffffff0270e43b0: mov      w12, #0x14      ; =20
0xfffffff0270e43b4: adrp     x13, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e43b8: add      x13, x13, #0x322  ; -> 0xfffffff027015322 STR='20'
0xfffffff0270e43bc: stp      x13, x12, [sp, #0x58]
0xfffffff0270e43c0: str      x11, [sp, #0x50]
0xfffffff0270e43c4: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e43c8: add      x11, x11, #0x313  ; -> 0xfffffff027015313 STR='endpoint_id'
0xfffffff0270e43cc: stp      x10, x11, [sp, #0x40]
0xfffffff0270e43d0: adrp     x10, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e43d4: add      x10, x10, #0x30a  ; -> 0xfffffff02701530a STR='table_id'
0xfffffff0270e43d8: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e43dc: add      x11, x11, #0x300  ; -> 0xfffffff027015300 STR='domain_id'
0xfffffff0270e43e0: stp      x8, x10, [sp, #0x30]
0xfffffff0270e43e4: stp      x9, x11, [sp, #0x20]
0xfffffff0270e43e8: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e43ec: add      x8, x8, #0x2f2  ; -> 0xfffffff0270152f2 STR='caller_domain'
0xfffffff0270e43f0: mov      w9, #0xfe       ; =254
0xfffffff0270e43f4: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e43f8: add      x10, x10, #0xd5d  ; -> 0xfffffff027018d5d STR='sptm_validation.h'
0xfffffff0270e43fc: stp      x9, x8, [sp, #0x10]
0xfffffff0270e4400: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4404: add      x8, x8, #0x2d9  ; -> 0xfffffff0270152d9 STR='validate_dispatch_target'
0xfffffff0270e4408: adrp     x2, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e440c: add      x2, x2, #0x108  ; -> 0xfffffff027018108
0xfffffff0270e4410: stp      x8, x10, [sp]
0xfffffff0270e4414: mov      w0, #0x2d       ; =45
0xfffffff0270e4418: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e441c: cmp      w10, #0x4
0xfffffff0270e4420: b.hi     0xfffffff0270e44f0 <__start+0x44168>  ; target=0xfffffff0270e44f0
0xfffffff0270e4424: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4428: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e442c: ldr      x21, [x8, x10, lsl #3]
0xfffffff0270e4430: cmp      w9, #0x4
0xfffffff0270e4434: b.hi     0xfffffff0270e4500 <__start+0x44178>  ; target=0xfffffff0270e4500
0xfffffff0270e4438: ubfx     x8, x20, #48, #3
0xfffffff0270e443c: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4440: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4444: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e4448: and      w0, w24, #0xff
0xfffffff0270e444c: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e4450: mov      x19, x0
0xfffffff0270e4454: and      w0, w24, #0xff
0xfffffff0270e4458: and      w1, w20, #0xff
0xfffffff0270e445c: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e4460: stp      x19, x0, [sp, #0x30]
0xfffffff0270e4464: stp      x25, x22, [sp, #0x20]
0xfffffff0270e4468: mov      w8, #0x466      ; =1126
0xfffffff0270e446c: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4470: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e4474: stp      x8, x21, [sp, #0x10]
0xfffffff0270e4478: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e447c: add      x8, x8, #0x8d9  ; -> 0xfffffff0270148d9 STR='dispatch_table_lookup'
0xfffffff0270e4480: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4484: add      x2, x2, #0x878  ; -> 0xfffffff027014878
0xfffffff0270e4488: stp      x8, x9, [sp]
0xfffffff0270e448c: mov      w0, #0x2e       ; =46
0xfffffff0270e4490: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e4494: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4498: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e449c: cmp      w10, #0x4
0xfffffff0270e44a0: b.hi     0xfffffff0270e450c <__start+0x44184>  ; target=0xfffffff0270e450c
0xfffffff0270e44a4: ldr      x21, [x8, x10, lsl #3]
0xfffffff0270e44a8: cmp      w9, #0x4
0xfffffff0270e44ac: b.hi     0xfffffff0270e451c <__start+0x44194>  ; target=0xfffffff0270e451c
0xfffffff0270e44b0: ubfx     x9, x20, #48, #3
0xfffffff0270e44b4: ldr      x22, [x8, x9, lsl #3]
0xfffffff0270e44b8: and      w0, w24, #0xff
0xfffffff0270e44bc: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e44c0: mov      x19, x0
0xfffffff0270e44c4: and      w0, w24, #0xff
0xfffffff0270e44c8: and      w1, w20, #0xff
0xfffffff0270e44cc: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e44d0: stp      x19, x0, [sp, #0x20]
0xfffffff0270e44d4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e44d8: add      x8, x8, #0x8d9  ; -> 0xfffffff0270148d9 STR='dispatch_table_lookup'
0xfffffff0270e44dc: stp      xzr, x22, [sp, #0x10]
0xfffffff0270e44e0: stp      x8, x21, [sp]
0xfffffff0270e44e4: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e44e8: add      x0, x0, #0x8fa  ; -> 0xfffffff0270148fa STR='%s: [SPTM Dispatch] Found illegal dispatch entry point. caller_domain: %s, entry_point: %#llx, domain: %s, table: %s, endpoint_id: %s'
0xfffffff0270e44ec: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e44f0: adrp     x21, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e44f4: add      x21, x21, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e44f8: cmp      w9, #0x4
0xfffffff0270e44fc: b.ls     0xfffffff0270e4438 <__start+0x440b0>  ; target=0xfffffff0270e4438
0xfffffff0270e4500: adrp     x22, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4504: add      x22, x22, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4508: b        0xfffffff0270e4448 <__start+0x440c0>  ; target=0xfffffff0270e4448
0xfffffff0270e450c: adrp     x21, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4510: add      x21, x21, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4514: cmp      w9, #0x4
0xfffffff0270e4518: b.ls     0xfffffff0270e44b0 <__start+0x44128>  ; target=0xfffffff0270e44b0
0xfffffff0270e451c: adrp     x22, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4520: add      x22, x22, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4524: b        0xfffffff0270e44b8 <__start+0x44130>  ; target=0xfffffff0270e44b8
0xfffffff0270e4528: mov      x0, x20
0xfffffff0270e452c: bl       0xfffffff0270d4a00 <__start+0x34678>  ; target=0xfffffff0270d4a00
0xfffffff0270e4530: str      x0, [x21, #0xb40]  ; [...] -> 0xfffffff027015e65
0xfffffff0270e4534: strb     w22, [x21, #0xb30]  ; [...] -> 0xfffffff027015e55
0xfffffff0270e4538: mov      x0, x19
0xfffffff0270e453c: mov      x1, x25
0xfffffff0270e4540: mov      x16, x23
0xfffffff0270e4544: mov      w17, #0xd7e1    ; =55265
0xfffffff0270e4548: adr      x30, 0xfffffff0270e4550 <__start+0x441c8>
0xfffffff0270e454c: braa     x16, x17
0xfffffff0270e4550: brk      #0x1
0xfffffff0270e4554: pacibsp  
0xfffffff0270e4558: sub      sp, sp, #0x20
0xfffffff0270e455c: stp      x29, x30, [sp, #0x10]
0xfffffff0270e4560: add      x29, sp, #0x10
0xfffffff0270e4564: mrs      x8, S3_6_C15_C8_0
0xfffffff0270e4568: cbz      x8, 0xfffffff0270e45ac <__start+0x44224>  ; target=0xfffffff0270e45ac
0xfffffff0270e456c: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e4570: mov      w9, #0x1120     ; =4384
0xfffffff0270e4574: add      x8, x8, x9
0xfffffff0270e4578: ldrb     w8, [x8]
0xfffffff0270e457c: cmp      w8, #0x4
0xfffffff0270e4580: b.hs     0xfffffff0270e45b4 <__start+0x4422c>  ; target=0xfffffff0270e45b4
0xfffffff0270e4584: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e4588: ldr      x9, [x9, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e458c: ldr      x9, [x9]
0xfffffff0270e4590: cbnz     x9, 0xfffffff0270e45cc <__start+0x44244>  ; target=0xfffffff0270e45cc
0xfffffff0270e4594: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4598: add      x8, x8, #0xd83  ; -> 0xfffffff027014d83 STR='handle_exception_action'
0xfffffff0270e459c: str      x8, [sp]
0xfffffff0270e45a0: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e45a4: add      x0, x0, #0xd9b  ; -> 0xfffffff027014d9b STR='%s: xnu_exc_return_handler not registered'
0xfffffff0270e45a8: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e45ac: mrs      x8, TPIDR_EL2
0xfffffff0270e45b0: b        0xfffffff0270e4570 <__start+0x441e8>  ; target=0xfffffff0270e4570
0xfffffff0270e45b4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e45b8: add      x8, x8, #0xd83  ; -> 0xfffffff027014d83 STR='handle_exception_action'
0xfffffff0270e45bc: str      x8, [sp]
0xfffffff0270e45c0: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e45c4: add      x0, x0, #0xd69  ; -> 0xfffffff027014d69 STR='%s: vector_type not valid'
0xfffffff0270e45c8: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e45cc: mov      x9, x0
0xfffffff0270e45d0: mov      x0, x8
0xfffffff0270e45d4: mov      x1, x9
0xfffffff0270e45d8: adr      x30, 0xfffffff0270e45e0 <__start+0x44258>
0xfffffff0270e45dc: b        0xfffffff02709a76c <__text+0x276c>  ; target=0xfffffff02709a76c
0xfffffff0270e45e0: brk      #0x1
0xfffffff0270e45e4: pacibsp  
0xfffffff0270e45e8: stp      x29, x30, [sp, #-0x10]!
0xfffffff0270e45ec: mov      x29, sp
0xfffffff0270e45f0: bl       0xfffffff02709b0a4 <__text+0x30a4>  ; target=0xfffffff02709b0a4
0xfffffff0270e45f4: brk      #0x1
0xfffffff0270e45f8: pacibsp  
0xfffffff0270e45fc: stp      x29, x30, [sp, #-0x10]!
0xfffffff0270e4600: mov      x29, sp
0xfffffff0270e4604: bl       0xfffffff02709aa58 <__text+0x2a58>  ; target=0xfffffff02709aa58
0xfffffff0270e4608: brk      #0x1
0xfffffff0270e460c: pacibsp  
0xfffffff0270e4610: sub      sp, sp, #0x60
0xfffffff0270e4614: stp      x22, x21, [sp, #0x30]
0xfffffff0270e4618: stp      x20, x19, [sp, #0x40]
0xfffffff0270e461c: stp      x29, x30, [sp, #0x50]
0xfffffff0270e4620: add      x29, sp, #0x50
0xfffffff0270e4624: adrp     x8, 0xfffffff027106000  ; page 0xfffffff027106000
0xfffffff0270e4628: add      x8, x8, #0x1c0  ; -> 0xfffffff0271061c0
0xfffffff0270e462c: ldapr    x9, [x8]
0xfffffff0270e4630: tbnz     w9, #0x7, 0xfffffff0270e46a0 <__start+0x44318>  ; target=0x7
0xfffffff0270e4634: mov      x8, x1
0xfffffff0270e4638: and      w9, w8, #0xff
0xfffffff0270e463c: and      x8, x8, #0xff
0xfffffff0270e4640: cmp      w9, #0x14
0xfffffff0270e4644: b.hs     0xfffffff0270e46c4 <__start+0x4433c>  ; target=0xfffffff0270e46c4
0xfffffff0270e4648: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e464c: add      x9, x9, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e4650: add      x21, x9, x8, lsl #4
0xfffffff0270e4654: ldr      x9, [x21]
0xfffffff0270e4658: cbnz     x9, 0xfffffff0270e46fc <__start+0x44374>  ; target=0xfffffff0270e46fc
0xfffffff0270e465c: mov      x19, x2
0xfffffff0270e4660: mov      x20, x0
0xfffffff0270e4664: adrp     x16, 0xfffffff0270e4000 <__start+0x43c78>  ; page 0xfffffff0270e4000
0xfffffff0270e4668: add      x16, x16, #0x714  ; -> 0xfffffff0270e4714
0xfffffff0270e466c: paciza   x16
0xfffffff0270e4670: mov      x0, x1
0xfffffff0270e4674: mov      x1, x16
0xfffffff0270e4678: mov      x2, x3
0xfffffff0270e467c: bl       0xfffffff0270e3a54 <__start+0x436cc>  ; target=0xfffffff0270e3a54
0xfffffff0270e4680: add      w8, w20, #0x1
0xfffffff0270e4684: and      x8, x8, #0xff
0xfffffff0270e4688: stp      x19, x8, [x21]
0xfffffff0270e468c: ldp      x29, x30, [sp, #0x50]
0xfffffff0270e4690: ldp      x20, x19, [sp, #0x40]
0xfffffff0270e4694: ldp      x22, x21, [sp, #0x30]
0xfffffff0270e4698: add      sp, sp, #0x60
0xfffffff0270e469c: retab      ; RET
0xfffffff0270e46a0: ldar     x10, [x8]
0xfffffff0270e46a4: adrp     x8, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e46a8: add      x8, x8, #0xa0d  ; -> 0xfffffff027011a0d STR='bootstrap_stage_enforce_before'
0xfffffff0270e46ac: mov      w9, #0x80       ; =128
0xfffffff0270e46b0: stp      x9, x10, [sp, #0x8]
0xfffffff0270e46b4: str      x8, [sp]
0xfffffff0270e46b8: adrp     x0, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e46bc: add      x0, x0, #0x9cb  ; -> 0xfffffff0270119cb STR='%s: Unexpected bootstrap stages reached. Expected: %p, Actual: %p'
0xfffffff0270e46c0: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e46c4: str      x8, [sp, #0x20]
0xfffffff0270e46c8: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e46cc: add      x8, x8, #0x30a  ; -> 0xfffffff02701530a STR='table_id'
0xfffffff0270e46d0: mov      w9, #0x541      ; =1345
0xfffffff0270e46d4: stp      x9, x8, [sp, #0x10]
0xfffffff0270e46d8: adrp     x8, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e46dc: add      x8, x8, #0xd5d  ; -> 0xfffffff027018d5d STR='sptm_validation.h'
0xfffffff0270e46e0: adrp     x9, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e46e4: add      x9, x9, #0x8c9  ; -> 0xfffffff0270158c9 STR='validate_sptm_dispatch_table_id'
0xfffffff0270e46e8: stp      x9, x8, [sp]
0xfffffff0270e46ec: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e46f0: add      x2, x2, #0xb81  ; -> 0xfffffff027017b81
0xfffffff0270e46f4: mov      w0, #0x2d       ; =45
0xfffffff0270e46f8: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e46fc: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4700: add      x9, x9, #0xc4d  ; -> 0xfffffff027014c4d STR='register_sptm_iommu_dispatch_table'
0xfffffff0270e4704: stp      x9, x8, [sp]
0xfffffff0270e4708: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e470c: add      x0, x0, #0xc70  ; -> 0xfffffff027014c70 STR='%s: tried registering the same dispatch table twice %d'
0xfffffff0270e4710: bl       0xfffffff0270f596c <__start+0x555e4>  ; target=0xfffffff0270f596c
0xfffffff0270e4714: pacibsp  
0xfffffff0270e4718: sub      sp, sp, #0xa0
0xfffffff0270e471c: stp      x24, x23, [sp, #0x60]
0xfffffff0270e4720: stp      x22, x21, [sp, #0x70]
0xfffffff0270e4724: stp      x20, x19, [sp, #0x80]
0xfffffff0270e4728: stp      x29, x30, [sp, #0x90]
0xfffffff0270e472c: add      x29, sp, #0x90
0xfffffff0270e4730: mrs      x11, S3_6_C15_C11_1
0xfffffff0270e4734: ldrb     w10, [x11, #0xb00]
0xfffffff0270e4738: lsr      x20, x0, #32
0xfffffff0270e473c: ubfx     x9, x0, #48, #8
0xfffffff0270e4740: adrp     x8, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e4744: add      x8, x8, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e4748: add      x8, x8, w20, uxtb #4
0xfffffff0270e474c: ldr      x12, [x8, #0x8]  ; [...] -> 0xfffffff027091e70
0xfffffff0270e4750: str      x12, [x11, #0xb08]
0xfffffff0270e4754: tst      x0, #0xc0
0xfffffff0270e4758: b.ne     0xfffffff0270e482c <__start+0x444a4>  ; target=0xfffffff0270e482c
0xfffffff0270e475c: ldr      x8, [x8]
0xfffffff0270e4760: cbz      x8, 0xfffffff0270e47b8 <__start+0x44430>  ; target=0xfffffff0270e47b8
0xfffffff0270e4764: and      x12, x0, #0x3f
0xfffffff0270e4768: add      x12, x12, x12, lsl #1
0xfffffff0270e476c: add      x12, x8, x12, lsl #3
0xfffffff0270e4770: ldr      x8, [x12]
0xfffffff0270e4774: cbz      x8, 0xfffffff0270e47b8 <__start+0x44430>  ; target=0xfffffff0270e47b8
0xfffffff0270e4778: ldr      x13, [x11, #0xb38]
0xfffffff0270e477c: cmp      x13, #0x1
0xfffffff0270e4780: cset     w1, hi
0xfffffff0270e4784: ldrb     w11, [x11, #0xb30]
0xfffffff0270e4788: cmp      w11, #0x16
0xfffffff0270e478c: b.eq     0xfffffff0270e4898 <__start+0x44510>  ; target=0xfffffff0270e4898
0xfffffff0270e4790: cmp      w11, #0x14
0xfffffff0270e4794: b.eq     0xfffffff0270e48a8 <__start+0x44520>  ; target=0xfffffff0270e48a8
0xfffffff0270e4798: mov      x0, x8
0xfffffff0270e479c: ldp      x29, x30, [sp, #0x90]
0xfffffff0270e47a0: ldp      x20, x19, [sp, #0x80]
0xfffffff0270e47a4: ldp      x22, x21, [sp, #0x70]
0xfffffff0270e47a8: ldp      x24, x23, [sp, #0x60]
0xfffffff0270e47ac: add      sp, sp, #0xa0
0xfffffff0270e47b0: autibsp  
0xfffffff0270e47b4: b        0xfffffff02709a474 <__text+0x2474>  ; target=0xfffffff02709a474
0xfffffff0270e47b8: cmp      w10, #0x4
0xfffffff0270e47bc: b.hi     0xfffffff0270e4924 <__start+0x4459c>  ; target=0xfffffff0270e4924
0xfffffff0270e47c0: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e47c4: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e47c8: ldr      x21, [x8, w10, uxtw #3]
0xfffffff0270e47cc: cmp      w9, #0x4
0xfffffff0270e47d0: b.hi     0xfffffff0270e4934 <__start+0x445ac>  ; target=0xfffffff0270e4934
0xfffffff0270e47d4: mov      x23, x0
0xfffffff0270e47d8: ubfx     x8, x0, #48, #3
0xfffffff0270e47dc: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e47e0: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e47e4: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e47e8: and      w0, w20, #0xff
0xfffffff0270e47ec: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e47f0: mov      x19, x0
0xfffffff0270e47f4: and      w0, w20, #0xff
0xfffffff0270e47f8: and      w1, w23, #0xff
0xfffffff0270e47fc: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e4800: stp      x19, x0, [sp, #0x28]
0xfffffff0270e4804: stp      x21, x22, [sp, #0x18]
0xfffffff0270e4808: mov      w8, #0x6d8      ; =1752
0xfffffff0270e480c: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4810: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e4814: stp      x9, x8, [sp, #0x8]
0xfffffff0270e4818: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e481c: add      x8, x8, #0xd5b  ; -> 0xfffffff027014d5b STR='sptm_dispatch'
0xfffffff0270e4820: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4824: add      x2, x2, #0xca7  ; -> 0xfffffff027014ca7
0xfffffff0270e4828: b        0xfffffff0270e488c <__start+0x44504>  ; target=0xfffffff0270e488c
0xfffffff0270e482c: ubfx     x8, x0, #32, #8
0xfffffff0270e4830: and      x10, x0, #0xff
0xfffffff0270e4834: mov      w11, #0x40      ; =64
0xfffffff0270e4838: str      x11, [sp, #0x50]
0xfffffff0270e483c: adrp     x11, 0xfffffff027016000  ; page 0xfffffff027016000
0xfffffff0270e4840: add      x11, x11, #0x57  ; -> 0xfffffff027016057 STR='64'
0xfffffff0270e4844: stp      x10, x11, [sp, #0x40]
0xfffffff0270e4848: adrp     x10, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e484c: add      x10, x10, #0x313  ; -> 0xfffffff027015313 STR='endpoint_id'
0xfffffff0270e4850: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4854: add      x11, x11, #0x30a  ; -> 0xfffffff02701530a STR='table_id'
0xfffffff0270e4858: stp      x8, x10, [sp, #0x30]
0xfffffff0270e485c: stp      x9, x11, [sp, #0x20]
0xfffffff0270e4860: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4864: add      x8, x8, #0x300  ; -> 0xfffffff027015300 STR='domain_id'
0xfffffff0270e4868: mov      w9, #0x115      ; =277
0xfffffff0270e486c: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e4870: add      x10, x10, #0xd5d  ; -> 0xfffffff027018d5d STR='sptm_validation.h'
0xfffffff0270e4874: stp      x9, x8, [sp, #0x10]
0xfffffff0270e4878: adrp     x8, 0xfffffff027016000  ; page 0xfffffff027016000
0xfffffff0270e487c: add      x8, x8, #0x39  ; -> 0xfffffff027016039 STR='validate_dispatch_endpoint_id'
0xfffffff0270e4880: adrp     x2, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e4884: add      x2, x2, #0x14  ; -> 0xfffffff027018014
0xfffffff0270e4888: str      x10, [sp, #0x8]
0xfffffff0270e488c: str      x8, [sp]
0xfffffff0270e4890: mov      w0, #0x31       ; =49
0xfffffff0270e4894: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e4898: ldrb     w11, [x12, #0x8]
0xfffffff0270e489c: tbz      w11, #0x0, 0xfffffff0270e4944 <__start+0x445bc>  ; target=0x0
0xfffffff0270e48a0: mov      w1, #0x1        ; =1
0xfffffff0270e48a4: b        0xfffffff0270e4798 <__start+0x44410>  ; target=0xfffffff0270e4798
0xfffffff0270e48a8: ldrb     w11, [x12, #0x8]
0xfffffff0270e48ac: tbnz     w11, #0x1, 0xfffffff0270e4798 <__start+0x44410>  ; target=0x1
0xfffffff0270e48b0: mov      x22, x0
0xfffffff0270e48b4: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e48b8: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e48bc: cmp      w10, #0x4
0xfffffff0270e48c0: b.hi     0xfffffff0270e49dc <__start+0x44654>  ; target=0xfffffff0270e49dc
0xfffffff0270e48c4: ldr      x21, [x8, w10, uxtw #3]
0xfffffff0270e48c8: cmp      w9, #0x4
0xfffffff0270e48cc: b.hi     0xfffffff0270e49ec <__start+0x44664>  ; target=0xfffffff0270e49ec
0xfffffff0270e48d0: ubfx     x9, x22, #48, #3
0xfffffff0270e48d4: ldr      x23, [x8, x9, lsl #3]
0xfffffff0270e48d8: and      w0, w20, #0xff
0xfffffff0270e48dc: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e48e0: mov      x19, x0
0xfffffff0270e48e4: and      w0, w20, #0xff
0xfffffff0270e48e8: and      w1, w22, #0xff
0xfffffff0270e48ec: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e48f0: stp      x19, x0, [sp, #0x28]
0xfffffff0270e48f4: stp      x21, x23, [sp, #0x18]
0xfffffff0270e48f8: mov      w8, #0x709      ; =1801
0xfffffff0270e48fc: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4900: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e4904: stp      x9, x8, [sp, #0x8]
0xfffffff0270e4908: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e490c: add      x8, x8, #0xd5b  ; -> 0xfffffff027014d5b STR='sptm_dispatch'
0xfffffff0270e4910: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4914: add      x2, x2, #0xca7  ; -> 0xfffffff027014ca7
0xfffffff0270e4918: str      x8, [sp]
0xfffffff0270e491c: mov      w0, #0x70       ; =112
0xfffffff0270e4920: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e4924: adrp     x21, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4928: add      x21, x21, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e492c: cmp      w9, #0x4
0xfffffff0270e4930: b.ls     0xfffffff0270e47d4 <__start+0x4444c>  ; target=0xfffffff0270e47d4
0xfffffff0270e4934: mov      x23, x0
0xfffffff0270e4938: adrp     x22, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e493c: add      x22, x22, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4940: b        0xfffffff0270e47e8 <__start+0x44460>  ; target=0xfffffff0270e47e8
0xfffffff0270e4944: mov      x21, x0
0xfffffff0270e4948: cmp      w10, #0x4
0xfffffff0270e494c: b.hi     0xfffffff0270e49c0 <__start+0x44638>  ; target=0xfffffff0270e49c0
0xfffffff0270e4950: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4954: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4958: ldr      x22, [x8, w10, uxtw #3]
0xfffffff0270e495c: cmp      w9, #0x4
0xfffffff0270e4960: b.hi     0xfffffff0270e49d0 <__start+0x44648>  ; target=0xfffffff0270e49d0
0xfffffff0270e4964: ubfx     x8, x21, #48, #3
0xfffffff0270e4968: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e496c: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4970: ldr      x23, [x9, x8, lsl #3]
0xfffffff0270e4974: and      w0, w20, #0xff
0xfffffff0270e4978: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e497c: mov      x19, x0
0xfffffff0270e4980: and      w0, w20, #0xff
0xfffffff0270e4984: and      w1, w21, #0xff
0xfffffff0270e4988: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e498c: stp      x19, x0, [sp, #0x28]
0xfffffff0270e4990: stp      x22, x23, [sp, #0x18]
0xfffffff0270e4994: mov      w8, #0x6f4      ; =1780
0xfffffff0270e4998: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e499c: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e49a0: stp      x9, x8, [sp, #0x8]
0xfffffff0270e49a4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e49a8: add      x8, x8, #0xd5b  ; -> 0xfffffff027014d5b STR='sptm_dispatch'
0xfffffff0270e49ac: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e49b0: add      x2, x2, #0xca7  ; -> 0xfffffff027014ca7
0xfffffff0270e49b4: str      x8, [sp]
0xfffffff0270e49b8: mov      w0, #0x62       ; =98
0xfffffff0270e49bc: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e49c0: adrp     x22, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e49c4: add      x22, x22, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e49c8: cmp      w9, #0x4
0xfffffff0270e49cc: b.ls     0xfffffff0270e4964 <__start+0x445dc>  ; target=0xfffffff0270e4964
0xfffffff0270e49d0: adrp     x23, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e49d4: add      x23, x23, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e49d8: b        0xfffffff0270e4974 <__start+0x445ec>  ; target=0xfffffff0270e4974
0xfffffff0270e49dc: adrp     x21, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e49e0: add      x21, x21, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e49e4: cmp      w9, #0x4
0xfffffff0270e49e8: b.ls     0xfffffff0270e48d0 <__start+0x44548>  ; target=0xfffffff0270e48d0
0xfffffff0270e49ec: adrp     x23, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e49f0: add      x23, x23, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e49f4: b        0xfffffff0270e48d8 <__start+0x44550>  ; target=0xfffffff0270e48d8
0xfffffff0270e49f8: pacibsp  
0xfffffff0270e49fc: sub      sp, sp, #0x80
0xfffffff0270e4a00: stp      x24, x23, [sp, #0x40]
0xfffffff0270e4a04: stp      x22, x21, [sp, #0x50]
0xfffffff0270e4a08: stp      x20, x19, [sp, #0x60]
0xfffffff0270e4a0c: stp      x29, x30, [sp, #0x70]
0xfffffff0270e4a10: add      x29, sp, #0x70
0xfffffff0270e4a14: ubfx     x21, x0, #48, #8
0xfffffff0270e4a18: cbnz     w21, 0xfffffff0270e4a38 <__start+0x446b0>  ; target=0xfffffff0270e4a38
0xfffffff0270e4a1c: tst      x0, #0xff00000000
0xfffffff0270e4a20: b.ne     0xfffffff0270e4b58 <__start+0x447d0>  ; target=0xfffffff0270e4b58
0xfffffff0270e4a24: and      w8, w0, #0xff
0xfffffff0270e4a28: cmp      w8, #0x1b
0xfffffff0270e4a2c: b.ne     0xfffffff0270e4ab8 <__start+0x44730>  ; target=0xfffffff0270e4ab8
0xfffffff0270e4a30: mov      w8, #0xc        ; =12
0xfffffff0270e4a34: b        0xfffffff0270e4ac4 <__start+0x4473c>  ; target=0xfffffff0270e4ac4
0xfffffff0270e4a38: cmp      w21, #0x2
0xfffffff0270e4a3c: b.eq     0xfffffff0270e4b60 <__start+0x447d8>  ; target=0xfffffff0270e4b60
0xfffffff0270e4a40: cmp      w21, #0x3
0xfffffff0270e4a44: b.eq     0xfffffff0270e4b68 <__start+0x447e0>  ; target=0xfffffff0270e4b68
0xfffffff0270e4a48: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e4a4c: ldrb     w8, [x8, #0xb00]
0xfffffff0270e4a50: cmp      x8, #0x4
0xfffffff0270e4a54: b.hi     0xfffffff0270e4b40 <__start+0x447b8>  ; target=0xfffffff0270e4b40
0xfffffff0270e4a58: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4a5c: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4a60: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e4a64: ubfx     x19, x0, #32, #8
0xfffffff0270e4a68: mov      x23, x0
0xfffffff0270e4a6c: mov      x0, x19
0xfffffff0270e4a70: bl       0xfffffff0270e3d60 <__start+0x439d8>  ; target=0xfffffff0270e3d60
0xfffffff0270e4a74: mov      x20, x0
0xfffffff0270e4a78: and      w1, w23, #0xff
0xfffffff0270e4a7c: mov      x0, x19
0xfffffff0270e4a80: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e4a84: stp      x20, x0, [sp, #0x28]
0xfffffff0270e4a88: stp      x22, x21, [sp, #0x18]
0xfffffff0270e4a8c: mov      w8, #0x6a3      ; =1699
0xfffffff0270e4a90: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4a94: add      x9, x9, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e4a98: stp      x9, x8, [sp, #0x8]
0xfffffff0270e4a9c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4aa0: add      x8, x8, #0xcee  ; -> 0xfffffff027014cee STR='dispatch_cmd_call_from_xnu_handler'
0xfffffff0270e4aa4: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4aa8: add      x2, x2, #0xd11  ; -> 0xfffffff027014d11
0xfffffff0270e4aac: str      x8, [sp]
0xfffffff0270e4ab0: mov      w0, #0x2c       ; =44
0xfffffff0270e4ab4: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e4ab8: cmp      w8, #0x1c
0xfffffff0270e4abc: b.ne     0xfffffff0270e4b70 <__start+0x447e8>  ; target=0xfffffff0270e4b70
0xfffffff0270e4ac0: mov      w8, #0xd        ; =13
0xfffffff0270e4ac4: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e4ac8: ldrb     w9, [x9, #0xfa8]  ; [...] -> 0xfffffff027091fa8
0xfffffff0270e4acc: tbnz     w9, #0x0, 0xfffffff0270e4b80 <__start+0x447f8>  ; target=0x0
0xfffffff0270e4ad0: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e4ad4: ldrb     w8, [x8, #0xb00]
0xfffffff0270e4ad8: cmp      x8, #0x4
0xfffffff0270e4adc: b.hi     0xfffffff0270e4b4c <__start+0x447c4>  ; target=0xfffffff0270e4b4c
0xfffffff0270e4ae0: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4ae4: add      x9, x9, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4ae8: ldr      x19, [x9, x8, lsl #3]
0xfffffff0270e4aec: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e4af0: add      x8, x8, #0x588  ; -> 0xfffffff02701f588
0xfffffff0270e4af4: ldr      x20, [x8, x21, lsl #3]
0xfffffff0270e4af8: and      w1, w0, #0xff
0xfffffff0270e4afc: mov      w0, #0x0        ; =0
0xfffffff0270e4b00: bl       0xfffffff0270e3f34 <__start+0x43bac>  ; target=0xfffffff0270e3f34
0xfffffff0270e4b04: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4b08: add      x8, x8, #0x38c  ; -> 0xfffffff02701538c STR='SPTM_DISPATCH_TABLE_XNU_BOOTSTRAP'
0xfffffff0270e4b0c: stp      x8, x0, [sp, #0x28]
0xfffffff0270e4b10: stp      x19, x20, [sp, #0x18]
0xfffffff0270e4b14: mov      w8, #0x68e      ; =1678
0xfffffff0270e4b18: str      x8, [sp, #0x10]
0xfffffff0270e4b1c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4b20: add      x8, x8, #0x8ef  ; -> 0xfffffff0270148ef STR='dispatch.c'
0xfffffff0270e4b24: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4b28: add      x9, x9, #0xcee  ; -> 0xfffffff027014cee STR='dispatch_cmd_call_from_xnu_handler'
0xfffffff0270e4b2c: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e4b30: add      x2, x2, #0xca7  ; -> 0xfffffff027014ca7
0xfffffff0270e4b34: stp      x9, x8, [sp]
0xfffffff0270e4b38: mov      w0, #0x61       ; =97
0xfffffff0270e4b3c: bl       0xfffffff0270f59ac <__start+0x55624>  ; target=0xfffffff0270f59ac
0xfffffff0270e4b40: adrp     x22, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4b44: add      x22, x22, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4b48: b        0xfffffff0270e4a64 <__start+0x446dc>  ; target=0xfffffff0270e4a64
0xfffffff0270e4b4c: adrp     x19, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e4b50: add      x19, x19, #0x325  ; -> 0xfffffff027015325 STR='INVALID_DOMAIN_ID'
0xfffffff0270e4b54: b        0xfffffff0270e4aec <__start+0x44764>  ; target=0xfffffff0270e4aec
0xfffffff0270e4b58: mov      w8, #0x2        ; =2
0xfffffff0270e4b5c: b        0xfffffff0270e4b80 <__start+0x447f8>  ; target=0xfffffff0270e4b80
0xfffffff0270e4b60: mov      w8, #0x3        ; =3
0xfffffff0270e4b64: b        0xfffffff0270e4b80 <__start+0x447f8>  ; target=0xfffffff0270e4b80
0xfffffff0270e4b68: mov      w8, #0x4        ; =4
0xfffffff0270e4b6c: b        0xfffffff0270e4b80 <__start+0x447f8>  ; target=0xfffffff0270e4b80
0xfffffff0270e4b70: mov      w9, #0x2        ; =2
0xfffffff0270e4b74: mov      w10, #0xe       ; =14
0xfffffff0270e4b78: cmp      w8, #0x1e
0xfffffff0270e4b7c: csel     w8, w10, w9, eq
0xfffffff0270e4b80: mov      x9, x0
0xfffffff0270e4b84: mov      x0, x8
0xfffffff0270e4b88: mov      x1, x9
0xfffffff0270e4b8c: adr      x30, 0xfffffff0270e4b94 <__start+0x4480c>
0xfffffff0270e4b90: b        0xfffffff0270e3f90 <__start+0x43c08>  ; target=0xfffffff0270e3f90
0xfffffff0270e4b94: brk      #0x1
0xfffffff0270e4b98: bti      c
0xfffffff0270e4b9c: mov      x8, x1
0xfffffff0270e4ba0: mrs      x9, S3_6_C15_C8_0
0xfffffff0270e4ba4: cbnz     x9, 0xfffffff0270e4bb0 <__start+0x44828>  ; target=0xfffffff0270e4bb0
0xfffffff0270e4ba8: mrs      x9, TPIDR_EL2
0xfffffff0270e4bac: b        0xfffffff0270e4bb4 <__start+0x4482c>  ; target=0xfffffff0270e4bb4
0xfffffff0270e4bb0: mrs      x9, S3_6_C15_C11_1
0xfffffff0270e4bb4: mov      w10, #0x1120    ; =4384
0xfffffff0270e4bb8: add      x9, x9, x10
0xfffffff0270e4bbc: strb     w0, [x9]
0xfffffff0270e4bc0: mov      x0, #0x6        ; =6
0xfffffff0270e4bc4: mov      x1, x8
0xfffffff0270e4bc8: adr      x30, 0xfffffff0270e4bd0 <__start+0x44848>
0xfffffff0270e4bcc: b        0xfffffff0270e3f90 <__start+0x43c08>  ; target=0xfffffff0270e3f90
0xfffffff0270e4bd0: brk      #0x1
0xfffffff0270e4bd4: bti      c
0xfffffff0270e4bd8: mov      x8, x0
0xfffffff0270e4bdc: adrp     x9, 0xfffffff027106000  ; page 0xfffffff027106000
0xfffffff0270e4be0: add      x9, x9, #0x1c0  ; -> 0xfffffff0271061c0
0xfffffff0270e4be4: ldapr    x9, [x9]
0xfffffff0270e4be8: adrp     x0, 0xfffffff027016000  ; page 0xfffffff027016000
0xfffffff0270e4bec: add      x0, x0, #0x5a  ; -> 0xfffffff02701605a STR='DISPATCH_ID_SPTM_CORE'
0xfffffff0270e4bf0: cbz      x8, 0xfffffff0270e4c18 <__start+0x44890>  ; target=0xfffffff0270e4c18
0xfffffff0270e4bf4: tbz      w9, #0x12, 0xfffffff0270e4c18 <__start+0x44890>  ; target=0x12
0xfffffff0270e4bf8: sub      w8, w8, #0x1
0xfffffff0270e4bfc: and      w9, w8, #0xff
0xfffffff0270e4c00: cmp      w9, #0x8
0xfffffff0270e4c04: b.hi     0xfffffff0270e4c1c <__start+0x44894>  ; target=0xfffffff0270e4c1c
0xfffffff0270e4c08: and      x8, x8, #0xff
0xfffffff0270e4c0c: adrp     x9, 0xfffffff027023000  ; page 0xfffffff027023000
0xfffffff0270e4c10: add      x9, x9, #0xac8  ; -> 0xfffffff027023ac8
0xfffffff0270e4c14: ldr      x0, [x9, x8, lsl #3]
0xfffffff0270e4c18: ret        ; RET
0xfffffff0270e4c1c: adrp     x0, 0xfffffff027016000  ; page 0xfffffff027016000
