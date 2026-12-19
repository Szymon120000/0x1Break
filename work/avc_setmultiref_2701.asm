
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6aec80 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv>:
2bd6aec80: 7f 23 03 d5 	hint	#27
2bd6aec84: ff 43 03 d1 	sub	sp, sp, #208
2bd6aec88: fc 6f 07 a9 	stp	x28, x27, [sp, #112]
2bd6aec8c: fa 67 08 a9 	stp	x26, x25, [sp, #128]
2bd6aec90: f8 5f 09 a9 	stp	x24, x23, [sp, #144]
2bd6aec94: f6 57 0a a9 	stp	x22, x21, [sp, #160]
2bd6aec98: f4 4f 0b a9 	stp	x20, x19, [sp, #176]
2bd6aec9c: fd 7b 0c a9 	stp	x29, x30, [sp, #192]
2bd6aeca0: fd 03 03 91 	add	x29, sp, #192
2bd6aeca4: f5 03 03 aa 	mov	x21, x3
2bd6aeca8: f6 03 02 aa 	mov	x22, x2
2bd6aecac: f4 03 01 aa 	mov	x20, x1
2bd6aecb0: f3 03 00 aa 	mov	x19, x0
2bd6aecb4: bf f3 1a 38 	sturb	wzr, [x29, #-81]
2bd6aecb8: c0 02 00 b4 	cbz	x0, 0x2bd6aed10 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6aecbc: b4 02 00 b4 	cbz	x20, 0x2bd6aed10 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6aecc0: 96 02 00 b4 	cbz	x22, 0x2bd6aed10 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6aecc4: 75 02 00 b4 	cbz	x21, 0x2bd6aed10 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6aecc8: ea 02 a9 94 	bl	0x2c00ef870 <_vsnprintf+0x2c00ef870>
2bd6aeccc: f7 03 00 aa 	mov	x23, x0
2bd6aecd0: e0 03 15 aa 	mov	x0, x21
2bd6aecd4: eb 02 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6aecd8: ff 02 00 eb 	cmp	x23, x0
2bd6aecdc: 61 06 00 54 	b.ne	0x2bd6aeda8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x128>
2bd6aece0: 81 02 40 f9 	ldr	x1, [x20]
2bd6aece4: a2 47 01 d1 	sub	x2, x29, #81
2bd6aece8: 00 00 80 d2 	mov	x0, #0
2bd6aecec: 6a 35 fe 97 	bl	0x2bd63c294 <__Z14AVE_DW_GetBoolPKcS0_Pb>
2bd6aecf0: 40 0e 00 34 	cbz	w0, 0x2bd6aeeb8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x238>
2bd6aecf4: e0 03 15 aa 	mov	x0, x21
2bd6aecf8: fa 01 a9 94 	bl	0x2c00ef4e0 <_vsnprintf+0x2c00ef4e0>
2bd6aecfc: 1f 00 00 71 	cmp	w0, #0
2bd6aed00: e8 07 9f 1a 	cset	w8, ne
2bd6aed04: a8 f3 1a 38 	sturb	w8, [x29, #-81]
2bd6aed08: 37 00 80 52 	mov	w23, #1
2bd6aed0c: 6d 00 00 14 	b	0x2bd6aeec0 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x240>
2bd6aed10: c0 03 80 52 	mov	w0, #30
2bd6aed14: 81 00 80 52 	mov	w1, #4
2bd6aed18: 49 30 fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6aed1c: a0 0c 00 34 	cbz	w0, 0x2bd6aeeb0 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x230>
2bd6aed20: c0 03 80 52 	mov	w0, #30
2bd6aed24: 88 30 fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6aed28: f8 03 00 aa 	mov	x24, x0
2bd6aed2c: 36 30 fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aed30: f7 03 00 aa 	mov	x23, x0
2bd6aed34: 80 00 80 52 	mov	w0, #4
2bd6aed38: 77 30 fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aed3c: b8 09 00 34 	cbz	w24, 0x2bd6aee70 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x1f0>
2bd6aed40: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6aed44: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6aed48: 78 07 00 d0 	adrp	x24, #974848
2bd6aed4c: 18 37 3b 91 	add	x24, x24, #3789
2bd6aed50: 59 ea 82 52 	mov	w25, #5970
2bd6aed54: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6aed58: 9a 07 00 d0 	adrp	x26, #991232
2bd6aed5c: 5a 2f 27 91 	add	x26, x26, #2507
2bd6aed60: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6aed64: db 03 80 52 	mov	w27, #30
2bd6aed68: 20 07 00 b0 	adrp	x0, #937984
2bd6aed6c: 00 e0 28 91 	add	x0, x0, #2616
2bd6aed70: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6aed74: ab 39 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6aed78: 23 30 fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aed7c: f7 03 00 aa 	mov	x23, x0
2bd6aed80: 80 00 80 52 	mov	w0, #4
2bd6aed84: 64 30 fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aed88: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6aed8c: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6aed90: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6aed94: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6aed98: 21 07 00 b0 	adrp	x1, #937984
2bd6aed9c: 21 94 2a 91 	add	x1, x1, #2725
2bd6aeda0: fb 07 00 f9 	str	x27, [sp, #8]
2bd6aeda4: 40 00 00 14 	b	0x2bd6aeea4 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x224>
2bd6aeda8: c0 03 80 52 	mov	w0, #30
2bd6aedac: 81 00 80 52 	mov	w1, #4
2bd6aedb0: 23 30 fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6aedb4: 80 0f 00 34 	cbz	w0, 0x2bd6aefa4 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x324>
2bd6aedb8: c0 03 80 52 	mov	w0, #30
2bd6aedbc: 62 30 fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6aedc0: f9 03 00 aa 	mov	x25, x0
2bd6aedc4: 10 30 fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aedc8: f7 03 00 aa 	mov	x23, x0
2bd6aedcc: 80 00 80 52 	mov	w0, #4
2bd6aedd0: 51 30 fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aedd4: f8 03 00 aa 	mov	x24, x0
2bd6aedd8: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd6aeddc: e0 03 15 aa 	mov	x0, x21
2bd6aede0: a8 02 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6aede4: f9 0b 00 34 	cbz	w25, 0x2bd6aef60 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x2e0>
2bd6aede8: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6aedec: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6aedf0: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6aedf4: 68 07 00 f0 	adrp	x8, #978944
2bd6aedf8: 08 09 0b 91 	add	x8, x8, #706
2bd6aedfc: 9a eb 82 52 	mov	w26, #5980
2bd6aee00: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6aee04: 9b 07 00 d0 	adrp	x27, #991232
2bd6aee08: 7b 2f 27 91 	add	x27, x27, #2507
2bd6aee0c: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6aee10: dc 03 80 52 	mov	w28, #30
2bd6aee14: 60 07 00 d0 	adrp	x0, #974848
2bd6aee18: 00 58 3c 91 	add	x0, x0, #3862
2bd6aee1c: f7 73 00 a9 	stp	x23, x28, [sp]
2bd6aee20: 80 39 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6aee24: f8 2f fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aee28: f7 03 00 aa 	mov	x23, x0
2bd6aee2c: 80 00 80 52 	mov	w0, #4
2bd6aee30: 39 30 fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aee34: f8 03 00 aa 	mov	x24, x0
2bd6aee38: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd6aee3c: e0 03 15 aa 	mov	x0, x21
2bd6aee40: 90 02 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6aee44: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6aee48: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6aee4c: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd6aee50: 68 07 00 f0 	adrp	x8, #978944
2bd6aee54: 08 09 0b 91 	add	x8, x8, #706
2bd6aee58: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6aee5c: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6aee60: 61 07 00 d0 	adrp	x1, #974848
2bd6aee64: 21 18 3e 91 	add	x1, x1, #3974
2bd6aee68: fc 07 00 f9 	str	x28, [sp, #8]
2bd6aee6c: 4b 00 00 14 	b	0x2bd6aef98 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x318>
2bd6aee70: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6aee74: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6aee78: 68 07 00 d0 	adrp	x8, #974848
2bd6aee7c: 08 35 3b 91 	add	x8, x8, #3789
2bd6aee80: 49 ea 82 52 	mov	w9, #5970
2bd6aee84: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6aee88: 88 07 00 d0 	adrp	x8, #991232
2bd6aee8c: 08 2d 27 91 	add	x8, x8, #2507
2bd6aee90: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6aee94: c8 03 80 52 	mov	w8, #30
2bd6aee98: 21 07 00 b0 	adrp	x1, #937984
2bd6aee9c: 21 94 2a 91 	add	x1, x1, #2725
2bd6aeea0: e8 07 00 f9 	str	x8, [sp, #8]
2bd6aeea4: f7 03 00 f9 	str	x23, [sp]
2bd6aeea8: 60 00 80 52 	mov	w0, #3
2bd6aeeac: 21 09 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6aeeb0: 00 7d 80 12 	mov	w0, #-1001
2bd6aeeb4: 49 00 00 14 	b	0x2bd6aefd8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x358>
2bd6aeeb8: 17 00 80 52 	mov	w23, #0
2bd6aeebc: a8 f3 5a 38 	ldurb	w8, [x29, #-81]
2bd6aeec0: 68 32 0f b9 	str	w8, [x19, #3888]
2bd6aeec4: 48 00 80 52 	mov	w8, #2
2bd6aeec8: 68 d6 07 b9 	str	w8, [x19, #2004]
2bd6aeecc: c0 03 80 52 	mov	w0, #30
2bd6aeed0: e1 00 80 52 	mov	w1, #7
2bd6aeed4: da 2f fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6aeed8: 00 08 00 34 	cbz	w0, 0x2bd6aefd8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x358>
2bd6aeedc: c0 03 80 52 	mov	w0, #30
2bd6aeee0: 19 30 fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6aeee4: f6 03 00 aa 	mov	x22, x0
2bd6aeee8: c7 2f fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aeeec: f5 03 00 aa 	mov	x21, x0
2bd6aeef0: e0 00 80 52 	mov	w0, #7
2bd6aeef4: 08 30 fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aeef8: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6aeefc: 89 02 40 f9 	ldr	x9, [x20]
2bd6aef00: aa f3 5a 38 	ldurb	w10, [x29, #-81]
2bd6aef04: 56 05 00 34 	cbz	w22, 0x2bd6aefac <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x32c>
2bd6aef08: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6aef0c: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6aef10: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6aef14: d6 03 80 52 	mov	w22, #30
2bd6aef18: 60 07 00 d0 	adrp	x0, #974848
2bd6aef1c: 00 28 3f 91 	add	x0, x0, #4042
2bd6aef20: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd6aef24: 3f 39 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6aef28: b7 2f fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6aef2c: f5 03 00 aa 	mov	x21, x0
2bd6aef30: e0 00 80 52 	mov	w0, #7
2bd6aef34: f8 2f fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6aef38: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6aef3c: 89 02 40 f9 	ldr	x9, [x20]
2bd6aef40: aa f3 5a 38 	ldurb	w10, [x29, #-81]
2bd6aef44: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6aef48: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6aef4c: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6aef50: 61 07 00 d0 	adrp	x1, #974848
2bd6aef54: 21 d4 3f 91 	add	x1, x1, #4085
2bd6aef58: f6 07 00 f9 	str	x22, [sp, #8]
2bd6aef5c: 1b 00 00 14 	b	0x2bd6aefc8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x348>
2bd6aef60: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6aef64: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6aef68: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6aef6c: 68 07 00 f0 	adrp	x8, #978944
2bd6aef70: 08 09 0b 91 	add	x8, x8, #706
2bd6aef74: 89 eb 82 52 	mov	w9, #5980
2bd6aef78: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6aef7c: 88 07 00 d0 	adrp	x8, #991232
2bd6aef80: 08 2d 27 91 	add	x8, x8, #2507
2bd6aef84: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd6aef88: c8 03 80 52 	mov	w8, #30
2bd6aef8c: 61 07 00 d0 	adrp	x1, #974848
2bd6aef90: 21 18 3e 91 	add	x1, x1, #3974
2bd6aef94: e8 07 00 f9 	str	x8, [sp, #8]
2bd6aef98: f7 03 00 f9 	str	x23, [sp]
2bd6aef9c: 60 00 80 52 	mov	w0, #3
2bd6aefa0: e4 08 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6aefa4: 40 fa 80 12 	mov	w0, #-2003
2bd6aefa8: 0c 00 00 14 	b	0x2bd6aefd8 <__Z37AVE_Prop_AVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x358>
2bd6aefac: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6aefb0: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6aefb4: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6aefb8: c8 03 80 52 	mov	w8, #30
2bd6aefbc: 61 07 00 d0 	adrp	x1, #974848
2bd6aefc0: 21 d4 3f 91 	add	x1, x1, #4085
2bd6aefc4: e8 07 00 f9 	str	x8, [sp, #8]
2bd6aefc8: f5 03 00 f9 	str	x21, [sp]
2bd6aefcc: 60 00 80 52 	mov	w0, #3
2bd6aefd0: d8 08 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6aefd4: 00 00 80 52 	mov	w0, #0
2bd6aefd8: fd 7b 4c a9 	ldp	x29, x30, [sp, #192]
2bd6aefdc: f4 4f 4b a9 	ldp	x20, x19, [sp, #176]
2bd6aefe0: f6 57 4a a9 	ldp	x22, x21, [sp, #160]
2bd6aefe4: f8 5f 49 a9 	ldp	x24, x23, [sp, #144]
2bd6aefe8: fa 67 48 a9 	ldp	x26, x25, [sp, #128]
2bd6aefec: fc 6f 47 a9 	ldp	x28, x27, [sp, #112]
2bd6aeff0: ff 43 03 91 	add	sp, sp, #208
2bd6aeff4: ff 0f 5f d6 	<unknown>
