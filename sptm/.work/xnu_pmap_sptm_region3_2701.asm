fffffff00a942b80: ret
fffffff00a942b84: pacibsp
fffffff00a942b88: sub	sp, sp, #0x60
fffffff00a942b8c: stp	x22, x21, [sp, #48]
fffffff00a942b90: stp	x20, x19, [sp, #64]
fffffff00a942b94: stp	x29, x30, [sp, #80]
fffffff00a942b98: add	x29, sp, #0x50
fffffff00a942b9c: mov	x20, x2
fffffff00a942ba0: mov	x21, x1
fffffff00a942ba4: mov	x19, x0
fffffff00a942ba8: bl	0xfffffff00a790934                                    ; @0xfffffff00a790934
fffffff00a942bac: cbz	x0, 0xfffffff00a942c3c
fffffff00a942bb0: mov	x22, x0
fffffff00a942bb4: sturb	wzr, [x29, #-33]
fffffff00a942bb8: sub	x1, x29, #0x21
fffffff00a942bbc: bl	0xfffffff00b000304                                    ; @0xfffffff00b000304
fffffff00a942bc0: cbnz	w0, 0xfffffff00a942c64
fffffff00a942bc4: ldurb	w8, [x29, #-33]
fffffff00a942bc8: cmp	w8, #0x1b
fffffff00a942bcc: b.ne	0xfffffff00a942bf4  // b.any
fffffff00a942bd0: mov	x0, x22
fffffff00a942bd4: mov	x1, x21
fffffff00a942bd8: mov	x2, x20
fffffff00a942bdc: bl	0xfffffff00b001254                                    ; @0xfffffff00b001254
fffffff00a942be0: ldp	x29, x30, [sp, #80]
fffffff00a942be4: ldp	x20, x19, [sp, #64]
fffffff00a942be8: ldp	x22, x21, [sp, #48]
fffffff00a942bec: add	sp, sp, #0x60
fffffff00a942bf0: retab
fffffff00a942bf4: cmp	x20, #0x3
fffffff00a942bf8: b.gt	0xfffffff00a942c14
fffffff00a942bfc: cmp	x20, #0x1
fffffff00a942c00: b.eq	0xfffffff00a942c2c  // b.none
fffffff00a942c04: cmp	x20, #0x2
fffffff00a942c08: b.ne	0xfffffff00a942c8c  // b.any
fffffff00a942c0c: strh	w21, [x19]
fffffff00a942c10: b	0xfffffff00a942be0                                     ; @0xfffffff00a942be0
fffffff00a942c14: cmp	x20, #0x4
fffffff00a942c18: b.eq	0xfffffff00a942c34  // b.none
fffffff00a942c1c: cmp	x20, #0x8
fffffff00a942c20: b.ne	0xfffffff00a942c8c  // b.any
fffffff00a942c24: str	x21, [x19]
fffffff00a942c28: b	0xfffffff00a942be0                                     ; @0xfffffff00a942be0
fffffff00a942c2c: strb	w21, [x19]
fffffff00a942c30: b	0xfffffff00a942be0                                     ; @0xfffffff00a942be0
fffffff00a942c34: str	w21, [x19]
fffffff00a942c38: b	0xfffffff00a942be0                                     ; @0xfffffff00a942be0
fffffff00a942c3c: mov	w8, #0x3da1                	// #15777
fffffff00a942c40: adrp	x9, 0xfffffff007054000
fffffff00a942c44: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942c48: adrp	x10, 0xfffffff007055000
fffffff00a942c4c: add	x10, x10, #0x71e                                     ; STR "pmap_iofilter_protected_write" @0xfffffff00705571e
fffffff00a942c50: stp	x9, x8, [sp, #16]
fffffff00a942c54: stp	x10, x19, [sp]
fffffff00a942c58: adrp	x0, 0xfffffff007055000
fffffff00a942c5c: add	x0, x0, #0x6e0                                       ; STR "%s: addr 0x%016llx doesn't have a valid kernel mapping @%s:%d" @0xfffffff0070556e0
fffffff00a942c60: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942c64: mov	w8, #0x59                  	// #89
fffffff00a942c68: adrp	x9, 0xfffffff007058000
fffffff00a942c6c: add	x9, x9, #0x502                                       ; STR "sptm.h" @0xfffffff007058502
fffffff00a942c70: adrp	x10, 0xfffffff007058000
fffffff00a942c74: add	x10, x10, #0x4ee                                     ; STR "sptm_get_frame_type" @0xfffffff0070584ee
fffffff00a942c78: stp	x9, x8, [sp, #16]
fffffff00a942c7c: stp	x10, x22, [sp]
fffffff00a942c80: adrp	x0, 0xfffffff007058000
fffffff00a942c84: add	x0, x0, #0x4ad                                       ; STR "%s: sptm_get_paddr_type returned failure for paddr 0x%llx @%s:%d" @0xfffffff0070584ad
fffffff00a942c88: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942c8c: mov	w8, #0x3dd6                	// #15830
fffffff00a942c90: adrp	x9, 0xfffffff007054000
fffffff00a942c94: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942c98: adrp	x10, 0xfffffff007055000
fffffff00a942c9c: add	x10, x10, #0x71e                                     ; STR "pmap_iofilter_protected_write" @0xfffffff00705571e
fffffff00a942ca0: stp	x9, x8, [sp, #16]
fffffff00a942ca4: stp	x10, x20, [sp]
fffffff00a942ca8: adrp	x0, 0xfffffff007055000
fffffff00a942cac: add	x0, x0, #0x73c                                       ; STR "%s: width %llu not supported @%s:%d" @0xfffffff00705573c
fffffff00a942cb0: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942cb4: bti	c
fffffff00a942cb8: cbz	x0, 0xfffffff00a942d24
fffffff00a942cbc: pacibsp
fffffff00a942cc0: sub	sp, sp, #0x90
fffffff00a942cc4: stp	x29, x30, [sp, #128]
fffffff00a942cc8: add	x29, sp, #0x80
fffffff00a942ccc: movi	v0.2d, #0x0
fffffff00a942cd0: stp	q0, q0, [sp, #32]
fffffff00a942cd4: str	xzr, [sp, #112]
fffffff00a942cd8: stp	q0, q0, [sp, #80]
fffffff00a942cdc: str	q0, [sp, #64]
fffffff00a942ce0: mov	w8, #0xe                   	// #14
fffffff00a942ce4: str	w8, [sp, #32]
fffffff00a942ce8: mov	w8, #0x1                   	// #1
fffffff00a942cec: strb	w8, [sp, #39]
fffffff00a942cf0: adrp	x8, 0xfffffff00700d000
fffffff00a942cf4: ldr	d0, [x8, #3208]
fffffff00a942cf8: stur	d0, [sp, #44]
fffffff00a942cfc: stp	x0, x1, [sp, #8]
fffffff00a942d00: mov	w8, #0x2                   	// #2
fffffff00a942d04: str	x8, [sp]
fffffff00a942d08: add	x0, sp, #0x20
fffffff00a942d0c: bl	0xfffffff00ad23118                                    ; txm_kernel_call
fffffff00a942d10: cmp	w0, #0x0
fffffff00a942d14: cset	w0, eq	// eq = none
fffffff00a942d18: ldp	x29, x30, [sp, #128]
fffffff00a942d1c: add	sp, sp, #0x90
