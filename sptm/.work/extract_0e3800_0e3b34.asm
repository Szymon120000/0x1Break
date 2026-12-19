fffffff0270e3800: f90013e8     	str	x8, [sp, #0x20]
fffffff0270e3804: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3808: 9139dd08     	add	x8, x8, #0xe77
fffffff0270e380c: 5280a849     	mov	w9, #0x542      ; =1346
fffffff0270e3810: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270e3814: b0fff9a8     	adrp	x8, 0xfffffff027018000
fffffff0270e3818: 91222908     	add	x8, x8, #0x88a
fffffff0270e381c: d0fff989     	adrp	x9, 0xfffffff027015000
fffffff0270e3820: 9110d929     	add	x9, x9, #0x436
fffffff0270e3824: a90023e9     	stp	x9, x8, [sp]
fffffff0270e3828: 90fff9a2     	adrp	x2, 0xfffffff027017000
fffffff0270e382c: 911ab842     	add	x2, x2, #0x6ae
fffffff0270e3830: 528005a0     	mov	w0, #0x2d       ; =45
fffffff0270e3834: 940043f0     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e3838: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e383c: 911ee929     	add	x9, x9, #0x7ba
fffffff0270e3840: a90023e9     	stp	x9, x8, [sp]
fffffff0270e3844: b0fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e3848: 911f7400     	add	x0, x0, #0x7dd
fffffff0270e384c: 940043da     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e3850: d503237f     	pacibsp
fffffff0270e3854: d10283ff     	sub	sp, sp, #0xa0
fffffff0270e3858: a9065ff8     	stp	x24, x23, [sp, #0x60]
fffffff0270e385c: a90757f6     	stp	x22, x21, [sp, #0x70]
fffffff0270e3860: a9084ff4     	stp	x20, x19, [sp, #0x80]
fffffff0270e3864: a9097bfd     	stp	x29, x30, [sp, #0x90]
fffffff0270e3868: 910243fd     	add	x29, sp, #0x90
fffffff0270e386c: d53efb2b     	mrs	x11, S3_6_C15_C11_1
fffffff0270e3870: 396c016a     	ldrb	w10, [x11, #0xb00]
fffffff0270e3874: d360fc14     	lsr	x20, x0, #32
fffffff0270e3878: d370dc09     	ubfx	x9, x0, #48, #8
fffffff0270e387c: d0fffd68     	adrp	x8, 0xfffffff027091000
fffffff0270e3880: 9139a108     	add	x8, x8, #0xe68
fffffff0270e3884: 8b341108     	add	x8, x8, w20, uxtb #4
fffffff0270e3888: f940050c     	ldr	x12, [x8, #0x8]
fffffff0270e388c: f905856c     	str	x12, [x11, #0xb08]
fffffff0270e3890: f27a041f     	tst	x0, #0xc0
fffffff0270e3894: 540006a1     	b.ne	0xfffffff0270e3968 <__start+0x435e0>
fffffff0270e3898: f9400108     	ldr	x8, [x8]
fffffff0270e389c: b40002c8     	cbz	x8, 0xfffffff0270e38f4 <__start+0x4356c>
fffffff0270e38a0: 9240140c     	and	x12, x0, #0x3f
fffffff0270e38a4: 8b0c058c     	add	x12, x12, x12, lsl #1
fffffff0270e38a8: 8b0c0d0c     	add	x12, x8, x12, lsl #3
fffffff0270e38ac: f9400188     	ldr	x8, [x12]
fffffff0270e38b0: b4000228     	cbz	x8, 0xfffffff0270e38f4 <__start+0x4356c>
fffffff0270e38b4: f9459d6d     	ldr	x13, [x11, #0xb38]
fffffff0270e38b8: f10005bf     	cmp	x13, #0x1
fffffff0270e38bc: 1a9f97e1     	cset	w1, hi
fffffff0270e38c0: 396cc16b     	ldrb	w11, [x11, #0xb30]
fffffff0270e38c4: 7100597f     	cmp	w11, #0x16
fffffff0270e38c8: 54000860     	b.eq	0xfffffff0270e39d4 <__start+0x4364c>
fffffff0270e38cc: 7100517f     	cmp	w11, #0x14
fffffff0270e38d0: 540008a0     	b.eq	0xfffffff0270e39e4 <__start+0x4365c>
fffffff0270e38d4: aa0803e0     	mov	x0, x8
fffffff0270e38d8: a9497bfd     	ldp	x29, x30, [sp, #0x90]
fffffff0270e38dc: a9484ff4     	ldp	x20, x19, [sp, #0x80]
fffffff0270e38e0: a94757f6     	ldp	x22, x21, [sp, #0x70]
fffffff0270e38e4: a9465ff8     	ldp	x24, x23, [sp, #0x60]
fffffff0270e38e8: 910283ff     	add	sp, sp, #0xa0
fffffff0270e38ec: d50323ff     	autibsp
fffffff0270e38f0: 17fedae1     	b	0xfffffff02709a474 <__text+0x2474>
fffffff0270e38f4: 7100115f     	cmp	w10, #0x4
fffffff0270e38f8: 54000b48     	b.hi	0xfffffff0270e3a60 <__start+0x436d8>
fffffff0270e38fc: 90fff9e8     	adrp	x8, 0xfffffff02701f000
fffffff0270e3900: 9115e108     	add	x8, x8, #0x578
fffffff0270e3904: f86a5915     	ldr	x21, [x8, w10, uxtw #3]
fffffff0270e3908: 7100113f     	cmp	w9, #0x4
fffffff0270e390c: 54000b28     	b.hi	0xfffffff0270e3a70 <__start+0x436e8>
fffffff0270e3910: aa0003f7     	mov	x23, x0
fffffff0270e3914: d370c808     	ubfx	x8, x0, #48, #3
fffffff0270e3918: 90fff9e9     	adrp	x9, 0xfffffff02701f000
fffffff0270e391c: 9115e129     	add	x9, x9, #0x578
fffffff0270e3920: f8687936     	ldr	x22, [x9, x8, lsl #3]
fffffff0270e3924: 12001e80     	and	w0, w20, #0xff
fffffff0270e3928: 97fffd5d     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e392c: aa0003f3     	mov	x19, x0
fffffff0270e3930: 12001e80     	and	w0, w20, #0xff
fffffff0270e3934: 12001ee1     	and	w1, w23, #0xff
fffffff0270e3938: 97fffdce     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e393c: a90283f3     	stp	x19, x0, [sp, #0x28]
fffffff0270e3940: a901dbf5     	stp	x21, x22, [sp, #0x18]
fffffff0270e3944: 5280db08     	mov	w8, #0x6d8      ; =1752
fffffff0270e3948: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e394c: 91117129     	add	x9, x9, #0x45c
fffffff0270e3950: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff0270e3954: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3958: 91232108     	add	x8, x8, #0x8c8
fffffff0270e395c: b0fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e3960: 91205042     	add	x2, x2, #0x814
fffffff0270e3964: 14000019     	b	0xfffffff0270e39c8 <__start+0x43640>
fffffff0270e3968: d3609c08     	ubfx	x8, x0, #32, #8
fffffff0270e396c: 92401c0a     	and	x10, x0, #0xff
fffffff0270e3970: 5280080b     	mov	w11, #0x40      ; =64
fffffff0270e3974: f9002beb     	str	x11, [sp, #0x50]
fffffff0270e3978: d0fff98b     	adrp	x11, 0xfffffff027015000
fffffff0270e397c: 912f116b     	add	x11, x11, #0xbc4
fffffff0270e3980: a9042fea     	stp	x10, x11, [sp, #0x40]
fffffff0270e3984: b0fff98a     	adrp	x10, 0xfffffff027014000
fffffff0270e3988: 913a014a     	add	x10, x10, #0xe80
fffffff0270e398c: b0fff98b     	adrp	x11, 0xfffffff027014000
fffffff0270e3990: 9139dd6b     	add	x11, x11, #0xe77
fffffff0270e3994: a9032be8     	stp	x8, x10, [sp, #0x30]
fffffff0270e3998: a9022fe9     	stp	x9, x11, [sp, #0x20]
fffffff0270e399c: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e39a0: 9139b508     	add	x8, x8, #0xe6d
fffffff0270e39a4: 528022c9     	mov	w9, #0x116      ; =278
fffffff0270e39a8: b0fff9aa     	adrp	x10, 0xfffffff027018000
fffffff0270e39ac: 9122294a     	add	x10, x10, #0x88a
fffffff0270e39b0: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270e39b4: d0fff988     	adrp	x8, 0xfffffff027015000
fffffff0270e39b8: 912e9908     	add	x8, x8, #0xba6
fffffff0270e39bc: 90fff9a2     	adrp	x2, 0xfffffff027017000
fffffff0270e39c0: 912d0442     	add	x2, x2, #0xb41
fffffff0270e39c4: f90007ea     	str	x10, [sp, #0x8]
fffffff0270e39c8: f90003e8     	str	x8, [sp]
fffffff0270e39cc: 52800620     	mov	w0, #0x31       ; =49
fffffff0270e39d0: 94004389     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e39d4: 3940218b     	ldrb	w11, [x12, #0x8]
fffffff0270e39d8: 3600054b     	tbz	w11, #0x0, 0xfffffff0270e3a80 <__start+0x436f8>
fffffff0270e39dc: 52800021     	mov	w1, #0x1        ; =1
fffffff0270e39e0: 17ffffbd     	b	0xfffffff0270e38d4 <__start+0x4354c>
fffffff0270e39e4: 3940218b     	ldrb	w11, [x12, #0x8]
fffffff0270e39e8: 370ff76b     	tbnz	w11, #0x1, 0xfffffff0270e38d4 <__start+0x4354c>
fffffff0270e39ec: aa0003f6     	mov	x22, x0
fffffff0270e39f0: 90fff9e8     	adrp	x8, 0xfffffff02701f000
fffffff0270e39f4: 9115e108     	add	x8, x8, #0x578
fffffff0270e39f8: 7100115f     	cmp	w10, #0x4
fffffff0270e39fc: 540008e8     	b.hi	0xfffffff0270e3b18 <__start+0x43790>
fffffff0270e3a00: f86a5915     	ldr	x21, [x8, w10, uxtw #3]
fffffff0270e3a04: 7100113f     	cmp	w9, #0x4
fffffff0270e3a08: 54000908     	b.hi	0xfffffff0270e3b28 <__start+0x437a0>
fffffff0270e3a0c: d370cac9     	ubfx	x9, x22, #48, #3
fffffff0270e3a10: f8697917     	ldr	x23, [x8, x9, lsl #3]
fffffff0270e3a14: 12001e80     	and	w0, w20, #0xff
fffffff0270e3a18: 97fffd21     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e3a1c: aa0003f3     	mov	x19, x0
fffffff0270e3a20: 12001e80     	and	w0, w20, #0xff
fffffff0270e3a24: 12001ec1     	and	w1, w22, #0xff
fffffff0270e3a28: 97fffd92     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e3a2c: a90283f3     	stp	x19, x0, [sp, #0x28]
fffffff0270e3a30: a901dff5     	stp	x21, x23, [sp, #0x18]
fffffff0270e3a34: 5280e128     	mov	w8, #0x709      ; =1801
fffffff0270e3a38: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e3a3c: 91117129     	add	x9, x9, #0x45c
fffffff0270e3a40: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff0270e3a44: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3a48: 91232108     	add	x8, x8, #0x8c8
fffffff0270e3a4c: b0fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e3a50: 91205042     	add	x2, x2, #0x814
fffffff0270e3a54: f90003e8     	str	x8, [sp]
fffffff0270e3a58: 52800e00     	mov	w0, #0x70       ; =112
fffffff0270e3a5c: 94004366     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e3a60: b0fff995     	adrp	x21, 0xfffffff027014000
fffffff0270e3a64: 913a4ab5     	add	x21, x21, #0xe92
fffffff0270e3a68: 7100113f     	cmp	w9, #0x4
fffffff0270e3a6c: 54fff529     	b.ls	0xfffffff0270e3910 <__start+0x43588>
fffffff0270e3a70: aa0003f7     	mov	x23, x0
fffffff0270e3a74: b0fff996     	adrp	x22, 0xfffffff027014000
fffffff0270e3a78: 913a4ad6     	add	x22, x22, #0xe92
fffffff0270e3a7c: 17ffffaa     	b	0xfffffff0270e3924 <__start+0x4359c>
fffffff0270e3a80: aa0003f5     	mov	x21, x0
fffffff0270e3a84: 7100115f     	cmp	w10, #0x4
fffffff0270e3a88: 540003a8     	b.hi	0xfffffff0270e3afc <__start+0x43774>
fffffff0270e3a8c: 90fff9e8     	adrp	x8, 0xfffffff02701f000
fffffff0270e3a90: 9115e108     	add	x8, x8, #0x578
fffffff0270e3a94: f86a5916     	ldr	x22, [x8, w10, uxtw #3]
fffffff0270e3a98: 7100113f     	cmp	w9, #0x4
fffffff0270e3a9c: 54000388     	b.hi	0xfffffff0270e3b0c <__start+0x43784>
fffffff0270e3aa0: d370caa8     	ubfx	x8, x21, #48, #3
fffffff0270e3aa4: 90fff9e9     	adrp	x9, 0xfffffff02701f000
fffffff0270e3aa8: 9115e129     	add	x9, x9, #0x578
fffffff0270e3aac: f8687937     	ldr	x23, [x9, x8, lsl #3]
fffffff0270e3ab0: 12001e80     	and	w0, w20, #0xff
fffffff0270e3ab4: 97fffcfa     	bl	0xfffffff0270e2e9c <__start+0x42b14>
fffffff0270e3ab8: aa0003f3     	mov	x19, x0
fffffff0270e3abc: 12001e80     	and	w0, w20, #0xff
fffffff0270e3ac0: 12001ea1     	and	w1, w21, #0xff
fffffff0270e3ac4: 97fffd6b     	bl	0xfffffff0270e3070 <__start+0x42ce8>
fffffff0270e3ac8: a90283f3     	stp	x19, x0, [sp, #0x28]
fffffff0270e3acc: a901dff6     	stp	x22, x23, [sp, #0x18]
fffffff0270e3ad0: 5280de88     	mov	w8, #0x6f4      ; =1780
fffffff0270e3ad4: b0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e3ad8: 91117129     	add	x9, x9, #0x45c
fffffff0270e3adc: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff0270e3ae0: b0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e3ae4: 91232108     	add	x8, x8, #0x8c8
fffffff0270e3ae8: b0fff982     	adrp	x2, 0xfffffff027014000
fffffff0270e3aec: 91205042     	add	x2, x2, #0x814
fffffff0270e3af0: f90003e8     	str	x8, [sp]
fffffff0270e3af4: 52800c40     	mov	w0, #0x62       ; =98
fffffff0270e3af8: 9400433f     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e3afc: b0fff996     	adrp	x22, 0xfffffff027014000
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
