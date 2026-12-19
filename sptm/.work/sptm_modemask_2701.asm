fffffff0270d6000: str	x8, [x9, #8]
fffffff0270d6004: str	x8, [x23, #48]
fffffff0270d6008: mov	w8, #0x20                  	// #32
fffffff0270d600c: adrp	x19, 0xfffffff027106000
fffffff0270d6010: add	x19, x19, #0x1c0                                     ; ADDR 0xfffffff0271061c0
fffffff0270d6014: ldsetl	x8, x8, [x19]
fffffff0270d6018: tbnz	w8, #5, 0xfffffff0270d92c8
fffffff0270d601c: ldr	x8, [x23, #48]
fffffff0270d6020: str	x10, [sp, #48]
fffffff0270d6024: add	x8, x8, x10
fffffff0270d6028: adrp	x9, 0xfffffff027101000
fffffff0270d602c: str	x8, [x9, #912]
fffffff0270d6030: adrp	x9, 0xfffffff027091000
fffffff0270d6034: str	x8, [x9, #1240]
fffffff0270d6038: adrp	x8, 0xfffffff027104000
fffffff0270d603c: str	wzr, [x8, #288]
fffffff0270d6040: adrp	x8, 0xfffffff027091000
fffffff0270d6044: str	wzr, [x8, #1220]
fffffff0270d6048: adrp	x8, 0xfffffff027091000
fffffff0270d604c: str	wzr, [x8, #1216]
fffffff0270d6050: adrp	x8, 0xfffffff027090000
fffffff0270d6054: str	wzr, [x8, #4044]
fffffff0270d6058: adrp	x21, 0xfffffff027092000
fffffff0270d605c: ldr	x8, [x21, #456]
fffffff0270d6060: sub	x8, x22, x8
fffffff0270d6064: lsr	x8, x8, #14
fffffff0270d6068: adrp	x9, 0xfffffff027090000
fffffff0270d606c: str	w8, [x9, #4040]
fffffff0270d6070: adrp	x8, 0xfffffff027091000
fffffff0270d6074: strb	wzr, [x8, #1256]
fffffff0270d6078: adrp	x8, 0xfffffff027090000
fffffff0270d607c: str	wzr, [x8, #4052]
fffffff0270d6080: adrp	x0, 0xfffffff027048000
fffffff0270d6084: add	x0, x0, #0x0                                         ; ADDR 0xfffffff027048000
fffffff0270d6088: bl	0xfffffff0270d44a8                                    ; @0xfffffff0270d44a8
fffffff0270d608c: ldr	x8, [x21, #456]
fffffff0270d6090: sub	x8, x0, x8
fffffff0270d6094: lsr	x8, x8, #14
fffffff0270d6098: adrp	x9, 0xfffffff027090000
fffffff0270d609c: str	w8, [x9, #4048]
fffffff0270d60a0: adrp	x8, 0xfffffff027090000
fffffff0270d60a4: str	wzr, [x8, #4060]
fffffff0270d60a8: adrp	x8, 0xfffffff027091000
fffffff0270d60ac: ldr	x0, [x8, #16]
fffffff0270d60b0: bl	0xfffffff0270d44a8                                    ; @0xfffffff0270d44a8
fffffff0270d60b4: ldr	x8, [x21, #456]
fffffff0270d60b8: sub	x8, x0, x8
fffffff0270d60bc: lsr	x8, x8, #14
fffffff0270d60c0: adrp	x9, 0xfffffff027090000
fffffff0270d60c4: str	w8, [x9, #4056]
fffffff0270d60c8: ldapr	x8, [x19]
fffffff0270d60cc: adrp	x9, 0xfffffff027101000
fffffff0270d60d0: adrp	x14, 0xfffffff027101000
fffffff0270d60d4: add	x14, x14, #0xb80                                     ; ADDR 0xfffffff027101b80
fffffff0270d60d8: tbz	w8, #8, 0xfffffff0270d92d0
fffffff0270d60dc: ldr	w8, [x9, #2928]
fffffff0270d60e0: cbz	w8, 0xfffffff0270d6138
fffffff0270d60e4: mov	x9, #0x0                   	// #0
fffffff0270d60e8: b	0xfffffff0270d60f8                                     ; @0xfffffff0270d60f8
fffffff0270d60ec: add	x9, x9, #0x1
fffffff0270d60f0: subs	x8, x8, #0x1
fffffff0270d60f4: b.eq	0xfffffff0270d6138  // b.none
fffffff0270d60f8: add	x11, x9, x9, lsl #1
fffffff0270d60fc: add	x10, x14, x11, lsl #3
fffffff0270d6100: eor	x16, x14, x10
fffffff0270d6104: tst	x16, #0xffc0000000000000
fffffff0270d6108: b.eq	0xfffffff0270d6110  // b.none
fffffff0270d610c: movk	x10, #0xc8a2, lsl #48
fffffff0270d6110: ldr	x12, [x10]
fffffff0270d6114: subs	x11, x22, x12
fffffff0270d6118: b.cc	0xfffffff0270d60ec  // b.lo, b.ul, b.last
fffffff0270d611c: ldr	w13, [x10, #16]
fffffff0270d6120: add	x12, x12, x13, lsl #14
fffffff0270d6124: cmp	x22, x12
fffffff0270d6128: b.cs	0xfffffff0270d60ec  // b.hs, b.nlast
fffffff0270d612c: ldr	x8, [x10, #8]
fffffff0270d6130: add	x0, x11, x8
fffffff0270d6134: b	0xfffffff0270d6140                                     ; @0xfffffff0270d6140
fffffff0270d6138: mov	x0, x22
fffffff0270d613c: bl	0xfffffff0270e0018                                    ; @0xfffffff0270e0018
fffffff0270d6140: adrp	x8, 0xfffffff027091000
fffffff0270d6144: str	x0, [x8, #1264]
fffffff0270d6148: ldr	w8, [x20, #384]
fffffff0270d614c: mov	w9, #0x3fff                	// #16383
fffffff0270d6150: add	x19, x9, x8, lsl #4
fffffff0270d6154: lsr	x8, x19, #14
fffffff0270d6158: adrp	x9, 0xfffffff027090000
fffffff0270d615c: ldr	w20, [x9, #4040]
fffffff0270d6160: adrp	x9, 0xfffffff027092000
fffffff0270d6164: ldr	x9, [x9, #456]
fffffff0270d6168: add	x0, x9, x20, lsl #14
fffffff0270d616c: adrp	x10, 0xfffffff027091000
fffffff0270d6170: str	x0, [x10, #24]
fffffff0270d6174: add	w10, w20, w8
fffffff0270d6178: str	x10, [sp, #80]
fffffff0270d617c: sub	w10, w10, #0x1
fffffff0270d6180: add	x9, x9, x10, lsl #14
fffffff0270d6184: adrp	x10, 0xfffffff027091000
fffffff0270d6188: str	x9, [x10, #32]
fffffff0270d618c: adrp	x10, 0xfffffff027090000
fffffff0270d6190: ldr	w9, [x10, #4044]
fffffff0270d6194: add	w8, w9, w8
fffffff0270d6198: str	w8, [x10, #4044]
fffffff0270d619c: adrp	x8, 0xfffffff027106000
fffffff0270d61a0: add	x8, x8, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270d61a4: ldapr	x8, [x8]
fffffff0270d61a8: adrp	x9, 0xfffffff027101000
fffffff0270d61ac: tbz	w8, #8, 0xfffffff0270d92ec
fffffff0270d61b0: ldr	w8, [x9, #2928]
fffffff0270d61b4: adrp	x14, 0xfffffff027101000
fffffff0270d61b8: add	x14, x14, #0xb80                                     ; ADDR 0xfffffff027101b80
fffffff0270d61bc: cbz	w8, 0xfffffff0270d6214
fffffff0270d61c0: mov	x9, #0x0                   	// #0
fffffff0270d61c4: b	0xfffffff0270d61d4                                     ; @0xfffffff0270d61d4
fffffff0270d61c8: add	x9, x9, #0x1
fffffff0270d61cc: subs	x8, x8, #0x1
fffffff0270d61d0: b.eq	0xfffffff0270d6214  // b.none
fffffff0270d61d4: add	x11, x9, x9, lsl #1
fffffff0270d61d8: add	x10, x14, x11, lsl #3
fffffff0270d61dc: eor	x16, x14, x10
fffffff0270d61e0: tst	x16, #0xffc0000000000000
fffffff0270d61e4: b.eq	0xfffffff0270d61ec  // b.none
fffffff0270d61e8: movk	x10, #0xc8a2, lsl #48
fffffff0270d61ec: ldr	x12, [x10]
fffffff0270d61f0: subs	x11, x0, x12
fffffff0270d61f4: b.cc	0xfffffff0270d61c8  // b.lo, b.ul, b.last
fffffff0270d61f8: ldr	w13, [x10, #16]
fffffff0270d61fc: add	x12, x12, x13, lsl #14
fffffff0270d6200: cmp	x0, x12
fffffff0270d6204: b.cs	0xfffffff0270d61c8  // b.hs, b.nlast
fffffff0270d6208: ldr	x8, [x10, #8]
fffffff0270d620c: add	x0, x11, x8
fffffff0270d6210: b	0xfffffff0270d6218                                     ; @0xfffffff0270d6218
fffffff0270d6214: bl	0xfffffff0270e0018                                    ; @0xfffffff0270e0018
fffffff0270d6218: and	x22, x19, #0x1fffffc000
fffffff0270d621c: mov	x1, x22
fffffff0270d6220: mov	x2, #0xffffffffffffffff    	// #-1
fffffff0270d6224: bl	0xfffffff0270a7778                                    ; @0xfffffff0270a7778
fffffff0270d6228: adrp	x8, 0xfffffff027090000
fffffff0270d622c: ldr	w8, [x8, #4040]
fffffff0270d6230: adrp	x9, 0xfffffff027092000
fffffff0270d6234: ldr	x9, [x9, #456]
fffffff0270d6238: add	x0, x9, x8, lsl #14
fffffff0270d623c: adrp	x8, 0xfffffff027106000
fffffff0270d6240: add	x8, x8, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270d6244: ldapr	x8, [x8]
fffffff0270d6248: tbz	w8, #8, 0xfffffff0270d9308
fffffff0270d624c: adrp	x8, 0xfffffff027101000
fffffff0270d6250: ldr	w8, [x8, #2928]
fffffff0270d6254: adrp	x14, 0xfffffff027101000
fffffff0270d6258: add	x14, x14, #0xb80                                     ; ADDR 0xfffffff027101b80
fffffff0270d625c: cbz	w8, 0xfffffff0270d62b4
fffffff0270d6260: mov	x9, #0x0                   	// #0
fffffff0270d6264: b	0xfffffff0270d6274                                     ; @0xfffffff0270d6274
fffffff0270d6268: add	x9, x9, #0x1
fffffff0270d626c: subs	x8, x8, #0x1
fffffff0270d6270: b.eq	0xfffffff0270d62b4  // b.none
fffffff0270d6274: add	x11, x9, x9, lsl #1
fffffff0270d6278: add	x10, x14, x11, lsl #3
fffffff0270d627c: eor	x16, x14, x10
fffffff0270d6280: tst	x16, #0xffc0000000000000
fffffff0270d6284: b.eq	0xfffffff0270d628c  // b.none
fffffff0270d6288: movk	x10, #0xc8a2, lsl #48
fffffff0270d628c: ldr	x12, [x10]
fffffff0270d6290: subs	x11, x0, x12
fffffff0270d6294: b.cc	0xfffffff0270d6268  // b.lo, b.ul, b.last
fffffff0270d6298: ldr	w13, [x10, #16]
fffffff0270d629c: add	x12, x12, x13, lsl #14
fffffff0270d62a0: cmp	x0, x12
fffffff0270d62a4: b.cs	0xfffffff0270d6268  // b.hs, b.nlast
fffffff0270d62a8: ldr	x8, [x10, #8]
fffffff0270d62ac: add	x23, x11, x8
fffffff0270d62b0: b	0xfffffff0270d62bc                                     ; @0xfffffff0270d62bc
fffffff0270d62b4: bl	0xfffffff0270e0018                                    ; @0xfffffff0270e0018
fffffff0270d62b8: mov	x23, x0
fffffff0270d62bc: adrp	x8, 0xfffffff027106000
fffffff0270d62c0: add	x8, x8, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270d62c4: ldapr	x8, [x8]
fffffff0270d62c8: tbnz	w8, #11, 0xfffffff0270d9324
fffffff0270d62cc: adrp	x8, 0xfffffff027090000
fffffff0270d62d0: ldr	x0, [x8, #3984]
fffffff0270d62d4: cbz	x0, 0xfffffff0270d64e4
fffffff0270d62d8: adrp	x8, 0xfffffff027106000
fffffff0270d62dc: add	x8, x8, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270d62e0: ldapr	x8, [x8]
fffffff0270d62e4: tbz	w8, #8, 0xfffffff0270d96b0
fffffff0270d62e8: adrp	x8, 0xfffffff027101000
fffffff0270d62ec: ldr	w8, [x8, #2928]
fffffff0270d62f0: adrp	x14, 0xfffffff027101000
fffffff0270d62f4: add	x14, x14, #0xb80                                     ; ADDR 0xfffffff027101b80
fffffff0270d62f8: cbz	w8, 0xfffffff0270d6350
fffffff0270d62fc: mov	x9, #0x0                   	// #0
fffffff0270d6300: b	0xfffffff0270d6310                                     ; @0xfffffff0270d6310
fffffff0270d6304: add	x9, x9, #0x1
fffffff0270d6308: subs	x8, x8, #0x1
fffffff0270d630c: b.eq	0xfffffff0270d6350  // b.none
fffffff0270d6310: add	x11, x9, x9, lsl #1
fffffff0270d6314: add	x10, x14, x11, lsl #3
fffffff0270d6318: eor	x16, x14, x10
fffffff0270d631c: tst	x16, #0xffc0000000000000
fffffff0270d6320: b.eq	0xfffffff0270d6328  // b.none
fffffff0270d6324: movk	x10, #0xc8a2, lsl #48
fffffff0270d6328: ldr	x12, [x10]
fffffff0270d632c: subs	x11, x0, x12
fffffff0270d6330: b.cc	0xfffffff0270d6304  // b.lo, b.ul, b.last
fffffff0270d6334: ldr	w13, [x10, #16]
fffffff0270d6338: add	x12, x12, x13, lsl #14
fffffff0270d633c: cmp	x0, x12
fffffff0270d6340: b.cs	0xfffffff0270d6304  // b.hs, b.nlast
fffffff0270d6344: ldr	x8, [x10, #8]
fffffff0270d6348: add	x24, x11, x8
fffffff0270d634c: b	0xfffffff0270d6358                                     ; @0xfffffff0270d6358
fffffff0270d6350: bl	0xfffffff0270e0018                                    ; @0xfffffff0270e0018
fffffff0270d6354: mov	x24, x0
fffffff0270d6358: adrp	x0, 0xfffffff027011000
fffffff0270d635c: add	x0, x0, #0x5f1                                       ; STR "SPTM Boot Pages" @0xfffffff0270115f1
fffffff0270d6360: mov	w1, #0x11                  	// #17
fffffff0270d6364: bl	0xfffffff0270a7768                                    ; @0xfffffff0270a7768
fffffff0270d6368: mov	x8, x0
fffffff0270d636c: cmp	x0, #0x11
fffffff0270d6370: b.cs	0xfffffff0270d9778  // b.hs, b.nlast
fffffff0270d6374: add	x19, x24, #0xb38
fffffff0270d6378: ldrb	w9, [x24, #2873]
fffffff0270d637c: ldrb	w10, [x24, #2872]
fffffff0270d6380: orr	x9, x10, x9, lsl #8
fffffff0270d6384: ldrb	w10, [x24, #2875]
fffffff0270d6388: ldrb	w11, [x24, #2874]
fffffff0270d638c: lsl	x11, x11, #16
fffffff0270d6390: orr	x10, x11, x10, lsl #24
fffffff0270d6394: orr	x9, x10, x9
fffffff0270d6398: ldrb	w10, [x24, #2877]
fffffff0270d639c: mov	x11, x19
fffffff0270d63a0: ldrb	w12, [x11, #4]!
fffffff0270d63a4: orr	w10, w12, w10, lsl #8
fffffff0270d63a8: ldrb	w12, [x11, #3]
fffffff0270d63ac: ldrb	w11, [x11, #2]
fffffff0270d63b0: lsl	w11, w11, #16
fffffff0270d63b4: orr	w11, w11, w12, lsl #24
fffffff0270d63b8: orr	w10, w11, w10
fffffff0270d63bc: orr	x9, x9, x10, lsl #32
fffffff0270d63c0: cmp	x9, #0x64
fffffff0270d63c4: b.cs	0xfffffff0270d9798  // b.hs, b.nlast
fffffff0270d63c8: add	x10, x24, #0xb40
fffffff0270d63cc: add	x11, x10, x9, lsl #5
fffffff0270d63d0: eor	x16, x10, x11
fffffff0270d63d4: tst	x16, #0xffc0000000000000
fffffff0270d63d8: b.eq	0xfffffff0270d63e0  // b.none
fffffff0270d63dc: movk	x11, #0xc8a2, lsl #48
fffffff0270d63e0: lsr	x9, x23, #40
fffffff0270d63e4: strb	w9, [x11, #5]
fffffff0270d63e8: lsr	x9, x23, #24
fffffff0270d63ec: strb	w9, [x11, #3]
fffffff0270d63f0: lsr	x9, x23, #16
fffffff0270d63f4: strb	w9, [x11, #2]
fffffff0270d63f8: lsr	x9, x23, #8
fffffff0270d63fc: strb	w9, [x11, #1]
fffffff0270d6400: strb	w23, [x11]
fffffff0270d6404: lsr	x9, x23, #32
fffffff0270d6408: mov	x10, x11
fffffff0270d640c: strb	w9, [x10, #4]!
fffffff0270d6410: lsr	x9, x23, #56
fffffff0270d6414: strb	w9, [x10, #3]
fffffff0270d6418: lsr	x9, x23, #48
fffffff0270d641c: strb	w9, [x10, #2]
fffffff0270d6420: lsr	w9, w22, #8
fffffff0270d6424: strb	w9, [x11, #9]
fffffff0270d6428: mov	x9, x11
fffffff0270d642c: strb	w22, [x9, #8]!
fffffff0270d6430: lsr	w10, w22, #24
fffffff0270d6434: strb	w10, [x9, #3]
fffffff0270d6438: lsr	w10, w22, #16
fffffff0270d643c: strb	w10, [x9, #2]
fffffff0270d6440: adrp	x1, 0xfffffff027011000
fffffff0270d6444: add	x1, x1, #0x5f1                                       ; STR "SPTM Boot Pages" @0xfffffff0270115f1
fffffff0270d6448: add	x0, x11, #0xc
fffffff0270d644c: add	x2, x8, #0x1
fffffff0270d6450: mov	w3, #0x11                  	// #17
fffffff0270d6454: bl	0xfffffff0270a74f0                                    ; @0xfffffff0270a74f0
fffffff0270d6458: ldrb	w8, [x24, #2873]
fffffff0270d645c: ldrb	w9, [x24, #2872]
fffffff0270d6460: orr	x8, x9, x8, lsl #8
fffffff0270d6464: mov	x9, x19
fffffff0270d6468: ldrb	w10, [x9, #2]!
fffffff0270d646c: ldrb	w11, [x9, #1]
fffffff0270d6470: lsl	x10, x10, #16
fffffff0270d6474: orr	x10, x10, x11, lsl #24
fffffff0270d6478: orr	x8, x10, x8
fffffff0270d647c: ldrb	w10, [x19, #4]!
fffffff0270d6480: ldrb	w11, [x19, #1]
fffffff0270d6484: orr	w10, w10, w11, lsl #8
fffffff0270d6488: mov	x11, x19
fffffff0270d648c: ldrb	w12, [x11, #2]!
fffffff0270d6490: ldrb	w13, [x11, #1]
fffffff0270d6494: lsl	w12, w12, #16
fffffff0270d6498: orr	w12, w12, w13, lsl #24
fffffff0270d649c: orr	w10, w12, w10
fffffff0270d64a0: orr	x8, x8, x10, lsl #32
fffffff0270d64a4: add	x8, x8, #0x1
fffffff0270d64a8: strb	w8, [x24, #2872]
fffffff0270d64ac: lsr	x10, x8, #48
fffffff0270d64b0: strb	w10, [x11]
fffffff0270d64b4: lsr	x10, x8, #56
fffffff0270d64b8: strb	w10, [x11, #1]
fffffff0270d64bc: lsr	x10, x8, #32
fffffff0270d64c0: strb	w10, [x19]
fffffff0270d64c4: lsr	x10, x8, #40
fffffff0270d64c8: strb	w10, [x19, #1]
fffffff0270d64cc: lsr	x10, x8, #16
fffffff0270d64d0: strb	w10, [x9]
fffffff0270d64d4: lsr	x10, x8, #24
fffffff0270d64d8: strb	w10, [x9, #1]
fffffff0270d64dc: lsr	x8, x8, #8
fffffff0270d64e0: strb	w8, [x24, #2873]
fffffff0270d64e4: adrp	x8, 0xfffffff027090000
fffffff0270d64e8: add	x8, x8, #0x840                                       ; ADDR 0xfffffff027090840
fffffff0270d64ec: ldp	x16, x17, [x8]
fffffff0270d64f0: ldp	x14, x15, [x8, #48]
fffffff0270d64f4: and	x8, x15, x17
fffffff0270d64f8: and	x9, x14, x16
fffffff0270d64fc: orr	x8, x9, x8
fffffff0270d6500: cbnz	x8, 0xfffffff0270d90a8
fffffff0270d6504: orr	x8, x15, x17
fffffff0270d6508: adrp	x10, 0xfffffff027090000
fffffff0270d650c: add	x10, x10, #0x8a0                                     ; ADDR 0xfffffff0270908a0
fffffff0270d6510: orr	x9, x14, x16
fffffff0270d6514: ldp	x13, x12, [x10]
fffffff0270d6518: and	x10, x13, x9
fffffff0270d651c: and	x11, x12, x8
fffffff0270d6520: orr	x10, x10, x11
fffffff0270d6524: cbnz	x10, 0xfffffff0270d90a8
fffffff0270d6528: orr	x8, x12, x8
fffffff0270d652c: adrp	x11, 0xfffffff027090000
fffffff0270d6530: add	x11, x11, #0x8d0                                     ; ADDR 0xfffffff0270908d0
fffffff0270d6534: orr	x9, x13, x9
fffffff0270d6538: ldp	x11, x10, [x11]
fffffff0270d653c: and	x0, x11, x9
fffffff0270d6540: and	x1, x10, x8
fffffff0270d6544: orr	x0, x0, x1
fffffff0270d6548: cbnz	x0, 0xfffffff0270d90a8
fffffff0270d654c: orr	x0, x10, x8
fffffff0270d6550: adrp	x1, 0xfffffff027090000
fffffff0270d6554: add	x1, x1, #0x900                                       ; ADDR 0xfffffff027090900
fffffff0270d6558: orr	x2, x11, x9
fffffff0270d655c: ldp	x9, x8, [x1]
fffffff0270d6560: and	x1, x9, x2
fffffff0270d6564: and	x0, x8, x0
fffffff0270d6568: orr	x0, x1, x0
fffffff0270d656c: cbnz	x0, 0xfffffff0270d90a8
fffffff0270d6570: adrp	x21, 0xfffffff027091000
fffffff0270d6574: add	x21, x21, #0xfb0                                     ; STR ".d" @0xfffffff027091fb0
fffffff0270d6578: orr	x0, x16, x17
fffffff0270d657c: cbz	x0, 0xfffffff0270d65c8
fffffff0270d6580: mov	w0, #0x1                   	// #1
fffffff0270d6584: rbit	x1, x17
fffffff0270d6588: clz	x1, x1
fffffff0270d658c: add	w1, w1, #0x40
fffffff0270d6590: rbit	x2, x16
fffffff0270d6594: clz	x2, x2
fffffff0270d6598: cmp	x16, #0x0
fffffff0270d659c: csel	w1, w1, w2, eq	// eq = none
fffffff0270d65a0: lsl	x2, x0, x1
fffffff0270d65a4: tst	x1, #0x40
fffffff0270d65a8: csel	x3, xzr, x2, ne	// ne = any
fffffff0270d65ac: csel	x2, x2, xzr, ne	// ne = any
fffffff0270d65b0: bic	x17, x17, x2
fffffff0270d65b4: bic	x16, x16, x3
fffffff0270d65b8: add	x1, x21, x1, lsl #6
fffffff0270d65bc: strb	wzr, [x1, #32]
fffffff0270d65c0: orr	x1, x16, x17
fffffff0270d65c4: cbnz	x1, 0xfffffff0270d6584
fffffff0270d65c8: orr	x16, x14, x15
fffffff0270d65cc: adrp	x19, 0xfffffff027106000
fffffff0270d65d0: add	x19, x19, #0x1c0                                     ; ADDR 0xfffffff0271061c0
fffffff0270d65d4: cbz	x16, 0xfffffff0270d6620
fffffff0270d65d8: mov	w16, #0x1                   	// #1
fffffff0270d65dc: rbit	x17, x15
fffffff0270d65e0: clz	x17, x17
fffffff0270d65e4: add	w17, w17, #0x40
fffffff0270d65e8: rbit	x0, x14
fffffff0270d65ec: clz	x0, x0
fffffff0270d65f0: cmp	x14, #0x0
fffffff0270d65f4: csel	w17, w17, w0, eq	// eq = none
fffffff0270d65f8: lsl	x0, x16, x17
fffffff0270d65fc: tst	x17, #0x40
fffffff0270d6600: csel	x1, xzr, x0, ne	// ne = any
fffffff0270d6604: csel	x0, x0, xzr, ne	// ne = any
fffffff0270d6608: bic	x15, x15, x0
fffffff0270d660c: bic	x14, x14, x1
fffffff0270d6610: add	x17, x21, x17, lsl #6
fffffff0270d6614: strb	w16, [x17, #32]
fffffff0270d6618: orr	x17, x14, x15
fffffff0270d661c: cbnz	x17, 0xfffffff0270d65dc
fffffff0270d6620: orr	x14, x13, x12
fffffff0270d6624: cbz	x14, 0xfffffff0270d6674
fffffff0270d6628: mov	w14, #0x1                   	// #1
fffffff0270d662c: mov	w15, #0x2                   	// #2
fffffff0270d6630: rbit	x16, x12
fffffff0270d6634: clz	x16, x16
fffffff0270d6638: add	w16, w16, #0x40
fffffff0270d663c: rbit	x17, x13
fffffff0270d6640: clz	x17, x17
fffffff0270d6644: cmp	x13, #0x0
fffffff0270d6648: csel	w16, w16, w17, eq	// eq = none
fffffff0270d664c: lsl	x17, x14, x16
fffffff0270d6650: tst	x16, #0x40
fffffff0270d6654: csel	x0, xzr, x17, ne	// ne = any
fffffff0270d6658: csel	x17, x17, xzr, ne	// ne = any
fffffff0270d665c: bic	x12, x12, x17
fffffff0270d6660: bic	x13, x13, x0
fffffff0270d6664: add	x16, x21, x16, lsl #6
fffffff0270d6668: strb	w15, [x16, #32]
fffffff0270d666c: orr	x16, x13, x12
fffffff0270d6670: cbnz	x16, 0xfffffff0270d6630
fffffff0270d6674: orr	x12, x11, x10
fffffff0270d6678: cbz	x12, 0xfffffff0270d66c8
fffffff0270d667c: mov	w12, #0x1                   	// #1
fffffff0270d6680: mov	w13, #0x3                   	// #3
fffffff0270d6684: rbit	x14, x10
fffffff0270d6688: clz	x14, x14
fffffff0270d668c: add	w14, w14, #0x40
fffffff0270d6690: rbit	x15, x11
fffffff0270d6694: clz	x15, x15
fffffff0270d6698: cmp	x11, #0x0
fffffff0270d669c: csel	w14, w14, w15, eq	// eq = none
fffffff0270d66a0: lsl	x15, x12, x14
fffffff0270d66a4: tst	x14, #0x40
fffffff0270d66a8: csel	x16, xzr, x15, ne	// ne = any
fffffff0270d66ac: csel	x15, x15, xzr, ne	// ne = any
fffffff0270d66b0: bic	x10, x10, x15
fffffff0270d66b4: bic	x11, x11, x16
fffffff0270d66b8: add	x14, x21, x14, lsl #6
fffffff0270d66bc: strb	w13, [x14, #32]
fffffff0270d66c0: orr	x14, x11, x10
fffffff0270d66c4: cbnz	x14, 0xfffffff0270d6684
fffffff0270d66c8: str	x20, [sp, #72]
fffffff0270d66cc: orr	x10, x9, x8
fffffff0270d66d0: cbz	x10, 0xfffffff0270d6720
fffffff0270d66d4: mov	w10, #0x1                   	// #1
fffffff0270d66d8: mov	w11, #0x4                   	// #4
fffffff0270d66dc: rbit	x12, x8
fffffff0270d66e0: clz	x12, x12
fffffff0270d66e4: add	w12, w12, #0x40
fffffff0270d66e8: rbit	x13, x9
fffffff0270d66ec: clz	x13, x13
fffffff0270d66f0: cmp	x9, #0x0
fffffff0270d66f4: csel	w12, w12, w13, eq	// eq = none
fffffff0270d66f8: lsl	x13, x10, x12
fffffff0270d66fc: tst	x12, #0x40
fffffff0270d6700: csel	x14, xzr, x13, ne	// ne = any
fffffff0270d6704: csel	x13, x13, xzr, ne	// ne = any
fffffff0270d6708: bic	x8, x8, x13
fffffff0270d670c: bic	x9, x9, x14
fffffff0270d6710: add	x12, x21, x12, lsl #6
fffffff0270d6714: strb	w11, [x12, #32]
fffffff0270d6718: orr	x12, x9, x8
fffffff0270d671c: cbnz	x12, 0xfffffff0270d66dc
fffffff0270d6720: mov	x10, #0x0                   	// #0
fffffff0270d6724: mov	w22, #0x55ed                	// #21997
fffffff0270d6728: movk	w22, #0xacce, lsl #16
fffffff0270d672c: adrp	x24, 0xfffffff027090000
fffffff0270d6730: add	x24, x24, #0x320                                     ; ADDR 0xfffffff027090320
fffffff0270d6734: ldp	x8, x9, [x24]
fffffff0270d6738: adrp	x20, 0xfffffff027092000
fffffff0270d673c: add	x20, x20, #0x200                                     ; ADDR 0xfffffff027092200
fffffff0270d6740: mov	w11, #0x2420                	// #9248
fffffff0270d6744: mov	w12, #0x1                   	// #1
fffffff0270d6748: b	0xfffffff0270d6758                                     ; @0xfffffff0270d6758
fffffff0270d674c: add	x10, x10, #0x1
fffffff0270d6750: cmp	x10, #0x44
fffffff0270d6754: b.eq	0xfffffff0270d6920  // b.none
fffffff0270d6758: add	x17, x10, x10, lsl #3
fffffff0270d675c: add	x15, x20, x17, lsl #4
fffffff0270d6760: ldrh	w0, [x15, #4]
fffffff0270d6764: tst	w0, w11
fffffff0270d6768: b.ne	0xfffffff0270d6778  // b.any
fffffff0270d676c: ldrb	w13, [x15, #6]
fffffff0270d6770: cmp	w13, #0xa
fffffff0270d6774: b.ne	0xfffffff0270d674c  // b.any
fffffff0270d6778: lsl	x14, x12, x10
fffffff0270d677c: tst	x10, #0x40
fffffff0270d6780: csel	x13, x14, xzr, ne	// ne = any
fffffff0270d6784: csel	x14, xzr, x14, ne	// ne = any
fffffff0270d6788: orr	x8, x14, x8
fffffff0270d678c: orr	x9, x13, x9
fffffff0270d6790: stp	x8, x9, [x24]
fffffff0270d6794: mov	x16, x15
fffffff0270d6798: ldr	w1, [x16, #8]!
fffffff0270d679c: cmp	w1, w22
fffffff0270d67a0: b.ne	0xfffffff0270d68c0  // b.any
fffffff0270d67a4: mov	w1, #0x0                   	// #0
fffffff0270d67a8: and	w2, w0, #0x20202020
fffffff0270d67ac: b	0xfffffff0270d67dc                                     ; @0xfffffff0270d67dc
fffffff0270d67b0: add	w1, w1, #0x1
fffffff0270d67b4: add	x3, x20, x17, lsl #4
fffffff0270d67b8: eor	x16, x20, x3
fffffff0270d67bc: tst	x16, #0xffc0000000000000
fffffff0270d67c0: b.eq	0xfffffff0270d67c8  // b.none
fffffff0270d67c4: movk	x3, #0xc8a2, lsl #48
fffffff0270d67c8: add	x16, x3, #0x8
fffffff0270d67cc: add	x16, x16, w1, uxtw #3
fffffff0270d67d0: ldr	w3, [x16]
fffffff0270d67d4: cmp	w3, w22
fffffff0270d67d8: b.ne	0xfffffff0270d68c0  // b.any
fffffff0270d67dc: ldrb	w3, [x16, #7]
fffffff0270d67e0: tst	w3, #0xc
fffffff0270d67e4: b.eq	0xfffffff0270d67b0  // b.none
fffffff0270d67e8: ldrb	w3, [x16, #4]
fffffff0270d67ec: cmp	w3, #0x5
fffffff0270d67f0: b.cs	0xfffffff0270d6814  // b.hs, b.nlast
fffffff0270d67f4: add	x16, x3, x3, lsl #1
fffffff0270d67f8: adrp	x3, 0xfffffff027090000
fffffff0270d67fc: add	x3, x3, #0x820                                       ; ADDR 0xfffffff027090820
fffffff0270d6800: add	x3, x3, x16, lsl #4
fffffff0270d6804: ldp	x3, x16, [x3, #32]
fffffff0270d6808: orr	x4, x3, x16
fffffff0270d680c: cbnz	x4, 0xfffffff0270d683c
fffffff0270d6810: b	0xfffffff0270d67b0                                     ; @0xfffffff0270d67b0
fffffff0270d6814: cmp	w3, #0x6
fffffff0270d6818: b.ne	0xfffffff0270d6834  // b.any
fffffff0270d681c: ldrb	w16, [x16, #5]
fffffff0270d6820: lsl	x3, x12, x16
fffffff0270d6824: tst	x16, #0x40
fffffff0270d6828: csel	x16, x3, xzr, ne	// ne = any
fffffff0270d682c: csel	x3, xzr, x3, ne	// ne = any
fffffff0270d6830: b	0xfffffff0270d683c                                     ; @0xfffffff0270d683c
fffffff0270d6834: mov	x16, #0x0                   	// #0
fffffff0270d6838: mov	w3, #0xff                  	// #255
fffffff0270d683c: rbit	x4, x16
fffffff0270d6840: clz	x4, x4
fffffff0270d6844: add	w4, w4, #0x40
fffffff0270d6848: rbit	x5, x3
fffffff0270d684c: clz	x5, x5
fffffff0270d6850: cmp	x3, #0x0
fffffff0270d6854: csel	w6, w4, w5, eq	// eq = none
fffffff0270d6858: lsl	x5, x12, x6
fffffff0270d685c: tst	x6, #0x40
fffffff0270d6860: csel	x4, xzr, x5, ne	// ne = any
fffffff0270d6864: csel	x5, x5, xzr, ne	// ne = any
fffffff0270d6868: cbz	w2, 0xfffffff0270d6898
fffffff0270d686c: cmp	w6, #0x4
fffffff0270d6870: b.ls	0xfffffff0270d6898  // b.plast
fffffff0270d6874: ldp	x6, x7, [x15, #128]
fffffff0270d6878: orr	x7, x7, x5
fffffff0270d687c: orr	x6, x6, x4
fffffff0270d6880: stp	x6, x7, [x15, #128]
fffffff0270d6884: bic	x16, x16, x5
fffffff0270d6888: bic	x3, x3, x4
fffffff0270d688c: orr	x4, x3, x16
fffffff0270d6890: cbnz	x4, 0xfffffff0270d683c
fffffff0270d6894: b	0xfffffff0270d67b0                                     ; @0xfffffff0270d67b0
fffffff0270d6898: tbnz	w0, #10, 0xfffffff0270d68b4
fffffff0270d689c: ldurb	w7, [x15, #6]
fffffff0270d68a0: cmp	w7, #0xa
fffffff0270d68a4: b.ne	0xfffffff0270d6884  // b.any
fffffff0270d68a8: cmp	w6, #0x5
fffffff0270d68ac: b.cc	0xfffffff0270d6874  // b.lo, b.ul, b.last
fffffff0270d68b0: b	0xfffffff0270d6884                                     ; @0xfffffff0270d6884
fffffff0270d68b4: cmp	w6, #0x4
fffffff0270d68b8: b.ls	0xfffffff0270d6874  // b.plast
fffffff0270d68bc: b	0xfffffff0270d6884                                     ; @0xfffffff0270d6884
fffffff0270d68c0: ldp	x15, x16, [x15, #128]
fffffff0270d68c4: orr	x17, x15, x16
fffffff0270d68c8: cbz	x17, 0xfffffff0270d674c
fffffff0270d68cc: rbit	x17, x16
fffffff0270d68d0: clz	x17, x17
fffffff0270d68d4: add	w17, w17, #0x40
fffffff0270d68d8: rbit	x0, x15
fffffff0270d68dc: clz	x0, x0
fffffff0270d68e0: cmp	x15, #0x0
fffffff0270d68e4: csel	w17, w17, w0, eq	// eq = none
fffffff0270d68e8: lsl	x0, x12, x17
fffffff0270d68ec: tst	x17, #0x40
fffffff0270d68f0: csel	x1, xzr, x0, ne	// ne = any
fffffff0270d68f4: csel	x0, x0, xzr, ne	// ne = any
fffffff0270d68f8: bic	x16, x16, x0
fffffff0270d68fc: bic	x15, x15, x1
fffffff0270d6900: add	x17, x21, x17, lsl #6
fffffff0270d6904: ldp	x0, x1, [x17, #48]
fffffff0270d6908: orr	x1, x1, x13
fffffff0270d690c: orr	x0, x0, x14
fffffff0270d6910: stp	x0, x1, [x17, #48]
fffffff0270d6914: orr	x17, x15, x16
fffffff0270d6918: cbnz	x17, 0xfffffff0270d68cc
fffffff0270d691c: b	0xfffffff0270d674c                                     ; @0xfffffff0270d674c
fffffff0270d6920: ldapr	x10, [x19]
fffffff0270d6924: tbnz	w10, #11, 0xfffffff0270d9334
fffffff0270d6928: lsr	x10, x9, #1
fffffff0270d692c: and	x10, x10, #0x5555555555555555
fffffff0270d6930: sub	x9, x9, x10
fffffff0270d6934: and	x10, x9, #0x3333333333333333
fffffff0270d6938: lsr	x9, x9, #2
fffffff0270d693c: and	x9, x9, #0x3333333333333333
fffffff0270d6940: add	x9, x10, x9
fffffff0270d6944: add	x9, x9, x9, lsr #4
fffffff0270d6948: and	x9, x9, #0xf0f0f0f0f0f0f0f
fffffff0270d694c: mov	x10, #0x101010101010101     	// #72340172838076673
fffffff0270d6950: mul	x9, x9, x10
fffffff0270d6954: lsr	x9, x9, #56
fffffff0270d6958: lsr	x11, x8, #1
fffffff0270d695c: and	x11, x11, #0x5555555555555555
fffffff0270d6960: sub	x8, x8, x11
fffffff0270d6964: and	x11, x8, #0x3333333333333333
fffffff0270d6968: lsr	x8, x8, #2
fffffff0270d696c: and	x8, x8, #0x3333333333333333
fffffff0270d6970: add	x8, x11, x8
fffffff0270d6974: add	x8, x8, x8, lsr #4
fffffff0270d6978: and	x8, x8, #0xf0f0f0f0f0f0f0f
fffffff0270d697c: mul	x8, x8, x10
fffffff0270d6980: lsr	x8, x8, #56
fffffff0270d6984: add	w8, w9, w8
fffffff0270d6988: mov	w9, #0x220                 	// #544
fffffff0270d698c: mov	w10, #0x3fff                	// #16383
fffffff0270d6990: madd	w8, w8, w9, w10
fffffff0270d6994: lsr	w22, w8, #14
fffffff0270d6998: mov	w0, #0x2                   	// #2
fffffff0270d699c: mov	x1, x22
fffffff0270d69a0: mov	w2, #0x2                   	// #2
fffffff0270d69a4: bl	0xfffffff0270d3c00                                    ; @0xfffffff0270d3c00
fffffff0270d69a8: adrp	x8, 0xfffffff027090000
fffffff0270d69ac: str	w22, [x8, #4036]
fffffff0270d69b0: adrp	x8, 0xfffffff027106000
fffffff0270d69b4: add	x8, x8, #0x1c0                                       ; ADDR 0xfffffff0271061c0
fffffff0270d69b8: ldapr	x8, [x8]
fffffff0270d69bc: tbz	w8, #8, 0xfffffff0270d933c
fffffff0270d69c0: adrp	x8, 0xfffffff027101000
fffffff0270d69c4: ldr	w8, [x8, #2928]
fffffff0270d69c8: adrp	x14, 0xfffffff027101000
fffffff0270d69cc: add	x14, x14, #0xb80                                     ; ADDR 0xfffffff027101b80
fffffff0270d69d0: adrp	x19, 0xfffffff027092000
fffffff0270d69d4: add	x19, x19, #0x200                                     ; ADDR 0xfffffff027092200
fffffff0270d69d8: cbz	w8, 0xfffffff0270d6a30
fffffff0270d69dc: mov	x9, #0x0                   	// #0
fffffff0270d69e0: b	0xfffffff0270d69f0                                     ; @0xfffffff0270d69f0
fffffff0270d69e4: add	x9, x9, #0x1
fffffff0270d69e8: subs	x8, x8, #0x1
fffffff0270d69ec: b.eq	0xfffffff0270d6a30  // b.none
fffffff0270d69f0: add	x11, x9, x9, lsl #1
fffffff0270d69f4: add	x10, x14, x11, lsl #3
fffffff0270d69f8: eor	x16, x14, x10
fffffff0270d69fc: tst	x16, #0xffc0000000000000
fffffff0270d6a00: b.eq	0xfffffff0270d6a08  // b.none
fffffff0270d6a04: movk	x10, #0xc8a2, lsl #48
fffffff0270d6a08: ldr	x12, [x10]
fffffff0270d6a0c: subs	x11, x0, x12
fffffff0270d6a10: b.cc	0xfffffff0270d69e4  // b.lo, b.ul, b.last
fffffff0270d6a14: ldr	w13, [x10, #16]
fffffff0270d6a18: add	x12, x12, x13, lsl #14
fffffff0270d6a1c: cmp	x0, x12
fffffff0270d6a20: b.cs	0xfffffff0270d69e4  // b.hs, b.nlast
fffffff0270d6a24: ldr	x8, [x10, #8]
fffffff0270d6a28: add	x0, x11, x8
fffffff0270d6a2c: b	0xfffffff0270d6a34                                     ; @0xfffffff0270d6a34
fffffff0270d6a30: bl	0xfffffff0270e0018                                    ; @0xfffffff0270e0018
fffffff0270d6a34: mov	x13, #0x0                   	// #0
fffffff0270d6a38: adrp	x8, 0xfffffff027100000
fffffff0270d6a3c: str	x0, [x8, #256]
fffffff0270d6a40: mov	w9, #0x1                   	// #1
fffffff0270d6a44: mov	x10, #0x101010101010101     	// #72340172838076673
fffffff0270d6a48: mov	x11, #0x7fffffffffffffff    	// #9223372036854775807
fffffff0270d6a4c: mov	x12, #0xffffffffffffffff    	// #-1
fffffff0270d6a50: mov	w14, #0x4                   	// #4
fffffff0270d6a54: mov	w15, #0x9                   	// #9
fffffff0270d6a58: mov	w16, #0xa                   	// #10
fffffff0270d6a5c: mov	w17, #0x2                   	// #2
fffffff0270d6a60: mov	w3, #0x8                   	// #8
fffffff0270d6a64: b	0xfffffff0270d6a80                                     ; @0xfffffff0270d6a80
fffffff0270d6a68: ldr	x13, [sp, #88]
fffffff0270d6a6c: add	x13, x13, #0x1
fffffff0270d6a70: cmp	x13, #0x44
fffffff0270d6a74: adrp	x19, 0xfffffff027092000
fffffff0270d6a78: add	x19, x19, #0x200                                     ; ADDR 0xfffffff027092200
fffffff0270d6a7c: b.eq	0xfffffff0270d6d88  // b.none
fffffff0270d6a80: mov	x4, #0x0                   	// #0
fffffff0270d6a84: lsl	x8, x13, #3
fffffff0270d6a88: str	x13, [sp, #88]
fffffff0270d6a8c: str	x8, [sp, #112]
fffffff0270d6a90: add	x8, x8, x13
fffffff0270d6a94: add	x6, x19, x8, lsl #4
fffffff0270d6a98: add	x8, x6, #0x8
fffffff0270d6a9c: str	x8, [sp, #104]
fffffff0270d6aa0: b	0xfffffff0270d6ab0                                     ; @0xfffffff0270d6ab0
fffffff0270d6aa4: add	x4, x4, #0x1
fffffff0270d6aa8: cmp	x4, #0x5
fffffff0270d6aac: b.eq	0xfffffff0270d6a68  // b.none
fffffff0270d6ab0: sub	w8, w4, #0x1
fffffff0270d6ab4: ldr	x13, [sp, #104]
fffffff0270d6ab8: add	x22, x13, w8, uxtw #3
fffffff0270d6abc: cbz	x4, 0xfffffff0270d6b18
fffffff0270d6ac0: ldr	w8, [x22]
fffffff0270d6ac4: mov	w13, #0x55ed                	// #21997
fffffff0270d6ac8: movk	w13, #0xacce, lsl #16
fffffff0270d6acc: cmp	w8, w13
fffffff0270d6ad0: b.ne	0xfffffff0270d6a68  // b.any
fffffff0270d6ad4: ldrb	w8, [x22, #4]
fffffff0270d6ad8: cmp	x8, #0x5
fffffff0270d6adc: b.cs	0xfffffff0270d6af8  // b.hs, b.nlast
fffffff0270d6ae0: add	x8, x8, x8, lsl #1
fffffff0270d6ae4: adrp	x13, 0xfffffff027090000
fffffff0270d6ae8: add	x13, x13, #0x820                                     ; ADDR 0xfffffff027090820
fffffff0270d6aec: add	x8, x13, x8, lsl #4
fffffff0270d6af0: ldp	x26, x19, [x8, #32]
fffffff0270d6af4: b	0xfffffff0270d6b88                                     ; @0xfffffff0270d6b88
fffffff0270d6af8: ldrb	w8, [x22, #5]
fffffff0270d6afc: cmp	w8, #0xff
fffffff0270d6b00: b.eq	0xfffffff0270d6b18  // b.none
fffffff0270d6b04: lsl	x13, x9, x8
fffffff0270d6b08: tst	x8, #0x40
fffffff0270d6b0c: csel	x19, x13, xzr, ne	// ne = any
fffffff0270d6b10: csel	x26, xzr, x13, ne	// ne = any
fffffff0270d6b14: b	0xfffffff0270d6b20                                     ; @0xfffffff0270d6b20
fffffff0270d6b18: mov	x19, #0x0                   	// #0
fffffff0270d6b1c: mov	w26, #0xff                  	// #255
fffffff0270d6b20: rbit	x8, x19
fffffff0270d6b24: clz	x8, x8
fffffff0270d6b28: add	w8, w8, #0x40
fffffff0270d6b2c: rbit	x13, x26
fffffff0270d6b30: clz	x13, x13
fffffff0270d6b34: cmp	x26, #0x0
fffffff0270d6b38: csel	w25, w8, w13, eq	// eq = none
fffffff0270d6b3c: lsl	x8, x9, x25
fffffff0270d6b40: tst	x25, #0x40
fffffff0270d6b44: csel	x13, xzr, x8, ne	// ne = any
fffffff0270d6b48: csel	x8, x8, xzr, ne	// ne = any
fffffff0270d6b4c: stp	x8, x13, [sp, #120]
fffffff0270d6b50: cbz	x4, 0xfffffff0270d6b60
fffffff0270d6b54: ldrb	w8, [x22, #6]
fffffff0270d6b58: cmp	w8, #0x46
fffffff0270d6b5c: b.ne	0xfffffff0270d6b94  // b.any
fffffff0270d6b60: adrp	x8, 0xfffffff027091000
fffffff0270d6b64: add	x8, x8, #0xfb0                                       ; STR ".d" @0xfffffff027091fb0
fffffff0270d6b68: add	x8, x8, x25, lsl #6
fffffff0270d6b6c: ldp	x23, x21, [x8, #48]
fffffff0270d6b70: orr	x8, x23, x21
fffffff0270d6b74: cbnz	x8, 0xfffffff0270d6ba4
fffffff0270d6b78: ldr	x8, [sp, #120]
fffffff0270d6b7c: bic	x19, x19, x8
fffffff0270d6b80: ldr	x8, [sp, #128]
fffffff0270d6b84: bic	x26, x26, x8
fffffff0270d6b88: orr	x8, x26, x19
fffffff0270d6b8c: cbnz	x8, 0xfffffff0270d6b20
fffffff0270d6b90: b	0xfffffff0270d6aa4                                     ; @0xfffffff0270d6aa4
fffffff0270d6b94: lsl	x13, x9, x8
fffffff0270d6b98: tst	x8, #0x40
fffffff0270d6b9c: csel	x21, x13, xzr, ne	// ne = any
fffffff0270d6ba0: csel	x23, xzr, x13, ne	// ne = any
fffffff0270d6ba4: ldr	x8, [sp, #112]
fffffff0270d6ba8: add	x8, x8, x25
fffffff0270d6bac: b	0xfffffff0270d6be0                                     ; @0xfffffff0270d6be0
fffffff0270d6bb0: ldrb	w20, [x22, #7]
fffffff0270d6bb4: bic	x21, x21, x27
fffffff0270d6bb8: bic	x23, x23, x7
fffffff0270d6bbc: tst	w20, w15
fffffff0270d6bc0: and	w13, w13, #0xfc
fffffff0270d6bc4: cinc	w13, w13, ne	// ne = any
fffffff0270d6bc8: tst	w20, w16
fffffff0270d6bcc: csel	w1, wzr, w17, eq	// eq = none
fffffff0270d6bd0: orr	w13, w13, w1
fffffff0270d6bd4: strb	w13, [x0, x5]
fffffff0270d6bd8: orr	x13, x23, x21
fffffff0270d6bdc: cbz	x13, 0xfffffff0270d6b78
fffffff0270d6be0: rbit	x13, x21
fffffff0270d6be4: clz	x13, x13
fffffff0270d6be8: add	w13, w13, #0x40
fffffff0270d6bec: rbit	x5, x23
fffffff0270d6bf0: clz	x5, x5
fffffff0270d6bf4: cmp	x23, #0x0
fffffff0270d6bf8: csel	w13, w13, w5, eq	// eq = none
fffffff0270d6bfc: lsl	x5, x9, x13
fffffff0270d6c00: ldp	x20, x28, [x24]
fffffff0270d6c04: lsr	x7, x28, #1
fffffff0270d6c08: and	x7, x7, #0x5555555555555555
fffffff0270d6c0c: sub	x1, x28, x7
fffffff0270d6c10: lsr	x7, x20, #1
fffffff0270d6c14: and	x7, x7, #0x5555555555555555
fffffff0270d6c18: sub	x2, x20, x7
fffffff0270d6c1c: tst	x13, #0x40
fffffff0270d6c20: csel	x7, xzr, x5, ne	// ne = any
fffffff0270d6c24: csel	x27, x5, xzr, ne	// ne = any
fffffff0270d6c28: and	x5, x1, #0x3333333333333333
fffffff0270d6c2c: lsr	x1, x1, #2
fffffff0270d6c30: and	x1, x1, #0x3333333333333333
fffffff0270d6c34: add	x1, x5, x1
fffffff0270d6c38: add	x1, x1, x1, lsr #4
fffffff0270d6c3c: and	x1, x1, #0xf0f0f0f0f0f0f0f
fffffff0270d6c40: mul	x1, x1, x10
fffffff0270d6c44: lsr	x1, x1, #56
fffffff0270d6c48: and	x5, x2, #0x3333333333333333
fffffff0270d6c4c: lsr	x2, x2, #2
fffffff0270d6c50: and	x2, x2, #0x3333333333333333
fffffff0270d6c54: add	x2, x5, x2
fffffff0270d6c58: add	x2, x2, x2, lsr #4
fffffff0270d6c5c: and	x2, x2, #0xf0f0f0f0f0f0f0f
fffffff0270d6c60: mul	x2, x2, x10
fffffff0270d6c64: add	x1, x1, x2, lsr #56
fffffff0270d6c68: mvn	w2, w13
fffffff0270d6c6c: lsr	x2, x11, x2
fffffff0270d6c70: lsl	x13, x12, x13
fffffff0270d6c74: orr	x2, x13, x2
fffffff0270d6c78: csel	x2, x13, x2, ne	// ne = any
fffffff0270d6c7c: csel	x13, xzr, x13, ne	// ne = any
fffffff0270d6c80: bic	x13, x20, x13
fffffff0270d6c84: bic	x2, x28, x2
fffffff0270d6c88: lsr	x5, x2, #1
fffffff0270d6c8c: and	x5, x5, #0x5555555555555555
fffffff0270d6c90: sub	x2, x2, x5
fffffff0270d6c94: and	x5, x2, #0x3333333333333333
fffffff0270d6c98: lsr	x2, x2, #2
fffffff0270d6c9c: and	x2, x2, #0x3333333333333333
fffffff0270d6ca0: add	x2, x5, x2
fffffff0270d6ca4: add	x2, x2, x2, lsr #4
fffffff0270d6ca8: and	x2, x2, #0xf0f0f0f0f0f0f0f
fffffff0270d6cac: mul	x2, x2, x10
fffffff0270d6cb0: lsr	x5, x13, #1
fffffff0270d6cb4: and	x5, x5, #0x5555555555555555
fffffff0270d6cb8: sub	x13, x13, x5
fffffff0270d6cbc: and	x5, x13, #0x3333333333333333
fffffff0270d6cc0: lsr	x13, x13, #2
fffffff0270d6cc4: and	x13, x13, #0x3333333333333333
fffffff0270d6cc8: add	x13, x5, x13
fffffff0270d6ccc: add	x13, x13, x13, lsr #4
fffffff0270d6cd0: and	x13, x13, #0xf0f0f0f0f0f0f0f
fffffff0270d6cd4: mul	x13, x13, x10
fffffff0270d6cd8: mul	x1, x1, x8
fffffff0270d6cdc: add	x13, x1, x13, lsr #56
fffffff0270d6ce0: add	x5, x13, x2, lsr #56
fffffff0270d6ce4: cmp	w25, #0x4
fffffff0270d6ce8: b.hi	0xfffffff0270d6d00  // b.pmore
fffffff0270d6cec: ldrb	w13, [x6, #6]
fffffff0270d6cf0: cmp	w13, #0xff
fffffff0270d6cf4: b.eq	0xfffffff0270d6d34  // b.none
fffffff0270d6cf8: mov	w13, #0x4                   	// #4
fffffff0270d6cfc: b	0xfffffff0270d6d44                                     ; @0xfffffff0270d6d44
fffffff0270d6d00: ldrh	w13, [x6, #4]
fffffff0270d6d04: ldrb	w1, [x0, x5]
fffffff0270d6d08: mov	w2, #0xa0a0                	// #41120
fffffff0270d6d0c: tst	w13, w2
fffffff0270d6d10: csel	w13, wzr, w14, eq	// eq = none
fffffff0270d6d14: and	w1, w1, #0xfffffffb
fffffff0270d6d18: orr	w13, w13, w1
fffffff0270d6d1c: strb	w13, [x0, x5]
fffffff0270d6d20: ldrh	w1, [x6, #4]
fffffff0270d6d24: mov	w2, #0xa0                  	// #160
fffffff0270d6d28: tst	w1, w2
fffffff0270d6d2c: csel	w20, wzr, w3, eq	// eq = none
fffffff0270d6d30: b	0xfffffff0270d6d70                                     ; @0xfffffff0270d6d70
fffffff0270d6d34: ldrh	w13, [x6, #4]
fffffff0270d6d38: mov	w1, #0xc08                 	// #3080
fffffff0270d6d3c: tst	w13, w1
fffffff0270d6d40: csel	w13, wzr, w14, eq	// eq = none
fffffff0270d6d44: ldrb	w1, [x0, x5]
fffffff0270d6d48: and	w1, w1, #0xfffffffb
fffffff0270d6d4c: orr	w13, w1, w13
fffffff0270d6d50: strb	w13, [x0, x5]
fffffff0270d6d54: ldrb	w1, [x6, #6]
fffffff0270d6d58: cmp	w1, #0x3
fffffff0270d6d5c: b.ne	0xfffffff0270d6d68  // b.any
fffffff0270d6d60: mov	w20, #0x8                   	// #8
fffffff0270d6d64: b	0xfffffff0270d6d70                                     ; @0xfffffff0270d6d70
fffffff0270d6d68: ldrb	w1, [x6, #4]
fffffff0270d6d6c: and	w20, w1, #0x8
fffffff0270d6d70: and	w13, w13, #0xfffffff7
fffffff0270d6d74: orr	w13, w20, w13
fffffff0270d6d78: strb	w13, [x0, x5]
fffffff0270d6d7c: cbnz	x4, 0xfffffff0270d6bb0
fffffff0270d6d80: mov	w20, #0x1                   	// #1
fffffff0270d6d84: b	0xfffffff0270d6bb4                                     ; @0xfffffff0270d6bb4
fffffff0270d6d88: mov	x8, #0x0                   	// #0
fffffff0270d6d8c: ldp	x11, x9, [x24]
fffffff0270d6d90: lsr	x10, x9, #1
fffffff0270d6d94: and	x10, x10, #0x5555555555555555
fffffff0270d6d98: sub	x9, x9, x10
fffffff0270d6d9c: and	x10, x9, #0x3333333333333333
fffffff0270d6da0: lsr	x9, x9, #2
fffffff0270d6da4: and	x9, x9, #0x3333333333333333
fffffff0270d6da8: add	x9, x10, x9
fffffff0270d6dac: add	x9, x9, x9, lsr #4
fffffff0270d6db0: and	x9, x9, #0xf0f0f0f0f0f0f0f
fffffff0270d6db4: mov	x10, #0x101010101010101     	// #72340172838076673
fffffff0270d6db8: mul	x9, x9, x10
fffffff0270d6dbc: lsr	x9, x9, #56
fffffff0270d6dc0: lsr	x12, x11, #1
fffffff0270d6dc4: and	x12, x12, #0x5555555555555555
fffffff0270d6dc8: sub	x12, x11, x12
fffffff0270d6dcc: and	x13, x12, #0x3333333333333333
fffffff0270d6dd0: lsr	x12, x12, #2
fffffff0270d6dd4: and	x12, x12, #0x3333333333333333
fffffff0270d6dd8: add	x12, x13, x12
fffffff0270d6ddc: add	x12, x12, x12, lsr #4
fffffff0270d6de0: and	x12, x12, #0xf0f0f0f0f0f0f0f
fffffff0270d6de4: mul	x10, x12, x10
fffffff0270d6de8: add	x9, x9, x10, lsr #56
fffffff0270d6dec: adrp	x24, 0xfffffff027100000
fffffff0270d6df0: ldr	x10, [x24, #256]
fffffff0270d6df4: and	w12, w11, #0x1f
fffffff0270d6df8: ubfx	w13, w11, #1, #4
fffffff0270d6dfc: and	w13, w13, #0x55555555
