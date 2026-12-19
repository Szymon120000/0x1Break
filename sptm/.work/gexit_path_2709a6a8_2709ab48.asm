0xfffffff02709a6a8: bti      j
0xfffffff02709a6ac: mrs      x0, S3_6_C15_C11_1
0xfffffff02709a6b0: add      x0, x0, #0xb00
0xfffffff02709a6b4: add      x0, x0, #0x2c0
0xfffffff02709a6b8: add      x1, x0, #0x10
0xfffffff02709a6bc: mov      sp, x1
0xfffffff02709a6c0: ldp      x4, x5, [x0, #0x20]
0xfffffff02709a6c4: ldp      x6, x7, [x0, #0x30]
0xfffffff02709a6c8: ldp      x8, x9, [x0, #0x40]
0xfffffff02709a6cc: ldp      x10, x11, [x0, #0x50]
0xfffffff02709a6d0: ldp      x12, x13, [x0, #0x60]
0xfffffff02709a6d4: ldp      x14, x15, [x0, #0x70]
0xfffffff02709a6d8: ldp      x16, x17, [x0, #0x80]
0xfffffff02709a6dc: ldp      x18, x19, [x0, #0x90]
0xfffffff02709a6e0: ldp      x20, x21, [x0, #0xa0]
0xfffffff02709a6e4: ldp      x22, x23, [x0, #0xb0]
0xfffffff02709a6e8: ldp      x24, x25, [x0, #0xc0]
0xfffffff02709a6ec: ldp      x26, x27, [x0, #0xd0]
0xfffffff02709a6f0: ldp      x28, x29, [x0, #0xe0]
0xfffffff02709a6f4: ldr      x30, [x0, #0xf0]
0xfffffff02709a6f8: ldp      q0, q1, [x0, #0x120]
0xfffffff02709a6fc: ldp      q2, q3, [x0, #0x140]
0xfffffff02709a700: ldp      q4, q5, [x0, #0x160]
0xfffffff02709a704: ldp      q6, q7, [x0, #0x180]
0xfffffff02709a708: ldp      q8, q9, [x0, #0x1a0]
0xfffffff02709a70c: ldp      q10, q11, [x0, #0x1c0]
0xfffffff02709a710: ldp      q12, q13, [x0, #0x1e0]
0xfffffff02709a714: ldp      q14, q15, [x0, #0x200]
0xfffffff02709a718: ldp      q16, q17, [x0, #0x220]
0xfffffff02709a71c: ldp      q18, q19, [x0, #0x240]
0xfffffff02709a720: ldp      q20, q21, [x0, #0x260]
0xfffffff02709a724: ldp      q22, q23, [x0, #0x280]
0xfffffff02709a728: ldp      q24, q25, [x0, #0x2a0]
0xfffffff02709a72c: ldp      q26, q27, [x0, #0x2c0]
0xfffffff02709a730: ldp      q28, q29, [x0, #0x2e0]
0xfffffff02709a734: ldp      q30, q31, [x0, #0x300]
0xfffffff02709a738: ldr      x1, [x0, #0xf8]
0xfffffff02709a73c: msr      SP_EL0, x1
0xfffffff02709a740: ldr      x1, [x0, #0x100]
0xfffffff02709a744: msr      S3_6_C15_C10_6, x1
0xfffffff02709a748: ldr      w1, [x0, #0x108]
0xfffffff02709a74c: msr      S3_6_C15_C10_3, x1
0xfffffff02709a750: ldr      w1, [x0, #0x320]
0xfffffff02709a754: msr      FPSR, x1
0xfffffff02709a758: ldr      w1, [x0, #0x324]
0xfffffff02709a75c: msr      FPCR, x1
0xfffffff02709a760: ldp      x2, x3, [x0, #0x10]
0xfffffff02709a764: ldp      x0, x1, [x0]
0xfffffff02709a768: eret     
0xfffffff02709a76c: bti      c
0xfffffff02709a770: mov      x20, x0
0xfffffff02709a774: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a778: add      x8, x8, #0xb00
0xfffffff02709a77c: mov      x13, xzr
0xfffffff02709a780: lsr      x2, x1, #2
0xfffffff02709a784: and      x2, x2, #0x1
0xfffffff02709a788: and      x1, x1, #0x3
0xfffffff02709a78c: cmp      x1, #0x3
0xfffffff02709a790: b.ne     0xfffffff02709a8bc <__text+0x28bc>  ; target=0xfffffff02709a8bc
0xfffffff02709a794: add      x0, x8, #0x2c0
0xfffffff02709a798: ldp      x4, x5, [x0, #0x10]
0xfffffff02709a79c: str      x4, [x8, #0x980]
0xfffffff02709a7a0: str      x5, [x8, #0x988]
0xfffffff02709a7a4: ldp      x0, x1, [x0]
0xfffffff02709a7a8: str      x0, [x8, #0x970]
0xfffffff02709a7ac: str      x1, [x8, #0x978]
0xfffffff02709a7b0: mrs      x1, S3_6_C15_C10_6
0xfffffff02709a7b4: str      x1, [x8, #0x990]
0xfffffff02709a7b8: mrs      x1, S3_6_C15_C10_3
0xfffffff02709a7bc: str      x1, [x8, #0x998]
0xfffffff02709a7c0: mrs      x1, S3_6_C15_C10_4
0xfffffff02709a7c4: str      x1, [x8, #0x9a0]
0xfffffff02709a7c8: mrs      x1, S3_6_C15_C10_5
0xfffffff02709a7cc: msr      ESR_EL1, x1
0xfffffff02709a7d0: mrs      x1, S3_6_C15_C10_7
0xfffffff02709a7d4: msr      FAR_EL1, x1
0xfffffff02709a7d8: mrs      x1, S3_6_C15_C1_1
0xfffffff02709a7dc: msr      HPFAR_EL2, x1
0xfffffff02709a7e0: mrs      x1, S3_6_C15_C0_2
0xfffffff02709a7e4: msr      AFSR1_EL2, x1
0xfffffff02709a7e8: mov      x1, xzr
0xfffffff02709a7ec: msr      S3_6_C15_C10_4, x1
0xfffffff02709a7f0: mrs      x2, CurrentEL
0xfffffff02709a7f4: mov      w1, #0x400000   ; =4194304
0xfffffff02709a7f8: movk     w1, #0x13c1
0xfffffff02709a7fc: orr      x1, x1, x2
0xfffffff02709a800: msr      S3_6_C15_C10_3, x1
0xfffffff02709a804: adrp     x1, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709a808: ldr      x1, [x1, #0x4c0]  ; [...] -> 0xfffffff0270904c0
0xfffffff02709a80c: msr      S3_6_C15_C10_6, x1
0xfffffff02709a810: mov      x1, x20
0xfffffff02709a814: add      x0, x8, #0x2c0
0xfffffff02709a818: ldp      x4, x5, [x0, #0x20]
0xfffffff02709a81c: ldp      x6, x7, [x0, #0x30]
0xfffffff02709a820: ldp      x8, x9, [x0, #0x40]
0xfffffff02709a824: ldp      x10, x11, [x0, #0x50]
0xfffffff02709a828: ldp      x12, x13, [x0, #0x60]
0xfffffff02709a82c: ldp      x14, x15, [x0, #0x70]
0xfffffff02709a830: ldp      x16, x17, [x0, #0x80]
0xfffffff02709a834: ldp      x18, x19, [x0, #0x90]
0xfffffff02709a838: ldp      x20, x21, [x0, #0xa0]
0xfffffff02709a83c: ldp      x22, x23, [x0, #0xb0]
0xfffffff02709a840: ldp      x24, x25, [x0, #0xc0]
0xfffffff02709a844: ldp      x26, x27, [x0, #0xd0]
0xfffffff02709a848: ldp      x28, x29, [x0, #0xe0]
0xfffffff02709a84c: ldr      x30, [x0, #0xf0]
0xfffffff02709a850: ldp      q0, q1, [x0, #0x120]
0xfffffff02709a854: ldp      q2, q3, [x0, #0x140]
0xfffffff02709a858: ldp      q4, q5, [x0, #0x160]
0xfffffff02709a85c: ldp      q6, q7, [x0, #0x180]
0xfffffff02709a860: ldp      q8, q9, [x0, #0x1a0]
0xfffffff02709a864: ldp      q10, q11, [x0, #0x1c0]
0xfffffff02709a868: ldp      q12, q13, [x0, #0x1e0]
0xfffffff02709a86c: ldp      q14, q15, [x0, #0x200]
0xfffffff02709a870: ldp      q16, q17, [x0, #0x220]
0xfffffff02709a874: ldp      q18, q19, [x0, #0x240]
0xfffffff02709a878: ldp      q20, q21, [x0, #0x260]
0xfffffff02709a87c: ldp      q22, q23, [x0, #0x280]
0xfffffff02709a880: ldp      q24, q25, [x0, #0x2a0]
0xfffffff02709a884: ldp      q26, q27, [x0, #0x2c0]
0xfffffff02709a888: ldp      q28, q29, [x0, #0x2e0]
0xfffffff02709a88c: ldp      q30, q31, [x0, #0x300]
0xfffffff02709a890: ldr      x2, [x0, #0xf8]
0xfffffff02709a894: msr      SP_EL0, x2
0xfffffff02709a898: ldr      w2, [x0, #0x320]
0xfffffff02709a89c: msr      FPSR, x2
0xfffffff02709a8a0: ldr      w2, [x0, #0x324]
0xfffffff02709a8a4: msr      FPCR, x2
0xfffffff02709a8a8: mrs      x0, S3_6_C15_C11_1
0xfffffff02709a8ac: add      x0, x0, #0xb00
0xfffffff02709a8b0: add      x2, x0, #0x970
0xfffffff02709a8b4: mov      x0, #0x5        ; =5
0xfffffff02709a8b8: <unknown> 
0xfffffff02709a8bc: cmp      x1, #0x1
0xfffffff02709a8c0: b.ne     0xfffffff02709a910 <__text+0x2910>  ; target=0xfffffff02709a910
0xfffffff02709a8c4: add      x10, x8, #0x628
0xfffffff02709a8c8: ldr      x9, [x10]
0xfffffff02709a8cc: msr      S3_6_C15_C1_5, x9
0xfffffff02709a8d0: ldr      x9, [x10, #0x8]
0xfffffff02709a8d4: msr      MDSCR_EL1, x9
0xfffffff02709a8d8: ldr      x9, [x10, #0x10]
0xfffffff02709a8dc: msr      S3_1_C15_C1_5, x9
0xfffffff02709a8e0: ldr      x9, [x10, #0x18]
0xfffffff02709a8e4: msr      S3_4_C15_C0_4, x9
0xfffffff02709a8e8: ldr      x9, [x10, #0x20]
0xfffffff02709a8ec: msr      SCTLR_EL1, x9
0xfffffff02709a8f0: ldr      x9, [x10, #0x28]
0xfffffff02709a8f4: msr      TCR_EL1, x9
0xfffffff02709a8f8: ldr      x9, [x10, #0x30]
0xfffffff02709a8fc: msr      S3_6_C15_C0_5, x9
0xfffffff02709a900: ldr      x9, [x10, #0x38]
0xfffffff02709a904: msr      S3_4_C15_C15_4, x9
0xfffffff02709a908: strb     wzr, [x8, #0x7c8]
0xfffffff02709a90c: b        0xfffffff02709a948 <__text+0x2948>  ; target=0xfffffff02709a948
0xfffffff02709a910: cmp      x1, #0x2
0xfffffff02709a914: b.ne     0xfffffff02709a930 <__text+0x2930>  ; target=0xfffffff02709a930
0xfffffff02709a918: mov      x13, x2
0xfffffff02709a91c: mov      x19, x8
0xfffffff02709a920: mov      x0, x19
0xfffffff02709a924: bl       0xfffffff0270e3ff0 <__start+0x43c68>  ; target=0xfffffff0270e3ff0
0xfffffff02709a928: mov      x8, x19
0xfffffff02709a92c: b        0xfffffff02709a948 <__text+0x2948>  ; target=0xfffffff02709a948
0xfffffff02709a930: cmp      x1, #0x0
0xfffffff02709a934: b.ne     0xfffffff02709a948 <__text+0x2948>  ; target=0xfffffff02709a948
0xfffffff02709a938: mrs      x1, S3_6_C15_C10_5
0xfffffff02709a93c: msr      ESR_EL1, x1
0xfffffff02709a940: mrs      x1, S3_6_C15_C10_7
0xfffffff02709a944: msr      FAR_EL1, x1
0xfffffff02709a948: mov      x1, x20
0xfffffff02709a94c: ldr      x9, [x8, #0x38]
0xfffffff02709a950: cmp      x9, #0x1
0xfffffff02709a954: b.ne     0xfffffff02709a954 <__text+0x2954>  ; target=0xfffffff02709a954
0xfffffff02709a958: ldr      x10, [x8, #0x38]
0xfffffff02709a95c: sub      x10, x10, #0x1
0xfffffff02709a960: str      x10, [x8, #0x38]
0xfffffff02709a964: cmp      x10, #0x2
0xfffffff02709a968: b.hi     0xfffffff02709a968 <__text+0x2968>  ; target=0xfffffff02709a968
0xfffffff02709a96c: cmp      x10, #0x2
0xfffffff02709a970: b.hi     0xfffffff02709a970 <__text+0x2970>  ; target=0xfffffff02709a970
0xfffffff02709a974: b.eq     0xfffffff02709a988 <__text+0x2988>  ; target=0xfffffff02709a988
0xfffffff02709a978: cmp      x10, #0x1
0xfffffff02709a97c: b.eq     0xfffffff02709a990 <__text+0x2990>  ; target=0xfffffff02709a990
0xfffffff02709a980: add      x9, x8, #0x80
0xfffffff02709a984: b        0xfffffff02709a994 <__text+0x2994>  ; target=0xfffffff02709a994
0xfffffff02709a988: add      x9, x8, #0x200
0xfffffff02709a98c: b        0xfffffff02709a994 <__text+0x2994>  ; target=0xfffffff02709a994
0xfffffff02709a990: add      x9, x8, #0x140
0xfffffff02709a994: ldp      x19, x20, [x9]
0xfffffff02709a998: ldp      x21, x22, [x9, #0x10]
0xfffffff02709a99c: ldp      x23, x24, [x9, #0x20]
0xfffffff02709a9a0: ldp      x25, x26, [x9, #0x30]
0xfffffff02709a9a4: ldp      x27, x28, [x9, #0x40]
0xfffffff02709a9a8: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a9ac: ldp      d8, d9, [x9, #0x50]
0xfffffff02709a9b0: ldp      d10, d11, [x9, #0x60]
0xfffffff02709a9b4: ldp      d12, d13, [x9, #0x70]
0xfffffff02709a9b8: ldp      d14, d15, [x9, #0x80]
0xfffffff02709a9bc: ldr      x11, [x9, #0xb0]
0xfffffff02709a9c0: ldr      x17, [x9, #0xa8]
0xfffffff02709a9c4: ldr      x10, [x9, #0xa0]
0xfffffff02709a9c8: msr      SP_EL0, x10
0xfffffff02709a9cc: ldr      x9, [x8, #0x20]
0xfffffff02709a9d0: mov      sp, x9
0xfffffff02709a9d4: mov      x15, x29
0xfffffff02709a9d8: mov      x16, x30
0xfffffff02709a9dc: add      x9, x8, #0x2c0
0xfffffff02709a9e0: ldp      x29, x30, [x9, #0xe8]
0xfffffff02709a9e4: ldr      x14, [x9, #0x100]
0xfffffff02709a9e8: adrp     x8, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff02709a9ec: add      x8, x8, #0x4f8  ; -> 0xfffffff0270914f8
0xfffffff02709a9f0: ldr      x8, [x8]
0xfffffff02709a9f4: ldr      x8, [x8]
0xfffffff02709a9f8: mov      x12, x8
0xfffffff02709a9fc: mrs      x9, CurrentEL
0xfffffff02709aa00: mov      w8, #0x400000   ; =4194304
0xfffffff02709aa04: movk     w8, #0x13c1
0xfffffff02709aa08: orr      x8, x8, x9
0xfffffff02709aa0c: msr      S3_6_C15_C10_3, x8
0xfffffff02709aa10: mrs      x8, S3_6_C15_C10_4
0xfffffff02709aa14: and      x8, x8, #0xfffffffffffffffe
0xfffffff02709aa18: msr      S3_6_C15_C10_4, x8
0xfffffff02709aa1c: adrp     x9, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709aa20: ldr      x9, [x9, #0x4c0]  ; [...] -> 0xfffffff0270904c0
0xfffffff02709aa24: msr      S3_6_C15_C10_6, x9
0xfffffff02709aa28: mov      x0, #0x5        ; =5
0xfffffff02709aa2c: mov      x2, #0x0        ; =0
0xfffffff02709aa30: mov      x3, #0x0        ; =0
0xfffffff02709aa34: mov      x4, #0x0        ; =0
0xfffffff02709aa38: mov      x5, #0x0        ; =0
0xfffffff02709aa3c: mov      x6, #0x0        ; =0
0xfffffff02709aa40: mov      x7, #0x0        ; =0
0xfffffff02709aa44: mov      x8, #0x0        ; =0
0xfffffff02709aa48: mov      x9, #0x0        ; =0
0xfffffff02709aa4c: mov      x10, #0x0       ; =0
0xfffffff02709aa50: mov      x18, #0x0       ; =0
0xfffffff02709aa54: <unknown> 
0xfffffff02709aa58: bti      c
0xfffffff02709aa5c: mrs      x8, S3_6_C15_C11_1
0xfffffff02709aa60: add      x8, x8, #0xb00
0xfffffff02709aa64: ldr      x9, [x8, #0x20]
0xfffffff02709aa68: mov      sp, x9
0xfffffff02709aa6c: mov      x29, #0x0       ; =0
0xfffffff02709aa70: mov      x30, #0x0       ; =0
0xfffffff02709aa74: adrp     x3, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709aa78: add      x3, x3, #0x4b8  ; -> 0xfffffff0270904b8
0xfffffff02709aa7c: ldr      x3, [x3]
0xfffffff02709aa80: msr      S3_6_C15_C10_6, x3
0xfffffff02709aa84: movk     x9, #0x0, lsl #48
0xfffffff02709aa88: movk     x9, #0x0, lsl #32
0xfffffff02709aa8c: movk     x9, #0x0, lsl #16
0xfffffff02709aa90: movk     x9, #0x13c0
0xfffffff02709aa94: msr      S3_6_C15_C10_3, x9
0xfffffff02709aa98: add      x10, x8, #0x628
0xfffffff02709aa9c: mrs      x9, S3_6_C15_C1_5
0xfffffff02709aaa0: str      x9, [x10]
0xfffffff02709aaa4: movk     x9, #0x0, lsl #48
0xfffffff02709aaa8: movk     x9, #0x8004, lsl #32
0xfffffff02709aaac: movk     x9, #0xc, lsl #16
0xfffffff02709aab0: movk     x9, #0x8080
0xfffffff02709aab4: msr      S3_6_C15_C1_5, x9
0xfffffff02709aab8: mrs      x9, MDSCR_EL1
0xfffffff02709aabc: str      x9, [x10, #0x8]
0xfffffff02709aac0: mov      x9, #0x1000     ; =4096
0xfffffff02709aac4: msr      MDSCR_EL1, x9
0xfffffff02709aac8: mrs      x9, S3_1_C15_C1_5
0xfffffff02709aacc: str      x9, [x10, #0x10]
0xfffffff02709aad0: mov      x9, #0x1        ; =1
0xfffffff02709aad4: msr      S3_1_C15_C1_5, x9
0xfffffff02709aad8: mrs      x9, S3_4_C15_C0_4
0xfffffff02709aadc: str      x9, [x10, #0x18]
0xfffffff02709aae0: and      x9, x9, #0xffffffffffffffef
0xfffffff02709aae4: msr      S3_4_C15_C0_4, x9
0xfffffff02709aae8: mrs      x9, SCTLR_EL1
0xfffffff02709aaec: str      x9, [x10, #0x20]
0xfffffff02709aaf0: orr      x9, x9, #0x80000000
0xfffffff02709aaf4: orr      x9, x9, #0x40000000
0xfffffff02709aaf8: orr      x9, x9, #0x8000000
0xfffffff02709aafc: orr      x9, x9, #0x2000
0xfffffff02709ab00: msr      SCTLR_EL1, x9
0xfffffff02709ab04: mrs      x9, TCR_EL1
0xfffffff02709ab08: str      x9, [x10, #0x28]
0xfffffff02709ab0c: and      x9, x9, #0xfeffffffffffffff
0xfffffff02709ab10: msr      TCR_EL1, x9
0xfffffff02709ab14: mrs      x9, S3_6_C15_C0_5
0xfffffff02709ab18: str      x9, [x10, #0x30]
0xfffffff02709ab1c: mov      x9, #0x0        ; =0
0xfffffff02709ab20: msr      S3_6_C15_C0_5, x9
0xfffffff02709ab24: mrs      x9, S3_4_C15_C15_4
0xfffffff02709ab28: str      x9, [x10, #0x38]
0xfffffff02709ab2c: and      x9, x9, #0xfffffffffffffffe
0xfffffff02709ab30: msr      S3_4_C15_C15_4, x9
0xfffffff02709ab34: mov      w9, #0x1        ; =1
0xfffffff02709ab38: strb     w9, [x8, #0x7c8]
0xfffffff02709ab3c: mov      x18, #0x0       ; =0
0xfffffff02709ab40: msr      SP_EL0, xzr
0xfffffff02709ab44: eret     
