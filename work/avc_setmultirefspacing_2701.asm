
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6af220 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv>:
2bd6af220: 7f 23 03 d5 	hint	#27
2bd6af224: ff 83 03 d1 	sub	sp, sp, #224
2bd6af228: fc 6f 08 a9 	stp	x28, x27, [sp, #128]
2bd6af22c: fa 67 09 a9 	stp	x26, x25, [sp, #144]
2bd6af230: f8 5f 0a a9 	stp	x24, x23, [sp, #160]
2bd6af234: f6 57 0b a9 	stp	x22, x21, [sp, #176]
2bd6af238: f4 4f 0c a9 	stp	x20, x19, [sp, #192]
2bd6af23c: fd 7b 0d a9 	stp	x29, x30, [sp, #208]
2bd6af240: fd 43 03 91 	add	x29, sp, #208
2bd6af244: f6 03 03 aa 	mov	x22, x3
2bd6af248: f5 03 02 aa 	mov	x21, x2
2bd6af24c: f4 03 01 aa 	mov	x20, x1
2bd6af250: f3 03 00 aa 	mov	x19, x0
2bd6af254: bf c3 1a b8 	stur	wzr, [x29, #-84]
2bd6af258: a0 02 00 b4 	cbz	x0, 0x2bd6af2ac <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6af25c: 94 02 00 b4 	cbz	x20, 0x2bd6af2ac <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6af260: 75 02 00 b4 	cbz	x21, 0x2bd6af2ac <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6af264: 56 02 00 b4 	cbz	x22, 0x2bd6af2ac <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6af268: 8e 01 a9 94 	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6af26c: f7 03 00 aa 	mov	x23, x0
2bd6af270: e0 03 16 aa 	mov	x0, x22
2bd6af274: 83 01 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6af278: ff 02 00 eb 	cmp	x23, x0
2bd6af27c: 41 06 00 54 	b.ne	0x2bd6af344 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x124>
2bd6af280: 81 02 40 f9 	ldr	x1, [x20]
2bd6af284: a2 53 01 d1 	sub	x2, x29, #84
2bd6af288: 00 00 80 d2 	mov	x0, #0
2bd6af28c: 7a 15 fe 97 	bl	0x2bd634874 <__Z15AVE_DW_GetInt32PKcS0_Pi>
2bd6af290: 20 0e 00 34 	cbz	w0, 0x2bd6af454 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x234>
2bd6af294: a2 53 01 d1 	sub	x2, x29, #84
2bd6af298: e0 03 16 aa 	mov	x0, x22
2bd6af29c: 61 00 80 52 	mov	w1, #3
2bd6af2a0: 84 01 a9 94 	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6af2a4: 37 00 80 52 	mov	w23, #1
2bd6af2a8: 6c 00 00 14 	b	0x2bd6af458 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x238>
2bd6af2ac: c0 03 80 52 	mov	w0, #30
2bd6af2b0: 81 00 80 52 	mov	w1, #4
2bd6af2b4: e2 2e fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6af2b8: a0 0c 00 34 	cbz	w0, 0x2bd6af44c <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x22c>
2bd6af2bc: c0 03 80 52 	mov	w0, #30
2bd6af2c0: 21 2f fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6af2c4: f8 03 00 aa 	mov	x24, x0
2bd6af2c8: cf 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af2cc: f7 03 00 aa 	mov	x23, x0
2bd6af2d0: 80 00 80 52 	mov	w0, #4
2bd6af2d4: 10 2f fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af2d8: b8 09 00 34 	cbz	w24, 0x2bd6af40c <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x1ec>
2bd6af2dc: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6af2e0: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6af2e4: 78 07 00 b0 	adrp	x24, #970752
2bd6af2e8: 18 37 3b 91 	add	x24, x24, #3789
2bd6af2ec: f9 f5 82 52 	mov	w25, #6063
2bd6af2f0: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6af2f4: 9a 07 00 b0 	adrp	x26, #987136
2bd6af2f8: 5a 5f 28 91 	add	x26, x26, #2583
2bd6af2fc: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6af300: db 03 80 52 	mov	w27, #30
2bd6af304: 20 07 00 90 	adrp	x0, #933888
2bd6af308: 00 e0 28 91 	add	x0, x0, #2616
2bd6af30c: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6af310: 44 38 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6af314: bc 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af318: f7 03 00 aa 	mov	x23, x0
2bd6af31c: 80 00 80 52 	mov	w0, #4
2bd6af320: fd 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af324: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6af328: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6af32c: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6af330: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6af334: 21 07 00 90 	adrp	x1, #933888
2bd6af338: 21 94 2a 91 	add	x1, x1, #2725
2bd6af33c: fb 07 00 f9 	str	x27, [sp, #8]
2bd6af340: 40 00 00 14 	b	0x2bd6af440 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x220>
2bd6af344: c0 03 80 52 	mov	w0, #30
2bd6af348: 81 00 80 52 	mov	w1, #4
2bd6af34c: bc 2e fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6af350: e0 15 00 34 	cbz	w0, 0x2bd6af60c <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3ec>
2bd6af354: c0 03 80 52 	mov	w0, #30
2bd6af358: fb 2e fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6af35c: f9 03 00 aa 	mov	x25, x0
2bd6af360: a9 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af364: f7 03 00 aa 	mov	x23, x0
2bd6af368: 80 00 80 52 	mov	w0, #4
2bd6af36c: ea 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af370: f8 03 00 aa 	mov	x24, x0
2bd6af374: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd6af378: e0 03 16 aa 	mov	x0, x22
2bd6af37c: 41 01 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6af380: 59 12 00 34 	cbz	w25, 0x2bd6af5c8 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3a8>
2bd6af384: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6af388: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af38c: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6af390: 68 07 00 b0 	adrp	x8, #970752
2bd6af394: 08 6d 3d 91 	add	x8, x8, #3931
2bd6af398: 3a f7 82 52 	mov	w26, #6073
2bd6af39c: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6af3a0: 9b 07 00 b0 	adrp	x27, #987136
2bd6af3a4: 7b 5f 28 91 	add	x27, x27, #2583
2bd6af3a8: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6af3ac: dc 03 80 52 	mov	w28, #30
2bd6af3b0: 60 07 00 b0 	adrp	x0, #970752
2bd6af3b4: 00 58 3c 91 	add	x0, x0, #3862
2bd6af3b8: f7 73 00 a9 	stp	x23, x28, [sp]
2bd6af3bc: 19 38 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6af3c0: 91 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af3c4: f7 03 00 aa 	mov	x23, x0
2bd6af3c8: 80 00 80 52 	mov	w0, #4
2bd6af3cc: d2 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af3d0: f8 03 00 aa 	mov	x24, x0
2bd6af3d4: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd6af3d8: e0 03 16 aa 	mov	x0, x22
2bd6af3dc: 29 01 a9 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6af3e0: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6af3e4: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af3e8: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd6af3ec: 68 07 00 b0 	adrp	x8, #970752
2bd6af3f0: 08 6d 3d 91 	add	x8, x8, #3931
2bd6af3f4: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6af3f8: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6af3fc: 61 07 00 b0 	adrp	x1, #970752
2bd6af400: 21 18 3e 91 	add	x1, x1, #3974
2bd6af404: fc 07 00 f9 	str	x28, [sp, #8]
2bd6af408: 7e 00 00 14 	b	0x2bd6af600 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3e0>
2bd6af40c: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6af410: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6af414: 68 07 00 b0 	adrp	x8, #970752
2bd6af418: 08 35 3b 91 	add	x8, x8, #3789
2bd6af41c: e9 f5 82 52 	mov	w9, #6063
2bd6af420: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6af424: 88 07 00 b0 	adrp	x8, #987136
2bd6af428: 08 5d 28 91 	add	x8, x8, #2583
2bd6af42c: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6af430: c8 03 80 52 	mov	w8, #30
2bd6af434: 21 07 00 90 	adrp	x1, #933888
2bd6af438: 21 94 2a 91 	add	x1, x1, #2725
2bd6af43c: e8 07 00 f9 	str	x8, [sp, #8]
2bd6af440: f7 03 00 f9 	str	x23, [sp]
2bd6af444: 60 00 80 52 	mov	w0, #3
2bd6af448: ba 07 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6af44c: 00 7d 80 12 	mov	w0, #-1001
2bd6af450: 91 00 00 14 	b	0x2bd6af694 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x474>
2bd6af454: 17 00 80 52 	mov	w23, #0
2bd6af458: a8 c3 5a b8 	ldur	w8, [x29, #-84]
2bd6af45c: 09 05 00 51 	sub	w9, w8, #1
2bd6af460: 3f 21 00 71 	cmp	w9, #8
2bd6af464: 02 05 00 54 	b.hs	0x2bd6af504 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x2e4>
2bd6af468: 68 36 0f b9 	str	w8, [x19, #3892]
2bd6af46c: 68 ea 07 b9 	str	w8, [x19, #2024]
2bd6af470: c0 03 80 52 	mov	w0, #30
2bd6af474: e1 00 80 52 	mov	w1, #7
2bd6af478: 71 2e fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6af47c: c0 10 00 34 	cbz	w0, 0x2bd6af694 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x474>
2bd6af480: c0 03 80 52 	mov	w0, #30
2bd6af484: b0 2e fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6af488: f6 03 00 aa 	mov	x22, x0
2bd6af48c: 5e 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af490: f5 03 00 aa 	mov	x21, x0
2bd6af494: e0 00 80 52 	mov	w0, #7
2bd6af498: 9f 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af49c: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6af4a0: 89 02 40 f9 	ldr	x9, [x20]
2bd6af4a4: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6af4a8: 76 0b 00 34 	cbz	w22, 0x2bd6af614 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3f4>
2bd6af4ac: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6af4b0: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6af4b4: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6af4b8: d6 03 80 52 	mov	w22, #30
2bd6af4bc: 60 07 00 b0 	adrp	x0, #970752
2bd6af4c0: 00 28 3f 91 	add	x0, x0, #4042
2bd6af4c4: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd6af4c8: d6 37 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6af4cc: 4e 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af4d0: f5 03 00 aa 	mov	x21, x0
2bd6af4d4: e0 00 80 52 	mov	w0, #7
2bd6af4d8: 8f 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af4dc: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6af4e0: 89 02 40 f9 	ldr	x9, [x20]
2bd6af4e4: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6af4e8: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6af4ec: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6af4f0: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6af4f4: 61 07 00 b0 	adrp	x1, #970752
2bd6af4f8: 21 d4 3f 91 	add	x1, x1, #4085
2bd6af4fc: f6 07 00 f9 	str	x22, [sp, #8]
2bd6af500: 4c 00 00 14 	b	0x2bd6af630 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x410>
2bd6af504: c0 03 80 52 	mov	w0, #30
2bd6af508: 81 00 80 52 	mov	w1, #4
2bd6af50c: 4c 2e fd 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6af510: 00 0c 00 34 	cbz	w0, 0x2bd6af690 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x470>
2bd6af514: c0 03 80 52 	mov	w0, #30
2bd6af518: 8b 2e fd 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6af51c: f8 03 00 aa 	mov	x24, x0
2bd6af520: 39 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af524: f7 03 00 aa 	mov	x23, x0
2bd6af528: 80 00 80 52 	mov	w0, #4
2bd6af52c: 7a 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af530: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6af534: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6af538: 0a 01 80 52 	mov	w10, #8
2bd6af53c: 58 08 00 34 	cbz	w24, 0x2bd6af644 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x424>
2bd6af540: 39 00 80 52 	mov	w25, #1
2bd6af544: f9 2b 06 a9 	stp	x25, x10, [sp, #96]
2bd6af548: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6af54c: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af550: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6af554: 9a 07 00 b0 	adrp	x26, #987136
2bd6af558: 5a fb 28 91 	add	x26, x26, #2622
2bd6af55c: 5b f9 82 52 	mov	w27, #6090
2bd6af560: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6af564: 9c 07 00 b0 	adrp	x28, #987136
2bd6af568: 9c 5f 28 91 	add	x28, x28, #2583
2bd6af56c: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6af570: d8 03 80 52 	mov	w24, #30
2bd6af574: 60 07 00 d0 	adrp	x0, #974848
2bd6af578: 00 34 07 91 	add	x0, x0, #461
2bd6af57c: f7 63 00 a9 	stp	x23, x24, [sp]
2bd6af580: a8 37 a9 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6af584: 20 2e fd 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6af588: f7 03 00 aa 	mov	x23, x0
2bd6af58c: 80 00 80 52 	mov	w0, #4
2bd6af590: 61 2e fd 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6af594: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6af598: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6af59c: 0a 01 80 52 	mov	w10, #8
2bd6af5a0: f9 2b 06 a9 	stp	x25, x10, [sp, #96]
2bd6af5a4: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6af5a8: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af5ac: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6af5b0: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6af5b4: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6af5b8: 61 07 00 d0 	adrp	x1, #974848
2bd6af5bc: 21 c8 08 91 	add	x1, x1, #562
2bd6af5c0: f8 07 00 f9 	str	x24, [sp, #8]
2bd6af5c4: 30 00 00 14 	b	0x2bd6af684 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x464>
2bd6af5c8: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6af5cc: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af5d0: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6af5d4: 68 07 00 b0 	adrp	x8, #970752
2bd6af5d8: 08 6d 3d 91 	add	x8, x8, #3931
2bd6af5dc: 29 f7 82 52 	mov	w9, #6073
2bd6af5e0: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6af5e4: 88 07 00 b0 	adrp	x8, #987136
2bd6af5e8: 08 5d 28 91 	add	x8, x8, #2583
2bd6af5ec: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd6af5f0: c8 03 80 52 	mov	w8, #30
2bd6af5f4: 61 07 00 b0 	adrp	x1, #970752
2bd6af5f8: 21 18 3e 91 	add	x1, x1, #3974
2bd6af5fc: e8 07 00 f9 	str	x8, [sp, #8]
2bd6af600: f7 03 00 f9 	str	x23, [sp]
2bd6af604: 60 00 80 52 	mov	w0, #3
2bd6af608: 4a 07 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6af60c: 40 fa 80 12 	mov	w0, #-2003
2bd6af610: 21 00 00 14 	b	0x2bd6af694 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x474>
2bd6af614: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6af618: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6af61c: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6af620: c8 03 80 52 	mov	w8, #30
2bd6af624: 61 07 00 b0 	adrp	x1, #970752
2bd6af628: 21 d4 3f 91 	add	x1, x1, #4085
2bd6af62c: e8 07 00 f9 	str	x8, [sp, #8]
2bd6af630: f5 03 00 f9 	str	x21, [sp]
2bd6af634: 60 00 80 52 	mov	w0, #3
2bd6af638: 3e 07 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6af63c: 00 00 80 52 	mov	w0, #0
2bd6af640: 15 00 00 14 	b	0x2bd6af694 <__Z38AVE_Prop_AVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x474>
2bd6af644: 2b 00 80 52 	mov	w11, #1
2bd6af648: eb 2b 06 a9 	stp	x11, x10, [sp, #96]
2bd6af64c: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6af650: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6af654: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6af658: 88 07 00 b0 	adrp	x8, #987136
2bd6af65c: 08 f9 28 91 	add	x8, x8, #2622
2bd6af660: 49 f9 82 52 	mov	w9, #6090
2bd6af664: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6af668: 88 07 00 b0 	adrp	x8, #987136
2bd6af66c: 08 5d 28 91 	add	x8, x8, #2583
2bd6af670: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6af674: c8 03 80 52 	mov	w8, #30
2bd6af678: 61 07 00 d0 	adrp	x1, #974848
2bd6af67c: 21 c8 08 91 	add	x1, x1, #562
2bd6af680: e8 07 00 f9 	str	x8, [sp, #8]
2bd6af684: f7 03 00 f9 	str	x23, [sp]
2bd6af688: 60 00 80 52 	mov	w0, #3
2bd6af68c: 29 07 a9 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6af690: 60 fa 80 12 	mov	w0, #-2004
2bd6af694: fd 7b 4d a9 	ldp	x29, x30, [sp, #208]
2bd6af698: f4 4f 4c a9 	ldp	x20, x19, [sp, #192]
2bd6af69c: f6 57 4b a9 	ldp	x22, x21, [sp, #176]
2bd6af6a0: f8 5f 4a a9 	ldp	x24, x23, [sp, #160]
2bd6af6a4: fa 67 49 a9 	ldp	x26, x25, [sp, #144]
2bd6af6a8: fc 6f 48 a9 	ldp	x28, x27, [sp, #128]
2bd6af6ac: ff 83 03 91 	add	sp, sp, #224
2bd6af6b0: ff 0f 5f d6 	<unknown>
