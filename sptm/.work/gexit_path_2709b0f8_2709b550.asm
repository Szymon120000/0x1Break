0xfffffff02709b0f8: bti      c
0xfffffff02709b0fc: adrp     x8, 0xfffffff0270f9000  ; page 0xfffffff0270f9000
0xfffffff02709b100: add      x8, x8, #0x28  ; -> 0xfffffff0270f9028
0xfffffff02709b104: ldr      x8, [x8]
0xfffffff02709b108: cbz      x8, 0xfffffff02709b154 <__text+0x3154>  ; target=0xfffffff02709b154
0xfffffff02709b10c: mov      x9, #0x1        ; =1
0xfffffff02709b110: str      x9, [x8, #0x10]
0xfffffff02709b114: str      x0, [x8, #0x38]
0xfffffff02709b118: str      x2, [x8, #0x40]
0xfffffff02709b11c: cbnz     x1, 0xfffffff02709b154 <__text+0x3154>  ; target=0xfffffff02709b154
0xfffffff02709b120: mov      x10, sp
0xfffffff02709b124: adrp     x9, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b128: add      x9, x9, #0x808  ; -> 0xfffffff027111808
0xfffffff02709b12c: ldr      x9, [x9]
0xfffffff02709b130: cbz      x9, 0xfffffff02709b14c <__text+0x314c>  ; target=0xfffffff02709b14c
0xfffffff02709b134: mov      sp, x9
0xfffffff02709b138: stp      x0, x10, [sp, #-0x10]!
0xfffffff02709b13c: stp      x8, x30, [sp, #-0x10]!
0xfffffff02709b140: bl       0xfffffff0270d44a8 <__start+0x34120>  ; target=0xfffffff0270d44a8
0xfffffff02709b144: ldp      x8, x30, [sp], #0x10
0xfffffff02709b148: str      x0, [x8, #0x38]
0xfffffff02709b14c: ldp      x0, x10, [sp]
0xfffffff02709b150: mov      sp, x10
0xfffffff02709b154: mrs      x8, SPSel
0xfffffff02709b158: cmp      x8, #0x1
0xfffffff02709b15c: b.eq     0xfffffff02709b364 <__text+0x3364>  ; target=0xfffffff02709b364
0xfffffff02709b160: msr      DAIFSet, #0xf
0xfffffff02709b164: msr      SPSel, #0x1
0xfffffff02709b168: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b16c: add      x8, x8, #0xb00
0xfffffff02709b170: ldr      x9, [x8, #0x20]
0xfffffff02709b174: mov      sp, x9
0xfffffff02709b178: xpaci    x30
0xfffffff02709b17c: adrp     x9, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b180: ldrh     w9, [x9, #0xc]  ; [...] -> 0xfffffff02710000c
0xfffffff02709b184: tbz      w9, #0xf, 0xfffffff02709b190 <__text+0x3190>  ; target=0xf
0xfffffff02709b188: add      x9, x8, #0x5f0
0xfffffff02709b18c: b        0xfffffff02709b198 <__text+0x3198>  ; target=0xfffffff02709b198
0xfffffff02709b190: adrp     x9, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b194: add      x9, x9, #0x818  ; -> 0xfffffff027111818
0xfffffff02709b198: stp      x29, x30, [x9]
0xfffffff02709b19c: mrs      x10, SP_EL0
0xfffffff02709b1a0: sub      x11, x30, #0x4
0xfffffff02709b1a4: stp      x10, x11, [x9, #0x10]
0xfffffff02709b1a8: strb     w3, [x9, #0x28]  ; [...] -> 0xfffffff027111840
0xfffffff02709b1ac: mov      x1, x9
0xfffffff02709b1b0: str      x0, [x9, #0x20]  ; [...] -> 0xfffffff027111838
0xfffffff02709b1b4: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709b1b8: mov      x29, sp
0xfffffff02709b1bc: mov      w8, #0x8000     ; =32768
0xfffffff02709b1c0: mrs      x9, S3_6_C15_C11_1
0xfffffff02709b1c4: ldrh     w9, [x9, #0x14b8]
0xfffffff02709b1c8: adrp     x10, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b1cc: add      x10, x10, #0xc  ; -> 0xfffffff02710000c
0xfffffff02709b1d0: cash     w8, w9, [x10]
0xfffffff02709b1d4: cmp      w8, w9
0xfffffff02709b1d8: b.eq     0xfffffff02709b1f0 <__text+0x31f0>  ; target=0xfffffff02709b1f0
0xfffffff02709b1dc: mov      x10, #0x8000    ; =32768
0xfffffff02709b1e0: cmp      x8, x10
0xfffffff02709b1e4: b.eq     0xfffffff02709b1f0 <__text+0x31f0>  ; target=0xfffffff02709b1f0
0xfffffff02709b1e8: mov      x10, #0x1       ; =1
0xfffffff02709b1ec: b        0xfffffff02709b1f8 <__text+0x31f8>  ; target=0xfffffff02709b1f8
0xfffffff02709b1f0: mov      x10, #0x0       ; =0
0xfffffff02709b1f4: dmb      ish
0xfffffff02709b1f8: adrp     x8, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b1fc: ldrb     w9, [x8, #0xe]  ; [...] -> 0xfffffff02710000e
0xfffffff02709b200: cmp      w9, #0xff
0xfffffff02709b204: b.ne     0xfffffff02709b20c <__text+0x320c>  ; target=0xfffffff02709b20c
0xfffffff02709b208: strb     w3, [x8, #0xe]  ; [...] -> 0xfffffff02710000e
0xfffffff02709b20c: mov      x0, #0x9        ; =9
0xfffffff02709b210: cmp      x10, #0x0
0xfffffff02709b214: b.eq     0xfffffff02709b21c <__text+0x321c>  ; target=0xfffffff02709b21c
0xfffffff02709b218: mov      x0, #0xb        ; =11
0xfffffff02709b21c: adr      x30, 0xfffffff02709b224 <__text+0x3224>
0xfffffff02709b220: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709b224: mov      x0, #0xdead     ; =57005
0xfffffff02709b228: wfe      
0xfffffff02709b22c: b        0xfffffff02709b228 <__text+0x3228>  ; target=0xfffffff02709b228
0xfffffff02709b230: bti      j
0xfffffff02709b234: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b238: add      x8, x8, #0xb00
0xfffffff02709b23c: add      x10, x8, #0x628
0xfffffff02709b240: ldr      x9, [x10]
0xfffffff02709b244: msr      S3_6_C15_C1_5, x9
0xfffffff02709b248: ldr      x9, [x10, #0x8]
0xfffffff02709b24c: msr      MDSCR_EL1, x9
0xfffffff02709b250: ldr      x9, [x10, #0x10]
0xfffffff02709b254: msr      S3_1_C15_C1_5, x9
0xfffffff02709b258: ldr      x9, [x10, #0x18]
0xfffffff02709b25c: msr      S3_4_C15_C0_4, x9
0xfffffff02709b260: ldr      x9, [x10, #0x20]
0xfffffff02709b264: msr      SCTLR_EL1, x9
0xfffffff02709b268: ldr      x9, [x10, #0x28]
0xfffffff02709b26c: msr      TCR_EL1, x9
0xfffffff02709b270: ldr      x9, [x10, #0x30]
0xfffffff02709b274: msr      S3_6_C15_C0_5, x9
0xfffffff02709b278: ldr      x9, [x10, #0x38]
0xfffffff02709b27c: msr      S3_4_C15_C15_4, x9
0xfffffff02709b280: strb     wzr, [x8, #0x7c8]
0xfffffff02709b284: b        0xfffffff02709b330 <__text+0x3330>  ; target=0xfffffff02709b330
0xfffffff02709b288: bti      j
0xfffffff02709b28c: mrs      x19, S3_6_C15_C11_1
0xfffffff02709b290: add      x19, x19, #0xb00
0xfffffff02709b294: mov      x20, x0
0xfffffff02709b298: mov      x0, x19
0xfffffff02709b29c: bl       0xfffffff0270e3ff0 <__start+0x43c68>  ; target=0xfffffff0270e3ff0
0xfffffff02709b2a0: mov      x0, x20
0xfffffff02709b2a4: isb      
0xfffffff02709b2a8: b        0xfffffff02709b330 <__text+0x3330>  ; target=0xfffffff02709b330
0xfffffff02709b2ac: bti      j
0xfffffff02709b2b0: mov      x21, x0
0xfffffff02709b2b4: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b2b8: add      x8, x8, #0xb00
0xfffffff02709b2bc: add      x9, x8, #0x5f0
0xfffffff02709b2c0: ldr      x1, [x9, #0x20]
0xfffffff02709b2c4: ldr      x9, [x8, #0x20]
0xfffffff02709b2c8: mov      sp, x9
0xfffffff02709b2cc: mov      x10, #0x0       ; =0
0xfffffff02709b2d0: cmp      x10, #0x2
0xfffffff02709b2d4: b.hi     0xfffffff02709b2d4 <__text+0x32d4>  ; target=0xfffffff02709b2d4
0xfffffff02709b2d8: b.eq     0xfffffff02709b2ec <__text+0x32ec>  ; target=0xfffffff02709b2ec
0xfffffff02709b2dc: cmp      x10, #0x1
0xfffffff02709b2e0: b.eq     0xfffffff02709b2f4 <__text+0x32f4>  ; target=0xfffffff02709b2f4
0xfffffff02709b2e4: add      x9, x8, #0x80
0xfffffff02709b2e8: b        0xfffffff02709b2f8 <__text+0x32f8>  ; target=0xfffffff02709b2f8
0xfffffff02709b2ec: add      x9, x8, #0x200
0xfffffff02709b2f0: b        0xfffffff02709b2f8 <__text+0x32f8>  ; target=0xfffffff02709b2f8
0xfffffff02709b2f4: add      x9, x8, #0x140
0xfffffff02709b2f8: ldp      x29, x30, [x9, #0x90]
0xfffffff02709b2fc: stp      x29, x30, [x21]
0xfffffff02709b300: ldr      x10, [x9, #0xa0]
0xfffffff02709b304: add      x11, x30, #0x4
0xfffffff02709b308: stp      x10, x11, [x21, #0x10]
0xfffffff02709b30c: b        0xfffffff02709b4d4 <__text+0x34d4>  ; target=0xfffffff02709b4d4
0xfffffff02709b310: bti      j
0xfffffff02709b314: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b318: add      x8, x8, #0xb00
0xfffffff02709b31c: add      x9, x8, #0x5f0
0xfffffff02709b320: adrp     x10, 0xfffffff027004000  ; page 0xfffffff027004000
0xfffffff02709b324: add      x10, x10, #0x9f2  ; -> 0xfffffff0270049f2 STR='[SK HIB PANIC] SK panic during SPTM hibernation hook'
0xfffffff02709b328: str      x10, [x9, #0x20]
0xfffffff02709b32c: b        0xfffffff02709b2ac <__text+0x32ac>  ; target=0xfffffff02709b2ac
0xfffffff02709b330: bti      j
0xfffffff02709b334: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b338: add      x8, x8, #0xb00
0xfffffff02709b33c: ldr      x9, [x8, #0x20]
0xfffffff02709b340: mov      sp, x9
0xfffffff02709b344: ldp      x29, x30, [x0]
0xfffffff02709b348: ldr      x1, [x0, #0x20]
0xfffffff02709b34c: adrp     x9, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b350: add      x9, x9, #0x800  ; -> 0xfffffff027111800
0xfffffff02709b354: ldr      x9, [x9]
0xfffffff02709b358: str      x9, [x8, #0x18]
0xfffffff02709b35c: mov      x21, x0
0xfffffff02709b360: b        0xfffffff02709b4d4 <__text+0x34d4>  ; target=0xfffffff02709b4d4
0xfffffff02709b364: mov      x12, sp
0xfffffff02709b368: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b36c: add      x8, x8, #0xb00
0xfffffff02709b370: ldrb     w9, [x8, #0x7c9]
0xfffffff02709b374: cbz      w9, 0xfffffff02709b3ac <__text+0x33ac>  ; target=0xfffffff02709b3ac
0xfffffff02709b378: mov      x19, x0
0xfffffff02709b37c: mov      x20, x8
0xfffffff02709b380: mov      x21, x12
0xfffffff02709b384: mov      x22, x29
0xfffffff02709b388: mov      x23, x30
0xfffffff02709b38c: mov      x0, x8
0xfffffff02709b390: bl       0xfffffff0270e3ff0 <__start+0x43c68>  ; target=0xfffffff0270e3ff0
0xfffffff02709b394: isb      
0xfffffff02709b398: mov      x0, x19
0xfffffff02709b39c: mov      x8, x20
0xfffffff02709b3a0: mov      x12, x21
0xfffffff02709b3a4: mov      x29, x22
0xfffffff02709b3a8: mov      x30, x23
0xfffffff02709b3ac: ldrb     w9, [x8, #0x7c8]
0xfffffff02709b3b0: cbz      w9, 0xfffffff02709b400 <__text+0x3400>  ; target=0xfffffff02709b400
0xfffffff02709b3b4: add      x10, x8, #0x628
0xfffffff02709b3b8: ldr      x9, [x10]
0xfffffff02709b3bc: msr      S3_6_C15_C1_5, x9
0xfffffff02709b3c0: ldr      x9, [x10, #0x8]
0xfffffff02709b3c4: msr      MDSCR_EL1, x9
0xfffffff02709b3c8: ldr      x9, [x10, #0x10]
0xfffffff02709b3cc: msr      S3_1_C15_C1_5, x9
0xfffffff02709b3d0: ldr      x9, [x10, #0x18]
0xfffffff02709b3d4: msr      S3_4_C15_C0_4, x9
0xfffffff02709b3d8: ldr      x9, [x10, #0x20]
0xfffffff02709b3dc: msr      SCTLR_EL1, x9
0xfffffff02709b3e0: ldr      x9, [x10, #0x28]
0xfffffff02709b3e4: msr      TCR_EL1, x9
0xfffffff02709b3e8: ldr      x9, [x10, #0x30]
0xfffffff02709b3ec: msr      S3_6_C15_C0_5, x9
0xfffffff02709b3f0: ldr      x9, [x10, #0x38]
0xfffffff02709b3f4: msr      S3_4_C15_C15_4, x9
0xfffffff02709b3f8: strb     wzr, [x8, #0x7c8]
0xfffffff02709b3fc: isb      
0xfffffff02709b400: ldr      x9, [x8, #0x20]
0xfffffff02709b404: mov      sp, x9
0xfffffff02709b408: mov      w9, #0x5        ; =5
0xfffffff02709b40c: strb     w9, [x8]
0xfffffff02709b410: mov      w13, w9
0xfffffff02709b414: mov      w9, #0x8000     ; =32768
0xfffffff02709b418: mrs      x10, S3_6_C15_C11_1
0xfffffff02709b41c: ldrh     w10, [x10, #0x14b8]
0xfffffff02709b420: adrp     x11, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b424: add      x11, x11, #0xc  ; -> 0xfffffff02710000c
0xfffffff02709b428: cash     w9, w10, [x11]
0xfffffff02709b42c: cmp      w9, w10
0xfffffff02709b430: b.eq     0xfffffff02709b448 <__text+0x3448>  ; target=0xfffffff02709b448
0xfffffff02709b434: mov      x11, #0x8000    ; =32768
0xfffffff02709b438: cmp      x9, x11
0xfffffff02709b43c: b.eq     0xfffffff02709b448 <__text+0x3448>  ; target=0xfffffff02709b448
0xfffffff02709b440: mov      x11, #0x1       ; =1
0xfffffff02709b444: b        0xfffffff02709b450 <__text+0x3450>  ; target=0xfffffff02709b450
0xfffffff02709b448: mov      x11, #0x0       ; =0
0xfffffff02709b44c: dmb      ish
0xfffffff02709b450: adrp     x9, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b454: ldrb     w10, [x9, #0xe]  ; [...] -> 0xfffffff02710000e
0xfffffff02709b458: cmp      w10, #0xff
0xfffffff02709b45c: b.ne     0xfffffff02709b464 <__text+0x3464>  ; target=0xfffffff02709b464
0xfffffff02709b460: strb     w13, [x9, #0xe]  ; [...] -> 0xfffffff02710000e
0xfffffff02709b464: cmp      x11, #0x0
0xfffffff02709b468: b.eq     0xfffffff02709b478 <__text+0x3478>  ; target=0xfffffff02709b478
0xfffffff02709b46c: mov      x9, #0x15       ; =21
0xfffffff02709b470: str      x9, [x8, #0x30]
0xfffffff02709b474: b        0xfffffff02709b5e8 <__text+0x35e8>  ; target=0xfffffff02709b5e8
0xfffffff02709b478: mov      x9, #0x13       ; =19
0xfffffff02709b47c: str      x9, [x8, #0x30]
0xfffffff02709b480: adrp     x9, 0xfffffff027100000  ; page 0xfffffff027100000
0xfffffff02709b484: ldrh     w9, [x9, #0xc]  ; [...] -> 0xfffffff02710000c
0xfffffff02709b488: tbz      w9, #0xf, 0xfffffff02709b494 <__text+0x3494>  ; target=0xf
0xfffffff02709b48c: add      x9, x8, #0x5f0
0xfffffff02709b490: b        0xfffffff02709b49c <__text+0x349c>  ; target=0xfffffff02709b49c
0xfffffff02709b494: adrp     x9, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b498: add      x9, x9, #0x818  ; -> 0xfffffff027111818
0xfffffff02709b49c: stp      x29, x30, [x9]
0xfffffff02709b4a0: mov      x10, x12
0xfffffff02709b4a4: sub      x11, x30, #0x4
0xfffffff02709b4a8: stp      x10, x11, [x9, #0x10]
0xfffffff02709b4ac: strb     w13, [x9, #0x28]  ; [...] -> 0xfffffff027111840
0xfffffff02709b4b0: mov      x21, x9
0xfffffff02709b4b4: adrp     x9, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b4b8: add      x9, x9, #0x808  ; -> 0xfffffff027111808
0xfffffff02709b4bc: ldr      x9, [x9]
0xfffffff02709b4c0: str      x9, [x8, #0x20]
0xfffffff02709b4c4: ldr      x9, [x8, #0x20]
0xfffffff02709b4c8: mov      sp, x9
0xfffffff02709b4cc: mov      x1, x0
0xfffffff02709b4d0: b        0xfffffff02709b4d4 <__text+0x34d4>  ; target=0xfffffff02709b4d4
0xfffffff02709b4d4: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b4d8: add      x8, x8, #0xb00
0xfffffff02709b4dc: mov      x10, #0x0       ; =0
0xfffffff02709b4e0: cmp      x10, #0x2
0xfffffff02709b4e4: b.hi     0xfffffff02709b4e4 <__text+0x34e4>  ; target=0xfffffff02709b4e4
0xfffffff02709b4e8: b.eq     0xfffffff02709b4fc <__text+0x34fc>  ; target=0xfffffff02709b4fc
0xfffffff02709b4ec: cmp      x10, #0x1
0xfffffff02709b4f0: b.eq     0xfffffff02709b504 <__text+0x3504>  ; target=0xfffffff02709b504
0xfffffff02709b4f4: add      x9, x8, #0x80
0xfffffff02709b4f8: b        0xfffffff02709b508 <__text+0x3508>  ; target=0xfffffff02709b508
0xfffffff02709b4fc: add      x9, x8, #0x200
0xfffffff02709b500: b        0xfffffff02709b508 <__text+0x3508>  ; target=0xfffffff02709b508
0xfffffff02709b504: add      x9, x8, #0x140
0xfffffff02709b508: ldr      x10, [x9, #0xb0]
0xfffffff02709b50c: msr      S3_6_C15_C10_3, x10
0xfffffff02709b510: ldr      x10, [x9, #0xa0]
0xfffffff02709b514: msr      SP_EL0, x10
0xfffffff02709b518: mrs      x10, HCR_EL2
0xfffffff02709b51c: orr      x10, x10, #0x8000000
0xfffffff02709b520: msr      HCR_EL2, x10
0xfffffff02709b524: adrp     x9, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709b528: ldr      x9, [x9, #0x4c0]  ; [...] -> 0xfffffff0270904c0
0xfffffff02709b52c: msr      S3_6_C15_C10_6, x9
0xfffffff02709b530: mov      x0, #0x4        ; =4
0xfffffff02709b534: str      xzr, [x8, #0x38]
0xfffffff02709b538: adrp     x2, 0xfffffff027111000  ; page 0xfffffff027111000
0xfffffff02709b53c: ldrb     w2, [x2, #0x810]  ; [...] -> 0xfffffff027111810
0xfffffff02709b540: mrs      x9, S3_6_C15_C10_4
0xfffffff02709b544: and      x9, x9, #0xfffffffffffffffe
0xfffffff02709b548: msr      S3_6_C15_C10_4, x9
0xfffffff02709b54c: <unknown> 
