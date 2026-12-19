
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6ccf0c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv>:
2bd6ccf0c: 7f 23 03 d5 	hint	#27
2bd6ccf10: ff 43 03 d1 	sub	sp, sp, #208
2bd6ccf14: fc 6f 07 a9 	stp	x28, x27, [sp, #112]
2bd6ccf18: fa 67 08 a9 	stp	x26, x25, [sp, #128]
2bd6ccf1c: f8 5f 09 a9 	stp	x24, x23, [sp, #144]
2bd6ccf20: f6 57 0a a9 	stp	x22, x21, [sp, #160]
2bd6ccf24: f4 4f 0b a9 	stp	x20, x19, [sp, #176]
2bd6ccf28: fd 7b 0c a9 	stp	x29, x30, [sp, #192]
2bd6ccf2c: fd 03 03 91 	add	x29, sp, #192
2bd6ccf30: f6 03 03 aa 	mov	x22, x3
2bd6ccf34: f5 03 02 aa 	mov	x21, x2
2bd6ccf38: f4 03 01 aa 	mov	x20, x1
2bd6ccf3c: f3 03 00 aa 	mov	x19, x0
2bd6ccf40: bf c3 1a b8 	stur	wzr, [x29, #-84]
2bd6ccf44: 00 07 00 b4 	cbz	x0, 0x2bd6cd024 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x118>
2bd6ccf48: f4 06 00 b4 	cbz	x20, 0x2bd6cd024 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x118>
2bd6ccf4c: d5 06 00 b4 	cbz	x21, 0x2bd6cd024 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x118>
2bd6ccf50: b6 06 00 b4 	cbz	x22, 0x2bd6cd024 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x118>
2bd6ccf54: 53 8a a8 94 	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6ccf58: f7 03 00 aa 	mov	x23, x0
2bd6ccf5c: e0 03 16 aa 	mov	x0, x22
2bd6ccf60: 48 8a a8 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6ccf64: ff 02 00 eb 	cmp	x23, x0
2bd6ccf68: a1 0a 00 54 	b.ne	0x2bd6cd0bc <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x1b0>
2bd6ccf6c: a2 53 01 d1 	sub	x2, x29, #84
2bd6ccf70: e0 03 16 aa 	mov	x0, x22
2bd6ccf74: 61 00 80 52 	mov	w1, #3
2bd6ccf78: 4e 8a a8 94 	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6ccf7c: a8 c3 5a b8 	ldur	w8, [x29, #-84]
2bd6ccf80: 09 05 00 51 	sub	w9, w8, #1
2bd6ccf84: 3f 11 00 71 	cmp	w9, #4
2bd6ccf88: 22 12 00 54 	b.hs	0x2bd6cd1cc <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2c0>
2bd6ccf8c: 68 82 13 b9 	str	w8, [x19, #4992]
2bd6ccf90: 68 d6 07 b9 	str	w8, [x19, #2004]
2bd6ccf94: c0 03 80 52 	mov	w0, #30
2bd6ccf98: e1 00 80 52 	mov	w1, #7
2bd6ccf9c: a8 b7 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ccfa0: e0 1c 00 34 	cbz	w0, 0x2bd6cd33c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x430>
2bd6ccfa4: c0 03 80 52 	mov	w0, #30
2bd6ccfa8: e7 b7 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ccfac: f6 03 00 aa 	mov	x22, x0
2bd6ccfb0: 95 b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ccfb4: f5 03 00 aa 	mov	x21, x0
2bd6ccfb8: e0 00 80 52 	mov	w0, #7
2bd6ccfbc: d6 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ccfc0: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6ccfc4: 89 02 40 f9 	ldr	x9, [x20]
2bd6ccfc8: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6ccfcc: f6 17 00 34 	cbz	w22, 0x2bd6cd2c8 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3bc>
2bd6ccfd0: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd6ccfd4: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd6ccfd8: e0 0b 00 f9 	str	x0, [sp, #16]
2bd6ccfdc: d6 03 80 52 	mov	w22, #30
2bd6ccfe0: a0 06 00 90 	adrp	x0, #868352
2bd6ccfe4: 00 28 11 91 	add	x0, x0, #1098
2bd6ccfe8: f5 5b 00 a9 	stp	x21, x22, [sp]
2bd6ccfec: 0d c1 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ccff0: 85 b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ccff4: f5 03 00 aa 	mov	x21, x0
2bd6ccff8: e0 00 80 52 	mov	w0, #7
2bd6ccffc: c6 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd000: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6cd004: 89 02 40 f9 	ldr	x9, [x20]
2bd6cd008: aa c3 5a b8 	ldur	w10, [x29, #-84]
2bd6cd00c: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd6cd010: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd6cd014: f6 83 00 a9 	stp	x22, x0, [sp, #8]
2bd6cd018: 81 06 00 f0 	adrp	x1, #864256
2bd6cd01c: 21 c8 11 91 	add	x1, x1, #1138
2bd6cd020: b0 00 00 14 	b	0x2bd6cd2e0 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3d4>
2bd6cd024: c0 03 80 52 	mov	w0, #30
2bd6cd028: 81 00 80 52 	mov	w1, #4
2bd6cd02c: 84 b7 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6cd030: a0 0c 00 34 	cbz	w0, 0x2bd6cd1c4 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2b8>
2bd6cd034: c0 03 80 52 	mov	w0, #30
2bd6cd038: c3 b7 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6cd03c: f8 03 00 aa 	mov	x24, x0
2bd6cd040: 71 b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd044: f7 03 00 aa 	mov	x23, x0
2bd6cd048: 80 00 80 52 	mov	w0, #4
2bd6cd04c: b2 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd050: b8 09 00 34 	cbz	w24, 0x2bd6cd184 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x278>
2bd6cd054: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6cd058: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6cd05c: 78 06 00 f0 	adrp	x24, #847872
2bd6cd060: 18 37 3b 91 	add	x24, x24, #3789
2bd6cd064: 19 7a 86 52 	mov	w25, #13264
2bd6cd068: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6cd06c: ba 06 00 d0 	adrp	x26, #876544
2bd6cd070: 5a b7 2a 91 	add	x26, x26, #2733
2bd6cd074: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6cd078: db 03 80 52 	mov	w27, #30
2bd6cd07c: 20 06 00 d0 	adrp	x0, #811008
2bd6cd080: 00 e0 28 91 	add	x0, x0, #2616
2bd6cd084: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6cd088: e6 c0 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6cd08c: 5e b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd090: f7 03 00 aa 	mov	x23, x0
2bd6cd094: 80 00 80 52 	mov	w0, #4
2bd6cd098: 9f b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd09c: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6cd0a0: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6cd0a4: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6cd0a8: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6cd0ac: 21 06 00 d0 	adrp	x1, #811008
2bd6cd0b0: 21 94 2a 91 	add	x1, x1, #2725
2bd6cd0b4: fb 07 00 f9 	str	x27, [sp, #8]
2bd6cd0b8: 40 00 00 14 	b	0x2bd6cd1b8 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x2ac>
2bd6cd0bc: c0 03 80 52 	mov	w0, #30
2bd6cd0c0: 81 00 80 52 	mov	w1, #4
2bd6cd0c4: 5e b7 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6cd0c8: c0 0f 00 34 	cbz	w0, 0x2bd6cd2c0 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3b4>
2bd6cd0cc: c0 03 80 52 	mov	w0, #30
2bd6cd0d0: 9d b7 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6cd0d4: f9 03 00 aa 	mov	x25, x0
2bd6cd0d8: 4b b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd0dc: f7 03 00 aa 	mov	x23, x0
2bd6cd0e0: 80 00 80 52 	mov	w0, #4
2bd6cd0e4: 8c b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd0e8: f8 03 00 aa 	mov	x24, x0
2bd6cd0ec: 7a 22 40 f9 	ldr	x26, [x19, #64]
2bd6cd0f0: e0 03 16 aa 	mov	x0, x22
2bd6cd0f4: e3 89 a8 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6cd0f8: 39 0c 00 34 	cbz	w25, 0x2bd6cd27c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x370>
2bd6cd0fc: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6cd100: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd104: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6cd108: 68 06 00 f0 	adrp	x8, #847872
2bd6cd10c: 08 6d 3d 91 	add	x8, x8, #3931
2bd6cd110: 5a 7b 86 52 	mov	w26, #13274
2bd6cd114: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6cd118: bb 06 00 d0 	adrp	x27, #876544
2bd6cd11c: 7b b7 2a 91 	add	x27, x27, #2733
2bd6cd120: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6cd124: dc 03 80 52 	mov	w28, #30
2bd6cd128: 60 06 00 f0 	adrp	x0, #847872
2bd6cd12c: 00 58 3c 91 	add	x0, x0, #3862
2bd6cd130: f7 73 00 a9 	stp	x23, x28, [sp]
2bd6cd134: bb c0 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6cd138: 33 b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd13c: f7 03 00 aa 	mov	x23, x0
2bd6cd140: 80 00 80 52 	mov	w0, #4
2bd6cd144: 74 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd148: f8 03 00 aa 	mov	x24, x0
2bd6cd14c: 79 22 40 f9 	ldr	x25, [x19, #64]
2bd6cd150: e0 03 16 aa 	mov	x0, x22
2bd6cd154: cb 89 a8 94 	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6cd158: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6cd15c: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd160: f3 67 03 a9 	stp	x19, x25, [sp, #48]
2bd6cd164: 68 06 00 f0 	adrp	x8, #847872
2bd6cd168: 08 6d 3d 91 	add	x8, x8, #3931
2bd6cd16c: fa 23 02 a9 	stp	x26, x8, [sp, #32]
2bd6cd170: f8 6f 01 a9 	stp	x24, x27, [sp, #16]
2bd6cd174: 61 06 00 f0 	adrp	x1, #847872
2bd6cd178: 21 18 3e 91 	add	x1, x1, #3974
2bd6cd17c: fc 07 00 f9 	str	x28, [sp, #8]
2bd6cd180: 4d 00 00 14 	b	0x2bd6cd2b4 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3a8>
2bd6cd184: f5 5b 04 a9 	stp	x21, x22, [sp, #64]
2bd6cd188: f3 53 03 a9 	stp	x19, x20, [sp, #48]
2bd6cd18c: 68 06 00 f0 	adrp	x8, #847872
2bd6cd190: 08 35 3b 91 	add	x8, x8, #3789
2bd6cd194: 09 7a 86 52 	mov	w9, #13264
2bd6cd198: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6cd19c: a8 06 00 d0 	adrp	x8, #876544
2bd6cd1a0: 08 b5 2a 91 	add	x8, x8, #2733
2bd6cd1a4: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6cd1a8: c8 03 80 52 	mov	w8, #30
2bd6cd1ac: 21 06 00 d0 	adrp	x1, #811008
2bd6cd1b0: 21 94 2a 91 	add	x1, x1, #2725
2bd6cd1b4: e8 07 00 f9 	str	x8, [sp, #8]
2bd6cd1b8: f7 03 00 f9 	str	x23, [sp]
2bd6cd1bc: 60 00 80 52 	mov	w0, #3
2bd6cd1c0: 5c 90 a8 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6cd1c4: 00 7d 80 12 	mov	w0, #-1001
2bd6cd1c8: 5d 00 00 14 	b	0x2bd6cd33c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x430>
2bd6cd1cc: c0 03 80 52 	mov	w0, #30
2bd6cd1d0: 81 00 80 52 	mov	w1, #4
2bd6cd1d4: 1a b7 fc 97 	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6cd1d8: 00 0b 00 34 	cbz	w0, 0x2bd6cd338 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x42c>
2bd6cd1dc: c0 03 80 52 	mov	w0, #30
2bd6cd1e0: 59 b7 fc 97 	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6cd1e4: f8 03 00 aa 	mov	x24, x0
2bd6cd1e8: 07 b7 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd1ec: f7 03 00 aa 	mov	x23, x0
2bd6cd1f0: 80 00 80 52 	mov	w0, #4
2bd6cd1f4: 48 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd1f8: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6cd1fc: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6cd200: b8 07 00 34 	cbz	w24, 0x2bd6cd2f4 <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x3e8>
2bd6cd204: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6cd208: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd20c: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6cd210: b8 06 00 d0 	adrp	x24, #876544
2bd6cd214: 18 33 2b 91 	add	x24, x24, #2764
2bd6cd218: 99 7c 86 52 	mov	w25, #13284
2bd6cd21c: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6cd220: ba 06 00 d0 	adrp	x26, #876544
2bd6cd224: 5a b7 2a 91 	add	x26, x26, #2733
2bd6cd228: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6cd22c: db 03 80 52 	mov	w27, #30
2bd6cd230: 80 06 00 b0 	adrp	x0, #856064
2bd6cd234: 00 dc 03 91 	add	x0, x0, #247
2bd6cd238: f7 6f 00 a9 	stp	x23, x27, [sp]
2bd6cd23c: 79 c0 a8 94 	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6cd240: f1 b6 fc 97 	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6cd244: f7 03 00 aa 	mov	x23, x0
2bd6cd248: 80 00 80 52 	mov	w0, #4
2bd6cd24c: 32 b7 fc 97 	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6cd250: 68 22 40 f9 	ldr	x8, [x19, #64]
2bd6cd254: a9 c3 5a b8 	ldur	w9, [x29, #-84]
2bd6cd258: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6cd25c: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd260: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6cd264: f9 63 02 a9 	stp	x25, x24, [sp, #32]
2bd6cd268: e0 6b 01 a9 	stp	x0, x26, [sp, #16]
2bd6cd26c: 81 06 00 b0 	adrp	x1, #856064
2bd6cd270: 21 08 05 91 	add	x1, x1, #322
2bd6cd274: fb 07 00 f9 	str	x27, [sp, #8]
2bd6cd278: 2d 00 00 14 	b	0x2bd6cd32c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x420>
2bd6cd27c: f6 03 05 a9 	stp	x22, x0, [sp, #80]
2bd6cd280: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd284: f3 6b 03 a9 	stp	x19, x26, [sp, #48]
2bd6cd288: 68 06 00 f0 	adrp	x8, #847872
2bd6cd28c: 08 6d 3d 91 	add	x8, x8, #3931
2bd6cd290: 49 7b 86 52 	mov	w9, #13274
2bd6cd294: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6cd298: a8 06 00 d0 	adrp	x8, #876544
2bd6cd29c: 08 b5 2a 91 	add	x8, x8, #2733
2bd6cd2a0: f8 23 01 a9 	stp	x24, x8, [sp, #16]
2bd6cd2a4: c8 03 80 52 	mov	w8, #30
2bd6cd2a8: 61 06 00 f0 	adrp	x1, #847872
2bd6cd2ac: 21 18 3e 91 	add	x1, x1, #3974
2bd6cd2b0: e8 07 00 f9 	str	x8, [sp, #8]
2bd6cd2b4: f7 03 00 f9 	str	x23, [sp]
2bd6cd2b8: 60 00 80 52 	mov	w0, #3
2bd6cd2bc: 1d 90 a8 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6cd2c0: 40 fa 80 12 	mov	w0, #-2003
2bd6cd2c4: 1e 00 00 14 	b	0x2bd6cd33c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x430>
2bd6cd2c8: e9 ab 02 a9 	stp	x9, x10, [sp, #40]
2bd6cd2cc: f3 a3 01 a9 	stp	x19, x8, [sp, #24]
2bd6cd2d0: c8 03 80 52 	mov	w8, #30
2bd6cd2d4: 81 06 00 f0 	adrp	x1, #864256
2bd6cd2d8: 21 c8 11 91 	add	x1, x1, #1138
2bd6cd2dc: e8 83 00 a9 	stp	x8, x0, [sp, #8]
2bd6cd2e0: f5 03 00 f9 	str	x21, [sp]
2bd6cd2e4: 60 00 80 52 	mov	w0, #3
2bd6cd2e8: 12 90 a8 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6cd2ec: 00 00 80 52 	mov	w0, #0
2bd6cd2f0: 13 00 00 14 	b	0x2bd6cd33c <__Z30AVE_Prop_AVC_SetRefNumOfPFramePvS_PK10__CFStringPKv+0x430>
2bd6cd2f4: f6 27 05 a9 	stp	x22, x9, [sp, #80]
2bd6cd2f8: f4 57 04 a9 	stp	x20, x21, [sp, #64]
2bd6cd2fc: f3 23 03 a9 	stp	x19, x8, [sp, #48]
2bd6cd300: a8 06 00 d0 	adrp	x8, #876544
2bd6cd304: 08 31 2b 91 	add	x8, x8, #2764
2bd6cd308: 89 7c 86 52 	mov	w9, #13284
2bd6cd30c: e9 23 02 a9 	stp	x9, x8, [sp, #32]
2bd6cd310: a8 06 00 d0 	adrp	x8, #876544
2bd6cd314: 08 b5 2a 91 	add	x8, x8, #2733
2bd6cd318: e0 23 01 a9 	stp	x0, x8, [sp, #16]
2bd6cd31c: c8 03 80 52 	mov	w8, #30
2bd6cd320: 81 06 00 b0 	adrp	x1, #856064
2bd6cd324: 21 08 05 91 	add	x1, x1, #322
2bd6cd328: e8 07 00 f9 	str	x8, [sp, #8]
2bd6cd32c: f7 03 00 f9 	str	x23, [sp]
2bd6cd330: 60 00 80 52 	mov	w0, #3
2bd6cd334: ff 8f a8 94 	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6cd338: 60 fa 80 12 	mov	w0, #-2004
2bd6cd33c: fd 7b 4c a9 	ldp	x29, x30, [sp, #192]
2bd6cd340: f4 4f 4b a9 	ldp	x20, x19, [sp, #176]
2bd6cd344: f6 57 4a a9 	ldp	x22, x21, [sp, #160]
2bd6cd348: f8 5f 49 a9 	ldp	x24, x23, [sp, #144]
2bd6cd34c: fa 67 48 a9 	ldp	x26, x25, [sp, #128]
2bd6cd350: fc 6f 47 a9 	ldp	x28, x27, [sp, #112]
2bd6cd354: ff 43 03 91 	add	sp, sp, #208
2bd6cd358: ff 0f 5f d6 	<unknown>
