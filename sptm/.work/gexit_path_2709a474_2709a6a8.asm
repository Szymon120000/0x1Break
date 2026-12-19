0xfffffff02709a474: pacibsp  
0xfffffff02709a478: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709a47c: mov      x29, sp
0xfffffff02709a480: mov      x11, x0
0xfffffff02709a484: mov      x12, x1
0xfffffff02709a488: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a48c: add      x8, x8, #0xb00
0xfffffff02709a490: add      x9, x8, #0x40
0xfffffff02709a494: ldp      x0, x1, [x9]
0xfffffff02709a498: ldp      x2, x3, [x9, #0x10]
0xfffffff02709a49c: ldp      x4, x5, [x9, #0x20]
0xfffffff02709a4a0: ldp      x6, x7, [x9, #0x30]
0xfffffff02709a4a4: cbnz     x12, 0xfffffff02709a4f0 <__text+0x24f0>  ; target=0xfffffff02709a4f0
0xfffffff02709a4a8: ldr      x9, [x8, #0x38]
0xfffffff02709a4ac: sub      x9, x9, #0x1
0xfffffff02709a4b0: cmp      x9, #0x1
0xfffffff02709a4b4: b.hi     0xfffffff02709a4b4 <__text+0x24b4>  ; target=0xfffffff02709a4b4
0xfffffff02709a4b8: cmp      x9, #0x2
0xfffffff02709a4bc: b.hi     0xfffffff02709a4bc <__text+0x24bc>  ; target=0xfffffff02709a4bc
0xfffffff02709a4c0: b.eq     0xfffffff02709a4d4 <__text+0x24d4>  ; target=0xfffffff02709a4d4
0xfffffff02709a4c4: cmp      x9, #0x1
0xfffffff02709a4c8: b.eq     0xfffffff02709a4dc <__text+0x24dc>  ; target=0xfffffff02709a4dc
0xfffffff02709a4cc: add      x10, x8, #0x80
0xfffffff02709a4d0: b        0xfffffff02709a4e0 <__text+0x24e0>  ; target=0xfffffff02709a4e0
0xfffffff02709a4d4: add      x10, x8, #0x200
0xfffffff02709a4d8: b        0xfffffff02709a4e0 <__text+0x24e0>  ; target=0xfffffff02709a4e0
0xfffffff02709a4dc: add      x10, x8, #0x140
0xfffffff02709a4e0: ldr      x10, [x10, #0xb0]
0xfffffff02709a4e4: and      x10, x10, #0x3c0
0xfffffff02709a4e8: orr      x10, x10, #0x200
0xfffffff02709a4ec: b        0xfffffff02709a4f4 <__text+0x24f4>  ; target=0xfffffff02709a4f4
0xfffffff02709a4f0: mov      x10, #0x3c0     ; =960
0xfffffff02709a4f4: msr      DAIF, x10
0xfffffff02709a4f8: blraaz   x11
0xfffffff02709a4fc: msr      DAIFSet, #0xf
0xfffffff02709a500: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a504: add      x8, x8, #0xb00
0xfffffff02709a508: add      x8, x8, #0x40
0xfffffff02709a50c: stp      x0, x1, [x8]
0xfffffff02709a510: stp      x2, x3, [x8, #0x10]
0xfffffff02709a514: stp      x4, x5, [x8, #0x20]
0xfffffff02709a518: stp      x6, x7, [x8, #0x30]
0xfffffff02709a51c: mov      sp, x29
0xfffffff02709a520: ldp      x29, x30, [sp], #0x10
0xfffffff02709a524: retab      ; RET
0xfffffff02709a528: bti      j
0xfffffff02709a52c: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a530: add      x8, x8, #0xb00
0xfffffff02709a534: ldr      x9, [x8, #0x20]
0xfffffff02709a538: mov      sp, x9
0xfffffff02709a53c: ldr      x9, [x8, #0x38]
0xfffffff02709a540: cmp      x9, #0x1
0xfffffff02709a544: b.ne     0xfffffff02709a544 <__text+0x2544>  ; target=0xfffffff02709a544
0xfffffff02709a548: ldr      x10, [x8, #0x38]
0xfffffff02709a54c: sub      x10, x10, #0x1
0xfffffff02709a550: str      x10, [x8, #0x38]
0xfffffff02709a554: cmp      x10, #0x2
0xfffffff02709a558: b.hi     0xfffffff02709a558 <__text+0x2558>  ; target=0xfffffff02709a558
0xfffffff02709a55c: cmp      x10, #0x2
0xfffffff02709a560: b.hi     0xfffffff02709a560 <__text+0x2560>  ; target=0xfffffff02709a560
0xfffffff02709a564: b.eq     0xfffffff02709a578 <__text+0x2578>  ; target=0xfffffff02709a578
0xfffffff02709a568: cmp      x10, #0x1
0xfffffff02709a56c: b.eq     0xfffffff02709a580 <__text+0x2580>  ; target=0xfffffff02709a580
0xfffffff02709a570: add      x9, x8, #0x80
0xfffffff02709a574: b        0xfffffff02709a584 <__text+0x2584>  ; target=0xfffffff02709a584
0xfffffff02709a578: add      x9, x8, #0x200
0xfffffff02709a57c: b        0xfffffff02709a584 <__text+0x2584>  ; target=0xfffffff02709a584
0xfffffff02709a580: add      x9, x8, #0x140
0xfffffff02709a584: ldp      x19, x20, [x9]
0xfffffff02709a588: ldp      x21, x22, [x9, #0x10]
0xfffffff02709a58c: ldp      x23, x24, [x9, #0x20]
0xfffffff02709a590: ldp      x25, x26, [x9, #0x30]
0xfffffff02709a594: ldp      x27, x28, [x9, #0x40]
0xfffffff02709a598: ldp      x29, x30, [x9, #0x90]
0xfffffff02709a59c: ldp      d8, d9, [x9, #0x50]
0xfffffff02709a5a0: ldp      d10, d11, [x9, #0x60]
0xfffffff02709a5a4: ldp      d12, d13, [x9, #0x70]
0xfffffff02709a5a8: ldp      d14, d15, [x9, #0x80]
0xfffffff02709a5ac: ldr      x10, [x9, #0xb0]
0xfffffff02709a5b0: msr      S3_6_C15_C10_3, x10
0xfffffff02709a5b4: ldr      x11, [x9, #0xa0]
0xfffffff02709a5b8: msr      SP_EL0, x11
0xfffffff02709a5bc: ldr      x11, [x9, #0xa8]
0xfffffff02709a5c0: msr      S3_6_C15_C10_6, x11
0xfffffff02709a5c4: mrs      x9, S3_6_C15_C10_4
0xfffffff02709a5c8: and      x9, x9, #0xfffffffffffffffe
0xfffffff02709a5cc: msr      S3_6_C15_C10_4, x9
0xfffffff02709a5d0: add      x9, x8, #0x40
0xfffffff02709a5d4: ldp      x0, x1, [x9]
0xfffffff02709a5d8: ldp      x2, x3, [x9, #0x10]
0xfffffff02709a5dc: ldp      x4, x5, [x9, #0x20]
0xfffffff02709a5e0: ldp      x6, x7, [x9, #0x30]
0xfffffff02709a5e4: <unknown> 
0xfffffff02709a5e8: bti      j
0xfffffff02709a5ec: msr      PAN, #0x0
0xfffffff02709a5f0: mov      x11, #0x3       ; =3
0xfffffff02709a5f4: mrs      x8, S3_6_C15_C11_1
0xfffffff02709a5f8: add      x8, x8, #0xb00
0xfffffff02709a5fc: add      x9, x8, #0x40
0xfffffff02709a600: stp      x0, x1, [x9]
0xfffffff02709a604: stp      x2, x3, [x9, #0x10]
0xfffffff02709a608: stp      x4, x5, [x9, #0x20]
0xfffffff02709a60c: stp      x6, x7, [x9, #0x30]
0xfffffff02709a610: ldr      x10, [x8, #0x38]
0xfffffff02709a614: cmp      x10, #0x2
0xfffffff02709a618: b.hi     0xfffffff02709a618 <__text+0x2618>  ; target=0xfffffff02709a618
0xfffffff02709a61c: cmp      x10, #0x2
0xfffffff02709a620: b.hi     0xfffffff02709a620 <__text+0x2620>  ; target=0xfffffff02709a620
0xfffffff02709a624: b.eq     0xfffffff02709a638 <__text+0x2638>  ; target=0xfffffff02709a638
0xfffffff02709a628: cmp      x10, #0x1
0xfffffff02709a62c: b.eq     0xfffffff02709a640 <__text+0x2640>  ; target=0xfffffff02709a640
0xfffffff02709a630: add      x9, x8, #0x80
0xfffffff02709a634: b        0xfffffff02709a644 <__text+0x2644>  ; target=0xfffffff02709a644
0xfffffff02709a638: add      x9, x8, #0x200
0xfffffff02709a63c: b        0xfffffff02709a644 <__text+0x2644>  ; target=0xfffffff02709a644
0xfffffff02709a640: add      x9, x8, #0x140
0xfffffff02709a644: stp      x19, x20, [x9]
0xfffffff02709a648: stp      x21, x22, [x9, #0x10]
0xfffffff02709a64c: stp      x23, x24, [x9, #0x20]
0xfffffff02709a650: stp      x25, x26, [x9, #0x30]
0xfffffff02709a654: stp      x27, x28, [x9, #0x40]
0xfffffff02709a658: stp      x29, x30, [x9, #0x90]
0xfffffff02709a65c: stp      d8, d9, [x9, #0x50]
0xfffffff02709a660: stp      d10, d11, [x9, #0x60]
0xfffffff02709a664: stp      d12, d13, [x9, #0x70]
0xfffffff02709a668: stp      d14, d15, [x9, #0x80]
0xfffffff02709a66c: add      x10, x10, #0x1
0xfffffff02709a670: str      x10, [x8, #0x38]
0xfffffff02709a674: mrs      x10, S3_6_C15_C10_6
0xfffffff02709a678: str      x10, [x9, #0xa8]
0xfffffff02709a67c: mrs      x10, S3_6_C15_C10_3
0xfffffff02709a680: str      x10, [x9, #0xb0]
0xfffffff02709a684: ldr      x9, [x8, #0x20]
0xfffffff02709a688: mov      sp, x9
0xfffffff02709a68c: mov      x0, x16
0xfffffff02709a690: mov      x1, x11
0xfffffff02709a694: b        0xfffffff0270e41c4 <__start+0x43e3c>  ; target=0xfffffff0270e41c4
0xfffffff02709a698: mov      x0, #0xdead     ; =57005
0xfffffff02709a69c: wfe      
0xfffffff02709a6a0: b        0xfffffff02709a69c <__text+0x269c>  ; target=0xfffffff02709a69c
0xfffffff02709a6a4: b        0xfffffff0270e3b34 <__start+0x437ac>  ; target=0xfffffff0270e3b34
