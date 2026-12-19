fffffff0270e2300: 9115b508     	add	x8, x8, #0x56d
fffffff0270e2304: 90fff989     	adrp	x9, 0xfffffff027012000
fffffff0270e2308: 91321529     	add	x9, x9, #0xc85
fffffff0270e230c: 90fff982     	adrp	x2, 0xfffffff027012000
fffffff0270e2310: 91326c42     	add	x2, x2, #0xc9b
fffffff0270e2314: a90023e9     	stp	x9, x8, [sp]
fffffff0270e2318: 52800d20     	mov	w0, #0x69       ; =105
fffffff0270e231c: 94004936     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e2320: 48dffc08     	ldarh	w8, [x0]
fffffff0270e2324: a90287e8     	stp	x8, x1, [sp, #0x28]
fffffff0270e2328: b0fff969     	adrp	x9, 0xfffffff02700f000
fffffff0270e232c: 9118c129     	add	x9, x9, #0x630
fffffff0270e2330: a901a7e0     	stp	x0, x9, [sp, #0x18]
fffffff0270e2334: 5281d3c8     	mov	w8, #0xe9e      ; =3742
fffffff0270e2338: f9000be8     	str	x8, [sp, #0x10]
fffffff0270e233c: 90fff988     	adrp	x8, 0xfffffff027012000
fffffff0270e2340: 9115b508     	add	x8, x8, #0x56d
fffffff0270e2344: 90fff989     	adrp	x9, 0xfffffff027012000
fffffff0270e2348: 91321529     	add	x9, x9, #0xc85
fffffff0270e234c: 90fff982     	adrp	x2, 0xfffffff027012000
fffffff0270e2350: 91335c42     	add	x2, x2, #0xcd7
fffffff0270e2354: a90023e9     	stp	x9, x8, [sp]
fffffff0270e2358: 52800860     	mov	w0, #0x43       ; =67
fffffff0270e235c: 94004926     	bl	0xfffffff0270f47f4 <__start+0x5446c>
fffffff0270e2360: b0fff968     	adrp	x8, 0xfffffff02700f000
fffffff0270e2364: 9120fd08     	add	x8, x8, #0x83f
fffffff0270e2368: 17ffffb4     	b	0xfffffff0270e2238 <__start+0x41eb0>
fffffff0270e236c: d503237f     	pacibsp
fffffff0270e2370: d10143ff     	sub	sp, sp, #0x50
fffffff0270e2374: a90257f6     	stp	x22, x21, [sp, #0x20]
fffffff0270e2378: a9034ff4     	stp	x20, x19, [sp, #0x30]
fffffff0270e237c: a9047bfd     	stp	x29, x30, [sp, #0x40]
fffffff0270e2380: 910103fd     	add	x29, sp, #0x40
fffffff0270e2384: 90000135     	adrp	x21, 0xfffffff027106000
fffffff0270e2388: 910702b5     	add	x21, x21, #0x1c0
fffffff0270e238c: f8bfc2a8     	ldapr	x8, [x21]
fffffff0270e2390: 37380928     	tbnz	w8, #0x7, 0xfffffff0270e24b4 <__start+0x4212c>
fffffff0270e2394: aa0003f3     	mov	x19, x0
fffffff0270e2398: 2a0003e8     	mov	w8, w0
fffffff0270e239c: f0fffd69     	adrp	x9, 0xfffffff027091000
fffffff0270e23a0: 910e8129     	add	x9, x9, #0x3a0
fffffff0270e23a4: 8b081534     	add	x20, x9, x8, lsl #5
fffffff0270e23a8: f9400688     	ldr	x8, [x20, #0x8]
fffffff0270e23ac: f9400508     	ldr	x8, [x8, #0x8]
fffffff0270e23b0: b40000c8     	cbz	x8, 0xfffffff0270e23c8 <__start+0x42040>
fffffff0270e23b4: d294a3f1     	mov	x17, #0xa51f    ; =42271
fffffff0270e23b8: d73f0911     	blraa	x8, x17
fffffff0270e23bc: 39000280     	strb	w0, [x20]
fffffff0270e23c0: 37000080     	tbnz	w0, #0x0, 0xfffffff0270e23d0 <__start+0x42048>
fffffff0270e23c4: 14000037     	b	0xfffffff0270e24a0 <__start+0x42118>
fffffff0270e23c8: 52800028     	mov	w8, #0x1        ; =1
fffffff0270e23cc: 39000288     	strb	w8, [x20]
fffffff0270e23d0: f8bfc2a8     	ldapr	x8, [x21]
fffffff0270e23d4: 37380708     	tbnz	w8, #0x7, 0xfffffff0270e24b4 <__start+0x4212c>
fffffff0270e23d8: 39400288     	ldrb	w8, [x20]
fffffff0270e23dc: 36000a88     	tbz	w8, #0x0, 0xfffffff0270e252c <__start+0x421a4>
fffffff0270e23e0: f9400696     	ldr	x22, [x20, #0x8]
fffffff0270e23e4: f8bfc2a8     	ldapr	x8, [x21]
fffffff0270e23e8: 37380668     	tbnz	w8, #0x7, 0xfffffff0270e24b4 <__start+0x4212c>
fffffff0270e23ec: d53ef808     	mrs	x8, S3_6_C15_C8_0
fffffff0270e23f0: b4000748     	cbz	x8, 0xfffffff0270e24d8 <__start+0x42150>
fffffff0270e23f4: d53efb28     	mrs	x8, S3_6_C15_C11_1
fffffff0270e23f8: 11000669     	add	w9, w19, #0x1
fffffff0270e23fc: 92401d29     	and	x9, x9, #0xff
fffffff0270e2400: f9058509     	str	x9, [x8, #0xb08]
fffffff0270e2404: 7940a2c8     	ldrh	w8, [x22, #0x50]
fffffff0270e2408: f9402ec9     	ldr	x9, [x22, #0x58]
fffffff0270e240c: f8bfc2aa     	ldapr	x10, [x21]
fffffff0270e2410: 3738052a     	tbnz	w10, #0x7, 0xfffffff0270e24b4 <__start+0x4212c>
fffffff0270e2414: 5287ffea     	mov	w10, #0x3fff    ; =16383
fffffff0270e2418: 1b082928     	madd	w8, w9, w8, w10
fffffff0270e241c: 530e7d01     	lsr	w1, w8, #14
fffffff0270e2420: 52800140     	mov	w0, #0xa        ; =10
fffffff0270e2424: 97fff742     	bl	0xfffffff0270e012c <__start+0x3fda4>
fffffff0270e2428: f9000a80     	str	x0, [x20, #0x10]
fffffff0270e242c: 7900329f     	strh	wzr, [x20, #0x18]
fffffff0270e2430: f9400ac8     	ldr	x8, [x22, #0x10]
fffffff0270e2434: d294a3f1     	mov	x17, #0xa51f    ; =42271
fffffff0270e2438: d73f0911     	blraa	x8, x17
fffffff0270e243c: f94022c2     	ldr	x2, [x22, #0x40]
fffffff0270e2440: b4000502     	cbz	x2, 0xfffffff0270e24e0 <__start+0x42158>
fffffff0270e2444: aa0003f4     	mov	x20, x0
fffffff0270e2448: 3940e2c1     	ldrb	w1, [x22, #0x38]
fffffff0270e244c: 71000a7f     	cmp	w19, #0x2
fffffff0270e2450: 54000560     	b.eq	0xfffffff0270e24fc <__start+0x42174>
fffffff0270e2454: aa1303e0     	mov	x0, x19
fffffff0270e2458: 52800043     	mov	w3, #0x2        ; =2
fffffff0270e245c: 940004bb     	bl	0xfffffff0270e3748 <__start+0x433c0>
fffffff0270e2460: f94026c2     	ldr	x2, [x22, #0x48]
fffffff0270e2464: b40000e2     	cbz	x2, 0xfffffff0270e2480 <__start+0x420f8>
fffffff0270e2468: 3940e2c8     	ldrb	w8, [x22, #0x38]
fffffff0270e246c: 11000508     	add	w8, w8, #0x1
fffffff0270e2470: 12001d01     	and	w1, w8, #0xff
fffffff0270e2474: aa1303e0     	mov	x0, x19
fffffff0270e2478: 52800103     	mov	w3, #0x8        ; =8
fffffff0270e247c: 940004b3     	bl	0xfffffff0270e3748 <__start+0x433c0>
fffffff0270e2480: f8bfc2a8     	ldapr	x8, [x21]
fffffff0270e2484: 37380188     	tbnz	w8, #0x7, 0xfffffff0270e24b4 <__start+0x4212c>
fffffff0270e2488: d53ef808     	mrs	x8, S3_6_C15_C8_0
fffffff0270e248c: b40003e8     	cbz	x8, 0xfffffff0270e2508 <__start+0x42180>
fffffff0270e2490: d53efb28     	mrs	x8, S3_6_C15_C11_1
fffffff0270e2494: 52800149     	mov	w9, #0xa        ; =10
fffffff0270e2498: f9058509     	str	x9, [x8, #0xb08]
fffffff0270e249c: 350003b4     	cbnz	w20, 0xfffffff0270e2510 <__start+0x42188>
fffffff0270e24a0: a9447bfd     	ldp	x29, x30, [sp, #0x40]
fffffff0270e24a4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
fffffff0270e24a8: a94257f6     	ldp	x22, x21, [sp, #0x20]
fffffff0270e24ac: 910143ff     	add	sp, sp, #0x50
fffffff0270e24b0: d65f0fff     	retab
fffffff0270e24b4: c8dffeaa     	ldar	x10, [x21]
fffffff0270e24b8: f0fff968     	adrp	x8, 0xfffffff027011000
fffffff0270e24bc: 91174908     	add	x8, x8, #0x5d2
fffffff0270e24c0: 52801009     	mov	w9, #0x80       ; =128
fffffff0270e24c4: a900abe9     	stp	x9, x10, [sp, #0x8]
fffffff0270e24c8: f90003e8     	str	x8, [sp]
fffffff0270e24cc: f0fff960     	adrp	x0, 0xfffffff027011000
fffffff0270e24d0: 91164000     	add	x0, x0, #0x590
fffffff0270e24d4: 940048b8     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e24d8: d53cd048     	mrs	x8, TPIDR_EL2
fffffff0270e24dc: 17ffffc7     	b	0xfffffff0270e23f8 <__start+0x42070>
fffffff0270e24e0: f94002c8     	ldr	x8, [x22]
fffffff0270e24e4: d0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e24e8: 910ec929     	add	x9, x9, #0x3b2
fffffff0270e24ec: a90023e9     	stp	x9, x8, [sp]
fffffff0270e24f0: d0fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e24f4: 910dd400     	add	x0, x0, #0x375
fffffff0270e24f8: 940048af     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e24fc: 52800040     	mov	w0, #0x2        ; =2
fffffff0270e2500: 52800243     	mov	w3, #0x12       ; =18
fffffff0270e2504: 17ffffd6     	b	0xfffffff0270e245c <__start+0x420d4>
fffffff0270e2508: d53cd048     	mrs	x8, TPIDR_EL2
fffffff0270e250c: 17ffffe2     	b	0xfffffff0270e2494 <__start+0x4210c>
fffffff0270e2510: f94002c8     	ldr	x8, [x22]
fffffff0270e2514: d0fff989     	adrp	x9, 0xfffffff027014000
fffffff0270e2518: 910ec929     	add	x9, x9, #0x3b2
fffffff0270e251c: a90023e9     	stp	x9, x8, [sp]
fffffff0270e2520: d0fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e2524: 910f1000     	add	x0, x0, #0x3c4
fffffff0270e2528: 940048a3     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e252c: d0fff988     	adrp	x8, 0xfffffff027014000
fffffff0270e2530: 9104ad08     	add	x8, x8, #0x12b
fffffff0270e2534: a9004fe8     	stp	x8, x19, [sp]
fffffff0270e2538: d0fff980     	adrp	x0, 0xfffffff027014000
fffffff0270e253c: 91042000     	add	x0, x0, #0x108
fffffff0270e2540: 9400489d     	bl	0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e2544: d503237f     	pacibsp
fffffff0270e2548: d10203ff     	sub	sp, sp, #0x80
fffffff0270e254c: a90557f6     	stp	x22, x21, [sp, #0x50]
fffffff0270e2550: a9064ff4     	stp	x20, x19, [sp, #0x60]
fffffff0270e2554: a9077bfd     	stp	x29, x30, [sp, #0x70]
fffffff0270e2558: 9101c3fd     	add	x29, sp, #0x70
fffffff0270e255c: aa0203f6     	mov	x22, x2
fffffff0270e2560: aa0103f3     	mov	x19, x1
fffffff0270e2564: aa0003f4     	mov	x20, x0
fffffff0270e2568: f81d83bf     	stur	xzr, [x29, #-0x28]
fffffff0270e256c: a9037fff     	stp	xzr, xzr, [sp, #0x30]
fffffff0270e2570: b0fff982     	adrp	x2, 0xfffffff027013000
fffffff0270e2574: 912f5442     	add	x2, x2, #0xbd5
fffffff0270e2578: 9100e3e3     	add	x3, sp, #0x38
fffffff0270e257c: d2800001     	mov	x1, #0x0        ; =0
fffffff0270e2580: 97ff3c0f     	bl	0xfffffff0270b15bc <__start+0x11234>
fffffff0270e2584: 7100041f     	cmp	w0, #0x1
fffffff0270e2588: 54001501     	b.ne	0xfffffff0270e2828 <__start+0x424a0>
fffffff0270e258c: f9401ff5     	ldr	x21, [sp, #0x38]
fffffff0270e2590: b0fff982     	adrp	x2, 0xfffffff027013000
fffffff0270e2594: 91305042     	add	x2, x2, #0xc14
fffffff0270e2598: 9100c3e3     	add	x3, sp, #0x30
fffffff0270e259c: aa1403e0     	mov	x0, x20
fffffff0270e25a0: aa1503e1     	mov	x1, x21
fffffff0270e25a4: 97ff3c06     	bl	0xfffffff0270b15bc <__start+0x11234>
fffffff0270e25a8: 7100041f     	cmp	w0, #0x1
fffffff0270e25ac: 540014a1     	b.ne	0xfffffff0270e2840 <__start+0x424b8>
fffffff0270e25b0: d10006c8     	sub	x8, x22, #0x1
fffffff0270e25b4: ab080276     	adds	x22, x19, x8
fffffff0270e25b8: 54001502     	b.hs	0xfffffff0270e2858 <__start+0x424d0>
fffffff0270e25bc: a9401684     	ldp	x4, x5, [x20]
fffffff0270e25c0: b0fff981     	adrp	x1, 0xfffffff027013000
fffffff0270e25c4: 91323821     	add	x1, x1, #0xc8e
fffffff0270e25c8: d100a3a2     	sub	x2, x29, #0x28
fffffff0270e25cc: d100b3a3     	sub	x3, x29, #0x2c
fffffff0270e25d0: aa1503e0     	mov	x0, x21
fffffff0270e25d4: 97ff3c80     	bl	0xfffffff0270b17d4 <__start+0x1144c>
fffffff0270e25d8: f85d83a8     	ldur	x8, [x29, #-0x28]
fffffff0270e25dc: 7100041f     	cmp	w0, #0x1
fffffff0270e25e0: 540014a1     	b.ne	0xfffffff0270e2874 <__start+0x424ec>
fffffff0270e25e4: b4001488     	cbz	x8, 0xfffffff0270e2874 <__start+0x424ec>
fffffff0270e25e8: b9400109     	ldr	w9, [x8]
fffffff0270e25ec: 7100093f     	cmp	w9, #0x2
fffffff0270e25f0: 54001641     	b.ne	0xfffffff0270e28b8 <__start+0x42530>
fffffff0270e25f4: a9401684     	ldp	x4, x5, [x20]
fffffff0270e25f8: b0fff981     	adrp	x1, 0xfffffff027013000
fffffff0270e25fc: 91348821     	add	x1, x1, #0xd22
fffffff0270e2600: d100a3a2     	sub	x2, x29, #0x28
