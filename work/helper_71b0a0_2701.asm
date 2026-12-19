0xfffffff00871b0a0: hint	#34
0xfffffff00871b0a4: pacibsp
0xfffffff00871b0a8: stp	x22, x21, [sp, #-48]!
0xfffffff00871b0ac: stp	x20, x19, [sp, #16]
0xfffffff00871b0b0: stp	x29, x30, [sp, #32]
0xfffffff00871b0b4: add	x29, sp, #32                    ; =32
0xfffffff00871b0b8: mov	x19, x3
0xfffffff00871b0bc: mov	x20, x2
0xfffffff00871b0c0: mov	x21, x1
0xfffffff00871b0c4: bl	#-1203288 ; -> 0xfffffff0085f546c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x304
0xfffffff00871b0c8: cbz	x0, #368 ; -> 0xfffffff00871b238 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x580
0xfffffff00871b0cc: cbz	x21, #120 ; -> 0xfffffff00871b144 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x48c
0xfffffff00871b0d0: adrp	x8, #-21254144
0xfffffff00871b0d4: ldr	q0, [x8, #1344]
0xfffffff00871b0d8: adrp	x8, #-21254144
0xfffffff00871b0dc: ldr	q1, [x8, #1360]
0xfffffff00871b0e0: dup	v3.2d, x21
0xfffffff00871b0e4: movi	v2.2d, #0000000000000000
0xfffffff00871b0e8: mov	w8, #64
0xfffffff00871b0ec: movi	v4.4s, #1
0xfffffff00871b0f0: mov	w9, #4
0xfffffff00871b0f4: dup	v5.2d, x9
0xfffffff00871b0f8: neg	v6.2d, v1.2d
0xfffffff00871b0fc: ushl	v6.2d, v3.2d, v6.2d
0xfffffff00871b100: neg	v7.2d, v0.2d
0xfffffff00871b104: ushl	v7.2d, v3.2d, v7.2d
0xfffffff00871b108: uzp1	v6.4s, v6.4s, v7.4s
0xfffffff00871b10c: and	v6.16b, v6.16b, v4.16b
0xfffffff00871b110: add	v2.4s, v6.4s, v2.4s
0xfffffff00871b114: add	v0.2d, v0.2d, v5.2d
0xfffffff00871b118: add	v1.2d, v1.2d, v5.2d
0xfffffff00871b11c: subs	x8, x8, #4                      ; =4
0xfffffff00871b120: b.ne	#-40 ; -> 0xfffffff00871b0f8 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x440
0xfffffff00871b124: addv	s0, v2.4s
0xfffffff00871b128: fmov	w11, s0
0xfffffff00871b12c: ldr	x8, [x0, #16]
0xfffffff00871b130: ldr	w10, [x8, #4]
0xfffffff00871b134: cmp	w11, w10
0xfffffff00871b138: b.le	#24 ; -> 0xfffffff00871b150 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x498
0xfffffff00871b13c: mov	w8, #-1018
0xfffffff00871b140: b	#252 ; -> 0xfffffff00871b23c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x584
0xfffffff00871b144: ldr	x8, [x0, #16]
0xfffffff00871b148: ldr	w10, [x8, #4]
0xfffffff00871b14c: mov	x11, x10
0xfffffff00871b150: ldr	w9, [x19]
0xfffffff00871b154: mov	w8, #-1018
0xfffffff00871b158: cmp	w9, w11
0xfffffff00871b15c: b.gt	#224 ; -> 0xfffffff00871b23c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x584
0xfffffff00871b160: tbnz	w9, #31, #220 ; -> 0xfffffff00871b23c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x584
0xfffffff00871b164: cbz	w9, #112 ; -> 0xfffffff00871b1d4 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x51c
0xfffffff00871b168: mov	x11, #0
0xfffffff00871b16c: mov	x8, #0
0xfffffff00871b170: add	x12, x19, #4                    ; =4
0xfffffff00871b174: mov	w13, #1
0xfffffff00871b178: mov	x14, x9
0xfffffff00871b17c: add	x17, x12, x11, lsl #3
0xfffffff00871b180: eor	x16, x12, x17
0xfffffff00871b184: tst	x16, #0xffc0000000000000
0xfffffff00871b188: b.eq	#8 ; -> 0xfffffff00871b190 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x4d8
0xfffffff00871b18c: movk	x17, #51362, lsl #48
0xfffffff00871b190: ldr	w15, [x17]
0xfffffff00871b194: cmp	w15, w10
0xfffffff00871b198: b.hs	#-92 ; -> 0xfffffff00871b13c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x484
0xfffffff00871b19c: cbz	x21, #12 ; -> 0xfffffff00871b1a8 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x4f0
0xfffffff00871b1a0: lsr	x16, x21, x15
0xfffffff00871b1a4: tbz	w16, #0, #-104 ; -> 0xfffffff00871b13c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x484
0xfffffff00871b1a8: ldr	w16, [x17, #4]
0xfffffff00871b1ac: cmp	w16, #1                         ; =1
0xfffffff00871b1b0: b.hi	#-116 ; -> 0xfffffff00871b13c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x484
0xfffffff00871b1b4: lsl	w15, w13, w15
0xfffffff00871b1b8: sxtw	x15, w15
0xfffffff00871b1bc: orr	x8, x8, x15
0xfffffff00871b1c0: add	x11, x11, #1                    ; =1
0xfffffff00871b1c4: subs	x14, x14, #1                    ; =1
0xfffffff00871b1c8: b.ne	#-76 ; -> 0xfffffff00871b17c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x4c4
0xfffffff00871b1cc: cbz	w20, #16 ; -> 0xfffffff00871b1dc __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x524
0xfffffff00871b1d0: b	#96 ; -> 0xfffffff00871b230 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x578
0xfffffff00871b1d4: mov	x8, #0
0xfffffff00871b1d8: cbnz	w20, #88 ; -> 0xfffffff00871b230 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x578
0xfffffff00871b1dc: ldr	w10, [x0, #4]
0xfffffff00871b1e0: sub	w10, w10, #9                    ; =9
0xfffffff00871b1e4: cmp	w10, #1                         ; =1
0xfffffff00871b1e8: b.hi	#72 ; -> 0xfffffff00871b230 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x578
0xfffffff00871b1ec: cmp	w9, #2                          ; =2
0xfffffff00871b1f0: b.ne	#96 ; -> 0xfffffff00871b250 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x598
0xfffffff00871b1f4: cmp	x8, #12                         ; =12
0xfffffff00871b1f8: ccmp	x8, #3, #4, ne
0xfffffff00871b1fc: b.ne	#60 ; -> 0xfffffff00871b238 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x580
0xfffffff00871b200: mov	x8, #0
0xfffffff00871b204: add	x9, x19, #4                     ; =4
0xfffffff00871b208: mov	w10, #2
0xfffffff00871b20c: add	x11, x9, x8, lsl #3
0xfffffff00871b210: ldr	w12, [x11, #4]
0xfffffff00871b214: cbnz	w12, #16 ; -> 0xfffffff00871b224 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x56c
0xfffffff00871b218: ldr	w11, [x11]
0xfffffff00871b21c: tst	w11, #0xfffffffd
0xfffffff00871b220: b.ne	#24 ; -> 0xfffffff00871b238 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x580
0xfffffff00871b224: add	x8, x8, #1                      ; =1
0xfffffff00871b228: subs	x10, x10, #1                    ; =1
0xfffffff00871b22c: b.ne	#-32 ; -> 0xfffffff00871b20c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x554
0xfffffff00871b230: mov	w8, #0
0xfffffff00871b234: b	#8 ; -> 0xfffffff00871b23c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x584
0xfffffff00871b238: mov	w8, #-1002
0xfffffff00871b23c: mov	x0, x8
0xfffffff00871b240: ldp	x29, x30, [sp, #32]
0xfffffff00871b244: ldp	x20, x19, [sp, #16]
0xfffffff00871b248: ldp	x22, x21, [sp], #48
0xfffffff00871b24c: retab
0xfffffff00871b250: cmp	w9, #2                          ; =2
0xfffffff00871b254: mov	w8, #-1002
0xfffffff00871b258: csel	w8, w8, wzr, gt
0xfffffff00871b25c: b	#-32 ; -> 0xfffffff00871b23c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x584
0xfffffff00871b260: hint	#34
0xfffffff00871b264: sub	sp, sp, #16                     ; =16
0xfffffff00871b268: str	wzr, [sp, #12]
0xfffffff00871b26c: ldr	w8, [x0]
0xfffffff00871b270: cmp	w8, #1                          ; =1
0xfffffff00871b274: b.lt	#48 ; -> 0xfffffff00871b2a4 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x5ec
0xfffffff00871b278: mov	x9, #0
0xfffffff00871b27c: add	x10, x0, #4                     ; =4
0xfffffff00871b280: add	x11, sp, #12                    ; =12
0xfffffff00871b284: mov	w12, #1
0xfffffff00871b288: lsl	x13, x9, #3
0xfffffff00871b28c: ldr	w13, [x10, x13]
0xfffffff00871b290: add	x13, x11, x13
0xfffffff00871b294: strb	w12, [x13]
0xfffffff00871b298: add	x9, x9, #1                      ; =1
0xfffffff00871b29c: subs	x8, x8, #1                      ; =1
0xfffffff00871b2a0: b.ne	#-24 ; -> 0xfffffff00871b288 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x5d0
0xfffffff00871b2a4: mov	x8, #0
0xfffffff00871b2a8: mov	w9, #0
0xfffffff00871b2ac: add	x10, x0, #4                     ; =4
0xfffffff00871b2b0: add	x11, sp, #12                    ; =12
0xfffffff00871b2b4: ldrb	w12, [x11, x8]
0xfffffff00871b2b8: tbz	w12, #0, #16 ; -> 0xfffffff00871b2c8 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x610
0xfffffff00871b2bc: sbfiz	x12, x9, #3, #32
0xfffffff00871b2c0: str	w8, [x10, x12]
0xfffffff00871b2c4: add	w9, w9, #1                      ; =1
0xfffffff00871b2c8: add	x8, x8, #1                      ; =1
0xfffffff00871b2cc: cmp	x8, #4                          ; =4
0xfffffff00871b2d0: b.ne	#-28 ; -> 0xfffffff00871b2b4 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x5fc
0xfffffff00871b2d4: mov	w0, #0
0xfffffff00871b2d8: add	sp, sp, #16                     ; =16
0xfffffff00871b2dc: ret
0xfffffff00871b2e0: hint	#34
0xfffffff00871b2e4: cmp	w2, #1                          ; =1
0xfffffff00871b2e8: b.lt	#32 ; -> 0xfffffff00871b308 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x650
0xfffffff00871b2ec: mov	x8, #0
0xfffffff00871b2f0: mov	w9, w2
0xfffffff00871b2f4: mov	w10, #-1
0xfffffff00871b2f8: str	w10, [x1, x8, lsl #2]
0xfffffff00871b2fc: add	x8, x8, #1                      ; =1
0xfffffff00871b300: subs	x9, x9, #1                      ; =1
0xfffffff00871b304: b.ne	#-12 ; -> 0xfffffff00871b2f8 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x640
0xfffffff00871b308: ldr	w8, [x0]
0xfffffff00871b30c: cmp	w8, #1                          ; =1
0xfffffff00871b310: b.lt	#64 ; -> 0xfffffff00871b350 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x698
0xfffffff00871b314: mov	x8, #0
0xfffffff00871b318: add	x9, x0, #4                      ; =4
0xfffffff00871b31c: lsl	x10, x8, #3
0xfffffff00871b320: ldr	w10, [x9, x10]
0xfffffff00871b324: lsl	x10, x10, #2
0xfffffff00871b328: cmp	x10, w10, sxtw
0xfffffff00871b32c: add	x11, x1, w10, sxtw
0xfffffff00871b330: add	x16, x1, x10
0xfffffff00871b334: movk	x16, #11181, lsl #48
0xfffffff00871b338: csel	x11, x11, x16, eq
0xfffffff00871b33c: str	w8, [x11]
0xfffffff00871b340: add	x8, x8, #1                      ; =1
0xfffffff00871b344: ldrsw	x10, [x0]
0xfffffff00871b348: cmp	x8, x10
0xfffffff00871b34c: b.lt	#-48 ; -> 0xfffffff00871b31c __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x664
0xfffffff00871b350: mov	w0, #0
0xfffffff00871b354: ret
