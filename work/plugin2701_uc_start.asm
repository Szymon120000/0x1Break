
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd658e94 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>:
2bd658e94: 7f 23 03 d5 	hint	#27
2bd658e98: ff 03 03 d1 	sub	sp, sp, #192
2bd658e9c: fc 6f 06 a9 	stp	x28, x27, [sp, #96]
2bd658ea0: fa 67 07 a9 	stp	x26, x25, [sp, #112]
2bd658ea4: f8 5f 08 a9 	stp	x24, x23, [sp, #128]
2bd658ea8: f6 57 09 a9 	stp	x22, x21, [sp, #144]
2bd658eac: f4 4f 0a a9 	stp	x20, x19, [sp, #160]
2bd658eb0: fd 7b 0b a9 	stp	x29, x30, [sp, #176]
2bd658eb4: fd c3 02 91 	add	x29, sp, #176
2bd658eb8: f5 03 02 aa 	mov	x21, x2
2bd658ebc: f4 03 01 aa 	mov	x20, x1
2bd658ec0: f3 03 00 aa 	mov	x19, x0
2bd658ec4: 08 2a 80 52 	mov	w8, #336
2bd658ec8: e8 2f 00 f9 	str	x8, [sp, #88]
2bd658ecc: 60 04 80 52 	mov	w0, #35
2bd658ed0: c1 00 80 52 	mov	w1, #6
2bd658ed4: da 87 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658ed8: 00 05 00 34 	cbz	w0, 0x2bd658f78 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xe4>
2bd658edc: 60 04 80 52 	mov	w0, #35
2bd658ee0: 19 88 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658ee4: f7 03 00 aa 	mov	x23, x0
2bd658ee8: c7 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658eec: f6 03 00 aa 	mov	x22, x0
2bd658ef0: c0 00 80 52 	mov	w0, #6
2bd658ef4: 08 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658ef8: b7 02 00 34 	cbz	w23, 0x2bd658f4c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb8>
2bd658efc: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd658f00: 17 0c 00 f0 	adrp	x23, #1585152
2bd658f04: f7 76 2b 91 	add	x23, x23, #2781
2bd658f08: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd658f0c: e0 0b 00 f9 	str	x0, [sp, #16]
2bd658f10: 78 04 80 52 	mov	w24, #35
2bd658f14: c0 09 00 d0 	adrp	x0, #1286144
2bd658f18: 00 a0 24 91 	add	x0, x0, #2344
2bd658f1c: f6 63 00 a9 	stp	x22, x24, [sp]
2bd658f20: 40 91 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658f24: b8 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658f28: f6 03 00 aa 	mov	x22, x0
2bd658f2c: c0 00 80 52 	mov	w0, #6
2bd658f30: f9 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658f34: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd658f38: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd658f3c: f8 83 00 a9 	stp	x24, x0, [sp, #8]
2bd658f40: c1 09 00 d0 	adrp	x1, #1286144
2bd658f44: 21 9c 25 91 	add	x1, x1, #2407
2bd658f48: 09 00 00 14 	b	0x2bd658f6c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xd8>
2bd658f4c: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd658f50: 08 0c 00 f0 	adrp	x8, #1585152
2bd658f54: 08 75 2b 91 	add	x8, x8, #2781
2bd658f58: e8 cf 01 a9 	stp	x8, x19, [sp, #24]
2bd658f5c: 68 04 80 52 	mov	w8, #35
2bd658f60: c1 09 00 d0 	adrp	x1, #1286144
2bd658f64: 21 9c 25 91 	add	x1, x1, #2407
2bd658f68: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd658f6c: f6 03 00 f9 	str	x22, [sp]
2bd658f70: 60 00 80 52 	mov	w0, #3
2bd658f74: ef 60 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658f78: 93 09 00 b4 	cbz	x19, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f7c: 74 09 00 b4 	cbz	x20, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f80: 55 09 00 b4 	cbz	x21, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f84: 82 0e 40 a9 	ldp	x2, x3, [x20]
2bd658f88: 84 0a 40 f9 	ldr	x4, [x20, #16]
2bd658f8c: 97 05 80 52 	mov	w23, #44
2bd658f90: d7 74 a5 72 	movk	w23, #11174, lsl #16
2bd658f94: 80 05 80 52 	mov	w0, #44
2bd658f98: c0 74 a5 72 	movk	w0, #11174, lsl #16
2bd658f9c: e1 00 80 52 	mov	w1, #7
2bd658fa0: c8 5f aa 94 	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd658fa4: e5 63 01 91 	add	x5, sp, #88
2bd658fa8: e0 03 13 aa 	mov	x0, x19
2bd658fac: a1 00 80 52 	mov	w1, #5
2bd658fb0: e2 03 14 aa 	mov	x2, x20
2bd658fb4: 03 83 85 52 	mov	w3, #11288
2bd658fb8: 23 00 a0 72 	movk	w3, #1, lsl #16
2bd658fbc: e4 03 15 aa 	mov	x4, x21
2bd658fc0: a8 9d aa 94 	bl	0x2c0100660 <_vsnprintf+0x2c0100660>
2bd658fc4: f8 03 00 aa 	mov	x24, x0
2bd658fc8: ec 87 fe 97 	bl	0x2bd5faf78 <__Z20AVE_IOReturn2RetCodei>
2bd658fcc: f6 03 00 aa 	mov	x22, x0
2bd658fd0: 82 0e 40 a9 	ldp	x2, x3, [x20]
2bd658fd4: c4 7e 40 93 	sxtw	x4, w22
2bd658fd8: e0 12 00 11 	add	w0, w23, #4
2bd658fdc: e1 00 80 52 	mov	w1, #7
2bd658fe0: b8 5f aa 94 	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd658fe4: 76 0b 00 34 	cbz	w22, 0x2bd659150 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2bc>
2bd658fe8: 97 00 80 52 	mov	w23, #4
2bd658fec: 60 04 80 52 	mov	w0, #35
2bd658ff0: 81 00 80 52 	mov	w1, #4
2bd658ff4: 92 87 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658ff8: a0 0d 00 34 	cbz	w0, 0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd658ffc: 60 04 80 52 	mov	w0, #35
2bd659000: d1 87 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659004: f9 03 00 aa 	mov	x25, x0
2bd659008: 7f 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65900c: f7 03 00 aa 	mov	x23, x0
2bd659010: 80 00 80 52 	mov	w0, #4
2bd659014: c0 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659018: 99 19 00 34 	cbz	w25, 0x2bd659348 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x4b4>
2bd65901c: fa 03 16 aa 	mov	x26, x22
2bd659020: f8 eb 04 a9 	stp	x24, x26, [sp, #72]
2bd659024: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659028: c8 09 00 b0 	adrp	x8, #1282048
2bd65902c: 08 09 38 91 	add	x8, x8, #3586
2bd659030: e9 2e 80 52 	mov	w9, #375
2bd659034: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd659038: 1b 0c 00 d0 	adrp	x27, #1581056
2bd65903c: 7b 77 2b 91 	add	x27, x27, #2781
2bd659040: fb a7 01 a9 	stp	x27, x9, [sp, #24]
2bd659044: e0 0b 00 f9 	str	x0, [sp, #16]
2bd659048: 7c 04 80 52 	mov	w28, #35
2bd65904c: 00 0c 00 d0 	adrp	x0, #1581056
2bd659050: 00 a8 2b 91 	add	x0, x0, #2794
2bd659054: f7 73 00 a9 	stp	x23, x28, [sp]
2bd659058: f2 90 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65905c: 6a 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659060: f9 03 00 aa 	mov	x25, x0
2bd659064: 97 00 80 52 	mov	w23, #4
2bd659068: 80 00 80 52 	mov	w0, #4
2bd65906c: aa 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659070: f8 eb 04 a9 	stp	x24, x26, [sp, #72]
2bd659074: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659078: c8 09 00 b0 	adrp	x8, #1282048
2bd65907c: 08 09 38 91 	add	x8, x8, #3586
2bd659080: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd659084: e8 2e 80 52 	mov	w8, #375
2bd659088: fb a3 01 a9 	stp	x27, x8, [sp, #24]
2bd65908c: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd659090: 01 0c 00 d0 	adrp	x1, #1581056
2bd659094: 21 94 2c 91 	add	x1, x1, #2853
2bd659098: f9 03 00 f9 	str	x25, [sp]
2bd65909c: 60 00 80 52 	mov	w0, #3
2bd6590a0: a4 60 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6590a4: 42 00 00 14 	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd6590a8: 97 00 80 52 	mov	w23, #4
2bd6590ac: 60 04 80 52 	mov	w0, #35
2bd6590b0: 81 00 80 52 	mov	w1, #4
2bd6590b4: 62 87 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6590b8: 80 07 00 34 	cbz	w0, 0x2bd6591a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x314>
2bd6590bc: 60 04 80 52 	mov	w0, #35
2bd6590c0: a1 87 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6590c4: f7 03 00 aa 	mov	x23, x0
2bd6590c8: 4f 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6590cc: f6 03 00 aa 	mov	x22, x0
2bd6590d0: 80 00 80 52 	mov	w0, #4
2bd6590d4: 90 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6590d8: 97 04 00 34 	cbz	w23, 0x2bd659168 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2d4>
2bd6590dc: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd6590e0: 18 0c 00 d0 	adrp	x24, #1581056
2bd6590e4: 18 87 1c 91 	add	x24, x24, #1825
2bd6590e8: 59 2d 80 52 	mov	w25, #362
2bd6590ec: f8 cf 02 a9 	stp	x24, x19, [sp, #40]
2bd6590f0: 1a 0c 00 d0 	adrp	x26, #1581056
2bd6590f4: 5a 77 2b 91 	add	x26, x26, #2781
2bd6590f8: fa e7 01 a9 	stp	x26, x25, [sp, #24]
2bd6590fc: e0 0b 00 f9 	str	x0, [sp, #16]
2bd659100: 7b 04 80 52 	mov	w27, #35
2bd659104: c0 09 00 b0 	adrp	x0, #1282048
2bd659108: 00 24 26 91 	add	x0, x0, #2441
2bd65910c: f6 6f 00 a9 	stp	x22, x27, [sp]
2bd659110: c4 90 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659114: 3c 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659118: f6 03 00 aa 	mov	x22, x0
2bd65911c: 97 00 80 52 	mov	w23, #4
2bd659120: 80 00 80 52 	mov	w0, #4
2bd659124: 7c 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659128: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd65912c: f8 cf 02 a9 	stp	x24, x19, [sp, #40]
2bd659130: fa e7 01 a9 	stp	x26, x25, [sp, #24]
2bd659134: fb 83 00 a9 	stp	x27, x0, [sp, #8]
2bd659138: c1 09 00 b0 	adrp	x1, #1282048
2bd65913c: 21 7c 27 91 	add	x1, x1, #2527
2bd659140: f6 03 00 f9 	str	x22, [sp]
2bd659144: 60 00 80 52 	mov	w0, #3
2bd659148: 7a 60 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65914c: 17 00 00 14 	b	0x2bd6591a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x314>
2bd659150: e8 2f 40 f9 	ldr	x8, [sp, #88]
2bd659154: 1f 3d 05 f1 	cmp	x8, #335
2bd659158: a9 09 00 54 	b.ls	0x2bd65928c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3f8>
2bd65915c: 16 00 80 52 	mov	w22, #0
2bd659160: d7 00 80 52 	mov	w23, #6
2bd659164: 12 00 00 14 	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd659168: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd65916c: 08 0c 00 d0 	adrp	x8, #1581056
2bd659170: 08 85 1c 91 	add	x8, x8, #1825
2bd659174: 49 2d 80 52 	mov	w9, #362
2bd659178: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd65917c: 08 0c 00 d0 	adrp	x8, #1581056
2bd659180: 08 75 2b 91 	add	x8, x8, #2781
2bd659184: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd659188: 68 04 80 52 	mov	w8, #35
2bd65918c: c1 09 00 b0 	adrp	x1, #1282048
2bd659190: 21 7c 27 91 	add	x1, x1, #2527
2bd659194: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd659198: f6 03 00 f9 	str	x22, [sp]
2bd65919c: 60 00 80 52 	mov	w0, #3
2bd6591a0: 64 60 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6591a4: 97 00 80 52 	mov	w23, #4
2bd6591a8: 16 7d 80 12 	mov	w22, #-1001
2bd6591ac: 60 04 80 52 	mov	w0, #35
2bd6591b0: e1 03 17 aa 	mov	x1, x23
2bd6591b4: 22 87 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6591b8: 80 05 00 34 	cbz	w0, 0x2bd659268 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3d4>
2bd6591bc: 60 04 80 52 	mov	w0, #35
2bd6591c0: 61 87 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6591c4: f9 03 00 aa 	mov	x25, x0
2bd6591c8: 0f 87 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6591cc: f8 03 00 aa 	mov	x24, x0
2bd6591d0: e0 03 17 aa 	mov	x0, x23
2bd6591d4: 50 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6591d8: f9 02 00 34 	cbz	w25, 0x2bd659234 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3a0>
2bd6591dc: f9 03 16 aa 	mov	x25, x22
2bd6591e0: f5 67 03 a9 	stp	x21, x25, [sp, #48]
2bd6591e4: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd6591e8: 1a 0c 00 d0 	adrp	x26, #1581056
2bd6591ec: 5a 77 2b 91 	add	x26, x26, #2781
2bd6591f0: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6591f4: 7b 04 80 52 	mov	w27, #35
2bd6591f8: c0 09 00 b0 	adrp	x0, #1282048
2bd6591fc: 00 4c 28 91 	add	x0, x0, #2579
2bd659200: f8 6f 00 a9 	stp	x24, x27, [sp]
2bd659204: 87 90 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659208: ff 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65920c: f8 03 00 aa 	mov	x24, x0
2bd659210: e0 03 17 aa 	mov	x0, x23
2bd659214: 40 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659218: f5 67 03 a9 	stp	x21, x25, [sp, #48]
2bd65921c: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd659220: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd659224: c1 09 00 b0 	adrp	x1, #1282048
2bd659228: 21 e0 28 91 	add	x1, x1, #2616
2bd65922c: fb 07 00 f9 	str	x27, [sp, #8]
2bd659230: 0b 00 00 14 	b	0x2bd65925c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3c8>
2bd659234: e8 03 16 aa 	mov	x8, x22
2bd659238: f5 23 03 a9 	stp	x21, x8, [sp, #48]
2bd65923c: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd659240: 08 0c 00 d0 	adrp	x8, #1581056
2bd659244: 08 75 2b 91 	add	x8, x8, #2781
2bd659248: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd65924c: 68 04 80 52 	mov	w8, #35
2bd659250: c1 09 00 b0 	adrp	x1, #1282048
2bd659254: 21 e0 28 91 	add	x1, x1, #2616
2bd659258: e8 07 00 f9 	str	x8, [sp, #8]
2bd65925c: f8 03 00 f9 	str	x24, [sp]
2bd659260: 60 00 80 52 	mov	w0, #3
2bd659264: 33 60 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659268: e0 03 16 aa 	mov	x0, x22
2bd65926c: fd 7b 4b a9 	ldp	x29, x30, [sp, #176]
2bd659270: f4 4f 4a a9 	ldp	x20, x19, [sp, #160]
2bd659274: f6 57 49 a9 	ldp	x22, x21, [sp, #144]
2bd659278: f8 5f 48 a9 	ldp	x24, x23, [sp, #128]
2bd65927c: fa 67 47 a9 	ldp	x26, x25, [sp, #112]
2bd659280: fc 6f 46 a9 	ldp	x28, x27, [sp, #96]
2bd659284: ff 03 03 91 	add	sp, sp, #192
2bd659288: ff 0f 5f d6 	<unknown>
2bd65928c: 97 00 80 52 	mov	w23, #4
2bd659290: 60 04 80 52 	mov	w0, #35
2bd659294: 81 00 80 52 	mov	w1, #4
2bd659298: e9 86 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65929c: 00 0a 00 34 	cbz	w0, 0x2bd6593dc <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x548>
2bd6592a0: 60 04 80 52 	mov	w0, #35
2bd6592a4: 28 87 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6592a8: f7 03 00 aa 	mov	x23, x0
2bd6592ac: d6 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6592b0: f6 03 00 aa 	mov	x22, x0
2bd6592b4: 80 00 80 52 	mov	w0, #4
2bd6592b8: 17 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6592bc: e8 5b 40 b9 	ldr	w8, [sp, #88]
2bd6592c0: b7 06 00 34 	cbz	w23, 0x2bd659394 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x500>
2bd6592c4: 18 2a 80 52 	mov	w24, #336
2bd6592c8: e8 e3 04 a9 	stp	x8, x24, [sp, #72]
2bd6592cc: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd6592d0: 19 0c 00 d0 	adrp	x25, #1581056
2bd6592d4: 39 7f 2d 91 	add	x25, x25, #2911
2bd6592d8: 7a 2f 80 52 	mov	w26, #379
2bd6592dc: f9 cf 02 a9 	stp	x25, x19, [sp, #40]
2bd6592e0: 1b 0c 00 d0 	adrp	x27, #1581056
2bd6592e4: 7b 77 2b 91 	add	x27, x27, #2781
2bd6592e8: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd6592ec: e0 0b 00 f9 	str	x0, [sp, #16]
2bd6592f0: 7c 04 80 52 	mov	w28, #35
2bd6592f4: 00 0c 00 d0 	adrp	x0, #1581056
2bd6592f8: 00 34 1f 91 	add	x0, x0, #1997
2bd6592fc: f6 73 00 a9 	stp	x22, x28, [sp]
2bd659300: 48 90 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659304: c0 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659308: f6 03 00 aa 	mov	x22, x0
2bd65930c: 97 00 80 52 	mov	w23, #4
2bd659310: 80 00 80 52 	mov	w0, #4
2bd659314: 00 87 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659318: e8 2f 40 f9 	ldr	x8, [sp, #88]
2bd65931c: e8 e3 04 a9 	stp	x8, x24, [sp, #72]
2bd659320: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659324: f9 cf 02 a9 	stp	x25, x19, [sp, #40]
2bd659328: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd65932c: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd659330: 01 0c 00 d0 	adrp	x1, #1581056
2bd659334: 21 dc 20 91 	add	x1, x1, #2103
2bd659338: f6 03 00 f9 	str	x22, [sp]
2bd65933c: 60 00 80 52 	mov	w0, #3
2bd659340: fc 5f aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659344: 26 00 00 14 	b	0x2bd6593dc <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x548>
2bd659348: e8 03 16 aa 	mov	x8, x22
2bd65934c: f8 a3 04 a9 	stp	x24, x8, [sp, #72]
2bd659350: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659354: c8 09 00 b0 	adrp	x8, #1282048
2bd659358: 08 09 38 91 	add	x8, x8, #3586
2bd65935c: e9 2e 80 52 	mov	w9, #375
2bd659360: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd659364: 08 0c 00 d0 	adrp	x8, #1581056
2bd659368: 08 75 2b 91 	add	x8, x8, #2781
2bd65936c: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd659370: 68 04 80 52 	mov	w8, #35
2bd659374: 01 0c 00 d0 	adrp	x1, #1581056
2bd659378: 21 94 2c 91 	add	x1, x1, #2853
2bd65937c: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd659380: f7 03 00 f9 	str	x23, [sp]
2bd659384: 60 00 80 52 	mov	w0, #3
2bd659388: ea 5f aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65938c: 97 00 80 52 	mov	w23, #4
2bd659390: 87 ff ff 17 	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd659394: 09 2a 80 52 	mov	w9, #336
2bd659398: e8 a7 04 a9 	stp	x8, x9, [sp, #72]
2bd65939c: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd6593a0: 08 0c 00 d0 	adrp	x8, #1581056
2bd6593a4: 08 7d 2d 91 	add	x8, x8, #2911
2bd6593a8: 69 2f 80 52 	mov	w9, #379
2bd6593ac: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd6593b0: 08 0c 00 d0 	adrp	x8, #1581056
2bd6593b4: 08 75 2b 91 	add	x8, x8, #2781
2bd6593b8: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd6593bc: 68 04 80 52 	mov	w8, #35
2bd6593c0: 01 0c 00 d0 	adrp	x1, #1581056
2bd6593c4: 21 dc 20 91 	add	x1, x1, #2103
2bd6593c8: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd6593cc: f6 03 00 f9 	str	x22, [sp]
2bd6593d0: 60 00 80 52 	mov	w0, #3
2bd6593d4: d7 5f aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6593d8: 97 00 80 52 	mov	w23, #4
2bd6593dc: d6 7e 80 12 	mov	w22, #-1015
2bd6593e0: 73 ff ff 17 	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>

00000002bd6593e4 <__ZN11AVE_BlkPool5AllocEPmPi>:
2bd6593e4: 7f 23 03 d5 	hint	#27
2bd6593e8: ff 03 03 d1 	sub	sp, sp, #192
2bd6593ec: fa 67 07 a9 	stp	x26, x25, [sp, #112]
2bd6593f0: f8 5f 08 a9 	stp	x24, x23, [sp, #128]
2bd6593f4: f6 57 09 a9 	stp	x22, x21, [sp, #144]
2bd6593f8: f4 4f 0a a9 	stp	x20, x19, [sp, #160]
2bd6593fc: fd 7b 0b a9 	stp	x29, x30, [sp, #176]
2bd659400: fd c3 02 91 	add	x29, sp, #176
2bd659404: f5 03 02 aa 	mov	x21, x2
2bd659408: f3 03 00 aa 	mov	x19, x0
2bd65940c: 61 08 00 b4 	cbz	x1, 0x2bd659518 <__ZN11AVE_BlkPool5AllocEPmPi+0x134>
2bd659410: f6 03 01 aa 	mov	x22, x1
2bd659414: 3f 00 00 f9 	str	xzr, [x1]
2bd659418: 68 02 40 b9 	ldr	w8, [x19]
2bd65941c: 68 00 00 36 	tbz	w8, #0, 0x2bd659428 <__ZN11AVE_BlkPool5AllocEPmPi+0x44>
2bd659420: 60 0e 40 f9 	ldr	x0, [x19, #24]
2bd659424: a2 86 fe 97 	bl	0x2bd5faeac <__Z14AVE_Mutex_LockPv>
2bd659428: a1 23 01 d1 	sub	x1, x29, #72
2bd65942c: e0 03 13 aa 	mov	x0, x19
2bd659430: fb 06 00 94 	bl	0x2bd65b01c <__ZN11AVE_BlkPool14SearchAllocBufEPP13_S_AVE_BlkBuf>
2bd659434: 20 0f 00 34 	cbz	w0, 0x2bd659618 <__ZN11AVE_BlkPool5AllocEPmPi+0x234>
2bd659438: f4 03 00 aa 	mov	x20, x0
2bd65943c: 68 42 40 b9 	ldr	w8, [x19, #64]
2bd659440: 69 12 40 b9 	ldr	w9, [x19, #16]
2bd659444: 1f 01 09 6b 	cmp	w8, w9
2bd659448: 2a 0f 00 54 	b.ge	0x2bd65962c <__ZN11AVE_BlkPool5AllocEPmPi+0x248>
2bd65944c: 60 86 40 29 	ldp	w0, w1, [x19, #4]
2bd659450: 62 0e 40 b9 	ldr	w2, [x19, #12]
2bd659454: a3 23 01 d1 	sub	x3, x29, #72
2bd659458: f3 1c ff 97 	bl	0x2bd620824 <_AVE_BlkBuf_Create>
2bd65945c: 20 0d 00 34 	cbz	w0, 0x2bd659600 <__ZN11AVE_BlkPool5AllocEPmPi+0x21c>
2bd659460: f4 03 00 aa 	mov	x20, x0
2bd659464: 00 07 80 52 	mov	w0, #56
2bd659468: c1 00 80 52 	mov	w1, #6
2bd65946c: 74 86 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd659470: e0 0d 00 34 	cbz	w0, 0x2bd65962c <__ZN11AVE_BlkPool5AllocEPmPi+0x248>
2bd659474: 00 07 80 52 	mov	w0, #56
2bd659478: b3 86 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65947c: f6 03 00 aa 	mov	x22, x0
2bd659480: 61 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659484: f5 03 00 aa 	mov	x21, x0
2bd659488: c0 00 80 52 	mov	w0, #6
2bd65948c: a2 86 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659490: 68 a6 40 29 	ldp	w8, w9, [x19, #4]
2bd659494: 6a 0e 40 b9 	ldr	w10, [x19, #12]
2bd659498: 36 0e 00 34 	cbz	w22, 0x2bd65965c <__ZN11AVE_BlkPool5AllocEPmPi+0x278>
2bd65949c: b6 23 01 d1 	sub	x22, x29, #72
2bd6594a0: f6 53 05 a9 	stp	x22, x20, [sp, #80]
2bd6594a4: e9 2b 04 a9 	stp	x9, x10, [sp, #64]
2bd6594a8: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6594ac: 37 2f 80 52 	mov	w23, #377
2bd6594b0: 38 0b 00 90 	adrp	x24, #1458176
2bd6594b4: 18 fb 34 91 	add	x24, x24, #3390
2bd6594b8: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd6594bc: 79 0b 00 f0 	adrp	x25, #1503232
2bd6594c0: 39 97 37 91 	add	x25, x25, #3557
2bd6594c4: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd6594c8: 1a 07 80 52 	mov	w26, #56
2bd6594cc: 60 0b 00 f0 	adrp	x0, #1503232
2bd6594d0: 00 c8 30 91 	add	x0, x0, #3122
2bd6594d4: f5 6b 00 a9 	stp	x21, x26, [sp]
2bd6594d8: d2 8f aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6594dc: 4a 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6594e0: f5 03 00 aa 	mov	x21, x0
2bd6594e4: c0 00 80 52 	mov	w0, #6
2bd6594e8: 8b 86 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6594ec: 68 a6 40 29 	ldp	w8, w9, [x19, #4]
2bd6594f0: 6a 0e 40 b9 	ldr	w10, [x19, #12]
2bd6594f4: f6 53 05 a9 	stp	x22, x20, [sp, #80]
2bd6594f8: e9 2b 04 a9 	stp	x9, x10, [sp, #64]
2bd6594fc: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd659500: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd659504: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd659508: 61 0b 00 f0 	adrp	x1, #1503232
2bd65950c: 21 f4 31 91 	add	x1, x1, #3197
2bd659510: fa 07 00 f9 	str	x26, [sp, #8]
2bd659514: 62 00 00 14 	b	0x2bd65969c <__ZN11AVE_BlkPool5AllocEPmPi+0x2b8>
2bd659518: 00 07 80 52 	mov	w0, #56
2bd65951c: 81 00 80 52 	mov	w1, #4
2bd659520: 47 86 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd659524: a0 06 00 34 	cbz	w0, 0x2bd6595f8 <__ZN11AVE_BlkPool5AllocEPmPi+0x214>
2bd659528: 00 07 80 52 	mov	w0, #56
2bd65952c: 86 86 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659530: f6 03 00 aa 	mov	x22, x0
2bd659534: 34 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659538: f4 03 00 aa 	mov	x20, x0
2bd65953c: 80 00 80 52 	mov	w0, #4
2bd659540: 75 86 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659544: 96 03 00 34 	cbz	w22, 0x2bd6595b4 <__ZN11AVE_BlkPool5AllocEPmPi+0x1d0>
2bd659548: 76 0b 00 f0 	adrp	x22, #1503232
2bd65954c: d6 b6 2f 91 	add	x22, x22, #3053
2bd659550: f3 d7 03 a9 	stp	x19, x21, [sp, #56]
2bd659554: 37 2c 80 52 	mov	w23, #353
2bd659558: 38 0b 00 90 	adrp	x24, #1458176
2bd65955c: 18 fb 34 91 	add	x24, x24, #3390
2bd659560: f7 db 02 a9 	stp	x23, x22, [sp, #40]
2bd659564: 79 0b 00 f0 	adrp	x25, #1503232
2bd659568: 39 97 37 91 	add	x25, x25, #3557
2bd65956c: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd659570: e0 0b 00 f9 	str	x0, [sp, #16]
2bd659574: 1a 07 80 52 	mov	w26, #56
2bd659578: 60 0b 00 f0 	adrp	x0, #1503232
2bd65957c: 00 dc 2e 91 	add	x0, x0, #2999
2bd659580: f4 6b 00 a9 	stp	x20, x26, [sp]
2bd659584: a7 8f aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659588: 1f 86 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65958c: f4 03 00 aa 	mov	x20, x0
2bd659590: 80 00 80 52 	mov	w0, #4
2bd659594: 60 86 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659598: f3 d7 03 a9 	stp	x19, x21, [sp, #56]
2bd65959c: f7 db 02 a9 	stp	x23, x22, [sp, #40]
2bd6595a0: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd6595a4: fa 83 00 a9 	stp	x26, x0, [sp, #8]
2bd6595a8: 61 0b 00 f0 	adrp	x1, #1503232
2bd6595ac: 21 f4 2f 91 	add	x1, x1, #3069
2bd6595b0: 0f 00 00 14 	b	0x2bd6595ec <__ZN11AVE_BlkPool5AllocEPmPi+0x208>
2bd6595b4: f3 d7 03 a9 	stp	x19, x21, [sp, #56]
2bd6595b8: 68 0b 00 f0 	adrp	x8, #1503232
2bd6595bc: 0a b5 2f 91 	add	x10, x8, #3053
2bd6595c0: 28 2c 80 52 	mov	w8, #353
2bd6595c4: 29 0b 00 90 	adrp	x9, #1458176
2bd6595c8: 29 f9 34 91 	add	x9, x9, #3390
2bd6595cc: e8 ab 02 a9 	stp	x8, x10, [sp, #40]
2bd6595d0: 68 0b 00 f0 	adrp	x8, #1503232
2bd6595d4: 08 95 37 91 	add	x8, x8, #3557
2bd6595d8: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd6595dc: 08 07 80 52 	mov	w8, #56
2bd6595e0: 61 0b 00 f0 	adrp	x1, #1503232
2bd6595e4: 21 f4 2f 91 	add	x1, x1, #3069
2bd6595e8: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd6595ec: f4 03 00 f9 	str	x20, [sp]
2bd6595f0: 60 00 80 52 	mov	w0, #3
2bd6595f4: 4f 5f aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6595f8: 14 7d 80 12 	mov	w20, #-1001
2bd6595fc: 10 00 00 14 	b	0x2bd65963c <__ZN11AVE_BlkPool5AllocEPmPi+0x258>
2bd659600: a1 83 5b f8 	ldur	x1, [x29, #-72]
2bd659604: 60 82 00 91 	add	x0, x19, #32
2bd659608: f1 28 ff 97 	bl	0x2bd6239cc <_AVE_DLList_PushBack>
2bd65960c: 68 42 40 b9 	ldr	w8, [x19, #64]
2bd659610: 08 05 00 11 	add	w8, w8, #1
2bd659614: 68 42 00 b9 	str	w8, [x19, #64]
2bd659618: a0 83 5b f8 	ldur	x0, [x29, #-72]
2bd65961c: e1 03 16 aa 	mov	x1, x22
2bd659620: e2 03 15 aa 	mov	x2, x21
2bd659624: 07 07 00 94 	bl	0x2bd65b240 <_AVE_BlkBuf_Alloc>
2bd659628: f4 03 00 aa 	mov	x20, x0
2bd65962c: 68 02 40 b9 	ldr	w8, [x19]
2bd659630: 68 00 00 36 	tbz	w8, #0, 0x2bd65963c <__ZN11AVE_BlkPool5AllocEPmPi+0x258>
2bd659634: 60 0e 40 f9 	ldr	x0, [x19, #24]
2bd659638: 2a 86 fe 97 	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd65963c: e0 03 14 aa 	mov	x0, x20
2bd659640: fd 7b 4b a9 	ldp	x29, x30, [sp, #176]
2bd659644: f4 4f 4a a9 	ldp	x20, x19, [sp, #160]
2bd659648: f6 57 49 a9 	ldp	x22, x21, [sp, #144]
2bd65964c: f8 5f 48 a9 	ldp	x24, x23, [sp, #128]
2bd659650: fa 67 47 a9 	ldp	x26, x25, [sp, #112]
2bd659654: ff 03 03 91 	add	sp, sp, #192
2bd659658: ff 0f 5f d6 	<unknown>
2bd65965c: eb 03 14 aa 	mov	x11, x20
2bd659660: ac 23 01 d1 	sub	x12, x29, #72
2bd659664: ec 2f 05 a9 	stp	x12, x11, [sp, #80]
2bd659668: e9 2b 04 a9 	stp	x9, x10, [sp, #64]
2bd65966c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd659670: 28 2f 80 52 	mov	w8, #377
2bd659674: 29 0b 00 90 	adrp	x9, #1458176
2bd659678: 29 f9 34 91 	add	x9, x9, #3390
2bd65967c: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd659680: 68 0b 00 f0 	adrp	x8, #1503232
2bd659684: 08 95 37 91 	add	x8, x8, #3557
2bd659688: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd65968c: 08 07 80 52 	mov	w8, #56
2bd659690: 61 0b 00 f0 	adrp	x1, #1503232
2bd659694: 21 f4 31 91 	add	x1, x1, #3197
2bd659698: e8 07 00 f9 	str	x8, [sp, #8]
2bd65969c: f5 03 00 f9 	str	x21, [sp]
2bd6596a0: 60 00 80 52 	mov	w0, #3
2bd6596a4: 23 5f aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6596a8: e1 ff ff 17 	b	0x2bd65962c <__ZN11AVE_BlkPool5AllocEPmPi+0x248>

00000002bd6596ac <__ZN7AVE_SEI16SetDriverVersionEx>:
2bd6596ac: 7f 23 03 d5 	hint	#27
2bd6596b0: ff 83 03 d1 	sub	sp, sp, #224
2bd6596b4: fc 6f 08 a9 	stp	x28, x27, [sp, #128]
2bd6596b8: fa 67 09 a9 	stp	x26, x25, [sp, #144]
2bd6596bc: f8 5f 0a a9 	stp	x24, x23, [sp, #160]
2bd6596c0: f6 57 0b a9 	stp	x22, x21, [sp, #176]
2bd6596c4: f4 4f 0c a9 	stp	x20, x19, [sp, #192]
2bd6596c8: fd 7b 0d a9 	stp	x29, x30, [sp, #208]
2bd6596cc: fd 43 03 91 	add	x29, sp, #208
2bd6596d0: f4 03 01 aa 	mov	x20, x1
2bd6596d4: f3 03 00 aa 	mov	x19, x0
2bd6596d8: bf 83 1a f8 	stur	xzr, [x29, #-88]
2bd6596dc: bf 43 1a b8 	stur	wzr, [x29, #-92]
2bd6596e0: 60 1a 80 52 	mov	w0, #211
2bd6596e4: e1 00 80 52 	mov	w1, #7
2bd6596e8: d5 85 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6596ec: 00 06 00 34 	cbz	w0, 0x2bd6597ac <__ZN7AVE_SEI16SetDriverVersionEx+0x100>
2bd6596f0: 60 1a 80 52 	mov	w0, #211
2bd6596f4: 14 86 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6596f8: f6 03 00 aa 	mov	x22, x0
2bd6596fc: c2 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659700: f5 03 00 aa 	mov	x21, x0
2bd659704: e0 00 80 52 	mov	w0, #7
2bd659708: 03 86 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65970c: 68 02 40 f9 	ldr	x8, [x19]
2bd659710: 36 03 00 34 	cbz	w22, 0x2bd659774 <__ZN7AVE_SEI16SetDriverVersionEx+0xc8>
2bd659714: e8 53 03 a9 	stp	x8, x20, [sp, #48]
2bd659718: 96 0b 00 f0 	adrp	x22, #1519616
2bd65971c: d6 5e 1f 91 	add	x22, x22, #2007
2bd659720: f6 4f 02 a9 	stp	x22, x19, [sp, #32]
2bd659724: b7 0b 00 b0 	adrp	x23, #1527808
2bd659728: f7 7a 17 91 	add	x23, x23, #1502
2bd65972c: e0 5f 01 a9 	stp	x0, x23, [sp, #16]
2bd659730: 78 1a 80 52 	mov	w24, #211
2bd659734: 80 0b 00 f0 	adrp	x0, #1519616
2bd659738: 00 a0 1f 91 	add	x0, x0, #2024
2bd65973c: f5 63 00 a9 	stp	x21, x24, [sp]
2bd659740: 38 8f aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659744: b0 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659748: f5 03 00 aa 	mov	x21, x0
2bd65974c: e0 00 80 52 	mov	w0, #7
2bd659750: f1 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659754: 68 02 40 f9 	ldr	x8, [x19]
2bd659758: e8 53 03 a9 	stp	x8, x20, [sp, #48]
2bd65975c: f6 4f 02 a9 	stp	x22, x19, [sp, #32]
2bd659760: e0 5f 01 a9 	stp	x0, x23, [sp, #16]
2bd659764: 81 0b 00 f0 	adrp	x1, #1519616
2bd659768: 21 4c 20 91 	add	x1, x1, #2067
2bd65976c: f8 07 00 f9 	str	x24, [sp, #8]
2bd659770: 0c 00 00 14 	b	0x2bd6597a0 <__ZN7AVE_SEI16SetDriverVersionEx+0xf4>
2bd659774: e8 53 03 a9 	stp	x8, x20, [sp, #48]
2bd659778: 88 0b 00 f0 	adrp	x8, #1519616
2bd65977c: 08 5d 1f 91 	add	x8, x8, #2007
2bd659780: e8 4f 02 a9 	stp	x8, x19, [sp, #32]
2bd659784: a8 0b 00 b0 	adrp	x8, #1527808
2bd659788: 08 79 17 91 	add	x8, x8, #1502
2bd65978c: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd659790: 68 1a 80 52 	mov	w8, #211
2bd659794: 81 0b 00 f0 	adrp	x1, #1519616
2bd659798: 21 4c 20 91 	add	x1, x1, #2067
2bd65979c: e8 07 00 f9 	str	x8, [sp, #8]
2bd6597a0: f5 03 00 f9 	str	x21, [sp]
2bd6597a4: 60 00 80 52 	mov	w0, #3
2bd6597a8: e2 5e aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6597ac: a8 73 01 d1 	sub	x8, x29, #92
2bd6597b0: e8 0b 00 f9 	str	x8, [sp, #16]
2bd6597b4: a8 63 01 d1 	sub	x8, x29, #88
2bd6597b8: a9 53 01 d1 	sub	x9, x29, #84
2bd6597bc: e9 23 00 a9 	stp	x9, x8, [sp]
2bd6597c0: 15 0a 00 b0 	adrp	x21, #1314816
2bd6597c4: b5 e6 29 91 	add	x21, x21, #2681
2bd6597c8: 81 0b 00 f0 	adrp	x1, #1519616
2bd6597cc: 21 f4 20 91 	add	x1, x1, #2109
2bd6597d0: e0 03 15 aa 	mov	x0, x21
2bd6597d4: 67 34 aa 94 	bl	0x2c00e6970 <_vsnprintf+0x2c00e6970>
2bd6597d8: 1f 0c 00 71 	cmp	w0, #3
2bd6597dc: 61 02 00 54 	b.ne	0x2bd659828 <__ZN7AVE_SEI16SetDriverVersionEx+0x17c>
2bd6597e0: 60 12 40 f9 	ldr	x0, [x19, #32]
2bd6597e4: b2 85 fe 97 	bl	0x2bd5faeac <__Z14AVE_Mutex_LockPv>
2bd6597e8: e0 03 13 aa 	mov	x0, x19
2bd6597ec: e1 03 14 aa 	mov	x1, x20
2bd6597f0: 51 25 00 94 	bl	0x2bd662d34 <__ZN7AVE_SEI17FindOrCreateFrameEx>
2bd6597f4: c0 08 00 b4 	cbz	x0, 0x2bd65990c <__ZN7AVE_SEI16SetDriverVersionEx+0x260>
2bd6597f8: 08 10 40 f9 	ldr	x8, [x0, #32]
2bd6597fc: 08 01 58 b2 	orr	x8, x8, #0x10000000000
2bd659800: 08 10 00 f9 	str	x8, [x0, #32]
2bd659804: a9 23 75 29 	ldp	w9, w8, [x29, #-88]
2bd659808: 08 24 06 29 	stp	w8, w9, [x0, #48]
2bd65980c: a8 43 5a b8 	ldur	w8, [x29, #-92]
2bd659810: 08 38 00 b9 	str	w8, [x0, #56]
2bd659814: 60 12 40 f9 	ldr	x0, [x19, #32]
2bd659818: b2 85 fe 97 	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd65981c: 15 00 80 52 	mov	w21, #0
2bd659820: f6 00 80 52 	mov	w22, #7
2bd659824: 8e 00 00 14 	b	0x2bd659a5c <__ZN7AVE_SEI16SetDriverVersionEx+0x3b0>
2bd659828: f7 03 00 aa 	mov	x23, x0
2bd65982c: 96 00 80 52 	mov	w22, #4
2bd659830: 60 1a 80 52 	mov	w0, #211
2bd659834: 81 00 80 52 	mov	w1, #4
2bd659838: 81 85 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65983c: e0 10 00 34 	cbz	w0, 0x2bd659a58 <__ZN7AVE_SEI16SetDriverVersionEx+0x3ac>
2bd659840: 60 1a 80 52 	mov	w0, #211
2bd659844: c0 85 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659848: f8 03 00 aa 	mov	x24, x0
2bd65984c: 6e 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659850: f6 03 00 aa 	mov	x22, x0
2bd659854: 80 00 80 52 	mov	w0, #4
2bd659858: af 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65985c: 68 02 40 f9 	ldr	x8, [x19]
2bd659860: aa 27 75 29 	ldp	w10, w9, [x29, #-88]
2bd659864: ab 43 5a b8 	ldur	w11, [x29, #-92]
2bd659868: 78 0a 00 34 	cbz	w24, 0x2bd6599b4 <__ZN7AVE_SEI16SetDriverVersionEx+0x308>
2bd65986c: ea 2f 06 a9 	stp	x10, x11, [sp, #96]
2bd659870: f7 27 05 a9 	stp	x23, x9, [sp, #80]
2bd659874: 89 0b 00 f0 	adrp	x9, #1519616
2bd659878: 29 ad 22 91 	add	x9, x9, #2219
2bd65987c: e8 57 04 a9 	stp	x8, x21, [sp, #64]
2bd659880: e9 4f 03 a9 	stp	x9, x19, [sp, #48]
2bd659884: ba 8f 80 52 	mov	w26, #1149
2bd659888: 9b 0b 00 f0 	adrp	x27, #1519616
2bd65988c: 7b 5f 1f 91 	add	x27, x27, #2007
2bd659890: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd659894: bc 0b 00 b0 	adrp	x28, #1527808
2bd659898: 9c 7b 17 91 	add	x28, x28, #1502
2bd65989c: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6598a0: 79 1a 80 52 	mov	w25, #211
2bd6598a4: 80 0b 00 f0 	adrp	x0, #1519616
2bd6598a8: 00 18 21 91 	add	x0, x0, #2118
2bd6598ac: f6 67 00 a9 	stp	x22, x25, [sp]
2bd6598b0: dc 8e aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6598b4: 54 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6598b8: f8 03 00 aa 	mov	x24, x0
2bd6598bc: 96 00 80 52 	mov	w22, #4
2bd6598c0: 80 00 80 52 	mov	w0, #4
2bd6598c4: 94 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6598c8: 68 02 40 f9 	ldr	x8, [x19]
2bd6598cc: aa 27 75 29 	ldp	w10, w9, [x29, #-88]
2bd6598d0: ab 43 5a b8 	ldur	w11, [x29, #-92]
2bd6598d4: ea 2f 06 a9 	stp	x10, x11, [sp, #96]
2bd6598d8: f7 27 05 a9 	stp	x23, x9, [sp, #80]
2bd6598dc: e8 57 04 a9 	stp	x8, x21, [sp, #64]
2bd6598e0: 88 0b 00 f0 	adrp	x8, #1519616
2bd6598e4: 08 ad 22 91 	add	x8, x8, #2219
2bd6598e8: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd6598ec: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6598f0: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6598f4: 81 0b 00 f0 	adrp	x1, #1519616
2bd6598f8: 21 ec 22 91 	add	x1, x1, #2235
2bd6598fc: f8 67 00 a9 	stp	x24, x25, [sp]
2bd659900: 60 00 80 52 	mov	w0, #3
2bd659904: 8b 5e aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659908: 54 00 00 14 	b	0x2bd659a58 <__ZN7AVE_SEI16SetDriverVersionEx+0x3ac>
2bd65990c: 60 1a 80 52 	mov	w0, #211
2bd659910: 81 00 80 52 	mov	w1, #4
2bd659914: 4a 85 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd659918: a0 09 00 34 	cbz	w0, 0x2bd659a4c <__ZN7AVE_SEI16SetDriverVersionEx+0x3a0>
2bd65991c: 60 1a 80 52 	mov	w0, #211
2bd659920: 89 85 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659924: f6 03 00 aa 	mov	x22, x0
2bd659928: 37 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65992c: f5 03 00 aa 	mov	x21, x0
2bd659930: 80 00 80 52 	mov	w0, #4
2bd659934: 78 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659938: 68 02 40 f9 	ldr	x8, [x19]
2bd65993c: 56 06 00 34 	cbz	w22, 0x2bd659a04 <__ZN7AVE_SEI16SetDriverVersionEx+0x358>
2bd659940: 96 0b 00 d0 	adrp	x22, #1515520
2bd659944: d6 22 24 91 	add	x22, x22, #2312
2bd659948: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd65994c: f6 4f 03 a9 	stp	x22, x19, [sp, #48]
2bd659950: 77 90 80 52 	mov	w23, #1155
2bd659954: 98 0b 00 f0 	adrp	x24, #1519616
2bd659958: 18 5f 1f 91 	add	x24, x24, #2007
2bd65995c: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd659960: b9 0b 00 b0 	adrp	x25, #1527808
2bd659964: 39 7b 17 91 	add	x25, x25, #1502
2bd659968: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd65996c: 7a 1a 80 52 	mov	w26, #211
2bd659970: 80 0b 00 d0 	adrp	x0, #1515520
2bd659974: 00 d4 22 91 	add	x0, x0, #2229
2bd659978: f5 6b 00 a9 	stp	x21, x26, [sp]
2bd65997c: a9 8e aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659980: 21 85 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659984: f5 03 00 aa 	mov	x21, x0
2bd659988: 80 00 80 52 	mov	w0, #4
2bd65998c: 62 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659990: 68 02 40 f9 	ldr	x8, [x19]
2bd659994: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd659998: f6 4f 03 a9 	stp	x22, x19, [sp, #48]
2bd65999c: f8 5f 02 a9 	stp	x24, x23, [sp, #32]
2bd6599a0: e0 67 01 a9 	stp	x0, x25, [sp, #16]
2bd6599a4: 81 0b 00 d0 	adrp	x1, #1515520
2bd6599a8: 21 68 24 91 	add	x1, x1, #2330
2bd6599ac: fa 07 00 f9 	str	x26, [sp, #8]
2bd6599b0: 24 00 00 14 	b	0x2bd659a40 <__ZN7AVE_SEI16SetDriverVersionEx+0x394>
2bd6599b4: ea 2f 06 a9 	stp	x10, x11, [sp, #96]
2bd6599b8: f7 27 05 a9 	stp	x23, x9, [sp, #80]
2bd6599bc: e8 57 04 a9 	stp	x8, x21, [sp, #64]
2bd6599c0: 88 0b 00 f0 	adrp	x8, #1519616
2bd6599c4: 08 ad 22 91 	add	x8, x8, #2219
2bd6599c8: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd6599cc: a8 8f 80 52 	mov	w8, #1149
2bd6599d0: 89 0b 00 f0 	adrp	x9, #1519616
2bd6599d4: 29 5d 1f 91 	add	x9, x9, #2007
2bd6599d8: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6599dc: a8 0b 00 b0 	adrp	x8, #1527808
2bd6599e0: 08 79 17 91 	add	x8, x8, #1502
2bd6599e4: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6599e8: 68 1a 80 52 	mov	w8, #211
2bd6599ec: 81 0b 00 f0 	adrp	x1, #1519616
2bd6599f0: 21 ec 22 91 	add	x1, x1, #2235
2bd6599f4: f6 23 00 a9 	stp	x22, x8, [sp]
2bd6599f8: 60 00 80 52 	mov	w0, #3
2bd6599fc: 4d 5e aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659a00: 15 00 00 14 	b	0x2bd659a54 <__ZN7AVE_SEI16SetDriverVersionEx+0x3a8>
2bd659a04: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd659a08: 88 0b 00 d0 	adrp	x8, #1515520
2bd659a0c: 08 21 24 91 	add	x8, x8, #2312
2bd659a10: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd659a14: 68 90 80 52 	mov	w8, #1155
2bd659a18: 89 0b 00 f0 	adrp	x9, #1519616
2bd659a1c: 29 5d 1f 91 	add	x9, x9, #2007
2bd659a20: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd659a24: a8 0b 00 b0 	adrp	x8, #1527808
2bd659a28: 08 79 17 91 	add	x8, x8, #1502
2bd659a2c: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd659a30: 68 1a 80 52 	mov	w8, #211
2bd659a34: 81 0b 00 d0 	adrp	x1, #1515520
2bd659a38: 21 68 24 91 	add	x1, x1, #2330
2bd659a3c: e8 07 00 f9 	str	x8, [sp, #8]
2bd659a40: f5 03 00 f9 	str	x21, [sp]
2bd659a44: 60 00 80 52 	mov	w0, #3
2bd659a48: 3a 5e aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659a4c: 60 12 40 f9 	ldr	x0, [x19, #32]
2bd659a50: 24 85 fe 97 	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd659a54: 96 00 80 52 	mov	w22, #4
2bd659a58: f5 7c 80 12 	mov	w21, #-1000
2bd659a5c: 60 1a 80 52 	mov	w0, #211
2bd659a60: e1 03 16 aa 	mov	x1, x22
2bd659a64: f6 84 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd659a68: 40 06 00 34 	cbz	w0, 0x2bd659b30 <__ZN7AVE_SEI16SetDriverVersionEx+0x484>
2bd659a6c: 60 1a 80 52 	mov	w0, #211
2bd659a70: 35 85 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659a74: f8 03 00 aa 	mov	x24, x0
2bd659a78: e3 84 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659a7c: f7 03 00 aa 	mov	x23, x0
2bd659a80: e0 03 16 aa 	mov	x0, x22
2bd659a84: 24 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659a88: 68 02 40 f9 	ldr	x8, [x19]
2bd659a8c: 58 03 00 34 	cbz	w24, 0x2bd659af4 <__ZN7AVE_SEI16SetDriverVersionEx+0x448>
2bd659a90: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659a94: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd659a98: 98 0b 00 f0 	adrp	x24, #1519616
2bd659a9c: 18 5f 1f 91 	add	x24, x24, #2007
2bd659aa0: b9 0b 00 b0 	adrp	x25, #1527808
2bd659aa4: 39 7b 17 91 	add	x25, x25, #1502
2bd659aa8: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd659aac: e0 0b 00 f9 	str	x0, [sp, #16]
2bd659ab0: 7a 1a 80 52 	mov	w26, #211
2bd659ab4: 80 0b 00 f0 	adrp	x0, #1519616
2bd659ab8: 00 7c 24 91 	add	x0, x0, #2335
2bd659abc: f7 6b 00 a9 	stp	x23, x26, [sp]
2bd659ac0: 58 8e aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659ac4: d0 84 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659ac8: f7 03 00 aa 	mov	x23, x0
2bd659acc: e0 03 16 aa 	mov	x0, x22
2bd659ad0: 11 85 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659ad4: 68 02 40 f9 	ldr	x8, [x19]
2bd659ad8: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd659adc: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd659ae0: f9 e3 01 a9 	stp	x25, x24, [sp, #24]
2bd659ae4: fa 83 00 a9 	stp	x26, x0, [sp, #8]
2bd659ae8: 81 0b 00 f0 	adrp	x1, #1519616
2bd659aec: 21 30 25 91 	add	x1, x1, #2380
2bd659af0: 0d 00 00 14 	b	0x2bd659b24 <__ZN7AVE_SEI16SetDriverVersionEx+0x478>
2bd659af4: e9 03 15 aa 	mov	x9, x21
2bd659af8: f4 a7 03 a9 	stp	x20, x9, [sp, #56]
2bd659afc: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd659b00: 88 0b 00 f0 	adrp	x8, #1519616
2bd659b04: 09 5d 1f 91 	add	x9, x8, #2007
2bd659b08: a8 0b 00 b0 	adrp	x8, #1527808
2bd659b0c: 08 79 17 91 	add	x8, x8, #1502
2bd659b10: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd659b14: 68 1a 80 52 	mov	w8, #211
2bd659b18: 81 0b 00 f0 	adrp	x1, #1519616
2bd659b1c: 21 30 25 91 	add	x1, x1, #2380
2bd659b20: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd659b24: f7 03 00 f9 	str	x23, [sp]
2bd659b28: 60 00 80 52 	mov	w0, #3
2bd659b2c: 01 5e aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659b30: e0 03 15 aa 	mov	x0, x21
2bd659b34: fd 7b 4d a9 	ldp	x29, x30, [sp, #208]
2bd659b38: f4 4f 4c a9 	ldp	x20, x19, [sp, #192]
2bd659b3c: f6 57 4b a9 	ldp	x22, x21, [sp, #176]
2bd659b40: f8 5f 4a a9 	ldp	x24, x23, [sp, #160]
2bd659b44: fa 67 49 a9 	ldp	x26, x25, [sp, #144]
2bd659b48: fc 6f 48 a9 	ldp	x28, x27, [sp, #128]
2bd659b4c: ff 83 03 91 	add	sp, sp, #224
2bd659b50: ff 0f 5f d6 	<unknown>

00000002bd659b54 <__ZN10Connection15readPacketBlockEP6Packetx>:
2bd659b54: 7f 23 03 d5 	hint	#27
2bd659b58: f8 5f bc a9 	stp	x24, x23, [sp, #-64]!
2bd659b5c: f6 57 01 a9 	stp	x22, x21, [sp, #16]
2bd659b60: f4 4f 02 a9 	stp	x20, x19, [sp, #32]
2bd659b64: fd 7b 03 a9 	stp	x29, x30, [sp, #48]
2bd659b68: fd c3 00 91 	add	x29, sp, #48
2bd659b6c: f5 03 02 aa 	mov	x21, x2
2bd659b70: f4 03 01 aa 	mov	x20, x1
2bd659b74: f3 03 00 aa 	mov	x19, x0
2bd659b78: 1e 5d aa 94 	bl	0x2c00f0ff0 <_vsnprintf+0x2c00f0ff0>
2bd659b7c: 68 9b 86 d2 	mov	x8, #13531
2bd659b80: c8 f6 ba f2 	movk	x8, #55222, lsl #16
2bd659b84: 48 d0 db f2 	movk	x8, #56962, lsl #32
2bd659b88: 68 63 e8 f2 	movk	x8, #17179, lsl #48
2bd659b8c: a8 7e 48 9b 	smulh	x8, x21, x8
2bd659b90: 09 fd 52 93 	asr	x9, x8, #18
2bd659b94: 36 fd 48 8b 	add	x22, x9, x8, lsr #63
2bd659b98: 08 48 88 52 	mov	w8, #16960
2bd659b9c: e8 01 a0 72 	movk	w8, #15, lsl #16
2bd659ba0: d5 d6 08 9b 	msub	x21, x22, x8, x21
2bd659ba4: 17 7d 80 52 	mov	w23, #1000
2bd659ba8: 68 26 4d a9 	ldp	x8, x9, [x19, #208]
2bd659bac: 3f 01 08 eb 	cmp	x9, x8
2bd659bb0: 4c 02 00 54 	b.gt	0x2bd659bf8 <__ZN10Connection15readPacketBlockEP6Packetx+0xa4>
2bd659bb4: 60 c2 02 91 	add	x0, x19, #176
2bd659bb8: 01 00 80 d2 	mov	x1, #0
2bd659bbc: 39 99 aa 94 	bl	0x2c01000a0 <_vsnprintf+0x2c01000a0>
2bd659bc0: 68 5a 40 f9 	ldr	x8, [x19, #176]
2bd659bc4: 08 01 16 8b 	add	x8, x8, x22
2bd659bc8: 69 ba 80 b9 	ldrsw	x9, [x19, #184]
2bd659bcc: a9 02 09 8b 	add	x9, x21, x9
2bd659bd0: 29 7d 17 9b 	mul	x9, x9, x23
2bd659bd4: 68 26 0a a9 	stp	x8, x9, [x19, #160]
2bd659bd8: 60 02 01 91 	add	x0, x19, #64
2bd659bdc: 62 82 02 91 	add	x2, x19, #160
2bd659be0: e1 03 13 aa 	mov	x1, x19
2bd659be4: 3b be aa 94 	bl	0x2c01094d0 <_vsnprintf+0x2c01094d0>
2bd659be8: 1f f0 00 71 	cmp	w0, #60
2bd659bec: e1 fd ff 54 	b.ne	0x2bd659ba8 <__ZN10Connection15readPacketBlockEP6Packetx+0x54>
2bd659bf0: 14 00 80 12 	mov	w20, #-1
2bd659bf4: 1d 00 00 14 	b	0x2bd659c68 <__ZN10Connection15readPacketBlockEP6Packetx+0x114>
2bd659bf8: 69 72 40 f9 	ldr	x9, [x19, #224]
2bd659bfc: 6a 62 40 f9 	ldr	x10, [x19, #192]
2bd659c00: 0b 0d ca 9a 	sdiv	x11, x8, x10
2bd659c04: 68 a1 0a 9b 	msub	x8, x11, x10, x8
2bd659c08: 0a e1 79 d3 	lsl	x10, x8, #7
2bd659c0c: 48 0d 08 cb 	sub	x8, x10, x8, lsl #3
2bd659c10: 2a 01 08 8b 	add	x10, x9, x8
2bd659c14: 41 81 42 ad 	ldp	q1, q0, [x10, #80]
2bd659c18: 48 39 40 f9 	ldr	x8, [x10, #112]
2bd659c1c: 42 11 c0 3d 	ldr	q2, [x10, #64]
2bd659c20: 88 3a 00 f9 	str	x8, [x20, #112]
2bd659c24: 81 82 02 ad 	stp	q1, q0, [x20, #80]
2bd659c28: 82 12 80 3d 	str	q2, [x20, #64]
2bd659c2c: 40 05 40 ad 	ldp	q0, q1, [x10]
2bd659c30: 42 0d 41 ad 	ldp	q2, q3, [x10, #32]
2bd659c34: 82 0e 01 ad 	stp	q2, q3, [x20, #32]
2bd659c38: 80 06 00 ad 	stp	q0, q1, [x20]
2bd659c3c: 69 a2 4c a9 	ldp	x9, x8, [x19, #200]
2bd659c40: 08 05 00 91 	add	x8, x8, #1
2bd659c44: 68 6a 00 f9 	str	x8, [x19, #208]
2bd659c48: 6a 6e 40 f9 	ldr	x10, [x19, #216]
2bd659c4c: 48 01 08 eb 	subs	x8, x10, x8
2bd659c50: 08 c1 9f 9a 	csel	x8, x8, xzr, gt
2bd659c54: 1f 01 09 eb 	cmp	x8, x9
2bd659c58: 6a 00 00 54 	b.ge	0x2bd659c64 <__ZN10Connection15readPacketBlockEP6Packetx+0x110>
2bd659c5c: 60 c2 01 91 	add	x0, x19, #112
2bd659c60: 90 9b aa 94 	bl	0x2c0100aa0 <_vsnprintf+0x2c0100aa0>
2bd659c64: 14 00 80 52 	mov	w20, #0
2bd659c68: e0 03 13 aa 	mov	x0, x19
2bd659c6c: e5 5c aa 94 	bl	0x2c00f1000 <_vsnprintf+0x2c00f1000>
2bd659c70: e0 03 14 aa 	mov	x0, x20
2bd659c74: fd 7b 43 a9 	ldp	x29, x30, [sp, #48]
2bd659c78: f4 4f 42 a9 	ldp	x20, x19, [sp, #32]
2bd659c7c: f6 57 41 a9 	ldp	x22, x21, [sp, #16]
2bd659c80: f8 5f c4 a8 	ldp	x24, x23, [sp], #64
2bd659c84: ff 0f 5f d6 	<unknown>
