fffffff0270e3b00: 913a4ad6     	add	x22, x22, #0xe92
fffffff0270e3b04: 7100113f     	cmp	w9, #0x4
fffffff0270e3b08: 54fffcc9     	b.ls	0xfffffff0270e3aa0 <__start+0x43718>
fffffff0270e3b0c: b0fff997     	adrp	x23, 0xfffffff027014000
fffffff0270e3b10: 913a4af7     	add	x23, x23, #0xe92
fffffff0270e3b14: 17ffffe7     	b	0xfffffff0270e3ab0 <__start+0x43728>
fffffff0270e3b18: b0fff995     	adrp	x21, 0xfffffff027014000
fffffff0270e3b1c: 913a4ab5     	add	x21, x21, #0xe92
fffffff0270e3b20: 7100113f     	cmp	w9, #0x4
fffffff0270e3b24: 54fff749     	b.ls	0xfffffff0270e3a0c <__start+0x43684>
fffffff0270e3b28: b0fff997     	adrp	x23, 0xfffffff027014000
fffffff0270e3b2c: 913a4af7     	add	x23, x23, #0xe92
fffffff0270e3b30: 17ffffb9     	b	0xfffffff0270e3a14 <__start+0x4368c>
fffffff0270e3b34: d503237f     	pacibsp
fffffff0270e3b38: d10203ff     	sub	sp, sp, #0x80
fffffff0270e3b3c: a9045ff8     	stp	x24, x23, [sp, #0x40]
fffffff0270e3b40: a90557f6     	stp	x22, x21, [sp, #0x50]
fffffff0270e3b44: a9064ff4     	stp	x20, x19, [sp, #0x60]
fffffff0270e3b48: a9077bfd     	stp	x29, x30, [sp, #0x70]
fffffff0270e3b4c: 9101c3fd     	add	x29, sp, #0x70
fffffff0270e3b50: d370dc15     	ubfx	x21, x0, #48, #8
fffffff0270e3b54: 35000115     	cbnz	w21, 0xfffffff0270e3b74 <__start+0x437ec>
fffffff0270e3b58: f2601c1f     	tst	x0, #0xff00000000
fffffff0270e3b5c: 540009c1     	b.ne	0xfffffff0270e3c94 <__start+0x4390c>
fffffff0270e3b60: 12001c08     	and	w8, w0, #0xff
fffffff0270e3b64: 71006d1f     	cmp	w8, #0x1b
fffffff0270e3b68: 54000461     	b.ne	0xfffffff0270e3bf4 <__start+0x4386c>
fffffff0270e3b6c: 52800188     	mov	w8, #0xc        ; =12
fffffff0270e3b70: 14000024     	b	0xfffffff0270e3c00 <__start+0x43878>
fffffff0270e3b74: 71000abf     	cmp	w21, #0x2
fffffff0270e3b78: 54000920     	b.eq	0xfffffff0270e3c9c <__start+0x43914>
fffffff0270e3b7c: 71000ebf     	cmp	w21, #0x3
fffffff0270e3b80: 54000920     	b.eq	0xfffffff0270e3ca4 <__start+0x4391c>
fffffff0270e3b84: d53efb28     	mrs	x8, S3_6_C15_C11_1
fffffff0270e3b88: 396c0108     	ldrb	w8, [x8, #0xb00]
fffffff0270e3b8c: f100111f     	cmp	x8, #0x4
fffffff0270e3b90: 54000768     	b.hi	0xfffffff0270e3c7c <__start+0x438f4>
fffffff0270e3b94: 90fff9e9     	adrp	x9, 0xfffffff02701f000
fffffff0270e3b98: 9115e129     	add	x9, x9, #0x578
fffffff0270e3b9c: f8687936     	ldr	x22, [x9, x8, lsl #3]
fffffff0270e3ba0: d3609c13     	ubfx	x19, x0, #32, #8
fffffff0270e3ba4: aa0003f7     	mov	x23, x0
fffffff0270e3ba8: aa1303e0     	mov	x0, x19
fffffff0270e3bac: 97fffcbc     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e3bb0: aa0003f4     	mov	x20, x0
fffffff0270e3bb4: 12001ee1     	and	w1, w23, #0xff
fffffff0270e3bb8: aa1303e0     	mov	x0, x19
fffffff0270e3bbc: 97fffd2d     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e3bc0: a90283f4     	stp	x20, x0, [sp, #0x28]
fffffff0270e3bc4: a901d7f6     	stp	x22, x21, [sp, #0x18]
fffffff0270e3bc8: 5280d468     	mov	w8, #0x6a3      ; =1699
fffffff0270e3bcc: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e3bd0: 91117129     	add	x9, x9, #0x45c
fffffff0270e3bd4: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff0270e3bd8: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3bdc: 91216d08     	add	x8, x8, #0x85b
fffffff0270e3be0: b0fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e3be4: 9121f842     	add	x2, x2, #0x87e
fffffff0270e3be8: f90003e8     	str	x8, [sp]
fffffff0270e3bec: 52800580     	mov	w0, #0x2c       ; =44
fffffff0270e3bf0: 94004301     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e3bf4: 7100711f     	cmp	w8, #0x1c
fffffff0270e3bf8: 540005a1     	b.ne	0xfffffff0270e3cac <__start+0x43924>
fffffff0270e3bfc: 528001a8     	mov	w8, #0xd        ; =13
fffffff0270e3c00: f0fffd69     	adrp	x9, 0xfffffff027092000
fffffff0270e3c04: 3947a129     	ldrb	w9, [x9, #0x1e8]
fffffff0270e3c08: 370005a9     	tbnz	w9, #0x0, 0xfffffff0270e3cbc <__start+0x43934>
fffffff0270e3c0c: d53efb28     	mrs	x8, S3_6_C15_C11_1
fffffff0270e3c10: 396c0108     	ldrb	w8, [x8, #0xb00]
fffffff0270e3c14: f100111f     	cmp	x8, #0x4
fffffff0270e3c18: 54000388     	b.hi	0xfffffff0270e3c88 <__start+0x43900>
fffffff0270e3c1c: 90fff9e9     	adrp	x9, 0xfffffff02701f000
fffffff0270e3c20: 9115e129     	add	x9, x9, #0x578
fffffff0270e3c24: f8687933     	ldr	x19, [x9, x8, lsl #3]
fffffff0270e3c28: 90fff9e8     	adrp	x8, 0xfffffff02701f000
fffffff0270e3c2c: 9115e108     	add	x8, x8, #0x578
fffffff0270e3c30: f8757914     	ldr	x20, [x8, x21, lsl #3]
fffffff0270e3c34: 12001c01     	and	w1, w0, #0xff
fffffff0270e3c38: 52800000     	mov	w0, #0x0        ; =0
fffffff0270e3c3c: 97fffd0d     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e3c40: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3c44: 913be508     	add	x8, x8, #0xef9
fffffff0270e3c48: a90283e8     	stp	x8, x0, [sp, #0x28]
fffffff0270e3c4c: a901d3f3     	stp	x19, x20, [sp, #0x18]
fffffff0270e3c50: 5280d1c8     	mov	w8, #0x68e      ; =1678
fffffff0270e3c54: f9000be8     	str	x8, [sp, #0x10]
fffffff0270e3c58: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3c5c: 91117108     	add	x8, x8, #0x45c
fffffff0270e3c60: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e3c64: 91216d29     	add	x9, x9, #0x85b
fffffff0270e3c68: b0fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e3c6c: 91205042     	add	x2, x2, #0x814
fffffff0270e3c70: a90023e9     	stp	x9, x8, [sp]
fffffff0270e3c74: 52800c20     	mov	w0, #0x61       ; =97
fffffff0270e3c78: 940042df     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e3c7c: b0fff996     	adrp	x22, 0xfffffff027014000
fffffff0270e3c80: 913a4ad6     	add	x22, x22, #0xe92
fffffff0270e3c84: 17ffffc7     	b	0xfffffff0270e3ba0 <__start+0x43818>
fffffff0270e3c88: b0fff993     	adrp	x19, 0xfffffff027014000
fffffff0270e3c8c: 913a4a73     	add	x19, x19, #0xe92
fffffff0270e3c90: 17ffffe6     	b	0xfffffff0270e3c28 <__start+0x438a0>
fffffff0270e3c94: 52800048     	mov	w8, #0x2        ; =2
fffffff0270e3c98: 14000009     	b	0xfffffff0270e3cbc <__start+0x43934>
fffffff0270e3c9c: 52800068     	mov	w8, #0x3        ; =3
fffffff0270e3ca0: 14000007     	b	0xfffffff0270e3cbc <__start+0x43934>
fffffff0270e3ca4: 52800088     	mov	w8, #0x4        ; =4
fffffff0270e3ca8: 14000005     	b	0xfffffff0270e3cbc <__start+0x43934>
fffffff0270e3cac: 52800049     	mov	w9, #0x2        ; =2
fffffff0270e3cb0: 528001ca     	mov	w10, #0xe       ; =14
fffffff0270e3cb4: 7100791f     	cmp	w8, #0x1e
fffffff0270e3cb8: 1a890148     	csel	w8, w10, w9, eq
fffffff0270e3cbc: aa0003e9     	mov	x9, x0
fffffff0270e3cc0: aa0803e0     	mov	x0, x8
fffffff0270e3cc4: aa0903e1     	mov	x1, x9
fffffff0270e3cc8: 1000005e     	adr	x30, 0xfffffff0270e3cd0 <__start+0x43948>
fffffff0270e3ccc: 17fffd00     	b	0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e3cd0: d4200020     	brk	#0x1
fffffff0270e3cd4: d503245f     	bti	c
fffffff0270e3cd8: aa0103e8     	mov	x8, x1
fffffff0270e3cdc: d53ef809     	mrs	x9, S3_6_C15_C8_0
fffffff0270e3ce0: b5000069     	cbnz	x9, 0xfffffff0270e3cec <__start+0x43964>
fffffff0270e3ce4: d53cd049     	mrs	x9, TPIDR_EL2
fffffff0270e3ce8: 14000002     	b	0xfffffff0270e3cf0 <__start+0x43968>
fffffff0270e3cec: d53efb29     	mrs	x9, S3_6_C15_C11_1
fffffff0270e3cf0: 5282240a     	mov	w10, #0x1120    ; =4384
fffffff0270e3cf4: 8b0a0129     	add	x9, x9, x10
fffffff0270e3cf8: 39000120     	strb	w0, [x9]
fffffff0270e3cfc: d28000c0     	mov	x0, #0x6        ; =6
fffffff0270e3d00: aa0803e1     	mov	x1, x8
fffffff0270e3d04: 1000005e     	adr	x30, 0xfffffff0270e3d0c <__start+0x43984>
fffffff0270e3d08: 17fffcf1     	b	0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e3d0c: d4200020     	brk	#0x1
fffffff0270e3d10: d503245f     	bti	c
fffffff0270e3d14: aa0003e8     	mov	x8, x0
fffffff0270e3d18: f0000109     	adrp	x9, 0xfffffff027106000
fffffff0270e3d1c: 91070129     	add	x9, x9, #0x1c0
fffffff0270e3d20: f8bfc129     	ldapr	x9, [x9]
fffffff0270e3d24: d0fff980     	adrp	x0, 0xfffffff027015000
fffffff0270e3d28: 912f1c00     	add	x0, x0, #0xbc7
fffffff0270e3d2c: b4000148     	cbz	x8, 0xfffffff0270e3d54 <__start+0x439cc>
fffffff0270e3d30: 36900129     	tbz	w9, #0x12, 0xfffffff0270e3d54 <__start+0x439cc>
fffffff0270e3d34: 51000508     	sub	w8, w8, #0x1
fffffff0270e3d38: 12001d09     	and	w9, w8, #0xff
fffffff0270e3d3c: 7100213f     	cmp	w9, #0x8
fffffff0270e3d40: 540000c8     	b.hi	0xfffffff0270e3d58 <__start+0x439d0>
fffffff0270e3d44: 92401d08     	and	x8, x8, #0xff
fffffff0270e3d48: 90fffa09     	adrp	x9, 0xfffffff027023000
fffffff0270e3d4c: 912ae129     	add	x9, x9, #0xab8
fffffff0270e3d50: f8687920     	ldr	x0, [x9, x8, lsl #3]
fffffff0270e3d54: d65f03c0     	ret
fffffff0270e3d58: d0fff980     	adrp	x0, 0xfffffff027015000
fffffff0270e3d5c: 912f7400     	add	x0, x0, #0xbdd
fffffff0270e3d60: d65f03c0     	ret
fffffff0270e3d64: d503245f     	bti	c
fffffff0270e3d68: d2b00008     	mov	x8, #0x80000000 ; =2147483648
fffffff0270e3d6c: f2c06088     	movk	x8, #0x304, lsl #32
fffffff0270e3d70: d51c1108     	msr	HCR_EL2, x8
fffffff0270e3d74: d51c11ff     	msr	HACR_EL2, xzr
fffffff0270e3d78: d51c211f     	msr	VTTBR_EL2, xzr
fffffff0270e3d7c: f0fffd68     	adrp	x8, 0xfffffff027092000
fffffff0270e3d80: 3946c908     	ldrb	w8, [x8, #0x1b2]
fffffff0270e3d84: 36000048     	tbz	w8, #0x0, 0xfffffff0270e3d8c <__start+0x43a04>
fffffff0270e3d88: d51c125f     	msr	HCRX_EL2, xzr
fffffff0270e3d8c: d53800a8     	mrs	x8, MPIDR_EL1
fffffff0270e3d90: d51c00a8     	msr	VMPIDR_EL2, x8
fffffff0270e3d94: d5380008     	mrs	x8, MIDR_EL1
fffffff0270e3d98: d51c0008     	msr	VPIDR_EL2, x8
fffffff0270e3d9c: d51c113f     	msr	MDCR_EL2, xzr
fffffff0270e3da0: d51efebf     	msr	S3_6_C15_C14_5, xzr
fffffff0270e3da4: d51efe9f     	msr	S3_6_C15_C14_4, xzr
fffffff0270e3da8: d51efeff     	msr	S3_6_C15_C14_7, xzr
fffffff0270e3dac: d51c221f     	msr	VNCR_EL2, xzr
fffffff0270e3db0: d51cfaff     	msr	S3_4_C15_C10_7, xzr
fffffff0270e3db4: d539f1c8     	mrs	x8, S3_1_C15_C1_6
fffffff0270e3db8: f9031408     	str	x8, [x0, #0x628]
fffffff0270e3dbc: d519f1df     	msr	S3_1_C15_C1_6, xzr
fffffff0270e3dc0: d519f99f     	msr	S3_1_C15_C9_4, xzr
fffffff0270e3dc4: d51c119f     	msr	HFGRTR_EL2, xzr
fffffff0270e3dc8: d51c11bf     	msr	HFGWTR_EL2, xzr
fffffff0270e3dcc: d51c11df     	msr	HFGITR_EL2, xzr
fffffff0270e3dd0: d51c319f     	msr	HDFGRTR_EL2, xzr
fffffff0270e3dd4: d51c31bf     	msr	HDFGWTR_EL2, xzr
fffffff0270e3dd8: f9440008     	ldr	x8, [x0, #0x800]
fffffff0270e3ddc: d51d2008     	msr	TTBR0_EL12, x8
fffffff0270e3de0: f9440408     	ldr	x8, [x0, #0x808]
fffffff0270e3de4: d51d2028     	msr	TTBR1_EL12, x8
fffffff0270e3de8: f9440808     	ldr	x8, [x0, #0x810]
fffffff0270e3dec: d51cf9e8     	msr	S3_4_C15_C9_7, x8
fffffff0270e3df0: f943f008     	ldr	x8, [x0, #0x7e0]
fffffff0270e3df4: d51d1048     	msr	CPACR_EL12, x8
fffffff0270e3df8: f943f408     	ldr	x8, [x0, #0x7e8]
fffffff0270e3dfc: d51da208     	msr	MAIR_EL12, x8
fffffff0270e3e00: f943fc08     	ldr	x8, [x0, #0x7f8]
fffffff0270e3e04: d51d2048     	msr	TCR_EL12, x8
fffffff0270e3e08: f943f808     	ldr	x8, [x0, #0x7f0]
fffffff0270e3e0c: d51d1008     	msr	SCTLR_EL12, x8
fffffff0270e3e10: f9440c08     	ldr	x8, [x0, #0x818]
fffffff0270e3e14: d51da308     	msr	AMAIR_EL12, x8
fffffff0270e3e18: f9441008     	ldr	x8, [x0, #0x820]
fffffff0270e3e1c: d51d1028     	msr	ACTLR_EL12, x8
fffffff0270e3e20: f9441408     	ldr	x8, [x0, #0x828]
fffffff0270e3e24: d51cf2c8     	msr	S3_4_C15_C2_6, x8
fffffff0270e3e28: d51ccbff     	msr	ICH_VMCR_EL2, xzr
fffffff0270e3e2c: d51ccb1f     	msr	ICH_HCR_EL2, xzr
fffffff0270e3e30: d53cfec8     	mrs	x8, S3_4_C15_C14_6
fffffff0270e3e34: f9031808     	str	x8, [x0, #0x630]
fffffff0270e3e38: 52800068     	mov	w8, #0x3        ; =3
fffffff0270e3e3c: d51cfec8     	msr	S3_4_C15_C14_6, x8
fffffff0270e3e40: d53a0008     	mrs	x8, CSSELR_EL1
fffffff0270e3e44: f9035408     	str	x8, [x0, #0x6a8]
fffffff0270e3e48: f9442808     	ldr	x8, [x0, #0x850]
fffffff0270e3e4c: d51a0008     	msr	CSSELR_EL1, x8
fffffff0270e3e50: d53cfc08     	mrs	x8, S3_4_C15_C12_0
fffffff0270e3e54: f9035c08     	str	x8, [x0, #0x6b8]
fffffff0270e3e58: f9443008     	ldr	x8, [x0, #0x860]
fffffff0270e3e5c: d51cfc08     	msr	S3_4_C15_C12_0, x8
fffffff0270e3e60: f0fffd68     	adrp	x8, 0xfffffff027092000
fffffff0270e3e64: 3946c508     	ldrb	w8, [x8, #0x1b1]
fffffff0270e3e68: 360000a8     	tbz	w8, #0x0, 0xfffffff0270e3e7c <__start+0x43af4>
fffffff0270e3e6c: d53bd0e8     	mrs	x8, SCXTNUM_EL0
fffffff0270e3e70: f9036008     	str	x8, [x0, #0x6c0]
fffffff0270e3e74: f9443408     	ldr	x8, [x0, #0x868]
fffffff0270e3e78: d51bd0e8     	msr	SCXTNUM_EL0, x8
fffffff0270e3e7c: d53c4108     	mrs	x8, SP_EL1
fffffff0270e3e80: f9035808     	str	x8, [x0, #0x6b0]
fffffff0270e3e84: d51c411f     	msr	SP_EL1, xzr
fffffff0270e3e88: d538d088     	mrs	x8, TPIDR_EL1
fffffff0270e3e8c: f9034c08     	str	x8, [x0, #0x698]
fffffff0270e3e90: d518d09f     	msr	TPIDR_EL1, xzr
fffffff0270e3e94: d53bd048     	mrs	x8, TPIDR_EL0
fffffff0270e3e98: f9034808     	str	x8, [x0, #0x690]
fffffff0270e3e9c: d51bd05f     	msr	TPIDR_EL0, xzr
fffffff0270e3ea0: d53bd068     	mrs	x8, TPIDRRO_EL0
fffffff0270e3ea4: f9035008     	str	x8, [x0, #0x6a0]
fffffff0270e3ea8: d51bd07f     	msr	TPIDRRO_EL0, xzr
fffffff0270e3eac: d510109f     	msr	OSLAR_EL1, xzr
fffffff0270e3eb0: d53ef2a8     	mrs	x8, S3_6_C15_C2_5
fffffff0270e3eb4: f9036808     	str	x8, [x0, #0x6d0]
fffffff0270e3eb8: f9443c08     	ldr	x8, [x0, #0x878]
fffffff0270e3ebc: d51ef2a8     	msr	S3_6_C15_C2_5, x8
fffffff0270e3ec0: d53c1148     	mrs	x8, CPTR_EL2
fffffff0270e3ec4: f9036408     	str	x8, [x0, #0x6c8]
fffffff0270e3ec8: 52a00608     	mov	w8, #0x300000   ; =3145728
fffffff0270e3ecc: d51c1148     	msr	CPTR_EL2, x8
fffffff0270e3ed0: f9444008     	ldr	x8, [x0, #0x880]
fffffff0270e3ed4: d51eff08     	msr	S3_6_C15_C15_0, x8
fffffff0270e3ed8: f9444808     	ldr	x8, [x0, #0x890]
fffffff0270e3edc: d51cff48     	msr	S3_4_C15_C15_2, x8
fffffff0270e3ee0: f9444408     	ldr	x8, [x0, #0x888]
fffffff0270e3ee4: d51cffa8     	msr	S3_4_C15_C15_5, x8
fffffff0270e3ee8: f9444c08     	ldr	x8, [x0, #0x898]
fffffff0270e3eec: d51cf4c8     	msr	S3_4_C15_C4_6, x8
fffffff0270e3ef0: d53cf4e8     	mrs	x8, S3_4_C15_C4_7
fffffff0270e3ef4: f9037c08     	str	x8, [x0, #0x6f8]
fffffff0270e3ef8: d2e80008     	mov	x8, #0x4000000000000000 ; =4611686018427387904
fffffff0270e3efc: d51cf4e8     	msr	S3_4_C15_C4_7, x8
fffffff0270e3f00: b202c7e8     	mov	x8, #-0x3f3f3f3f3f3f3f40 ; =-4557430888798830400
fffffff0270e3f04: f2d09088     	movk	x8, #0x8484, lsl #32
fffffff0270e3f08: f2f09088     	movk	x8, #0x8484, lsl #48
fffffff0270e3f0c: d51effe8     	msr	S3_6_C15_C15_7, x8
fffffff0270e3f10: d2b98008     	mov	x8, #0xcc000000 ; =3422552064
fffffff0270e3f14: f2f10888     	movk	x8, #0x8844, lsl #48
fffffff0270e3f18: d51cf548     	msr	S3_4_C15_C5_2, x8
fffffff0270e3f1c: 52800768     	mov	w8, #0x3b       ; =59
fffffff0270e3f20: d51eff88     	msr	S3_6_C15_C15_4, x8
fffffff0270e3f24: 52800fe8     	mov	w8, #0x7f       ; =127
fffffff0270e3f28: d51effa8     	msr	S3_6_C15_C15_5, x8
fffffff0270e3f2c: 528003e8     	mov	w8, #0x1f       ; =31
fffffff0270e3f30: d51eff28     	msr	S3_6_C15_C15_1, x8
fffffff0270e3f34: f9446408     	ldr	x8, [x0, #0x8c8]
fffffff0270e3f38: d51ef628     	msr	S3_6_C15_C6_1, x8
fffffff0270e3f3c: f9446808     	ldr	x8, [x0, #0x8d0]
fffffff0270e3f40: d51ef648     	msr	S3_6_C15_C6_2, x8
fffffff0270e3f44: f9446c08     	ldr	x8, [x0, #0x8d8]
fffffff0270e3f48: d51ef668     	msr	S3_6_C15_C6_3, x8
fffffff0270e3f4c: f9447008     	ldr	x8, [x0, #0x8e0]
fffffff0270e3f50: d51cf828     	msr	S3_4_C15_C8_1, x8
fffffff0270e3f54: f9447408     	ldr	x8, [x0, #0x8e8]
fffffff0270e3f58: d51cf848     	msr	S3_4_C15_C8_2, x8
fffffff0270e3f5c: f9447808     	ldr	x8, [x0, #0x8f0]
fffffff0270e3f60: d51cf868     	msr	S3_4_C15_C8_3, x8
fffffff0270e3f64: f9447c08     	ldr	x8, [x0, #0x8f8]
fffffff0270e3f68: d51ef608     	msr	S3_6_C15_C6_0, x8
fffffff0270e3f6c: f9448008     	ldr	x8, [x0, #0x900]
fffffff0270e3f70: d51cf808     	msr	S3_4_C15_C8_0, x8
fffffff0270e3f74: f9448808     	ldr	x8, [x0, #0x910]
fffffff0270e3f78: d51eff48     	msr	S3_6_C15_C15_2, x8
fffffff0270e3f7c: f9448c08     	ldr	x8, [x0, #0x918]
fffffff0270e3f80: d51eff68     	msr	S3_6_C15_C15_3, x8
fffffff0270e3f84: f9449008     	ldr	x8, [x0, #0x920]
fffffff0270e3f88: d51efa08     	msr	S3_6_C15_C10_0, x8
fffffff0270e3f8c: f9449808     	ldr	x8, [x0, #0x930]
fffffff0270e3f90: d51ef948     	msr	S3_6_C15_C9_2, x8
fffffff0270e3f94: f9449c08     	ldr	x8, [x0, #0x938]
fffffff0270e3f98: d51efa28     	msr	S3_6_C15_C10_1, x8
fffffff0270e3f9c: f944a008     	ldr	x8, [x0, #0x940]
fffffff0270e3fa0: d51cf928     	msr	S3_4_C15_C9_1, x8
fffffff0270e3fa4: f944a408     	ldr	x8, [x0, #0x948]
fffffff0270e3fa8: d51cf908     	msr	S3_4_C15_C9_0, x8
fffffff0270e3fac: f944a808     	ldr	x8, [x0, #0x950]
fffffff0270e3fb0: d51cf968     	msr	S3_4_C15_C9_3, x8
fffffff0270e3fb4: f944ac08     	ldr	x8, [x0, #0x958]
fffffff0270e3fb8: d51cf948     	msr	S3_4_C15_C9_2, x8
fffffff0270e3fbc: f944b008     	ldr	x8, [x0, #0x960]
fffffff0270e3fc0: d51cf988     	msr	S3_4_C15_C9_4, x8
fffffff0270e3fc4: f944b408     	ldr	x8, [x0, #0x968]
fffffff0270e3fc8: d51cf9a8     	msr	S3_4_C15_C9_5, x8
fffffff0270e3fcc: d5300248     	mrs	x8, MDSCR_EL1
fffffff0270e3fd0: f9034408     	str	x8, [x0, #0x688]
fffffff0270e3fd4: f9441808     	ldr	x8, [x0, #0x830]
fffffff0270e3fd8: 92940009     	mov	x9, #-0xa001    ; =-40961
fffffff0270e3fdc: 8a090108     	and	x8, x8, x9
fffffff0270e3fe0: d5100248     	msr	MDSCR_EL1, x8
fffffff0270e3fe4: 52800028     	mov	w8, #0x1        ; =1
fffffff0270e3fe8: 391f2408     	strb	w8, [x0, #0x7c9]
fffffff0270e3fec: d65f03c0     	ret
fffffff0270e3ff0: d503245f     	bti	c
fffffff0270e3ff4: d51ef73f     	msr	S3_6_C15_C7_1, xzr
fffffff0270e3ff8: d51ef71f     	msr	S3_6_C15_C7_0, xzr
fffffff0270e3ffc: d51ef77f     	msr	S3_6_C15_C7_3, xzr
fffffff0270e4000: d51ef75f     	msr	S3_6_C15_C7_2, xzr
fffffff0270e4004: d51ef7bf     	msr	S3_6_C15_C7_5, xzr
fffffff0270e4008: d51ef79f     	msr	S3_6_C15_C7_4, xzr
fffffff0270e400c: d51ef7ff     	msr	S3_6_C15_C7_7, xzr
fffffff0270e4010: d51ef7df     	msr	S3_6_C15_C7_6, xzr
fffffff0270e4014: d51ef25f     	msr	S3_6_C15_C2_2, xzr
fffffff0270e4018: d51ef23f     	msr	S3_6_C15_C2_1, xzr
fffffff0270e401c: d51ef29f     	msr	S3_6_C15_C2_4, xzr
fffffff0270e4020: d51ef27f     	msr	S3_6_C15_C2_3, xzr
fffffff0270e4024: f9431408     	ldr	x8, [x0, #0x628]
fffffff0270e4028: d519f1c8     	msr	S3_1_C15_C1_6, x8
fffffff0270e402c: f9431808     	ldr	x8, [x0, #0x630]
fffffff0270e4030: d51cfec8     	msr	S3_4_C15_C14_6, x8
fffffff0270e4034: f9435408     	ldr	x8, [x0, #0x6a8]
fffffff0270e4038: d51a0008     	msr	CSSELR_EL1, x8
fffffff0270e403c: f9435c08     	ldr	x8, [x0, #0x6b8]
fffffff0270e4040: d51cfc08     	msr	S3_4_C15_C12_0, x8
fffffff0270e4044: d0fffd68     	adrp	x8, 0xfffffff027092000
fffffff0270e4048: 3946c508     	ldrb	w8, [x8, #0x1b1]
fffffff0270e404c: 36000068     	tbz	w8, #0x0, 0xfffffff0270e4058 <__start+0x43cd0>
fffffff0270e4050: f9436008     	ldr	x8, [x0, #0x6c0]
fffffff0270e4054: d51bd0e8     	msr	SCXTNUM_EL0, x8
fffffff0270e4058: f9435808     	ldr	x8, [x0, #0x6b0]
fffffff0270e405c: d51c4108     	msr	SP_EL1, x8
fffffff0270e4060: f9434c08     	ldr	x8, [x0, #0x698]
fffffff0270e4064: d518d088     	msr	TPIDR_EL1, x8
fffffff0270e4068: f9434808     	ldr	x8, [x0, #0x690]
fffffff0270e406c: d51bd048     	msr	TPIDR_EL0, x8
fffffff0270e4070: f9435008     	ldr	x8, [x0, #0x6a0]
fffffff0270e4074: d51bd068     	msr	TPIDRRO_EL0, x8
fffffff0270e4078: f9436808     	ldr	x8, [x0, #0x6d0]
fffffff0270e407c: d51ef2a8     	msr	S3_6_C15_C2_5, x8
fffffff0270e4080: f9436408     	ldr	x8, [x0, #0x6c8]
fffffff0270e4084: d51c1148     	msr	CPTR_EL2, x8
fffffff0270e4088: f9437c08     	ldr	x8, [x0, #0x6f8]
fffffff0270e408c: d51cf4e8     	msr	S3_4_C15_C4_7, x8
fffffff0270e4090: d51eff3f     	msr	S3_6_C15_C15_1, xzr
fffffff0270e4094: d51eff5f     	msr	S3_6_C15_C15_2, xzr
fffffff0270e4098: d51eff7f     	msr	S3_6_C15_C15_3, xzr
fffffff0270e409c: f9434408     	ldr	x8, [x0, #0x688]
fffffff0270e40a0: 92940009     	mov	x9, #-0xa001    ; =-40961
fffffff0270e40a4: 8a090108     	and	x8, x8, x9
fffffff0270e40a8: d5100248     	msr	MDSCR_EL1, x8
fffffff0270e40ac: d2b10008     	mov	x8, #0x88000000 ; =2281701376
fffffff0270e40b0: f2c00088     	movk	x8, #0x4, lsl #32
fffffff0270e40b4: d51c1108     	msr	HCR_EL2, x8
fffffff0270e40b8: 391f241f     	strb	wzr, [x0, #0x7c9]
fffffff0270e40bc: d65f03c0     	ret
fffffff0270e40c0: d503245f     	bti	c
fffffff0270e40c4: 52b10008     	mov	w8, #-0x78000000 ; =-2013265920
fffffff0270e40c8: 6b08001f     	cmp	w0, w8
fffffff0270e40cc: 540000eb     	b.lt	0xfffffff0270e40e8 <__start+0x43d60>
fffffff0270e40d0: 12051008     	and	w8, w0, #0xf8000000
fffffff0270e40d4: 52b20009     	mov	w9, #-0x70000000 ; =-1879048192
fffffff0270e40d8: 6b09011f     	cmp	w8, w9
fffffff0270e40dc: 54000060     	b.eq	0xfffffff0270e40e8 <__start+0x43d60>
fffffff0270e40e0: 52800000     	mov	w0, #0x0        ; =0
fffffff0270e40e4: d65f03c0     	ret
fffffff0270e40e8: 12001408     	and	w8, w0, #0x3f
fffffff0270e40ec: 51004109     	sub	w9, w8, #0x10
fffffff0270e40f0: 71003d3f     	cmp	w9, #0xf
fffffff0270e40f4: 540000c8     	b.hi	0xfffffff0270e410c <__start+0x43d84>
fffffff0270e40f8: 529c202a     	mov	w10, #0xe101    ; =57601
fffffff0270e40fc: 1ac92549     	lsr	w9, w10, w9
fffffff0270e4100: 36000069     	tbz	w9, #0x0, 0xfffffff0270e410c <__start+0x43d84>
fffffff0270e4104: 52800020     	mov	w0, #0x1        ; =1
fffffff0270e4108: d65f03c0     	ret
fffffff0270e410c: 51005508     	sub	w8, w8, #0x15
fffffff0270e4110: 71000d1f     	cmp	w8, #0x3
fffffff0270e4114: 1a9f27e0     	cset	w0, lo
fffffff0270e4118: d65f03c0     	ret
fffffff0270e411c: d503245f     	bti	c
fffffff0270e4120: f9431408     	ldr	x8, [x0, #0x628]
fffffff0270e4124: d51ef1a8     	msr	S3_6_C15_C1_5, x8
fffffff0270e4128: f9431808     	ldr	x8, [x0, #0x630]
fffffff0270e412c: d5100248     	msr	MDSCR_EL1, x8
fffffff0270e4130: f9431c08     	ldr	x8, [x0, #0x638]
fffffff0270e4134: d519f1a8     	msr	S3_1_C15_C1_5, x8
fffffff0270e4138: f9432008     	ldr	x8, [x0, #0x640]
fffffff0270e413c: d51cf088     	msr	S3_4_C15_C0_4, x8
fffffff0270e4140: f9432408     	ldr	x8, [x0, #0x648]
fffffff0270e4144: d5181008     	msr	SCTLR_EL1, x8
fffffff0270e4148: f9432808     	ldr	x8, [x0, #0x650]
fffffff0270e414c: d5182048     	msr	TCR_EL1, x8
fffffff0270e4150: f9432c08     	ldr	x8, [x0, #0x658]
fffffff0270e4154: d51ef0a8     	msr	S3_6_C15_C0_5, x8
fffffff0270e4158: f9433008     	ldr	x8, [x0, #0x660]
fffffff0270e415c: d51cff88     	msr	S3_4_C15_C15_4, x8
fffffff0270e4160: 391f201f     	strb	wzr, [x0, #0x7c8]
fffffff0270e4164: d65f03c0     	ret
fffffff0270e4168: d503245f     	bti	c
fffffff0270e416c: d53ef808     	mrs	x8, S3_6_C15_C8_0
fffffff0270e4170: b4000268     	cbz	x8, 0xfffffff0270e41bc <__start+0x43e34>
fffffff0270e4174: d53efb28     	mrs	x8, S3_6_C15_C11_1
fffffff0270e4178: 79697109     	ldrh	w9, [x8, #0x14b8]
fffffff0270e417c: 52800028     	mov	w8, #0x1        ; =1
fffffff0270e4180: 9000010a     	adrp	x10, 0xfffffff027104000
fffffff0270e4184: 39049148     	strb	w8, [x10, #0x124]
fffffff0270e4188: 900000ea     	adrp	x10, 0xfffffff027100000
fffffff0270e418c: 9100314a     	add	x10, x10, #0xc
fffffff0270e4190: 128fffeb     	mov	w11, #-0x8000   ; =-32768
fffffff0270e4194: 48ab7d49     	cash	w11, w9, [x10]
fffffff0270e4198: 900000e9     	adrp	x9, 0xfffffff027100000
fffffff0270e419c: 91003929     	add	x9, x9, #0xe
fffffff0270e41a0: 08dffd2a     	ldarb	w10, [x9]
fffffff0270e41a4: 7103fd5f     	cmp	w10, #0xff
fffffff0270e41a8: 54000040     	b.eq	0xfffffff0270e41b0 <__start+0x43e28>
fffffff0270e41ac: d65f03c0     	ret
fffffff0270e41b0: 1280000a     	mov	w10, #-0x1      ; =-1
fffffff0270e41b4: 08aa7d28     	casb	w10, w8, [x9]
fffffff0270e41b8: d65f03c0     	ret
fffffff0270e41bc: d53cd048     	mrs	x8, TPIDR_EL2
fffffff0270e41c0: 17ffffee     	b	0xfffffff0270e4178 <__start+0x43df0>
fffffff0270e41c4: d503237f     	pacibsp
fffffff0270e41c8: d10243ff     	sub	sp, sp, #0x90
fffffff0270e41cc: a9055ff8     	stp	x24, x23, [sp, #0x50]
fffffff0270e41d0: a90657f6     	stp	x22, x21, [sp, #0x60]
fffffff0270e41d4: a9074ff4     	stp	x20, x19, [sp, #0x70]
fffffff0270e41d8: a9087bfd     	stp	x29, x30, [sp, #0x80]
fffffff0270e41dc: 910203fd     	add	x29, sp, #0x80
fffffff0270e41e0: aa0103f3     	mov	x19, x1
fffffff0270e41e4: d53ef808     	mrs	x8, S3_6_C15_C8_0
fffffff0270e41e8: b4000828     	cbz	x8, 0xfffffff0270e42ec <__start+0x43f64>
fffffff0270e41ec: d53efb23     	mrs	x3, S3_6_C15_C11_1
fffffff0270e41f0: 7100227f     	cmp	w19, #0x8
fffffff0270e41f4: 54000822     	b.hs	0xfffffff0270e42f8 <__start+0x43f70>
fffffff0270e41f8: 2a1303e9     	mov	w9, w19
fffffff0270e41fc: b0fffd68     	adrp	x8, 0xfffffff027091000
fffffff0270e4200: 913ec108     	add	x8, x8, #0xfb0
fffffff0270e4204: 8b091908     	add	x8, x8, x9, lsl #6
fffffff0270e4208: 39408102     	ldrb	w2, [x8, #0x20]
fffffff0270e420c: f1000c5f     	cmp	x2, #0x3
fffffff0270e4210: 54000061     	b.ne	0xfffffff0270e421c <__start+0x43e94>
fffffff0270e4214: d53efa0a     	mrs	x10, S3_6_C15_C10_0
fffffff0270e4218: 14000002     	b	0xfffffff0270e4220 <__start+0x43e98>
fffffff0270e421c: d538410a     	mrs	x10, SP_EL0
fffffff0270e4220: f9459c68     	ldr	x8, [x3, #0xb38]
fffffff0270e4224: d100050b     	sub	x11, x8, #0x1
fffffff0270e4228: f1000d7f     	cmp	x11, #0x3
fffffff0270e422c: 54000502     	b.hs	0xfffffff0270e42cc <__start+0x43f44>
fffffff0270e4230: 912c0068     	add	x8, x3, #0xb00
fffffff0270e4234: d378fc14     	lsr	x20, x0, #56
fffffff0270e4238: 5280180c     	mov	w12, #0xc0      ; =192
fffffff0270e423c: d280100d     	mov	x13, #0x80      ; =128
fffffff0270e4240: 9b0c356b     	madd	x11, x11, x12, x13
fffffff0270e4244: 8b0b0104     	add	x4, x8, x11
fffffff0270e4248: ca040110     	eor	x16, x8, x4
fffffff0270e424c: f24a261f     	tst	x16, #0xffc0000000000000
fffffff0270e4250: 54000040     	b.eq	0xfffffff0270e4258 <__start+0x43ed0>
fffffff0270e4254: f2f91444     	movk	x4, #0xc8a2, lsl #48
fffffff0270e4258: f900508a     	str	x10, [x4, #0xa0]
fffffff0270e425c: f9005c89     	str	x9, [x4, #0xb8]
fffffff0270e4260: f1000a9f     	cmp	x20, #0x2
fffffff0270e4264: 54000061     	b.ne	0xfffffff0270e4270 <__start+0x43ee8>
fffffff0270e4268: 7100045f     	cmp	w2, #0x1
fffffff0270e426c: 54001000     	b.eq	0xfffffff0270e446c <__start+0x440e4>
fffffff0270e4270: 900000e9     	adrp	x9, 0xfffffff027100000
fffffff0270e4274: 91003129     	add	x9, x9, #0xc
fffffff0270e4278: 48dffd29     	ldarh	w9, [x9]
fffffff0270e427c: 7140213f     	cmp	w9, #0x8, lsl #12 ; =0x8000
fffffff0270e4280: 54000321     	b.ne	0xfffffff0270e42e4 <__start+0x43f5c>
fffffff0270e4284: d370dc09     	ubfx	x9, x0, #48, #8
fffffff0270e4288: d360fc15     	lsr	x21, x0, #32
fffffff0270e428c: 7100145f     	cmp	w2, #0x5
fffffff0270e4290: 54000402     	b.hs	0xfffffff0270e4310 <__start+0x43f88>
fffffff0270e4294: f1001e9f     	cmp	x20, #0x7
fffffff0270e4298: 540006e2     	b.hs	0xfffffff0270e4374 <__start+0x43fec>
fffffff0270e429c: d37ae44a     	lsl	x10, x2, #6
fffffff0270e42a0: cb020d4a     	sub	x10, x10, x2, lsl #3
fffffff0270e42a4: f0fff9cb     	adrp	x11, 0xfffffff02701f000
fffffff0270e42a8: 9111816b     	add	x11, x11, #0x460
fffffff0270e42ac: 8b0a016c     	add	x12, x11, x10
fffffff0270e42b0: f874798a     	ldr	x10, [x12, x20, lsl #3]
fffffff0270e42b4: b40008aa     	cbz	x10, 0xfffffff0270e43c8 <__start+0x44040>
fffffff0270e42b8: aa0003e1     	mov	x1, x0
fffffff0270e42bc: aa0803e0     	mov	x0, x8
fffffff0270e42c0: aa0403e2     	mov	x2, x4
fffffff0270e42c4: d2984631     	mov	x17, #0xc231    ; =49713
fffffff0270e42c8: d73f0951     	blraa	x10, x17
fffffff0270e42cc: 90fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e42d0: 9133d529     	add	x9, x9, #0xcf5
fffffff0270e42d4: a90023e9     	stp	x9, x8, [sp]
fffffff0270e42d8: 90fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e42dc: 9132a400     	add	x0, x0, #0xca9
fffffff0270e42e0: 94004135     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e42e4: aa1403e1     	mov	x1, x20
fffffff0270e42e8: 94000067     	bl	0xfffffff0270e4484 <__start+0x440fc>
fffffff0270e42ec: d53cd043     	mrs	x3, TPIDR_EL2
fffffff0270e42f0: 7100227f     	cmp	w19, #0x8
fffffff0270e42f4: 54fff823     	b.lo	0xfffffff0270e41f8 <__start+0x43e70>
fffffff0270e42f8: 90fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e42fc: 91349d08     	add	x8, x8, #0xd27
fffffff0270e4300: a9004fe8     	stp	x8, x19, [sp]
fffffff0270e4304: 90fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e4308: 91341800     	add	x0, x0, #0xd06
fffffff0270e430c: 9400412a     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e4310: 90fff997     	adrp	x23, 0xfffffff027014000
fffffff0270e4314: 913a4af7     	add	x23, x23, #0xe92
fffffff0270e4318: 7100113f     	cmp	w9, #0x4
fffffff0270e431c: 54000948     	b.hi	0xfffffff0270e4444 <__start+0x440bc>
fffffff0270e4320: aa0003f6     	mov	x22, x0
fffffff0270e4324: d370c808     	ubfx	x8, x0, #48, #3
fffffff0270e4328: f0fff9c9     	adrp	x9, 0xfffffff02701f000
fffffff0270e432c: 9115e129     	add	x9, x9, #0x578
fffffff0270e4330: f8687937     	ldr	x23, [x9, x8, lsl #3]
fffffff0270e4334: 12001ea0     	and	w0, w21, #0xff
fffffff0270e4338: 97fffad9     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e433c: aa0003f4     	mov	x20, x0
fffffff0270e4340: 12001ea0     	and	w0, w21, #0xff
fffffff0270e4344: 12001ec1     	and	w1, w22, #0xff
fffffff0270e4348: 97fffb4a     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e434c: a90203f4     	stp	x20, x0, [sp, #0x20]
fffffff0270e4350: 90fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e4354: 91349d29     	add	x9, x9, #0xd27
fffffff0270e4358: a9015ff3     	stp	x19, x23, [sp, #0x10]
fffffff0270e435c: 90fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e4360: 913a4908     	add	x8, x8, #0xe92
fffffff0270e4364: a90023e9     	stp	x9, x8, [sp]
fffffff0270e4368: 90fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e436c: 9134f000     	add	x0, x0, #0xd3c
fffffff0270e4370: 94004111     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e4374: f0fff9c8     	adrp	x8, 0xfffffff02701f000
fffffff0270e4378: 9115e108     	add	x8, x8, #0x578
fffffff0270e437c: f862790a     	ldr	x10, [x8, x2, lsl #3]
fffffff0270e4380: 7100113f     	cmp	w9, #0x4
fffffff0270e4384: f81c83aa     	stur	x10, [x29, #-0x38]
fffffff0270e4388: 54000628     	b.hi	0xfffffff0270e444c <__start+0x440c4>
fffffff0270e438c: aa0003f7     	mov	x23, x0
fffffff0270e4390: d370c809     	ubfx	x9, x0, #48, #3
fffffff0270e4394: f8697916     	ldr	x22, [x8, x9, lsl #3]
fffffff0270e4398: 12001ea0     	and	w0, w21, #0xff
fffffff0270e439c: 97fffac0     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e43a0: aa1503e8     	mov	x8, x21
fffffff0270e43a4: aa0003f5     	mov	x21, x0
fffffff0270e43a8: 12001d00     	and	w0, w8, #0xff
fffffff0270e43ac: 12001ee1     	and	w1, w23, #0xff
fffffff0270e43b0: 97fffb30     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e43b4: a90383f5     	stp	x21, x0, [sp, #0x38]
fffffff0270e43b8: a902dbf4     	stp	x20, x22, [sp, #0x28]
fffffff0270e43bc: f90013f3     	str	x19, [sp, #0x20]
fffffff0270e43c0: 52819e29     	mov	w9, #0xcf1      ; =3313
fffffff0270e43c4: 14000015     	b	0xfffffff0270e4418 <__start+0x44090>
fffffff0270e43c8: f0fff9c8     	adrp	x8, 0xfffffff02701f000
fffffff0270e43cc: 9115e108     	add	x8, x8, #0x578
fffffff0270e43d0: f862790a     	ldr	x10, [x8, x2, lsl #3]
fffffff0270e43d4: 7100113f     	cmp	w9, #0x4
fffffff0270e43d8: f81c83aa     	stur	x10, [x29, #-0x38]
fffffff0270e43dc: 54000408     	b.hi	0xfffffff0270e445c <__start+0x440d4>
fffffff0270e43e0: aa0003f7     	mov	x23, x0
fffffff0270e43e4: d370c809     	ubfx	x9, x0, #48, #3
fffffff0270e43e8: f8697916     	ldr	x22, [x8, x9, lsl #3]
fffffff0270e43ec: 12001ea0     	and	w0, w21, #0xff
fffffff0270e43f0: 97fffaab     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e43f4: aa1503e8     	mov	x8, x21
fffffff0270e43f8: aa0003f5     	mov	x21, x0
fffffff0270e43fc: 12001d00     	and	w0, w8, #0xff
fffffff0270e4400: 12001ee1     	and	w1, w23, #0xff
fffffff0270e4404: 97fffb1b     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e4408: a90383f5     	stp	x21, x0, [sp, #0x38]
fffffff0270e440c: a902dbf4     	stp	x20, x22, [sp, #0x28]
fffffff0270e4410: f90013f3     	str	x19, [sp, #0x20]
fffffff0270e4414: 52819f89     	mov	w9, #0xcfc      ; =3324
fffffff0270e4418: 90fff98a     	adrp	x10, 0xfffffff027014000
fffffff0270e441c: 9111714a     	add	x10, x10, #0x45c
fffffff0270e4420: f85c83a8     	ldur	x8, [x29, #-0x38]
fffffff0270e4424: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270e4428: 90fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e442c: 91349d08     	add	x8, x8, #0xd27
fffffff0270e4430: 90fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e4434: 91374842     	add	x2, x2, #0xdd2
fffffff0270e4438: a9002be8     	stp	x8, x10, [sp]
fffffff0270e443c: 52800560     	mov	w0, #0x2b       ; =43
fffffff0270e4440: 940040ed     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e4444: aa0003f6     	mov	x22, x0
fffffff0270e4448: 17ffffbb     	b	0xfffffff0270e4334 <__start+0x43fac>
fffffff0270e444c: aa0003f7     	mov	x23, x0
fffffff0270e4450: 90fff996     	adrp	x22, 0xfffffff027014000
fffffff0270e4454: 913a4ad6     	add	x22, x22, #0xe92
fffffff0270e4458: 17ffffd0     	b	0xfffffff0270e4398 <__start+0x44010>
fffffff0270e445c: aa0003f7     	mov	x23, x0
fffffff0270e4460: 90fff996     	adrp	x22, 0xfffffff027014000
fffffff0270e4464: 913a4ad6     	add	x22, x22, #0xe92
fffffff0270e4468: 17ffffe1     	b	0xfffffff0270e43ec <__start+0x44064>
fffffff0270e446c: 97ffff3f     	bl	0xfffffff0270e4168 <__start+0x43de0>
fffffff0270e4470: d2800000     	mov	x0, #0x0        ; =0
fffffff0270e4474: d2800001     	mov	x1, #0x0        ; =0
fffffff0270e4478: 1000005e     	adr	x30, 0xfffffff0270e4480 <__start+0x440f8>
fffffff0270e447c: 17fed82b     	b	0xfffffff02709a528 <__text+0x2528>
fffffff0270e4480: d4200020     	brk	#0x1
fffffff0270e4484: d503245f     	bti	c
fffffff0270e4488: 79697068     	ldrh	w8, [x3, #0x14b8]
fffffff0270e448c: 900000e9     	adrp	x9, 0xfffffff027100000
fffffff0270e4490: 91003129     	add	x9, x9, #0xc
fffffff0270e4494: 48dffd29     	ldarh	w9, [x9]
fffffff0270e4498: 7100045f     	cmp	w2, #0x1
fffffff0270e449c: 54000161     	b.ne	0xfffffff0270e44c8 <__start+0x44140>
fffffff0270e44a0: 6b09011f     	cmp	w8, w9
fffffff0270e44a4: 54000121     	b.ne	0xfffffff0270e44c8 <__start+0x44140>
fffffff0270e44a8: 340001a1     	cbz	w1, 0xfffffff0270e44dc <__start+0x44154>
fffffff0270e44ac: 7100103f     	cmp	w1, #0x4
fffffff0270e44b0: 54000220     	b.eq	0xfffffff0270e44f4 <__start+0x4416c>
fffffff0270e44b4: d503237f     	pacibsp
fffffff0270e44b8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
fffffff0270e44bc: 910003fd     	mov	x29, sp
fffffff0270e44c0: aa0103e0     	mov	x0, x1
fffffff0270e44c4: 94004158     	bl	0xfffffff0270f4a24 <__start+0x5469c>
fffffff0270e44c8: d2800160     	mov	x0, #0xb        ; =11
fffffff0270e44cc: d2800001     	mov	x1, #0x0        ; =0
fffffff0270e44d0: 1000005e     	adr	x30, 0xfffffff0270e44d8 <__start+0x44150>
fffffff0270e44d4: 17fffafe     	b	0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e44d8: d4200020     	brk	#0x1
fffffff0270e44dc: aa0003e8     	mov	x8, x0
fffffff0270e44e0: aa0803e0     	mov	x0, x8
fffffff0270e44e4: d2800001     	mov	x1, #0x0        ; =0
fffffff0270e44e8: 1000005e     	adr	x30, 0xfffffff0270e44f0 <__start+0x44168>
fffffff0270e44ec: 17fffd92     	b	0xfffffff0270e3b34 <__start+0x437ac>
fffffff0270e44f0: d4200020     	brk	#0x1
fffffff0270e44f4: f945a068     	ldr	x8, [x3, #0xb40]
fffffff0270e44f8: f9005488     	str	x8, [x4, #0xa8]
fffffff0270e44fc: d2800140     	mov	x0, #0xa        ; =10
