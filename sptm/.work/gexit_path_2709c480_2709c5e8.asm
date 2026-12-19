0xfffffff02709c480: bti      c
0xfffffff02709c484: msr      SPSel, #0x1
0xfffffff02709c488: mrs      x8, S3_6_C15_C11_1
0xfffffff02709c48c: add      x8, x8, #0xb00
0xfffffff02709c490: ldr      x9, [x8, #0x20]
0xfffffff02709c494: mov      sp, x9
0xfffffff02709c498: ldr      x1, [x0, #0x38]
0xfffffff02709c49c: msr      SP_EL0, x1
0xfffffff02709c4a0: ldr      x1, [x0, #0x40]
0xfffffff02709c4a4: msr      SP_EL1, x1
0xfffffff02709c4a8: msr      SPSel, #0x0
0xfffffff02709c4ac: ldr      x1, [x0, #0x48]
0xfffffff02709c4b0: msr      MDSCR_EL1, x1
0xfffffff02709c4b4: ldr      x1, [x0, #0x50]
0xfffffff02709c4b8: msr      TPIDR_EL1, x1
0xfffffff02709c4bc: ldr      x1, [x0, #0x58]
0xfffffff02709c4c0: msr      TPIDR_EL0, x1
0xfffffff02709c4c4: ldr      x1, [x0, #0x60]
0xfffffff02709c4c8: msr      TPIDRRO_EL0, x1
0xfffffff02709c4cc: ldr      x1, [x0, #0x68]
0xfffffff02709c4d0: msr      PAR_EL1, x1
0xfffffff02709c4d4: ldr      x1, [x0, #0x70]
0xfffffff02709c4d8: msr      CSSELR_EL1, x1
0xfffffff02709c4dc: ldr      x1, [x0, #0x78]
0xfffffff02709c4e0: msr      S3_6_C15_C2_5, x1
0xfffffff02709c4e4: ldr      x1, [x0, #0x80]
0xfffffff02709c4e8: msr      S3_4_C15_C12_0, x1
0xfffffff02709c4ec: adrp     x1, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff02709c4f0: ldrb     w1, [x1, #0x1b1]  ; [...] -> 0xfffffff0270921b1
0xfffffff02709c4f4: cbz      x1, 0xfffffff02709c500 <__text+0x4500>  ; target=0xfffffff02709c500
0xfffffff02709c4f8: ldr      x1, [x0, #0x88]
0xfffffff02709c4fc: msr      SCXTNUM_EL0, x1
0xfffffff02709c500: ldr      x8, [x0, #0xa48]
0xfffffff02709c504: msr      S3_6_C15_C10_6, x8
0xfffffff02709c508: ldr      x8, [x0, #0xa40]
0xfffffff02709c50c: tbz      w8, #0x3, 0xfffffff02709c518 <__text+0x4518>  ; target=0x3
0xfffffff02709c510: orr      x8, x8, #0x100000
0xfffffff02709c514: and      x8, x8, #0xfffffffffffffffe
0xfffffff02709c518: msr      S3_6_C15_C10_3, x8
0xfffffff02709c51c: ldr      x8, [x0, #0xa50]
0xfffffff02709c520: msr      S3_6_C15_C10_4, x8
0xfffffff02709c524: mov      x3, x0
0xfffffff02709c528: add      x0, x3, #0x90
0xfffffff02709c52c: ldr      x4, [x0]
0xfffffff02709c530: msr      CPTR_EL2, x4
0xfffffff02709c534: tbz      w4, #0x14, 0xfffffff02709c598 <__text+0x4598>  ; target=0x14
0xfffffff02709c538: ldr      x1, [x0, #0x8]
0xfffffff02709c53c: msr      FPSR, x1
0xfffffff02709c540: ldr      x1, [x0, #0x10]
0xfffffff02709c544: mrs      x2, FPCR
0xfffffff02709c548: cmp      x1, x2
0xfffffff02709c54c: b.eq     0xfffffff02709c554 <__text+0x4554>  ; target=0xfffffff02709c554
0xfffffff02709c550: msr      FPCR, x1
0xfffffff02709c554: add      x0, x3, #0x1c0
0xfffffff02709c558: ldp      q0, q1, [x0]
0xfffffff02709c55c: ldp      q2, q3, [x0, #0x20]
0xfffffff02709c560: ldp      q4, q5, [x0, #0x40]
0xfffffff02709c564: ldp      q6, q7, [x0, #0x60]
0xfffffff02709c568: ldp      q8, q9, [x0, #0x80]
0xfffffff02709c56c: ldp      q10, q11, [x0, #0xa0]
0xfffffff02709c570: ldp      q12, q13, [x0, #0xc0]
0xfffffff02709c574: ldp      q14, q15, [x0, #0xe0]
0xfffffff02709c578: ldp      q16, q17, [x0, #0x100]
0xfffffff02709c57c: ldp      q18, q19, [x0, #0x120]
0xfffffff02709c580: ldp      q20, q21, [x0, #0x140]
0xfffffff02709c584: ldp      q22, q23, [x0, #0x160]
0xfffffff02709c588: ldp      q24, q25, [x0, #0x180]
0xfffffff02709c58c: ldp      q26, q27, [x0, #0x1a0]
0xfffffff02709c590: ldp      q28, q29, [x0, #0x1c0]
0xfffffff02709c594: ldp      q30, q31, [x0, #0x1e0]
0xfffffff02709c598: mov      x0, x3
0xfffffff02709c59c: add      x0, x0, #0xa8
0xfffffff02709c5a0: ldp      x2, x3, [x0, #0x10]
0xfffffff02709c5a4: ldp      x4, x5, [x0, #0x20]
0xfffffff02709c5a8: ldp      x6, x7, [x0, #0x30]
0xfffffff02709c5ac: ldp      x8, x9, [x0, #0x40]
0xfffffff02709c5b0: ldp      x10, x11, [x0, #0x50]
0xfffffff02709c5b4: ldp      x12, x13, [x0, #0x60]
0xfffffff02709c5b8: ldp      x14, x15, [x0, #0x70]
0xfffffff02709c5bc: ldp      x16, x17, [x0, #0x80]
0xfffffff02709c5c0: ldp      x18, x19, [x0, #0x90]
0xfffffff02709c5c4: ldp      x20, x21, [x0, #0xa0]
0xfffffff02709c5c8: ldp      x22, x23, [x0, #0xb0]
0xfffffff02709c5cc: ldp      x24, x25, [x0, #0xc0]
0xfffffff02709c5d0: ldp      x26, x27, [x0, #0xd0]
0xfffffff02709c5d4: ldr      x28, [x0, #0xe0]
0xfffffff02709c5d8: ldp      x29, x30, [x0, #0xe8]
0xfffffff02709c5dc: ldp      x0, x1, [x0]
0xfffffff02709c5e0: <unknown> 
