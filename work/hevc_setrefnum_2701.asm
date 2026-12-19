
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd724758 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv>:
2bd724758: 7f 23 03 d5 	hint	#27
2bd72475c: ff 43 03 d1 	sub	sp, sp, #208
2bd724760: fc 6f 07 a9 	stp	x28, x27, [sp, #112]
2bd724764: fa 67 08 a9 	stp	x26, x25, [sp, #128]
2bd724768: f8 5f 09 a9 	stp	x24, x23, [sp, #144]
2bd72476c: f6 57 0a a9 	stp	x22, x21, [sp, #160]
2bd724770: f4 4f 0b a9 	stp	x20, x19, [sp, #176]
2bd724774: fd 7b 0c a9 	stp	x29, x30, [sp, #192]
2bd724778: fd 03 03 91 	add	x29, sp, #192
2bd72477c: f6 03 03 aa 	mov	x22, x3
2bd724780: f5 03 02 aa 	mov	x21, x2
2bd724784: f4 03 01 aa 	mov	x20, x1
2bd724788: f3 03 00 aa 	mov	x19, x0
2bd72478c: bf c3 1a b8 	stur	wzr, [x29, #-84]
2bd724790: 20 07 00 b4 	cbz	x0, 0x2bd724874 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x11c>
2bd724794: 14 07 00 b4 	cbz	x20, 0x2bd724874 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x11c>
2bd724798: f5 06 00 b4 	cbz	x21, 0x2bd724874 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x11c>
2bd72479c: d6 06 00 b4 	cbz	x22, 0x2bd724874 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x11c>
2bd7247a0: 40 2c a7 94 	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd7247a4: f7 03 00 aa 	mov	x23, x0
2bd7247a8: e0 03 16 aa 	mov	x0, x22
2bd7247ac: 35 2c a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd7247b0: ff 02 00 eb 	cmp	x23, x0
2bd7247b4: c1 0a 00 54 	b.ne	0x2bd72490c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x1b4>
2bd7247b8: a2 53 01 d1 	sub	x2, x29, #84
2bd7247bc: e0 03 16 aa 	mov	x0, x22
2bd7247c0: 61 00 80 52 	mov	w1, #3
2bd7247c4: 3b 2c a7 94 	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd7247c8: a8 c3 5a b8 	ldur	w8, [x29, #-84]
2bd7247cc: 09 05 00 51 	sub	w9, w8, #1
2bd7247d0: 3f 11 00 71 	cmp	w9, #4
2bd7247d4: 42 12 00 54 	b.hs	0x2bd724a1c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2c4>
2bd7247d8: 69 4e 40 91 	add	x9, x19, #19, lsl #12
2bd7247dc: 28 0d 0e b8 	str	w8, [x9, #224]!
2bd7247e0: 68 d6 07 b9 	str	w8, [x19, #2004]
2bd7247e4: c0 03 80 52 	mov	w0, #30
2bd7247e8: e1 00 80 52 	mov	w1, #7
2bd7247ec: 94 59 fb 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7247f0: e0 1c 00 34 	cbz	w0, 0x2bd724b8c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x434>
2bd7247f4: c0 03 80 52 	mov	w0, #30
2bd7247f8: d3 59 fb 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7247fc: f6 03 00 aa 	mov	x22, x0
2bd724800: 81 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd724804: f5 03 00 aa 	mov	x21, x0
2bd724808: e0 00 80 52 	mov	w0, #7
2bd72480c: c2 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724810: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd724814: 89 02 40 f9 	ldr	x9, [x20]
2bd724818: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd72481c: f6 17 00 34 	cbz	w22, 0x2bd724b18 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3c0>
2bd724820: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd724824: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd724828: e0 0b 00 f9 	str	x0, [sp, #16]
2bd72482c: d6 03 80 52 	mov	w22, #30
2bd724830: e0 03 00 90 	adrp	x0, #507904
2bd724834: 00 28 11 91 	add	x0, x0, #1098
2bd724838: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd72483c: f9 62 a7 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd724840: 71 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd724844: f5 03 00 aa 	mov	x21, x0
2bd724848: e0 00 80 52 	mov	w0, #7
2bd72484c: b2 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724850: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd724854: 89 02 40 f9 	ldr	x9, [x20]
2bd724858: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd72485c: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd724860: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd724864: f6 83 00 a9 	stp	x22, x0, [sp, #8]
2bd724868: e1 03 00 90 	adrp	x1, #507904
2bd72486c: 21 c8 11 91 	add	x1, x1, #1138
2bd724870: b0 00 00 14 	b	0x2bd724b30 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3d8>
2bd724874: c0 03 80 52 	mov	w0, #30
2bd724878: 81 00 80 52 	mov	w1, #4
2bd72487c: 70 59 fb 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd724880: a0 0c 00 34 	cbz	w0, 0x2bd724a14 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2bc>
2bd724884: c0 03 80 52 	mov	w0, #30
2bd724888: af 59 fb 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd72488c: f8 03 00 aa 	mov	x24, x0
2bd724890: 5d 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd724894: f7 03 00 aa 	mov	x23, x0
2bd724898: 80 00 80 52 	mov	w0, #4
2bd72489c: 9e 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7248a0: b8 09 00 34 	cbz	w24, 0x2bd7249d4 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x27c>
2bd7248a4: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd7248a8: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd7248ac: d8 03 00 90 	adrp	x24, #491520
2bd7248b0: 18 37 3b 91 	add	x24, x24, #3789
2bd7248b4: f9 d0 88 52 	mov	w25, #18055
2bd7248b8: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd7248bc: 9a 04 00 b0 	adrp	x26, #593920
2bd7248c0: 5a 9b 0b 91 	add	x26, x26, #742
2bd7248c4: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd7248c8: db 03 80 52 	mov	w27, #30
2bd7248cc: 60 03 00 f0 	adrp	x0, #454656
2bd7248d0: 00 e0 28 91 	add	x0, x0, #2616
2bd7248d4: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd7248d8: d2 62 a7 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7248dc: 4a 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7248e0: f7 03 00 aa 	mov	x23, x0
2bd7248e4: 80 00 80 52 	mov	w0, #4
2bd7248e8: 8b 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7248ec: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd7248f0: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd7248f4: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd7248f8: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd7248fc: 61 03 00 f0 	adrp	x1, #454656
2bd724900: 21 94 2a 91 	add	x1, x1, #2725
2bd724904: fb 07 00 f9 	str	x27, [sp, #8]
2bd724908: 40 00 00 14 	b	0x2bd724a08 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2b0>
2bd72490c: c0 03 80 52 	mov	w0, #30
2bd724910: 81 00 80 52 	mov	w1, #4
2bd724914: 4a 59 fb 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd724918: c0 0f 00 34 	cbz	w0, 0x2bd724b10 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3b8>
2bd72491c: c0 03 80 52 	mov	w0, #30
2bd724920: 89 59 fb 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd724924: f9 03 00 aa 	mov	x25, x0
2bd724928: 37 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd72492c: f7 03 00 aa 	mov	x23, x0
2bd724930: 80 00 80 52 	mov	w0, #4
2bd724934: 78 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724938: f8 03 00 aa 	mov	x24, x0
2bd72493c: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd724940: e0 03 16 aa 	mov	x0, x22
2bd724944: cf 2b a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd724948: 39 0c 00 34 	cbz	w25, 0x2bd724acc <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x374>
2bd72494c: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd724950: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd724954: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd724958: c8 03 00 90 	adrp	x8, #491520
2bd72495c: 08 6d 3d 91 	add	x8, x8, #3931
2bd724960: 3a d2 88 52 	mov	w26, #18065
2bd724964: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd724968: 9b 04 00 b0 	adrp	x27, #593920
2bd72496c: 7b 9b 0b 91 	add	x27, x27, #742
2bd724970: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd724974: dc 03 80 52 	mov	w28, #30
2bd724978: c0 03 00 90 	adrp	x0, #491520
2bd72497c: 00 58 3c 91 	add	x0, x0, #3862
2bd724980: f7 73 00 a9 	stp	x23, x28, [sp]
2bd724984: a7 62 a7 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd724988: 1f 59 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd72498c: f7 03 00 aa 	mov	x23, x0
2bd724990: 80 00 80 52 	mov	w0, #4
2bd724994: 60 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724998: f8 03 00 aa 	mov	x24, x0
2bd72499c: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd7249a0: e0 03 16 aa 	mov	x0, x22
2bd7249a4: b7 2b a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd7249a8: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd7249ac: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd7249b0: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd7249b4: c8 03 00 90 	adrp	x8, #491520
2bd7249b8: 08 6d 3d 91 	add	x8, x8, #3931
2bd7249bc: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd7249c0: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd7249c4: c1 03 00 90 	adrp	x1, #491520
2bd7249c8: 21 18 3e 91 	add	x1, x1, #3974
2bd7249cc: fc 07 00 f9 	str	x28, [sp, #8]
2bd7249d0: 4d 00 00 14 	b	0x2bd724b04 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3ac>
2bd7249d4: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd7249d8: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd7249dc: c8 03 00 90 	adrp	x8, #491520
2bd7249e0: 08 35 3b 91 	add	x8, x8, #3789
2bd7249e4: e9 d0 88 52 	mov	w9, #18055
2bd7249e8: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd7249ec: 88 04 00 b0 	adrp	x8, #593920
2bd7249f0: 08 99 0b 91 	add	x8, x8, #742
2bd7249f4: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd7249f8: c8 03 80 52 	mov	w8, #30
2bd7249fc: 61 03 00 f0 	adrp	x1, #454656
2bd724a00: 21 94 2a 91 	add	x1, x1, #2725
2bd724a04: e8 07 00 f9 	str	x8, [sp, #8]
2bd724a08: f7 03 00 f9 	str	x23, [sp]
2bd724a0c: 60 00 80 52 	mov	w0, #3
2bd724a10: 48 32 a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd724a14: 00 7d 80 12 	mov	w0, #-1001
2bd724a18: 5d 00 00 14 	b	0x2bd724b8c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x434>
2bd724a1c: c0 03 80 52 	mov	w0, #30
2bd724a20: 81 00 80 52 	mov	w1, #4
2bd724a24: 06 59 fb 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd724a28: 00 0b 00 34 	cbz	w0, 0x2bd724b88 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x430>
2bd724a2c: c0 03 80 52 	mov	w0, #30
2bd724a30: 45 59 fb 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd724a34: f8 03 00 aa 	mov	x24, x0
2bd724a38: f3 58 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd724a3c: f7 03 00 aa 	mov	x23, x0
2bd724a40: 80 00 80 52 	mov	w0, #4
2bd724a44: 34 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724a48: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd724a4c: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd724a50: b8 07 00 34 	cbz	w24, 0x2bd724b44 <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3ec>
2bd724a54: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd724a58: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd724a5c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd724a60: f8 03 00 f0 	adrp	x24, #520192
2bd724a64: 18 33 2b 91 	add	x24, x24, #2764
2bd724a68: 59 d3 88 52 	mov	w25, #18074
2bd724a6c: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd724a70: 9a 04 00 b0 	adrp	x26, #593920
2bd724a74: 5a 9b 0b 91 	add	x26, x26, #742
2bd724a78: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd724a7c: db 03 80 52 	mov	w27, #30
2bd724a80: c0 03 00 d0 	adrp	x0, #499712
2bd724a84: 00 dc 03 91 	add	x0, x0, #247
2bd724a88: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd724a8c: 65 62 a7 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd724a90: dd 58 fb 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd724a94: f7 03 00 aa 	mov	x23, x0
2bd724a98: 80 00 80 52 	mov	w0, #4
2bd724a9c: 1e 59 fb 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd724aa0: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd724aa4: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd724aa8: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd724aac: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd724ab0: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd724ab4: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd724ab8: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd724abc: c1 03 00 d0 	adrp	x1, #499712
2bd724ac0: 21 08 05 91 	add	x1, x1, #322
2bd724ac4: fb 07 00 f9 	str	x27, [sp, #8]
2bd724ac8: 2d 00 00 14 	b	0x2bd724b7c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x424>
2bd724acc: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd724ad0: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd724ad4: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd724ad8: c8 03 00 90 	adrp	x8, #491520
2bd724adc: 08 6d 3d 91 	add	x8, x8, #3931
2bd724ae0: 29 d2 88 52 	mov	w9, #18065
2bd724ae4: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd724ae8: 88 04 00 b0 	adrp	x8, #593920
2bd724aec: 08 99 0b 91 	add	x8, x8, #742
2bd724af0: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd724af4: c8 03 80 52 	mov	w8, #30
2bd724af8: c1 03 00 90 	adrp	x1, #491520
2bd724afc: 21 18 3e 91 	add	x1, x1, #3974
2bd724b00: e8 07 00 f9 	str	x8, [sp, #8]
2bd724b04: f7 03 00 f9 	str	x23, [sp]
2bd724b08: 60 00 80 52 	mov	w0, #3
2bd724b0c: 09 32 a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd724b10: 40 fa 80 12 	mov	w0, #-2003
2bd724b14: 1e 00 00 14 	b	0x2bd724b8c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x434>
2bd724b18: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd724b1c: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd724b20: c8 03 80 52 	mov	w8, #30
2bd724b24: e1 03 00 90 	adrp	x1, #507904
2bd724b28: 21 c8 11 91 	add	x1, x1, #1138
2bd724b2c: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd724b30: f5 03 00 f9 	str	x21, [sp]
2bd724b34: 60 00 80 52 	mov	w0, #3
2bd724b38: fe 31 a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd724b3c: 00 00 80 52 	mov	w0, #0
2bd724b40: 13 00 00 14 	b	0x2bd724b8c <__Z31AVE_Prop_HEVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x434>
2bd724b44: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd724b48: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd724b4c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd724b50: e8 03 00 f0 	adrp	x8, #520192
2bd724b54: 08 31 2b 91 	add	x8, x8, #2764
2bd724b58: 49 d3 88 52 	mov	w9, #18074
2bd724b5c: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd724b60: 88 04 00 b0 	adrp	x8, #593920
2bd724b64: 08 99 0b 91 	add	x8, x8, #742
2bd724b68: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd724b6c: c8 03 80 52 	mov	w8, #30
2bd724b70: c1 03 00 d0 	adrp	x1, #499712
2bd724b74: 21 08 05 91 	add	x1, x1, #322
2bd724b78: e8 07 00 f9 	str	x8, [sp, #8]
2bd724b7c: f7 03 00 f9 	str	x23, [sp]
2bd724b80: 60 00 80 52 	mov	w0, #3
2bd724b84: eb 31 a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd724b88: 60 fa 80 12 	mov	w0, #-2004
2bd724b8c: fd 7b 4c a9 	ldp	x29, x30, [sp, #192]
2bd724b90: f4 4f 4b a9 	ldp	x20, x19, [sp, #176]
2bd724b94: f6 57 4a a9 	ldp	x22, x21, [sp, #160]
2bd724b98: f8 5f 49 a9 	ldp	x24, x23, [sp, #144]
2bd724b9c: fa 67 48 a9 	ldp	x26, x25, [sp, #128]
2bd724ba0: fc 6f 47 a9 	ldp	x28, x27, [sp, #112]
2bd724ba4: ff 43 03 91 	add	sp, sp, #208
2bd724ba8: ff 0f 5f d6 	<unknown>
