fffffff00969916c: bti	c
fffffff009699170: pacibsp
fffffff009699174: sub	sp, sp, #0x50
fffffff009699178: stp	x22, x21, [sp, #32]
fffffff00969917c: stp	x20, x19, [sp, #48]
fffffff009699180: stp	x29, x30, [sp, #64]
fffffff009699184: add	x29, sp, #0x40
fffffff009699188: mov	x19, x0
fffffff00969918c: ldr	x0, [x0, #176]
fffffff009699190: ldr	x16, [x0]
fffffff009699194: mov	x17, x0
fffffff009699198: movk	x17, #0xcda1, lsl #48
fffffff00969919c: autda	x16, x17
fffffff0096991a0: mov	x17, #0x568                 	// #1384
fffffff0096991a4: add	x16, x16, x17
fffffff0096991a8: ldr	x8, [x16]
fffffff0096991ac: mov	w21, #0x1                   	// #1
fffffff0096991b0: mov	w1, #0x1                   	// #1
fffffff0096991b4: mov	w2, #0x0                   	// #0
fffffff0096991b8: movk	x16, #0xd07d, lsl #48
fffffff0096991bc: blraa	x8, x16
fffffff0096991c0: ldr	x0, [x19, #176]
fffffff0096991c4: mov	x17, x0
fffffff0096991c8: ldr	x16, [x0]
fffffff0096991cc: movk	x17, #0xcda1, lsl #48
fffffff0096991d0: autda	x16, x17
fffffff0096991d4: mov	x17, x16
fffffff0096991d8: xpacd	x17
fffffff0096991dc: cmp	x16, x17
fffffff0096991e0: b.eq	0xfffffff0096991e8  // b.none
fffffff0096991e4: brk	#0xc472
fffffff0096991e8: add	x8, x16, #0x570
fffffff0096991ec: ldr	x9, [x16, #1392]
fffffff0096991f0: mov	w1, #0x1                   	// #1
fffffff0096991f4: mov	x2, #0x0                   	// #0
fffffff0096991f8: mov	w3, #0x0                   	// #0
fffffff0096991fc: mov	x17, x8
fffffff009699200: movk	x17, #0xa515, lsl #48
fffffff009699204: blraa	x9, x17
fffffff009699208: strb	w21, [x19, #3168]
fffffff00969920c: strb	wzr, [x19, #3183]
fffffff009699210: ldrb	w8, [x19, #3169]
fffffff009699214: tbnz	w8, #0, 0xfffffff009699354
fffffff009699218: ldr	w8, [x19, #5336]
fffffff00969921c: cbz	w8, 0xfffffff009699240
fffffff009699220: mov	w20, #0x0                   	// #0
fffffff009699224: mov	x0, x19
fffffff009699228: mov	x1, x20
fffffff00969922c: bl	0xfffffff0096a1610                                    ; __ZN14AppleT8110DART19_dartValidateConfigEj
fffffff009699230: add	w20, w20, #0x1
fffffff009699234: ldr	w8, [x19, #5336]
fffffff009699238: cmp	w20, w8
fffffff00969923c: b.cc	0xfffffff009699224  // b.lo, b.ul, b.last
fffffff009699240: ldr	x0, [x19, #3152]
fffffff009699244: mov	w1, #0x8118                	// #33048
fffffff009699248: mov	x2, #0x0                   	// #0
fffffff00969924c: mov	x3, #0x0                   	// #0
fffffff009699250: mov	x4, #0x0                   	// #0
fffffff009699254: mov	x5, #0x0                   	// #0
fffffff009699258: bl	0xfffffff0096a3790                                    ; @0xfffffff0096a3790
fffffff00969925c: cbnz	w0, 0xfffffff0096993dc
fffffff009699260: ldr	w8, [x19, #5336]
fffffff009699264: cbz	w8, 0xfffffff009699288
fffffff009699268: mov	w20, #0x0                   	// #0
fffffff00969926c: mov	x0, x19
fffffff009699270: mov	x1, x20
fffffff009699274: bl	0xfffffff0096a17a4                                    ; __ZN14AppleT8110DART27_dartInitializeStateCaptureEj
fffffff009699278: add	w20, w20, #0x1
fffffff00969927c: ldr	w8, [x19, #5336]
fffffff009699280: cmp	w20, w8
fffffff009699284: b.cc	0xfffffff00969926c  // b.lo, b.ul, b.last
fffffff009699288: ldr	w8, [x19, #5796]
fffffff00969928c: cbz	w8, 0xfffffff0096992b0
fffffff009699290: mov	w20, #0x0                   	// #0
fffffff009699294: mov	x0, x19
fffffff009699298: mov	x1, x20
fffffff00969929c: bl	0xfffffff0096a1964                                    ; __ZN14AppleT8110DART27_smmuInitializeStateCaptureEj
fffffff0096992a0: add	w20, w20, #0x1
fffffff0096992a4: ldr	w8, [x19, #5796]
fffffff0096992a8: cmp	w20, w8
fffffff0096992ac: b.cc	0xfffffff009699294  // b.lo, b.ul, b.last
fffffff0096992b0: ldr	w8, [x19, #5928]
fffffff0096992b4: cbz	w8, 0xfffffff0096992d8
fffffff0096992b8: mov	w20, #0x0                   	// #0
fffffff0096992bc: mov	x0, x19
fffffff0096992c0: mov	x1, x20
fffffff0096992c4: bl	0xfffffff0096a1b54                                    ; __ZN14AppleT8110DART26_apfInitializeStateCaptureEj
fffffff0096992c8: add	w20, w20, #0x1
fffffff0096992cc: ldr	w8, [x19, #5928]
fffffff0096992d0: cmp	w20, w8
fffffff0096992d4: b.cc	0xfffffff0096992bc  // b.lo, b.ul, b.last
fffffff0096992d8: ldr	w9, [x19, #5336]
fffffff0096992dc: cbz	w9, 0xfffffff009699330
fffffff0096992e0: mov	x10, #0x0                   	// #0
fffffff0096992e4: mov	w8, #0x0                   	// #0
fffffff0096992e8: ldr	x11, [x19, #3152]
fffffff0096992ec: add	x11, x11, #0x20
fffffff0096992f0: lsl	x12, x10, #7
fffffff0096992f4: sub	x12, x12, x10, lsl #4
fffffff0096992f8: ldr	x12, [x11, x12]
fffffff0096992fc: ldr	w12, [x12, #12]
fffffff009699300: and	w12, w12, #0x1ff
fffffff009699304: cbz	w8, 0xfffffff00969931c
fffffff009699308: cmp	w8, w12
fffffff00969930c: b.eq	0xfffffff009699320  // b.none
fffffff009699310: ldrb	w12, [x19, #3281]
fffffff009699314: tbz	w12, #0, 0xfffffff0096993b8
fffffff009699318: b	0xfffffff009699320                                     ; @0xfffffff009699320
fffffff00969931c: mov	x8, x12
fffffff009699320: add	x10, x10, #0x1
fffffff009699324: subs	x9, x9, #0x1
fffffff009699328: b.eq	0xfffffff009699334  // b.none
fffffff00969932c: b	0xfffffff0096992f0                                     ; @0xfffffff0096992f0
fffffff009699330: mov	w8, #0x0                   	// #0
fffffff009699334: ldr	w9, [x19, #2460]
fffffff009699338: cmp	w9, w8
fffffff00969933c: b.ls	0xfffffff009699344  // b.plast
fffffff009699340: str	w8, [x19, #2460]
fffffff009699344: mov	w8, #0x1                   	// #1
fffffff009699348: strb	w8, [x19, #3172]
fffffff00969934c: strb	w8, [x19, #3174]
fffffff009699350: strb	w8, [x19, #3169]
fffffff009699354: mov	x0, x19
fffffff009699358: mov	w1, #0x1                   	// #1
fffffff00969935c: bl	0xfffffff00969a7b4                                    ; @0xfffffff00969a7b4
fffffff009699360: strb	w21, [x19, #3108]
fffffff009699364: ldr	w8, [x19, #3240]
fffffff009699368: cbz	w8, 0xfffffff0096993a4
fffffff00969936c: mov	x20, #0x0                   	// #0
fffffff009699370: add	x21, x19, #0xcb0
fffffff009699374: ldr	x0, [x21, x20, lsl #3]
fffffff009699378: ldr	x16, [x0]
fffffff00969937c: mov	x17, x0
fffffff009699380: movk	x17, #0xcda1, lsl #48
fffffff009699384: autda	x16, x17
fffffff009699388: ldr	x8, [x16, #176]!
fffffff00969938c: movk	x16, #0x9b16, lsl #48
fffffff009699390: blraa	x8, x16
fffffff009699394: add	x20, x20, #0x1
fffffff009699398: ldr	w8, [x19, #3240]
fffffff00969939c: cmp	x20, x8
fffffff0096993a0: b.cc	0xfffffff009699374  // b.lo, b.ul, b.last
fffffff0096993a4: ldp	x29, x30, [sp, #64]
fffffff0096993a8: ldp	x20, x19, [sp, #48]
fffffff0096993ac: ldp	x22, x21, [sp, #32]
fffffff0096993b0: add	sp, sp, #0x50
fffffff0096993b4: retab
fffffff0096993b8: ldr	x8, [x19, #3120]
fffffff0096993bc: mov	w9, #0xcaf                 	// #3247
fffffff0096993c0: adrp	x10, 0xfffffff0077b2000
fffffff0096993c4: add	x10, x10, #0xfbc                                     ; STR "/AppleT8110DART.cpp" @0xfffffff0077b2fbc
fffffff0096993c8: stp	x10, x9, [sp, #8]
fffffff0096993cc: str	x8, [sp]
fffffff0096993d0: adrp	x0, 0xfffffff0077b2000
fffffff0096993d4: add	x0, x0, #0xfa1                                       ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff0096993d8: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff0096993dc: ldr	x8, [x19, #3120]
fffffff0096993e0: mov	w9, #0xc98                 	// #3224
fffffff0096993e4: b	0xfffffff0096993c0                                     ; @0xfffffff0096993c0
fffffff0096993e8: bti	c
fffffff0096993ec: pacibsp
fffffff0096993f0: stp	x22, x21, [sp, #-48]!
fffffff0096993f4: stp	x20, x19, [sp, #16]
fffffff0096993f8: stp	x29, x30, [sp, #32]
fffffff0096993fc: add	x29, sp, #0x20
fffffff009699400: mov	x20, x1
fffffff009699404: mov	x19, x0
fffffff009699408: strb	w1, [x0, #3170]
fffffff00969940c: cbz	w1, 0xfffffff009699454
fffffff009699410: ldr	w8, [x19, #3240]
fffffff009699414: cbz	w8, 0xfffffff009699450
fffffff009699418: mov	x21, #0x0                   	// #0
fffffff00969941c: add	x22, x19, #0xcb0
fffffff009699420: ldr	x0, [x22, x21, lsl #3]
fffffff009699424: ldr	x16, [x0]
fffffff009699428: mov	x17, x0
fffffff00969942c: movk	x17, #0xcda1, lsl #48
fffffff009699430: autda	x16, x17
fffffff009699434: ldr	x8, [x16, #184]!
fffffff009699438: movk	x16, #0x9a99, lsl #48
fffffff00969943c: blraa	x8, x16
fffffff009699440: add	x21, x21, #0x1
fffffff009699444: ldr	w8, [x19, #3240]
fffffff009699448: cmp	x21, x8
fffffff00969944c: b.cc	0xfffffff009699420  // b.lo, b.ul, b.last
fffffff009699450: strb	wzr, [x19, #3108]
fffffff009699454: mov	x0, x19
fffffff009699458: mov	x1, x20
fffffff00969945c: mov	w2, #0x0                   	// #0
fffffff009699460: bl	0xfffffff009697da0                                    ; __ZN14AppleT8110DART20_prepareForPowerDownEbb
fffffff009699464: strb	wzr, [x19, #3171]
fffffff009699468: ldr	x8, [x19, #3152]
fffffff00969946c: ldrb	w8, [x8, #2800]
fffffff009699470: tbz	w8, #0, 0xfffffff009699484
fffffff009699474: ldp	x29, x30, [sp, #32]
fffffff009699478: ldp	x20, x19, [sp, #16]
fffffff00969947c: ldp	x22, x21, [sp], #48
fffffff009699480: retab
fffffff009699484: strb	wzr, [x19, #3168]
fffffff009699488: ldr	x0, [x19, #176]
fffffff00969948c: ldr	x16, [x0]
fffffff009699490: mov	x17, x0
fffffff009699494: movk	x17, #0xcda1, lsl #48
fffffff009699498: autda	x16, x17
fffffff00969949c: mov	x17, #0x568                 	// #1384
fffffff0096994a0: add	x16, x16, x17
fffffff0096994a4: ldr	x8, [x16]
fffffff0096994a8: mov	w1, #0x0                   	// #0
fffffff0096994ac: mov	w2, #0x0                   	// #0
fffffff0096994b0: movk	x16, #0xd07d, lsl #48
fffffff0096994b4: blraa	x8, x16
fffffff0096994b8: ldr	x0, [x19, #176]
fffffff0096994bc: mov	x17, x0
fffffff0096994c0: ldr	x16, [x0]
fffffff0096994c4: movk	x17, #0xcda1, lsl #48
fffffff0096994c8: autda	x16, x17
fffffff0096994cc: mov	x17, x16
fffffff0096994d0: xpacd	x17
fffffff0096994d4: cmp	x16, x17
fffffff0096994d8: b.eq	0xfffffff0096994e0  // b.none
fffffff0096994dc: brk	#0xc472
fffffff0096994e0: add	x4, x16, #0x570
fffffff0096994e4: ldr	x16, [x16, #1392]
fffffff0096994e8: mov	w1, #0x0                   	// #0
fffffff0096994ec: mov	x2, #0x0                   	// #0
fffffff0096994f0: mov	w3, #0x0                   	// #0
fffffff0096994f4: ldp	x29, x30, [sp, #32]
fffffff0096994f8: ldp	x20, x19, [sp, #16]
fffffff0096994fc: ldp	x22, x21, [sp], #48
fffffff009699500: autibsp
fffffff009699504: eor	x17, x30, x30, lsl #1
fffffff009699508: tbz	x17, #62, 0xfffffff009699510
fffffff00969950c: brk	#0xc471
fffffff009699510: mov	x17, x4
fffffff009699514: movk	x17, #0xa515, lsl #48
fffffff009699518: braa	x16, x17
