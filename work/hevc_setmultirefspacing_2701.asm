
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6f96cc <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv>:
2bd6f96cc: 7f 23 03 d5 	hint	#27
2bd6f96d0: ff 83 03 d1 	sub	sp, sp, #224
2bd6f96d4: fc 6f 08 a9 	stp	x28, x27, [sp, #128]
2bd6f96d8: fa 67 09 a9 	stp	x26, x25, [sp, #144]
2bd6f96dc: f8 5f 0a a9 	stp	x24, x23, [sp, #160]
2bd6f96e0: f6 57 0b a9 	stp	x22, x21, [sp, #176]
2bd6f96e4: f4 4f 0c a9 	stp	x20, x19, [sp, #192]
2bd6f96e8: fd 7b 0d a9 	stp	x29, x30, [sp, #208]
2bd6f96ec: fd 43 03 91 	add	x29, sp, #208
2bd6f96f0: f6 03 03 aa 	mov	x22, x3
2bd6f96f4: f5 03 02 aa 	mov	x21, x2
2bd6f96f8: f4 03 01 aa 	mov	x20, x1
2bd6f96fc: f3 03 00 aa 	mov	x19, x0
2bd6f9700: bf c3 1a b8 	stur	wzr, [x29, #-84]
2bd6f9704: a0 02 00 b4 	cbz	x0, 0x2bd6f9758 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6f9708: 94 02 00 b4 	cbz	x20, 0x2bd6f9758 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6f970c: 75 02 00 b4 	cbz	x21, 0x2bd6f9758 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6f9710: 56 02 00 b4 	cbz	x22, 0x2bd6f9758 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x8c>
2bd6f9714: 63 d8 a7 94 	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6f9718: f7 03 00 aa 	mov	x23, x0
2bd6f971c: e0 03 16 aa 	mov	x0, x22
2bd6f9720: 58 d8 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f9724: ff 02 00 eb 	cmp	x23, x0
2bd6f9728: 41 06 00 54 	b.ne	0x2bd6f97f0 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x124>
2bd6f972c: 81 02 40 f9 	ldr	x1, [x20]
2bd6f9730: a2 53 01 d1 	sub	x2, x29, #84
2bd6f9734: 00 00 80 d2 	mov	x0, #0
2bd6f9738: 4f ec fc 97 	bl	0x2bd634874 <__Z15AVE_DW_GetInt32PKcS0_Pi>
2bd6f973c: 20 0e 00 34 	cbz	w0, 0x2bd6f9900 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x234>
2bd6f9740: a2 53 01 d1 	sub	x2, x29, #84
2bd6f9744: e0 03 16 aa 	mov	x0, x22
2bd6f9748: 61 00 80 52 	mov	w1, #3
2bd6f974c: 59 d8 a7 94 	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6f9750: 37 00 80 52 	mov	w23, #1
2bd6f9754: 6c 00 00 14 	b	0x2bd6f9904 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x238>
2bd6f9758: c0 03 80 52 	mov	w0, #30
2bd6f975c: 81 00 80 52 	mov	w1, #4
2bd6f9760: b7 05 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f9764: a0 0c 00 34 	cbz	w0, 0x2bd6f98f8 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x22c>
2bd6f9768: c0 03 80 52 	mov	w0, #30
2bd6f976c: f6 05 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f9770: f8 03 00 aa 	mov	x24, x0
2bd6f9774: a4 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9778: f7 03 00 aa 	mov	x23, x0
2bd6f977c: 80 00 80 52 	mov	w0, #4
2bd6f9780: e5 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f9784: b8 09 00 34 	cbz	w24, 0x2bd6f98b8 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x1ec>
2bd6f9788: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6f978c: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f9790: 18 05 00 f0 	adrp	x24, #667648
2bd6f9794: 18 37 3b 91 	add	x24, x24, #3789
2bd6f9798: 79 94 83 52 	mov	w25, #7331
2bd6f979c: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6f97a0: ba 05 00 f0 	adrp	x26, #749568
2bd6f97a4: 5a 53 26 91 	add	x26, x26, #2452
2bd6f97a8: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6f97ac: db 03 80 52 	mov	w27, #30
2bd6f97b0: c0 04 00 d0 	adrp	x0, #630784
2bd6f97b4: 00 e0 28 91 	add	x0, x0, #2616
2bd6f97b8: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6f97bc: 19 0f a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f97c0: 91 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f97c4: f7 03 00 aa 	mov	x23, x0
2bd6f97c8: 80 00 80 52 	mov	w0, #4
2bd6f97cc: d2 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f97d0: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6f97d4: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f97d8: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6f97dc: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6f97e0: c1 04 00 d0 	adrp	x1, #630784
2bd6f97e4: 21 94 2a 91 	add	x1, x1, #2725
2bd6f97e8: fb 07 00 f9 	str	x27, [sp, #8]
2bd6f97ec: 40 00 00 14 	b	0x2bd6f98ec <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x220>
2bd6f97f0: c0 03 80 52 	mov	w0, #30
2bd6f97f4: 81 00 80 52 	mov	w1, #4
2bd6f97f8: 91 05 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f97fc: 20 16 00 34 	cbz	w0, 0x2bd6f9ac0 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3f4>
2bd6f9800: c0 03 80 52 	mov	w0, #30
2bd6f9804: d0 05 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f9808: f9 03 00 aa 	mov	x25, x0
2bd6f980c: 7e 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9810: f7 03 00 aa 	mov	x23, x0
2bd6f9814: 80 00 80 52 	mov	w0, #4
2bd6f9818: bf 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f981c: f8 03 00 aa 	mov	x24, x0
2bd6f9820: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd6f9824: e0 03 16 aa 	mov	x0, x22
2bd6f9828: 16 d8 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f982c: 99 12 00 34 	cbz	w25, 0x2bd6f9a7c <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3b0>
2bd6f9830: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6f9834: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9838: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6f983c: 08 05 00 f0 	adrp	x8, #667648
2bd6f9840: 08 6d 3d 91 	add	x8, x8, #3931
2bd6f9844: ba 95 83 52 	mov	w26, #7341
2bd6f9848: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6f984c: bb 05 00 f0 	adrp	x27, #749568
2bd6f9850: 7b 53 26 91 	add	x27, x27, #2452
2bd6f9854: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6f9858: dc 03 80 52 	mov	w28, #30
2bd6f985c: 00 05 00 f0 	adrp	x0, #667648
2bd6f9860: 00 58 3c 91 	add	x0, x0, #3862
2bd6f9864: f7 73 00 a9 	stp	x23, x28, [sp]
2bd6f9868: ee 0e a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f986c: 66 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9870: f7 03 00 aa 	mov	x23, x0
2bd6f9874: 80 00 80 52 	mov	w0, #4
2bd6f9878: a7 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f987c: f8 03 00 aa 	mov	x24, x0
2bd6f9880: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd6f9884: e0 03 16 aa 	mov	x0, x22
2bd6f9888: fe d7 a7 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f988c: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6f9890: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9894: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd6f9898: 08 05 00 f0 	adrp	x8, #667648
2bd6f989c: 08 6d 3d 91 	add	x8, x8, #3931
2bd6f98a0: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6f98a4: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6f98a8: 01 05 00 f0 	adrp	x1, #667648
2bd6f98ac: 21 18 3e 91 	add	x1, x1, #3974
2bd6f98b0: fc 07 00 f9 	str	x28, [sp, #8]
2bd6f98b4: 80 00 00 14 	b	0x2bd6f9ab4 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3e8>
2bd6f98b8: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6f98bc: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6f98c0: 08 05 00 f0 	adrp	x8, #667648
2bd6f98c4: 08 35 3b 91 	add	x8, x8, #3789
2bd6f98c8: 69 94 83 52 	mov	w9, #7331
2bd6f98cc: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6f98d0: a8 05 00 f0 	adrp	x8, #749568
2bd6f98d4: 08 51 26 91 	add	x8, x8, #2452
2bd6f98d8: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6f98dc: c8 03 80 52 	mov	w8, #30
2bd6f98e0: c1 04 00 d0 	adrp	x1, #630784
2bd6f98e4: 21 94 2a 91 	add	x1, x1, #2725
2bd6f98e8: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f98ec: f7 03 00 f9 	str	x23, [sp]
2bd6f98f0: 60 00 80 52 	mov	w0, #3
2bd6f98f4: 8f de a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f98f8: 00 7d 80 12 	mov	w0, #-1001
2bd6f98fc: 93 00 00 14 	b	0x2bd6f9b48 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x47c>
2bd6f9900: 17 00 80 52 	mov	w23, #0
2bd6f9904: a8 c3 5a b8 	ldur	w8, [x29, #-84]
2bd6f9908: 09 05 00 51 	sub	w9, w8, #1
2bd6f990c: 3f 21 00 71 	cmp	w9, #8
2bd6f9910: 42 05 00 54 	b.hs	0x2bd6f99b8 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x2ec>
2bd6f9914: 69 4a 40 91 	add	x9, x19, #18, lsl #12
2bd6f9918: 29 81 11 91 	add	x9, x9, #1120
2bd6f991c: 28 01 00 b9 	str	w8, [x9]
2bd6f9920: 68 ea 07 b9 	str	w8, [x19, #2024]
2bd6f9924: c0 03 80 52 	mov	w0, #30
2bd6f9928: e1 00 80 52 	mov	w1, #7
2bd6f992c: 44 05 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f9930: c0 10 00 34 	cbz	w0, 0x2bd6f9b48 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x47c>
2bd6f9934: c0 03 80 52 	mov	w0, #30
2bd6f9938: 83 05 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f993c: f6 03 00 aa 	mov	x22, x0
2bd6f9940: 31 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9944: f5 03 00 aa 	mov	x21, x0
2bd6f9948: e0 00 80 52 	mov	w0, #7
2bd6f994c: 72 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f9950: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f9954: 89 02 40 f9 	ldr	x9, [x20]
2bd6f9958: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6f995c: 76 0b 00 34 	cbz	w22, 0x2bd6f9ac8 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x3fc>
2bd6f9960: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f9964: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f9968: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f996c: d6 03 80 52 	mov	w22, #30
2bd6f9970: 00 05 00 f0 	adrp	x0, #667648
2bd6f9974: 00 28 3f 91 	add	x0, x0, #4042
2bd6f9978: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd6f997c: a9 0e a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f9980: 21 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9984: f5 03 00 aa 	mov	x21, x0
2bd6f9988: e0 00 80 52 	mov	w0, #7
2bd6f998c: 62 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f9990: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f9994: 89 02 40 f9 	ldr	x9, [x20]
2bd6f9998: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6f999c: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f99a0: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f99a4: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f99a8: 01 05 00 f0 	adrp	x1, #667648
2bd6f99ac: 21 d4 3f 91 	add	x1, x1, #4085
2bd6f99b0: f6 07 00 f9 	str	x22, [sp, #8]
2bd6f99b4: 4c 00 00 14 	b	0x2bd6f9ae4 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x418>
2bd6f99b8: c0 03 80 52 	mov	w0, #30
2bd6f99bc: 81 00 80 52 	mov	w1, #4
2bd6f99c0: 1f 05 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f99c4: 00 0c 00 34 	cbz	w0, 0x2bd6f9b44 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x478>
2bd6f99c8: c0 03 80 52 	mov	w0, #30
2bd6f99cc: 5e 05 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f99d0: f8 03 00 aa 	mov	x24, x0
2bd6f99d4: 0c 05 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f99d8: f7 03 00 aa 	mov	x23, x0
2bd6f99dc: 80 00 80 52 	mov	w0, #4
2bd6f99e0: 4d 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f99e4: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f99e8: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6f99ec: 0a 01 80 52 	mov	w10, #8
2bd6f99f0: 58 08 00 34 	cbz	w24, 0x2bd6f9af8 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x42c>
2bd6f99f4: 39 00 80 52 	mov	w25, #1
2bd6f99f8: f9 2b 06 a9 	stp	x25, x10, [sp, #96]
2bd6f99fc: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6f9a00: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9a04: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6f9a08: 3a 05 00 f0 	adrp	x26, #684032
2bd6f9a0c: 5a fb 28 91 	add	x26, x26, #2622
2bd6f9a10: db 97 83 52 	mov	w27, #7358
2bd6f9a14: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6f9a18: bc 05 00 f0 	adrp	x28, #749568
2bd6f9a1c: 9c 53 26 91 	add	x28, x28, #2452
2bd6f9a20: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6f9a24: d8 03 80 52 	mov	w24, #30
2bd6f9a28: 20 05 00 90 	adrp	x0, #671744
2bd6f9a2c: 00 34 07 91 	add	x0, x0, #461
2bd6f9a30: f7 63 00 a9 	stp	x23, x24, [sp]
2bd6f9a34: 7b 0e a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f9a38: f3 04 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f9a3c: f7 03 00 aa 	mov	x23, x0
2bd6f9a40: 80 00 80 52 	mov	w0, #4
2bd6f9a44: 34 05 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f9a48: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6f9a4c: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6f9a50: 0a 01 80 52 	mov	w10, #8
2bd6f9a54: f9 2b 06 a9 	stp	x25, x10, [sp, #96]
2bd6f9a58: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6f9a5c: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9a60: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6f9a64: fb 6b 02 a9 	stp	x27, x26, [sp, #32]
2bd6f9a68: e0 73 01 a9 	stp	x0, x28, [sp, #16]
2bd6f9a6c: 21 05 00 90 	adrp	x1, #671744
2bd6f9a70: 21 c8 08 91 	add	x1, x1, #562
2bd6f9a74: f8 07 00 f9 	str	x24, [sp, #8]
2bd6f9a78: 30 00 00 14 	b	0x2bd6f9b38 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x46c>
2bd6f9a7c: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6f9a80: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9a84: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6f9a88: 08 05 00 f0 	adrp	x8, #667648
2bd6f9a8c: 08 6d 3d 91 	add	x8, x8, #3931
2bd6f9a90: a9 95 83 52 	mov	w9, #7341
2bd6f9a94: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6f9a98: a8 05 00 f0 	adrp	x8, #749568
2bd6f9a9c: 08 51 26 91 	add	x8, x8, #2452
2bd6f9aa0: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd6f9aa4: c8 03 80 52 	mov	w8, #30
2bd6f9aa8: 01 05 00 f0 	adrp	x1, #667648
2bd6f9aac: 21 18 3e 91 	add	x1, x1, #3974
2bd6f9ab0: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9ab4: f7 03 00 f9 	str	x23, [sp]
2bd6f9ab8: 60 00 80 52 	mov	w0, #3
2bd6f9abc: 1d de a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9ac0: 40 fa 80 12 	mov	w0, #-2003
2bd6f9ac4: 21 00 00 14 	b	0x2bd6f9b48 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x47c>
2bd6f9ac8: f7 2b 03 a9 	stp	x23, x10, [sp, #48]
2bd6f9acc: e8 27 02 a9 	stp	x8, x9, [sp, #32]
2bd6f9ad0: e0 4f 01 a9 	stp	x0, x19, [sp, #16]
2bd6f9ad4: c8 03 80 52 	mov	w8, #30
2bd6f9ad8: 01 05 00 f0 	adrp	x1, #667648
2bd6f9adc: 21 d4 3f 91 	add	x1, x1, #4085
2bd6f9ae0: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9ae4: f5 03 00 f9 	str	x21, [sp]
2bd6f9ae8: 60 00 80 52 	mov	w0, #3
2bd6f9aec: 11 de a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9af0: 00 00 80 52 	mov	w0, #0
2bd6f9af4: 15 00 00 14 	b	0x2bd6f9b48 <__Z39AVE_Prop_HEVC_SetMultiReferencePSpacingPvS_PK10__CFStringPKv+0x47c>
2bd6f9af8: 2b 00 80 52 	mov	w11, #1
2bd6f9afc: eb 2b 06 a9 	stp	x11, x10, [sp, #96]
2bd6f9b00: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6f9b04: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6f9b08: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6f9b0c: 28 05 00 f0 	adrp	x8, #684032
2bd6f9b10: 08 f9 28 91 	add	x8, x8, #2622
2bd6f9b14: c9 97 83 52 	mov	w9, #7358
2bd6f9b18: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6f9b1c: a8 05 00 f0 	adrp	x8, #749568
2bd6f9b20: 08 51 26 91 	add	x8, x8, #2452
2bd6f9b24: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6f9b28: c8 03 80 52 	mov	w8, #30
2bd6f9b2c: 21 05 00 90 	adrp	x1, #671744
2bd6f9b30: 21 c8 08 91 	add	x1, x1, #562
2bd6f9b34: e8 07 00 f9 	str	x8, [sp, #8]
2bd6f9b38: f7 03 00 f9 	str	x23, [sp]
2bd6f9b3c: 60 00 80 52 	mov	w0, #3
2bd6f9b40: fc dd a7 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f9b44: 60 fa 80 12 	mov	w0, #-2004
2bd6f9b48: fd 7b 4d a9 	ldp	x29, x30, [sp, #208]
2bd6f9b4c: f4 4f 4c a9 	ldp	x20, x19, [sp, #192]
2bd6f9b50: f6 57 4b a9 	ldp	x22, x21, [sp, #176]
2bd6f9b54: f8 5f 4a a9 	ldp	x24, x23, [sp, #160]
2bd6f9b58: fa 67 49 a9 	ldp	x26, x25, [sp, #144]
2bd6f9b5c: fc 6f 48 a9 	ldp	x28, x27, [sp, #128]
2bd6f9b60: ff 83 03 91 	add	sp, sp, #224
2bd6f9b64: ff 0f 5f d6 	<unknown>
