fffffff0270cc164: d503237f     	pacibsp
fffffff0270cc168: a9bb6ffc     	stp	x28, x27, [sp, #-0x50]!
fffffff0270cc16c: a9015ff8     	stp	x24, x23, [sp, #0x10]
fffffff0270cc170: a90257f6     	stp	x22, x21, [sp, #0x20]
fffffff0270cc174: a9034ff4     	stp	x20, x19, [sp, #0x30]
fffffff0270cc178: a9047bfd     	stp	x29, x30, [sp, #0x40]
fffffff0270cc17c: 910103fd     	add	x29, sp, #0x40
fffffff0270cc180: d10a03ff     	sub	sp, sp, #0x280
fffffff0270cc184: 6f07e7e0     	movi.2d	v0, #0xffffffffffffffff
fffffff0270cc188: 3c9603a0     	stur	q0, [x29, #-0xa0]
fffffff0270cc18c: f85603a9     	ldur	x9, [x29, #-0xa0]
fffffff0270cc190: 90fffe28     	adrp	x8, 0xfffffff027090000
fffffff0270cc194: 91244108     	add	x8, x8, #0x910
fffffff0270cc198: 79000109     	strh	w9, [x8]
fffffff0270cc19c: f85683aa     	ldur	x10, [x29, #-0x98]
fffffff0270cc1a0: aa0803eb     	mov	x11, x8
fffffff0270cc1a4: 78008d6a     	strh	w10, [x11, #0x8]!
fffffff0270cc1a8: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc1ac: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc1b0: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc1b4: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc1b8: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc1bc: 7900150a     	strh	w10, [x8, #0xa]
fffffff0270cc1c0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc1c4: 79000d0a     	strh	w10, [x8, #0x6]
fffffff0270cc1c8: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc1cc: 7900090a     	strh	w10, [x8, #0x4]
fffffff0270cc1d0: d350fd29     	lsr	x9, x9, #16
fffffff0270cc1d4: 79000509     	strh	w9, [x8, #0x2]
fffffff0270cc1d8: 3c9503a0     	stur	q0, [x29, #-0xb0]
fffffff0270cc1dc: f85583a9     	ldur	x9, [x29, #-0xa8]
fffffff0270cc1e0: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc1e4: 7900350a     	strh	w10, [x8, #0x1a]
fffffff0270cc1e8: f85503aa     	ldur	x10, [x29, #-0xb0]
fffffff0270cc1ec: aa0803eb     	mov	x11, x8
fffffff0270cc1f0: 78010d6a     	strh	w10, [x11, #0x10]!
fffffff0270cc1f4: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc1f8: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc1fc: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc200: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc204: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc208: 7900250a     	strh	w10, [x8, #0x12]
fffffff0270cc20c: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc210: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc214: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc218: d360fd29     	lsr	x9, x9, #32
fffffff0270cc21c: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc220: 3c9403a0     	stur	q0, [x29, #-0xc0]
fffffff0270cc224: f85483a9     	ldur	x9, [x29, #-0xb8]
fffffff0270cc228: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc22c: 7900550a     	strh	w10, [x8, #0x2a]
fffffff0270cc230: f85403aa     	ldur	x10, [x29, #-0xc0]
fffffff0270cc234: aa0803eb     	mov	x11, x8
fffffff0270cc238: 78020d6a     	strh	w10, [x11, #0x20]!
fffffff0270cc23c: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc240: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc244: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc248: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc24c: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc250: 7900450a     	strh	w10, [x8, #0x22]
fffffff0270cc254: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc258: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc25c: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc260: d360fd29     	lsr	x9, x9, #32
fffffff0270cc264: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc268: 3c9303a0     	stur	q0, [x29, #-0xd0]
fffffff0270cc26c: f85383a9     	ldur	x9, [x29, #-0xc8]
fffffff0270cc270: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc274: 7900750a     	strh	w10, [x8, #0x3a]
fffffff0270cc278: f85303aa     	ldur	x10, [x29, #-0xd0]
fffffff0270cc27c: aa0803eb     	mov	x11, x8
fffffff0270cc280: 78030d6a     	strh	w10, [x11, #0x30]!
fffffff0270cc284: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc288: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc28c: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc290: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc294: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc298: 7900650a     	strh	w10, [x8, #0x32]
fffffff0270cc29c: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc2a0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc2a4: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc2a8: d360fd29     	lsr	x9, x9, #32
fffffff0270cc2ac: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc2b0: 3c9203a0     	stur	q0, [x29, #-0xe0]
fffffff0270cc2b4: f85283a9     	ldur	x9, [x29, #-0xd8]
fffffff0270cc2b8: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc2bc: 7900950a     	strh	w10, [x8, #0x4a]
fffffff0270cc2c0: f85203aa     	ldur	x10, [x29, #-0xe0]
fffffff0270cc2c4: aa0803eb     	mov	x11, x8
fffffff0270cc2c8: 78040d6a     	strh	w10, [x11, #0x40]!
fffffff0270cc2cc: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc2d0: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc2d4: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc2d8: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc2dc: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc2e0: 7900850a     	strh	w10, [x8, #0x42]
fffffff0270cc2e4: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc2e8: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc2ec: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc2f0: d360fd29     	lsr	x9, x9, #32
fffffff0270cc2f4: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc2f8: 3c9103a0     	stur	q0, [x29, #-0xf0]
fffffff0270cc2fc: f85183a9     	ldur	x9, [x29, #-0xe8]
fffffff0270cc300: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc304: 7900b50a     	strh	w10, [x8, #0x5a]
fffffff0270cc308: f85103aa     	ldur	x10, [x29, #-0xf0]
fffffff0270cc30c: aa0803eb     	mov	x11, x8
fffffff0270cc310: 78050d6a     	strh	w10, [x11, #0x50]!
fffffff0270cc314: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc318: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc31c: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc320: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc324: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc328: 7900a50a     	strh	w10, [x8, #0x52]
fffffff0270cc32c: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc330: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc334: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc338: d360fd29     	lsr	x9, x9, #32
fffffff0270cc33c: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc340: 3c9003a0     	stur	q0, [x29, #-0x100]
fffffff0270cc344: f85083a9     	ldur	x9, [x29, #-0xf8]
fffffff0270cc348: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc34c: 7900d50a     	strh	w10, [x8, #0x6a]
fffffff0270cc350: f85003aa     	ldur	x10, [x29, #-0x100]
fffffff0270cc354: aa0803eb     	mov	x11, x8
fffffff0270cc358: 78060d6a     	strh	w10, [x11, #0x60]!
fffffff0270cc35c: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc360: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc364: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc368: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc36c: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc370: 7900c50a     	strh	w10, [x8, #0x62]
fffffff0270cc374: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc378: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc37c: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc380: d360fd29     	lsr	x9, x9, #32
fffffff0270cc384: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc388: 3d806fe0     	str	q0, [sp, #0x1b0]
fffffff0270cc38c: f940dfe9     	ldr	x9, [sp, #0x1b8]
fffffff0270cc390: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc394: 7900f50a     	strh	w10, [x8, #0x7a]
fffffff0270cc398: f940dbea     	ldr	x10, [sp, #0x1b0]
fffffff0270cc39c: aa0803eb     	mov	x11, x8
fffffff0270cc3a0: 78070d6a     	strh	w10, [x11, #0x70]!
fffffff0270cc3a4: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc3a8: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc3ac: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc3b0: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc3b4: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc3b8: 7900e50a     	strh	w10, [x8, #0x72]
fffffff0270cc3bc: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc3c0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc3c4: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc3c8: d360fd29     	lsr	x9, x9, #32
fffffff0270cc3cc: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc3d0: 3d806be0     	str	q0, [sp, #0x1a0]
fffffff0270cc3d4: f940d7e9     	ldr	x9, [sp, #0x1a8]
fffffff0270cc3d8: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc3dc: 7901150a     	strh	w10, [x8, #0x8a]
fffffff0270cc3e0: f940d3ea     	ldr	x10, [sp, #0x1a0]
fffffff0270cc3e4: aa0803eb     	mov	x11, x8
fffffff0270cc3e8: 78080d6a     	strh	w10, [x11, #0x80]!
fffffff0270cc3ec: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc3f0: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc3f4: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc3f8: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc3fc: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc400: 7901050a     	strh	w10, [x8, #0x82]
fffffff0270cc404: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc408: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc40c: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc410: d360fd29     	lsr	x9, x9, #32
fffffff0270cc414: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc418: 3d8067e0     	str	q0, [sp, #0x190]
fffffff0270cc41c: f940cfe9     	ldr	x9, [sp, #0x198]
fffffff0270cc420: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc424: 7901350a     	strh	w10, [x8, #0x9a]
fffffff0270cc428: f940cbea     	ldr	x10, [sp, #0x190]
fffffff0270cc42c: aa0803eb     	mov	x11, x8
fffffff0270cc430: 78090d6a     	strh	w10, [x11, #0x90]!
fffffff0270cc434: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc438: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc43c: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc440: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc444: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc448: 7901250a     	strh	w10, [x8, #0x92]
fffffff0270cc44c: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc450: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc454: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc458: d360fd29     	lsr	x9, x9, #32
fffffff0270cc45c: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc460: 3d8063e0     	str	q0, [sp, #0x180]
fffffff0270cc464: f940c7e9     	ldr	x9, [sp, #0x188]
fffffff0270cc468: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc46c: 7901550a     	strh	w10, [x8, #0xaa]
fffffff0270cc470: f940c3ea     	ldr	x10, [sp, #0x180]
fffffff0270cc474: aa0803eb     	mov	x11, x8
fffffff0270cc478: 780a0d6a     	strh	w10, [x11, #0xa0]!
fffffff0270cc47c: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc480: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc484: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc488: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc48c: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc490: 7901450a     	strh	w10, [x8, #0xa2]
fffffff0270cc494: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc498: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc49c: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc4a0: d360fd29     	lsr	x9, x9, #32
fffffff0270cc4a4: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc4a8: 3d805fe0     	str	q0, [sp, #0x170]
fffffff0270cc4ac: f940bfe9     	ldr	x9, [sp, #0x178]
fffffff0270cc4b0: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc4b4: 7901750a     	strh	w10, [x8, #0xba]
fffffff0270cc4b8: f940bbea     	ldr	x10, [sp, #0x170]
fffffff0270cc4bc: aa0803eb     	mov	x11, x8
fffffff0270cc4c0: 780b0d6a     	strh	w10, [x11, #0xb0]!
fffffff0270cc4c4: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc4c8: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc4cc: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc4d0: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc4d4: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc4d8: 7901650a     	strh	w10, [x8, #0xb2]
fffffff0270cc4dc: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc4e0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc4e4: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc4e8: d360fd29     	lsr	x9, x9, #32
fffffff0270cc4ec: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc4f0: 3d805be0     	str	q0, [sp, #0x160]
fffffff0270cc4f4: f940b7e9     	ldr	x9, [sp, #0x168]
fffffff0270cc4f8: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc4fc: 7901950a     	strh	w10, [x8, #0xca]
fffffff0270cc500: f940b3ea     	ldr	x10, [sp, #0x160]
fffffff0270cc504: aa0803eb     	mov	x11, x8
fffffff0270cc508: 780c0d6a     	strh	w10, [x11, #0xc0]!
fffffff0270cc50c: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc510: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc514: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc518: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc51c: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc520: 7901850a     	strh	w10, [x8, #0xc2]
fffffff0270cc524: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc528: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc52c: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc530: d360fd29     	lsr	x9, x9, #32
fffffff0270cc534: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc538: 3d8057e0     	str	q0, [sp, #0x150]
fffffff0270cc53c: f940afe9     	ldr	x9, [sp, #0x158]
fffffff0270cc540: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc544: 7901b50a     	strh	w10, [x8, #0xda]
fffffff0270cc548: f940abea     	ldr	x10, [sp, #0x150]
fffffff0270cc54c: aa0803eb     	mov	x11, x8
fffffff0270cc550: 780d0d6a     	strh	w10, [x11, #0xd0]!
fffffff0270cc554: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc558: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc55c: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc560: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc564: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc568: 7901a50a     	strh	w10, [x8, #0xd2]
fffffff0270cc56c: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc570: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc574: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc578: d360fd29     	lsr	x9, x9, #32
fffffff0270cc57c: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc580: 3d8053e0     	str	q0, [sp, #0x140]
fffffff0270cc584: f940a7e9     	ldr	x9, [sp, #0x148]
fffffff0270cc588: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc58c: 7901d50a     	strh	w10, [x8, #0xea]
fffffff0270cc590: f940a3ea     	ldr	x10, [sp, #0x140]
fffffff0270cc594: aa0803eb     	mov	x11, x8
fffffff0270cc598: 780e0d6a     	strh	w10, [x11, #0xe0]!
fffffff0270cc59c: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc5a0: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc5a4: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc5a8: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc5ac: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc5b0: 7901c50a     	strh	w10, [x8, #0xe2]
fffffff0270cc5b4: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc5b8: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc5bc: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc5c0: d360fd29     	lsr	x9, x9, #32
fffffff0270cc5c4: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc5c8: 3d804fe0     	str	q0, [sp, #0x130]
fffffff0270cc5cc: f9409fe9     	ldr	x9, [sp, #0x138]
fffffff0270cc5d0: d350fd2a     	lsr	x10, x9, #16
fffffff0270cc5d4: 7901f50a     	strh	w10, [x8, #0xfa]
fffffff0270cc5d8: f9409bea     	ldr	x10, [sp, #0x130]
fffffff0270cc5dc: aa0803eb     	mov	x11, x8
fffffff0270cc5e0: 780f0d6a     	strh	w10, [x11, #0xf0]!
fffffff0270cc5e4: d370fd4c     	lsr	x12, x10, #48
fffffff0270cc5e8: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cc5ec: d360fd4c     	lsr	x12, x10, #32
fffffff0270cc5f0: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cc5f4: d350fd4a     	lsr	x10, x10, #16
fffffff0270cc5f8: 7901e50a     	strh	w10, [x8, #0xf2]
fffffff0270cc5fc: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cc600: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc604: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cc608: d360fd29     	lsr	x9, x9, #32
fffffff0270cc60c: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cc610: 3d804be0     	str	q0, [sp, #0x120]
fffffff0270cc614: f94093e9     	ldr	x9, [sp, #0x120]
fffffff0270cc618: 79020109     	strh	w9, [x8, #0x100]
fffffff0270cc61c: 9104010a     	add	x10, x8, #0x100
fffffff0270cc620: f94097eb     	ldr	x11, [sp, #0x128]
fffffff0270cc624: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc628: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc62c: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc630: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc634: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc638: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc63c: 7902150a     	strh	w10, [x8, #0x10a]
fffffff0270cc640: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc644: 79020d0a     	strh	w10, [x8, #0x106]
fffffff0270cc648: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc64c: 7902090a     	strh	w10, [x8, #0x104]
fffffff0270cc650: d350fd29     	lsr	x9, x9, #16
fffffff0270cc654: 79020509     	strh	w9, [x8, #0x102]
fffffff0270cc658: 3d8047e0     	str	q0, [sp, #0x110]
fffffff0270cc65c: f9408be9     	ldr	x9, [sp, #0x110]
fffffff0270cc660: 79022109     	strh	w9, [x8, #0x110]
fffffff0270cc664: 9104410a     	add	x10, x8, #0x110
fffffff0270cc668: f9408feb     	ldr	x11, [sp, #0x118]
fffffff0270cc66c: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc670: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc674: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc678: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc67c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc680: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc684: 7902350a     	strh	w10, [x8, #0x11a]
fffffff0270cc688: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc68c: 79022d0a     	strh	w10, [x8, #0x116]
fffffff0270cc690: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc694: 7902290a     	strh	w10, [x8, #0x114]
fffffff0270cc698: d350fd29     	lsr	x9, x9, #16
fffffff0270cc69c: 79022509     	strh	w9, [x8, #0x112]
fffffff0270cc6a0: 3d8043e0     	str	q0, [sp, #0x100]
fffffff0270cc6a4: f94083e9     	ldr	x9, [sp, #0x100]
fffffff0270cc6a8: 79024109     	strh	w9, [x8, #0x120]
fffffff0270cc6ac: 9104810a     	add	x10, x8, #0x120
fffffff0270cc6b0: f94087eb     	ldr	x11, [sp, #0x108]
fffffff0270cc6b4: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc6b8: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc6bc: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc6c0: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc6c4: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc6c8: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc6cc: 7902550a     	strh	w10, [x8, #0x12a]
fffffff0270cc6d0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc6d4: 79024d0a     	strh	w10, [x8, #0x126]
fffffff0270cc6d8: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc6dc: 7902490a     	strh	w10, [x8, #0x124]
fffffff0270cc6e0: d350fd29     	lsr	x9, x9, #16
fffffff0270cc6e4: 79024509     	strh	w9, [x8, #0x122]
fffffff0270cc6e8: 3d803fe0     	str	q0, [sp, #0xf0]
fffffff0270cc6ec: f9407be9     	ldr	x9, [sp, #0xf0]
fffffff0270cc6f0: 79026109     	strh	w9, [x8, #0x130]
fffffff0270cc6f4: 9104c10a     	add	x10, x8, #0x130
fffffff0270cc6f8: f9407feb     	ldr	x11, [sp, #0xf8]
fffffff0270cc6fc: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc700: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc704: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc708: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc70c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc710: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc714: 7902750a     	strh	w10, [x8, #0x13a]
fffffff0270cc718: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc71c: 79026d0a     	strh	w10, [x8, #0x136]
fffffff0270cc720: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc724: 7902690a     	strh	w10, [x8, #0x134]
fffffff0270cc728: d350fd29     	lsr	x9, x9, #16
fffffff0270cc72c: 79026509     	strh	w9, [x8, #0x132]
fffffff0270cc730: 3d803be0     	str	q0, [sp, #0xe0]
fffffff0270cc734: f94073e9     	ldr	x9, [sp, #0xe0]
fffffff0270cc738: 79028109     	strh	w9, [x8, #0x140]
fffffff0270cc73c: 9105010a     	add	x10, x8, #0x140
fffffff0270cc740: f94077eb     	ldr	x11, [sp, #0xe8]
fffffff0270cc744: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc748: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc74c: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc750: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc754: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc758: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc75c: 7902950a     	strh	w10, [x8, #0x14a]
fffffff0270cc760: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc764: 79028d0a     	strh	w10, [x8, #0x146]
fffffff0270cc768: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc76c: 7902890a     	strh	w10, [x8, #0x144]
fffffff0270cc770: d350fd29     	lsr	x9, x9, #16
fffffff0270cc774: 79028509     	strh	w9, [x8, #0x142]
fffffff0270cc778: 3d8037e0     	str	q0, [sp, #0xd0]
fffffff0270cc77c: f9406be9     	ldr	x9, [sp, #0xd0]
fffffff0270cc780: 7902a109     	strh	w9, [x8, #0x150]
fffffff0270cc784: 9105410a     	add	x10, x8, #0x150
fffffff0270cc788: f9406feb     	ldr	x11, [sp, #0xd8]
fffffff0270cc78c: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc790: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc794: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc798: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc79c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc7a0: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc7a4: 7902b50a     	strh	w10, [x8, #0x15a]
fffffff0270cc7a8: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc7ac: 7902ad0a     	strh	w10, [x8, #0x156]
fffffff0270cc7b0: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc7b4: 7902a90a     	strh	w10, [x8, #0x154]
fffffff0270cc7b8: d350fd29     	lsr	x9, x9, #16
fffffff0270cc7bc: 7902a509     	strh	w9, [x8, #0x152]
fffffff0270cc7c0: 3d8033e0     	str	q0, [sp, #0xc0]
fffffff0270cc7c4: f94063e9     	ldr	x9, [sp, #0xc0]
fffffff0270cc7c8: 7902c109     	strh	w9, [x8, #0x160]
fffffff0270cc7cc: 9105810a     	add	x10, x8, #0x160
fffffff0270cc7d0: f94067eb     	ldr	x11, [sp, #0xc8]
fffffff0270cc7d4: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc7d8: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc7dc: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc7e0: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc7e4: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc7e8: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc7ec: 7902d50a     	strh	w10, [x8, #0x16a]
fffffff0270cc7f0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc7f4: 7902cd0a     	strh	w10, [x8, #0x166]
fffffff0270cc7f8: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc7fc: 7902c90a     	strh	w10, [x8, #0x164]
fffffff0270cc800: d350fd29     	lsr	x9, x9, #16
fffffff0270cc804: 7902c509     	strh	w9, [x8, #0x162]
fffffff0270cc808: 3d802fe0     	str	q0, [sp, #0xb0]
fffffff0270cc80c: f9405be9     	ldr	x9, [sp, #0xb0]
fffffff0270cc810: 7902e109     	strh	w9, [x8, #0x170]
fffffff0270cc814: 9105c10a     	add	x10, x8, #0x170
fffffff0270cc818: f9405feb     	ldr	x11, [sp, #0xb8]
fffffff0270cc81c: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc820: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc824: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc828: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc82c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc830: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc834: 7902f50a     	strh	w10, [x8, #0x17a]
fffffff0270cc838: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc83c: 7902ed0a     	strh	w10, [x8, #0x176]
fffffff0270cc840: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc844: 7902e90a     	strh	w10, [x8, #0x174]
fffffff0270cc848: d350fd29     	lsr	x9, x9, #16
fffffff0270cc84c: 7902e509     	strh	w9, [x8, #0x172]
fffffff0270cc850: 3d802be0     	str	q0, [sp, #0xa0]
fffffff0270cc854: f94053e9     	ldr	x9, [sp, #0xa0]
fffffff0270cc858: 79030109     	strh	w9, [x8, #0x180]
fffffff0270cc85c: 9106010a     	add	x10, x8, #0x180
fffffff0270cc860: f94057eb     	ldr	x11, [sp, #0xa8]
fffffff0270cc864: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc868: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc86c: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc870: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc874: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc878: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc87c: 7903150a     	strh	w10, [x8, #0x18a]
fffffff0270cc880: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc884: 79030d0a     	strh	w10, [x8, #0x186]
fffffff0270cc888: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc88c: 7903090a     	strh	w10, [x8, #0x184]
fffffff0270cc890: d350fd29     	lsr	x9, x9, #16
fffffff0270cc894: 79030509     	strh	w9, [x8, #0x182]
fffffff0270cc898: 3d8027e0     	str	q0, [sp, #0x90]
fffffff0270cc89c: f9404be9     	ldr	x9, [sp, #0x90]
fffffff0270cc8a0: 79032109     	strh	w9, [x8, #0x190]
fffffff0270cc8a4: 9106410a     	add	x10, x8, #0x190
fffffff0270cc8a8: f9404feb     	ldr	x11, [sp, #0x98]
fffffff0270cc8ac: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc8b0: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc8b4: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc8b8: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc8bc: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc8c0: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc8c4: 7903350a     	strh	w10, [x8, #0x19a]
fffffff0270cc8c8: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc8cc: 79032d0a     	strh	w10, [x8, #0x196]
fffffff0270cc8d0: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc8d4: 7903290a     	strh	w10, [x8, #0x194]
fffffff0270cc8d8: d350fd29     	lsr	x9, x9, #16
fffffff0270cc8dc: 79032509     	strh	w9, [x8, #0x192]
fffffff0270cc8e0: 3d8023e0     	str	q0, [sp, #0x80]
fffffff0270cc8e4: f94043e9     	ldr	x9, [sp, #0x80]
fffffff0270cc8e8: 79034109     	strh	w9, [x8, #0x1a0]
fffffff0270cc8ec: 9106810a     	add	x10, x8, #0x1a0
fffffff0270cc8f0: f94047eb     	ldr	x11, [sp, #0x88]
fffffff0270cc8f4: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc8f8: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc8fc: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc900: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc904: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc908: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc90c: 7903550a     	strh	w10, [x8, #0x1aa]
fffffff0270cc910: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc914: 79034d0a     	strh	w10, [x8, #0x1a6]
fffffff0270cc918: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc91c: 7903490a     	strh	w10, [x8, #0x1a4]
fffffff0270cc920: d350fd29     	lsr	x9, x9, #16
fffffff0270cc924: 79034509     	strh	w9, [x8, #0x1a2]
fffffff0270cc928: 3d801fe0     	str	q0, [sp, #0x70]
fffffff0270cc92c: f9403be9     	ldr	x9, [sp, #0x70]
fffffff0270cc930: 79036109     	strh	w9, [x8, #0x1b0]
fffffff0270cc934: 9106c10a     	add	x10, x8, #0x1b0
fffffff0270cc938: f9403feb     	ldr	x11, [sp, #0x78]
fffffff0270cc93c: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc940: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc944: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc948: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc94c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc950: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc954: 7903750a     	strh	w10, [x8, #0x1ba]
fffffff0270cc958: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc95c: 79036d0a     	strh	w10, [x8, #0x1b6]
fffffff0270cc960: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc964: 7903690a     	strh	w10, [x8, #0x1b4]
fffffff0270cc968: d350fd29     	lsr	x9, x9, #16
fffffff0270cc96c: 79036509     	strh	w9, [x8, #0x1b2]
fffffff0270cc970: 3d801be0     	str	q0, [sp, #0x60]
fffffff0270cc974: f94033e9     	ldr	x9, [sp, #0x60]
fffffff0270cc978: 79038109     	strh	w9, [x8, #0x1c0]
fffffff0270cc97c: 9107010a     	add	x10, x8, #0x1c0
fffffff0270cc980: f94037eb     	ldr	x11, [sp, #0x68]
fffffff0270cc984: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc988: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc98c: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc990: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc994: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc998: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc99c: 7903950a     	strh	w10, [x8, #0x1ca]
fffffff0270cc9a0: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc9a4: 79038d0a     	strh	w10, [x8, #0x1c6]
fffffff0270cc9a8: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc9ac: 7903890a     	strh	w10, [x8, #0x1c4]
fffffff0270cc9b0: d350fd29     	lsr	x9, x9, #16
fffffff0270cc9b4: 79038509     	strh	w9, [x8, #0x1c2]
fffffff0270cc9b8: 3d8017e0     	str	q0, [sp, #0x50]
fffffff0270cc9bc: f9402be9     	ldr	x9, [sp, #0x50]
fffffff0270cc9c0: 7903a109     	strh	w9, [x8, #0x1d0]
fffffff0270cc9c4: 9107410a     	add	x10, x8, #0x1d0
fffffff0270cc9c8: f9402feb     	ldr	x11, [sp, #0x58]
fffffff0270cc9cc: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cc9d0: d370fd6c     	lsr	x12, x11, #48
fffffff0270cc9d4: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cc9d8: d360fd6c     	lsr	x12, x11, #32
fffffff0270cc9dc: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cc9e0: d350fd6a     	lsr	x10, x11, #16
fffffff0270cc9e4: 7903b50a     	strh	w10, [x8, #0x1da]
fffffff0270cc9e8: d370fd2a     	lsr	x10, x9, #48
fffffff0270cc9ec: 7903ad0a     	strh	w10, [x8, #0x1d6]
fffffff0270cc9f0: d360fd2a     	lsr	x10, x9, #32
fffffff0270cc9f4: 7903a90a     	strh	w10, [x8, #0x1d4]
fffffff0270cc9f8: d350fd29     	lsr	x9, x9, #16
fffffff0270cc9fc: 7903a509     	strh	w9, [x8, #0x1d2]
fffffff0270cca00: 3d8013e0     	str	q0, [sp, #0x40]
fffffff0270cca04: f94023e9     	ldr	x9, [sp, #0x40]
fffffff0270cca08: 7903c109     	strh	w9, [x8, #0x1e0]
fffffff0270cca0c: 9107810a     	add	x10, x8, #0x1e0
fffffff0270cca10: f94027eb     	ldr	x11, [sp, #0x48]
fffffff0270cca14: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cca18: d370fd6c     	lsr	x12, x11, #48
fffffff0270cca1c: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cca20: d360fd6c     	lsr	x12, x11, #32
fffffff0270cca24: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cca28: d350fd6a     	lsr	x10, x11, #16
fffffff0270cca2c: 7903d50a     	strh	w10, [x8, #0x1ea]
fffffff0270cca30: d370fd2a     	lsr	x10, x9, #48
fffffff0270cca34: 7903cd0a     	strh	w10, [x8, #0x1e6]
fffffff0270cca38: d360fd2a     	lsr	x10, x9, #32
fffffff0270cca3c: 7903c90a     	strh	w10, [x8, #0x1e4]
fffffff0270cca40: d350fd29     	lsr	x9, x9, #16
fffffff0270cca44: 7903c509     	strh	w9, [x8, #0x1e2]
fffffff0270cca48: 3d800fe0     	str	q0, [sp, #0x30]
fffffff0270cca4c: f9401be9     	ldr	x9, [sp, #0x30]
fffffff0270cca50: 7903e109     	strh	w9, [x8, #0x1f0]
fffffff0270cca54: 9107c10a     	add	x10, x8, #0x1f0
fffffff0270cca58: f9401feb     	ldr	x11, [sp, #0x38]
fffffff0270cca5c: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cca60: d370fd6c     	lsr	x12, x11, #48
fffffff0270cca64: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cca68: d360fd6c     	lsr	x12, x11, #32
fffffff0270cca6c: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cca70: d350fd6a     	lsr	x10, x11, #16
fffffff0270cca74: 7903f50a     	strh	w10, [x8, #0x1fa]
fffffff0270cca78: d370fd2a     	lsr	x10, x9, #48
fffffff0270cca7c: 7903ed0a     	strh	w10, [x8, #0x1f6]
fffffff0270cca80: d360fd2a     	lsr	x10, x9, #32
fffffff0270cca84: 7903e90a     	strh	w10, [x8, #0x1f4]
fffffff0270cca88: d350fd29     	lsr	x9, x9, #16
fffffff0270cca8c: 7903e509     	strh	w9, [x8, #0x1f2]
fffffff0270cca90: 90fffe28     	adrp	x8, 0xfffffff027090000
fffffff0270cca94: f9430113     	ldr	x19, [x8, #0x600]
fffffff0270cca98: b4001d93     	cbz	x19, 0xfffffff0270cce48 <__start+0x2cac0>
fffffff0270cca9c: f81b83bf     	stur	xzr, [x29, #-0x48]
fffffff0270ccaa0: b0fffa34     	adrp	x20, 0xfffffff027011000
fffffff0270ccaa4: 912e4a94     	add	x20, x20, #0xb92
fffffff0270ccaa8: d10123a3     	sub	x3, x29, #0x48
fffffff0270ccaac: aa1303e0     	mov	x0, x19
fffffff0270ccab0: d2800001     	mov	x1, #0x0        ; =0
fffffff0270ccab4: aa1403e2     	mov	x2, x20
fffffff0270ccab8: 97ff92c1     	bl	0xfffffff0270b15bc <__start+0x11234>
fffffff0270ccabc: 7100041f     	cmp	w0, #0x1
fffffff0270ccac0: 54001d81     	b.ne	0xfffffff0270cce70 <__start+0x2cae8>
fffffff0270ccac4: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270ccac8: b81ac3bf     	stur	wzr, [x29, #-0x54]
fffffff0270ccacc: f85b83b5     	ldur	x21, [x29, #-0x48]
fffffff0270ccad0: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccad4: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270ccad8: 91299421     	add	x1, x1, #0xa65
fffffff0270ccadc: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccae0: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccae4: aa1503e0     	mov	x0, x21
fffffff0270ccae8: 97ff933b     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccaec: 7100041f     	cmp	w0, #0x1
fffffff0270ccaf0: 54000121     	b.ne	0xfffffff0270ccb14 <__start+0x2c78c>
fffffff0270ccaf4: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270ccaf8: 71000d1f     	cmp	w8, #0x3
fffffff0270ccafc: 54001d69     	b.ls	0xfffffff0270ccea8 <__start+0x2cb20>
fffffff0270ccb00: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270ccb04: 39400108     	ldrb	w8, [x8]
fffffff0270ccb08: 12000108     	and	w8, w8, #0x1
fffffff0270ccb0c: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccb10: 390da128     	strb	w8, [x9, #0x368]
fffffff0270ccb14: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270ccb18: b81ac3bf     	stur	wzr, [x29, #-0x54]
fffffff0270ccb1c: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccb20: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270ccb24: 912aa821     	add	x1, x1, #0xaaa
fffffff0270ccb28: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccb2c: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccb30: aa1503e0     	mov	x0, x21
fffffff0270ccb34: 97ff9328     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccb38: d2800014     	mov	x20, #0x0       ; =0
fffffff0270ccb3c: 7100041f     	cmp	w0, #0x1
fffffff0270ccb40: 540011c1     	b.ne	0xfffffff0270ccd78 <__start+0x2c9f0>
fffffff0270ccb44: 52800028     	mov	w8, #0x1        ; =1
fffffff0270ccb48: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccb4c: 390da528     	strb	w8, [x9, #0x369]
fffffff0270ccb50: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccb54: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270ccb58: 912b0021     	add	x1, x1, #0xac0
fffffff0270ccb5c: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccb60: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccb64: aa1503e0     	mov	x0, x21
fffffff0270ccb68: 97ff931b     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccb6c: 7100041f     	cmp	w0, #0x1
fffffff0270ccb70: 54000581     	b.ne	0xfffffff0270ccc20 <__start+0x2c898>
fffffff0270ccb74: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270ccb78: 34001ac8     	cbz	w8, 0xfffffff0270cced0 <__start+0x2cb48>
fffffff0270ccb7c: 52955569     	mov	w9, #0xaaab     ; =43691
fffffff0270ccb80: 72b55549     	movk	w9, #0xaaaa, lsl #16
fffffff0270ccb84: 9ba97d09     	umull	x9, w8, w9
fffffff0270ccb88: d362fd29     	lsr	x9, x9, #34
fffffff0270ccb8c: 531f792a     	lsl	w10, w9, #1
fffffff0270ccb90: 4b090d4a     	sub	w10, w10, w9, lsl #3
fffffff0270ccb94: 4b0803eb     	neg	w11, w8
fffffff0270ccb98: 6b0b015f     	cmp	w10, w11
fffffff0270ccb9c: 540019a1     	b.ne	0xfffffff0270cced0 <__start+0x2cb48>
fffffff0270ccba0: b00001b6     	adrp	x22, 0xfffffff027101000
fffffff0270ccba4: b9036ec9     	str	w9, [x22, #0x36c]
fffffff0270ccba8: 7100151f     	cmp	w8, #0x5
fffffff0270ccbac: 54001a69     	b.ls	0xfffffff0270ccef8 <__start+0x2cb70>
fffffff0270ccbb0: 5288004a     	mov	w10, #0x4002    ; =16386
fffffff0270ccbb4: 6b0a011f     	cmp	w8, w10
fffffff0270ccbb8: 54001b42     	b.hs	0xfffffff0270ccf20 <__start+0x2cb98>
fffffff0270ccbbc: 528000c8     	mov	w8, #0x6        ; =6
fffffff0270ccbc0: 9ba87d34     	umull	x20, w9, w8
fffffff0270ccbc4: b00001b5     	adrp	x21, 0xfffffff027101000
fffffff0270ccbc8: f941b2a8     	ldr	x8, [x21, #0x360]
fffffff0270ccbcc: b4001c28     	cbz	x8, 0xfffffff0270ccf50 <__start+0x2cbc8>
fffffff0270ccbd0: 8b140109     	add	x9, x8, x20
fffffff0270ccbd4: f140113f     	cmp	x9, #0x4, lsl #12 ; =0x4000
fffffff0270ccbd8: 54001bc8     	b.hi	0xfffffff0270ccf50 <__start+0x2cbc8>
fffffff0270ccbdc: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccbe0: f941ad20     	ldr	x0, [x9, #0x358]
fffffff0270ccbe4: aa1403e2     	mov	x2, x20
fffffff0270ccbe8: 8b080000     	add	x0, x0, x8
fffffff0270ccbec: 8b140108     	add	x8, x8, x20
fffffff0270ccbf0: f901b2a8     	str	x8, [x21, #0x360]
fffffff0270ccbf4: b00001a8     	adrp	x8, 0xfffffff027101000
fffffff0270ccbf8: f901b900     	str	x0, [x8, #0x370]
fffffff0270ccbfc: f85b03a1     	ldur	x1, [x29, #-0x50]
fffffff0270ccc00: 97ff6a3a     	bl	0xfffffff0270a74e8 <__start+0x7160>
fffffff0270ccc04: d2800014     	mov	x20, #0x0       ; =0
fffffff0270ccc08: b00001a8     	adrp	x8, 0xfffffff027101000
fffffff0270ccc0c: 390de11f     	strb	wzr, [x8, #0x378]
fffffff0270ccc10: 52800028     	mov	w8, #0x1        ; =1
fffffff0270ccc14: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccc18: 390de528     	strb	w8, [x9, #0x379]
fffffff0270ccc1c: 14000057     	b	0xfffffff0270ccd78 <__start+0x2c9f0>
fffffff0270ccc20: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccc24: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270ccc28: 912c5c21     	add	x1, x1, #0xb17
fffffff0270ccc2c: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccc30: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccc34: aa1503e0     	mov	x0, x21
fffffff0270ccc38: 97ff92e7     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccc3c: 7100041f     	cmp	w0, #0x1
fffffff0270ccc40: 54000101     	b.ne	0xfffffff0270ccc60 <__start+0x2c8d8>
fffffff0270ccc44: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270ccc48: 71000d1f     	cmp	w8, #0x3
fffffff0270ccc4c: 54001949     	b.ls	0xfffffff0270ccf74 <__start+0x2cbec>
fffffff0270ccc50: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270ccc54: b9400108     	ldr	w8, [x8]
fffffff0270ccc58: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccc5c: b9037d28     	str	w8, [x9, #0x37c]
fffffff0270ccc60: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccc64: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270ccc68: 912de821     	add	x1, x1, #0xb7a
fffffff0270ccc6c: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccc70: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccc74: aa1503e0     	mov	x0, x21
fffffff0270ccc78: 97ff92d7     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccc7c: 7100041f     	cmp	w0, #0x1
fffffff0270ccc80: 54000161     	b.ne	0xfffffff0270cccac <__start+0x2c924>
fffffff0270ccc84: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270ccc88: 7100211f     	cmp	w8, #0x8
fffffff0270ccc8c: 54001881     	b.ne	0xfffffff0270ccf9c <__start+0x2cc14>
fffffff0270ccc90: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270ccc94: f9400100     	ldr	x0, [x8]
fffffff0270ccc98: 52800021     	mov	w1, #0x1        ; =1
fffffff0270ccc9c: 52800002     	mov	w2, #0x0        ; =0
fffffff0270ccca0: 94004e29     	bl	0xfffffff0270e0544 <__start+0x401bc>
fffffff0270ccca4: aa0003f4     	mov	x20, x0
fffffff0270ccca8: 14000002     	b	0xfffffff0270cccb0 <__start+0x2c928>
fffffff0270cccac: d2800014     	mov	x20, #0x0       ; =0
fffffff0270cccb0: a9401664     	ldp	x4, x5, [x19]
fffffff0270cccb4: f0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cccb8: 912f2c21     	add	x1, x1, #0xbcb
fffffff0270cccbc: d10143a2     	sub	x2, x29, #0x50
fffffff0270cccc0: d10153a3     	sub	x3, x29, #0x54
fffffff0270cccc4: aa1503e0     	mov	x0, x21
fffffff0270cccc8: 97ff92c3     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270ccccc: 7100041f     	cmp	w0, #0x1
fffffff0270cccd0: 54000541     	b.ne	0xfffffff0270ccd78 <__start+0x2c9f0>
fffffff0270cccd4: b00001b5     	adrp	x21, 0xfffffff027101000
fffffff0270cccd8: b9437ea8     	ldr	w8, [x21, #0x37c]
fffffff0270cccdc: d37ced17     	lsl	x23, x8, #4
fffffff0270ccce0: b85ac3a9     	ldur	w9, [x29, #-0x54]
fffffff0270ccce4: eb0902ff     	cmp	x23, x9
fffffff0270ccce8: 540016e1     	b.ne	0xfffffff0270ccfc4 <__start+0x2cc3c>
fffffff0270cccec: 34001068     	cbz	w8, 0xfffffff0270ccef8 <__start+0x2cb70>
fffffff0270cccf0: 7110051f     	cmp	w8, #0x401
fffffff0270cccf4: 54001162     	b.hs	0xfffffff0270ccf20 <__start+0x2cb98>
fffffff0270cccf8: f85b03b6     	ldur	x22, [x29, #-0x50]
fffffff0270cccfc: b00001a8     	adrp	x8, 0xfffffff027101000
fffffff0270ccd00: f941b109     	ldr	x9, [x8, #0x360]
fffffff0270ccd04: b4001749     	cbz	x9, 0xfffffff0270ccfec <__start+0x2cc64>
fffffff0270ccd08: 8b17012a     	add	x10, x9, x23
fffffff0270ccd0c: f140115f     	cmp	x10, #0x4, lsl #12 ; =0x4000
fffffff0270ccd10: 540016e8     	b.hi	0xfffffff0270ccfec <__start+0x2cc64>
fffffff0270ccd14: b00001ab     	adrp	x11, 0xfffffff027101000
fffffff0270ccd18: f941ad6b     	ldr	x11, [x11, #0x358]
fffffff0270ccd1c: 8b090160     	add	x0, x11, x9
fffffff0270ccd20: f901b10a     	str	x10, [x8, #0x360]
fffffff0270ccd24: b00001a8     	adrp	x8, 0xfffffff027101000
fffffff0270ccd28: f901c100     	str	x0, [x8, #0x380]
fffffff0270ccd2c: d2800008     	mov	x8, #0x0        ; =0
fffffff0270ccd30: 8b0812c9     	add	x9, x22, x8, lsl #4
fffffff0270ccd34: ca0902d0     	eor	x16, x22, x9
fffffff0270ccd38: f24a261f     	tst	x16, #0xffc0000000000000
fffffff0270ccd3c: 54000040     	b.eq	0xfffffff0270ccd44 <__start+0x2c9bc>
fffffff0270ccd40: f2f91449     	movk	x9, #0xc8a2, lsl #48
fffffff0270ccd44: f940012a     	ldr	x10, [x9]
fffffff0270ccd48: 8b08100b     	add	x11, x0, x8, lsl #4
fffffff0270ccd4c: ca0b0010     	eor	x16, x0, x11
fffffff0270ccd50: f24a261f     	tst	x16, #0xffc0000000000000
fffffff0270ccd54: 54000040     	b.eq	0xfffffff0270ccd5c <__start+0x2c9d4>
fffffff0270ccd58: f2f9144b     	movk	x11, #0xc8a2, lsl #48
fffffff0270ccd5c: f900016a     	str	x10, [x11]
fffffff0270ccd60: b9400929     	ldr	w9, [x9, #0x8]
fffffff0270ccd64: b9000969     	str	w9, [x11, #0x8]
fffffff0270ccd68: 91000508     	add	x8, x8, #0x1
fffffff0270ccd6c: b9437ea9     	ldr	w9, [x21, #0x37c]
fffffff0270ccd70: eb09011f     	cmp	x8, x9
fffffff0270ccd74: 54fffde3     	b.lo	0xfffffff0270ccd30 <__start+0x2c9a8>
fffffff0270ccd78: f81a03bf     	stur	xzr, [x29, #-0x60]
fffffff0270ccd7c: f0fffa35     	adrp	x21, 0xfffffff027013000
fffffff0270ccd80: 913052b5     	add	x21, x21, #0xc14
fffffff0270ccd84: d10183a3     	sub	x3, x29, #0x60
fffffff0270ccd88: aa1303e0     	mov	x0, x19
fffffff0270ccd8c: d2800001     	mov	x1, #0x0        ; =0
fffffff0270ccd90: aa1503e2     	mov	x2, x21
fffffff0270ccd94: 97ff920a     	bl	0xfffffff0270b15bc <__start+0x11234>
fffffff0270ccd98: 7100041f     	cmp	w0, #0x1
fffffff0270ccd9c: 54000701     	b.ne	0xfffffff0270cce7c <__start+0x2caf4>
fffffff0270ccda0: f85a03a8     	ldur	x8, [x29, #-0x60]
fffffff0270ccda4: b5000048     	cbnz	x8, 0xfffffff0270ccdac <__start+0x2ca24>
fffffff0270ccda8: f9400268     	ldr	x8, [x19]
fffffff0270ccdac: a937a3a8     	stp	x8, x8, [x29, #-0x88]
fffffff0270ccdb0: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
fffffff0270ccdb4: f81983bf     	stur	xzr, [x29, #-0x68]
fffffff0270ccdb8: f0fff9f5     	adrp	x21, 0xfffffff02700b000
fffffff0270ccdbc: 9130cab5     	add	x21, x21, #0xc32
fffffff0270ccdc0: f0fff9f6     	adrp	x22, 0xfffffff02700b000
fffffff0270ccdc4: 9130f6d6     	add	x22, x22, #0xc3d
fffffff0270ccdc8: f81703bf     	stur	xzr, [x29, #-0x90]
fffffff0270ccdcc: d10223a1     	sub	x1, x29, #0x88
fffffff0270ccdd0: d10243a2     	sub	x2, x29, #0x90
fffffff0270ccdd4: aa1303e0     	mov	x0, x19
fffffff0270ccdd8: 97ff92f0     	bl	0xfffffff0270b1998 <__start+0x11610>
fffffff0270ccddc: 34000280     	cbz	w0, 0xfffffff0270cce2c <__start+0x2caa4>
fffffff0270ccde0: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270ccde4: f85703b7     	ldur	x23, [x29, #-0x90]
fffffff0270ccde8: a9401664     	ldp	x4, x5, [x19]
fffffff0270ccdec: d10143a2     	sub	x2, x29, #0x50
fffffff0270ccdf0: d10153a3     	sub	x3, x29, #0x54
fffffff0270ccdf4: aa1703e0     	mov	x0, x23
fffffff0270ccdf8: aa1503e1     	mov	x1, x21
fffffff0270ccdfc: 97ff9276     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270cce00: 7100041f     	cmp	w0, #0x1
fffffff0270cce04: 54fffe41     	b.ne	0xfffffff0270ccdcc <__start+0x2ca44>
fffffff0270cce08: f85b03a0     	ldur	x0, [x29, #-0x50]
fffffff0270cce0c: aa1603e1     	mov	x1, x22
fffffff0270cce10: 97ff69fe     	bl	0xfffffff0270a7608 <__start+0x7280>
fffffff0270cce14: 35fffdc0     	cbnz	w0, 0xfffffff0270ccdcc <__start+0x2ca44>
fffffff0270cce18: aa1303e0     	mov	x0, x19
fffffff0270cce1c: aa1703e1     	mov	x1, x23
fffffff0270cce20: aa1403e2     	mov	x2, x20
fffffff0270cce24: 9400007d     	bl	0xfffffff0270cd018 <__start+0x2cc90>
fffffff0270cce28: 17ffffe9     	b	0xfffffff0270ccdcc <__start+0x2ca44>
fffffff0270cce2c: 910a03ff     	add	sp, sp, #0x280
fffffff0270cce30: a9447bfd     	ldp	x29, x30, [sp, #0x40]
fffffff0270cce34: a9434ff4     	ldp	x20, x19, [sp, #0x30]
fffffff0270cce38: a94257f6     	ldp	x22, x21, [sp, #0x20]
fffffff0270cce3c: a9415ff8     	ldp	x24, x23, [sp, #0x10]
fffffff0270cce40: a8c56ffc     	ldp	x28, x27, [sp], #0x50
fffffff0270cce44: d65f0fff     	retab
fffffff0270cce48: 52816248     	mov	w8, #0xb12      ; =2834
fffffff0270cce4c: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cce50: 91289d29     	add	x9, x9, #0xa27
fffffff0270cce54: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270cce58: 9136a14a     	add	x10, x10, #0xda8
fffffff0270cce5c: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cce60: a9002be9     	stp	x9, x10, [sp]
fffffff0270cce64: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cce68: 9127f400     	add	x0, x0, #0x9fd
fffffff0270cce6c: 94009e52     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270cce70: a90253e0     	stp	x0, x20, [sp, #0x20]
fffffff0270cce74: 528162e8     	mov	w8, #0xb17      ; =2839
fffffff0270cce78: 14000003     	b	0xfffffff0270cce84 <__start+0x2cafc>
fffffff0270cce7c: a90257e0     	stp	x0, x21, [sp, #0x20]
fffffff0270cce80: 52816de8     	mov	w8, #0xb6f      ; =2927
fffffff0270cce84: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cce88: 91289d29     	add	x9, x9, #0xa27
fffffff0270cce8c: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270cce90: 9136a14a     	add	x10, x10, #0xda8
fffffff0270cce94: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cce98: a9002be9     	stp	x9, x10, [sp]
fffffff0270cce9c: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccea0: 9128ec00     	add	x0, x0, #0xa3b
fffffff0270ccea4: 94009e44     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccea8: 528163c8     	mov	w8, #0xb1e      ; =2846
fffffff0270cceac: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cceb0: 91289d29     	add	x9, x9, #0xa27
fffffff0270cceb4: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270cceb8: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccebc: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccec0: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccec4: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccec8: 9129cc00     	add	x0, x0, #0xa73
fffffff0270ccecc: 94009e3a     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270cced0: 52816628     	mov	w8, #0xb31      ; =2865
fffffff0270cced4: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cced8: 91289d29     	add	x9, x9, #0xa27
fffffff0270ccedc: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccee0: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccee4: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccee8: a9002be9     	stp	x9, x10, [sp]
fffffff0270cceec: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccef0: 912b5c00     	add	x0, x0, #0xad7
fffffff0270ccef4: 94009e30     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccef8: 528054e8     	mov	w8, #0x2a7      ; =679
fffffff0270ccefc: d0fff9e9     	adrp	x9, 0xfffffff02700a000
fffffff0270ccf00: 913b4129     	add	x9, x9, #0xed0
fffffff0270ccf04: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccf08: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccf0c: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccf10: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccf14: d0fff9e0     	adrp	x0, 0xfffffff02700a000
fffffff0270ccf18: 913a6c00     	add	x0, x0, #0xe9b
fffffff0270ccf1c: 94009e26     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccf20: 52880008     	mov	w8, #0x4000     ; =16384
fffffff0270ccf24: f90013e8     	str	x8, [sp, #0x20]
fffffff0270ccf28: 528055c8     	mov	w8, #0x2ae      ; =686
fffffff0270ccf2c: d0fff9e9     	adrp	x9, 0xfffffff02700a000
fffffff0270ccf30: 913b4129     	add	x9, x9, #0xed0
fffffff0270ccf34: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccf38: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccf3c: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccf40: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccf44: d0fff9e0     	adrp	x0, 0xfffffff02700a000
fffffff0270ccf48: 913bb400     	add	x0, x0, #0xeed
fffffff0270ccf4c: 94009e1a     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccf50: 52800020     	mov	w0, #0x1        ; =1
fffffff0270ccf54: 94004d06     	bl	0xfffffff0270e036c <__start+0x3ffe4>
fffffff0270ccf58: d2800008     	mov	x8, #0x0        ; =0
fffffff0270ccf5c: b00001a9     	adrp	x9, 0xfffffff027101000
fffffff0270ccf60: f901ad20     	str	x0, [x9, #0x358]
fffffff0270ccf64: b9436ec9     	ldr	w9, [x22, #0x36c]
fffffff0270ccf68: 8b090529     	add	x9, x9, x9, lsl #1
fffffff0270ccf6c: d37ff922     	lsl	x2, x9, #1
fffffff0270ccf70: 17ffff1e     	b	0xfffffff0270ccbe8 <__start+0x2c860>
fffffff0270ccf74: 52816828     	mov	w8, #0xb41      ; =2881
fffffff0270ccf78: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270ccf7c: 91289d29     	add	x9, x9, #0xa27
fffffff0270ccf80: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccf84: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccf88: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccf8c: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccf90: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccf94: 912cd000     	add	x0, x0, #0xb34
fffffff0270ccf98: 94009e07     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccf9c: 52816928     	mov	w8, #0xb49      ; =2889
fffffff0270ccfa0: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270ccfa4: 91289d29     	add	x9, x9, #0xa27
fffffff0270ccfa8: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccfac: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccfb0: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccfb4: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccfb8: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccfbc: 912e3800     	add	x0, x0, #0xb8e
fffffff0270ccfc0: 94009dfd     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccfc4: 52816aa8     	mov	w8, #0xb55      ; =2901
fffffff0270ccfc8: f0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270ccfcc: 91289d29     	add	x9, x9, #0xa27
fffffff0270ccfd0: d0fff9ea     	adrp	x10, 0xfffffff02700a000
fffffff0270ccfd4: 9136a14a     	add	x10, x10, #0xda8
fffffff0270ccfd8: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270ccfdc: a9002be9     	stp	x9, x10, [sp]
fffffff0270ccfe0: f0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270ccfe4: 912fa800     	add	x0, x0, #0xbea
fffffff0270ccfe8: 94009df3     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270ccfec: 52800020     	mov	w0, #0x1        ; =1
fffffff0270ccff0: aa0803f8     	mov	x24, x8
fffffff0270ccff4: 94004cde     	bl	0xfffffff0270e036c <__start+0x3ffe4>
fffffff0270ccff8: b00001a8     	adrp	x8, 0xfffffff027101000
fffffff0270ccffc: f901ad00     	str	x0, [x8, #0x358]
fffffff0270cd000: b9437ea8     	ldr	w8, [x21, #0x37c]
fffffff0270cd004: f901b317     	str	x23, [x24, #0x360]
fffffff0270cd008: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cd00c: f901c120     	str	x0, [x9, #0x380]
fffffff0270cd010: 35ffe8e8     	cbnz	w8, 0xfffffff0270ccd2c <__start+0x2c9a4>
fffffff0270cd014: 17ffff59     	b	0xfffffff0270ccd78 <__start+0x2c9f0>
fffffff0270cd018: d503237f     	pacibsp
