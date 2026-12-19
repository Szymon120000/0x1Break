0xfffffff02709a038: bti      j
0xfffffff02709a03c: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a040: add      x8, x8, #0xb00
0xfffffff02709a044: mov      x16, x0
0xfffffff02709a048: msr      S3_6_C15_C10_6, x1
0xfffffff02709a04c: add      x9, x8, #0x40
0xfffffff02709a050: ldp      x0, x1, [x9]
0xfffffff02709a054: ldp      x2, x3, [x9, #0x10]
0xfffffff02709a058: ldp      x4, x5, [x9, #0x20]
0xfffffff02709a05c: ldp      x6, x7, [x9, #0x30]
0xfffffff02709a060: ldr      x10, [x8, #0x38]
0xfffffff02709a064: sub      x10, x10, #0x1
0xfffffff02709a068: cmp      x10, #0x2
0xfffffff02709a06c: b.hi     0xfffffff02709a06c <__text+0x206c>  ; target=0xfffffff02709a06c
0xfffffff02709a070: cmp      x10, #0x2
0xfffffff02709a074: b.hi     0xfffffff02709a074 <__text+0x2074>  ; target=0xfffffff02709a074
0xfffffff02709a078: b.eq     0xfffffff02709a08c <__text+0x208c>  ; target=0xfffffff02709a08c
0xfffffff02709a07c: cmp      x10, #0x1
0xfffffff02709a080: b.eq     0xfffffff02709a094 <__text+0x2094>  ; target=0xfffffff02709a094
0xfffffff02709a084: add      x9, x8, #0x80
0xfffffff02709a088: b        0xfffffff02709a098 <__text+0x2098>  ; target=0xfffffff02709a098
0xfffffff02709a08c: add      x9, x8, #0x200
0xfffffff02709a090: b        0xfffffff02709a098 <__text+0x2098>  ; target=0xfffffff02709a098
0xfffffff02709a094: add      x9, x8, #0x140
0xfffffff02709a098: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a09c: xpaci    x30
0xfffffff02709a0a0: ldr      x18, [x9, #0xb0]
0xfffffff02709a0a4: and      x18, x18, #0x1c0
0xfffffff02709a0a8: add      x11, x8, #0x628
0xfffffff02709a0ac: mrs      x10, S3_6_C15_C1_5
0xfffffff02709a0b0: str      x10, [x11]
0xfffffff02709a0b4: movk     x10, #0x0, lsl #48
0xfffffff02709a0b8: movk     x10, #0x8004, lsl #32
0xfffffff02709a0bc: movk     x10, #0xc, lsl #16
0xfffffff02709a0c0: movk     x10, #0x8080
0xfffffff02709a0c4: msr      S3_6_C15_C1_5, x10
0xfffffff02709a0c8: mrs      x10, MDSCR_EL1
0xfffffff02709a0cc: str      x10, [x11, #0x8]
0xfffffff02709a0d0: mov      x10, #0x1000    ; =4096
0xfffffff02709a0d4: msr      MDSCR_EL1, x10
0xfffffff02709a0d8: mrs      x10, S3_1_C15_C1_5
0xfffffff02709a0dc: str      x10, [x11, #0x10]
0xfffffff02709a0e0: mov      x10, #0x1       ; =1
0xfffffff02709a0e4: msr      S3_1_C15_C1_5, x10
0xfffffff02709a0e8: mrs      x10, S3_4_C15_C0_4
0xfffffff02709a0ec: str      x10, [x11, #0x18]
0xfffffff02709a0f0: and      x10, x10, #0xffffffffffffffef
0xfffffff02709a0f4: msr      S3_4_C15_C0_4, x10
0xfffffff02709a0f8: mrs      x10, SCTLR_EL1
0xfffffff02709a0fc: str      x10, [x11, #0x20]
0xfffffff02709a100: orr      x10, x10, #0x80000000
0xfffffff02709a104: orr      x10, x10, #0x40000000
0xfffffff02709a108: orr      x10, x10, #0x8000000
0xfffffff02709a10c: orr      x10, x10, #0x2000
0xfffffff02709a110: msr      SCTLR_EL1, x10
0xfffffff02709a114: mrs      x10, TCR_EL1
0xfffffff02709a118: str      x10, [x11, #0x28]
0xfffffff02709a11c: and      x10, x10, #0xfeffffffffffffff
0xfffffff02709a120: msr      TCR_EL1, x10
0xfffffff02709a124: mrs      x10, S3_6_C15_C0_5
0xfffffff02709a128: str      x10, [x11, #0x30]
0xfffffff02709a12c: mov      x10, #0x0       ; =0
0xfffffff02709a130: msr      S3_6_C15_C0_5, x10
0xfffffff02709a134: mrs      x10, S3_4_C15_C15_4
0xfffffff02709a138: str      x10, [x11, #0x38]
0xfffffff02709a13c: and      x10, x10, #0xfffffffffffffffe
0xfffffff02709a140: msr      S3_4_C15_C15_4, x10
0xfffffff02709a144: mov      w10, #0x1       ; =1
0xfffffff02709a148: strb     w10, [x8, #0x7c8]
0xfffffff02709a14c: ldr      x9, [x8, #0x20]
0xfffffff02709a150: mov      sp, x9
0xfffffff02709a154: movk     x10, #0x0, lsl #48
0xfffffff02709a158: movk     x10, #0x0, lsl #32
0xfffffff02709a15c: movk     x10, #0x0, lsl #16
0xfffffff02709a160: movk     x10, #0x13c0
0xfffffff02709a164: msr      S3_6_C15_C10_3, x10
0xfffffff02709a168: eret     
0xfffffff02709a16c: bti      j
0xfffffff02709a170: mrs      x19, S3_6_C15_C11_1
0xfffffff02709a174: add      x19, x19, #0xb00
0xfffffff02709a178: mov      x20, x0
0xfffffff02709a17c: msr      S3_6_C15_C10_6, x1
0xfffffff02709a180: mov      x29, #0x0       ; =0
0xfffffff02709a184: mov      x30, #0x0       ; =0
0xfffffff02709a188: xpaci    x30
0xfffffff02709a18c: movk     x8, #0x0, lsl #48
0xfffffff02709a190: movk     x8, #0x0, lsl #32
0xfffffff02709a194: movk     x8, #0x0, lsl #16
0xfffffff02709a198: movk     x8, #0x13c5
0xfffffff02709a19c: msr      S3_6_C15_C10_3, x8
0xfffffff02709a1a0: mov      x0, x19
0xfffffff02709a1a4: bl       0xfffffff0270e3d64 <__start+0x439dc>  ; target=0xfffffff0270e3d64
0xfffffff02709a1a8: mov      x16, x20
0xfffffff02709a1ac: add      x8, x19, #0x40
0xfffffff02709a1b0: ldp      x0, x1, [x8]
0xfffffff02709a1b4: ldp      x2, x3, [x8, #0x10]
0xfffffff02709a1b8: ldp      x4, x5, [x8, #0x20]
0xfffffff02709a1bc: ldp      x6, x7, [x8, #0x30]
0xfffffff02709a1c0: ldr      x8, [x19, #0x20]
0xfffffff02709a1c4: mov      sp, x8
0xfffffff02709a1c8: eret     
0xfffffff02709a1cc: bti      j
0xfffffff02709a1d0: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a1d4: add      x8, x8, #0xb00
0xfffffff02709a1d8: ldr      x9, [x8, #0x20]
0xfffffff02709a1dc: mov      sp, x9
0xfffffff02709a1e0: add      x1, x8, #0x2c0
0xfffffff02709a1e4: ldp      x4, x5, [x1, #0x20]
0xfffffff02709a1e8: ldp      x6, x7, [x1, #0x30]
0xfffffff02709a1ec: ldp      x8, x9, [x1, #0x40]
0xfffffff02709a1f0: ldp      x10, x11, [x1, #0x50]
0xfffffff02709a1f4: ldp      x12, x13, [x1, #0x60]
0xfffffff02709a1f8: ldp      x14, x15, [x1, #0x70]
0xfffffff02709a1fc: ldp      x16, x17, [x1, #0x80]
0xfffffff02709a200: ldp      x18, x19, [x1, #0x90]
0xfffffff02709a204: ldp      x20, x21, [x1, #0xa0]
0xfffffff02709a208: ldp      x22, x23, [x1, #0xb0]
0xfffffff02709a20c: ldp      x24, x25, [x1, #0xc0]
0xfffffff02709a210: ldp      x26, x27, [x1, #0xd0]
0xfffffff02709a214: ldp      x28, x29, [x1, #0xe0]
0xfffffff02709a218: ldr      x30, [x1, #0xf0]
0xfffffff02709a21c: ldp      q0, q1, [x1, #0x120]
0xfffffff02709a220: ldp      q2, q3, [x1, #0x140]
0xfffffff02709a224: ldp      q4, q5, [x1, #0x160]
0xfffffff02709a228: ldp      q6, q7, [x1, #0x180]
0xfffffff02709a22c: ldp      q8, q9, [x1, #0x1a0]
0xfffffff02709a230: ldp      q10, q11, [x1, #0x1c0]
0xfffffff02709a234: ldp      q12, q13, [x1, #0x1e0]
0xfffffff02709a238: ldp      q14, q15, [x1, #0x200]
0xfffffff02709a23c: ldp      q16, q17, [x1, #0x220]
0xfffffff02709a240: ldp      q18, q19, [x1, #0x240]
0xfffffff02709a244: ldp      q20, q21, [x1, #0x260]
0xfffffff02709a248: ldp      q22, q23, [x1, #0x280]
0xfffffff02709a24c: ldp      q24, q25, [x1, #0x2a0]
0xfffffff02709a250: ldp      q26, q27, [x1, #0x2c0]
0xfffffff02709a254: ldp      q28, q29, [x1, #0x2e0]
0xfffffff02709a258: ldp      q30, q31, [x1, #0x300]
0xfffffff02709a25c: mov      x18, #-0x8000000000000000 ; =-9223372036854775808
0xfffffff02709a260: mrs      x0, S3_6_C15_C10_3
0xfffffff02709a264: ubfx     x0, x0, #28, #4
0xfffffff02709a268: lsl      x0, x0, #48
0xfffffff02709a26c: orr      x18, x18, x0
0xfffffff02709a270: mrs      x0, S3_6_C15_C10_6
0xfffffff02709a274: ubfx     x0, x0, #0, #48
0xfffffff02709a278: orr      x18, x18, x0
0xfffffff02709a27c: adrp     x0, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709a280: add      x0, x0, #0x4b8  ; -> 0xfffffff0270904b8
0xfffffff02709a284: ldr      x0, [x0]
0xfffffff02709a288: msr      S3_6_C15_C10_6, x0
0xfffffff02709a28c: movk     x0, #0x0, lsl #48
0xfffffff02709a290: movk     x0, #0x0, lsl #32
0xfffffff02709a294: movk     x0, #0x0, lsl #16
0xfffffff02709a298: movk     x0, #0x13c0
0xfffffff02709a29c: msr      S3_6_C15_C10_3, x0
0xfffffff02709a2a0: ldp      x2, x3, [x1, #0x10]
0xfffffff02709a2a4: ldp      x0, x1, [x1]
0xfffffff02709a2a8: eret     
0xfffffff02709a2ac: bti      j
0xfffffff02709a2b0: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a2b4: add      x8, x8, #0xb00
0xfffffff02709a2b8: ldr      x9, [x8, #0x20]
0xfffffff02709a2bc: mov      sp, x9
0xfffffff02709a2c0: ldr      x9, [x8, #0x18]
0xfffffff02709a2c4: msr      SPSel, #0x0
0xfffffff02709a2c8: mov      sp, x9
0xfffffff02709a2cc: ldr      x10, [x8, #0x38]
0xfffffff02709a2d0: sub      x10, x10, #0x1
0xfffffff02709a2d4: cmp      x10, #0x2
0xfffffff02709a2d8: b.hi     0xfffffff02709a2d8 <__text+0x22d8>  ; target=0xfffffff02709a2d8
0xfffffff02709a2dc: cmp      x10, #0x2
0xfffffff02709a2e0: b.hi     0xfffffff02709a2e0 <__text+0x22e0>  ; target=0xfffffff02709a2e0
0xfffffff02709a2e4: b.eq     0xfffffff02709a2f8 <__text+0x22f8>  ; target=0xfffffff02709a2f8
0xfffffff02709a2e8: cmp      x10, #0x1
0xfffffff02709a2ec: b.eq     0xfffffff02709a300 <__text+0x2300>  ; target=0xfffffff02709a300
0xfffffff02709a2f0: add      x9, x8, #0x80
0xfffffff02709a2f4: b        0xfffffff02709a304 <__text+0x2304>  ; target=0xfffffff02709a304
0xfffffff02709a2f8: add      x9, x8, #0x200
0xfffffff02709a2fc: b        0xfffffff02709a304 <__text+0x2304>  ; target=0xfffffff02709a304
0xfffffff02709a300: add      x9, x8, #0x140
0xfffffff02709a304: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a308: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709a30c: mov      x29, sp
0xfffffff02709a310: blr      x1
0xfffffff02709a314: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a318: add      x8, x8, #0xb00
0xfffffff02709a31c: msr      SPSel, #0x1
0xfffffff02709a320: ldr      x9, [x8, #0x20]
0xfffffff02709a324: mov      sp, x9
0xfffffff02709a328: ldr      x10, [x8, #0x38]
0xfffffff02709a32c: sub      x10, x10, #0x1
0xfffffff02709a330: cmp      x10, #0x2
0xfffffff02709a334: b.hi     0xfffffff02709a334 <__text+0x2334>  ; target=0xfffffff02709a334
0xfffffff02709a338: cmp      x10, #0x2
0xfffffff02709a33c: b.hi     0xfffffff02709a33c <__text+0x233c>  ; target=0xfffffff02709a33c
0xfffffff02709a340: b.eq     0xfffffff02709a354 <__text+0x2354>  ; target=0xfffffff02709a354
0xfffffff02709a344: cmp      x10, #0x1
0xfffffff02709a348: b.eq     0xfffffff02709a35c <__text+0x235c>  ; target=0xfffffff02709a35c
0xfffffff02709a34c: add      x9, x8, #0x80
0xfffffff02709a350: b        0xfffffff02709a360 <__text+0x2360>  ; target=0xfffffff02709a360
0xfffffff02709a354: add      x9, x8, #0x200
0xfffffff02709a358: b        0xfffffff02709a360 <__text+0x2360>  ; target=0xfffffff02709a360
0xfffffff02709a35c: add      x9, x8, #0x140
0xfffffff02709a360: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a364: str      xzr, [x8, #0x8]
0xfffffff02709a368: mov      x0, #0x5        ; =5
0xfffffff02709a36c: mov      x1, #0x0        ; =0
0xfffffff02709a370: adr      x30, 0xfffffff02709a378 <__text+0x2378>
0xfffffff02709a374: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709a378: mov      x0, #0xdead     ; =57005
0xfffffff02709a37c: wfe      
0xfffffff02709a380: b        0xfffffff02709a37c <__text+0x237c>  ; target=0xfffffff02709a37c
0xfffffff02709a384: bti      j
0xfffffff02709a388: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a38c: add      x8, x8, #0xb00
0xfffffff02709a390: ldr      x9, [x8, #0x20]
0xfffffff02709a394: mov      sp, x9
0xfffffff02709a398: add      x9, x8, #0x2c0
0xfffffff02709a39c: ldr      x9, [x9, #0xf8]
0xfffffff02709a3a0: msr      SPSel, #0x0
0xfffffff02709a3a4: mov      sp, x9
0xfffffff02709a3a8: ldr      x9, [x8, #0x8]
0xfffffff02709a3ac: str      x9, [x8, #0x10]
0xfffffff02709a3b0: str      xzr, [x8, #0x8]
0xfffffff02709a3b4: ldr      x10, [x8, #0x38]
0xfffffff02709a3b8: sub      x10, x10, #0x1
0xfffffff02709a3bc: cmp      x10, #0x2
0xfffffff02709a3c0: b.hi     0xfffffff02709a3c0 <__text+0x23c0>  ; target=0xfffffff02709a3c0
0xfffffff02709a3c4: cmp      x10, #0x2
0xfffffff02709a3c8: b.hi     0xfffffff02709a3c8 <__text+0x23c8>  ; target=0xfffffff02709a3c8
0xfffffff02709a3cc: b.eq     0xfffffff02709a3e0 <__text+0x23e0>  ; target=0xfffffff02709a3e0
0xfffffff02709a3d0: cmp      x10, #0x1
0xfffffff02709a3d4: b.eq     0xfffffff02709a3e8 <__text+0x23e8>  ; target=0xfffffff02709a3e8
0xfffffff02709a3d8: add      x9, x8, #0x80
0xfffffff02709a3dc: b        0xfffffff02709a3ec <__text+0x23ec>  ; target=0xfffffff02709a3ec
0xfffffff02709a3e0: add      x9, x8, #0x200
0xfffffff02709a3e4: b        0xfffffff02709a3ec <__text+0x23ec>  ; target=0xfffffff02709a3ec
0xfffffff02709a3e8: add      x9, x8, #0x140
0xfffffff02709a3ec: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a3f0: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709a3f4: mov      x29, sp
0xfffffff02709a3f8: blr      x1
0xfffffff02709a3fc: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a400: add      x8, x8, #0xb00
0xfffffff02709a404: msr      SPSel, #0x1
0xfffffff02709a408: ldr      x9, [x8, #0x20]
0xfffffff02709a40c: mov      sp, x9
0xfffffff02709a410: ldr      x10, [x8, #0x38]
0xfffffff02709a414: sub      x10, x10, #0x1
0xfffffff02709a418: cmp      x10, #0x2
0xfffffff02709a41c: b.hi     0xfffffff02709a41c <__text+0x241c>  ; target=0xfffffff02709a41c
0xfffffff02709a420: cmp      x10, #0x2
0xfffffff02709a424: b.hi     0xfffffff02709a424 <__text+0x2424>  ; target=0xfffffff02709a424
0xfffffff02709a428: b.eq     0xfffffff02709a43c <__text+0x243c>  ; target=0xfffffff02709a43c
0xfffffff02709a42c: cmp      x10, #0x1
0xfffffff02709a430: b.eq     0xfffffff02709a444 <__text+0x2444>  ; target=0xfffffff02709a444
0xfffffff02709a434: add      x9, x8, #0x80
0xfffffff02709a438: b        0xfffffff02709a448 <__text+0x2448>  ; target=0xfffffff02709a448
0xfffffff02709a43c: add      x9, x8, #0x200
0xfffffff02709a440: b        0xfffffff02709a448 <__text+0x2448>  ; target=0xfffffff02709a448
0xfffffff02709a444: add      x9, x8, #0x140
0xfffffff02709a448: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a44c: ldr      x9, [x8, #0x10]
0xfffffff02709a450: str      x9, [x8, #0x8]
0xfffffff02709a454: str      xzr, [x8, #0x10]
0xfffffff02709a458: mov      x0, #0x5        ; =5
0xfffffff02709a45c: mov      x1, #0x0        ; =0
0xfffffff02709a460: adr      x30, 0xfffffff02709a468 <__text+0x2468>
0xfffffff02709a464: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709a468: mov      x0, #0xdead     ; =57005
0xfffffff02709a46c: wfe      
0xfffffff02709a470: b        0xfffffff02709a46c <__text+0x246c>  ; target=0xfffffff02709a46c
