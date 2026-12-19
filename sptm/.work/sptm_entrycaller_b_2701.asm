fffffff0270e43c0: mov	w9, #0xcf1                 	// #3313
fffffff0270e43c4: b	0xfffffff0270e4418                                     ; @0xfffffff0270e4418
fffffff0270e43c8: adrp	x8, 0xfffffff02701f000
fffffff0270e43cc: add	x8, x8, #0x578                                       ; ADDR 0xfffffff02701f578
fffffff0270e43d0: ldr	x10, [x8, x2, lsl #3]
fffffff0270e43d4: cmp	w9, #0x4
fffffff0270e43d8: stur	x10, [x29, #-56]
fffffff0270e43dc: b.hi	0xfffffff0270e445c  // b.pmore
fffffff0270e43e0: mov	x23, x0
fffffff0270e43e4: ubfx	x9, x0, #48, #3
fffffff0270e43e8: ldr	x22, [x8, x9, lsl #3]
fffffff0270e43ec: and	w0, w21, #0xff
fffffff0270e43f0: bl	0xfffffff0270e2e9c                                    ; @0xfffffff0270e2e9c
fffffff0270e43f4: mov	x8, x21
fffffff0270e43f8: mov	x21, x0
fffffff0270e43fc: and	w0, w8, #0xff
fffffff0270e4400: and	w1, w23, #0xff
fffffff0270e4404: bl	0xfffffff0270e3070                                    ; @0xfffffff0270e3070
fffffff0270e4408: stp	x21, x0, [sp, #56]
fffffff0270e440c: stp	x20, x22, [sp, #40]
fffffff0270e4410: str	x19, [sp, #32]
fffffff0270e4414: mov	w9, #0xcfc                 	// #3324
fffffff0270e4418: adrp	x10, 0xfffffff027014000
fffffff0270e441c: add	x10, x10, #0x45c                                     ; STR "dispatch.c" @0xfffffff02701445c
fffffff0270e4420: ldur	x8, [x29, #-56]
fffffff0270e4424: stp	x9, x8, [sp, #16]
fffffff0270e4428: adrp	x8, 0xfffffff027014000
fffffff0270e442c: add	x8, x8, #0xd27                                       ; STR "dispatch_cmd_handler" @0xfffffff027014d27
fffffff0270e4430: adrp	x2, 0xfffffff027014000
fffffff0270e4434: add	x2, x2, #0xdd2                                       ; ADDR 0xfffffff027014dd2
fffffff0270e4438: stp	x8, x10, [sp]
fffffff0270e443c: mov	w0, #0x2b                  	// #43
fffffff0270e4440: bl	0xfffffff0270f47f4                                    ; @0xfffffff0270f47f4
fffffff0270e4444: mov	x22, x0
fffffff0270e4448: b	0xfffffff0270e4334                                     ; @0xfffffff0270e4334
fffffff0270e444c: mov	x23, x0
fffffff0270e4450: adrp	x22, 0xfffffff027014000
fffffff0270e4454: add	x22, x22, #0xe92                                     ; STR "INVALID_DOMAIN_ID" @0xfffffff027014e92
fffffff0270e4458: b	0xfffffff0270e4398                                     ; @0xfffffff0270e4398
fffffff0270e445c: mov	x23, x0
fffffff0270e4460: adrp	x22, 0xfffffff027014000
fffffff0270e4464: add	x22, x22, #0xe92                                     ; STR "INVALID_DOMAIN_ID" @0xfffffff027014e92
fffffff0270e4468: b	0xfffffff0270e43ec                                     ; @0xfffffff0270e43ec
fffffff0270e446c: bl	0xfffffff0270e4168                                    ; @0xfffffff0270e4168
fffffff0270e4470: mov	x0, #0x0                   	// #0
fffffff0270e4474: mov	x1, #0x0                   	// #0
fffffff0270e4478: adr	x30, 0xfffffff0270e4480
fffffff0270e447c: b	0xfffffff02709a528                                     ; @0xfffffff02709a528
fffffff0270e4480: brk	#0x1
fffffff0270e4484: bti	c
fffffff0270e4488: ldrh	w8, [x3, #5304]
fffffff0270e448c: adrp	x9, 0xfffffff027100000
fffffff0270e4490: add	x9, x9, #0xc                                         ; ADDR 0xfffffff02710000c
fffffff0270e4494: ldarh	w9, [x9]
fffffff0270e4498: cmp	w2, #0x1
fffffff0270e449c: b.ne	0xfffffff0270e44c8  // b.any
fffffff0270e44a0: cmp	w8, w9
fffffff0270e44a4: b.ne	0xfffffff0270e44c8  // b.any
fffffff0270e44a8: cbz	w1, 0xfffffff0270e44dc
fffffff0270e44ac: cmp	w1, #0x4
fffffff0270e44b0: b.eq	0xfffffff0270e44f4  // b.none
fffffff0270e44b4: pacibsp
fffffff0270e44b8: stp	x29, x30, [sp, #-16]!
fffffff0270e44bc: mov	x29, sp
fffffff0270e44c0: mov	x0, x1
fffffff0270e44c4: bl	0xfffffff0270f4a24                                    ; @0xfffffff0270f4a24
fffffff0270e44c8: mov	x0, #0xb                   	// #11
fffffff0270e44cc: mov	x1, #0x0                   	// #0
fffffff0270e44d0: adr	x30, 0xfffffff0270e44d8
fffffff0270e44d4: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e44d8: brk	#0x1
fffffff0270e44dc: mov	x8, x0
fffffff0270e44e0: mov	x0, x8
fffffff0270e44e4: mov	x1, #0x0                   	// #0
fffffff0270e44e8: adr	x30, 0xfffffff0270e44f0
fffffff0270e44ec: b	0xfffffff0270e3b34                                     ; @0xfffffff0270e3b34
fffffff0270e44f0: brk	#0x1
fffffff0270e44f4: ldr	x8, [x3, #2880]
fffffff0270e44f8: str	x8, [x4, #168]
fffffff0270e44fc: mov	x0, #0xa                   	// #10
fffffff0270e4500: mov	x1, #0x0                   	// #0
fffffff0270e4504: adr	x30, 0xfffffff0270e450c
fffffff0270e4508: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e450c: brk	#0x1
fffffff0270e4510: pacibsp
fffffff0270e4514: sub	sp, sp, #0x40
fffffff0270e4518: stp	x29, x30, [sp, #48]
fffffff0270e451c: add	x29, sp, #0x30
fffffff0270e4520: ldp	x8, x9, [x0, #56]
fffffff0270e4524: sub	x8, x8, #0x1
fffffff0270e4528: str	x8, [x0, #56]
fffffff0270e452c: and	w10, w9, #0xff
fffffff0270e4530: strb	w9, [x0, #1568]
fffffff0270e4534: tst	x9, #0xfc
fffffff0270e4538: b.ne	0xfffffff0270e4598  // b.any
fffffff0270e453c: cmp	x8, #0x1
fffffff0270e4540: b.eq	0xfffffff0270e461c  // b.none
fffffff0270e4544: cmp	w10, #0x3
fffffff0270e4548: b.hi	0xfffffff0270e45ec  // b.pmore
fffffff0270e454c: and	x10, x9, #0x3
fffffff0270e4550: adrp	x11, 0xfffffff027023000
fffffff0270e4554: add	x11, x11, #0xb00                                     ; ADDR 0xfffffff027023b00
fffffff0270e4558: ldr	x10, [x11, x10, lsl #3]
fffffff0270e455c: ldrb	w11, [x0, #48]
