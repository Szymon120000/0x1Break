fffffff02709a5c0: msr	s3_6_c15_c10_6, x11
fffffff02709a5c4: mrs	x9, s3_6_c15_c10_4
fffffff02709a5c8: and	x9, x9, #0xfffffffffffffffe
fffffff02709a5cc: msr	s3_6_c15_c10_4, x9
fffffff02709a5d0: add	x9, x8, #0x40
fffffff02709a5d4: ldp	x0, x1, [x9]
fffffff02709a5d8: ldp	x2, x3, [x9, #16]
fffffff02709a5dc: ldp	x4, x5, [x9, #32]
fffffff02709a5e0: ldp	x6, x7, [x9, #48]
fffffff02709a5e4: .inst	0x00201400 ; undefined
fffffff02709a5e8: bti	j
fffffff02709a5ec: msr	pan, #0x0
fffffff02709a5f0: mov	x11, #0x3                   	// #3
fffffff02709a5f4: mrs	x8, s3_6_c15_c11_1
fffffff02709a5f8: add	x8, x8, #0xb00
fffffff02709a5fc: add	x9, x8, #0x40
fffffff02709a600: stp	x0, x1, [x9]
fffffff02709a604: stp	x2, x3, [x9, #16]
fffffff02709a608: stp	x4, x5, [x9, #32]
fffffff02709a60c: stp	x6, x7, [x9, #48]
fffffff02709a610: ldr	x10, [x8, #56]
fffffff02709a614: cmp	x10, #0x2
fffffff02709a618: b.hi	0xfffffff02709a618  // b.pmore
fffffff02709a61c: cmp	x10, #0x2
fffffff02709a620: b.hi	0xfffffff02709a620  // b.pmore
fffffff02709a624: b.eq	0xfffffff02709a638  // b.none
fffffff02709a628: cmp	x10, #0x1
fffffff02709a62c: b.eq	0xfffffff02709a640  // b.none
fffffff02709a630: add	x9, x8, #0x80
fffffff02709a634: b	0xfffffff02709a644                                     ; @0xfffffff02709a644
fffffff02709a638: add	x9, x8, #0x200
fffffff02709a63c: b	0xfffffff02709a644                                     ; @0xfffffff02709a644
fffffff02709a640: add	x9, x8, #0x140
fffffff02709a644: stp	x19, x20, [x9]
fffffff02709a648: stp	x21, x22, [x9, #16]
fffffff02709a64c: stp	x23, x24, [x9, #32]
fffffff02709a650: stp	x25, x26, [x9, #48]
fffffff02709a654: stp	x27, x28, [x9, #64]
fffffff02709a658: stp	x29, x30, [x9, #144]
fffffff02709a65c: stp	d8, d9, [x9, #80]
fffffff02709a660: stp	d10, d11, [x9, #96]
fffffff02709a664: stp	d12, d13, [x9, #112]
fffffff02709a668: stp	d14, d15, [x9, #128]
fffffff02709a66c: add	x10, x10, #0x1
fffffff02709a670: str	x10, [x8, #56]
fffffff02709a674: mrs	x10, s3_6_c15_c10_6
fffffff02709a678: str	x10, [x9, #168]
fffffff02709a67c: mrs	x10, s3_6_c15_c10_3
fffffff02709a680: str	x10, [x9, #176]
fffffff02709a684: ldr	x9, [x8, #32]
fffffff02709a688: mov	sp, x9
fffffff02709a68c: mov	x0, x16
fffffff02709a690: mov	x1, x11
fffffff02709a694: b	0xfffffff0270e41c4                                     ; @0xfffffff0270e41c4
fffffff02709a698: mov	x0, #0xdead                	// #57005
fffffff02709a69c: wfe
fffffff02709a6a0: b	0xfffffff02709a69c                                     ; @0xfffffff02709a69c
fffffff02709a6a4: b	0xfffffff0270e3b34                                     ; @0xfffffff0270e3b34
fffffff02709a6a8: bti	j
fffffff02709a6ac: mrs	x0, s3_6_c15_c11_1
fffffff02709a6b0: add	x0, x0, #0xb00
fffffff02709a6b4: add	x0, x0, #0x2c0
fffffff02709a6b8: add	x1, x0, #0x10
fffffff02709a6bc: mov	sp, x1
fffffff02709a6c0: ldp	x4, x5, [x0, #32]
fffffff02709a6c4: ldp	x6, x7, [x0, #48]
fffffff02709a6c8: ldp	x8, x9, [x0, #64]
fffffff02709a6cc: ldp	x10, x11, [x0, #80]
fffffff02709a6d0: ldp	x12, x13, [x0, #96]
fffffff02709a6d4: ldp	x14, x15, [x0, #112]
fffffff02709a6d8: ldp	x16, x17, [x0, #128]
fffffff02709a6dc: ldp	x18, x19, [x0, #144]
fffffff02709a6e0: ldp	x20, x21, [x0, #160]
fffffff02709a6e4: ldp	x22, x23, [x0, #176]
fffffff02709a6e8: ldp	x24, x25, [x0, #192]
fffffff02709a6ec: ldp	x26, x27, [x0, #208]
fffffff02709a6f0: ldp	x28, x29, [x0, #224]
fffffff02709a6f4: ldr	x30, [x0, #240]
fffffff02709a6f8: ldp	q0, q1, [x0, #288]
fffffff02709a6fc: ldp	q2, q3, [x0, #320]
fffffff02709a700: ldp	q4, q5, [x0, #352]
fffffff02709a704: ldp	q6, q7, [x0, #384]
fffffff02709a708: ldp	q8, q9, [x0, #416]
fffffff02709a70c: ldp	q10, q11, [x0, #448]
fffffff02709a710: ldp	q12, q13, [x0, #480]
fffffff02709a714: ldp	q14, q15, [x0, #512]
fffffff02709a718: ldp	q16, q17, [x0, #544]
fffffff02709a71c: ldp	q18, q19, [x0, #576]
