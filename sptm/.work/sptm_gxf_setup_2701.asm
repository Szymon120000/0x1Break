fffffff0270a4ac0: isb
fffffff0270a4ac4: add	x30, x30, x22
fffffff0270a4ac8: sub	x30, x30, x23
fffffff0270a4acc: add	x0, x21, x22
fffffff0270a4ad0: sub	x0, x0, x23
fffffff0270a4ad4: mov	x1, x27
fffffff0270a4ad8: ret
fffffff0270a4adc: bti	c
fffffff0270a4ae0: b	0xfffffff0270a4ae8                                     ; @0xfffffff0270a4ae8
fffffff0270a4ae4: b	0xfffffff0270a4ae4                                     ; @0xfffffff0270a4ae4
fffffff0270a4ae8: bti	c
fffffff0270a4aec: movk	x0, #0x0, lsl #48
fffffff0270a4af0: movk	x0, #0x0, lsl #32
fffffff0270a4af4: movk	x0, #0x0, lsl #16
fffffff0270a4af8: movk	x0, #0x1
fffffff0270a4afc: msr	s3_6_c15_c1_0, x0
fffffff0270a4b00: tlbi	vmalle1
fffffff0270a4b04: dsb	nsh
fffffff0270a4b08: isb
fffffff0270a4b0c: movk	x0, #0x2020, lsl #48
fffffff0270a4b10: movk	x0, #0xa52a, lsl #32
fffffff0270a4b14: movk	x0, #0x302a, lsl #16
fffffff0270a4b18: movk	x0, #0xbaf5
fffffff0270a4b1c: mrs	x1, s3_6_c15_c1_6
fffffff0270a4b20: cmp	x0, x1
fffffff0270a4b24: b.ne	0xfffffff0270a4b24  // b.any
fffffff0270a4b28: movk	x0, #0x2010, lsl #48
fffffff0270a4b2c: movk	x0, #0x20, lsl #32
fffffff0270a4b30: movk	x0, #0x3010, lsl #16
fffffff0270a4b34: movk	x0, #0x0
fffffff0270a4b38: msr	s3_6_c15_c1_5, x0
fffffff0270a4b3c: movk	x0, #0x0, lsl #48
fffffff0270a4b40: movk	x0, #0x0, lsl #32
fffffff0270a4b44: movk	x0, #0x4, lsl #16
fffffff0270a4b48: movk	x0, #0x10
fffffff0270a4b4c: msr	s3_6_c15_c3_1, x0
fffffff0270a4b50: movk	x0, #0x0, lsl #48
fffffff0270a4b54: movk	x0, #0x0, lsl #32
fffffff0270a4b58: movk	x0, #0x0, lsl #16
fffffff0270a4b5c: movk	x0, #0xfb
fffffff0270a4b60: msr	s3_6_c15_c1_0, x0
fffffff0270a4b64: isb
fffffff0270a4b68: tlbi	vmalle1
fffffff0270a4b6c: dsb	sy
fffffff0270a4b70: isb
fffffff0270a4b74: ret
fffffff0270a4b78: msr	s3_6_c15_c11_1, x0
fffffff0270a4b7c: adrp	x2, 0xfffffff027106000
fffffff0270a4b80: add	x2, x2, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270a4b84: ldr	x2, [x2]
fffffff0270a4b88: tst	x2, #0x400000
fffffff0270a4b8c: b.ne	0xfffffff0270a4ba8  // b.any
fffffff0270a4b90: movk	x0, #0x2020, lsl #48
fffffff0270a4b94: movk	x0, #0xa52a, lsl #32
fffffff0270a4b98: movk	x0, #0x302a, lsl #16
fffffff0270a4b9c: movk	x0, #0xcae6
fffffff0270a4ba0: msr	s3_6_c15_c1_6, x0
fffffff0270a4ba4: b	0xfffffff0270a4bd0                                     ; @0xfffffff0270a4bd0
fffffff0270a4ba8: movk	x0, #0x2020, lsl #48
fffffff0270a4bac: movk	x0, #0xa52a, lsl #32
fffffff0270a4bb0: movk	x0, #0x302a, lsl #16
fffffff0270a4bb4: movk	x0, #0xbae6
fffffff0270a4bb8: msr	s3_6_c15_c1_6, x0
fffffff0270a4bbc: movk	x0, #0x0, lsl #48
fffffff0270a4bc0: movk	x0, #0x0, lsl #32
fffffff0270a4bc4: movk	x0, #0x0, lsl #16
fffffff0270a4bc8: movk	x0, #0xff
fffffff0270a4bcc: msr	s3_6_c15_c1_0, x0
fffffff0270a4bd0: isb
fffffff0270a4bd4: tlbi	vmalle1
fffffff0270a4bd8: dsb	ish
fffffff0270a4bdc: ic	iallu
fffffff0270a4be0: msr	spsel, #0x0
fffffff0270a4be4: mov	sp, x1
fffffff0270a4be8: adrp	x0, 0xfffffff0270a1000
fffffff0270a4bec: add	x0, x0, #0x0                                         ; ADDR 0xfffffff0270a1000
fffffff0270a4bf0: msr	s3_6_c15_c10_2, x0
fffffff0270a4bf4: isb
fffffff0270a4bf8: msr	pan, #0x0
fffffff0270a4bfc: ret
fffffff0270a4c00: bti	c
fffffff0270a4c04: mov	x1, #0x1                   	// #1
fffffff0270a4c08: msr	s3_6_c15_c1_2, x1
fffffff0270a4c0c: adrp	x1, 0xfffffff0270b1000
fffffff0270a4c10: add	x1, x1, #0xaa8                                       ; ADDR 0xfffffff0270b1aa8
fffffff0270a4c14: msr	s3_6_c15_c8_2, x1
fffffff0270a4c18: adrp	x1, 0xfffffff0270a4000
fffffff0270a4c1c: add	x1, x1, #0xb78                                       ; ADDR 0xfffffff0270a4b78
fffffff0270a4c20: msr	s3_6_c15_c8_1, x1
fffffff0270a4c24: isb
fffffff0270a4c28: mov	x1, sp
fffffff0270a4c2c: .inst	0x00201420 ; undefined
fffffff0270a4c30: bti	c
fffffff0270a4c34: msr	spsel, #0x1
fffffff0270a4c38: mov	sp, x0
fffffff0270a4c3c: msr	spsel, #0x0
fffffff0270a4c40: adrp	x2, 0xfffffff0270b1000
fffffff0270a4c44: add	x2, x2, #0xaa8                                       ; ADDR 0xfffffff0270b1aa8
fffffff0270a4c48: msr	s3_6_c15_c8_2, x2
fffffff0270a4c4c: adrp	x2, 0xfffffff02709a000
fffffff0270a4c50: add	x2, x2, #0x5e8                                       ; ADDR 0xfffffff02709a5e8
fffffff0270a4c54: msr	s3_6_c15_c8_1, x2
fffffff0270a4c58: adrp	x2, 0xfffffff0270f8000
fffffff0270a4c5c: add	x2, x2, #0x0                                         ; ADDR 0xfffffff0270f8000
fffffff0270a4c60: msr	s3_6_c15_c10_2, x2
fffffff0270a4c64: isb
fffffff0270a4c68: movk	x0, #0x0, lsl #48
fffffff0270a4c6c: movk	x0, #0x0, lsl #32
fffffff0270a4c70: movk	x0, #0x0, lsl #16
fffffff0270a4c74: movk	x0, #0x2f
fffffff0270a4c78: adrp	x1, 0xfffffff027092000
fffffff0270a4c7c: add	x1, x1, #0x1b0                                       ; ADDR 0xfffffff0270921b0
fffffff0270a4c80: ldrb	w1, [x1]
fffffff0270a4c84: cbnz	w1, 0xfffffff0270a4c98
fffffff0270a4c88: msr	s3_6_c15_c15_1, xzr
fffffff0270a4c8c: msr	s3_6_c15_c15_2, xzr
fffffff0270a4c90: msr	s3_6_c15_c15_3, xzr
fffffff0270a4c94: orr	x0, x0, #0x40
fffffff0270a4c98: msr	s3_6_c15_c1_2, x0
fffffff0270a4c9c: isb
fffffff0270a4ca0: ret
fffffff0270a4ca4: udf	#0
fffffff0270a4ca8: .inst	0xfeedfacf ; undefined
fffffff0270a4cac: .inst	0xfeedface ; undefined
fffffff0270a4cb0: bti	c
fffffff0270a4cb4: dsb	sy
fffffff0270a4cb8: ret
fffffff0270a4cbc: bti	c
fffffff0270a4cc0: mov	x9, #0x7f                  	// #127
fffffff0270a4cc4: and	x2, x0, x9
fffffff0270a4cc8: bic	x0, x0, x9
fffffff0270a4ccc: add	x1, x1, x2
fffffff0270a4cd0: sub	x1, x1, #0x1
fffffff0270a4cd4: lsr	x1, x1, #7
fffffff0270a4cd8: dc	civac, x0
fffffff0270a4cdc: add	x0, x0, #0x80
fffffff0270a4ce0: subs	x1, x1, #0x1
fffffff0270a4ce4: b.pl	0xfffffff0270a4cd8  // b.nfrst
fffffff0270a4ce8: ret
fffffff0270a4cec: pacibsp
fffffff0270a4cf0: stp	x29, x30, [sp, #-16]!
fffffff0270a4cf4: mov	x29, sp
fffffff0270a4cf8: .inst	0x00201462 ; undefined
fffffff0270a4cfc: isb
fffffff0270a4d00: mrs	x15, mpidr_el1
fffffff0270a4d04: ands	x15, x15, #0x70000
fffffff0270a4d08: cset	x15, eq	// eq = none
fffffff0270a4d0c: cbz	x15, 0xfffffff0270a4d18
fffffff0270a4d10: mrs	x14, s3_0_c15_c4_1
fffffff0270a4d14: b	0xfffffff0270a4d1c                                     ; @0xfffffff0270a4d1c
fffffff0270a4d18: mrs	x14, s3_0_c15_c4_0
fffffff0270a4d1c: and	x14, x14, #0xfffffffffffff7ff
fffffff0270a4d20: cbz	x15, 0xfffffff0270a4d2c
fffffff0270a4d24: msr	s3_0_c15_c4_1, x14
fffffff0270a4d28: b	0xfffffff0270a4d30                                     ; @0xfffffff0270a4d30
fffffff0270a4d2c: msr	s3_0_c15_c4_0, x14
fffffff0270a4d30: isb
fffffff0270a4d34: dsb	sy
fffffff0270a4d38: bl	0xfffffff0270a4cbc                                    ; @0xfffffff0270a4cbc
fffffff0270a4d3c: dsb	sy
