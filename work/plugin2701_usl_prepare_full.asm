
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6197c0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc>:
2bd6197c0: 7f 23 03 d5 	hint	#27
2bd6197c4: fc 6f ba a9 	stp	x28, x27, [sp, #-96]!
2bd6197c8: fa 67 01 a9 	stp	x26, x25, [sp, #16]
2bd6197cc: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd6197d0: f6 57 03 a9 	stp	x22, x21, [sp, #48]
2bd6197d4: f4 4f 04 a9 	stp	x20, x19, [sp, #64]
2bd6197d8: fd 7b 05 a9 	stp	x29, x30, [sp, #80]
2bd6197dc: fd 43 01 91 	add	x29, sp, #80
2bd6197e0: 09 94 85 52 	mov	w9, #11424
2bd6197e4: 29 00 a0 72 	movk	w9, #1, lsl #16
2bd6197e8: 71 fd 08 d0 	adrp	x17, #301654016
2bd6197ec: 31 42 1e 91 	add	x17, x17, #1936
2bd6197f0: 30 02 40 f9 	ldr	x16, [x17]
2bd6197f4: 11 0a 3f d7 	<unknown>
2bd6197f8: ff 4b 40 d1 	sub	sp, sp, #18, lsl #12
2bd6197fc: ff 83 32 d1 	sub	sp, sp, #3232
2bd619800: f5 03 02 aa 	mov	x21, x2
2bd619804: f4 03 01 aa 	mov	x20, x1
2bd619808: f3 03 00 aa 	mov	x19, x0
2bd61980c: c8 55 05 d0 	adrp	x8, #179019776
2bd619810: 08 c9 47 f9 	ldr	x8, [x8, #3984]
2bd619814: 08 01 40 f9 	ldr	x8, [x8]
2bd619818: a8 03 1a f8 	stur	x8, [x29, #-96]
2bd61981c: 00 05 80 52 	mov	w0, #40
2bd619820: e1 00 80 52 	mov	w1, #7
2bd619824: 86 85 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619828: 00 05 00 34 	cbz	w0, 0x2bd6198c8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x108>
2bd61982c: 00 05 80 52 	mov	w0, #40
2bd619830: c5 85 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619834: f7 03 00 aa 	mov	x23, x0
2bd619838: 73 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61983c: f6 03 00 aa 	mov	x22, x0
2bd619840: e0 00 80 52 	mov	w0, #7
2bd619844: b4 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619848: b7 02 00 34 	cbz	w23, 0x2bd61989c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xdc>
2bd61984c: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd619850: f7 0d 00 f0 	adrp	x23, #1830912
2bd619854: f7 36 16 91 	add	x23, x23, #1421
2bd619858: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd61985c: e0 0b 00 f9 	str	x0, [sp, #16]
2bd619860: 18 05 80 52 	mov	w24, #40
2bd619864: c0 0b 00 b0 	adrp	x0, #1544192
2bd619868: 00 a0 24 91 	add	x0, x0, #2344
2bd61986c: f6 63 00 a9 	stp	x22, x24, [sp]
2bd619870: ec 8e ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619874: 64 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619878: f6 03 00 aa 	mov	x22, x0
2bd61987c: e0 00 80 52 	mov	w0, #7
2bd619880: a5 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619884: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd619888: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd61988c: f8 83 00 a9 	stp	x24, x0, [sp, #8]
2bd619890: c1 0b 00 b0 	adrp	x1, #1544192
2bd619894: 21 9c 25 91 	add	x1, x1, #2407
2bd619898: 09 00 00 14 	b	0x2bd6198bc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xfc>
2bd61989c: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd6198a0: e8 0d 00 f0 	adrp	x8, #1830912
2bd6198a4: 08 35 16 91 	add	x8, x8, #1421
2bd6198a8: e8 cf 01 a9 	stp	x8, x19, [sp, #24]
2bd6198ac: 08 05 80 52 	mov	w8, #40
2bd6198b0: c1 0b 00 b0 	adrp	x1, #1544192
2bd6198b4: 21 9c 25 91 	add	x1, x1, #2407
2bd6198b8: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd6198bc: f6 03 00 f9 	str	x22, [sp]
2bd6198c0: 60 00 80 52 	mov	w0, #3
2bd6198c4: 9b 5e ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6198c8: 33 04 00 b4 	cbz	x19, 0x2bd61994c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x18c>
2bd6198cc: 14 04 00 b4 	cbz	x20, 0x2bd61994c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x18c>
2bd6198d0: 88 02 40 f9 	ldr	x8, [x20]
2bd6198d4: 28 08 00 b4 	cbz	x8, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198d8: 89 06 40 f9 	ldr	x9, [x20, #8]
2bd6198dc: e9 07 00 b4 	cbz	x9, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198e0: 89 0a 40 f9 	ldr	x9, [x20, #16]
2bd6198e4: a9 07 00 b4 	cbz	x9, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198e8: 08 59 40 b9 	ldr	w8, [x8, #88]
2bd6198ec: 1f 0d 00 71 	cmp	w8, #3
2bd6198f0: 40 1f 00 54 	b.eq	0x2bd619cd8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x518>
2bd6198f4: 1f 09 00 71 	cmp	w8, #2
2bd6198f8: c0 17 00 54 	b.eq	0x2bd619bf0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x430>
2bd6198fc: 1f 05 00 71 	cmp	w8, #1
2bd619900: 01 2e 00 54 	b.ne	0x2bd619ec0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x700>
2bd619904: 88 8e 47 f9 	ldr	x8, [x20, #3864]
2bd619908: c8 1e 00 b5 	cbnz	x8, 0x2bd619ce0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x520>
2bd61990c: 00 05 80 52 	mov	w0, #40
2bd619910: 81 00 80 52 	mov	w1, #4
2bd619914: 4a 85 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619918: c0 0e 00 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61991c: 00 05 80 52 	mov	w0, #40
2bd619920: 89 85 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619924: f7 03 00 aa 	mov	x23, x0
2bd619928: 37 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61992c: f6 03 00 aa 	mov	x22, x0
2bd619930: 80 00 80 52 	mov	w0, #4
2bd619934: 78 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619938: 17 48 00 34 	cbz	w23, 0x2bd61a238 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa78>
2bd61993c: f7 0d 00 f0 	adrp	x23, #1830912
2bd619940: f7 8a 1a 91 	add	x23, x23, #1698
2bd619944: f8 46 80 52 	mov	w24, #567
2bd619948: ba 01 00 14 	b	0x2bd61a030 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x870>
2bd61994c: 00 05 80 52 	mov	w0, #40
2bd619950: 81 00 80 52 	mov	w1, #4
2bd619954: 3a 85 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619958: c0 0c 00 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61995c: 00 05 80 52 	mov	w0, #40
2bd619960: 79 85 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619964: f7 03 00 aa 	mov	x23, x0
2bd619968: 27 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61996c: f6 03 00 aa 	mov	x22, x0
2bd619970: 80 00 80 52 	mov	w0, #4
2bd619974: 68 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619978: 57 08 00 34 	cbz	w23, 0x2bd619a80 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2c0>
2bd61997c: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd619980: f7 0d 00 f0 	adrp	x23, #1830912
2bd619984: f7 86 16 91 	add	x23, x23, #1441
2bd619988: 58 45 80 52 	mov	w24, #554
2bd61998c: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd619990: f9 0d 00 f0 	adrp	x25, #1830912
2bd619994: 39 37 16 91 	add	x25, x25, #1421
2bd619998: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd61999c: 1a 05 80 52 	mov	w26, #40
2bd6199a0: 60 0c 00 d0 	adrp	x0, #1630208
2bd6199a4: 00 a4 10 91 	add	x0, x0, #1065
2bd6199a8: f6 6b 00 a9 	stp	x22, x26, [sp]
2bd6199ac: 9d 8e ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6199b0: 15 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6199b4: f6 03 00 aa 	mov	x22, x0
2bd6199b8: 80 00 80 52 	mov	w0, #4
2bd6199bc: 56 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6199c0: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6199c4: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd6199c8: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd6199cc: 61 0c 00 d0 	adrp	x1, #1630208
2bd6199d0: 21 54 12 91 	add	x1, x1, #1173
2bd6199d4: 29 00 00 14 	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd6199d8: 00 05 80 52 	mov	w0, #40
2bd6199dc: 81 00 80 52 	mov	w1, #4
2bd6199e0: 17 85 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6199e4: 60 08 00 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd6199e8: 00 05 80 52 	mov	w0, #40
2bd6199ec: 56 85 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6199f0: f7 03 00 aa 	mov	x23, x0
2bd6199f4: 04 85 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6199f8: f6 03 00 aa 	mov	x22, x0
2bd6199fc: 80 00 80 52 	mov	w0, #4
2bd619a00: 45 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619a04: 88 26 40 a9 	ldp	x8, x9, [x20]
2bd619a08: 8a 0a 40 f9 	ldr	x10, [x20, #16]
2bd619a0c: 37 05 00 34 	cbz	w23, 0x2bd619ab0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2f0>
2bd619a10: e9 ab 03 a9 	stp	x9, x10, [sp, #56]
2bd619a14: f7 0d 00 f0 	adrp	x23, #1830912
2bd619a18: f7 2e 17 91 	add	x23, x23, #1483
2bd619a1c: f8 45 80 52 	mov	w24, #559
2bd619a20: f7 a3 02 a9 	stp	x23, x8, [sp, #40]
2bd619a24: f9 0d 00 f0 	adrp	x25, #1830912
2bd619a28: 39 37 16 91 	add	x25, x25, #1421
2bd619a2c: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd619a30: e0 0b 00 f9 	str	x0, [sp, #16]
2bd619a34: 1a 05 80 52 	mov	w26, #40
2bd619a38: e0 0d 00 d0 	adrp	x0, #1826816
2bd619a3c: 00 14 13 91 	add	x0, x0, #1221
2bd619a40: f6 6b 00 a9 	stp	x22, x26, [sp]
2bd619a44: 77 8e ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619a48: ef 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619a4c: f6 03 00 aa 	mov	x22, x0
2bd619a50: 80 00 80 52 	mov	w0, #4
2bd619a54: 30 85 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619a58: 80 02 c0 3d 	ldr	q0, [x20]
2bd619a5c: 88 0a 40 f9 	ldr	x8, [x20, #16]
2bd619a60: e8 23 00 f9 	str	x8, [sp, #64]
2bd619a64: e0 0f 80 3d 	str	q0, [sp, #48]
2bd619a68: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd619a6c: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd619a70: e1 0d 00 d0 	adrp	x1, #1826816
2bd619a74: 21 ec 13 91 	add	x1, x1, #1275
2bd619a78: fa 07 00 f9 	str	x26, [sp, #8]
2bd619a7c: 1a 00 00 14 	b	0x2bd619ae4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x324>
2bd619a80: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd619a84: e8 0d 00 f0 	adrp	x8, #1830912
2bd619a88: 08 85 16 91 	add	x8, x8, #1441
2bd619a8c: 49 45 80 52 	mov	w9, #554
2bd619a90: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd619a94: e8 0d 00 f0 	adrp	x8, #1830912
2bd619a98: 08 35 16 91 	add	x8, x8, #1421
2bd619a9c: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd619aa0: 08 05 80 52 	mov	w8, #40
2bd619aa4: 61 0c 00 d0 	adrp	x1, #1630208
2bd619aa8: 21 54 12 91 	add	x1, x1, #1173
2bd619aac: 0d 00 00 14 	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd619ab0: e9 ab 03 a9 	stp	x9, x10, [sp, #56]
2bd619ab4: e8 1b 00 f9 	str	x8, [sp, #48]
2bd619ab8: e8 0d 00 f0 	adrp	x8, #1830912
2bd619abc: 08 2d 17 91 	add	x8, x8, #1483
2bd619ac0: e9 45 80 52 	mov	w9, #559
2bd619ac4: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd619ac8: e8 0d 00 f0 	adrp	x8, #1830912
2bd619acc: 08 35 16 91 	add	x8, x8, #1421
2bd619ad0: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd619ad4: 08 05 80 52 	mov	w8, #40
2bd619ad8: e1 0d 00 d0 	adrp	x1, #1826816
2bd619adc: 21 ec 13 91 	add	x1, x1, #1275
2bd619ae0: e8 07 00 f9 	str	x8, [sp, #8]
2bd619ae4: f6 03 00 f9 	str	x22, [sp]
2bd619ae8: 60 00 80 52 	mov	w0, #3
2bd619aec: 11 5e ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd619af0: 16 7d 80 12 	mov	w22, #-1001
2bd619af4: 00 05 80 52 	mov	w0, #40
2bd619af8: e1 00 80 52 	mov	w1, #7
2bd619afc: d0 84 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619b00: 80 05 00 34 	cbz	w0, 0x2bd619bb0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3f0>
2bd619b04: 00 05 80 52 	mov	w0, #40
2bd619b08: 0f 85 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619b0c: f8 03 00 aa 	mov	x24, x0
2bd619b10: bd 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619b14: f7 03 00 aa 	mov	x23, x0
2bd619b18: e0 00 80 52 	mov	w0, #7
2bd619b1c: fe 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619b20: f8 02 00 34 	cbz	w24, 0x2bd619b7c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3bc>
2bd619b24: f8 03 16 aa 	mov	x24, x22
2bd619b28: f5 63 03 a9 	stp	x21, x24, [sp, #48]
2bd619b2c: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd619b30: f9 0d 00 f0 	adrp	x25, #1830912
2bd619b34: 39 37 16 91 	add	x25, x25, #1421
2bd619b38: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd619b3c: 1a 05 80 52 	mov	w26, #40
2bd619b40: c0 0b 00 b0 	adrp	x0, #1544192
2bd619b44: 00 4c 28 91 	add	x0, x0, #2579
2bd619b48: f7 6b 00 a9 	stp	x23, x26, [sp]
2bd619b4c: 35 8e ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619b50: ad 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619b54: f7 03 00 aa 	mov	x23, x0
2bd619b58: e0 00 80 52 	mov	w0, #7
2bd619b5c: ee 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619b60: f5 63 03 a9 	stp	x21, x24, [sp, #48]
2bd619b64: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd619b68: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd619b6c: c1 0b 00 b0 	adrp	x1, #1544192
2bd619b70: 21 e0 28 91 	add	x1, x1, #2616
2bd619b74: fa 07 00 f9 	str	x26, [sp, #8]
2bd619b78: 0b 00 00 14 	b	0x2bd619ba4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3e4>
2bd619b7c: e8 03 16 aa 	mov	x8, x22
2bd619b80: f5 23 03 a9 	stp	x21, x8, [sp, #48]
2bd619b84: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd619b88: e8 0d 00 f0 	adrp	x8, #1830912
2bd619b8c: 08 35 16 91 	add	x8, x8, #1421
2bd619b90: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd619b94: 08 05 80 52 	mov	w8, #40
2bd619b98: c1 0b 00 b0 	adrp	x1, #1544192
2bd619b9c: 21 e0 28 91 	add	x1, x1, #2616
2bd619ba0: e8 07 00 f9 	str	x8, [sp, #8]
2bd619ba4: f7 03 00 f9 	str	x23, [sp]
2bd619ba8: 60 00 80 52 	mov	w0, #3
2bd619bac: e1 5d ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd619bb0: a8 03 5a f8 	ldur	x8, [x29, #-96]
2bd619bb4: c9 55 05 d0 	adrp	x9, #179019776
2bd619bb8: 29 c9 47 f9 	ldr	x9, [x9, #3984]
2bd619bbc: 29 01 40 f9 	ldr	x9, [x9]
2bd619bc0: 3f 01 08 eb 	cmp	x9, x8
2bd619bc4: e1 35 00 54 	b.ne	0x2bd61a280 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xac0>
2bd619bc8: e0 03 16 aa 	mov	x0, x22
2bd619bcc: ff 4b 40 91 	add	sp, sp, #18, lsl #12
2bd619bd0: ff 83 32 91 	add	sp, sp, #3232
2bd619bd4: fd 7b 45 a9 	ldp	x29, x30, [sp, #80]
2bd619bd8: f4 4f 44 a9 	ldp	x20, x19, [sp, #64]
2bd619bdc: f6 57 43 a9 	ldp	x22, x21, [sp, #48]
2bd619be0: f8 5f 42 a9 	ldp	x24, x23, [sp, #32]
2bd619be4: fa 67 41 a9 	ldp	x26, x25, [sp, #16]
2bd619be8: fc 6f c6 a8 	ldp	x28, x27, [sp], #96
2bd619bec: ff 0f 5f d6 	<unknown>
2bd619bf0: 88 92 47 f9 	ldr	x8, [x20, #3872]
2bd619bf4: 28 01 00 b4 	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619bf8: 88 96 47 f9 	ldr	x8, [x20, #3880]
2bd619bfc: e8 00 00 b4 	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c00: 88 9e 47 f9 	ldr	x8, [x20, #3896]
2bd619c04: a8 00 00 b4 	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c08: 88 a6 47 f9 	ldr	x8, [x20, #3912]
2bd619c0c: 68 00 00 b4 	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c10: 88 aa 47 f9 	ldr	x8, [x20, #3920]
2bd619c14: 68 06 00 b5 	cbnz	x8, 0x2bd619ce0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x520>
2bd619c18: 00 05 80 52 	mov	w0, #40
2bd619c1c: 81 00 80 52 	mov	w1, #4
2bd619c20: 87 84 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619c24: 60 f6 ff 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd619c28: 00 05 80 52 	mov	w0, #40
2bd619c2c: c6 84 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619c30: f7 03 00 aa 	mov	x23, x0
2bd619c34: 74 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619c38: f6 03 00 aa 	mov	x22, x0
2bd619c3c: 80 00 80 52 	mov	w0, #4
2bd619c40: b5 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619c44: 88 92 47 f9 	ldr	x8, [x20, #3872]
2bd619c48: 89 96 47 f9 	ldr	x9, [x20, #3880]
2bd619c4c: 8a 9e 47 f9 	ldr	x10, [x20, #3896]
2bd619c50: 8b a6 47 f9 	ldr	x11, [x20, #3912]
2bd619c54: 8c aa 47 f9 	ldr	x12, [x20, #3920]
2bd619c58: 77 22 00 34 	cbz	w23, 0x2bd61a0a4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8e4>
2bd619c5c: eb b3 04 a9 	stp	x11, x12, [sp, #72]
2bd619c60: e9 ab 03 a9 	stp	x9, x10, [sp, #56]
2bd619c64: f7 0d 00 f0 	adrp	x23, #1830912
2bd619c68: f7 7a 1d 91 	add	x23, x23, #1886
2bd619c6c: 98 48 80 52 	mov	w24, #580
2bd619c70: f7 a3 02 a9 	stp	x23, x8, [sp, #40]
2bd619c74: f9 0d 00 f0 	adrp	x25, #1830912
2bd619c78: 39 37 16 91 	add	x25, x25, #1421
2bd619c7c: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd619c80: e0 0b 00 f9 	str	x0, [sp, #16]
2bd619c84: 1a 05 80 52 	mov	w26, #40
2bd619c88: e0 0d 00 f0 	adrp	x0, #1830912
2bd619c8c: 00 88 1c 91 	add	x0, x0, #1826
2bd619c90: f6 6b 00 a9 	stp	x22, x26, [sp]
2bd619c94: e3 8d ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619c98: 5b 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619c9c: f6 03 00 aa 	mov	x22, x0
2bd619ca0: 80 00 80 52 	mov	w0, #4
2bd619ca4: 9c 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619ca8: 80 ca c3 3d 	ldr	q0, [x20, #3872]
2bd619cac: 88 9e 47 f9 	ldr	x8, [x20, #3896]
2bd619cb0: 89 a6 47 f9 	ldr	x9, [x20, #3912]
2bd619cb4: 8a aa 47 f9 	ldr	x10, [x20, #3920]
2bd619cb8: e9 ab 04 a9 	stp	x9, x10, [sp, #72]
2bd619cbc: e8 23 00 f9 	str	x8, [sp, #64]
2bd619cc0: e0 0f 80 3d 	str	q0, [sp, #48]
2bd619cc4: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd619cc8: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd619ccc: e1 0d 00 f0 	adrp	x1, #1830912
2bd619cd0: 21 a0 20 91 	add	x1, x1, #2088
2bd619cd4: 69 ff ff 17 	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd619cd8: 88 ae 47 f9 	ldr	x8, [x20, #3928]
2bd619cdc: c8 18 00 b4 	cbz	x8, 0x2bd619ff4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x834>
2bd619ce0: 60 02 1d 91 	add	x0, x19, #1856
2bd619ce4: 81 e2 00 91 	add	x1, x20, #56
2bd619ce8: 02 dc 81 52 	mov	w2, #3808
2bd619cec: fd 31 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619cf0: 81 02 40 f9 	ldr	x1, [x20]
2bd619cf4: 60 02 06 91 	add	x0, x19, #384
2bd619cf8: 02 b8 80 52 	mov	w2, #1472
2bd619cfc: f9 31 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d00: 08 c4 82 52 	mov	w8, #5664
2bd619d04: 81 06 40 f9 	ldr	x1, [x20, #8]
2bd619d08: 60 02 08 8b 	add	x0, x19, x8
2bd619d0c: 82 22 80 52 	mov	w2, #276
2bd619d10: f4 31 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d14: 88 e6 82 52 	mov	w8, #5940
2bd619d18: 81 0a 40 f9 	ldr	x1, [x20, #16]
2bd619d1c: 60 02 08 8b 	add	x0, x19, x8
2bd619d20: 82 58 80 52 	mov	w2, #708
2bd619d24: ef 31 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d28: 68 0a 40 b9 	ldr	w8, [x19, #8]
2bd619d2c: 08 09 00 51 	sub	w8, w8, #2
2bd619d30: 1f 11 00 71 	cmp	w8, #4
2bd619d34: 42 11 00 54 	b.hs	0x2bd619f5c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x79c>
2bd619d38: f6 23 02 91 	add	x22, sp, #136
2bd619d3c: c0 22 00 91 	add	x0, x22, #8
2bd619d40: 01 80 85 52 	mov	w1, #11264
2bd619d44: 21 00 a0 72 	movk	w1, #1, lsl #16
2bd619d48: 4e 31 ab 94 	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd619d4c: 68 02 40 f9 	ldr	x8, [x19]
2bd619d50: e8 47 00 f9 	str	x8, [sp, #136]
2bd619d54: 68 0c 00 d0 	adrp	x8, #1630208
2bd619d58: 08 d1 22 91 	add	x8, x8, #2228
2bd619d5c: bf 02 00 f1 	cmp	x21, #0
2bd619d60: 08 01 95 9a 	csel	x8, x8, x21, eq
2bd619d64: e8 03 00 f9 	str	x8, [sp]
2bd619d68: c2 0d 00 f0 	adrp	x2, #1814528
2bd619d6c: 42 ac 26 91 	add	x2, x2, #2475
2bd619d70: c0 a2 00 91 	add	x0, x22, #40
2bd619d74: 01 40 80 52 	mov	w1, #512
2bd619d78: 18 84 ff 97 	bl	0x2bd5fadd8 <_AVE_SNPrintf>
2bd619d7c: c8 a2 08 91 	add	x8, x22, #552
2bd619d80: 09 23 83 52 	mov	w9, #6424
2bd619d84: 77 02 09 8b 	add	x23, x19, x9
2bd619d88: e0 06 41 ad 	ldp	q0, q1, [x23, #32]
2bd619d8c: 00 05 01 ad 	stp	q0, q1, [x8, #32]
2bd619d90: e1 02 40 ad 	ldp	q1, q0, [x23]
2bd619d94: 01 01 00 ad 	stp	q1, q0, [x8]
2bd619d98: 68 5a 59 b9 	ldr	w8, [x19, #6488]
2bd619d9c: e8 f3 02 b9 	str	w8, [sp, #752]
2bd619da0: 88 2b 83 52 	mov	w8, #6492
2bd619da4: 68 02 08 8b 	add	x8, x19, x8
2bd619da8: 00 05 41 ad 	ldp	q0, q1, [x8, #32]
2bd619dac: e9 67 09 91 	add	x9, sp, #601
2bd619db0: 20 f1 8f 3c 	stur	q0, [x9, #255]
2bd619db4: e9 a7 09 91 	add	x9, sp, #617
2bd619db8: 21 f1 8f 3c 	stur	q1, [x9, #255]
2bd619dbc: 69 9e 59 b9 	ldr	w9, [x19, #6556]
2bd619dc0: e9 7b 03 b9 	str	w9, [sp, #888]
2bd619dc4: 01 01 40 ad 	ldp	q1, q0, [x8]
2bd619dc8: e8 27 09 91 	add	x8, sp, #585
2bd619dcc: 00 f1 8f 3c 	stur	q0, [x8, #255]
2bd619dd0: e8 e7 08 91 	add	x8, sp, #569
2bd619dd4: 01 f1 8f 3c 	stur	q1, [x8, #255]
2bd619dd8: 08 30 91 52 	mov	w8, #35200
2bd619ddc: 08 e1 a0 72 	movk	w8, #1800, lsl #16
2bd619de0: e8 53 00 f9 	str	x8, [sp, #160]
2bd619de4: 08 84 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619de8: e0 57 00 f9 	str	x0, [sp, #168]
2bd619dec: c0 e2 0c 91 	add	x0, x22, #824
2bd619df0: 61 02 06 91 	add	x1, x19, #384
2bd619df4: 02 1a 85 52 	mov	w2, #10448
2bd619df8: 22 00 a0 72 	movk	w2, #1, lsl #16
2bd619dfc: b9 31 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619e00: 00 e4 00 6f 	movi.2d	v0, #0000000000000000
2bd619e04: e0 03 03 ad 	stp	q0, q0, [sp, #96]
2bd619e08: 60 16 40 f9 	ldr	x0, [x19, #40]
2bd619e0c: e1 23 02 91 	add	x1, sp, #136
2bd619e10: e2 83 01 91 	add	x2, sp, #96
2bd619e14: 1c 01 00 94 	bl	0x2bd61a284 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>
2bd619e18: f6 03 00 aa 	mov	x22, x0
2bd619e1c: 80 0c 00 34 	cbz	w0, 0x2bd619fac <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x7ec>
2bd619e20: 00 05 80 52 	mov	w0, #40
2bd619e24: 81 00 80 52 	mov	w1, #4
2bd619e28: 05 84 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619e2c: 40 e6 ff 34 	cbz	w0, 0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd619e30: 00 05 80 52 	mov	w0, #40
2bd619e34: 44 84 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619e38: f8 03 00 aa 	mov	x24, x0
2bd619e3c: f2 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619e40: f7 03 00 aa 	mov	x23, x0
2bd619e44: 80 00 80 52 	mov	w0, #4
2bd619e48: 33 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619e4c: 98 14 00 34 	cbz	w24, 0x2bd61a0dc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x91c>
2bd619e50: e8 83 01 91 	add	x8, sp, #96
2bd619e54: f9 23 02 91 	add	x25, sp, #136
2bd619e58: e8 db 03 a9 	stp	x8, x22, [sp, #56]
2bd619e5c: da 0b 00 b0 	adrp	x26, #1544192
2bd619e60: 5a 0b 38 91 	add	x26, x26, #3586
2bd619e64: bb 54 80 52 	mov	w27, #677
2bd619e68: fa e7 02 a9 	stp	x26, x25, [sp, #40]
2bd619e6c: fc 0d 00 f0 	adrp	x28, #1830912
2bd619e70: 9c 37 16 91 	add	x28, x28, #1421
2bd619e74: fc ef 01 a9 	stp	x28, x27, [sp, #24]
2bd619e78: e0 0b 00 f9 	str	x0, [sp, #16]
2bd619e7c: 18 05 80 52 	mov	w24, #40
2bd619e80: e0 0d 00 f0 	adrp	x0, #1830912
2bd619e84: 00 b0 23 91 	add	x0, x0, #2284
2bd619e88: f7 63 00 a9 	stp	x23, x24, [sp]
2bd619e8c: 65 8d ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619e90: dd 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619e94: f7 03 00 aa 	mov	x23, x0
2bd619e98: 80 00 80 52 	mov	w0, #4
2bd619e9c: 1e 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619ea0: e8 83 01 91 	add	x8, sp, #96
2bd619ea4: e8 db 03 a9 	stp	x8, x22, [sp, #56]
2bd619ea8: fa e7 02 a9 	stp	x26, x25, [sp, #40]
2bd619eac: fc ef 01 a9 	stp	x28, x27, [sp, #24]
2bd619eb0: f8 83 00 a9 	stp	x24, x0, [sp, #8]
2bd619eb4: e1 0d 00 f0 	adrp	x1, #1830912
2bd619eb8: 21 8c 24 91 	add	x1, x1, #2339
2bd619ebc: 98 00 00 14 	b	0x2bd61a11c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x95c>
2bd619ec0: 00 05 80 52 	mov	w0, #40
2bd619ec4: 81 00 80 52 	mov	w1, #4
2bd619ec8: dd 83 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619ecc: 20 e1 ff 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd619ed0: 00 05 80 52 	mov	w0, #40
2bd619ed4: 1c 84 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619ed8: f7 03 00 aa 	mov	x23, x0
2bd619edc: ca 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619ee0: f6 03 00 aa 	mov	x22, x0
2bd619ee4: 80 00 80 52 	mov	w0, #4
2bd619ee8: 0b 84 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619eec: 88 02 40 f9 	ldr	x8, [x20]
2bd619ef0: 08 59 40 b9 	ldr	w8, [x8, #88]
2bd619ef4: 17 0c 00 34 	cbz	w23, 0x2bd61a074 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8b4>
2bd619ef8: e8 1b 00 f9 	str	x8, [sp, #48]
2bd619efc: d7 0b 00 d0 	adrp	x23, #1548288
2bd619f00: f7 7a 18 91 	add	x23, x23, #1566
2bd619f04: 78 4a 80 52 	mov	w24, #595
2bd619f08: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd619f0c: f9 0d 00 f0 	adrp	x25, #1830912
2bd619f10: 39 37 16 91 	add	x25, x25, #1421
2bd619f14: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd619f18: 1a 05 80 52 	mov	w26, #40
2bd619f1c: e0 0d 00 f0 	adrp	x0, #1830912
2bd619f20: 00 2c 22 91 	add	x0, x0, #2187
2bd619f24: f6 6b 00 a9 	stp	x22, x26, [sp]
2bd619f28: 3e 8d ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619f2c: b6 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619f30: f6 03 00 aa 	mov	x22, x0
2bd619f34: 80 00 80 52 	mov	w0, #4
2bd619f38: f7 83 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619f3c: 88 02 40 f9 	ldr	x8, [x20]
2bd619f40: 08 59 40 b9 	ldr	w8, [x8, #88]
2bd619f44: f7 a3 02 a9 	stp	x23, x8, [sp, #40]
2bd619f48: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd619f4c: e0 0b 00 f9 	str	x0, [sp, #16]
2bd619f50: e1 0d 00 f0 	adrp	x1, #1830912
2bd619f54: 21 f0 22 91 	add	x1, x1, #2236
2bd619f58: c8 fe ff 17 	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd619f5c: 88 02 40 f9 	ldr	x8, [x20]
2bd619f60: 08 59 40 b9 	ldr	w8, [x8, #88]
2bd619f64: 1f 0d 00 71 	cmp	w8, #3
2bd619f68: a0 12 00 54 	b.eq	0x2bd61a1bc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x9fc>
2bd619f6c: 1f 09 00 71 	cmp	w8, #2
2bd619f70: e0 0d 00 54 	b.eq	0x2bd61a12c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x96c>
2bd619f74: 1f 05 00 71 	cmp	w8, #1
2bd619f78: 21 13 00 54 	b.ne	0x2bd61a1dc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa1c>
2bd619f7c: 08 3f 83 52 	mov	w8, #6648
2bd619f80: 68 02 08 8b 	add	x8, x19, x8
2bd619f84: 89 8e 47 f9 	ldr	x9, [x20, #3864]
2bd619f88: 20 05 40 ad 	ldp	q0, q1, [x9]
2bd619f8c: 22 0d 41 ad 	ldp	q2, q3, [x9, #32]
2bd619f90: 02 0d 01 ad 	stp	q2, q3, [x8, #32]
2bd619f94: 00 05 00 ad 	stp	q0, q1, [x8]
2bd619f98: 20 05 42 ad 	ldp	q0, q1, [x9, #64]
2bd619f9c: 22 0d 43 ad 	ldp	q2, q3, [x9, #96]
2bd619fa0: 02 0d 03 ad 	stp	q2, q3, [x8, #96]
2bd619fa4: 00 05 02 ad 	stp	q0, q1, [x8, #64]
2bd619fa8: 64 ff ff 17 	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd619fac: 0b 00 80 d2 	mov	x11, #0
2bd619fb0: 88 0a 40 f9 	ldr	x8, [x20, #16]
2bd619fb4: 08 91 07 91 	add	x8, x8, #484
2bd619fb8: 2c 00 80 52 	mov	w12, #1
2bd619fbc: 0a 00 80 d2 	mov	x10, #0
2bd619fc0: e9 03 0c aa 	mov	x9, x12
2bd619fc4: 2c 02 80 52 	mov	w12, #17
2bd619fc8: 6b 11 0b 8b 	add	x11, x11, x11, lsl #4
2bd619fcc: ed 0a 0b 8b 	add	x13, x23, x11, lsl #2
2bd619fd0: ad 79 6a b8 	ldr	w13, [x13, x10, lsl #2]
2bd619fd4: 0e 09 0b 8b 	add	x14, x8, x11, lsl #2
2bd619fd8: cd 79 2a b8 	str	w13, [x14, x10, lsl #2]
2bd619fdc: 4a 05 00 91 	add	x10, x10, #1
2bd619fe0: 8c 05 00 f1 	subs	x12, x12, #1
2bd619fe4: 41 ff ff 54 	b.ne	0x2bd619fcc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x80c>
2bd619fe8: 2b 00 80 52 	mov	w11, #1
2bd619fec: 89 fe 07 37 	tbnz	w9, #0, 0x2bd619fbc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x7fc>
2bd619ff0: c1 fe ff 17 	b	0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd619ff4: 00 05 80 52 	mov	w0, #40
2bd619ff8: 81 00 80 52 	mov	w1, #4
2bd619ffc: 90 83 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a000: 80 d7 ff 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61a004: 00 05 80 52 	mov	w0, #40
2bd61a008: cf 83 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a00c: f7 03 00 aa 	mov	x23, x0
2bd61a010: 7d 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a014: f6 03 00 aa 	mov	x22, x0
2bd61a018: 80 00 80 52 	mov	w0, #4
2bd61a01c: be 83 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a020: 57 10 00 34 	cbz	w23, 0x2bd61a228 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa68>
2bd61a024: f7 0d 00 d0 	adrp	x23, #1826816
2bd61a028: f7 8e 21 91 	add	x23, x23, #2147
2bd61a02c: 98 49 80 52 	mov	w24, #588
2bd61a030: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd61a034: f9 0d 00 d0 	adrp	x25, #1826816
2bd61a038: 39 37 16 91 	add	x25, x25, #1421
2bd61a03c: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd61a040: 1a 05 80 52 	mov	w26, #40
2bd61a044: f6 6b 00 a9 	stp	x22, x26, [sp]
2bd61a048: e0 0d 00 d0 	adrp	x0, #1826816
2bd61a04c: 00 24 19 91 	add	x0, x0, #1609
2bd61a050: f4 8c ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a054: 6c 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a058: f6 03 00 aa 	mov	x22, x0
2bd61a05c: 80 00 80 52 	mov	w0, #4
2bd61a060: ad 83 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a064: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd61a068: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd61a06c: fa 07 00 f9 	str	x26, [sp, #8]
2bd61a070: 7b 00 00 14 	b	0x2bd61a25c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa9c>
2bd61a074: e8 1b 00 f9 	str	x8, [sp, #48]
2bd61a078: c8 0b 00 b0 	adrp	x8, #1544192
2bd61a07c: 08 79 18 91 	add	x8, x8, #1566
2bd61a080: 69 4a 80 52 	mov	w9, #595
2bd61a084: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd61a088: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a08c: 08 35 16 91 	add	x8, x8, #1421
2bd61a090: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a094: 08 05 80 52 	mov	w8, #40
2bd61a098: e1 0d 00 d0 	adrp	x1, #1826816
2bd61a09c: 21 f0 22 91 	add	x1, x1, #2236
2bd61a0a0: 90 fe ff 17 	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd61a0a4: eb b3 04 a9 	stp	x11, x12, [sp, #72]
2bd61a0a8: e9 ab 03 a9 	stp	x9, x10, [sp, #56]
2bd61a0ac: e8 1b 00 f9 	str	x8, [sp, #48]
2bd61a0b0: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a0b4: 08 79 1d 91 	add	x8, x8, #1886
2bd61a0b8: 89 48 80 52 	mov	w9, #580
2bd61a0bc: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd61a0c0: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a0c4: 08 35 16 91 	add	x8, x8, #1421
2bd61a0c8: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a0cc: 08 05 80 52 	mov	w8, #40
2bd61a0d0: e1 0d 00 d0 	adrp	x1, #1826816
2bd61a0d4: 21 a0 20 91 	add	x1, x1, #2088
2bd61a0d8: 82 fe ff 17 	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd61a0dc: e8 03 16 aa 	mov	x8, x22
2bd61a0e0: e8 23 00 f9 	str	x8, [sp, #64]
2bd61a0e4: e8 83 01 91 	add	x8, sp, #96
2bd61a0e8: e9 23 02 91 	add	x9, sp, #136
2bd61a0ec: e9 23 03 a9 	stp	x9, x8, [sp, #48]
2bd61a0f0: c8 0b 00 90 	adrp	x8, #1540096
2bd61a0f4: 08 09 38 91 	add	x8, x8, #3586
2bd61a0f8: a9 54 80 52 	mov	w9, #677
2bd61a0fc: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd61a100: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a104: 08 35 16 91 	add	x8, x8, #1421
2bd61a108: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a10c: 08 05 80 52 	mov	w8, #40
2bd61a110: e1 0d 00 d0 	adrp	x1, #1826816
2bd61a114: 21 8c 24 91 	add	x1, x1, #2339
2bd61a118: e8 07 00 f9 	str	x8, [sp, #8]
2bd61a11c: f7 03 00 f9 	str	x23, [sp]
2bd61a120: 60 00 80 52 	mov	w0, #3
2bd61a124: 83 5c ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a128: 73 fe ff 17 	b	0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd61a12c: 08 3f 83 52 	mov	w8, #6648
2bd61a130: 81 92 47 f9 	ldr	x1, [x20, #3872]
2bd61a134: 60 02 08 8b 	add	x0, x19, x8
2bd61a138: 02 5a 85 52 	mov	w2, #10960
2bd61a13c: e9 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a140: 08 99 88 52 	mov	w8, #17608
2bd61a144: 16 b6 8f 52 	mov	w22, #32176
2bd61a148: 81 96 47 f9 	ldr	x1, [x20, #3880]
2bd61a14c: 60 02 08 8b 	add	x0, x19, x8
2bd61a150: 82 8e 83 52 	mov	w2, #7284
2bd61a154: e3 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a158: 81 9e 47 f9 	ldr	x1, [x20, #3896]
2bd61a15c: 60 02 16 8b 	add	x0, x19, x22
2bd61a160: 02 30 84 52 	mov	w2, #8576
2bd61a164: df 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a168: 88 27 8c 52 	mov	w8, #24892
2bd61a16c: 81 9a 47 f9 	ldr	x1, [x20, #3888]
2bd61a170: 60 02 08 8b 	add	x0, x19, x8
2bd61a174: 82 8e 83 52 	mov	w2, #7284
2bd61a178: da 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a17c: 08 e6 93 52 	mov	w8, #40752
2bd61a180: 81 a2 47 f9 	ldr	x1, [x20, #3904]
2bd61a184: 60 02 08 8b 	add	x0, x19, x8
2bd61a188: 02 30 84 52 	mov	w2, #8576
2bd61a18c: d5 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a190: 08 16 98 52 	mov	w8, #49328
2bd61a194: 81 a6 47 f9 	ldr	x1, [x20, #3912]
2bd61a198: 60 02 08 8b 	add	x0, x19, x8
2bd61a19c: 02 79 81 52 	mov	w2, #3016
2bd61a1a0: d0 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a1a4: 08 8f 99 52 	mov	w8, #52344
2bd61a1a8: 81 aa 47 f9 	ldr	x1, [x20, #3920]
2bd61a1ac: 60 02 08 8b 	add	x0, x19, x8
2bd61a1b0: 02 bb 8b 52 	mov	w2, #24024
2bd61a1b4: cb 30 ab 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a1b8: e0 fe ff 17 	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd61a1bc: 08 3f 83 52 	mov	w8, #6648
2bd61a1c0: 68 02 08 8b 	add	x8, x19, x8
2bd61a1c4: 89 ae 47 f9 	ldr	x9, [x20, #3928]
2bd61a1c8: 20 05 40 ad 	ldp	q0, q1, [x9]
2bd61a1cc: 29 11 40 f9 	ldr	x9, [x9, #32]
2bd61a1d0: 69 0e 0d f9 	str	x9, [x19, #6680]
2bd61a1d4: 00 05 00 ad 	stp	q0, q1, [x8]
2bd61a1d8: d8 fe ff 17 	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd61a1dc: 00 05 80 52 	mov	w0, #40
2bd61a1e0: 81 00 80 52 	mov	w1, #4
2bd61a1e4: 16 83 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a1e8: 40 c8 ff 34 	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61a1ec: 00 05 80 52 	mov	w0, #40
2bd61a1f0: 55 83 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a1f4: f7 03 00 aa 	mov	x23, x0
2bd61a1f8: 03 83 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a1fc: f6 03 00 aa 	mov	x22, x0
2bd61a200: 80 00 80 52 	mov	w0, #4
2bd61a204: 44 83 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a208: 88 02 40 f9 	ldr	x8, [x20]
2bd61a20c: 08 59 40 b9 	ldr	w8, [x8, #88]
2bd61a210: f7 02 00 34 	cbz	w23, 0x2bd61a26c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xaac>
2bd61a214: e8 1b 00 f9 	str	x8, [sp, #48]
2bd61a218: d7 0b 00 b0 	adrp	x23, #1544192
2bd61a21c: f7 7a 18 91 	add	x23, x23, #1566
2bd61a220: f8 50 80 52 	mov	w24, #647
2bd61a224: 39 ff ff 17 	b	0x2bd619f08 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x748>
2bd61a228: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a22c: 08 8d 21 91 	add	x8, x8, #2147
2bd61a230: 89 49 80 52 	mov	w9, #588
2bd61a234: 04 00 00 14 	b	0x2bd61a244 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa84>
2bd61a238: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a23c: 08 89 1a 91 	add	x8, x8, #1698
2bd61a240: e9 46 80 52 	mov	w9, #567
2bd61a244: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd61a248: e8 0d 00 d0 	adrp	x8, #1826816
2bd61a24c: 08 35 16 91 	add	x8, x8, #1421
2bd61a250: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a254: 08 05 80 52 	mov	w8, #40
2bd61a258: e8 07 00 f9 	str	x8, [sp, #8]
2bd61a25c: f6 03 00 f9 	str	x22, [sp]
2bd61a260: e1 0d 00 d0 	adrp	x1, #1826816
2bd61a264: 21 28 1b 91 	add	x1, x1, #1738
2bd61a268: 20 fe ff 17 	b	0x2bd619ae8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x328>
2bd61a26c: e8 1b 00 f9 	str	x8, [sp, #48]
2bd61a270: c8 0b 00 b0 	adrp	x8, #1544192
2bd61a274: 08 79 18 91 	add	x8, x8, #1566
2bd61a278: e9 50 80 52 	mov	w9, #647
2bd61a27c: 82 ff ff 17 	b	0x2bd61a084 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8c4>
2bd61a280: e4 2f ab 94 	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
