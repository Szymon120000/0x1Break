
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd61a6f8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>:
2bd61a6f8: 7f 23 03 d5 	hint	#27
2bd61a6fc: ff 03 03 d1 	sub	sp, sp, #192
2bd61a700: fc 6f 06 a9 	stp	x28, x27, [sp, #96]
2bd61a704: fa 67 07 a9 	stp	x26, x25, [sp, #112]
2bd61a708: f8 5f 08 a9 	stp	x24, x23, [sp, #128]
2bd61a70c: f6 57 09 a9 	stp	x22, x21, [sp, #144]
2bd61a710: f4 4f 0a a9 	stp	x20, x19, [sp, #160]
2bd61a714: fd 7b 0b a9 	stp	x29, x30, [sp, #176]
2bd61a718: fd c3 02 91 	add	x29, sp, #176
2bd61a71c: f5 03 02 aa 	mov	x21, x2
2bd61a720: f4 03 01 aa 	mov	x20, x1
2bd61a724: f3 03 00 aa 	mov	x19, x0
2bd61a728: 08 04 80 52 	mov	w8, #32
2bd61a72c: e8 2f 00 f9 	str	x8, [sp, #88]
2bd61a730: 60 04 80 52 	mov	w0, #35
2bd61a734: c1 00 80 52 	mov	w1, #6
2bd61a738: c1 81 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a73c: 00 05 00 34 	cbz	w0, 0x2bd61a7dc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xe4>
2bd61a740: 60 04 80 52 	mov	w0, #35
2bd61a744: 00 82 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a748: f7 03 00 aa 	mov	x23, x0
2bd61a74c: ae 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a750: f6 03 00 aa 	mov	x22, x0
2bd61a754: c0 00 80 52 	mov	w0, #6
2bd61a758: ef 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a75c: b7 02 00 34 	cbz	w23, 0x2bd61a7b0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xb8>
2bd61a760: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd61a764: 17 0e 00 b0 	adrp	x23, #1839104
2bd61a768: f7 a6 28 91 	add	x23, x23, #2601
2bd61a76c: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd61a770: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61a774: 78 04 80 52 	mov	w24, #35
2bd61a778: c0 0b 00 90 	adrp	x0, #1540096
2bd61a77c: 00 a0 24 91 	add	x0, x0, #2344
2bd61a780: f6 63 00 a9 	stp	x22, x24, [sp]
2bd61a784: 27 8b ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a788: 9f 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a78c: f6 03 00 aa 	mov	x22, x0
2bd61a790: c0 00 80 52 	mov	w0, #6
2bd61a794: e0 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a798: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd61a79c: f7 cf 01 a9 	stp	x23, x19, [sp, #24]
2bd61a7a0: f8 83 00 a9 	stp	x24, x0, [sp, #8]
2bd61a7a4: c1 0b 00 90 	adrp	x1, #1540096
2bd61a7a8: 21 9c 25 91 	add	x1, x1, #2407
2bd61a7ac: 09 00 00 14 	b	0x2bd61a7d0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xd8>
2bd61a7b0: f4 d7 02 a9 	stp	x20, x21, [sp, #40]
2bd61a7b4: 08 0e 00 b0 	adrp	x8, #1839104
2bd61a7b8: 08 a5 28 91 	add	x8, x8, #2601
2bd61a7bc: e8 cf 01 a9 	stp	x8, x19, [sp, #24]
2bd61a7c0: 68 04 80 52 	mov	w8, #35
2bd61a7c4: c1 0b 00 90 	adrp	x1, #1540096
2bd61a7c8: 21 9c 25 91 	add	x1, x1, #2407
2bd61a7cc: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61a7d0: f6 03 00 f9 	str	x22, [sp]
2bd61a7d4: 60 00 80 52 	mov	w0, #3
2bd61a7d8: d6 5a ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a7dc: 93 09 00 b4 	cbz	x19, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e0: 74 09 00 b4 	cbz	x20, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e4: 55 09 00 b4 	cbz	x21, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e8: 82 0e 40 a9 	ldp	x2, x3, [x20]
2bd61a7ec: 84 0a 40 f9 	ldr	x4, [x20, #16]
2bd61a7f0: 97 05 80 52 	mov	w23, #44
2bd61a7f4: d7 74 a5 72 	movk	w23, #11174, lsl #16
2bd61a7f8: 80 05 80 52 	mov	w0, #44
2bd61a7fc: c0 74 a5 72 	movk	w0, #11174, lsl #16
2bd61a800: c1 00 80 52 	mov	w1, #6
2bd61a804: af 59 ab 94 	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd61a808: e5 63 01 91 	add	x5, sp, #88
2bd61a80c: e0 03 13 aa 	mov	x0, x19
2bd61a810: 81 00 80 52 	mov	w1, #4
2bd61a814: e2 03 14 aa 	mov	x2, x20
2bd61a818: 03 81 85 52 	mov	w3, #11272
2bd61a81c: 23 00 a0 72 	movk	w3, #1, lsl #16
2bd61a820: e4 03 15 aa 	mov	x4, x21
2bd61a824: 8f 97 ab 94 	bl	0x2c0100660 <_vsnprintf+0x2c0100660>
2bd61a828: f8 03 00 aa 	mov	x24, x0
2bd61a82c: d3 81 ff 97 	bl	0x2bd5faf78 <__Z20AVE_IOReturn2RetCodei>
2bd61a830: f6 03 00 aa 	mov	x22, x0
2bd61a834: 82 0e 40 a9 	ldp	x2, x3, [x20]
2bd61a838: c4 7e 40 93 	sxtw	x4, w22
2bd61a83c: e0 12 00 11 	add	w0, w23, #4
2bd61a840: c1 00 80 52 	mov	w1, #6
2bd61a844: 9f 59 ab 94 	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd61a848: 76 0b 00 34 	cbz	w22, 0x2bd61a9b4 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2bc>
2bd61a84c: 97 00 80 52 	mov	w23, #4
2bd61a850: 60 04 80 52 	mov	w0, #35
2bd61a854: 81 00 80 52 	mov	w1, #4
2bd61a858: 79 81 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a85c: a0 0d 00 34 	cbz	w0, 0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a860: 60 04 80 52 	mov	w0, #35
2bd61a864: b8 81 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a868: f9 03 00 aa 	mov	x25, x0
2bd61a86c: 66 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a870: f7 03 00 aa 	mov	x23, x0
2bd61a874: 80 00 80 52 	mov	w0, #4
2bd61a878: a7 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a87c: 99 19 00 34 	cbz	w25, 0x2bd61abac <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x4b4>
2bd61a880: fa 03 16 aa 	mov	x26, x22
2bd61a884: f8 eb 04 a9 	stp	x24, x26, [sp, #72]
2bd61a888: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61a88c: c8 0b 00 90 	adrp	x8, #1540096
2bd61a890: 08 09 38 91 	add	x8, x8, #3586
2bd61a894: e9 28 80 52 	mov	w9, #327
2bd61a898: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd61a89c: 1b 0e 00 b0 	adrp	x27, #1839104
2bd61a8a0: 7b a7 28 91 	add	x27, x27, #2601
2bd61a8a4: fb a7 01 a9 	stp	x27, x9, [sp, #24]
2bd61a8a8: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61a8ac: 7c 04 80 52 	mov	w28, #35
2bd61a8b0: 00 0e 00 b0 	adrp	x0, #1839104
2bd61a8b4: 00 e0 28 91 	add	x0, x0, #2616
2bd61a8b8: f7 73 00 a9 	stp	x23, x28, [sp]
2bd61a8bc: d9 8a ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a8c0: 51 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a8c4: f9 03 00 aa 	mov	x25, x0
2bd61a8c8: 97 00 80 52 	mov	w23, #4
2bd61a8cc: 80 00 80 52 	mov	w0, #4
2bd61a8d0: 91 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a8d4: f8 eb 04 a9 	stp	x24, x26, [sp, #72]
2bd61a8d8: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61a8dc: c8 0b 00 90 	adrp	x8, #1540096
2bd61a8e0: 08 09 38 91 	add	x8, x8, #3586
2bd61a8e4: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd61a8e8: e8 28 80 52 	mov	w8, #327
2bd61a8ec: fb a3 01 a9 	stp	x27, x8, [sp, #24]
2bd61a8f0: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd61a8f4: 01 0e 00 b0 	adrp	x1, #1839104
2bd61a8f8: 21 d4 29 91 	add	x1, x1, #2677
2bd61a8fc: f9 03 00 f9 	str	x25, [sp]
2bd61a900: 60 00 80 52 	mov	w0, #3
2bd61a904: 8b 5a ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a908: 42 00 00 14 	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a90c: 97 00 80 52 	mov	w23, #4
2bd61a910: 60 04 80 52 	mov	w0, #35
2bd61a914: 81 00 80 52 	mov	w1, #4
2bd61a918: 49 81 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a91c: 80 07 00 34 	cbz	w0, 0x2bd61aa0c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x314>
2bd61a920: 60 04 80 52 	mov	w0, #35
2bd61a924: 88 81 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a928: f7 03 00 aa 	mov	x23, x0
2bd61a92c: 36 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a930: f6 03 00 aa 	mov	x22, x0
2bd61a934: 80 00 80 52 	mov	w0, #4
2bd61a938: 77 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a93c: 97 04 00 34 	cbz	w23, 0x2bd61a9cc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2d4>
2bd61a940: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61a944: 18 0e 00 b0 	adrp	x24, #1839104
2bd61a948: 18 87 1c 91 	add	x24, x24, #1825
2bd61a94c: 59 27 80 52 	mov	w25, #314
2bd61a950: f8 cf 02 a9 	stp	x24, x19, [sp, #40]
2bd61a954: 1a 0e 00 b0 	adrp	x26, #1839104
2bd61a958: 5a a7 28 91 	add	x26, x26, #2601
2bd61a95c: fa e7 01 a9 	stp	x26, x25, [sp, #24]
2bd61a960: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61a964: 7b 04 80 52 	mov	w27, #35
2bd61a968: c0 0b 00 90 	adrp	x0, #1540096
2bd61a96c: 00 24 26 91 	add	x0, x0, #2441
2bd61a970: f6 6f 00 a9 	stp	x22, x27, [sp]
2bd61a974: ab 8a ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a978: 23 81 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a97c: f6 03 00 aa 	mov	x22, x0
2bd61a980: 97 00 80 52 	mov	w23, #4
2bd61a984: 80 00 80 52 	mov	w0, #4
2bd61a988: 63 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a98c: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61a990: f8 cf 02 a9 	stp	x24, x19, [sp, #40]
2bd61a994: fa e7 01 a9 	stp	x26, x25, [sp, #24]
2bd61a998: fb 83 00 a9 	stp	x27, x0, [sp, #8]
2bd61a99c: c1 0b 00 90 	adrp	x1, #1540096
2bd61a9a0: 21 7c 27 91 	add	x1, x1, #2527
2bd61a9a4: f6 03 00 f9 	str	x22, [sp]
2bd61a9a8: 60 00 80 52 	mov	w0, #3
2bd61a9ac: 61 5a ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a9b0: 17 00 00 14 	b	0x2bd61aa0c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x314>
2bd61a9b4: e8 2f 40 f9 	ldr	x8, [sp, #88]
2bd61a9b8: 1f 7d 00 f1 	cmp	x8, #31
2bd61a9bc: a9 09 00 54 	b.ls	0x2bd61aaf0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3f8>
2bd61a9c0: 16 00 80 52 	mov	w22, #0
2bd61a9c4: d7 00 80 52 	mov	w23, #6
2bd61a9c8: 12 00 00 14 	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a9cc: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61a9d0: 08 0e 00 b0 	adrp	x8, #1839104
2bd61a9d4: 08 85 1c 91 	add	x8, x8, #1825
2bd61a9d8: 49 27 80 52 	mov	w9, #314
2bd61a9dc: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd61a9e0: 08 0e 00 b0 	adrp	x8, #1839104
2bd61a9e4: 08 a5 28 91 	add	x8, x8, #2601
2bd61a9e8: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd61a9ec: 68 04 80 52 	mov	w8, #35
2bd61a9f0: c1 0b 00 90 	adrp	x1, #1540096
2bd61a9f4: 21 7c 27 91 	add	x1, x1, #2527
2bd61a9f8: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61a9fc: f6 03 00 f9 	str	x22, [sp]
2bd61aa00: 60 00 80 52 	mov	w0, #3
2bd61aa04: 4b 5a ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aa08: 97 00 80 52 	mov	w23, #4
2bd61aa0c: 16 7d 80 12 	mov	w22, #-1001
2bd61aa10: 60 04 80 52 	mov	w0, #35
2bd61aa14: e1 03 17 aa 	mov	x1, x23
2bd61aa18: 09 81 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61aa1c: 80 05 00 34 	cbz	w0, 0x2bd61aacc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3d4>
2bd61aa20: 60 04 80 52 	mov	w0, #35
2bd61aa24: 48 81 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61aa28: f9 03 00 aa 	mov	x25, x0
2bd61aa2c: f6 80 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61aa30: f8 03 00 aa 	mov	x24, x0
2bd61aa34: e0 03 17 aa 	mov	x0, x23
2bd61aa38: 37 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61aa3c: f9 02 00 34 	cbz	w25, 0x2bd61aa98 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3a0>
2bd61aa40: f9 03 16 aa 	mov	x25, x22
2bd61aa44: f5 67 03 a9 	stp	x21, x25, [sp, #48]
2bd61aa48: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd61aa4c: 1a 0e 00 b0 	adrp	x26, #1839104
2bd61aa50: 5a a7 28 91 	add	x26, x26, #2601
2bd61aa54: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd61aa58: 7b 04 80 52 	mov	w27, #35
2bd61aa5c: c0 0b 00 90 	adrp	x0, #1540096
2bd61aa60: 00 4c 28 91 	add	x0, x0, #2579
2bd61aa64: f8 6f 00 a9 	stp	x24, x27, [sp]
2bd61aa68: 6e 8a ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61aa6c: e6 80 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61aa70: f8 03 00 aa 	mov	x24, x0
2bd61aa74: e0 03 17 aa 	mov	x0, x23
2bd61aa78: 27 81 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61aa7c: f5 67 03 a9 	stp	x21, x25, [sp, #48]
2bd61aa80: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd61aa84: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd61aa88: c1 0b 00 90 	adrp	x1, #1540096
2bd61aa8c: 21 e0 28 91 	add	x1, x1, #2616
2bd61aa90: fb 07 00 f9 	str	x27, [sp, #8]
2bd61aa94: 0b 00 00 14 	b	0x2bd61aac0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3c8>
2bd61aa98: e8 03 16 aa 	mov	x8, x22
2bd61aa9c: f5 23 03 a9 	stp	x21, x8, [sp, #48]
2bd61aaa0: f3 53 02 a9 	stp	x19, x20, [sp, #32]
2bd61aaa4: 08 0e 00 b0 	adrp	x8, #1839104
2bd61aaa8: 08 a5 28 91 	add	x8, x8, #2601
2bd61aaac: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd61aab0: 68 04 80 52 	mov	w8, #35
2bd61aab4: c1 0b 00 90 	adrp	x1, #1540096
2bd61aab8: 21 e0 28 91 	add	x1, x1, #2616
2bd61aabc: e8 07 00 f9 	str	x8, [sp, #8]
2bd61aac0: f8 03 00 f9 	str	x24, [sp]
2bd61aac4: 60 00 80 52 	mov	w0, #3
2bd61aac8: 1a 5a ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aacc: e0 03 16 aa 	mov	x0, x22
2bd61aad0: fd 7b 4b a9 	ldp	x29, x30, [sp, #176]
2bd61aad4: f4 4f 4a a9 	ldp	x20, x19, [sp, #160]
2bd61aad8: f6 57 49 a9 	ldp	x22, x21, [sp, #144]
2bd61aadc: f8 5f 48 a9 	ldp	x24, x23, [sp, #128]
2bd61aae0: fa 67 47 a9 	ldp	x26, x25, [sp, #112]
2bd61aae4: fc 6f 46 a9 	ldp	x28, x27, [sp, #96]
2bd61aae8: ff 03 03 91 	add	sp, sp, #192
2bd61aaec: ff 0f 5f d6 	<unknown>
2bd61aaf0: 97 00 80 52 	mov	w23, #4
2bd61aaf4: 60 04 80 52 	mov	w0, #35
2bd61aaf8: 81 00 80 52 	mov	w1, #4
2bd61aafc: d0 80 ff 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61ab00: 00 0a 00 34 	cbz	w0, 0x2bd61ac40 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x548>
2bd61ab04: 60 04 80 52 	mov	w0, #35
2bd61ab08: 0f 81 ff 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61ab0c: f7 03 00 aa 	mov	x23, x0
2bd61ab10: bd 80 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61ab14: f6 03 00 aa 	mov	x22, x0
2bd61ab18: 80 00 80 52 	mov	w0, #4
2bd61ab1c: fe 80 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61ab20: e8 5b 40 b9 	ldr	w8, [sp, #88]
2bd61ab24: b7 06 00 34 	cbz	w23, 0x2bd61abf8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x500>
2bd61ab28: 18 04 80 52 	mov	w24, #32
2bd61ab2c: e8 e3 04 a9 	stp	x8, x24, [sp, #72]
2bd61ab30: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61ab34: 19 0e 00 b0 	adrp	x25, #1839104
2bd61ab38: 39 c7 2a 91 	add	x25, x25, #2737
2bd61ab3c: 7a 29 80 52 	mov	w26, #331
2bd61ab40: f9 cf 02 a9 	stp	x25, x19, [sp, #40]
2bd61ab44: 1b 0e 00 b0 	adrp	x27, #1839104
2bd61ab48: 7b a7 28 91 	add	x27, x27, #2601
2bd61ab4c: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61ab50: e0 0b 00 f9 	str	x0, [sp, #16]
2bd61ab54: 7c 04 80 52 	mov	w28, #35
2bd61ab58: 00 0e 00 b0 	adrp	x0, #1839104
2bd61ab5c: 00 34 1f 91 	add	x0, x0, #1997
2bd61ab60: f6 73 00 a9 	stp	x22, x28, [sp]
2bd61ab64: 2f 8a ab 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61ab68: a7 80 ff 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61ab6c: f6 03 00 aa 	mov	x22, x0
2bd61ab70: 97 00 80 52 	mov	w23, #4
2bd61ab74: 80 00 80 52 	mov	w0, #4
2bd61ab78: e7 80 ff 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61ab7c: e8 2f 40 f9 	ldr	x8, [sp, #88]
2bd61ab80: e8 e3 04 a9 	stp	x8, x24, [sp, #72]
2bd61ab84: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61ab88: f9 cf 02 a9 	stp	x25, x19, [sp, #40]
2bd61ab8c: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd61ab90: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd61ab94: 01 0e 00 b0 	adrp	x1, #1839104
2bd61ab98: 21 dc 20 91 	add	x1, x1, #2103
2bd61ab9c: f6 03 00 f9 	str	x22, [sp]
2bd61aba0: 60 00 80 52 	mov	w0, #3
2bd61aba4: e3 59 ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aba8: 26 00 00 14 	b	0x2bd61ac40 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x548>
2bd61abac: e8 03 16 aa 	mov	x8, x22
2bd61abb0: f8 a3 04 a9 	stp	x24, x8, [sp, #72]
2bd61abb4: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61abb8: c8 0b 00 90 	adrp	x8, #1540096
2bd61abbc: 08 09 38 91 	add	x8, x8, #3586
2bd61abc0: e9 28 80 52 	mov	w9, #327
2bd61abc4: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd61abc8: 08 0e 00 b0 	adrp	x8, #1839104
2bd61abcc: 08 a5 28 91 	add	x8, x8, #2601
2bd61abd0: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd61abd4: 68 04 80 52 	mov	w8, #35
2bd61abd8: 01 0e 00 b0 	adrp	x1, #1839104
2bd61abdc: 21 d4 29 91 	add	x1, x1, #2677
2bd61abe0: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61abe4: f7 03 00 f9 	str	x23, [sp]
2bd61abe8: 60 00 80 52 	mov	w0, #3
2bd61abec: d1 59 ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61abf0: 97 00 80 52 	mov	w23, #4
2bd61abf4: 87 ff ff 17 	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61abf8: 09 04 80 52 	mov	w9, #32
2bd61abfc: e8 a7 04 a9 	stp	x8, x9, [sp, #72]
2bd61ac00: f4 d7 03 a9 	stp	x20, x21, [sp, #56]
2bd61ac04: 08 0e 00 b0 	adrp	x8, #1839104
2bd61ac08: 08 c5 2a 91 	add	x8, x8, #2737
2bd61ac0c: 69 29 80 52 	mov	w9, #331
2bd61ac10: e8 cf 02 a9 	stp	x8, x19, [sp, #40]
2bd61ac14: 08 0e 00 b0 	adrp	x8, #1839104
2bd61ac18: 08 a5 28 91 	add	x8, x8, #2601
2bd61ac1c: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd61ac20: 68 04 80 52 	mov	w8, #35
2bd61ac24: 01 0e 00 b0 	adrp	x1, #1839104
2bd61ac28: 21 dc 20 91 	add	x1, x1, #2103
2bd61ac2c: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd61ac30: f6 03 00 f9 	str	x22, [sp]
2bd61ac34: 60 00 80 52 	mov	w0, #3
2bd61ac38: be 59 ab 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61ac3c: 97 00 80 52 	mov	w23, #4
2bd61ac40: d6 7e 80 12 	mov	w22, #-1015
2bd61ac44: 73 ff ff 17 	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
