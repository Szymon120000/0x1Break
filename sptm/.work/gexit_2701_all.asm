==== 0xfffffff02709a400 .. 0xfffffff02709a740
fffffff02709a400: add x8, x8, #0xb00
fffffff02709a404: msr SPSel, #0x1
fffffff02709a408: ldr x9, [x8, #0x20]
fffffff02709a40c: mov sp, x9
fffffff02709a410: ldr x10, [x8, #0x38]
fffffff02709a414: sub x10, x10, #0x1
fffffff02709a418: cmp x10, #0x2
fffffff02709a41c: b.hi 0xfffffff02709a41c <__text+0x241c>
fffffff02709a420: cmp x10, #0x2
fffffff02709a424: b.hi 0xfffffff02709a424 <__text+0x2424>
fffffff02709a428: b.eq 0xfffffff02709a43c <__text+0x243c>
fffffff02709a42c: cmp x10, #0x1
fffffff02709a430: b.eq 0xfffffff02709a444 <__text+0x2444>
fffffff02709a434: add x9, x8, #0x80
fffffff02709a438: b 0xfffffff02709a448 <__text+0x2448>
fffffff02709a43c: add x9, x8, #0x200
fffffff02709a440: b 0xfffffff02709a448 <__text+0x2448>
fffffff02709a444: add x9, x8, #0x140
fffffff02709a448: ldp x29, x30, [x9, #0x90]
fffffff02709a44c: ldr x9, [x8, #0x10]
fffffff02709a450: str x9, [x8, #0x8]
fffffff02709a454: str xzr, [x8, #0x10]
fffffff02709a458: mov x0, #0x5
fffffff02709a45c: mov x1, #0x0
fffffff02709a460: adr x30, 0xfffffff02709a468 <__text+0x2468>
fffffff02709a464: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff02709a468: mov x0, #0xdead
fffffff02709a46c: wfe
fffffff02709a470: b 0xfffffff02709a46c <__text+0x246c>
fffffff02709a474: pacibsp
fffffff02709a478: stp x29, x30, [sp, #-0x10]!
fffffff02709a47c: mov x29, sp
fffffff02709a480: mov x11, x0
fffffff02709a484: mov x12, x1
fffffff02709a488: mrs x8, S3_6_C15_C11_1
fffffff02709a48c: add x8, x8, #0xb00
fffffff02709a490: add x9, x8, #0x40
fffffff02709a494: ldp x0, x1, [x9]
fffffff02709a498: ldp x2, x3, [x9, #0x10]
fffffff02709a49c: ldp x4, x5, [x9, #0x20]
fffffff02709a4a0: ldp x6, x7, [x9, #0x30]
fffffff02709a4a4: cbnz x12, 0xfffffff02709a4f0 <__text+0x24f0>
fffffff02709a4a8: ldr x9, [x8, #0x38]
fffffff02709a4ac: sub x9, x9, #0x1
fffffff02709a4b0: cmp x9, #0x1
fffffff02709a4b4: b.hi 0xfffffff02709a4b4 <__text+0x24b4>
fffffff02709a4b8: cmp x9, #0x2
fffffff02709a4bc: b.hi 0xfffffff02709a4bc <__text+0x24bc>
fffffff02709a4c0: b.eq 0xfffffff02709a4d4 <__text+0x24d4>
fffffff02709a4c4: cmp x9, #0x1
fffffff02709a4c8: b.eq 0xfffffff02709a4dc <__text+0x24dc>
fffffff02709a4cc: add x10, x8, #0x80
fffffff02709a4d0: b 0xfffffff02709a4e0 <__text+0x24e0>
fffffff02709a4d4: add x10, x8, #0x200
fffffff02709a4d8: b 0xfffffff02709a4e0 <__text+0x24e0>
fffffff02709a4dc: add x10, x8, #0x140
fffffff02709a4e0: ldr x10, [x10, #0xb0]
fffffff02709a4e4: and x10, x10, #0x3c0
fffffff02709a4e8: orr x10, x10, #0x200
fffffff02709a4ec: b 0xfffffff02709a4f4 <__text+0x24f4>
fffffff02709a4f0: mov x10, #0x3c0
fffffff02709a4f4: msr DAIF, x10
fffffff02709a4f8: blraaz x11
fffffff02709a4fc: msr DAIFSet, #0xf
fffffff02709a500: mrs x8, S3_6_C15_C11_1
fffffff02709a504: add x8, x8, #0xb00
fffffff02709a508: add x8, x8, #0x40
fffffff02709a50c: stp x0, x1, [x8]
fffffff02709a510: stp x2, x3, [x8, #0x10]
fffffff02709a514: stp x4, x5, [x8, #0x20]
fffffff02709a518: stp x6, x7, [x8, #0x30]
fffffff02709a51c: mov sp, x29
fffffff02709a520: ldp x29, x30, [sp], #0x10
fffffff02709a524: retab
fffffff02709a528: bti j
fffffff02709a52c: mrs x8, S3_6_C15_C11_1
fffffff02709a530: add x8, x8, #0xb00
fffffff02709a534: ldr x9, [x8, #0x20]
fffffff02709a538: mov sp, x9
fffffff02709a53c: ldr x9, [x8, #0x38]
fffffff02709a540: cmp x9, #0x1
fffffff02709a544: b.ne 0xfffffff02709a544 <__text+0x2544>
fffffff02709a548: ldr x10, [x8, #0x38]
fffffff02709a54c: sub x10, x10, #0x1
fffffff02709a550: str x10, [x8, #0x38]
fffffff02709a554: cmp x10, #0x2
fffffff02709a558: b.hi 0xfffffff02709a558 <__text+0x2558>
fffffff02709a55c: cmp x10, #0x2
fffffff02709a560: b.hi 0xfffffff02709a560 <__text+0x2560>
fffffff02709a564: b.eq 0xfffffff02709a578 <__text+0x2578>
fffffff02709a568: cmp x10, #0x1
fffffff02709a56c: b.eq 0xfffffff02709a580 <__text+0x2580>
fffffff02709a570: add x9, x8, #0x80
fffffff02709a574: b 0xfffffff02709a584 <__text+0x2584>
fffffff02709a578: add x9, x8, #0x200
fffffff02709a57c: b 0xfffffff02709a584 <__text+0x2584>
fffffff02709a580: add x9, x8, #0x140
fffffff02709a584: ldp x19, x20, [x9]
fffffff02709a588: ldp x21, x22, [x9, #0x10]
fffffff02709a58c: ldp x23, x24, [x9, #0x20]
fffffff02709a590: ldp x25, x26, [x9, #0x30]
fffffff02709a594: ldp x27, x28, [x9, #0x40]
fffffff02709a598: ldp x29, x30, [x9, #0x90]
fffffff02709a59c: ldp d8, d9, [x9, #0x50]
fffffff02709a5a0: ldp d10, d11, [x9, #0x60]
fffffff02709a5a4: ldp d12, d13, [x9, #0x70]
fffffff02709a5a8: ldp d14, d15, [x9, #0x80]
fffffff02709a5ac: ldr x10, [x9, #0xb0]
fffffff02709a5b0: msr S3_6_C15_C10_3, x10
fffffff02709a5b4: ldr x11, [x9, #0xa0]
fffffff02709a5b8: msr SP_EL0, x11
fffffff02709a5bc: ldr x11, [x9, #0xa8]
fffffff02709a5c0: msr S3_6_C15_C10_6, x11
fffffff02709a5c4: mrs x9, S3_6_C15_C10_4
fffffff02709a5c8: and x9, x9, #0xfffffffffffffffe
fffffff02709a5cc: msr S3_6_C15_C10_4, x9
fffffff02709a5d0: add x9, x8, #0x40
fffffff02709a5d4: ldp x0, x1, [x9]
fffffff02709a5d8: ldp x2, x3, [x9, #0x10]
fffffff02709a5dc: ldp x4, x5, [x9, #0x20]
fffffff02709a5e0: ldp x6, x7, [x9, #0x30]
fffffff02709a5e4: <unknown>
fffffff02709a5e8: bti j
fffffff02709a5ec: msr PAN, #0x0
fffffff02709a5f0: mov x11, #0x3
fffffff02709a5f4: mrs x8, S3_6_C15_C11_1
fffffff02709a5f8: add x8, x8, #0xb00
fffffff02709a5fc: add x9, x8, #0x40
fffffff02709a600: stp x0, x1, [x9]
fffffff02709a604: stp x2, x3, [x9, #0x10]
fffffff02709a608: stp x4, x5, [x9, #0x20]
fffffff02709a60c: stp x6, x7, [x9, #0x30]
fffffff02709a610: ldr x10, [x8, #0x38]
fffffff02709a614: cmp x10, #0x2
fffffff02709a618: b.hi 0xfffffff02709a618 <__text+0x2618>
fffffff02709a61c: cmp x10, #0x2
fffffff02709a620: b.hi 0xfffffff02709a620 <__text+0x2620>
fffffff02709a624: b.eq 0xfffffff02709a638 <__text+0x2638>
fffffff02709a628: cmp x10, #0x1
fffffff02709a62c: b.eq 0xfffffff02709a640 <__text+0x2640>
fffffff02709a630: add x9, x8, #0x80
fffffff02709a634: b 0xfffffff02709a644 <__text+0x2644>
fffffff02709a638: add x9, x8, #0x200
fffffff02709a63c: b 0xfffffff02709a644 <__text+0x2644>
fffffff02709a640: add x9, x8, #0x140
fffffff02709a644: stp x19, x20, [x9]
fffffff02709a648: stp x21, x22, [x9, #0x10]
fffffff02709a64c: stp x23, x24, [x9, #0x20]
fffffff02709a650: stp x25, x26, [x9, #0x30]
fffffff02709a654: stp x27, x28, [x9, #0x40]
fffffff02709a658: stp x29, x30, [x9, #0x90]
fffffff02709a65c: stp d8, d9, [x9, #0x50]
fffffff02709a660: stp d10, d11, [x9, #0x60]
fffffff02709a664: stp d12, d13, [x9, #0x70]
fffffff02709a668: stp d14, d15, [x9, #0x80]
fffffff02709a66c: add x10, x10, #0x1
fffffff02709a670: str x10, [x8, #0x38]
fffffff02709a674: mrs x10, S3_6_C15_C10_6
fffffff02709a678: str x10, [x9, #0xa8]
fffffff02709a67c: mrs x10, S3_6_C15_C10_3
fffffff02709a680: str x10, [x9, #0xb0]
fffffff02709a684: ldr x9, [x8, #0x20]
fffffff02709a688: mov sp, x9
fffffff02709a68c: mov x0, x16
fffffff02709a690: mov x1, x11
fffffff02709a694: b 0xfffffff0270e41c4 <__start+0x43e3c>
fffffff02709a698: mov x0, #0xdead
fffffff02709a69c: wfe
fffffff02709a6a0: b 0xfffffff02709a69c <__text+0x269c>
fffffff02709a6a4: b 0xfffffff0270e3b34 <__start+0x437ac>
fffffff02709a6a8: bti j
fffffff02709a6ac: mrs x0, S3_6_C15_C11_1
fffffff02709a6b0: add x0, x0, #0xb00
fffffff02709a6b4: add x0, x0, #0x2c0
fffffff02709a6b8: add x1, x0, #0x10
fffffff02709a6bc: mov sp, x1
fffffff02709a6c0: ldp x4, x5, [x0, #0x20]
fffffff02709a6c4: ldp x6, x7, [x0, #0x30]
fffffff02709a6c8: ldp x8, x9, [x0, #0x40]
fffffff02709a6cc: ldp x10, x11, [x0, #0x50]
fffffff02709a6d0: ldp x12, x13, [x0, #0x60]
fffffff02709a6d4: ldp x14, x15, [x0, #0x70]
fffffff02709a6d8: ldp x16, x17, [x0, #0x80]
fffffff02709a6dc: ldp x18, x19, [x0, #0x90]
fffffff02709a6e0: ldp x20, x21, [x0, #0xa0]
fffffff02709a6e4: ldp x22, x23, [x0, #0xb0]
fffffff02709a6e8: ldp x24, x25, [x0, #0xc0]
fffffff02709a6ec: ldp x26, x27, [x0, #0xd0]
fffffff02709a6f0: ldp x28, x29, [x0, #0xe0]
fffffff02709a6f4: ldr x30, [x0, #0xf0]
fffffff02709a6f8: ldp q0, q1, [x0, #0x120]
fffffff02709a6fc: ldp q2, q3, [x0, #0x140]
fffffff02709a700: ldp q4, q5, [x0, #0x160]
fffffff02709a704: ldp q6, q7, [x0, #0x180]
fffffff02709a708: ldp q8, q9, [x0, #0x1a0]
fffffff02709a70c: ldp q10, q11, [x0, #0x1c0]
fffffff02709a710: ldp q12, q13, [x0, #0x1e0]
fffffff02709a714: ldp q14, q15, [x0, #0x200]
fffffff02709a718: ldp q16, q17, [x0, #0x220]
fffffff02709a71c: ldp q18, q19, [x0, #0x240]
fffffff02709a720: ldp q20, q21, [x0, #0x260]
fffffff02709a724: ldp q22, q23, [x0, #0x280]
fffffff02709a728: ldp q24, q25, [x0, #0x2a0]
fffffff02709a72c: ldp q26, q27, [x0, #0x2c0]
fffffff02709a730: ldp q28, q29, [x0, #0x2e0]
fffffff02709a734: ldp q30, q31, [x0, #0x300]
fffffff02709a738: ldr x1, [x0, #0xf8]
fffffff02709a73c: msr SP_EL0, x1
==== 0xfffffff02709a780 .. 0xfffffff02709ab20
fffffff02709a780: lsr x2, x1, #2
fffffff02709a784: and x2, x2, #0x1
fffffff02709a788: and x1, x1, #0x3
fffffff02709a78c: cmp x1, #0x3
fffffff02709a790: b.ne 0xfffffff02709a8bc <__text+0x28bc>
fffffff02709a794: add x0, x8, #0x2c0
fffffff02709a798: ldp x4, x5, [x0, #0x10]
fffffff02709a79c: str x4, [x8, #0x980]
fffffff02709a7a0: str x5, [x8, #0x988]
fffffff02709a7a4: ldp x0, x1, [x0]
fffffff02709a7a8: str x0, [x8, #0x970]
fffffff02709a7ac: str x1, [x8, #0x978]
fffffff02709a7b0: mrs x1, S3_6_C15_C10_6
fffffff02709a7b4: str x1, [x8, #0x990]
fffffff02709a7b8: mrs x1, S3_6_C15_C10_3
fffffff02709a7bc: str x1, [x8, #0x998]
fffffff02709a7c0: mrs x1, S3_6_C15_C10_4
fffffff02709a7c4: str x1, [x8, #0x9a0]
fffffff02709a7c8: mrs x1, S3_6_C15_C10_5
fffffff02709a7cc: msr ESR_EL1, x1
fffffff02709a7d0: mrs x1, S3_6_C15_C10_7
fffffff02709a7d4: msr FAR_EL1, x1
fffffff02709a7d8: mrs x1, S3_6_C15_C1_1
fffffff02709a7dc: msr HPFAR_EL2, x1
fffffff02709a7e0: mrs x1, S3_6_C15_C0_2
fffffff02709a7e4: msr AFSR1_EL2, x1
fffffff02709a7e8: mov x1, xzr
fffffff02709a7ec: msr S3_6_C15_C10_4, x1
fffffff02709a7f0: mrs x2, CurrentEL
fffffff02709a7f4: mov w1, #0x400000
fffffff02709a7f8: movk w1, #0x13c1
fffffff02709a7fc: orr x1, x1, x2
fffffff02709a800: msr S3_6_C15_C10_3, x1
fffffff02709a804: adrp x1, 0xfffffff027090000
fffffff02709a808: ldr x1, [x1, #0x4c0]
fffffff02709a80c: msr S3_6_C15_C10_6, x1
fffffff02709a810: mov x1, x20
fffffff02709a814: add x0, x8, #0x2c0
fffffff02709a818: ldp x4, x5, [x0, #0x20]
fffffff02709a81c: ldp x6, x7, [x0, #0x30]
fffffff02709a820: ldp x8, x9, [x0, #0x40]
fffffff02709a824: ldp x10, x11, [x0, #0x50]
fffffff02709a828: ldp x12, x13, [x0, #0x60]
fffffff02709a82c: ldp x14, x15, [x0, #0x70]
fffffff02709a830: ldp x16, x17, [x0, #0x80]
fffffff02709a834: ldp x18, x19, [x0, #0x90]
fffffff02709a838: ldp x20, x21, [x0, #0xa0]
fffffff02709a83c: ldp x22, x23, [x0, #0xb0]
fffffff02709a840: ldp x24, x25, [x0, #0xc0]
fffffff02709a844: ldp x26, x27, [x0, #0xd0]
fffffff02709a848: ldp x28, x29, [x0, #0xe0]
fffffff02709a84c: ldr x30, [x0, #0xf0]
fffffff02709a850: ldp q0, q1, [x0, #0x120]
fffffff02709a854: ldp q2, q3, [x0, #0x140]
fffffff02709a858: ldp q4, q5, [x0, #0x160]
fffffff02709a85c: ldp q6, q7, [x0, #0x180]
fffffff02709a860: ldp q8, q9, [x0, #0x1a0]
fffffff02709a864: ldp q10, q11, [x0, #0x1c0]
fffffff02709a868: ldp q12, q13, [x0, #0x1e0]
fffffff02709a86c: ldp q14, q15, [x0, #0x200]
fffffff02709a870: ldp q16, q17, [x0, #0x220]
fffffff02709a874: ldp q18, q19, [x0, #0x240]
fffffff02709a878: ldp q20, q21, [x0, #0x260]
fffffff02709a87c: ldp q22, q23, [x0, #0x280]
fffffff02709a880: ldp q24, q25, [x0, #0x2a0]
fffffff02709a884: ldp q26, q27, [x0, #0x2c0]
fffffff02709a888: ldp q28, q29, [x0, #0x2e0]
fffffff02709a88c: ldp q30, q31, [x0, #0x300]
fffffff02709a890: ldr x2, [x0, #0xf8]
fffffff02709a894: msr SP_EL0, x2
fffffff02709a898: ldr w2, [x0, #0x320]
fffffff02709a89c: msr FPSR, x2
fffffff02709a8a0: ldr w2, [x0, #0x324]
fffffff02709a8a4: msr FPCR, x2
fffffff02709a8a8: mrs x0, S3_6_C15_C11_1
fffffff02709a8ac: add x0, x0, #0xb00
fffffff02709a8b0: add x2, x0, #0x970
fffffff02709a8b4: mov x0, #0x5
fffffff02709a8b8: <unknown>
fffffff02709a8bc: cmp x1, #0x1
fffffff02709a8c0: b.ne 0xfffffff02709a910 <__text+0x2910>
fffffff02709a8c4: add x10, x8, #0x628
fffffff02709a8c8: ldr x9, [x10]
fffffff02709a8cc: msr S3_6_C15_C1_5, x9
fffffff02709a8d0: ldr x9, [x10, #0x8]
fffffff02709a8d4: msr MDSCR_EL1, x9
fffffff02709a8d8: ldr x9, [x10, #0x10]
fffffff02709a8dc: msr S3_1_C15_C1_5, x9
fffffff02709a8e0: ldr x9, [x10, #0x18]
fffffff02709a8e4: msr S3_4_C15_C0_4, x9
fffffff02709a8e8: ldr x9, [x10, #0x20]
fffffff02709a8ec: msr SCTLR_EL1, x9
fffffff02709a8f0: ldr x9, [x10, #0x28]
fffffff02709a8f4: msr TCR_EL1, x9
fffffff02709a8f8: ldr x9, [x10, #0x30]
fffffff02709a8fc: msr S3_6_C15_C0_5, x9
fffffff02709a900: ldr x9, [x10, #0x38]
fffffff02709a904: msr S3_4_C15_C15_4, x9
fffffff02709a908: strb wzr, [x8, #0x7c8]
fffffff02709a90c: b 0xfffffff02709a948 <__text+0x2948>
fffffff02709a910: cmp x1, #0x2
fffffff02709a914: b.ne 0xfffffff02709a930 <__text+0x2930>
fffffff02709a918: mov x13, x2
fffffff02709a91c: mov x19, x8
fffffff02709a920: mov x0, x19
fffffff02709a924: bl 0xfffffff0270e3ff0 <__start+0x43c68>
fffffff02709a928: mov x8, x19
fffffff02709a92c: b 0xfffffff02709a948 <__text+0x2948>
fffffff02709a930: cmp x1, #0x0
fffffff02709a934: b.ne 0xfffffff02709a948 <__text+0x2948>
fffffff02709a938: mrs x1, S3_6_C15_C10_5
fffffff02709a93c: msr ESR_EL1, x1
fffffff02709a940: mrs x1, S3_6_C15_C10_7
fffffff02709a944: msr FAR_EL1, x1
fffffff02709a948: mov x1, x20
fffffff02709a94c: ldr x9, [x8, #0x38]
fffffff02709a950: cmp x9, #0x1
fffffff02709a954: b.ne 0xfffffff02709a954 <__text+0x2954>
fffffff02709a958: ldr x10, [x8, #0x38]
fffffff02709a95c: sub x10, x10, #0x1
fffffff02709a960: str x10, [x8, #0x38]
fffffff02709a964: cmp x10, #0x2
fffffff02709a968: b.hi 0xfffffff02709a968 <__text+0x2968>
fffffff02709a96c: cmp x10, #0x2
fffffff02709a970: b.hi 0xfffffff02709a970 <__text+0x2970>
fffffff02709a974: b.eq 0xfffffff02709a988 <__text+0x2988>
fffffff02709a978: cmp x10, #0x1
fffffff02709a97c: b.eq 0xfffffff02709a990 <__text+0x2990>
fffffff02709a980: add x9, x8, #0x80
fffffff02709a984: b 0xfffffff02709a994 <__text+0x2994>
fffffff02709a988: add x9, x8, #0x200
fffffff02709a98c: b 0xfffffff02709a994 <__text+0x2994>
fffffff02709a990: add x9, x8, #0x140
fffffff02709a994: ldp x19, x20, [x9]
fffffff02709a998: ldp x21, x22, [x9, #0x10]
fffffff02709a99c: ldp x23, x24, [x9, #0x20]
fffffff02709a9a0: ldp x25, x26, [x9, #0x30]
fffffff02709a9a4: ldp x27, x28, [x9, #0x40]
fffffff02709a9a8: ldp x29, x30, [x9, #0x90]
fffffff02709a9ac: ldp d8, d9, [x9, #0x50]
fffffff02709a9b0: ldp d10, d11, [x9, #0x60]
fffffff02709a9b4: ldp d12, d13, [x9, #0x70]
fffffff02709a9b8: ldp d14, d15, [x9, #0x80]
fffffff02709a9bc: ldr x11, [x9, #0xb0]
fffffff02709a9c0: ldr x17, [x9, #0xa8]
fffffff02709a9c4: ldr x10, [x9, #0xa0]
fffffff02709a9c8: msr SP_EL0, x10
fffffff02709a9cc: ldr x9, [x8, #0x20]
fffffff02709a9d0: mov sp, x9
fffffff02709a9d4: mov x15, x29
fffffff02709a9d8: mov x16, x30
fffffff02709a9dc: add x9, x8, #0x2c0
fffffff02709a9e0: ldp x29, x30, [x9, #0xe8]
fffffff02709a9e4: ldr x14, [x9, #0x100]
fffffff02709a9e8: adrp x8, 0xfffffff027091000
fffffff02709a9ec: add x8, x8, #0x4f8
fffffff02709a9f0: ldr x8, [x8]
fffffff02709a9f4: ldr x8, [x8]
fffffff02709a9f8: mov x12, x8
fffffff02709a9fc: mrs x9, CurrentEL
fffffff02709aa00: mov w8, #0x400000
fffffff02709aa04: movk w8, #0x13c1
fffffff02709aa08: orr x8, x8, x9
fffffff02709aa0c: msr S3_6_C15_C10_3, x8
fffffff02709aa10: mrs x8, S3_6_C15_C10_4
fffffff02709aa14: and x8, x8, #0xfffffffffffffffe
fffffff02709aa18: msr S3_6_C15_C10_4, x8
fffffff02709aa1c: adrp x9, 0xfffffff027090000
fffffff02709aa20: ldr x9, [x9, #0x4c0]
fffffff02709aa24: msr S3_6_C15_C10_6, x9
fffffff02709aa28: mov x0, #0x5
fffffff02709aa2c: mov x2, #0x0
fffffff02709aa30: mov x3, #0x0
fffffff02709aa34: mov x4, #0x0
fffffff02709aa38: mov x5, #0x0
fffffff02709aa3c: mov x6, #0x0
fffffff02709aa40: mov x7, #0x0
fffffff02709aa44: mov x8, #0x0
fffffff02709aa48: mov x9, #0x0
fffffff02709aa4c: mov x10, #0x0
fffffff02709aa50: mov x18, #0x0
fffffff02709aa54: <unknown>
fffffff02709aa58: bti c
fffffff02709aa5c: mrs x8, S3_6_C15_C11_1
fffffff02709aa60: add x8, x8, #0xb00
fffffff02709aa64: ldr x9, [x8, #0x20]
fffffff02709aa68: mov sp, x9
fffffff02709aa6c: mov x29, #0x0
fffffff02709aa70: mov x30, #0x0
fffffff02709aa74: adrp x3, 0xfffffff027090000
fffffff02709aa78: add x3, x3, #0x4b8
fffffff02709aa7c: ldr x3, [x3]
fffffff02709aa80: msr S3_6_C15_C10_6, x3
fffffff02709aa84: movk x9, #0x0, lsl #48
fffffff02709aa88: movk x9, #0x0, lsl #32
fffffff02709aa8c: movk x9, #0x0, lsl #16
fffffff02709aa90: movk x9, #0x13c0
fffffff02709aa94: msr S3_6_C15_C10_3, x9
fffffff02709aa98: add x10, x8, #0x628
fffffff02709aa9c: mrs x9, S3_6_C15_C1_5
fffffff02709aaa0: str x9, [x10]
fffffff02709aaa4: movk x9, #0x0, lsl #48
fffffff02709aaa8: movk x9, #0x8004, lsl #32
fffffff02709aaac: movk x9, #0xc, lsl #16
fffffff02709aab0: movk x9, #0x8080
fffffff02709aab4: msr S3_6_C15_C1_5, x9
fffffff02709aab8: mrs x9, MDSCR_EL1
fffffff02709aabc: str x9, [x10, #0x8]
fffffff02709aac0: mov x9, #0x1000
fffffff02709aac4: msr MDSCR_EL1, x9
fffffff02709aac8: mrs x9, S3_1_C15_C1_5
fffffff02709aacc: str x9, [x10, #0x10]
fffffff02709aad0: mov x9, #0x1
fffffff02709aad4: msr S3_1_C15_C1_5, x9
fffffff02709aad8: mrs x9, S3_4_C15_C0_4
fffffff02709aadc: str x9, [x10, #0x18]
fffffff02709aae0: and x9, x9, #0xffffffffffffffef
fffffff02709aae4: msr S3_4_C15_C0_4, x9
fffffff02709aae8: mrs x9, SCTLR_EL1
fffffff02709aaec: str x9, [x10, #0x20]
fffffff02709aaf0: orr x9, x9, #0x80000000
fffffff02709aaf4: orr x9, x9, #0x40000000
fffffff02709aaf8: orr x9, x9, #0x8000000
fffffff02709aafc: orr x9, x9, #0x2000
fffffff02709ab00: msr SCTLR_EL1, x9
fffffff02709ab04: mrs x9, TCR_EL1
fffffff02709ab08: str x9, [x10, #0x28]
fffffff02709ab0c: and x9, x9, #0xfeffffffffffffff
fffffff02709ab10: msr TCR_EL1, x9
fffffff02709ab14: mrs x9, S3_6_C15_C0_5
fffffff02709ab18: str x9, [x10, #0x30]
fffffff02709ab1c: mov x9, #0x0
==== 0xfffffff02709af00 .. 0xfffffff02709b080
fffffff02709af00: str x10, [x9, #0xa0]
fffffff02709af04: str x11, [x9, #0xb0]
fffffff02709af08: stp x29, x30, [sp, #-0x10]!
fffffff02709af0c: mov x29, sp
fffffff02709af10: mov x0, #0x4
fffffff02709af14: mov x1, x16
fffffff02709af18: adr x30, 0xfffffff02709af20 <__text+0x2f20>
fffffff02709af1c: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff02709af20: mov x0, #0xdead
fffffff02709af24: wfe
fffffff02709af28: b 0xfffffff02709af24 <__text+0x2f24>
fffffff02709af2c: bti c
fffffff02709af30: mrs x8, S3_6_C15_C11_1
fffffff02709af34: add x8, x8, #0xb00
fffffff02709af38: msr SPSel, #0x1
fffffff02709af3c: ldr x9, [x8, #0x20]
fffffff02709af40: mov sp, x9
fffffff02709af44: stp x29, x30, [sp, #-0x10]!
fffffff02709af48: mov x29, sp
fffffff02709af4c: mov x1, x0
fffffff02709af50: mov x0, #0x1
fffffff02709af54: adr x30, 0xfffffff02709af5c <__text+0x2f5c>
fffffff02709af58: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff02709af5c: mov x0, #0xdead
fffffff02709af60: wfe
fffffff02709af64: b 0xfffffff02709af60 <__text+0x2f60>
fffffff02709af68: bti c
fffffff02709af6c: mov x29, #0x0
fffffff02709af70: mov x30, #0x0
fffffff02709af74: adrp x4, 0xfffffff027090000
fffffff02709af78: add x4, x4, #0x4c0
fffffff02709af7c: ldr x4, [x4]
fffffff02709af80: msr S3_6_C15_C10_6, x4
fffffff02709af84: movk x4, #0x0, lsl #48
fffffff02709af88: movk x4, #0x0, lsl #32
fffffff02709af8c: movk x4, #0x0, lsl #16
fffffff02709af90: movk x4, #0x13c1
fffffff02709af94: mrs x5, CurrentEL
fffffff02709af98: orr x4, x4, x5
fffffff02709af9c: msr S3_6_C15_C10_3, x4
fffffff02709afa0: isb
fffffff02709afa4: mov x4, #0x0
fffffff02709afa8: msr S3_6_C15_C10_4, x4
fffffff02709afac: <unknown>
fffffff02709afb0: bti j
fffffff02709afb4: mrs x8, S3_6_C15_C11_1
fffffff02709afb8: add x8, x8, #0xb00
fffffff02709afbc: ldr x9, [x8, #0x20]
fffffff02709afc0: mov sp, x9
fffffff02709afc4: add x9, x8, #0x40
fffffff02709afc8: ldp x0, x1, [x9]
fffffff02709afcc: ldp x2, x3, [x9, #0x10]
fffffff02709afd0: ldp x4, x5, [x9, #0x20]
fffffff02709afd4: ldp x6, x7, [x9, #0x30]
fffffff02709afd8: add x10, x8, #0x628
fffffff02709afdc: ldr x9, [x10]
fffffff02709afe0: msr S3_6_C15_C1_5, x9
fffffff02709afe4: ldr x9, [x10, #0x8]
fffffff02709afe8: msr MDSCR_EL1, x9
fffffff02709afec: ldr x9, [x10, #0x10]
fffffff02709aff0: msr S3_1_C15_C1_5, x9
fffffff02709aff4: ldr x9, [x10, #0x18]
fffffff02709aff8: msr S3_4_C15_C0_4, x9
fffffff02709affc: ldr x9, [x10, #0x20]
fffffff02709b000: msr SCTLR_EL1, x9
fffffff02709b004: ldr x9, [x10, #0x28]
fffffff02709b008: msr TCR_EL1, x9
fffffff02709b00c: ldr x9, [x10, #0x30]
fffffff02709b010: msr S3_6_C15_C0_5, x9
fffffff02709b014: ldr x9, [x10, #0x38]
fffffff02709b018: msr S3_4_C15_C15_4, x9
fffffff02709b01c: strb wzr, [x8, #0x7c8]
fffffff02709b020: isb
fffffff02709b024: ldr x8, [x8, #0x18]
fffffff02709b028: msr SPSel, #0x0
fffffff02709b02c: mov sp, x8
fffffff02709b030: mov x29, #0x0
fffffff02709b034: adrp x30, 0xfffffff02709c000 <__text+0x4000>
fffffff02709b038: add x30, x30, #0x114
fffffff02709b03c: add x30, x30, #0x4
fffffff02709b040: b 0xfffffff0270b4f34 <__start+0x14bac>
fffffff02709b044: mov x0, #0xdead
fffffff02709b048: wfe
fffffff02709b04c: b 0xfffffff02709b048 <__text+0x3048>
fffffff02709b050: bti j
fffffff02709b054: mrs x8, S3_6_C15_C11_1
fffffff02709b058: add x8, x8, #0xb00
fffffff02709b05c: ldr x9, [x8, #0x20]
fffffff02709b060: mov sp, x9
fffffff02709b064: add x9, x8, #0x40
fffffff02709b068: ldp x0, x1, [x9]
fffffff02709b06c: ldp x2, x3, [x9, #0x10]
fffffff02709b070: ldp x4, x5, [x9, #0x20]
fffffff02709b074: ldp x6, x7, [x9, #0x30]
fffffff02709b078: ldr x8, [x8, #0x18]
fffffff02709b07c: msr SPSel, #0x0
==== 0xfffffff02709b440 .. 0xfffffff02709b650
fffffff02709b440: mov x11, #0x1
fffffff02709b444: b 0xfffffff02709b450 <__text+0x3450>
fffffff02709b448: mov x11, #0x0
fffffff02709b44c: dmb ish
fffffff02709b450: adrp x9, 0xfffffff027100000
fffffff02709b454: ldrb w10, [x9, #0xe]
fffffff02709b458: cmp w10, #0xff
fffffff02709b45c: b.ne 0xfffffff02709b464 <__text+0x3464>
fffffff02709b460: strb w13, [x9, #0xe]
fffffff02709b464: cmp x11, #0x0
fffffff02709b468: b.eq 0xfffffff02709b478 <__text+0x3478>
fffffff02709b46c: mov x9, #0x15
fffffff02709b470: str x9, [x8, #0x30]
fffffff02709b474: b 0xfffffff02709b5e8 <__text+0x35e8>
fffffff02709b478: mov x9, #0x13
fffffff02709b47c: str x9, [x8, #0x30]
fffffff02709b480: adrp x9, 0xfffffff027100000
fffffff02709b484: ldrh w9, [x9, #0xc]
fffffff02709b488: tbz w9, #0xf, 0xfffffff02709b494 <__text+0x3494>
fffffff02709b48c: add x9, x8, #0x5f0
fffffff02709b490: b 0xfffffff02709b49c <__text+0x349c>
fffffff02709b494: adrp x9, 0xfffffff027111000
fffffff02709b498: add x9, x9, #0x818
fffffff02709b49c: stp x29, x30, [x9]
fffffff02709b4a0: mov x10, x12
fffffff02709b4a4: sub x11, x30, #0x4
fffffff02709b4a8: stp x10, x11, [x9, #0x10]
fffffff02709b4ac: strb w13, [x9, #0x28]
fffffff02709b4b0: mov x21, x9
fffffff02709b4b4: adrp x9, 0xfffffff027111000
fffffff02709b4b8: add x9, x9, #0x808
fffffff02709b4bc: ldr x9, [x9]
fffffff02709b4c0: str x9, [x8, #0x20]
fffffff02709b4c4: ldr x9, [x8, #0x20]
fffffff02709b4c8: mov sp, x9
fffffff02709b4cc: mov x1, x0
fffffff02709b4d0: b 0xfffffff02709b4d4 <__text+0x34d4>
fffffff02709b4d4: mrs x8, S3_6_C15_C11_1
fffffff02709b4d8: add x8, x8, #0xb00
fffffff02709b4dc: mov x10, #0x0
fffffff02709b4e0: cmp x10, #0x2
fffffff02709b4e4: b.hi 0xfffffff02709b4e4 <__text+0x34e4>
fffffff02709b4e8: b.eq 0xfffffff02709b4fc <__text+0x34fc>
fffffff02709b4ec: cmp x10, #0x1
fffffff02709b4f0: b.eq 0xfffffff02709b504 <__text+0x3504>
fffffff02709b4f4: add x9, x8, #0x80
fffffff02709b4f8: b 0xfffffff02709b508 <__text+0x3508>
fffffff02709b4fc: add x9, x8, #0x200
fffffff02709b500: b 0xfffffff02709b508 <__text+0x3508>
fffffff02709b504: add x9, x8, #0x140
fffffff02709b508: ldr x10, [x9, #0xb0]
fffffff02709b50c: msr S3_6_C15_C10_3, x10
fffffff02709b510: ldr x10, [x9, #0xa0]
fffffff02709b514: msr SP_EL0, x10
fffffff02709b518: mrs x10, HCR_EL2
fffffff02709b51c: orr x10, x10, #0x8000000
fffffff02709b520: msr HCR_EL2, x10
fffffff02709b524: adrp x9, 0xfffffff027090000
fffffff02709b528: ldr x9, [x9, #0x4c0]
fffffff02709b52c: msr S3_6_C15_C10_6, x9
fffffff02709b530: mov x0, #0x4
fffffff02709b534: str xzr, [x8, #0x38]
fffffff02709b538: adrp x2, 0xfffffff027111000
fffffff02709b53c: ldrb w2, [x2, #0x810]
fffffff02709b540: mrs x9, S3_6_C15_C10_4
fffffff02709b544: and x9, x9, #0xfffffffffffffffe
fffffff02709b548: msr S3_6_C15_C10_4, x9
fffffff02709b54c: <unknown>
fffffff02709b550: bti j
fffffff02709b554: mrs x8, S3_6_C15_C11_1
fffffff02709b558: add x8, x8, #0xb00
fffffff02709b55c: add x9, x8, #0x5f0
fffffff02709b560: ldr x0, [x9, #0x20]
fffffff02709b564: mov x20, x0
fffffff02709b568: mov x0, xzr
fffffff02709b56c: mov w1, #0xa
fffffff02709b570: bl 0xfffffff0270bba00 <__start+0x1b678>
fffffff02709b574: adrp x0, 0xfffffff027004000
fffffff02709b578: add x0, x0, #0x9c2
fffffff02709b57c: bl 0xfffffff0270bba3c <__start+0x1b6b4>
fffffff02709b580: mov x0, x20
fffffff02709b584: bl 0xfffffff0270bba3c <__start+0x1b6b4>
fffffff02709b588: mov x0, xzr
fffffff02709b58c: mov w1, #0xa
fffffff02709b590: bl 0xfffffff0270bba00 <__start+0x1b678>
fffffff02709b594: wfe
fffffff02709b598: b 0xfffffff02709b594 <__text+0x3594>
fffffff02709b59c: bti j
fffffff02709b5a0: mrs x8, S3_6_C15_C11_1
fffffff02709b5a4: add x8, x8, #0xb00
fffffff02709b5a8: add x9, x8, #0x5f0
fffffff02709b5ac: ldr x0, [x9, #0x20]
fffffff02709b5b0: mov x20, x0
fffffff02709b5b4: mov x0, xzr
fffffff02709b5b8: mov w1, #0xa
fffffff02709b5bc: bl 0xfffffff0270bba00 <__start+0x1b678>
fffffff02709b5c0: adrp x0, 0xfffffff027004000
fffffff02709b5c4: add x0, x0, #0x9dc
fffffff02709b5c8: bl 0xfffffff0270bba3c <__start+0x1b6b4>
fffffff02709b5cc: mov x0, x20
fffffff02709b5d0: bl 0xfffffff0270bba3c <__start+0x1b6b4>
fffffff02709b5d4: mov x0, xzr
fffffff02709b5d8: mov w1, #0xa
fffffff02709b5dc: bl 0xfffffff0270bba00 <__start+0x1b678>
fffffff02709b5e0: wfe
fffffff02709b5e4: b 0xfffffff02709b5e0 <__text+0x35e0>
fffffff02709b5e8: bti j
fffffff02709b5ec: dsb ish
fffffff02709b5f0: wfe
fffffff02709b5f4: b 0xfffffff02709b5f0 <__text+0x35f0>
fffffff02709b5f8: bti j
fffffff02709b5fc: msr PAN, #0x0
fffffff02709b600: stp x0, x1, [sp, #-0x10]
fffffff02709b604: mrs x0, S3_6_C15_C11_1
fffffff02709b608: add x0, x0, #0xb00
fffffff02709b60c: add x1, x0, #0x2c0
fffffff02709b610: stp x2, x3, [x1, #0x10]
fffffff02709b614: stp x4, x5, [x1, #0x20]
fffffff02709b618: stp x6, x7, [x1, #0x30]
fffffff02709b61c: stp x8, x9, [x1, #0x40]
fffffff02709b620: stp x10, x11, [x1, #0x50]
fffffff02709b624: stp x12, x13, [x1, #0x60]
fffffff02709b628: stp x14, x15, [x1, #0x70]
fffffff02709b62c: stp x16, x17, [x1, #0x80]
fffffff02709b630: stp x18, x19, [x1, #0x90]
fffffff02709b634: stp x20, x21, [x1, #0xa0]
fffffff02709b638: stp x22, x23, [x1, #0xb0]
fffffff02709b63c: stp x24, x25, [x1, #0xc0]
fffffff02709b640: stp x26, x27, [x1, #0xd0]
fffffff02709b644: stp x28, x29, [x1, #0xe0]
fffffff02709b648: str x30, [x1, #0xf0]
fffffff02709b64c: stp q0, q1, [x1, #0x120]
==== 0xfffffff02709c4e0 .. 0xfffffff02709c700
fffffff02709c4e0: msr S3_6_C15_C2_5, x1
fffffff02709c4e4: ldr x1, [x0, #0x80]
fffffff02709c4e8: msr S3_4_C15_C12_0, x1
fffffff02709c4ec: adrp x1, 0xfffffff027092000
fffffff02709c4f0: ldrb w1, [x1, #0x1b1]
fffffff02709c4f4: cbz x1, 0xfffffff02709c500 <__text+0x4500>
fffffff02709c4f8: ldr x1, [x0, #0x88]
fffffff02709c4fc: msr SCXTNUM_EL0, x1
fffffff02709c500: ldr x8, [x0, #0xa48]
fffffff02709c504: msr S3_6_C15_C10_6, x8
fffffff02709c508: ldr x8, [x0, #0xa40]
fffffff02709c50c: tbz w8, #0x3, 0xfffffff02709c518 <__text+0x4518>
fffffff02709c510: orr x8, x8, #0x100000
fffffff02709c514: and x8, x8, #0xfffffffffffffffe
fffffff02709c518: msr S3_6_C15_C10_3, x8
fffffff02709c51c: ldr x8, [x0, #0xa50]
fffffff02709c520: msr S3_6_C15_C10_4, x8
fffffff02709c524: mov x3, x0
fffffff02709c528: add x0, x3, #0x90
fffffff02709c52c: ldr x4, [x0]
fffffff02709c530: msr CPTR_EL2, x4
fffffff02709c534: tbz w4, #0x14, 0xfffffff02709c598 <__text+0x4598>
fffffff02709c538: ldr x1, [x0, #0x8]
fffffff02709c53c: msr FPSR, x1
fffffff02709c540: ldr x1, [x0, #0x10]
fffffff02709c544: mrs x2, FPCR
fffffff02709c548: cmp x1, x2
fffffff02709c54c: b.eq 0xfffffff02709c554 <__text+0x4554>
fffffff02709c550: msr FPCR, x1
fffffff02709c554: add x0, x3, #0x1c0
fffffff02709c558: ldp q0, q1, [x0]
fffffff02709c55c: ldp q2, q3, [x0, #0x20]
fffffff02709c560: ldp q4, q5, [x0, #0x40]
fffffff02709c564: ldp q6, q7, [x0, #0x60]
fffffff02709c568: ldp q8, q9, [x0, #0x80]
fffffff02709c56c: ldp q10, q11, [x0, #0xa0]
fffffff02709c570: ldp q12, q13, [x0, #0xc0]
fffffff02709c574: ldp q14, q15, [x0, #0xe0]
fffffff02709c578: ldp q16, q17, [x0, #0x100]
fffffff02709c57c: ldp q18, q19, [x0, #0x120]
fffffff02709c580: ldp q20, q21, [x0, #0x140]
fffffff02709c584: ldp q22, q23, [x0, #0x160]
fffffff02709c588: ldp q24, q25, [x0, #0x180]
fffffff02709c58c: ldp q26, q27, [x0, #0x1a0]
fffffff02709c590: ldp q28, q29, [x0, #0x1c0]
fffffff02709c594: ldp q30, q31, [x0, #0x1e0]
fffffff02709c598: mov x0, x3
fffffff02709c59c: add x0, x0, #0xa8
fffffff02709c5a0: ldp x2, x3, [x0, #0x10]
fffffff02709c5a4: ldp x4, x5, [x0, #0x20]
fffffff02709c5a8: ldp x6, x7, [x0, #0x30]
fffffff02709c5ac: ldp x8, x9, [x0, #0x40]
fffffff02709c5b0: ldp x10, x11, [x0, #0x50]
fffffff02709c5b4: ldp x12, x13, [x0, #0x60]
fffffff02709c5b8: ldp x14, x15, [x0, #0x70]
fffffff02709c5bc: ldp x16, x17, [x0, #0x80]
fffffff02709c5c0: ldp x18, x19, [x0, #0x90]
fffffff02709c5c4: ldp x20, x21, [x0, #0xa0]
fffffff02709c5c8: ldp x22, x23, [x0, #0xb0]
fffffff02709c5cc: ldp x24, x25, [x0, #0xc0]
fffffff02709c5d0: ldp x26, x27, [x0, #0xd0]
fffffff02709c5d4: ldr x28, [x0, #0xe0]
fffffff02709c5d8: ldp x29, x30, [x0, #0xe8]
fffffff02709c5dc: ldp x0, x1, [x0]
fffffff02709c5e0: <unknown>
