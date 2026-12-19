fffffff0270e41c0: b	0xfffffff0270e4178                                     ; @0xfffffff0270e4178
fffffff0270e41c4: pacibsp
fffffff0270e41c8: sub	sp, sp, #0x90
fffffff0270e41cc: stp	x24, x23, [sp, #80]
fffffff0270e41d0: stp	x22, x21, [sp, #96]
fffffff0270e41d4: stp	x20, x19, [sp, #112]
fffffff0270e41d8: stp	x29, x30, [sp, #128]
fffffff0270e41dc: add	x29, sp, #0x80
fffffff0270e41e0: mov	x19, x1
fffffff0270e41e4: mrs	x8, s3_6_c15_c8_0
fffffff0270e41e8: cbz	x8, 0xfffffff0270e42ec
fffffff0270e41ec: mrs	x3, s3_6_c15_c11_1
fffffff0270e41f0: cmp	w19, #0x8
fffffff0270e41f4: b.cs	0xfffffff0270e42f8  // b.hs, b.nlast
fffffff0270e41f8: mov	w9, w19
fffffff0270e41fc: adrp	x8, 0xfffffff027091000
fffffff0270e4200: add	x8, x8, #0xfb0                                       ; STR ".d" @0xfffffff027091fb0
fffffff0270e4204: add	x8, x8, x9, lsl #6
fffffff0270e4208: ldrb	w2, [x8, #32]
fffffff0270e420c: cmp	x2, #0x3
fffffff0270e4210: b.ne	0xfffffff0270e421c  // b.any
fffffff0270e4214: mrs	x10, s3_6_c15_c10_0
fffffff0270e4218: b	0xfffffff0270e4220                                     ; @0xfffffff0270e4220
fffffff0270e421c: mrs	x10, sp_el0
fffffff0270e4220: ldr	x8, [x3, #2872]
fffffff0270e4224: sub	x11, x8, #0x1
fffffff0270e4228: cmp	x11, #0x3
fffffff0270e422c: b.cs	0xfffffff0270e42cc  // b.hs, b.nlast
fffffff0270e4230: add	x8, x3, #0xb00
fffffff0270e4234: lsr	x20, x0, #56
fffffff0270e4238: mov	w12, #0xc0                  	// #192
fffffff0270e423c: mov	x13, #0x80                  	// #128
fffffff0270e4240: madd	x11, x11, x12, x13
fffffff0270e4244: add	x4, x8, x11
fffffff0270e4248: eor	x16, x8, x4
fffffff0270e424c: tst	x16, #0xffc0000000000000
fffffff0270e4250: b.eq	0xfffffff0270e4258  // b.none
fffffff0270e4254: movk	x4, #0xc8a2, lsl #48
fffffff0270e4258: str	x10, [x4, #160]
fffffff0270e425c: str	x9, [x4, #184]
fffffff0270e4260: cmp	x20, #0x2
fffffff0270e4264: b.ne	0xfffffff0270e4270  // b.any
fffffff0270e4268: cmp	w2, #0x1
fffffff0270e426c: b.eq	0xfffffff0270e446c  // b.none
fffffff0270e4270: adrp	x9, 0xfffffff027100000
fffffff0270e4274: add	x9, x9, #0xc                                         ; ADDR 0xfffffff02710000c
fffffff0270e4278: ldarh	w9, [x9]
fffffff0270e427c: cmp	w9, #0x8, lsl #12
fffffff0270e4280: b.ne	0xfffffff0270e42e4  // b.any
fffffff0270e4284: ubfx	x9, x0, #48, #8
fffffff0270e4288: lsr	x21, x0, #32
fffffff0270e428c: cmp	w2, #0x5
fffffff0270e4290: b.cs	0xfffffff0270e4310  // b.hs, b.nlast
fffffff0270e4294: cmp	x20, #0x7
fffffff0270e4298: b.cs	0xfffffff0270e4374  // b.hs, b.nlast
fffffff0270e429c: lsl	x10, x2, #6
fffffff0270e42a0: sub	x10, x10, x2, lsl #3
fffffff0270e42a4: adrp	x11, 0xfffffff02701f000
fffffff0270e42a8: add	x11, x11, #0x460                                     ; ADDR 0xfffffff02701f460
fffffff0270e42ac: add	x12, x11, x10
fffffff0270e42b0: ldr	x10, [x12, x20, lsl #3]
fffffff0270e42b4: cbz	x10, 0xfffffff0270e43c8
fffffff0270e42b8: mov	x1, x0
fffffff0270e42bc: mov	x0, x8
fffffff0270e42c0: mov	x2, x4
fffffff0270e42c4: mov	x17, #0xc231                	// #49713
fffffff0270e42c8: blraa	x10, x17
fffffff0270e42cc: adrp	x9, 0xfffffff027014000
fffffff0270e42d0: add	x9, x9, #0xcf5                                       ; STR "get_callee_state" @0xfffffff027014cf5
fffffff0270e42d4: stp	x9, x8, [sp]
fffffff0270e42d8: adrp	x0, 0xfffffff027014000
fffffff0270e42dc: add	x0, x0, #0xca9                                       ; ADDR 0xfffffff027014ca9
fffffff0270e42e0: bl	0xfffffff0270f47b4                                    ; @0xfffffff0270f47b4
fffffff0270e42e4: mov	x1, x20
fffffff0270e42e8: bl	0xfffffff0270e4484                                    ; @0xfffffff0270e4484
fffffff0270e42ec: mrs	x3, tpidr_el2
fffffff0270e42f0: cmp	w19, #0x8
fffffff0270e42f4: b.cc	0xfffffff0270e41f8  // b.lo, b.ul, b.last
fffffff0270e42f8: adrp	x8, 0xfffffff027014000
fffffff0270e42fc: add	x8, x8, #0xd27                                       ; STR "dispatch_cmd_handler" @0xfffffff027014d27
fffffff0270e4300: stp	x8, x19, [sp]
fffffff0270e4304: adrp	x0, 0xfffffff027014000
fffffff0270e4308: add	x0, x0, #0xd06                                       ; STR "%s: Invalid calling_exec_mode %u" @0xfffffff027014d06
fffffff0270e430c: bl	0xfffffff0270f47b4                                    ; @0xfffffff0270f47b4
fffffff0270e4310: adrp	x23, 0xfffffff027014000
fffffff0270e4314: add	x23, x23, #0xe92                                     ; STR "INVALID_DOMAIN_ID" @0xfffffff027014e92
fffffff0270e4318: cmp	w9, #0x4
fffffff0270e431c: b.hi	0xfffffff0270e4444  // b.pmore
fffffff0270e4320: mov	x22, x0
fffffff0270e4324: ubfx	x8, x0, #48, #3
fffffff0270e4328: adrp	x9, 0xfffffff02701f000
fffffff0270e432c: add	x9, x9, #0x578                                       ; ADDR 0xfffffff02701f578
fffffff0270e4330: ldr	x23, [x9, x8, lsl #3]
fffffff0270e4334: and	w0, w21, #0xff
fffffff0270e4338: bl	0xfffffff0270e2e9c                                    ; @0xfffffff0270e2e9c
fffffff0270e433c: mov	x20, x0
fffffff0270e4340: and	w0, w21, #0xff
fffffff0270e4344: and	w1, w22, #0xff
fffffff0270e4348: bl	0xfffffff0270e3070                                    ; @0xfffffff0270e3070
fffffff0270e434c: stp	x20, x0, [sp, #32]
fffffff0270e4350: adrp	x9, 0xfffffff027014000
fffffff0270e4354: add	x9, x9, #0xd27                                       ; STR "dispatch_cmd_handler" @0xfffffff027014d27
fffffff0270e4358: stp	x19, x23, [sp, #16]
fffffff0270e435c: adrp	x8, 0xfffffff027014000
fffffff0270e4360: add	x8, x8, #0xe92                                       ; STR "INVALID_DOMAIN_ID" @0xfffffff027014e92
fffffff0270e4364: stp	x9, x8, [sp]
fffffff0270e4368: adrp	x0, 0xfffffff027014000
fffffff0270e436c: add	x0, x0, #0xd3c                                       ; STR "%s: [SPTM Dispatch] Invalid calling domain in dispatch_cmd_handler. calling_domain: %s, calling_exec_mode: %d, domain: %" @0xfffffff027014d3c
fffffff0270e4370: bl	0xfffffff0270f47b4                                    ; @0xfffffff0270f47b4
fffffff0270e4374: adrp	x8, 0xfffffff02701f000
fffffff0270e4378: add	x8, x8, #0x578                                       ; ADDR 0xfffffff02701f578
fffffff0270e437c: ldr	x10, [x8, x2, lsl #3]
fffffff0270e4380: cmp	w9, #0x4
fffffff0270e4384: stur	x10, [x29, #-56]
fffffff0270e4388: b.hi	0xfffffff0270e444c  // b.pmore
fffffff0270e438c: mov	x23, x0
fffffff0270e4390: ubfx	x9, x0, #48, #3
fffffff0270e4394: ldr	x22, [x8, x9, lsl #3]
fffffff0270e4398: and	w0, w21, #0xff
fffffff0270e439c: bl	0xfffffff0270e2e9c                                    ; @0xfffffff0270e2e9c
fffffff0270e43a0: mov	x8, x21
fffffff0270e43a4: mov	x21, x0
fffffff0270e43a8: and	w0, w8, #0xff
fffffff0270e43ac: and	w1, w23, #0xff
fffffff0270e43b0: bl	0xfffffff0270e3070                                    ; @0xfffffff0270e3070
fffffff0270e43b4: stp	x21, x0, [sp, #56]
fffffff0270e43b8: stp	x20, x22, [sp, #40]
fffffff0270e43bc: str	x19, [sp, #32]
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
