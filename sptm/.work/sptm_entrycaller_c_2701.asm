fffffff0270e48a0: brk	#0x1
fffffff0270e48a4: pacibsp
fffffff0270e48a8: stp	x20, x19, [sp, #-32]!
fffffff0270e48ac: stp	x29, x30, [sp, #16]
fffffff0270e48b0: add	x29, sp, #0x10
fffffff0270e48b4: mov	x19, x1
fffffff0270e48b8: ldr	x8, [x0, #56]
fffffff0270e48bc: sub	x8, x8, #0x1
fffffff0270e48c0: str	x8, [x0, #56]
fffffff0270e48c4: bl	0xfffffff0270e411c                                    ; @0xfffffff0270e411c
fffffff0270e48c8: mov	x0, #0x5                   	// #5
fffffff0270e48cc: mov	x1, x19
fffffff0270e48d0: adr	x30, 0xfffffff0270e48d8
fffffff0270e48d4: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e48d8: brk	#0x1
fffffff0270e48dc: bti	c
fffffff0270e48e0: mov	x8, x1
fffffff0270e48e4: mov	x0, #0x2                   	// #2
fffffff0270e48e8: mov	x1, x8
fffffff0270e48ec: adr	x30, 0xfffffff0270e48f4
fffffff0270e48f0: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e48f4: brk	#0x1
fffffff0270e48f8: bti	c
fffffff0270e48fc: ldr	x8, [x0, #64]
fffffff0270e4900: str	x8, [x2, #168]
fffffff0270e4904: mov	x0, #0x4                   	// #4
fffffff0270e4908: mov	x1, #0x3000000000000       	// #844424930131968
fffffff0270e490c: adr	x30, 0xfffffff0270e4914
fffffff0270e4910: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e4914: brk	#0x1
fffffff0270e4918: bti	c
fffffff0270e491c: ldp	x8, x9, [x0, #64]
fffffff0270e4920: str	x8, [x2, #168]
fffffff0270e4924: str	x9, [x0, #64]
fffffff0270e4928: mov	x0, #0x3                   	// #3
fffffff0270e492c: mov	x1, #0x2000000000000       	// #562949953421312
fffffff0270e4930: adr	x30, 0xfffffff0270e4938
fffffff0270e4934: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e4938: brk	#0x1
fffffff0270e493c: bti	c
fffffff0270e4940: ldr	x8, [x0, #64]
fffffff0270e4944: str	x8, [x2, #168]
fffffff0270e4948: mov	x0, #0x8                   	// #8
fffffff0270e494c: mov	x1, #0x0                   	// #0
fffffff0270e4950: adr	x30, 0xfffffff0270e4958
fffffff0270e4954: b	0xfffffff0270e30cc                                     ; @0xfffffff0270e30cc
fffffff0270e4958: brk	#0x1
fffffff0270e495c: bti	c
fffffff0270e4960: mov	x8, x1
fffffff0270e4964: mov	x0, x8
fffffff0270e4968: mov	x1, #0x0                   	// #0
fffffff0270e496c: adr	x30, 0xfffffff0270e4974
fffffff0270e4970: b	0xfffffff0270e3b34                                     ; @0xfffffff0270e3b34
fffffff0270e4974: brk	#0x1
fffffff0270e4978: pacibsp
fffffff0270e497c: stp	x28, x27, [sp, #-96]!
fffffff0270e4980: stp	x26, x25, [sp, #16]
fffffff0270e4984: stp	x24, x23, [sp, #32]
fffffff0270e4988: stp	x22, x21, [sp, #48]
fffffff0270e498c: stp	x20, x19, [sp, #64]
fffffff0270e4990: stp	x29, x30, [sp, #80]
fffffff0270e4994: add	x29, sp, #0x50
fffffff0270e4998: sub	sp, sp, #0x1f0
fffffff0270e499c: ubfiz	x19, x0, #14, #32
