
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd66bf2c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC>:
2bd66bf2c: 7f 23 03 d5 	hint	#27
2bd66bf30: fa 67 bb a9 	stp	x26, x25, [sp, #-80]!
2bd66bf34: f8 5f 01 a9 	stp	x24, x23, [sp, #16]
2bd66bf38: f6 57 02 a9 	stp	x22, x21, [sp, #32]
2bd66bf3c: f4 4f 03 a9 	stp	x20, x19, [sp, #48]
2bd66bf40: fd 7b 04 a9 	stp	x29, x30, [sp, #64]
2bd66bf44: fd 03 01 91 	add	x29, sp, #64
2bd66bf48: ff c3 3e d1 	sub	sp, sp, #4016
2bd66bf4c: f3 03 00 aa 	mov	x19, x0
2bd66bf50: 48 53 05 90 	adrp	x8, #178683904
2bd66bf54: 08 c9 47 f9 	ldr	x8, [x8, #3984]
2bd66bf58: 08 01 40 f9 	ldr	x8, [x8]
2bd66bf5c: a8 83 1b f8 	stur	x8, [x29, #-72]
2bd66bf60: 80 01 80 52 	mov	w0, #12
2bd66bf64: c1 00 80 52 	mov	w1, #6
2bd66bf68: b5 3b fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bf6c: 60 04 00 34 	cbz	w0, 0x2bd66bff8 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xcc>
2bd66bf70: 80 01 80 52 	mov	w0, #12
2bd66bf74: f4 3b fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bf78: f5 03 00 aa 	mov	x21, x0
2bd66bf7c: a2 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bf80: f4 03 00 aa 	mov	x20, x0
2bd66bf84: c0 00 80 52 	mov	w0, #6
2bd66bf88: e3 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bf8c: 35 02 00 34 	cbz	w21, 0x2bd66bfd0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xa4>
2bd66bf90: f5 09 00 f0 	adrp	x21, #1306624
2bd66bf94: b5 62 2f 91 	add	x21, x21, #3032
2bd66bf98: f5 cf 01 a9 	stp	x21, x19, [sp, #24]
2bd66bf9c: 96 01 80 52 	mov	w22, #12
2bd66bfa0: f6 83 00 a9 	stp	x22, x0, [sp, #8]
2bd66bfa4: f4 03 00 f9 	str	x20, [sp]
2bd66bfa8: 20 09 00 f0 	adrp	x0, #1208320
2bd66bfac: 00 70 29 91 	add	x0, x0, #2652
2bd66bfb0: 1c 45 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66bfb4: 94 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bfb8: f4 03 00 aa 	mov	x20, x0
2bd66bfbc: c0 00 80 52 	mov	w0, #6
2bd66bfc0: d5 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bfc4: f5 cf 01 a9 	stp	x21, x19, [sp, #24]
2bd66bfc8: f6 83 00 a9 	stp	x22, x0, [sp, #8]
2bd66bfcc: 06 00 00 14 	b	0x2bd66bfe4 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xb8>
2bd66bfd0: e8 09 00 f0 	adrp	x8, #1306624
2bd66bfd4: 08 61 2f 91 	add	x8, x8, #3032
2bd66bfd8: e8 cf 01 a9 	stp	x8, x19, [sp, #24]
2bd66bfdc: 88 01 80 52 	mov	w8, #12
2bd66bfe0: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd66bfe4: f4 03 00 f9 	str	x20, [sp]
2bd66bfe8: 21 09 00 f0 	adrp	x1, #1208320
2bd66bfec: 21 38 2a 91 	add	x1, x1, #2702
2bd66bff0: 60 00 80 52 	mov	w0, #3
2bd66bff4: cf 14 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bff8: d3 06 00 b4 	cbz	x19, 0x2bd66c0d0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x1a4>
2bd66bffc: 75 46 40 91 	add	x21, x19, #17, lsl #12
2bd66c000: a8 b6 4c b9 	ldr	w8, [x21, #3252]
2bd66c004: c9 ec 8e 52 	mov	w9, #30566
2bd66c008: 1f 01 09 6b 	cmp	w8, w9
2bd66c00c: 81 14 00 54 	b.ne	0x2bd66c29c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x370>
2bd66c010: f6 03 01 91 	add	x22, sp, #64
2bd66c014: c8 62 3c 91 	add	x8, x22, #3864
2bd66c018: 00 e4 00 6f 	movi.2d	v0, #0000000000000000
2bd66c01c: 00 01 01 ad 	stp	q0, q0, [x8, #32]
2bd66c020: 00 01 00 ad 	stp	q0, q0, [x8]
2bd66c024: ff cf 07 f9 	str	xzr, [sp, #3992]
2bd66c028: e0 03 13 aa 	mov	x0, x19
2bd66c02c: b8 1f 00 94 	bl	0x2bd673f0c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC>
2bd66c030: 60 09 00 34 	cbz	w0, 0x2bd66c15c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x230>
2bd66c034: f4 03 00 aa 	mov	x20, x0
2bd66c038: 80 01 80 52 	mov	w0, #12
2bd66c03c: 81 00 80 52 	mov	w1, #4
2bd66c040: 7f 3b fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c044: 40 19 00 34 	cbz	w0, 0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c048: 80 01 80 52 	mov	w0, #12
2bd66c04c: be 3b fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c050: f6 03 00 aa 	mov	x22, x0
2bd66c054: 6c 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c058: f5 03 00 aa 	mov	x21, x0
2bd66c05c: 80 00 80 52 	mov	w0, #4
2bd66c060: ad 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c064: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd66c068: 36 14 00 34 	cbz	w22, 0x2bd66c2ec <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3c0>
2bd66c06c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c070: 36 09 00 f0 	adrp	x22, #1208320
2bd66c074: d6 06 16 91 	add	x22, x22, #1409
2bd66c078: b7 31 84 52 	mov	w23, #8589
2bd66c07c: f7 5b 02 a9 	stp	x23, x22, [sp, #32]
2bd66c080: f8 09 00 d0 	adrp	x24, #1302528
2bd66c084: 18 63 2f 91 	add	x24, x24, #3032
2bd66c088: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd66c08c: 99 01 80 52 	mov	w25, #12
2bd66c090: 20 09 00 f0 	adrp	x0, #1208320
2bd66c094: 00 0c 2d 91 	add	x0, x0, #2883
2bd66c098: f5 67 00 a9 	stp	x21, x25, [sp]
2bd66c09c: e1 44 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c0a0: 59 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c0a4: f5 03 00 aa 	mov	x21, x0
2bd66c0a8: 80 00 80 52 	mov	w0, #4
2bd66c0ac: 9a 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c0b0: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd66c0b4: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c0b8: f7 5b 02 a9 	stp	x23, x22, [sp, #32]
2bd66c0bc: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd66c0c0: 21 09 00 f0 	adrp	x1, #1208320
2bd66c0c4: 21 fc 2d 91 	add	x1, x1, #2943
2bd66c0c8: f9 07 00 f9 	str	x25, [sp, #8]
2bd66c0cc: 94 00 00 14 	b	0x2bd66c31c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3f0>
2bd66c0d0: 80 01 80 52 	mov	w0, #12
2bd66c0d4: 81 00 80 52 	mov	w1, #4
2bd66c0d8: 59 3b fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c0dc: 40 10 00 34 	cbz	w0, 0x2bd66c2e4 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3b8>
2bd66c0e0: 80 01 80 52 	mov	w0, #12
2bd66c0e4: 98 3b fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c0e8: f5 03 00 aa 	mov	x21, x0
2bd66c0ec: 46 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c0f0: f4 03 00 aa 	mov	x20, x0
2bd66c0f4: 80 00 80 52 	mov	w0, #4
2bd66c0f8: 87 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c0fc: 95 0d 00 34 	cbz	w21, 0x2bd66c2ac <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x380>
2bd66c100: 35 09 00 d0 	adrp	x21, #1204224
2bd66c104: b5 66 2b 91 	add	x21, x21, #2777
2bd66c108: 56 30 84 52 	mov	w22, #8578
2bd66c10c: f5 ff 02 a9 	stp	x21, xzr, [sp, #40]
2bd66c110: f7 09 00 d0 	adrp	x23, #1302528
2bd66c114: f7 62 2f 91 	add	x23, x23, #3032
2bd66c118: f7 db 01 a9 	stp	x23, x22, [sp, #24]
2bd66c11c: e0 0b 00 f9 	str	x0, [sp, #16]
2bd66c120: 98 01 80 52 	mov	w24, #12
2bd66c124: 20 09 00 d0 	adrp	x0, #1204224
2bd66c128: 00 a8 2a 91 	add	x0, x0, #2730
2bd66c12c: f4 63 00 a9 	stp	x20, x24, [sp]
2bd66c130: bc 44 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c134: 34 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c138: f4 03 00 aa 	mov	x20, x0
2bd66c13c: 80 00 80 52 	mov	w0, #4
2bd66c140: 75 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c144: f5 ff 02 a9 	stp	x21, xzr, [sp, #40]
2bd66c148: f7 db 01 a9 	stp	x23, x22, [sp, #24]
2bd66c14c: f8 83 00 a9 	stp	x24, x0, [sp, #8]
2bd66c150: 21 09 00 d0 	adrp	x1, #1204224
2bd66c154: 21 a0 2b 91 	add	x1, x1, #2792
2bd66c158: 60 00 00 14 	b	0x2bd66c2d8 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3ac>
2bd66c15c: 2a 3b fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c160: f4 03 00 aa 	mov	x20, x0
2bd66c164: 68 c2 0a 91 	add	x8, x19, #688
2bd66c168: 69 c2 21 91 	add	x9, x19, #2160
2bd66c16c: e8 27 04 a9 	stp	x8, x9, [sp, #64]
2bd66c170: 68 12 26 91 	add	x8, x19, #2436
2bd66c174: e8 2b 00 f9 	str	x8, [sp, #80]
2bd66c178: a8 e2 33 91 	add	x8, x21, #3320
2bd66c17c: 00 01 c0 3d 	ldr	q0, [x8]
2bd66c180: e0 83 85 3c 	stur	q0, [sp, #88]
2bd66c184: a8 22 34 91 	add	x8, x21, #3336
2bd66c188: 00 01 c0 3d 	ldr	q0, [x8]
2bd66c18c: e0 83 86 3c 	stur	q0, [sp, #104]
2bd66c190: 68 22 31 91 	add	x8, x19, #3144
2bd66c194: e8 b3 07 f9 	str	x8, [sp, #3936]
2bd66c198: 08 e3 86 52 	mov	w8, #14104
2bd66c19c: 68 02 08 8b 	add	x8, x19, x8
2bd66c1a0: 69 1e 40 91 	add	x9, x19, #7, lsl #12
2bd66c1a4: e8 b7 07 f9 	str	x8, [sp, #3944]
2bd66c1a8: e9 bf 07 f9 	str	x9, [sp, #3960]
2bd66c1ac: 88 71 8a 52 	mov	w8, #21388
2bd66c1b0: 68 02 08 8b 	add	x8, x19, x8
2bd66c1b4: e8 bb 07 f9 	str	x8, [sp, #3952]
2bd66c1b8: 08 08 00 d0 	adrp	x8, #1056768
2bd66c1bc: 60 0e 08 4e 	dup.2d	v0, x19
2bd66c1c0: 01 e1 c3 3d 	ldr	q1, [x8, #3968]
2bd66c1c4: 00 84 e1 4e 	add.2d	v0, v0, v1
2bd66c1c8: e0 e3 83 3d 	str	q0, [sp, #3968]
2bd66c1cc: 08 d9 97 52 	mov	w8, #48840
2bd66c1d0: 68 02 08 8b 	add	x8, x19, x8
2bd66c1d4: e8 cb 07 f9 	str	x8, [sp, #3984]
2bd66c1d8: c0 e2 00 91 	add	x0, x22, #56
2bd66c1dc: 68 4a 40 91 	add	x8, x19, #18, lsl #12
2bd66c1e0: 01 61 0a 91 	add	x1, x8, #664
2bd66c1e4: 02 dc 81 52 	mov	w2, #3808
2bd66c1e8: be e8 a9 94 	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd66c1ec: f4 d3 07 f9 	str	x20, [sp, #4000]
2bd66c1f0: 60 46 40 f9 	ldr	x0, [x19, #136]
2bd66c1f4: e1 03 01 91 	add	x1, sp, #64
2bd66c1f8: 62 c2 02 91 	add	x2, x19, #176
2bd66c1fc: 71 b5 fe 97 	bl	0x2bd6197c0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc>
2bd66c200: e0 04 00 34 	cbz	w0, 0x2bd66c29c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x370>
2bd66c204: 80 01 80 52 	mov	w0, #12
2bd66c208: 81 00 80 52 	mov	w1, #4
2bd66c20c: 0c 3b fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c210: c0 0a 00 34 	cbz	w0, 0x2bd66c368 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x43c>
2bd66c214: 80 01 80 52 	mov	w0, #12
2bd66c218: 4b 3b fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c21c: f5 03 00 aa 	mov	x21, x0
2bd66c220: f9 3a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c224: f4 03 00 aa 	mov	x20, x0
2bd66c228: 80 00 80 52 	mov	w0, #4
2bd66c22c: 3a 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c230: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd66c234: d5 07 00 34 	cbz	w21, 0x2bd66c32c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x400>
2bd66c238: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c23c: 35 09 00 f0 	adrp	x21, #1208320
2bd66c240: b5 c2 0f 91 	add	x21, x21, #1008
2bd66c244: d6 32 84 52 	mov	w22, #8598
2bd66c248: f6 57 02 a9 	stp	x22, x21, [sp, #32]
2bd66c24c: f7 09 00 d0 	adrp	x23, #1302528
2bd66c250: f7 62 2f 91 	add	x23, x23, #3032
2bd66c254: e0 5f 01 a9 	stp	x0, x23, [sp, #16]
2bd66c258: 98 01 80 52 	mov	w24, #12
2bd66c25c: 20 09 00 f0 	adrp	x0, #1208320
2bd66c260: 00 e8 2e 91 	add	x0, x0, #3002
2bd66c264: f4 63 00 a9 	stp	x20, x24, [sp]
2bd66c268: 6e 44 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c26c: e6 3a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c270: f4 03 00 aa 	mov	x20, x0
2bd66c274: 80 00 80 52 	mov	w0, #4
2bd66c278: 27 3b fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c27c: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd66c280: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c284: f6 57 02 a9 	stp	x22, x21, [sp, #32]
2bd66c288: e0 5f 01 a9 	stp	x0, x23, [sp, #16]
2bd66c28c: 21 09 00 f0 	adrp	x1, #1208320
2bd66c290: 21 b8 2f 91 	add	x1, x1, #3054
2bd66c294: f8 07 00 f9 	str	x24, [sp, #8]
2bd66c298: 31 00 00 14 	b	0x2bd66c35c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x430>
2bd66c29c: 14 00 80 52 	mov	w20, #0
2bd66c2a0: e8 ec 8e 52 	mov	w8, #30567
2bd66c2a4: a8 b6 0c b9 	str	w8, [x21, #3252]
2bd66c2a8: 31 00 00 14 	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c2ac: 28 09 00 d0 	adrp	x8, #1204224
2bd66c2b0: 08 65 2b 91 	add	x8, x8, #2777
2bd66c2b4: 49 30 84 52 	mov	w9, #8578
2bd66c2b8: e8 ff 02 a9 	stp	x8, xzr, [sp, #40]
2bd66c2bc: e8 09 00 d0 	adrp	x8, #1302528
2bd66c2c0: 08 61 2f 91 	add	x8, x8, #3032
2bd66c2c4: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd66c2c8: 88 01 80 52 	mov	w8, #12
2bd66c2cc: 21 09 00 d0 	adrp	x1, #1204224
2bd66c2d0: 21 a0 2b 91 	add	x1, x1, #2792
2bd66c2d4: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd66c2d8: f4 03 00 f9 	str	x20, [sp]
2bd66c2dc: 60 00 80 52 	mov	w0, #3
2bd66c2e0: 14 14 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c2e4: 14 7d 80 12 	mov	w20, #-1001
2bd66c2e8: 21 00 00 14 	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c2ec: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c2f0: 28 09 00 f0 	adrp	x8, #1208320
2bd66c2f4: 08 05 16 91 	add	x8, x8, #1409
2bd66c2f8: a9 31 84 52 	mov	w9, #8589
2bd66c2fc: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd66c300: e8 09 00 d0 	adrp	x8, #1302528
2bd66c304: 08 61 2f 91 	add	x8, x8, #3032
2bd66c308: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd66c30c: 88 01 80 52 	mov	w8, #12
2bd66c310: 21 09 00 f0 	adrp	x1, #1208320
2bd66c314: 21 fc 2d 91 	add	x1, x1, #2943
2bd66c318: e8 07 00 f9 	str	x8, [sp, #8]
2bd66c31c: f5 03 00 f9 	str	x21, [sp]
2bd66c320: 60 00 80 52 	mov	w0, #3
2bd66c324: 03 14 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c328: 11 00 00 14 	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c32c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd66c330: 28 09 00 f0 	adrp	x8, #1208320
2bd66c334: 08 c1 0f 91 	add	x8, x8, #1008
2bd66c338: c9 32 84 52 	mov	w9, #8598
2bd66c33c: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd66c340: e8 09 00 d0 	adrp	x8, #1302528
2bd66c344: 08 61 2f 91 	add	x8, x8, #3032
2bd66c348: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd66c34c: 88 01 80 52 	mov	w8, #12
2bd66c350: 21 09 00 f0 	adrp	x1, #1208320
2bd66c354: 21 b8 2f 91 	add	x1, x1, #3054
2bd66c358: e8 07 00 f9 	str	x8, [sp, #8]
2bd66c35c: f4 03 00 f9 	str	x20, [sp]
2bd66c360: 60 00 80 52 	mov	w0, #3
2bd66c364: f3 13 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c368: f4 7c 80 12 	mov	w20, #-1000
2bd66c36c: 80 01 80 52 	mov	w0, #12
2bd66c370: c1 00 80 52 	mov	w1, #6
2bd66c374: b2 3a fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c378: c0 04 00 34 	cbz	w0, 0x2bd66c410 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4e4>
2bd66c37c: 80 01 80 52 	mov	w0, #12
2bd66c380: f1 3a fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c384: f6 03 00 aa 	mov	x22, x0
2bd66c388: 9f 3a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c38c: f5 03 00 aa 	mov	x21, x0
2bd66c390: c0 00 80 52 	mov	w0, #6
2bd66c394: e0 3a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c398: 56 02 00 34 	cbz	w22, 0x2bd66c3e0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4b4>
2bd66c39c: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd66c3a0: f6 09 00 d0 	adrp	x22, #1302528
2bd66c3a4: d6 62 2f 91 	add	x22, x22, #3032
2bd66c3a8: e0 5b 01 a9 	stp	x0, x22, [sp, #16]
2bd66c3ac: 97 01 80 52 	mov	w23, #12
2bd66c3b0: f5 5f 00 a9 	stp	x21, x23, [sp]
2bd66c3b4: 20 09 00 d0 	adrp	x0, #1204224
2bd66c3b8: 00 14 2e 91 	add	x0, x0, #2949
2bd66c3bc: 19 44 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c3c0: 91 3a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c3c4: f5 03 00 aa 	mov	x21, x0
2bd66c3c8: c0 00 80 52 	mov	w0, #6
2bd66c3cc: d2 3a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c3d0: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd66c3d4: e0 5b 01 a9 	stp	x0, x22, [sp, #16]
2bd66c3d8: f7 07 00 f9 	str	x23, [sp, #8]
2bd66c3dc: 08 00 00 14 	b	0x2bd66c3fc <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4d0>
2bd66c3e0: e8 03 14 aa 	mov	x8, x20
2bd66c3e4: f3 23 02 a9 	stp	x19, x8, [sp, #32]
2bd66c3e8: e8 09 00 d0 	adrp	x8, #1302528
2bd66c3ec: 08 61 2f 91 	add	x8, x8, #3032
2bd66c3f0: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd66c3f4: 88 01 80 52 	mov	w8, #12
2bd66c3f8: e8 07 00 f9 	str	x8, [sp, #8]
2bd66c3fc: f5 03 00 f9 	str	x21, [sp]
2bd66c400: 21 09 00 d0 	adrp	x1, #1204224
2bd66c404: 21 90 2e 91 	add	x1, x1, #2980
2bd66c408: 60 00 80 52 	mov	w0, #3
2bd66c40c: c9 13 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c410: a8 83 5b f8 	ldur	x8, [x29, #-72]
2bd66c414: 29 53 05 f0 	adrp	x9, #178679808
2bd66c418: 29 c9 47 f9 	ldr	x9, [x9, #3984]
2bd66c41c: 29 01 40 f9 	ldr	x9, [x9]
2bd66c420: 3f 01 08 eb 	cmp	x9, x8
2bd66c424: 21 01 00 54 	b.ne	0x2bd66c448 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x51c>
2bd66c428: e0 03 14 aa 	mov	x0, x20
2bd66c42c: ff c3 3e 91 	add	sp, sp, #4016
2bd66c430: fd 7b 44 a9 	ldp	x29, x30, [sp, #64]
2bd66c434: f4 4f 43 a9 	ldp	x20, x19, [sp, #48]
2bd66c438: f6 57 42 a9 	ldp	x22, x21, [sp, #32]
2bd66c43c: f8 5f 41 a9 	ldp	x24, x23, [sp, #16]
2bd66c440: fa 67 c5 a8 	ldp	x26, x25, [sp], #80
2bd66c444: ff 0f 5f d6 	<unknown>
2bd66c448: 72 e7 a9 94 	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
