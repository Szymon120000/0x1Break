
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6f9124 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv>:
2bd6f9124: 7f 23 03 d5 	hint	#27
2bd6f9128: ff 43 03 d1 	sub	sp, sp, #208
2bd6f912c: fc 6f 07 a9 	stp	x28, x27, [sp, #112]
2bd6f9130: fa 67 08 a9 	stp	x26, x25, [sp, #128]
2bd6f9134: f8 5f 09 a9 	stp	x24, x23, [sp, #144]
2bd6f9138: f6 57 0a a9 	stp	x22, x21, [sp, #160]
2bd6f913c: f4 4f 0b a9 	stp	x20, x19, [sp, #176]
2bd6f9140: fd 7b 0c a9 	stp	x29, x30, [sp, #192]
2bd6f9144: fd 03 03 91 	add	x29, sp, #192
2bd6f9148: f5 03 03 aa 	mov	x21, x3
2bd6f914c: f6 03 02 aa 	mov	x22, x2
2bd6f9150: f4 03 01 aa 	mov	x20, x1
2bd6f9154: f3 03 00 aa 	mov	x19, x0
2bd6f9158: bf f3 1a 38 	sturb	wzr, [x29, #-81]
2bd6f915c: c0 02 00 b4 	cbz	x0, 0x2bd6f91b4 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6f9160: b4 02 00 b4 	cbz	x20, 0x2bd6f91b4 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6f9164: 96 02 00 b4 	cbz	x22, 0x2bd6f91b4 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6f9168: 75 02 00 b4 	cbz	x21, 0x2bd6f91b4 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x90>
2bd6f916c: c1 d9 a7 94 	bl	0x2c00ef870 <_vsnprintf+0x2c00ef870>
2bd6f9170: f7 03 00 aa 	mov	x23, x0
2bd6f9174: e0 03 15 aa 	mov	x0, x21
2bd6f9178: c2 d9 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f917c: ff 02 00 eb 	cmp	x23, x0
2bd6f9180: 61 06 00 54 	b.ne	0x2bd6f924c <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x128>
2bd6f9184: 81 02 40 f9 	ldr	x1, [x20]
2bd6f9188: a2 47 01 d1 	sub	x2, x29, #81
2bd6f918c: 00 00 80 d2 	mov	x0, #0
2bd6f9190: 41 0c fd 97 	bl	0x2bd63c294 <__Z14AVE_DW_GetBoolPKcS0_Pb>
2bd6f9194: 40 0e 00 34 	cbz	w0, 0x2bd6f935c <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x238>
2bd6f9198: e0 03 15 aa 	mov	x0, x21
2bd6f919c: d1 d8 a7 94 	bl	0x2c00ef4e0 <_vsnprintf+0x2c00ef4e0>
2bd6f91a0: 1f 00 00 71 	cmp	w0, #0
2bd6f91a4: e8 07 9f 1a 	cset	w8, ne
2bd6f91a8: a8 f3 1a 38 	sturb	w8, [x29, #-81]
2bd6f91ac: 37 00 80 52 	mov	w23, #1
2bd6f91b0: 6d 00 00 14 	b	0x2bd6f9364 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x240>
2bd6f91b4: c0 03 80 52 	mov	w0, #30
2bd6f91b8: 81 00 80 52 	mov	w1, #4
2bd6f91bc: 20 07 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f91c0: a0 0c 00 34 	cbz	w0, 0x2bd6f9354 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x230>
2bd6f91c4: c0 03 80 52 	mov	w0, #30
2bd6f91c8: 5f 07 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f91cc: f8 03 00 aa 	mov	x24, x0
2bd6f91d0: 0d 07 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f91d4: f7 03 00 aa 	mov	x23, x0
2bd6f91d8: 80 00 80 52 	mov	w0, #4
2bd6f91dc: 4e 07 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f91e0: b8 09 00 34 	cbz	w24, 0x2bd6f9314 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x1f0>
2bd6f91e4: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6f91e8: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f91ec: 18 05 00 f0 	adrp	x24, #667648
2bd6f91f0: 18 37 3b 91 	add	x24, x24, #3789
2bd6f91f4: d9 88 83 52 	mov	w25, #7238
2bd6f91f8: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6f91fc: ba 05 00 f0 	adrp	x26, #749568
2bd6f9200: 5a 1b 25 91 	add	x26, x26, #2374
2bd6f9204: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6f9208: db 03 80 52 	mov	w27, #30
2bd6f920c: c0 04 00 d0 	adrp	x0, #630784
2bd6f9210: 00 e0 28 91 	add	x0, x0, #2616
2bd6f9214: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6f9218: 82 10 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f921c: fa 06 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9220: f7 03 00 aa 	mov	x23, x0
2bd6f9224: 80 00 80 52 	mov	w0, #4
2bd6f9228: 3b 07 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f922c: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6f9230: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f9234: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6f9238: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6f923c: c1 04 00 d0 	adrp	x1, #630784
2bd6f9240: 21 94 2a 91 	add	x1, x1, #2725
2bd6f9244: fb 07 00 f9 	str	x27, [sp, #8]
2bd6f9248: 40 00 00 14 	b	0x2bd6f9348 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x224>
2bd6f924c: c0 03 80 52 	mov	w0, #30
2bd6f9250: 81 00 80 52 	mov	w1, #4
2bd6f9254: fa 06 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f9258: c0 0f 00 34 	cbz	w0, 0x2bd6f9450 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x32c>
2bd6f925c: c0 03 80 52 	mov	w0, #30
2bd6f9260: 39 07 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f9264: f9 03 00 aa 	mov	x25, x0
2bd6f9268: e7 06 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f926c: f7 03 00 aa 	mov	x23, x0
2bd6f9270: 80 00 80 52 	mov	w0, #4
2bd6f9274: 28 07 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f9278: f8 03 00 aa 	mov	x24, x0
2bd6f927c: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd6f9280: e0 03 15 aa 	mov	x0, x21
2bd6f9284: 7f d9 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f9288: 39 0c 00 34 	cbz	w25, 0x2bd6f940c <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x2e8>
2bd6f928c: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6f9290: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6f9294: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6f9298: 28 05 00 90 	adrp	x8, #671744
2bd6f929c: 08 09 0b 91 	add	x8, x8, #706
2bd6f92a0: 1a 8a 83 52 	mov	w26, #7248
2bd6f92a4: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6f92a8: bb 05 00 f0 	adrp	x27, #749568
2bd6f92ac: 7b 1b 25 91 	add	x27, x27, #2374
2bd6f92b0: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6f92b4: dc 03 80 52 	mov	w28, #30
2bd6f92b8: 00 05 00 f0 	adrp	x0, #667648
2bd6f92bc: 00 58 3c 91 	add	x0, x0, #3862
2bd6f92c0: f7 73 00 a9 	stp	x23, x28, [sp]
2bd6f92c4: 57 10 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f92c8: cf 06 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f92cc: f7 03 00 aa 	mov	x23, x0
2bd6f92d0: 80 00 80 52 	mov	w0, #4
2bd6f92d4: 10 07 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f92d8: f8 03 00 aa 	mov	x24, x0
2bd6f92dc: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd6f92e0: e0 03 15 aa 	mov	x0, x21
2bd6f92e4: 67 d9 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f92e8: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6f92ec: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6f92f0: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd6f92f4: 28 05 00 90 	adrp	x8, #671744
2bd6f92f8: 08 09 0b 91 	add	x8, x8, #706
2bd6f92fc: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6f9300: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6f9304: 01 05 00 f0 	adrp	x1, #667648
2bd6f9308: 21 18 3e 91 	add	x1, x1, #3974
2bd6f930c: fc 07 00 f9 	str	x28, [sp, #8]
2bd6f9310: 4d 00 00 14 	b	0x2bd6f9444 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x320>
2bd6f9314: f6 57 04 a9 	stp	x22, x21, [sp, #64]
2bd6f9318: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f931c: 08 05 00 f0 	adrp	x8, #667648
2bd6f9320: 08 35 3b 91 	add	x8, x8, #3789
2bd6f9324: c9 88 83 52 	mov	w9, #7238
2bd6f9328: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6f932c: a8 05 00 f0 	adrp	x8, #749568
2bd6f9330: 08 19 25 91 	add	x8, x8, #2374
2bd6f9334: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6f9338: c8 03 80 52 	mov	w8, #30
2bd6f933c: c1 04 00 d0 	adrp	x1, #630784
2bd6f9340: 21 94 2a 91 	add	x1, x1, #2725
2bd6f9344: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9348: f7 03 00 f9 	str	x23, [sp]
2bd6f934c: 60 00 80 52 	mov	w0, #3
2bd6f9350: f8 df a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9354: 00 7d 80 12 	mov	w0, #-1001
2bd6f9358: 4b 00 00 14 	b	0x2bd6f9484 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x360>
2bd6f935c: 17 00 80 52 	mov	w23, #0
2bd6f9360: a8 f3 5a 38 	ldurb	w8, [x29, #-81]
2bd6f9364: 69 4a 40 91 	add	x9, x19, #18, lsl #12
2bd6f9368: 29 71 11 91 	add	x9, x9, #1116
2bd6f936c: 28 01 00 b9 	str	w8, [x9]
2bd6f9370: 48 00 80 52 	mov	w8, #2
2bd6f9374: 68 d6 07 b9 	str	w8, [x19, #2004]
2bd6f9378: c0 03 80 52 	mov	w0, #30
2bd6f937c: e1 00 80 52 	mov	w1, #7
2bd6f9380: af 06 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f9384: 00 08 00 34 	cbz	w0, 0x2bd6f9484 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x360>
2bd6f9388: c0 03 80 52 	mov	w0, #30
2bd6f938c: ee 06 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f9390: f6 03 00 aa 	mov	x22, x0
2bd6f9394: 9c 06 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9398: f5 03 00 aa 	mov	x21, x0
2bd6f939c: e0 00 80 52 	mov	w0, #7
2bd6f93a0: dd 06 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f93a4: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f93a8: 89 02 40 f9 	ldr	x9, [x20]
2bd6f93ac: aa f3 5a 38 	ldurb	w10, [x29, #-81]
2bd6f93b0: 56 05 00 34 	cbz	w22, 0x2bd6f9458 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x334>
2bd6f93b4: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f93b8: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f93bc: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f93c0: d6 03 80 52 	mov	w22, #30
2bd6f93c4: 00 05 00 f0 	adrp	x0, #667648
2bd6f93c8: 00 28 3f 91 	add	x0, x0, #4042
2bd6f93cc: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd6f93d0: 14 10 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f93d4: 8c 06 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f93d8: f5 03 00 aa 	mov	x21, x0
2bd6f93dc: e0 00 80 52 	mov	w0, #7
2bd6f93e0: cd 06 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f93e4: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f93e8: 89 02 40 f9 	ldr	x9, [x20]
2bd6f93ec: aa f3 5a 38 	ldurb	w10, [x29, #-81]
2bd6f93f0: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f93f4: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f93f8: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f93fc: 01 05 00 f0 	adrp	x1, #667648
2bd6f9400: 21 d4 3f 91 	add	x1, x1, #4085
2bd6f9404: f6 07 00 f9 	str	x22, [sp, #8]
2bd6f9408: 1b 00 00 14 	b	0x2bd6f9474 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x350>
2bd6f940c: f5 03 05 a9 	stp	x21, x0, [sp, #80]
2bd6f9410: f4 5b 04 a9 	stp	x20, x22, [sp, #64]
2bd6f9414: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6f9418: 28 05 00 90 	adrp	x8, #671744
2bd6f941c: 08 09 0b 91 	add	x8, x8, #706
2bd6f9420: 09 8a 83 52 	mov	w9, #7248
2bd6f9424: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6f9428: a8 05 00 f0 	adrp	x8, #749568
2bd6f942c: 08 19 25 91 	add	x8, x8, #2374
2bd6f9430: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd6f9434: c8 03 80 52 	mov	w8, #30
2bd6f9438: 01 05 00 f0 	adrp	x1, #667648
2bd6f943c: 21 18 3e 91 	add	x1, x1, #3974
2bd6f9440: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9444: f7 03 00 f9 	str	x23, [sp]
2bd6f9448: 60 00 80 52 	mov	w0, #3
2bd6f944c: b9 df a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9450: 40 fa 80 12 	mov	w0, #-2003
2bd6f9454: 0c 00 00 14 	b	0x2bd6f9484 <__Z38AVE_Prop_HEVC_SetEnableMultiReferencePPvS_PK10__CFStringPKv+0x360>
2bd6f9458: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f945c: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f9460: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f9464: c8 03 80 52 	mov	w8, #30
2bd6f9468: 01 05 00 f0 	adrp	x1, #667648
2bd6f946c: 21 d4 3f 91 	add	x1, x1, #4085
2bd6f9470: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9474: f5 03 00 f9 	str	x21, [sp]
2bd6f9478: 60 00 80 52 	mov	w0, #3
2bd6f947c: ad df a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9480: 00 00 80 52 	mov	w0, #0
2bd6f9484: fd 7b 4c a9 	ldp	x29, x30, [sp, #192]
2bd6f9488: f4 4f 4b a9 	ldp	x20, x19, [sp, #176]
2bd6f948c: f6 57 4a a9 	ldp	x22, x21, [sp, #160]
2bd6f9490: f8 5f 49 a9 	ldp	x24, x23, [sp, #144]
2bd6f9494: fa 67 48 a9 	ldp	x26, x25, [sp, #128]
2bd6f9498: fc 6f 47 a9 	ldp	x28, x27, [sp, #112]
2bd6f949c: ff 43 03 91 	add	sp, sp, #208
2bd6f94a0: ff 0f 5f d6 	<unknown>
