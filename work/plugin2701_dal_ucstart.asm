
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd658460 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>:
2bd658460: 7f 23 03 d5 	hint	#27
2bd658464: ff 03 03 d1 	sub	sp, sp, #192
2bd658468: fc 6f 06 a9 	stp	x28, x27, [sp, #96]
2bd65846c: fa 67 07 a9 	stp	x26, x25, [sp, #112]
2bd658470: f8 5f 08 a9 	stp	x24, x23, [sp, #128]
2bd658474: f6 57 09 a9 	stp	x22, x21, [sp, #144]
2bd658478: f4 4f 0a a9 	stp	x20, x19, [sp, #160]
2bd65847c: fd 7b 0b a9 	stp	x29, x30, [sp, #176]
2bd658480: fd c3 02 91 	add	x29, sp, #176
2bd658484: f5 03 02 aa 	mov	x21, x2
2bd658488: f4 03 01 aa 	mov	x20, x1
2bd65848c: f3 03 00 aa 	mov	x19, x0
2bd658490: 80 04 80 52 	mov	w0, #36
2bd658494: c1 00 80 52 	mov	w1, #6
2bd658498: 69 8a fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65849c: a0 06 00 34 	cbz	w0, 0x2bd658570 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x110>
2bd6584a0: 80 04 80 52 	mov	w0, #36
2bd6584a4: a8 8a fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6584a8: f7 03 00 aa 	mov	x23, x0
2bd6584ac: 56 8a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6584b0: f6 03 00 aa 	mov	x22, x0
2bd6584b4: c0 00 80 52 	mov	w0, #6
2bd6584b8: 97 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6584bc: 68 02 40 f9 	ldr	x8, [x19]
2bd6584c0: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd6584c4: 97 03 00 34 	cbz	w23, 0x2bd658534 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xd4>
2bd6584c8: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6584cc: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd6584d0: 37 0b 00 d0 	adrp	x23, #1466368
2bd6584d4: f7 52 24 91 	add	x23, x23, #2324
2bd6584d8: f7 4f 02 a9 	stp	x23, x19, [sp, #32]
2bd6584dc: 38 0b 00 f0 	adrp	x24, #1470464
2bd6584e0: 18 a3 25 91 	add	x24, x24, #2408
2bd6584e4: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd6584e8: 99 04 80 52 	mov	w25, #36
2bd6584ec: 20 0b 00 d0 	adrp	x0, #1466368
2bd6584f0: 00 bc 0e 91 	add	x0, x0, #943
2bd6584f4: f6 67 00 a9 	stp	x22, x25, [sp]
2bd6584f8: ca 93 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6584fc: 42 8a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658500: f6 03 00 aa 	mov	x22, x0
2bd658504: c0 00 80 52 	mov	w0, #6
2bd658508: 83 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65850c: 68 02 40 f9 	ldr	x8, [x19]
2bd658510: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd658514: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd658518: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd65851c: f7 4f 02 a9 	stp	x23, x19, [sp, #32]
2bd658520: e0 63 01 a9 	stp	x0, x24, [sp, #16]
2bd658524: 21 0b 00 d0 	adrp	x1, #1466368
2bd658528: 21 78 0f 91 	add	x1, x1, #990
2bd65852c: f9 07 00 f9 	str	x25, [sp, #8]
2bd658530: 0d 00 00 14 	b	0x2bd658564 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x104>
2bd658534: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd658538: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd65853c: 28 0b 00 d0 	adrp	x8, #1466368
2bd658540: 08 51 24 91 	add	x8, x8, #2324
2bd658544: e8 4f 02 a9 	stp	x8, x19, [sp, #32]
2bd658548: 28 0b 00 f0 	adrp	x8, #1470464
2bd65854c: 08 a1 25 91 	add	x8, x8, #2408
2bd658550: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd658554: 88 04 80 52 	mov	w8, #36
2bd658558: 21 0b 00 d0 	adrp	x1, #1466368
2bd65855c: 21 78 0f 91 	add	x1, x1, #990
2bd658560: e8 07 00 f9 	str	x8, [sp, #8]
2bd658564: f6 03 00 f9 	str	x22, [sp]
2bd658568: 60 00 80 52 	mov	w0, #3
2bd65856c: 71 63 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658570: b4 07 00 b4 	cbz	x20, 0x2bd658664 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x204>
2bd658574: 95 07 00 b4 	cbz	x21, 0x2bd658664 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x204>
2bd658578: 60 0e 40 f9 	ldr	x0, [x19, #24]
2bd65857c: 65 f9 ff 97 	bl	0x2bd656b10 <__ZN12AVE_USurface5GetIDEv>
2bd658580: 80 2a 00 b9 	str	w0, [x20, #40]
2bd658584: 60 16 40 f9 	ldr	x0, [x19, #40]
2bd658588: e1 03 14 aa 	mov	x1, x20
2bd65858c: e2 03 15 aa 	mov	x2, x21
2bd658590: 41 02 00 94 	bl	0x2bd658e94 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>
2bd658594: f6 03 00 aa 	mov	x22, x0
2bd658598: 60 0c 00 34 	cbz	w0, 0x2bd658724 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2c4>
2bd65859c: 97 00 80 52 	mov	w23, #4
2bd6585a0: 80 04 80 52 	mov	w0, #36
2bd6585a4: 81 00 80 52 	mov	w1, #4
2bd6585a8: 25 8a fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6585ac: a0 0e 00 34 	cbz	w0, 0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd6585b0: 80 04 80 52 	mov	w0, #36
2bd6585b4: 64 8a fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6585b8: f8 03 00 aa 	mov	x24, x0
2bd6585bc: 12 8a fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6585c0: f7 03 00 aa 	mov	x23, x0
2bd6585c4: 80 00 80 52 	mov	w0, #4
2bd6585c8: 53 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6585cc: 68 02 40 f9 	ldr	x8, [x19]
2bd6585d0: 18 16 00 34 	cbz	w24, 0x2bd658890 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x430>
2bd6585d4: f5 5b 05 a9 	stp	x21, x22, [sp, #80]
2bd6585d8: c9 09 00 d0 	adrp	x9, #1286144
2bd6585dc: 29 09 38 91 	add	x9, x9, #3586
2bd6585e0: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd6585e4: e9 4f 03 a9 	stp	x9, x19, [sp, #48]
2bd6585e8: 5a 68 80 52 	mov	w26, #834
2bd6585ec: 3b 0b 00 d0 	adrp	x27, #1466368
2bd6585f0: 7b 53 24 91 	add	x27, x27, #2324
2bd6585f4: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6585f8: 3c 0b 00 f0 	adrp	x28, #1470464
2bd6585fc: 9c a3 25 91 	add	x28, x28, #2408
2bd658600: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd658604: 99 04 80 52 	mov	w25, #36
2bd658608: 20 0b 00 d0 	adrp	x0, #1466368
2bd65860c: 00 70 24 91 	add	x0, x0, #2332
2bd658610: f7 67 00 a9 	stp	x23, x25, [sp]
2bd658614: 83 93 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658618: fb 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65861c: f8 03 00 aa 	mov	x24, x0
2bd658620: 97 00 80 52 	mov	w23, #4
2bd658624: 80 00 80 52 	mov	w0, #4
2bd658628: 3b 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65862c: 68 02 40 f9 	ldr	x8, [x19]
2bd658630: f5 5b 05 a9 	stp	x21, x22, [sp, #80]
2bd658634: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd658638: c8 09 00 d0 	adrp	x8, #1286144
2bd65863c: 08 09 38 91 	add	x8, x8, #3586
2bd658640: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd658644: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd658648: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd65864c: 21 0b 00 d0 	adrp	x1, #1466368
2bd658650: 21 6c 25 91 	add	x1, x1, #2395
2bd658654: f8 67 00 a9 	stp	x24, x25, [sp]
2bd658658: 60 00 80 52 	mov	w0, #3
2bd65865c: 35 63 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658660: 48 00 00 14 	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd658664: 97 00 80 52 	mov	w23, #4
2bd658668: 80 04 80 52 	mov	w0, #36
2bd65866c: 81 00 80 52 	mov	w1, #4
2bd658670: f3 89 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658674: 40 08 00 34 	cbz	w0, 0x2bd65877c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x31c>
2bd658678: 80 04 80 52 	mov	w0, #36
2bd65867c: 32 8a fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658680: f7 03 00 aa 	mov	x23, x0
2bd658684: e0 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658688: f6 03 00 aa 	mov	x22, x0
2bd65868c: 80 00 80 52 	mov	w0, #4
2bd658690: 21 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658694: 68 02 40 f9 	ldr	x8, [x19]
2bd658698: d7 04 00 34 	cbz	w23, 0x2bd658730 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2d0>
2bd65869c: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd6586a0: 38 0b 00 d0 	adrp	x24, #1466368
2bd6586a4: 18 37 1d 91 	add	x24, x24, #1869
2bd6586a8: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd6586ac: 79 67 80 52 	mov	w25, #827
2bd6586b0: 3a 0b 00 d0 	adrp	x26, #1466368
2bd6586b4: 5a 53 24 91 	add	x26, x26, #2324
2bd6586b8: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd6586bc: 3b 0b 00 f0 	adrp	x27, #1470464
2bd6586c0: 7b a3 25 91 	add	x27, x27, #2408
2bd6586c4: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd6586c8: e0 0b 00 f9 	str	x0, [sp, #16]
2bd6586cc: 9c 04 80 52 	mov	w28, #36
2bd6586d0: 20 0b 00 d0 	adrp	x0, #1466368
2bd6586d4: 00 cc 07 91 	add	x0, x0, #499
2bd6586d8: f6 73 00 a9 	stp	x22, x28, [sp]
2bd6586dc: 51 93 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6586e0: c9 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6586e4: f6 03 00 aa 	mov	x22, x0
2bd6586e8: 97 00 80 52 	mov	w23, #4
2bd6586ec: 80 00 80 52 	mov	w0, #4
2bd6586f0: 09 8a fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6586f4: 68 02 40 f9 	ldr	x8, [x19]
2bd6586f8: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd6586fc: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd658700: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd658704: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd658708: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd65870c: 21 0b 00 d0 	adrp	x1, #1466368
2bd658710: 21 04 09 91 	add	x1, x1, #577
2bd658714: f6 03 00 f9 	str	x22, [sp]
2bd658718: 60 00 80 52 	mov	w0, #3
2bd65871c: 05 63 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658720: 17 00 00 14 	b	0x2bd65877c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x31c>
2bd658724: 9f 2a 00 b9 	str	wzr, [x20, #40]
2bd658728: d7 00 80 52 	mov	w23, #6
2bd65872c: 15 00 00 14 	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd658730: f4 d7 04 a9 	stp	x20, x21, [sp, #72]
2bd658734: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd658738: 28 0b 00 d0 	adrp	x8, #1466368
2bd65873c: 0a 35 1d 91 	add	x10, x8, #1869
2bd658740: 68 67 80 52 	mov	w8, #827
2bd658744: 29 0b 00 d0 	adrp	x9, #1466368
2bd658748: 29 51 24 91 	add	x9, x9, #2324
2bd65874c: e8 ab 02 a9 	stp	x8, x10, [sp, #40]
2bd658750: 28 0b 00 f0 	adrp	x8, #1470464
2bd658754: 08 a1 25 91 	add	x8, x8, #2408
2bd658758: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd65875c: 88 04 80 52 	mov	w8, #36
2bd658760: 21 0b 00 d0 	adrp	x1, #1466368
2bd658764: 21 04 09 91 	add	x1, x1, #577
2bd658768: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd65876c: f6 03 00 f9 	str	x22, [sp]
2bd658770: 60 00 80 52 	mov	w0, #3
2bd658774: ef 62 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658778: 97 00 80 52 	mov	w23, #4
2bd65877c: 16 7d 80 12 	mov	w22, #-1001
2bd658780: 80 04 80 52 	mov	w0, #36
2bd658784: e1 03 17 aa 	mov	x1, x23
2bd658788: ad 89 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65878c: 00 07 00 34 	cbz	w0, 0x2bd65886c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x40c>
2bd658790: 80 04 80 52 	mov	w0, #36
2bd658794: ec 89 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658798: f9 03 00 aa 	mov	x25, x0
2bd65879c: 9a 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6587a0: f8 03 00 aa 	mov	x24, x0
2bd6587a4: e0 03 17 aa 	mov	x0, x23
2bd6587a8: db 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6587ac: 68 02 40 f9 	ldr	x8, [x19]
2bd6587b0: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd6587b4: d9 03 00 34 	cbz	w25, 0x2bd65882c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3cc>
2bd6587b8: f9 03 16 aa 	mov	x25, x22
2bd6587bc: f5 e7 04 a9 	stp	x21, x25, [sp, #72]
2bd6587c0: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd6587c4: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd6587c8: 3a 0b 00 d0 	adrp	x26, #1466368
2bd6587cc: 5a 53 24 91 	add	x26, x26, #2324
2bd6587d0: 3b 0b 00 f0 	adrp	x27, #1470464
2bd6587d4: 7b a3 25 91 	add	x27, x27, #2408
2bd6587d8: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd6587dc: e0 0b 00 f9 	str	x0, [sp, #16]
2bd6587e0: 9c 04 80 52 	mov	w28, #36
2bd6587e4: 20 0b 00 d0 	adrp	x0, #1466368
2bd6587e8: 00 a4 12 91 	add	x0, x0, #1193
2bd6587ec: f8 73 00 a9 	stp	x24, x28, [sp]
2bd6587f0: 0c 93 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6587f4: 84 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6587f8: f8 03 00 aa 	mov	x24, x0
2bd6587fc: e0 03 17 aa 	mov	x0, x23
2bd658800: c5 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658804: 68 02 40 f9 	ldr	x8, [x19]
2bd658808: 69 16 40 f9 	ldr	x9, [x19, #40]
2bd65880c: f5 e7 04 a9 	stp	x21, x25, [sp, #72]
2bd658810: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd658814: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd658818: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd65881c: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd658820: 21 0b 00 d0 	adrp	x1, #1466368
2bd658824: 21 68 13 91 	add	x1, x1, #1242
2bd658828: 0e 00 00 14 	b	0x2bd658860 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x400>
2bd65882c: ea 03 16 aa 	mov	x10, x22
2bd658830: f5 ab 04 a9 	stp	x21, x10, [sp, #72]
2bd658834: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd658838: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd65883c: 28 0b 00 d0 	adrp	x8, #1466368
2bd658840: 09 51 24 91 	add	x9, x8, #2324
2bd658844: 28 0b 00 f0 	adrp	x8, #1470464
2bd658848: 08 a1 25 91 	add	x8, x8, #2408
2bd65884c: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd658850: 88 04 80 52 	mov	w8, #36
2bd658854: 21 0b 00 d0 	adrp	x1, #1466368
2bd658858: 21 68 13 91 	add	x1, x1, #1242
2bd65885c: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd658860: f8 03 00 f9 	str	x24, [sp]
2bd658864: 60 00 80 52 	mov	w0, #3
2bd658868: b2 62 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65886c: e0 03 16 aa 	mov	x0, x22
2bd658870: fd 7b 4b a9 	ldp	x29, x30, [sp, #176]
2bd658874: f4 4f 4a a9 	ldp	x20, x19, [sp, #160]
2bd658878: f6 57 49 a9 	ldp	x22, x21, [sp, #144]
2bd65887c: f8 5f 48 a9 	ldp	x24, x23, [sp, #128]
2bd658880: fa 67 47 a9 	ldp	x26, x25, [sp, #112]
2bd658884: fc 6f 46 a9 	ldp	x28, x27, [sp, #96]
2bd658888: ff 03 03 91 	add	sp, sp, #192
2bd65888c: ff 0f 5f d6 	<unknown>
2bd658890: e9 03 16 aa 	mov	x9, x22
2bd658894: f5 27 05 a9 	stp	x21, x9, [sp, #80]
2bd658898: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd65889c: c8 09 00 d0 	adrp	x8, #1286144
2bd6588a0: 08 09 38 91 	add	x8, x8, #3586
2bd6588a4: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd6588a8: 48 68 80 52 	mov	w8, #834
2bd6588ac: 29 0b 00 d0 	adrp	x9, #1466368
2bd6588b0: 29 51 24 91 	add	x9, x9, #2324
2bd6588b4: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6588b8: 28 0b 00 f0 	adrp	x8, #1470464
2bd6588bc: 08 a1 25 91 	add	x8, x8, #2408
2bd6588c0: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6588c4: 88 04 80 52 	mov	w8, #36
2bd6588c8: 21 0b 00 d0 	adrp	x1, #1466368
2bd6588cc: 21 6c 25 91 	add	x1, x1, #2395
2bd6588d0: f7 23 00 a9 	stp	x23, x8, [sp]
2bd6588d4: 60 00 80 52 	mov	w0, #3
2bd6588d8: 96 62 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6588dc: 97 00 80 52 	mov	w23, #4
2bd6588e0: a8 ff ff 17 	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>

00000002bd6588e4 <__ZN7AVE_DAL5AllocEiPm>:
2bd6588e4: 7f 23 03 d5 	hint	#27
2bd6588e8: ff 43 03 d1 	sub	sp, sp, #208
2bd6588ec: fc 6f 07 a9 	stp	x28, x27, [sp, #112]
2bd6588f0: fa 67 08 a9 	stp	x26, x25, [sp, #128]
2bd6588f4: f8 5f 09 a9 	stp	x24, x23, [sp, #144]
2bd6588f8: f6 57 0a a9 	stp	x22, x21, [sp, #160]
2bd6588fc: f4 4f 0b a9 	stp	x20, x19, [sp, #176]
2bd658900: fd 7b 0c a9 	stp	x29, x30, [sp, #192]
2bd658904: fd 03 03 91 	add	x29, sp, #192
2bd658908: f4 03 02 aa 	mov	x20, x2
2bd65890c: f5 03 01 aa 	mov	x21, x1
2bd658910: f3 03 00 aa 	mov	x19, x0
2bd658914: a1 c3 1a b8 	stur	w1, [x29, #-84]
2bd658918: 80 04 80 52 	mov	w0, #36
2bd65891c: 01 01 80 52 	mov	w1, #8
2bd658920: 47 89 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658924: 40 06 00 34 	cbz	w0, 0x2bd6589ec <__ZN7AVE_DAL5AllocEiPm+0x108>
2bd658928: 80 04 80 52 	mov	w0, #36
2bd65892c: 86 89 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658930: f7 03 00 aa 	mov	x23, x0
2bd658934: 34 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658938: f6 03 00 aa 	mov	x22, x0
2bd65893c: 00 01 80 52 	mov	w0, #8
2bd658940: 75 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658944: 68 02 40 f9 	ldr	x8, [x19]
2bd658948: 57 03 00 34 	cbz	w23, 0x2bd6589b0 <__ZN7AVE_DAL5AllocEiPm+0xcc>
2bd65894c: f5 d3 03 a9 	stp	x21, x20, [sp, #56]
2bd658950: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd658954: 37 0b 00 b0 	adrp	x23, #1462272
2bd658958: f7 fa 34 91 	add	x23, x23, #3390
2bd65895c: 38 0b 00 f0 	adrp	x24, #1470464
2bd658960: 18 a3 25 91 	add	x24, x24, #2408
2bd658964: f8 df 01 a9 	stp	x24, x23, [sp, #24]
2bd658968: e0 0b 00 f9 	str	x0, [sp, #16]
2bd65896c: 99 04 80 52 	mov	w25, #36
2bd658970: 20 0b 00 b0 	adrp	x0, #1462272
2bd658974: 00 10 35 91 	add	x0, x0, #3396
2bd658978: f6 67 00 a9 	stp	x22, x25, [sp]
2bd65897c: a9 92 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658980: 21 89 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658984: f6 03 00 aa 	mov	x22, x0
2bd658988: 00 01 80 52 	mov	w0, #8
2bd65898c: 62 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658990: 68 02 40 f9 	ldr	x8, [x19]
2bd658994: f5 d3 03 a9 	stp	x21, x20, [sp, #56]
2bd658998: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd65899c: f8 df 01 a9 	stp	x24, x23, [sp, #24]
2bd6589a0: f9 83 00 a9 	stp	x25, x0, [sp, #8]
2bd6589a4: 21 0b 00 b0 	adrp	x1, #1462272
2bd6589a8: 21 c0 35 91 	add	x1, x1, #3440
2bd6589ac: 0d 00 00 14 	b	0x2bd6589e0 <__ZN7AVE_DAL5AllocEiPm+0xfc>
2bd6589b0: e9 03 15 aa 	mov	x9, x21
2bd6589b4: e9 d3 03 a9 	stp	x9, x20, [sp, #56]
2bd6589b8: f3 a3 02 a9 	stp	x19, x8, [sp, #40]
2bd6589bc: 28 0b 00 b0 	adrp	x8, #1462272
2bd6589c0: 09 f9 34 91 	add	x9, x8, #3390
2bd6589c4: 28 0b 00 f0 	adrp	x8, #1470464
2bd6589c8: 08 a1 25 91 	add	x8, x8, #2408
2bd6589cc: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd6589d0: 88 04 80 52 	mov	w8, #36
2bd6589d4: 21 0b 00 b0 	adrp	x1, #1462272
2bd6589d8: 21 c0 35 91 	add	x1, x1, #3440
2bd6589dc: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd6589e0: f6 03 00 f9 	str	x22, [sp]
2bd6589e4: 60 00 80 52 	mov	w0, #3
2bd6589e8: 52 62 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6589ec: bf 06 00 71 	cmp	w21, #1
2bd6589f0: ab 07 00 54 	b.lt	0x2bd658ae4 <__ZN7AVE_DAL5AllocEiPm+0x200>
2bd6589f4: 94 07 00 b4 	cbz	x20, 0x2bd658ae4 <__ZN7AVE_DAL5AllocEiPm+0x200>
2bd6589f8: 68 16 40 b9 	ldr	w8, [x19, #20]
2bd6589fc: bf 02 08 6b 	cmp	w21, w8
2bd658a00: 2c 07 00 54 	b.gt	0x2bd658ae4 <__ZN7AVE_DAL5AllocEiPm+0x200>
2bd658a04: 9f 02 00 f9 	str	xzr, [x20]
2bd658a08: 60 06 40 f9 	ldr	x0, [x19, #8]
2bd658a0c: 28 89 fe 97 	bl	0x2bd5faeac <__Z14AVE_Mutex_LockPv>
2bd658a10: 60 12 40 f9 	ldr	x0, [x19, #32]
2bd658a14: c0 17 00 b4 	cbz	x0, 0x2bd658d0c <__ZN7AVE_DAL5AllocEiPm+0x428>
2bd658a18: a2 53 01 d1 	sub	x2, x29, #84
2bd658a1c: e1 03 14 aa 	mov	x1, x20
2bd658a20: 71 02 00 94 	bl	0x2bd6593e4 <__ZN11AVE_BlkPool5AllocEPmPi>
2bd658a24: f5 03 00 aa 	mov	x21, x0
2bd658a28: 40 1d 00 34 	cbz	w0, 0x2bd658dd0 <__ZN7AVE_DAL5AllocEiPm+0x4ec>
2bd658a2c: 80 04 80 52 	mov	w0, #36
2bd658a30: 81 00 80 52 	mov	w1, #4
2bd658a34: 02 89 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658a38: c0 1f 00 34 	cbz	w0, 0x2bd658e30 <__ZN7AVE_DAL5AllocEiPm+0x54c>
2bd658a3c: 80 04 80 52 	mov	w0, #36
2bd658a40: 41 89 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658a44: f7 03 00 aa 	mov	x23, x0
2bd658a48: ef 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658a4c: f6 03 00 aa 	mov	x22, x0
2bd658a50: 80 00 80 52 	mov	w0, #4
2bd658a54: 30 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658a58: 68 02 40 f9 	ldr	x8, [x19]
2bd658a5c: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd658a60: 17 1c 00 34 	cbz	w23, 0x2bd658de0 <__ZN7AVE_DAL5AllocEiPm+0x4fc>
2bd658a64: e9 57 05 a9 	stp	x9, x21, [sp, #80]
2bd658a68: d7 09 00 d0 	adrp	x23, #1286144
2bd658a6c: f7 0a 38 91 	add	x23, x23, #3586
2bd658a70: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd658a74: f7 4f 03 a9 	stp	x23, x19, [sp, #48]
2bd658a78: b8 2c 80 52 	mov	w24, #357
2bd658a7c: 39 0b 00 b0 	adrp	x25, #1462272
2bd658a80: 39 fb 34 91 	add	x25, x25, #3390
2bd658a84: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd658a88: 3a 0b 00 f0 	adrp	x26, #1470464
2bd658a8c: 5a a3 25 91 	add	x26, x26, #2408
2bd658a90: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd658a94: 9b 04 80 52 	mov	w27, #36
2bd658a98: 20 0b 00 b0 	adrp	x0, #1462272
2bd658a9c: 00 64 3b 91 	add	x0, x0, #3801
2bd658aa0: f6 6f 00 a9 	stp	x22, x27, [sp]
2bd658aa4: 5f 92 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658aa8: d7 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658aac: f6 03 00 aa 	mov	x22, x0
2bd658ab0: 80 00 80 52 	mov	w0, #4
2bd658ab4: 18 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658ab8: 68 02 40 f9 	ldr	x8, [x19]
2bd658abc: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd658ac0: e9 57 05 a9 	stp	x9, x21, [sp, #80]
2bd658ac4: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd658ac8: f7 4f 03 a9 	stp	x23, x19, [sp, #48]
2bd658acc: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd658ad0: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd658ad4: 21 0b 00 b0 	adrp	x1, #1462272
2bd658ad8: 21 d0 3c 91 	add	x1, x1, #3892
2bd658adc: fb 07 00 f9 	str	x27, [sp, #8]
2bd658ae0: d1 00 00 14 	b	0x2bd658e24 <__ZN7AVE_DAL5AllocEiPm+0x540>
2bd658ae4: 96 00 80 52 	mov	w22, #4
2bd658ae8: 80 04 80 52 	mov	w0, #36
2bd658aec: 81 00 80 52 	mov	w1, #4
2bd658af0: d3 88 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658af4: 40 08 00 34 	cbz	w0, 0x2bd658bfc <__ZN7AVE_DAL5AllocEiPm+0x318>
2bd658af8: 80 04 80 52 	mov	w0, #36
2bd658afc: 12 89 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658b00: f7 03 00 aa 	mov	x23, x0
2bd658b04: c0 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658b08: f6 03 00 aa 	mov	x22, x0
2bd658b0c: 80 00 80 52 	mov	w0, #4
2bd658b10: 01 89 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658b14: 68 02 40 f9 	ldr	x8, [x19]
2bd658b18: 69 16 40 b9 	ldr	w9, [x19, #20]
2bd658b1c: b7 04 00 34 	cbz	w23, 0x2bd658bb0 <__ZN7AVE_DAL5AllocEiPm+0x2cc>
2bd658b20: f7 03 15 aa 	mov	x23, x21
2bd658b24: f7 53 05 a9 	stp	x23, x20, [sp, #80]
2bd658b28: 38 0b 00 b0 	adrp	x24, #1462272
2bd658b2c: 18 77 37 91 	add	x24, x24, #3549
2bd658b30: e8 27 04 a9 	stp	x8, x9, [sp, #64]
2bd658b34: f8 4f 03 a9 	stp	x24, x19, [sp, #48]
2bd658b38: 39 2b 80 52 	mov	w25, #345
2bd658b3c: 3a 0b 00 b0 	adrp	x26, #1462272
2bd658b40: 5a fb 34 91 	add	x26, x26, #3390
2bd658b44: fa 67 02 a9 	stp	x26, x25, [sp, #32]
2bd658b48: 3b 0b 00 f0 	adrp	x27, #1470464
2bd658b4c: 7b a3 25 91 	add	x27, x27, #2408
2bd658b50: e0 6f 01 a9 	stp	x0, x27, [sp, #16]
2bd658b54: 9c 04 80 52 	mov	w28, #36
2bd658b58: 20 0b 00 b0 	adrp	x0, #1462272
2bd658b5c: 00 6c 36 91 	add	x0, x0, #3483
2bd658b60: f6 73 00 a9 	stp	x22, x28, [sp]
2bd658b64: 2f 92 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658b68: a7 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658b6c: f5 03 00 aa 	mov	x21, x0
2bd658b70: 96 00 80 52 	mov	w22, #4
2bd658b74: 80 00 80 52 	mov	w0, #4
2bd658b78: e7 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658b7c: 68 02 40 f9 	ldr	x8, [x19]
2bd658b80: 69 16 40 b9 	ldr	w9, [x19, #20]
2bd658b84: f7 53 05 a9 	stp	x23, x20, [sp, #80]
2bd658b88: e8 27 04 a9 	stp	x8, x9, [sp, #64]
2bd658b8c: f8 4f 03 a9 	stp	x24, x19, [sp, #48]
2bd658b90: fa 67 02 a9 	stp	x26, x25, [sp, #32]
2bd658b94: e0 6f 01 a9 	stp	x0, x27, [sp, #16]
2bd658b98: 21 0b 00 b0 	adrp	x1, #1462272
2bd658b9c: 21 30 38 91 	add	x1, x1, #3596
2bd658ba0: f5 73 00 a9 	stp	x21, x28, [sp]
2bd658ba4: 60 00 80 52 	mov	w0, #3
2bd658ba8: e2 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658bac: 14 00 00 14 	b	0x2bd658bfc <__ZN7AVE_DAL5AllocEiPm+0x318>
2bd658bb0: f5 53 05 a9 	stp	x21, x20, [sp, #80]
2bd658bb4: e8 27 04 a9 	stp	x8, x9, [sp, #64]
2bd658bb8: 28 0b 00 b0 	adrp	x8, #1462272
2bd658bbc: 08 75 37 91 	add	x8, x8, #3549
2bd658bc0: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd658bc4: 28 2b 80 52 	mov	w8, #345
2bd658bc8: 29 0b 00 b0 	adrp	x9, #1462272
2bd658bcc: 29 f9 34 91 	add	x9, x9, #3390
2bd658bd0: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd658bd4: 28 0b 00 f0 	adrp	x8, #1470464
2bd658bd8: 08 a1 25 91 	add	x8, x8, #2408
2bd658bdc: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd658be0: 88 04 80 52 	mov	w8, #36
2bd658be4: 21 0b 00 b0 	adrp	x1, #1462272
2bd658be8: 21 30 38 91 	add	x1, x1, #3596
2bd658bec: f6 23 00 a9 	stp	x22, x8, [sp]
2bd658bf0: 60 00 80 52 	mov	w0, #3
2bd658bf4: cf 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658bf8: 96 00 80 52 	mov	w22, #4
2bd658bfc: 15 7d 80 12 	mov	w21, #-1001
2bd658c00: 80 04 80 52 	mov	w0, #36
2bd658c04: e1 03 16 aa 	mov	x1, x22
2bd658c08: 8d 88 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658c0c: e0 06 00 34 	cbz	w0, 0x2bd658ce8 <__ZN7AVE_DAL5AllocEiPm+0x404>
2bd658c10: 80 04 80 52 	mov	w0, #36
2bd658c14: cc 88 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658c18: f8 03 00 aa 	mov	x24, x0
2bd658c1c: 7a 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658c20: f7 03 00 aa 	mov	x23, x0
2bd658c24: e0 03 16 aa 	mov	x0, x22
2bd658c28: bb 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658c2c: 68 02 40 f9 	ldr	x8, [x19]
2bd658c30: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd658c34: b8 03 00 34 	cbz	w24, 0x2bd658ca8 <__ZN7AVE_DAL5AllocEiPm+0x3c4>
2bd658c38: f8 03 15 aa 	mov	x24, x21
2bd658c3c: f4 63 04 a9 	stp	x20, x24, [sp, #64]
2bd658c40: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd658c44: 39 0b 00 b0 	adrp	x25, #1462272
2bd658c48: 39 fb 34 91 	add	x25, x25, #3390
2bd658c4c: f9 4f 02 a9 	stp	x25, x19, [sp, #32]
2bd658c50: 3a 0b 00 f0 	adrp	x26, #1470464
2bd658c54: 5a a3 25 91 	add	x26, x26, #2408
2bd658c58: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd658c5c: 9b 04 80 52 	mov	w27, #36
2bd658c60: 20 0b 00 b0 	adrp	x0, #1462272
2bd658c64: 00 38 3e 91 	add	x0, x0, #3982
2bd658c68: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd658c6c: ed 91 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658c70: 65 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658c74: f7 03 00 aa 	mov	x23, x0
2bd658c78: e0 03 16 aa 	mov	x0, x22
2bd658c7c: a6 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658c80: 68 02 40 f9 	ldr	x8, [x19]
2bd658c84: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd658c88: f4 63 04 a9 	stp	x20, x24, [sp, #64]
2bd658c8c: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd658c90: f9 4f 02 a9 	stp	x25, x19, [sp, #32]
2bd658c94: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd658c98: 21 0b 00 b0 	adrp	x1, #1462272
2bd658c9c: 21 f0 3e 91 	add	x1, x1, #4028
2bd658ca0: fb 07 00 f9 	str	x27, [sp, #8]
2bd658ca4: 0e 00 00 14 	b	0x2bd658cdc <__ZN7AVE_DAL5AllocEiPm+0x3f8>
2bd658ca8: ea 03 15 aa 	mov	x10, x21
2bd658cac: f4 2b 04 a9 	stp	x20, x10, [sp, #64]
2bd658cb0: e8 27 03 a9 	stp	x8, x9, [sp, #48]
2bd658cb4: 28 0b 00 b0 	adrp	x8, #1462272
2bd658cb8: 08 f9 34 91 	add	x8, x8, #3390
2bd658cbc: e8 4f 02 a9 	stp	x8, x19, [sp, #32]
2bd658cc0: 28 0b 00 f0 	adrp	x8, #1470464
2bd658cc4: 08 a1 25 91 	add	x8, x8, #2408
2bd658cc8: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd658ccc: 88 04 80 52 	mov	w8, #36
2bd658cd0: 21 0b 00 b0 	adrp	x1, #1462272
2bd658cd4: 21 f0 3e 91 	add	x1, x1, #4028
2bd658cd8: e8 07 00 f9 	str	x8, [sp, #8]
2bd658cdc: f7 03 00 f9 	str	x23, [sp]
2bd658ce0: 60 00 80 52 	mov	w0, #3
2bd658ce4: 93 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658ce8: e0 03 15 aa 	mov	x0, x21
2bd658cec: fd 7b 4c a9 	ldp	x29, x30, [sp, #192]
2bd658cf0: f4 4f 4b a9 	ldp	x20, x19, [sp, #176]
2bd658cf4: f6 57 4a a9 	ldp	x22, x21, [sp, #160]
2bd658cf8: f8 5f 49 a9 	ldp	x24, x23, [sp, #144]
2bd658cfc: fa 67 48 a9 	ldp	x26, x25, [sp, #128]
2bd658d00: fc 6f 47 a9 	ldp	x28, x27, [sp, #112]
2bd658d04: ff 43 03 91 	add	sp, sp, #208
2bd658d08: ff 0f 5f d6 	<unknown>
2bd658d0c: 96 00 80 52 	mov	w22, #4
2bd658d10: 80 04 80 52 	mov	w0, #36
2bd658d14: 81 00 80 52 	mov	w1, #4
2bd658d18: 49 88 fe 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658d1c: 80 0b 00 34 	cbz	w0, 0x2bd658e8c <__ZN7AVE_DAL5AllocEiPm+0x5a8>
2bd658d20: 80 04 80 52 	mov	w0, #36
2bd658d24: 88 88 fe 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658d28: f7 03 00 aa 	mov	x23, x0
2bd658d2c: 36 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658d30: f6 03 00 aa 	mov	x22, x0
2bd658d34: 80 00 80 52 	mov	w0, #4
2bd658d38: 77 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658d3c: 68 02 40 f9 	ldr	x8, [x19]
2bd658d40: 17 08 00 34 	cbz	w23, 0x2bd658e40 <__ZN7AVE_DAL5AllocEiPm+0x55c>
2bd658d44: f7 03 15 aa 	mov	x23, x21
2bd658d48: 38 0b 00 b0 	adrp	x24, #1462272
2bd658d4c: 18 1f 3a 91 	add	x24, x24, #3719
2bd658d50: f7 d3 04 a9 	stp	x23, x20, [sp, #72]
2bd658d54: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd658d58: 19 2c 80 52 	mov	w25, #352
2bd658d5c: 3a 0b 00 b0 	adrp	x26, #1462272
2bd658d60: 5a fb 34 91 	add	x26, x26, #3390
2bd658d64: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd658d68: 3b 0b 00 f0 	adrp	x27, #1470464
2bd658d6c: 7b a3 25 91 	add	x27, x27, #2408
2bd658d70: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd658d74: e0 0b 00 f9 	str	x0, [sp, #16]
2bd658d78: 9c 04 80 52 	mov	w28, #36
2bd658d7c: 20 0b 00 b0 	adrp	x0, #1462272
2bd658d80: 00 34 39 91 	add	x0, x0, #3661
2bd658d84: f6 73 00 a9 	stp	x22, x28, [sp]
2bd658d88: a6 91 aa 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658d8c: 1e 88 fe 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658d90: f5 03 00 aa 	mov	x21, x0
2bd658d94: 96 00 80 52 	mov	w22, #4
2bd658d98: 80 00 80 52 	mov	w0, #4
2bd658d9c: 5e 88 fe 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658da0: 68 02 40 f9 	ldr	x8, [x19]
2bd658da4: f7 d3 04 a9 	stp	x23, x20, [sp, #72]
2bd658da8: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd658dac: f9 e3 02 a9 	stp	x25, x24, [sp, #40]
2bd658db0: fb eb 01 a9 	stp	x27, x26, [sp, #24]
2bd658db4: fc 83 00 a9 	stp	x28, x0, [sp, #8]
2bd658db8: 21 0b 00 b0 	adrp	x1, #1462272
2bd658dbc: 21 80 3a 91 	add	x1, x1, #3744
2bd658dc0: f5 03 00 f9 	str	x21, [sp]
2bd658dc4: 60 00 80 52 	mov	w0, #3
2bd658dc8: 5a 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658dcc: 30 00 00 14 	b	0x2bd658e8c <__ZN7AVE_DAL5AllocEiPm+0x5a8>
2bd658dd0: 60 06 40 f9 	ldr	x0, [x19, #8]
2bd658dd4: 43 88 fe 97 	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd658dd8: 16 01 80 52 	mov	w22, #8
2bd658ddc: 89 ff ff 17 	b	0x2bd658c00 <__ZN7AVE_DAL5AllocEiPm+0x31c>
2bd658de0: ea 03 15 aa 	mov	x10, x21
2bd658de4: e9 2b 05 a9 	stp	x9, x10, [sp, #80]
2bd658de8: e8 53 04 a9 	stp	x8, x20, [sp, #64]
2bd658dec: c8 09 00 d0 	adrp	x8, #1286144
2bd658df0: 08 09 38 91 	add	x8, x8, #3586
2bd658df4: e8 4f 03 a9 	stp	x8, x19, [sp, #48]
2bd658df8: a8 2c 80 52 	mov	w8, #357
2bd658dfc: 29 0b 00 b0 	adrp	x9, #1462272
2bd658e00: 29 f9 34 91 	add	x9, x9, #3390
2bd658e04: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd658e08: 28 0b 00 f0 	adrp	x8, #1470464
2bd658e0c: 08 a1 25 91 	add	x8, x8, #2408
2bd658e10: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd658e14: 88 04 80 52 	mov	w8, #36
2bd658e18: 21 0b 00 b0 	adrp	x1, #1462272
2bd658e1c: 21 d0 3c 91 	add	x1, x1, #3892
2bd658e20: e8 07 00 f9 	str	x8, [sp, #8]
2bd658e24: f6 03 00 f9 	str	x22, [sp]
2bd658e28: 60 00 80 52 	mov	w0, #3
2bd658e2c: 41 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658e30: 60 06 40 f9 	ldr	x0, [x19, #8]
2bd658e34: 2b 88 fe 97 	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd658e38: 96 00 80 52 	mov	w22, #4
2bd658e3c: 71 ff ff 17 	b	0x2bd658c00 <__ZN7AVE_DAL5AllocEiPm+0x31c>
2bd658e40: f5 d3 04 a9 	stp	x21, x20, [sp, #72]
2bd658e44: f3 a3 03 a9 	stp	x19, x8, [sp, #56]
2bd658e48: 28 0b 00 b0 	adrp	x8, #1462272
2bd658e4c: 0a 1d 3a 91 	add	x10, x8, #3719
2bd658e50: 08 2c 80 52 	mov	w8, #352
2bd658e54: 29 0b 00 b0 	adrp	x9, #1462272
2bd658e58: 29 f9 34 91 	add	x9, x9, #3390
2bd658e5c: e8 ab 02 a9 	stp	x8, x10, [sp, #40]
2bd658e60: 28 0b 00 f0 	adrp	x8, #1470464
2bd658e64: 08 a1 25 91 	add	x8, x8, #2408
2bd658e68: e8 a7 01 a9 	stp	x8, x9, [sp, #24]
2bd658e6c: 88 04 80 52 	mov	w8, #36
2bd658e70: 21 0b 00 b0 	adrp	x1, #1462272
2bd658e74: 21 80 3a 91 	add	x1, x1, #3744
2bd658e78: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd658e7c: f6 03 00 f9 	str	x22, [sp]
2bd658e80: 60 00 80 52 	mov	w0, #3
2bd658e84: 2b 61 aa 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658e88: 96 00 80 52 	mov	w22, #4
2bd658e8c: 55 7e 80 12 	mov	w21, #-1011
2bd658e90: 5c ff ff 17 	b	0x2bd658c00 <__ZN7AVE_DAL5AllocEiPm+0x31c>
