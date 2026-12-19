
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd61a284 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>:
2bd61a284: 7f 23 03 d5 	hint	#27
2bd61a288: ff 03 03 d1 	sub	sp, sp, #192
2bd61a28c: fc 6f 06 a9 	stp	x28, x27, [sp, #96]
2bd61a290: fa 67 07 a9 	stp	x26, x25, [sp, #112]
2bd61a294: f8 5f 08 a9 	stp	x24, x23, [sp, #128]
2bd61a298: f6 57 09 a9 	stp	x22, x21, [sp, #144]
2bd61a29c: f4 4f 0a a9 	stp	x20, x19, [sp, #160]
2bd61a2a0: fd 7b 0b a9 	stp	x29, x30, [sp, #176]
2bd61a2a4: fd c3 02 91 	add	x29, sp, #176
2bd61a2a8: f5 03 02 aa 	mov	x21, x2
2bd61a2ac: f4 03 01 aa 	mov	x20, x1
2bd61a2b0: f3 03 00 aa 	mov	x19, x0
2bd61a2b4: 80 04 80 52 	mov	w0, #36
2bd61a2b8: c1 00 80 52 	mov	w1, #6
2bd61a2bc: e0 82 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a2c0: a0 06 00 34 	cbz	w0, 0x2bd61a394 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x110>
2bd61a2c4: 80 04 80 52 	mov	w0, #36
2bd61a2c8: 1f 83 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a2cc: f7 03 00 aa 	mov	x23, x0
2bd61a2d0: cd 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a2d4: f6 03 00 aa 	mov	x22, x0
2bd61a2d8: c0 00 80 52 	mov	w0, #6
2bd61a2dc: 0e 83 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a2e0: 68 02 40 f9 	ldr	x8, [x19]
2bd61a2e4: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd61a2e8: 97 03 00 34 	cbz	w23, 0x2bd61a358 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xd4>
2bd61a2ec: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd61a2f0: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd61a2f4: 37 0d 00 90 	adrp	x23, #1720320
2bd61a2f8: f7 26 22 91 	add	x23, x23, #2185
2bd61a2fc: f7 4f 02 a9 	stp	x23, x19, [sp, #32]
2bd61a300: 38 0d 00 b0 	adrp	x24, #1724416
2bd61a304: 18 a3 25 91 	add	x24, x24, #2408
2bd61a308: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd61a30c: 99 04 80 52 	mov	w25, #36
2bd61a310: 20 0d 00 90 	adrp	x0, #1720320
2bd61a314: 00 bc 0e 91 	add	x0, x0, #943
2bd61a318: f6 67 00 a9 	stp	x22, x25, [sp]
2bd61a31c: 41 8c ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a320: b9 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a324: f6 03 00 aa 	mov	x22, x0
2bd61a328: c0 00 80 52 	mov	w0, #6
2bd61a32c: fa 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a330: 68 02 40 f9 	ldr	x8, [x19]
2bd61a334: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd61a338: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd61a33c: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd61a340: f7 4f 02 a9 	stp	x23, x19, [sp, #32]
2bd61a344: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd61a348: 21 0d 00 90 	adrp	x1, #1720320
2bd61a34c: 21 78 0f 91 	add	x1, x1, #990
2bd61a350: f9 07 00 f9 	str	x25, [sp, #8]
2bd61a354: 0d 00 00 14 	b	0x2bd61a388 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x104>
2bd61a358: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd61a35c: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd61a360: 28 0d 00 90 	adrp	x8, #1720320
2bd61a364: 08 25 22 91 	add	x8, x8, #2185
2bd61a368: e8 4f 02 a9 	stp	x8, x19, [sp, #32]
2bd61a36c: 28 0d 00 b0 	adrp	x8, #1724416
2bd61a370: 08 a1 25 91 	add	x8, x8, #2408
2bd61a374: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a378: 88 04 80 52 	mov	w8, #36
2bd61a37c: 21 0d 00 90 	adrp	x1, #1720320
2bd61a380: 21 78 0f 91 	add	x1, x1, #990
2bd61a384: e8 07 00 f9 	str	x8, [sp, #8]
2bd61a388: f6 03 00 f9 	str	x22, [sp]
2bd61a38c: 60 00 80 52 	mov	w0, #3
2bd61a390: e8 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a394: 54 07 00 b4 	cbz	x20, 0x2bd61a47c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x1f8>
2bd61a398: 35 07 00 b4 	cbz	x21, 0x2bd61a47c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x1f8>
2bd61a39c: 60 16 40 f9 	ldr	x0, [x19, #40]
2bd61a3a0: e1 03 14 aa 	mov	x1, x20
2bd61a3a4: e2 03 15 aa 	mov	x2, x21
2bd61a3a8: d4 00 00 94 	bl	0x2bd61a6f8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>
2bd61a3ac: f6 03 00 aa 	mov	x22, x0
2bd61a3b0: 60 0c 00 34 	cbz	w0, 0x2bd61a53c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2b8>
2bd61a3b4: 97 00 80 52 	mov	w23, #4
2bd61a3b8: 80 04 80 52 	mov	w0, #36
2bd61a3bc: 81 00 80 52 	mov	w1, #4
2bd61a3c0: 9f 82 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a3c4: 80 0e 00 34 	cbz	w0, 0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a3c8: 80 04 80 52 	mov	w0, #36
2bd61a3cc: de 82 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a3d0: f8 03 00 aa 	mov	x24, x0
2bd61a3d4: 8c 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a3d8: f7 03 00 aa 	mov	x23, x0
2bd61a3dc: 80 00 80 52 	mov	w0, #4
2bd61a3e0: cd 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a3e4: 68 02 40 f9 	ldr	x8, [x19]
2bd61a3e8: f8 15 00 34 	cbz	w24, 0x2bd61a6a4 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x420>
2bd61a3ec: f5 5b 05 a9 	stp	x21, x22, [sp, #80]
2bd61a3f0: c9 0b 00 90 	adrp	x9, #1540096
2bd61a3f4: 29 09 38 91 	add	x9, x9, #3586
2bd61a3f8: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd61a3fc: e9 4f 03 a9 	stp	x9, x19, [sp, #48]
2bd61a400: 1a 63 80 52 	mov	w26, #792
2bd61a404: 3b 0d 00 90 	adrp	x27, #1720320
2bd61a408: 7b 27 22 91 	add	x27, x27, #2185
2bd61a40c: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd61a410: 3c 0d 00 b0 	adrp	x28, #1724416
2bd61a414: 9c a3 25 91 	add	x28, x28, #2408
2bd61a418: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd61a41c: 99 04 80 52 	mov	w25, #36
2bd61a420: 20 0d 00 90 	adrp	x0, #1720320
2bd61a424: 00 4c 22 91 	add	x0, x0, #2195
2bd61a428: f7 67 00 a9 	stp	x23, x25, [sp]
2bd61a42c: fd 8b ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a430: 75 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a434: f8 03 00 aa 	mov	x24, x0
2bd61a438: 97 00 80 52 	mov	w23, #4
2bd61a43c: 80 00 80 52 	mov	w0, #4
2bd61a440: b5 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a444: 68 02 40 f9 	ldr	x8, [x19]
2bd61a448: f5 5b 05 a9 	stp	x21, x22, [sp, #80]
2bd61a44c: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd61a450: c8 0b 00 90 	adrp	x8, #1540096
2bd61a454: 08 09 38 91 	add	x8, x8, #3586
2bd61a458: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd61a45c: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd61a460: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd61a464: 21 0d 00 90 	adrp	x1, #1720320
2bd61a468: 21 50 23 91 	add	x1, x1, #2260
2bd61a46c: f8 67 00 a9 	stp	x24, x25, [sp]
2bd61a470: 60 00 80 52 	mov	w0, #3
2bd61a474: af 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a478: 47 00 00 14 	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a47c: 97 00 80 52 	mov	w23, #4
2bd61a480: 80 04 80 52 	mov	w0, #36
2bd61a484: 81 00 80 52 	mov	w1, #4
2bd61a488: 6d 82 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a48c: 20 08 00 34 	cbz	w0, 0x2bd61a590 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x30c>
2bd61a490: 80 04 80 52 	mov	w0, #36
2bd61a494: ac 82 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a498: f7 03 00 aa 	mov	x23, x0
2bd61a49c: 5a 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a4a0: f6 03 00 aa 	mov	x22, x0
2bd61a4a4: 80 00 80 52 	mov	w0, #4
2bd61a4a8: 9b 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a4ac: 68 02 40 f9 	ldr	x8, [x19]
2bd61a4b0: b7 04 00 34 	cbz	w23, 0x2bd61a544 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2c0>
2bd61a4b4: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd61a4b8: 38 0d 00 90 	adrp	x24, #1720320
2bd61a4bc: 18 37 1d 91 	add	x24, x24, #1869
2bd61a4c0: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd61a4c4: 99 62 80 52 	mov	w25, #788
2bd61a4c8: 3a 0d 00 90 	adrp	x26, #1720320
2bd61a4cc: 5a 27 22 91 	add	x26, x26, #2185
2bd61a4d0: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd61a4d4: 3b 0d 00 b0 	adrp	x27, #1724416
2bd61a4d8: 7b a3 25 91 	add	x27, x27, #2408
2bd61a4dc: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61a4e0: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61a4e4: 9c 04 80 52 	mov	w28, #36
2bd61a4e8: 20 0d 00 90 	adrp	x0, #1720320
2bd61a4ec: 00 30 10 91 	add	x0, x0, #1036
2bd61a4f0: f6 73 00 a9 	stp	x22, x28, [sp]
2bd61a4f4: cb 8b ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a4f8: 43 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a4fc: f6 03 00 aa 	mov	x22, x0
2bd61a500: 97 00 80 52 	mov	w23, #4
2bd61a504: 80 00 80 52 	mov	w0, #4
2bd61a508: 83 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a50c: 68 02 40 f9 	ldr	x8, [x19]
2bd61a510: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd61a514: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd61a518: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd61a51c: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61a520: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd61a524: 21 0d 00 90 	adrp	x1, #1720320
2bd61a528: 21 b0 11 91 	add	x1, x1, #1132
2bd61a52c: f6 03 00 f9 	str	x22, [sp]
2bd61a530: 60 00 80 52 	mov	w0, #3
2bd61a534: 7f 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a538: 16 00 00 14 	b	0x2bd61a590 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x30c>
2bd61a53c: d7 00 80 52 	mov	w23, #6
2bd61a540: 15 00 00 14 	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a544: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd61a548: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd61a54c: 28 0d 00 90 	adrp	x8, #1720320
2bd61a550: 0a 35 1d 91 	add	x10, x8, #1869
2bd61a554: 88 62 80 52 	mov	w8, #788
2bd61a558: 29 0d 00 90 	adrp	x9, #1720320
2bd61a55c: 29 25 22 91 	add	x9, x9, #2185
2bd61a560: e8 ab 02 a9 	stp	x8, x10, [sp, #40]
2bd61a564: 28 0d 00 b0 	adrp	x8, #1724416
2bd61a568: 08 a1 25 91 	add	x8, x8, #2408
2bd61a56c: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd61a570: 88 04 80 52 	mov	w8, #36
2bd61a574: 21 0d 00 90 	adrp	x1, #1720320
2bd61a578: 21 b0 11 91 	add	x1, x1, #1132
2bd61a57c: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61a580: f6 03 00 f9 	str	x22, [sp]
2bd61a584: 60 00 80 52 	mov	w0, #3
2bd61a588: 6a 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a58c: 97 00 80 52 	mov	w23, #4
2bd61a590: 16 7d 80 12 	mov	w22, #-1001
2bd61a594: 80 04 80 52 	mov	w0, #36
2bd61a598: e1 03 17 aa 	mov	x1, x23
2bd61a59c: 28 82 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a5a0: 00 07 00 34 	cbz	w0, 0x2bd61a680 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3fc>
2bd61a5a4: 80 04 80 52 	mov	w0, #36
2bd61a5a8: 67 82 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a5ac: f9 03 00 aa 	mov	x25, x0
2bd61a5b0: 15 82 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a5b4: f8 03 00 aa 	mov	x24, x0
2bd61a5b8: e0 03 17 aa 	mov	x0, x23
2bd61a5bc: 56 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a5c0: 68 02 40 f9 	ldr	x8, [x19]
2bd61a5c4: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd61a5c8: d9 03 00 34 	cbz	w25, 0x2bd61a640 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3bc>
2bd61a5cc: f9 03 16 aa 	mov	x25, x22
2bd61a5d0: f5 e7 04 a9 	stp	x21, x25, [sp, #72]
2bd61a5d4: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd61a5d8: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd61a5dc: 3a 0d 00 90 	adrp	x26, #1720320
2bd61a5e0: 5a 27 22 91 	add	x26, x26, #2185
2bd61a5e4: 3b 0d 00 b0 	adrp	x27, #1724416
2bd61a5e8: 7b a3 25 91 	add	x27, x27, #2408
2bd61a5ec: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61a5f0: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61a5f4: 9c 04 80 52 	mov	w28, #36
2bd61a5f8: 20 0d 00 90 	adrp	x0, #1720320
2bd61a5fc: 00 a4 12 91 	add	x0, x0, #1193
2bd61a600: f8 73 00 a9 	stp	x24, x28, [sp]
2bd61a604: 87 8b ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a608: ff 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a60c: f8 03 00 aa 	mov	x24, x0
2bd61a610: e0 03 17 aa 	mov	x0, x23
2bd61a614: 40 82 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a618: 68 02 40 f9 	ldr	x8, [x19]
2bd61a61c: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd61a620: f5 e7 04 a9 	stp	x21, x25, [sp, #72]
2bd61a624: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd61a628: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd61a62c: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61a630: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd61a634: 21 0d 00 90 	adrp	x1, #1720320
2bd61a638: 21 68 13 91 	add	x1, x1, #1242
2bd61a63c: 0e 00 00 14 	b	0x2bd61a674 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3f0>
2bd61a640: ea 03 16 aa 	mov	x10, x22
2bd61a644: f5 ab 04 a9 	stp	x21, x10, [sp, #72]
2bd61a648: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd61a64c: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd61a650: 28 0d 00 90 	adrp	x8, #1720320
2bd61a654: 09 25 22 91 	add	x9, x8, #2185
2bd61a658: 28 0d 00 b0 	adrp	x8, #1724416
2bd61a65c: 08 a1 25 91 	add	x8, x8, #2408
2bd61a660: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd61a664: 88 04 80 52 	mov	w8, #36
2bd61a668: 21 0d 00 90 	adrp	x1, #1720320
2bd61a66c: 21 68 13 91 	add	x1, x1, #1242
2bd61a670: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61a674: f8 03 00 f9 	str	x24, [sp]
2bd61a678: 60 00 80 52 	mov	w0, #3
2bd61a67c: 2d 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a680: e0 03 16 aa 	mov	x0, x22
2bd61a684: fd 7b 4b a9 	ldp	x29, x30, [sp, #176]
2bd61a688: f4 4f 4a a9 	ldp	x20, x19, [sp, #160]
2bd61a68c: f6 57 49 a9 	ldp	x22, x21, [sp, #144]
2bd61a690: f8 5f 48 a9 	ldp	x24, x23, [sp, #128]
2bd61a694: fa 67 47 a9 	ldp	x26, x25, [sp, #112]
2bd61a698: fc 6f 46 a9 	ldp	x28, x27, [sp, #96]
2bd61a69c: ff 03 03 91 	add	sp, sp, #192
2bd61a6a0: ff 0f 5f d6 	<unknown>
2bd61a6a4: e9 03 16 aa 	mov	x9, x22
2bd61a6a8: f5 27 05 a9 	stp	x21, x9, [sp, #80]
2bd61a6ac: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd61a6b0: c8 0b 00 90 	adrp	x8, #1540096
2bd61a6b4: 08 09 38 91 	add	x8, x8, #3586
2bd61a6b8: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd61a6bc: 08 63 80 52 	mov	w8, #792
2bd61a6c0: 29 0d 00 90 	adrp	x9, #1720320
2bd61a6c4: 29 25 22 91 	add	x9, x9, #2185
2bd61a6c8: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd61a6cc: 28 0d 00 b0 	adrp	x8, #1724416
2bd61a6d0: 08 a1 25 91 	add	x8, x8, #2408
2bd61a6d4: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61a6d8: 88 04 80 52 	mov	w8, #36
2bd61a6dc: 21 0d 00 90 	adrp	x1, #1720320
2bd61a6e0: 21 50 23 91 	add	x1, x1, #2260
2bd61a6e4: f7 23 00 a9 	stp	x23, x8, [sp]
2bd61a6e8: 60 00 80 52 	mov	w0, #3
2bd61a6ec: 11 5b ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a6f0: 97 00 80 52 	mov	w23, #4
2bd61a6f4: a8 ff ff 17 	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
