0xfffffff02709b550: bti      j
0xfffffff02709b554: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b558: add      x8, x8, #0xb00
0xfffffff02709b55c: add      x9, x8, #0x5f0
0xfffffff02709b560: ldr      x0, [x9, #0x20]
0xfffffff02709b564: mov      x20, x0
0xfffffff02709b568: mov      x0, xzr
0xfffffff02709b56c: mov      w1, #0xa        ; =10
0xfffffff02709b570: bl       0xfffffff0270bba00 <__start+0x1b678>  ; target=0xfffffff0270bba00
0xfffffff02709b574: adrp     x0, 0xfffffff027004000  ; page 0xfffffff027004000
0xfffffff02709b578: add      x0, x0, #0x9c2  ; -> 0xfffffff0270049c2 STR='[PANIC DURING BOOTSTRAP] '
0xfffffff02709b57c: bl       0xfffffff0270bba3c <__start+0x1b6b4>  ; target=0xfffffff0270bba3c
0xfffffff02709b580: mov      x0, x20
0xfffffff02709b584: bl       0xfffffff0270bba3c <__start+0x1b6b4>  ; target=0xfffffff0270bba3c
0xfffffff02709b588: mov      x0, xzr
0xfffffff02709b58c: mov      w1, #0xa        ; =10
0xfffffff02709b590: bl       0xfffffff0270bba00 <__start+0x1b678>  ; target=0xfffffff0270bba00
0xfffffff02709b594: wfe      
0xfffffff02709b598: b        0xfffffff02709b594 <__text+0x3594>  ; target=0xfffffff02709b594
0xfffffff02709b59c: bti      j
0xfffffff02709b5a0: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b5a4: add      x8, x8, #0xb00
0xfffffff02709b5a8: add      x9, x8, #0x5f0
0xfffffff02709b5ac: ldr      x0, [x9, #0x20]
0xfffffff02709b5b0: mov      x20, x0
0xfffffff02709b5b4: mov      x0, xzr
0xfffffff02709b5b8: mov      w1, #0xa        ; =10
0xfffffff02709b5bc: bl       0xfffffff0270bba00 <__start+0x1b678>  ; target=0xfffffff0270bba00
0xfffffff02709b5c0: adrp     x0, 0xfffffff027004000  ; page 0xfffffff027004000
0xfffffff02709b5c4: add      x0, x0, #0x9dc  ; -> 0xfffffff0270049dc STR='[SK BOOTSTRAP PANIC] '
0xfffffff02709b5c8: bl       0xfffffff0270bba3c <__start+0x1b6b4>  ; target=0xfffffff0270bba3c
0xfffffff02709b5cc: mov      x0, x20
0xfffffff02709b5d0: bl       0xfffffff0270bba3c <__start+0x1b6b4>  ; target=0xfffffff0270bba3c
0xfffffff02709b5d4: mov      x0, xzr
0xfffffff02709b5d8: mov      w1, #0xa        ; =10
0xfffffff02709b5dc: bl       0xfffffff0270bba00 <__start+0x1b678>  ; target=0xfffffff0270bba00
0xfffffff02709b5e0: wfe      
0xfffffff02709b5e4: b        0xfffffff02709b5e0 <__text+0x35e0>  ; target=0xfffffff02709b5e0
0xfffffff02709b5e8: bti      j
0xfffffff02709b5ec: dsb      ish
0xfffffff02709b5f0: wfe      
0xfffffff02709b5f4: b        0xfffffff02709b5f0 <__text+0x35f0>  ; target=0xfffffff02709b5f0
0xfffffff02709b5f8: bti      j
0xfffffff02709b5fc: msr      PAN, #0x0
0xfffffff02709b600: stp      x0, x1, [sp, #-0x10]
0xfffffff02709b604: mrs      x0, S3_6_C15_C11_1
0xfffffff02709b608: add      x0, x0, #0xb00
0xfffffff02709b60c: add      x1, x0, #0x2c0
0xfffffff02709b610: stp      x2, x3, [x1, #0x10]
0xfffffff02709b614: stp      x4, x5, [x1, #0x20]
0xfffffff02709b618: stp      x6, x7, [x1, #0x30]
0xfffffff02709b61c: stp      x8, x9, [x1, #0x40]
0xfffffff02709b620: stp      x10, x11, [x1, #0x50]
0xfffffff02709b624: stp      x12, x13, [x1, #0x60]
0xfffffff02709b628: stp      x14, x15, [x1, #0x70]
0xfffffff02709b62c: stp      x16, x17, [x1, #0x80]
0xfffffff02709b630: stp      x18, x19, [x1, #0x90]
0xfffffff02709b634: stp      x20, x21, [x1, #0xa0]
0xfffffff02709b638: stp      x22, x23, [x1, #0xb0]
0xfffffff02709b63c: stp      x24, x25, [x1, #0xc0]
0xfffffff02709b640: stp      x26, x27, [x1, #0xd0]
0xfffffff02709b644: stp      x28, x29, [x1, #0xe0]
0xfffffff02709b648: str      x30, [x1, #0xf0]
0xfffffff02709b64c: stp      q0, q1, [x1, #0x120]
0xfffffff02709b650: stp      q2, q3, [x1, #0x140]
0xfffffff02709b654: stp      q4, q5, [x1, #0x160]
0xfffffff02709b658: stp      q6, q7, [x1, #0x180]
0xfffffff02709b65c: stp      q8, q9, [x1, #0x1a0]
0xfffffff02709b660: stp      q10, q11, [x1, #0x1c0]
0xfffffff02709b664: stp      q12, q13, [x1, #0x1e0]
0xfffffff02709b668: stp      q14, q15, [x1, #0x200]
0xfffffff02709b66c: stp      q16, q17, [x1, #0x220]
0xfffffff02709b670: stp      q18, q19, [x1, #0x240]
0xfffffff02709b674: stp      q20, q21, [x1, #0x260]
0xfffffff02709b678: stp      q22, q23, [x1, #0x280]
0xfffffff02709b67c: stp      q24, q25, [x1, #0x2a0]
0xfffffff02709b680: stp      q26, q27, [x1, #0x2c0]
0xfffffff02709b684: stp      q28, q29, [x1, #0x2e0]
0xfffffff02709b688: stp      q30, q31, [x1, #0x300]
0xfffffff02709b68c: mrs      x22, S3_6_C15_C10_6
0xfffffff02709b690: mrs      x23, S3_6_C15_C10_3
0xfffffff02709b694: mrs      x24, FPSR
0xfffffff02709b698: mrs      x25, FPCR
0xfffffff02709b69c: str      x22, [x1, #0x100]
0xfffffff02709b6a0: str      w23, [x1, #0x108]
0xfffffff02709b6a4: str      w24, [x1, #0x320]
0xfffffff02709b6a8: str      w25, [x1, #0x324]
0xfffffff02709b6ac: mrs      x20, S3_6_C15_C10_7
0xfffffff02709b6b0: mrs      x21, S3_6_C15_C10_5
0xfffffff02709b6b4: str      x20, [x1, #0x110]
0xfffffff02709b6b8: str      x21, [x1, #0x118]
0xfffffff02709b6bc: ldp      x22, x23, [sp, #-0x10]
0xfffffff02709b6c0: stp      x22, x23, [x1]
0xfffffff02709b6c4: mrs      x22, SP_EL0
0xfffffff02709b6c8: str      x22, [x1, #0xf8]
0xfffffff02709b6cc: ldr      x1, [x0, #0x20]
0xfffffff02709b6d0: mov      sp, x1
0xfffffff02709b6d4: mov      x29, #0x0       ; =0
0xfffffff02709b6d8: mov      x30, #0x0       ; =0
0xfffffff02709b6dc: mov      x0, #0x0        ; =0
0xfffffff02709b6e0: mrs      x1, HCR_EL2
0xfffffff02709b6e4: and      x1, x1, #0xfffffff
0xfffffff02709b6e8: and      x1, x1, #0xfffffffff8000001
0xfffffff02709b6ec: cmp      x1, #0x1
0xfffffff02709b6f0: b.eq     0xfffffff02709b6fc <__text+0x36fc>  ; target=0xfffffff02709b6fc
0xfffffff02709b6f4: mov      x1, #0x0        ; =0
0xfffffff02709b6f8: b        0xfffffff02709b700 <__text+0x3700>  ; target=0xfffffff02709b700
0xfffffff02709b6fc: mov      x1, #0x3        ; =3
0xfffffff02709b700: b        0xfffffff0270e3cd4 <__start+0x4394c>  ; target=0xfffffff0270e3cd4
0xfffffff02709b704: mov      x0, #0xdead     ; =57005
0xfffffff02709b708: wfe      
0xfffffff02709b70c: b        0xfffffff02709b708 <__text+0x3708>  ; target=0xfffffff02709b708
