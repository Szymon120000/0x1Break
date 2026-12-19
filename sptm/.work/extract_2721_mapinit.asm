fffffff0270ccfc0: d503237f     	pacibsp
fffffff0270ccfc4: a9bb6ffc     	stp	x28, x27, [sp, #-0x50]!
fffffff0270ccfc8: a9015ff8     	stp	x24, x23, [sp, #0x10]
fffffff0270ccfcc: a90257f6     	stp	x22, x21, [sp, #0x20]
fffffff0270ccfd0: a9034ff4     	stp	x20, x19, [sp, #0x30]
fffffff0270ccfd4: a9047bfd     	stp	x29, x30, [sp, #0x40]
fffffff0270ccfd8: 910103fd     	add	x29, sp, #0x40
fffffff0270ccfdc: d10a03ff     	sub	sp, sp, #0x280
fffffff0270ccfe0: 6f07e7e0     	movi.2d	v0, #0xffffffffffffffff
fffffff0270ccfe4: 3c9603a0     	stur	q0, [x29, #-0xa0]
fffffff0270ccfe8: f85603a9     	ldur	x9, [x29, #-0xa0]
fffffff0270ccfec: 90fffe28     	adrp	x8, 0xfffffff027090000
fffffff0270ccff0: 91244108     	add	x8, x8, #0x910
fffffff0270ccff4: 79000109     	strh	w9, [x8]
fffffff0270ccff8: f85683aa     	ldur	x10, [x29, #-0x98]
fffffff0270ccffc: aa0803eb     	mov	x11, x8
fffffff0270cd000: 78008d6a     	strh	w10, [x11, #0x8]!
fffffff0270cd004: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd008: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd00c: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd010: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd014: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd018: 7900150a     	strh	w10, [x8, #0xa]
fffffff0270cd01c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd020: 79000d0a     	strh	w10, [x8, #0x6]
fffffff0270cd024: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd028: 7900090a     	strh	w10, [x8, #0x4]
fffffff0270cd02c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd030: 79000509     	strh	w9, [x8, #0x2]
fffffff0270cd034: 3c9503a0     	stur	q0, [x29, #-0xb0]
fffffff0270cd038: f85583a9     	ldur	x9, [x29, #-0xa8]
fffffff0270cd03c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd040: 7900350a     	strh	w10, [x8, #0x1a]
fffffff0270cd044: f85503aa     	ldur	x10, [x29, #-0xb0]
fffffff0270cd048: aa0803eb     	mov	x11, x8
fffffff0270cd04c: 78010d6a     	strh	w10, [x11, #0x10]!
fffffff0270cd050: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd054: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd058: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd05c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd060: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd064: 7900250a     	strh	w10, [x8, #0x12]
fffffff0270cd068: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd06c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd070: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd074: d360fd29     	lsr	x9, x9, #32
fffffff0270cd078: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd07c: 3c9403a0     	stur	q0, [x29, #-0xc0]
fffffff0270cd080: f85483a9     	ldur	x9, [x29, #-0xb8]
fffffff0270cd084: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd088: 7900550a     	strh	w10, [x8, #0x2a]
fffffff0270cd08c: f85403aa     	ldur	x10, [x29, #-0xc0]
fffffff0270cd090: aa0803eb     	mov	x11, x8
fffffff0270cd094: 78020d6a     	strh	w10, [x11, #0x20]!
fffffff0270cd098: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd09c: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd0a0: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd0a4: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd0a8: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd0ac: 7900450a     	strh	w10, [x8, #0x22]
fffffff0270cd0b0: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd0b4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd0b8: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd0bc: d360fd29     	lsr	x9, x9, #32
fffffff0270cd0c0: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd0c4: 3c9303a0     	stur	q0, [x29, #-0xd0]
fffffff0270cd0c8: f85383a9     	ldur	x9, [x29, #-0xc8]
fffffff0270cd0cc: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd0d0: 7900750a     	strh	w10, [x8, #0x3a]
fffffff0270cd0d4: f85303aa     	ldur	x10, [x29, #-0xd0]
fffffff0270cd0d8: aa0803eb     	mov	x11, x8
fffffff0270cd0dc: 78030d6a     	strh	w10, [x11, #0x30]!
fffffff0270cd0e0: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd0e4: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd0e8: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd0ec: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd0f0: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd0f4: 7900650a     	strh	w10, [x8, #0x32]
fffffff0270cd0f8: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd0fc: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd100: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd104: d360fd29     	lsr	x9, x9, #32
fffffff0270cd108: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd10c: 3c9203a0     	stur	q0, [x29, #-0xe0]
fffffff0270cd110: f85283a9     	ldur	x9, [x29, #-0xd8]
fffffff0270cd114: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd118: 7900950a     	strh	w10, [x8, #0x4a]
fffffff0270cd11c: f85203aa     	ldur	x10, [x29, #-0xe0]
fffffff0270cd120: aa0803eb     	mov	x11, x8
fffffff0270cd124: 78040d6a     	strh	w10, [x11, #0x40]!
fffffff0270cd128: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd12c: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd130: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd134: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd138: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd13c: 7900850a     	strh	w10, [x8, #0x42]
fffffff0270cd140: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd144: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd148: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd14c: d360fd29     	lsr	x9, x9, #32
fffffff0270cd150: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd154: 3c9103a0     	stur	q0, [x29, #-0xf0]
fffffff0270cd158: f85183a9     	ldur	x9, [x29, #-0xe8]
fffffff0270cd15c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd160: 7900b50a     	strh	w10, [x8, #0x5a]
fffffff0270cd164: f85103aa     	ldur	x10, [x29, #-0xf0]
fffffff0270cd168: aa0803eb     	mov	x11, x8
fffffff0270cd16c: 78050d6a     	strh	w10, [x11, #0x50]!
fffffff0270cd170: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd174: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd178: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd17c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd180: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd184: 7900a50a     	strh	w10, [x8, #0x52]
fffffff0270cd188: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd18c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd190: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd194: d360fd29     	lsr	x9, x9, #32
fffffff0270cd198: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd19c: 3c9003a0     	stur	q0, [x29, #-0x100]
fffffff0270cd1a0: f85083a9     	ldur	x9, [x29, #-0xf8]
fffffff0270cd1a4: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd1a8: 7900d50a     	strh	w10, [x8, #0x6a]
fffffff0270cd1ac: f85003aa     	ldur	x10, [x29, #-0x100]
fffffff0270cd1b0: aa0803eb     	mov	x11, x8
fffffff0270cd1b4: 78060d6a     	strh	w10, [x11, #0x60]!
fffffff0270cd1b8: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd1bc: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd1c0: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd1c4: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd1c8: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd1cc: 7900c50a     	strh	w10, [x8, #0x62]
fffffff0270cd1d0: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd1d4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd1d8: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd1dc: d360fd29     	lsr	x9, x9, #32
fffffff0270cd1e0: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd1e4: 3d806fe0     	str	q0, [sp, #0x1b0]
fffffff0270cd1e8: f940dfe9     	ldr	x9, [sp, #0x1b8]
fffffff0270cd1ec: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd1f0: 7900f50a     	strh	w10, [x8, #0x7a]
fffffff0270cd1f4: f940dbea     	ldr	x10, [sp, #0x1b0]
fffffff0270cd1f8: aa0803eb     	mov	x11, x8
fffffff0270cd1fc: 78070d6a     	strh	w10, [x11, #0x70]!
fffffff0270cd200: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd204: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd208: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd20c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd210: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd214: 7900e50a     	strh	w10, [x8, #0x72]
fffffff0270cd218: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd21c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd220: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd224: d360fd29     	lsr	x9, x9, #32
fffffff0270cd228: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd22c: 3d806be0     	str	q0, [sp, #0x1a0]
fffffff0270cd230: f940d7e9     	ldr	x9, [sp, #0x1a8]
fffffff0270cd234: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd238: 7901150a     	strh	w10, [x8, #0x8a]
fffffff0270cd23c: f940d3ea     	ldr	x10, [sp, #0x1a0]
fffffff0270cd240: aa0803eb     	mov	x11, x8
fffffff0270cd244: 78080d6a     	strh	w10, [x11, #0x80]!
fffffff0270cd248: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd24c: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd250: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd254: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd258: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd25c: 7901050a     	strh	w10, [x8, #0x82]
fffffff0270cd260: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd264: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd268: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd26c: d360fd29     	lsr	x9, x9, #32
fffffff0270cd270: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd274: 3d8067e0     	str	q0, [sp, #0x190]
fffffff0270cd278: f940cfe9     	ldr	x9, [sp, #0x198]
fffffff0270cd27c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd280: 7901350a     	strh	w10, [x8, #0x9a]
fffffff0270cd284: f940cbea     	ldr	x10, [sp, #0x190]
fffffff0270cd288: aa0803eb     	mov	x11, x8
fffffff0270cd28c: 78090d6a     	strh	w10, [x11, #0x90]!
fffffff0270cd290: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd294: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd298: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd29c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd2a0: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd2a4: 7901250a     	strh	w10, [x8, #0x92]
fffffff0270cd2a8: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd2ac: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd2b0: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd2b4: d360fd29     	lsr	x9, x9, #32
fffffff0270cd2b8: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd2bc: 3d8063e0     	str	q0, [sp, #0x180]
fffffff0270cd2c0: f940c7e9     	ldr	x9, [sp, #0x188]
fffffff0270cd2c4: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd2c8: 7901550a     	strh	w10, [x8, #0xaa]
fffffff0270cd2cc: f940c3ea     	ldr	x10, [sp, #0x180]
fffffff0270cd2d0: aa0803eb     	mov	x11, x8
fffffff0270cd2d4: 780a0d6a     	strh	w10, [x11, #0xa0]!
fffffff0270cd2d8: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd2dc: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd2e0: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd2e4: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd2e8: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd2ec: 7901450a     	strh	w10, [x8, #0xa2]
fffffff0270cd2f0: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd2f4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd2f8: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd2fc: d360fd29     	lsr	x9, x9, #32
fffffff0270cd300: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd304: 3d805fe0     	str	q0, [sp, #0x170]
fffffff0270cd308: f940bfe9     	ldr	x9, [sp, #0x178]
fffffff0270cd30c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd310: 7901750a     	strh	w10, [x8, #0xba]
fffffff0270cd314: f940bbea     	ldr	x10, [sp, #0x170]
fffffff0270cd318: aa0803eb     	mov	x11, x8
fffffff0270cd31c: 780b0d6a     	strh	w10, [x11, #0xb0]!
fffffff0270cd320: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd324: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd328: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd32c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd330: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd334: 7901650a     	strh	w10, [x8, #0xb2]
fffffff0270cd338: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd33c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd340: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd344: d360fd29     	lsr	x9, x9, #32
fffffff0270cd348: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd34c: 3d805be0     	str	q0, [sp, #0x160]
fffffff0270cd350: f940b7e9     	ldr	x9, [sp, #0x168]
fffffff0270cd354: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd358: 7901950a     	strh	w10, [x8, #0xca]
fffffff0270cd35c: f940b3ea     	ldr	x10, [sp, #0x160]
fffffff0270cd360: aa0803eb     	mov	x11, x8
fffffff0270cd364: 780c0d6a     	strh	w10, [x11, #0xc0]!
fffffff0270cd368: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd36c: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd370: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd374: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd378: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd37c: 7901850a     	strh	w10, [x8, #0xc2]
fffffff0270cd380: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd384: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd388: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd38c: d360fd29     	lsr	x9, x9, #32
fffffff0270cd390: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd394: 3d8057e0     	str	q0, [sp, #0x150]
fffffff0270cd398: f940afe9     	ldr	x9, [sp, #0x158]
fffffff0270cd39c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd3a0: 7901b50a     	strh	w10, [x8, #0xda]
fffffff0270cd3a4: f940abea     	ldr	x10, [sp, #0x150]
fffffff0270cd3a8: aa0803eb     	mov	x11, x8
fffffff0270cd3ac: 780d0d6a     	strh	w10, [x11, #0xd0]!
fffffff0270cd3b0: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd3b4: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd3b8: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd3bc: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd3c0: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd3c4: 7901a50a     	strh	w10, [x8, #0xd2]
fffffff0270cd3c8: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd3cc: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd3d0: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd3d4: d360fd29     	lsr	x9, x9, #32
fffffff0270cd3d8: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd3dc: 3d8053e0     	str	q0, [sp, #0x140]
fffffff0270cd3e0: f940a7e9     	ldr	x9, [sp, #0x148]
fffffff0270cd3e4: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd3e8: 7901d50a     	strh	w10, [x8, #0xea]
fffffff0270cd3ec: f940a3ea     	ldr	x10, [sp, #0x140]
fffffff0270cd3f0: aa0803eb     	mov	x11, x8
fffffff0270cd3f4: 780e0d6a     	strh	w10, [x11, #0xe0]!
fffffff0270cd3f8: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd3fc: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd400: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd404: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd408: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd40c: 7901c50a     	strh	w10, [x8, #0xe2]
fffffff0270cd410: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd414: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd418: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd41c: d360fd29     	lsr	x9, x9, #32
fffffff0270cd420: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd424: 3d804fe0     	str	q0, [sp, #0x130]
fffffff0270cd428: f9409fe9     	ldr	x9, [sp, #0x138]
fffffff0270cd42c: d350fd2a     	lsr	x10, x9, #16
fffffff0270cd430: 7901f50a     	strh	w10, [x8, #0xfa]
fffffff0270cd434: f9409bea     	ldr	x10, [sp, #0x130]
fffffff0270cd438: aa0803eb     	mov	x11, x8
fffffff0270cd43c: 780f0d6a     	strh	w10, [x11, #0xf0]!
fffffff0270cd440: d370fd4c     	lsr	x12, x10, #48
fffffff0270cd444: 79000d6c     	strh	w12, [x11, #0x6]
fffffff0270cd448: d360fd4c     	lsr	x12, x10, #32
fffffff0270cd44c: 7900096c     	strh	w12, [x11, #0x4]
fffffff0270cd450: d350fd4a     	lsr	x10, x10, #16
fffffff0270cd454: 7901e50a     	strh	w10, [x8, #0xf2]
fffffff0270cd458: 78008d69     	strh	w9, [x11, #0x8]!
fffffff0270cd45c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd460: 79000d6a     	strh	w10, [x11, #0x6]
fffffff0270cd464: d360fd29     	lsr	x9, x9, #32
fffffff0270cd468: 79000969     	strh	w9, [x11, #0x4]
fffffff0270cd46c: 3d804be0     	str	q0, [sp, #0x120]
fffffff0270cd470: f94093e9     	ldr	x9, [sp, #0x120]
fffffff0270cd474: 79020109     	strh	w9, [x8, #0x100]
fffffff0270cd478: 9104010a     	add	x10, x8, #0x100
fffffff0270cd47c: f94097eb     	ldr	x11, [sp, #0x128]
fffffff0270cd480: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd484: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd488: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd48c: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd490: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd494: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd498: 7902150a     	strh	w10, [x8, #0x10a]
fffffff0270cd49c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd4a0: 79020d0a     	strh	w10, [x8, #0x106]
fffffff0270cd4a4: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd4a8: 7902090a     	strh	w10, [x8, #0x104]
fffffff0270cd4ac: d350fd29     	lsr	x9, x9, #16
fffffff0270cd4b0: 79020509     	strh	w9, [x8, #0x102]
fffffff0270cd4b4: 3d8047e0     	str	q0, [sp, #0x110]
fffffff0270cd4b8: f9408be9     	ldr	x9, [sp, #0x110]
fffffff0270cd4bc: 79022109     	strh	w9, [x8, #0x110]
fffffff0270cd4c0: 9104410a     	add	x10, x8, #0x110
fffffff0270cd4c4: f9408feb     	ldr	x11, [sp, #0x118]
fffffff0270cd4c8: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd4cc: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd4d0: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd4d4: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd4d8: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd4dc: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd4e0: 7902350a     	strh	w10, [x8, #0x11a]
fffffff0270cd4e4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd4e8: 79022d0a     	strh	w10, [x8, #0x116]
fffffff0270cd4ec: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd4f0: 7902290a     	strh	w10, [x8, #0x114]
fffffff0270cd4f4: d350fd29     	lsr	x9, x9, #16
fffffff0270cd4f8: 79022509     	strh	w9, [x8, #0x112]
fffffff0270cd4fc: 3d8043e0     	str	q0, [sp, #0x100]
fffffff0270cd500: f94083e9     	ldr	x9, [sp, #0x100]
fffffff0270cd504: 79024109     	strh	w9, [x8, #0x120]
fffffff0270cd508: 9104810a     	add	x10, x8, #0x120
fffffff0270cd50c: f94087eb     	ldr	x11, [sp, #0x108]
fffffff0270cd510: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd514: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd518: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd51c: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd520: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd524: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd528: 7902550a     	strh	w10, [x8, #0x12a]
fffffff0270cd52c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd530: 79024d0a     	strh	w10, [x8, #0x126]
fffffff0270cd534: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd538: 7902490a     	strh	w10, [x8, #0x124]
fffffff0270cd53c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd540: 79024509     	strh	w9, [x8, #0x122]
fffffff0270cd544: 3d803fe0     	str	q0, [sp, #0xf0]
fffffff0270cd548: f9407be9     	ldr	x9, [sp, #0xf0]
fffffff0270cd54c: 79026109     	strh	w9, [x8, #0x130]
fffffff0270cd550: 9104c10a     	add	x10, x8, #0x130
fffffff0270cd554: f9407feb     	ldr	x11, [sp, #0xf8]
fffffff0270cd558: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd55c: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd560: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd564: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd568: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd56c: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd570: 7902750a     	strh	w10, [x8, #0x13a]
fffffff0270cd574: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd578: 79026d0a     	strh	w10, [x8, #0x136]
fffffff0270cd57c: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd580: 7902690a     	strh	w10, [x8, #0x134]
fffffff0270cd584: d350fd29     	lsr	x9, x9, #16
fffffff0270cd588: 79026509     	strh	w9, [x8, #0x132]
fffffff0270cd58c: 3d803be0     	str	q0, [sp, #0xe0]
fffffff0270cd590: f94073e9     	ldr	x9, [sp, #0xe0]
fffffff0270cd594: 79028109     	strh	w9, [x8, #0x140]
fffffff0270cd598: 9105010a     	add	x10, x8, #0x140
fffffff0270cd59c: f94077eb     	ldr	x11, [sp, #0xe8]
fffffff0270cd5a0: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd5a4: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd5a8: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd5ac: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd5b0: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd5b4: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd5b8: 7902950a     	strh	w10, [x8, #0x14a]
fffffff0270cd5bc: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd5c0: 79028d0a     	strh	w10, [x8, #0x146]
fffffff0270cd5c4: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd5c8: 7902890a     	strh	w10, [x8, #0x144]
fffffff0270cd5cc: d350fd29     	lsr	x9, x9, #16
fffffff0270cd5d0: 79028509     	strh	w9, [x8, #0x142]
fffffff0270cd5d4: 3d8037e0     	str	q0, [sp, #0xd0]
fffffff0270cd5d8: f9406be9     	ldr	x9, [sp, #0xd0]
fffffff0270cd5dc: 7902a109     	strh	w9, [x8, #0x150]
fffffff0270cd5e0: 9105410a     	add	x10, x8, #0x150
fffffff0270cd5e4: f9406feb     	ldr	x11, [sp, #0xd8]
fffffff0270cd5e8: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd5ec: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd5f0: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd5f4: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd5f8: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd5fc: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd600: 7902b50a     	strh	w10, [x8, #0x15a]
fffffff0270cd604: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd608: 7902ad0a     	strh	w10, [x8, #0x156]
fffffff0270cd60c: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd610: 7902a90a     	strh	w10, [x8, #0x154]
fffffff0270cd614: d350fd29     	lsr	x9, x9, #16
fffffff0270cd618: 7902a509     	strh	w9, [x8, #0x152]
fffffff0270cd61c: 3d8033e0     	str	q0, [sp, #0xc0]
fffffff0270cd620: f94063e9     	ldr	x9, [sp, #0xc0]
fffffff0270cd624: 7902c109     	strh	w9, [x8, #0x160]
fffffff0270cd628: 9105810a     	add	x10, x8, #0x160
fffffff0270cd62c: f94067eb     	ldr	x11, [sp, #0xc8]
fffffff0270cd630: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd634: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd638: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd63c: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd640: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd644: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd648: 7902d50a     	strh	w10, [x8, #0x16a]
fffffff0270cd64c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd650: 7902cd0a     	strh	w10, [x8, #0x166]
fffffff0270cd654: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd658: 7902c90a     	strh	w10, [x8, #0x164]
fffffff0270cd65c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd660: 7902c509     	strh	w9, [x8, #0x162]
fffffff0270cd664: 3d802fe0     	str	q0, [sp, #0xb0]
fffffff0270cd668: f9405be9     	ldr	x9, [sp, #0xb0]
fffffff0270cd66c: 7902e109     	strh	w9, [x8, #0x170]
fffffff0270cd670: 9105c10a     	add	x10, x8, #0x170
fffffff0270cd674: f9405feb     	ldr	x11, [sp, #0xb8]
fffffff0270cd678: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd67c: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd680: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd684: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd688: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd68c: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd690: 7902f50a     	strh	w10, [x8, #0x17a]
fffffff0270cd694: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd698: 7902ed0a     	strh	w10, [x8, #0x176]
fffffff0270cd69c: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd6a0: 7902e90a     	strh	w10, [x8, #0x174]
fffffff0270cd6a4: d350fd29     	lsr	x9, x9, #16
fffffff0270cd6a8: 7902e509     	strh	w9, [x8, #0x172]
fffffff0270cd6ac: 3d802be0     	str	q0, [sp, #0xa0]
fffffff0270cd6b0: f94053e9     	ldr	x9, [sp, #0xa0]
fffffff0270cd6b4: 79030109     	strh	w9, [x8, #0x180]
fffffff0270cd6b8: 9106010a     	add	x10, x8, #0x180
fffffff0270cd6bc: f94057eb     	ldr	x11, [sp, #0xa8]
fffffff0270cd6c0: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd6c4: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd6c8: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd6cc: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd6d0: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd6d4: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd6d8: 7903150a     	strh	w10, [x8, #0x18a]
fffffff0270cd6dc: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd6e0: 79030d0a     	strh	w10, [x8, #0x186]
fffffff0270cd6e4: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd6e8: 7903090a     	strh	w10, [x8, #0x184]
fffffff0270cd6ec: d350fd29     	lsr	x9, x9, #16
fffffff0270cd6f0: 79030509     	strh	w9, [x8, #0x182]
fffffff0270cd6f4: 3d8027e0     	str	q0, [sp, #0x90]
fffffff0270cd6f8: f9404be9     	ldr	x9, [sp, #0x90]
fffffff0270cd6fc: 79032109     	strh	w9, [x8, #0x190]
fffffff0270cd700: 9106410a     	add	x10, x8, #0x190
fffffff0270cd704: f9404feb     	ldr	x11, [sp, #0x98]
fffffff0270cd708: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd70c: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd710: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd714: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd718: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd71c: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd720: 7903350a     	strh	w10, [x8, #0x19a]
fffffff0270cd724: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd728: 79032d0a     	strh	w10, [x8, #0x196]
fffffff0270cd72c: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd730: 7903290a     	strh	w10, [x8, #0x194]
fffffff0270cd734: d350fd29     	lsr	x9, x9, #16
fffffff0270cd738: 79032509     	strh	w9, [x8, #0x192]
fffffff0270cd73c: 3d8023e0     	str	q0, [sp, #0x80]
fffffff0270cd740: f94043e9     	ldr	x9, [sp, #0x80]
fffffff0270cd744: 79034109     	strh	w9, [x8, #0x1a0]
fffffff0270cd748: 9106810a     	add	x10, x8, #0x1a0
fffffff0270cd74c: f94047eb     	ldr	x11, [sp, #0x88]
fffffff0270cd750: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd754: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd758: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd75c: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd760: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd764: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd768: 7903550a     	strh	w10, [x8, #0x1aa]
fffffff0270cd76c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd770: 79034d0a     	strh	w10, [x8, #0x1a6]
fffffff0270cd774: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd778: 7903490a     	strh	w10, [x8, #0x1a4]
fffffff0270cd77c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd780: 79034509     	strh	w9, [x8, #0x1a2]
fffffff0270cd784: 3d801fe0     	str	q0, [sp, #0x70]
fffffff0270cd788: f9403be9     	ldr	x9, [sp, #0x70]
fffffff0270cd78c: 79036109     	strh	w9, [x8, #0x1b0]
fffffff0270cd790: 9106c10a     	add	x10, x8, #0x1b0
fffffff0270cd794: f9403feb     	ldr	x11, [sp, #0x78]
fffffff0270cd798: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd79c: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd7a0: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd7a4: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd7a8: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd7ac: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd7b0: 7903750a     	strh	w10, [x8, #0x1ba]
fffffff0270cd7b4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd7b8: 79036d0a     	strh	w10, [x8, #0x1b6]
fffffff0270cd7bc: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd7c0: 7903690a     	strh	w10, [x8, #0x1b4]
fffffff0270cd7c4: d350fd29     	lsr	x9, x9, #16
fffffff0270cd7c8: 79036509     	strh	w9, [x8, #0x1b2]
fffffff0270cd7cc: 3d801be0     	str	q0, [sp, #0x60]
fffffff0270cd7d0: f94033e9     	ldr	x9, [sp, #0x60]
fffffff0270cd7d4: 79038109     	strh	w9, [x8, #0x1c0]
fffffff0270cd7d8: 9107010a     	add	x10, x8, #0x1c0
fffffff0270cd7dc: f94037eb     	ldr	x11, [sp, #0x68]
fffffff0270cd7e0: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd7e4: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd7e8: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd7ec: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd7f0: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd7f4: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd7f8: 7903950a     	strh	w10, [x8, #0x1ca]
fffffff0270cd7fc: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd800: 79038d0a     	strh	w10, [x8, #0x1c6]
fffffff0270cd804: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd808: 7903890a     	strh	w10, [x8, #0x1c4]
fffffff0270cd80c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd810: 79038509     	strh	w9, [x8, #0x1c2]
fffffff0270cd814: 3d8017e0     	str	q0, [sp, #0x50]
fffffff0270cd818: f9402be9     	ldr	x9, [sp, #0x50]
fffffff0270cd81c: 7903a109     	strh	w9, [x8, #0x1d0]
fffffff0270cd820: 9107410a     	add	x10, x8, #0x1d0
fffffff0270cd824: f9402feb     	ldr	x11, [sp, #0x58]
fffffff0270cd828: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd82c: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd830: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd834: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd838: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd83c: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd840: 7903b50a     	strh	w10, [x8, #0x1da]
fffffff0270cd844: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd848: 7903ad0a     	strh	w10, [x8, #0x1d6]
fffffff0270cd84c: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd850: 7903a90a     	strh	w10, [x8, #0x1d4]
fffffff0270cd854: d350fd29     	lsr	x9, x9, #16
fffffff0270cd858: 7903a509     	strh	w9, [x8, #0x1d2]
fffffff0270cd85c: 3d8013e0     	str	q0, [sp, #0x40]
fffffff0270cd860: f94023e9     	ldr	x9, [sp, #0x40]
fffffff0270cd864: 7903c109     	strh	w9, [x8, #0x1e0]
fffffff0270cd868: 9107810a     	add	x10, x8, #0x1e0
fffffff0270cd86c: f94027eb     	ldr	x11, [sp, #0x48]
fffffff0270cd870: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd874: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd878: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd87c: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd880: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd884: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd888: 7903d50a     	strh	w10, [x8, #0x1ea]
fffffff0270cd88c: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd890: 7903cd0a     	strh	w10, [x8, #0x1e6]
fffffff0270cd894: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd898: 7903c90a     	strh	w10, [x8, #0x1e4]
fffffff0270cd89c: d350fd29     	lsr	x9, x9, #16
fffffff0270cd8a0: 7903c509     	strh	w9, [x8, #0x1e2]
fffffff0270cd8a4: 3d800fe0     	str	q0, [sp, #0x30]
fffffff0270cd8a8: f9401be9     	ldr	x9, [sp, #0x30]
fffffff0270cd8ac: 7903e109     	strh	w9, [x8, #0x1f0]
fffffff0270cd8b0: 9107c10a     	add	x10, x8, #0x1f0
fffffff0270cd8b4: f9401feb     	ldr	x11, [sp, #0x38]
fffffff0270cd8b8: 78008d4b     	strh	w11, [x10, #0x8]!
fffffff0270cd8bc: d370fd6c     	lsr	x12, x11, #48
fffffff0270cd8c0: 79000d4c     	strh	w12, [x10, #0x6]
fffffff0270cd8c4: d360fd6c     	lsr	x12, x11, #32
fffffff0270cd8c8: 7900094c     	strh	w12, [x10, #0x4]
fffffff0270cd8cc: d350fd6a     	lsr	x10, x11, #16
fffffff0270cd8d0: 7903f50a     	strh	w10, [x8, #0x1fa]
fffffff0270cd8d4: d370fd2a     	lsr	x10, x9, #48
fffffff0270cd8d8: 7903ed0a     	strh	w10, [x8, #0x1f6]
fffffff0270cd8dc: d360fd2a     	lsr	x10, x9, #32
fffffff0270cd8e0: 7903e90a     	strh	w10, [x8, #0x1f4]
fffffff0270cd8e4: d350fd29     	lsr	x9, x9, #16
fffffff0270cd8e8: 7903e509     	strh	w9, [x8, #0x1f2]
fffffff0270cd8ec: f0fffe08     	adrp	x8, 0xfffffff027090000
fffffff0270cd8f0: f9430113     	ldr	x19, [x8, #0x600]
fffffff0270cd8f4: b4001dd3     	cbz	x19, 0xfffffff0270cdcac <__start+0x2d924>
fffffff0270cd8f8: f81b83bf     	stur	xzr, [x29, #-0x48]
fffffff0270cd8fc: 90fffa34     	adrp	x20, 0xfffffff027011000
fffffff0270cd900: 913f3694     	add	x20, x20, #0xfcd
fffffff0270cd904: d10123a3     	sub	x3, x29, #0x48
fffffff0270cd908: aa1303e0     	mov	x0, x19
fffffff0270cd90c: d2800001     	mov	x1, #0x0        ; =0
fffffff0270cd910: aa1403e2     	mov	x2, x20
fffffff0270cd914: 97ff9183     	bl	0xfffffff0270b1f20 <__start+0x11b98>
fffffff0270cd918: 7100041f     	cmp	w0, #0x1
fffffff0270cd91c: 54001dc1     	b.ne	0xfffffff0270cdcd4 <__start+0x2d94c>
fffffff0270cd920: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270cd924: b81ac3bf     	stur	wzr, [x29, #-0x54]
fffffff0270cd928: f85b83b5     	ldur	x21, [x29, #-0x48]
fffffff0270cd92c: a9401664     	ldp	x4, x5, [x19]
fffffff0270cd930: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cd934: 91365021     	add	x1, x1, #0xd94
fffffff0270cd938: d10143a2     	sub	x2, x29, #0x50
fffffff0270cd93c: d10153a3     	sub	x3, x29, #0x54
fffffff0270cd940: aa1503e0     	mov	x0, x21
fffffff0270cd944: 97ff91fd     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cd948: 7100041f     	cmp	w0, #0x1
fffffff0270cd94c: 54000121     	b.ne	0xfffffff0270cd970 <__start+0x2d5e8>
fffffff0270cd950: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270cd954: 71000d1f     	cmp	w8, #0x3
fffffff0270cd958: 54001da9     	b.ls	0xfffffff0270cdd0c <__start+0x2d984>
fffffff0270cd95c: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270cd960: 39400108     	ldrb	w8, [x8]
fffffff0270cd964: 12000108     	and	w8, w8, #0x1
fffffff0270cd968: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cd96c: 390da128     	strb	w8, [x9, #0x368]
fffffff0270cd970: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270cd974: b81ac3bf     	stur	wzr, [x29, #-0x54]
fffffff0270cd978: a9401664     	ldp	x4, x5, [x19]
fffffff0270cd97c: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cd980: 91376421     	add	x1, x1, #0xdd9
fffffff0270cd984: d10143a2     	sub	x2, x29, #0x50
fffffff0270cd988: d10153a3     	sub	x3, x29, #0x54
fffffff0270cd98c: aa1503e0     	mov	x0, x21
fffffff0270cd990: 97ff91ea     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cd994: d2800014     	mov	x20, #0x0       ; =0
fffffff0270cd998: 7100041f     	cmp	w0, #0x1
fffffff0270cd99c: 54001201     	b.ne	0xfffffff0270cdbdc <__start+0x2d854>
fffffff0270cd9a0: 52800028     	mov	w8, #0x1        ; =1
fffffff0270cd9a4: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cd9a8: 390da528     	strb	w8, [x9, #0x369]
fffffff0270cd9ac: a9401664     	ldp	x4, x5, [x19]
fffffff0270cd9b0: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cd9b4: 9137bc21     	add	x1, x1, #0xdef
fffffff0270cd9b8: d10143a2     	sub	x2, x29, #0x50
fffffff0270cd9bc: d10153a3     	sub	x3, x29, #0x54
fffffff0270cd9c0: aa1503e0     	mov	x0, x21
fffffff0270cd9c4: 97ff91dd     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cd9c8: 7100041f     	cmp	w0, #0x1
fffffff0270cd9cc: 54000581     	b.ne	0xfffffff0270cda7c <__start+0x2d6f4>
fffffff0270cd9d0: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270cd9d4: 34001b08     	cbz	w8, 0xfffffff0270cdd34 <__start+0x2d9ac>
fffffff0270cd9d8: 52955569     	mov	w9, #0xaaab     ; =43691
fffffff0270cd9dc: 72b55549     	movk	w9, #0xaaaa, lsl #16
fffffff0270cd9e0: 9ba97d09     	umull	x9, w8, w9
fffffff0270cd9e4: d362fd29     	lsr	x9, x9, #34
fffffff0270cd9e8: 531f792a     	lsl	w10, w9, #1
fffffff0270cd9ec: 4b090d4a     	sub	w10, w10, w9, lsl #3
fffffff0270cd9f0: 4b0803eb     	neg	w11, w8
fffffff0270cd9f4: 6b0b015f     	cmp	w10, w11
fffffff0270cd9f8: 540019e1     	b.ne	0xfffffff0270cdd34 <__start+0x2d9ac>
fffffff0270cd9fc: 900001b6     	adrp	x22, 0xfffffff027101000
fffffff0270cda00: b9036ec9     	str	w9, [x22, #0x36c]
fffffff0270cda04: 7100151f     	cmp	w8, #0x5
fffffff0270cda08: 54001aa9     	b.ls	0xfffffff0270cdd5c <__start+0x2d9d4>
fffffff0270cda0c: 5288004a     	mov	w10, #0x4002    ; =16386
fffffff0270cda10: 6b0a011f     	cmp	w8, w10
fffffff0270cda14: 54001b82     	b.hs	0xfffffff0270cdd84 <__start+0x2d9fc>
fffffff0270cda18: 528000c8     	mov	w8, #0x6        ; =6
fffffff0270cda1c: 9ba87d34     	umull	x20, w9, w8
fffffff0270cda20: 900001b5     	adrp	x21, 0xfffffff027101000
fffffff0270cda24: f941b2a8     	ldr	x8, [x21, #0x360]
fffffff0270cda28: b4001c68     	cbz	x8, 0xfffffff0270cddb4 <__start+0x2da2c>
fffffff0270cda2c: 8b140109     	add	x9, x8, x20
fffffff0270cda30: f140113f     	cmp	x9, #0x4, lsl #12 ; =0x4000
fffffff0270cda34: 54001c08     	b.hi	0xfffffff0270cddb4 <__start+0x2da2c>
fffffff0270cda38: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cda3c: f941ad20     	ldr	x0, [x9, #0x358]
fffffff0270cda40: aa1403e2     	mov	x2, x20
fffffff0270cda44: 8b080000     	add	x0, x0, x8
fffffff0270cda48: 8b140108     	add	x8, x8, x20
fffffff0270cda4c: f901b2a8     	str	x8, [x21, #0x360]
fffffff0270cda50: 900001a8     	adrp	x8, 0xfffffff027101000
fffffff0270cda54: f901b900     	str	x0, [x8, #0x370]
fffffff0270cda58: f85b03a1     	ldur	x1, [x29, #-0x50]
fffffff0270cda5c: 97ff66a4     	bl	0xfffffff0270a74ec <__start+0x7164>
fffffff0270cda60: d2800014     	mov	x20, #0x0       ; =0
fffffff0270cda64: 900001a8     	adrp	x8, 0xfffffff027101000
fffffff0270cda68: 390de11f     	strb	wzr, [x8, #0x378]
fffffff0270cda6c: 52800028     	mov	w8, #0x1        ; =1
fffffff0270cda70: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cda74: 390de528     	strb	w8, [x9, #0x379]
fffffff0270cda78: 14000059     	b	0xfffffff0270cdbdc <__start+0x2d854>
fffffff0270cda7c: a9401664     	ldp	x4, x5, [x19]
fffffff0270cda80: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cda84: 91391821     	add	x1, x1, #0xe46
fffffff0270cda88: d10143a2     	sub	x2, x29, #0x50
fffffff0270cda8c: d10153a3     	sub	x3, x29, #0x54
fffffff0270cda90: aa1503e0     	mov	x0, x21
fffffff0270cda94: 97ff91a9     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cda98: 7100041f     	cmp	w0, #0x1
fffffff0270cda9c: 54000101     	b.ne	0xfffffff0270cdabc <__start+0x2d734>
fffffff0270cdaa0: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270cdaa4: 71000d1f     	cmp	w8, #0x3
fffffff0270cdaa8: 54001989     	b.ls	0xfffffff0270cddd8 <__start+0x2da50>
fffffff0270cdaac: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270cdab0: b9400108     	ldr	w8, [x8]
fffffff0270cdab4: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cdab8: b9037d28     	str	w8, [x9, #0x37c]
fffffff0270cdabc: a9401664     	ldp	x4, x5, [x19]
fffffff0270cdac0: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cdac4: 913aa421     	add	x1, x1, #0xea9
fffffff0270cdac8: d10143a2     	sub	x2, x29, #0x50
fffffff0270cdacc: d10153a3     	sub	x3, x29, #0x54
fffffff0270cdad0: aa1503e0     	mov	x0, x21
fffffff0270cdad4: 97ff9199     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cdad8: 7100041f     	cmp	w0, #0x1
fffffff0270cdadc: 54000161     	b.ne	0xfffffff0270cdb08 <__start+0x2d780>
fffffff0270cdae0: b85ac3a8     	ldur	w8, [x29, #-0x54]
fffffff0270cdae4: 7100211f     	cmp	w8, #0x8
fffffff0270cdae8: 540018c1     	b.ne	0xfffffff0270cde00 <__start+0x2da78>
fffffff0270cdaec: f85b03a8     	ldur	x8, [x29, #-0x50]
fffffff0270cdaf0: f9400100     	ldr	x0, [x8]
fffffff0270cdaf4: 52800021     	mov	w1, #0x1        ; =1
fffffff0270cdaf8: 52800002     	mov	w2, #0x0        ; =0
fffffff0270cdafc: 94004e45     	bl	0xfffffff0270e1410 <__start+0x41088>
fffffff0270cdb00: aa0003f4     	mov	x20, x0
fffffff0270cdb04: 14000002     	b	0xfffffff0270cdb0c <__start+0x2d784>
fffffff0270cdb08: d2800014     	mov	x20, #0x0       ; =0
fffffff0270cdb0c: a9401664     	ldp	x4, x5, [x19]
fffffff0270cdb10: d0fff9e1     	adrp	x1, 0xfffffff02700b000
fffffff0270cdb14: 913be821     	add	x1, x1, #0xefa
fffffff0270cdb18: d10143a2     	sub	x2, x29, #0x50
fffffff0270cdb1c: d10153a3     	sub	x3, x29, #0x54
fffffff0270cdb20: aa1503e0     	mov	x0, x21
fffffff0270cdb24: 97ff9185     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cdb28: 7100041f     	cmp	w0, #0x1
fffffff0270cdb2c: 54000581     	b.ne	0xfffffff0270cdbdc <__start+0x2d854>
fffffff0270cdb30: 900001b5     	adrp	x21, 0xfffffff027101000
fffffff0270cdb34: b9437ea8     	ldr	w8, [x21, #0x37c]
fffffff0270cdb38: b85ac3a9     	ldur	w9, [x29, #-0x54]
fffffff0270cdb3c: eb08113f     	cmp	x9, x8, lsl #4
fffffff0270cdb40: 54001741     	b.ne	0xfffffff0270cde28 <__start+0x2daa0>
fffffff0270cdb44: 340010c8     	cbz	w8, 0xfffffff0270cdd5c <__start+0x2d9d4>
fffffff0270cdb48: 710aad1f     	cmp	w8, #0x2ab
fffffff0270cdb4c: 540011c2     	b.hs	0xfffffff0270cdd84 <__start+0x2d9fc>
fffffff0270cdb50: f85b03b6     	ldur	x22, [x29, #-0x50]
fffffff0270cdb54: 8b080508     	add	x8, x8, x8, lsl #1
fffffff0270cdb58: d37df108     	lsl	x8, x8, #3
fffffff0270cdb5c: 900001b7     	adrp	x23, 0xfffffff027101000
fffffff0270cdb60: f941b2e9     	ldr	x9, [x23, #0x360]
fffffff0270cdb64: b4001769     	cbz	x9, 0xfffffff0270cde50 <__start+0x2dac8>
fffffff0270cdb68: 8b08012a     	add	x10, x9, x8
fffffff0270cdb6c: f140115f     	cmp	x10, #0x4, lsl #12 ; =0x4000
fffffff0270cdb70: 54001708     	b.hi	0xfffffff0270cde50 <__start+0x2dac8>
fffffff0270cdb74: 900001a8     	adrp	x8, 0xfffffff027101000
fffffff0270cdb78: f941ad08     	ldr	x8, [x8, #0x358]
fffffff0270cdb7c: 8b090100     	add	x0, x8, x9
fffffff0270cdb80: f901b2ea     	str	x10, [x23, #0x360]
fffffff0270cdb84: 900001a8     	adrp	x8, 0xfffffff027101000
fffffff0270cdb88: f901c100     	str	x0, [x8, #0x380]
fffffff0270cdb8c: d2800008     	mov	x8, #0x0        ; =0
fffffff0270cdb90: 8b0812c9     	add	x9, x22, x8, lsl #4
fffffff0270cdb94: ca0902d0     	eor	x16, x22, x9
fffffff0270cdb98: f24a261f     	tst	x16, #0xffc0000000000000
fffffff0270cdb9c: 54000040     	b.eq	0xfffffff0270cdba4 <__start+0x2d81c>
fffffff0270cdba0: f2f91449     	movk	x9, #0xc8a2, lsl #48
fffffff0270cdba4: f940012a     	ldr	x10, [x9]
fffffff0270cdba8: 8b08050b     	add	x11, x8, x8, lsl #1
fffffff0270cdbac: 8b0b0c0c     	add	x12, x0, x11, lsl #3
fffffff0270cdbb0: ca0c0010     	eor	x16, x0, x12
fffffff0270cdbb4: f24a261f     	tst	x16, #0xffc0000000000000
fffffff0270cdbb8: 54000040     	b.eq	0xfffffff0270cdbc0 <__start+0x2d838>
fffffff0270cdbbc: f2f9144c     	movk	x12, #0xc8a2, lsl #48
fffffff0270cdbc0: f900018a     	str	x10, [x12]
fffffff0270cdbc4: b9400929     	ldr	w9, [x9, #0x8]
fffffff0270cdbc8: b9000989     	str	w9, [x12, #0x8]
fffffff0270cdbcc: 91000508     	add	x8, x8, #0x1
fffffff0270cdbd0: b9437ea9     	ldr	w9, [x21, #0x37c]
fffffff0270cdbd4: eb09011f     	cmp	x8, x9
fffffff0270cdbd8: 54fffdc3     	b.lo	0xfffffff0270cdb90 <__start+0x2d808>
fffffff0270cdbdc: f81a03bf     	stur	xzr, [x29, #-0x60]
fffffff0270cdbe0: f0fffa35     	adrp	x21, 0xfffffff027014000
fffffff0270cdbe4: 91029eb5     	add	x21, x21, #0xa7
fffffff0270cdbe8: d10183a3     	sub	x3, x29, #0x60
fffffff0270cdbec: aa1303e0     	mov	x0, x19
fffffff0270cdbf0: d2800001     	mov	x1, #0x0        ; =0
fffffff0270cdbf4: aa1503e2     	mov	x2, x21
fffffff0270cdbf8: 97ff90ca     	bl	0xfffffff0270b1f20 <__start+0x11b98>
fffffff0270cdbfc: 7100041f     	cmp	w0, #0x1
fffffff0270cdc00: 54000701     	b.ne	0xfffffff0270cdce0 <__start+0x2d958>
fffffff0270cdc04: f85a03a8     	ldur	x8, [x29, #-0x60]
fffffff0270cdc08: b5000048     	cbnz	x8, 0xfffffff0270cdc10 <__start+0x2d888>
fffffff0270cdc0c: f9400268     	ldr	x8, [x19]
fffffff0270cdc10: a937a3a8     	stp	x8, x8, [x29, #-0x88]
fffffff0270cdc14: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
fffffff0270cdc18: f81983bf     	stur	xzr, [x29, #-0x68]
fffffff0270cdc1c: d0fff9f5     	adrp	x21, 0xfffffff02700b000
fffffff0270cdc20: 913d86b5     	add	x21, x21, #0xf61
fffffff0270cdc24: d0fff9f6     	adrp	x22, 0xfffffff02700b000
fffffff0270cdc28: 913db2d6     	add	x22, x22, #0xf6c
fffffff0270cdc2c: f81703bf     	stur	xzr, [x29, #-0x90]
fffffff0270cdc30: d10223a1     	sub	x1, x29, #0x88
fffffff0270cdc34: d10243a2     	sub	x2, x29, #0x90
fffffff0270cdc38: aa1303e0     	mov	x0, x19
fffffff0270cdc3c: 97ff91b0     	bl	0xfffffff0270b22fc <__start+0x11f74>
fffffff0270cdc40: 34000280     	cbz	w0, 0xfffffff0270cdc90 <__start+0x2d908>
fffffff0270cdc44: f81b03bf     	stur	xzr, [x29, #-0x50]
fffffff0270cdc48: f85703b7     	ldur	x23, [x29, #-0x90]
fffffff0270cdc4c: a9401664     	ldp	x4, x5, [x19]
fffffff0270cdc50: d10143a2     	sub	x2, x29, #0x50
fffffff0270cdc54: d10153a3     	sub	x3, x29, #0x54
fffffff0270cdc58: aa1703e0     	mov	x0, x23
fffffff0270cdc5c: aa1503e1     	mov	x1, x21
fffffff0270cdc60: 97ff9136     	bl	0xfffffff0270b2138 <__start+0x11db0>
fffffff0270cdc64: 7100041f     	cmp	w0, #0x1
fffffff0270cdc68: 54fffe41     	b.ne	0xfffffff0270cdc30 <__start+0x2d8a8>
fffffff0270cdc6c: f85b03a0     	ldur	x0, [x29, #-0x50]
fffffff0270cdc70: aa1603e1     	mov	x1, x22
fffffff0270cdc74: 97ff6666     	bl	0xfffffff0270a760c <__start+0x7284>
fffffff0270cdc78: 35fffdc0     	cbnz	w0, 0xfffffff0270cdc30 <__start+0x2d8a8>
fffffff0270cdc7c: aa1303e0     	mov	x0, x19
fffffff0270cdc80: aa1703e1     	mov	x1, x23
fffffff0270cdc84: aa1403e2     	mov	x2, x20
fffffff0270cdc88: 9400007d     	bl	0xfffffff0270cde7c <__start+0x2daf4>
fffffff0270cdc8c: 17ffffe9     	b	0xfffffff0270cdc30 <__start+0x2d8a8>
fffffff0270cdc90: 910a03ff     	add	sp, sp, #0x280
fffffff0270cdc94: a9447bfd     	ldp	x29, x30, [sp, #0x40]
fffffff0270cdc98: a9434ff4     	ldp	x20, x19, [sp, #0x30]
fffffff0270cdc9c: a94257f6     	ldp	x22, x21, [sp, #0x20]
fffffff0270cdca0: a9415ff8     	ldp	x24, x23, [sp, #0x10]
fffffff0270cdca4: a8c56ffc     	ldp	x28, x27, [sp], #0x50
fffffff0270cdca8: d65f0fff     	retab
fffffff0270cdcac: 52816468     	mov	w8, #0xb23      ; =2851
fffffff0270cdcb0: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdcb4: 91355929     	add	x9, x9, #0xd56
fffffff0270cdcb8: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdcbc: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdcc0: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdcc4: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdcc8: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cdccc: 9134b000     	add	x0, x0, #0xd2c
fffffff0270cdcd0: 94009f27     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cdcd4: a90253e0     	stp	x0, x20, [sp, #0x20]
fffffff0270cdcd8: 52816508     	mov	w8, #0xb28      ; =2856
fffffff0270cdcdc: 14000003     	b	0xfffffff0270cdce8 <__start+0x2d960>
fffffff0270cdce0: a90257e0     	stp	x0, x21, [sp, #0x20]
fffffff0270cdce4: 52817008     	mov	w8, #0xb80      ; =2944
fffffff0270cdce8: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdcec: 91355929     	add	x9, x9, #0xd56
fffffff0270cdcf0: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdcf4: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdcf8: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdcfc: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdd00: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cdd04: 9135a800     	add	x0, x0, #0xd6a
fffffff0270cdd08: 94009f19     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cdd0c: 528165e8     	mov	w8, #0xb2f      ; =2863
fffffff0270cdd10: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdd14: 91355929     	add	x9, x9, #0xd56
fffffff0270cdd18: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdd1c: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdd20: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdd24: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdd28: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cdd2c: 91368800     	add	x0, x0, #0xda2
fffffff0270cdd30: 94009f0f     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cdd34: 52816848     	mov	w8, #0xb42      ; =2882
fffffff0270cdd38: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdd3c: 91355929     	add	x9, x9, #0xd56
fffffff0270cdd40: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdd44: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdd48: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdd4c: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdd50: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cdd54: 91381800     	add	x0, x0, #0xe06
fffffff0270cdd58: 94009f05     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cdd5c: 528055c8     	mov	w8, #0x2ae      ; =686
fffffff0270cdd60: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdd64: 9107fd29     	add	x9, x9, #0x1ff
fffffff0270cdd68: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdd6c: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdd70: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdd74: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdd78: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cdd7c: 91072800     	add	x0, x0, #0x1ca
fffffff0270cdd80: 94009efb     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cdd84: 52880008     	mov	w8, #0x4000     ; =16384
fffffff0270cdd88: f90013e8     	str	x8, [sp, #0x20]
fffffff0270cdd8c: 528056a8     	mov	w8, #0x2b5      ; =693
fffffff0270cdd90: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdd94: 9107fd29     	add	x9, x9, #0x1ff
fffffff0270cdd98: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdd9c: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cdda0: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cdda4: a9002be9     	stp	x9, x10, [sp]
fffffff0270cdda8: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cddac: 91087000     	add	x0, x0, #0x21c
fffffff0270cddb0: 94009eef     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cddb4: 52800020     	mov	w0, #0x1        ; =1
fffffff0270cddb8: 94004d20     	bl	0xfffffff0270e1238 <__start+0x40eb0>
fffffff0270cddbc: d2800008     	mov	x8, #0x0        ; =0
fffffff0270cddc0: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cddc4: f901ad20     	str	x0, [x9, #0x358]
fffffff0270cddc8: b9436ec9     	ldr	w9, [x22, #0x36c]
fffffff0270cddcc: 8b090529     	add	x9, x9, x9, lsl #1
fffffff0270cddd0: d37ff922     	lsl	x2, x9, #1
fffffff0270cddd4: 17ffff1c     	b	0xfffffff0270cda44 <__start+0x2d6bc>
fffffff0270cddd8: 52816a48     	mov	w8, #0xb52      ; =2898
fffffff0270cdddc: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cdde0: 91355929     	add	x9, x9, #0xd56
fffffff0270cdde4: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cdde8: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cddec: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cddf0: a9002be9     	stp	x9, x10, [sp]
fffffff0270cddf4: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cddf8: 91398c00     	add	x0, x0, #0xe63
fffffff0270cddfc: 94009edc     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cde00: 52816b48     	mov	w8, #0xb5a      ; =2906
fffffff0270cde04: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cde08: 91355929     	add	x9, x9, #0xd56
fffffff0270cde0c: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cde10: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cde14: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cde18: a9002be9     	stp	x9, x10, [sp]
fffffff0270cde1c: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cde20: 913af400     	add	x0, x0, #0xebd
fffffff0270cde24: 94009ed2     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cde28: 52816cc8     	mov	w8, #0xb66      ; =2918
fffffff0270cde2c: d0fff9e9     	adrp	x9, 0xfffffff02700b000
fffffff0270cde30: 91355929     	add	x9, x9, #0xd56
fffffff0270cde34: d0fff9ea     	adrp	x10, 0xfffffff02700b000
fffffff0270cde38: 91035d4a     	add	x10, x10, #0xd7
fffffff0270cde3c: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff0270cde40: a9002be9     	stp	x9, x10, [sp]
fffffff0270cde44: d0fff9e0     	adrp	x0, 0xfffffff02700b000
fffffff0270cde48: 913c6400     	add	x0, x0, #0xf19
fffffff0270cde4c: 94009ec8     	bl	0xfffffff0270f596c <__start+0x555e4>
fffffff0270cde50: 52800020     	mov	w0, #0x1        ; =1
fffffff0270cde54: aa0803f8     	mov	x24, x8
fffffff0270cde58: 94004cf8     	bl	0xfffffff0270e1238 <__start+0x40eb0>
fffffff0270cde5c: 900001a8     	adrp	x8, 0xfffffff027101000
fffffff0270cde60: f901ad00     	str	x0, [x8, #0x358]
fffffff0270cde64: b9437ea8     	ldr	w8, [x21, #0x37c]
fffffff0270cde68: f901b2f8     	str	x24, [x23, #0x360]
fffffff0270cde6c: 900001a9     	adrp	x9, 0xfffffff027101000
fffffff0270cde70: f901c120     	str	x0, [x9, #0x380]
fffffff0270cde74: 35ffe8c8     	cbnz	w8, 0xfffffff0270cdb8c <__start+0x2d804>
fffffff0270cde78: 17ffff59     	b	0xfffffff0270cdbdc <__start+0x2d854>
fffffff0270cde7c: d503237f     	pacibsp
