0x22a6de01c:  pacibsp
0x22a6de020:  sub	sp, sp, #96                     ; =96
0x22a6de024:  stp	x26, x25, [sp, #16]
0x22a6de028:  stp	x24, x23, [sp, #32]
0x22a6de02c:  stp	x22, x21, [sp, #48]
0x22a6de030:  stp	x20, x19, [sp, #64]
0x22a6de034:  stp	x29, x30, [sp, #80]
0x22a6de038:  add	x29, sp, #80                    ; =80
0x22a6de03c:  mov	x23, x7
0x22a6de040:  mov	x19, x6
0x22a6de044:  mov	x20, x5
0x22a6de048:  mov	x26, x4
0x22a6de04c:  mov	x24, x3
0x22a6de050:  mov	x25, x2
0x22a6de054:  mov	x21, x1
0x22a6de058:  mov	x22, x0
0x22a6de05c:  mov	x0, x4
0x22a6de060:  bl	#-407536 ; -> 0x22a67a870 .cxx_construct+0x222f8
0x22a6de064:  mov	w11, #1
0x22a6de068:  mov	w8, #13429
0x22a6de06c:  movk	w8, #13364, lsl #16
0x22a6de070:  cmp	w26, w8
0x22a6de074:  b.gt	#48 ; -> 0x22a6de0a4 _Filter8tapH_chroma_neon64+0x5c270
0x22a6de078:  mov	w8, #26164
0x22a6de07c:  movk	w8, #9848, lsl #16
0x22a6de080:  cmp	w26, w8
0x22a6de084:  b.eq	#84 ; -> 0x22a6de0d8 _Filter8tapH_chroma_neon64+0x5c2a4
0x22a6de088:  mov	w8, #30260
0x22a6de08c:  movk	w8, #9848, lsl #16
0x22a6de090:  cmp	w26, w8
0x22a6de094:  b.eq	#68 ; -> 0x22a6de0d8 _Filter8tapH_chroma_neon64+0x5c2a4
0x22a6de098:  mov	w8, #13414
0x22a6de09c:  movk	w8, #13364, lsl #16
0x22a6de0a0:  b	#44 ; -> 0x22a6de0cc _Filter8tapH_chroma_neon64+0x5c298
0x22a6de0a4:  mov	w8, #13430
0x22a6de0a8:  movk	w8, #13364, lsl #16
0x22a6de0ac:  cmp	w26, w8
0x22a6de0b0:  b.eq	#40 ; -> 0x22a6de0d8 _Filter8tapH_chroma_neon64+0x5c2a4
0x22a6de0b4:  mov	w8, #13364
0x22a6de0b8:  movk	w8, #30822, lsl #16
0x22a6de0bc:  cmp	w26, w8
0x22a6de0c0:  b.eq	#24 ; -> 0x22a6de0d8 _Filter8tapH_chroma_neon64+0x5c2a4
0x22a6de0c4:  mov	w8, #13364
0x22a6de0c8:  movk	w8, #30772, lsl #16
0x22a6de0cc:  mov	w14, #1
0x22a6de0d0:  cmp	w26, w8
0x22a6de0d4:  b.ne	#28 ; -> 0x22a6de0f0 _Filter8tapH_chroma_neon64+0x5c2bc
0x22a6de0d8:  mov	w8, #-12910
0x22a6de0dc:  cmp	w25, #11                        ; =11
0x22a6de0e0:  b.lo	#1532 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de0e4:  cbnz	w24, #1528 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de0e8:  mov	w14, #0
0x22a6de0ec:  mov	w11, #3
0x22a6de0f0:  mov	w8, #12344
0x22a6de0f4:  movk	w8, #19504, lsl #16
0x22a6de0f8:  cmp	w26, w8
0x22a6de0fc:  b.eq	#36 ; -> 0x22a6de120 _Filter8tapH_chroma_neon64+0x5c2ec
0x22a6de100:  mov	w8, #26995
0x22a6de104:  movk	w8, #26724, lsl #16
0x22a6de108:  cmp	w26, w8
0x22a6de10c:  b.eq	#20 ; -> 0x22a6de120 _Filter8tapH_chroma_neon64+0x5c2ec
0x22a6de110:  mov	w8, #12592
0x22a6de114:  movk	w8, #19504, lsl #16
0x22a6de118:  cmp	w26, w8
0x22a6de11c:  b.ne	#28 ; -> 0x22a6de138 _Filter8tapH_chroma_neon64+0x5c304
0x22a6de120:  mov	w8, #-12910
0x22a6de124:  cmp	w25, #11                        ; =11
0x22a6de128:  b.lo	#1460 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de12c:  cbnz	w24, #1456 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de130:  mov	w11, #0
0x22a6de134:  mov	w14, #0
0x22a6de138:  ldp	x16, x15, [x29, #40]
0x22a6de13c:  ldp	x12, x8, [x29, #24]
0x22a6de140:  ldr	x13, [x29, #16]
0x22a6de144:  add	w2, w22, #15                    ; =15
0x22a6de148:  and	w10, w2, #0x7ffffff0
0x22a6de14c:  add	w3, w21, #15                    ; =15
0x22a6de150:  and	w9, w3, #0x7ffffff0
0x22a6de154:  str	wzr, [x23]
0x22a6de158:  str	wzr, [x13]
0x22a6de15c:  str	wzr, [x12]
0x22a6de160:  str	wzr, [x8]
0x22a6de164:  str	wzr, [x16]
0x22a6de168:  str	wzr, [x15]
0x22a6de16c:  lsr	w17, w10, w14
0x22a6de170:  lsl	w1, w17, #1
0x22a6de174:  stp	w10, w1, [x20]
0x22a6de178:  lsr	w17, w9, w14
0x22a6de17c:  and	w4, w25, #0xff
0x22a6de180:  stp	w9, w17, [x19]
0x22a6de184:  cmp	w4, #19                         ; =19
0x22a6de188:  b.hi	#152 ; -> 0x22a6de220 _Filter8tapH_chroma_neon64+0x5c3ec
0x22a6de18c:  mov	w4, #1
0x22a6de190:  lsl	w4, w4, w25
0x22a6de194:  tst	w4, #0x600
0x22a6de198:  b.ne	#308 ; -> 0x22a6de2cc _Filter8tapH_chroma_neon64+0x5c498
0x22a6de19c:  tst	w4, #0x1800
0x22a6de1a0:  b.ne	#164 ; -> 0x22a6de244 _Filter8tapH_chroma_neon64+0x5c410
0x22a6de1a4:  mov	w14, #1
0x22a6de1a8:  lsl	w14, w14, w25
0x22a6de1ac:  tst	w14, #0xc0000
0x22a6de1b0:  b.eq	#112 ; -> 0x22a6de220 _Filter8tapH_chroma_neon64+0x5c3ec
0x22a6de1b4:  cmp	w0, #8                          ; =8
0x22a6de1b8:  mov	w14, #1280
0x22a6de1bc:  mov	w15, #1024
0x22a6de1c0:  csel	w14, w15, w14, eq
0x22a6de1c4:  add	w15, w9, #35                    ; =35
0x22a6de1c8:  lsr	w15, w15, #5
0x22a6de1cc:  add	w16, w10, #37                   ; =37
0x22a6de1d0:  lsr	w16, w16, #5
0x22a6de1d4:  mul	w17, w15, w16
0x22a6de1d8:  mul	w14, w17, w14
0x22a6de1dc:  str	w14, [x23]
0x22a6de1e0:  cbz	w11, #388 ; -> 0x22a6de364 _Filter8tapH_chroma_neon64+0x5c530
0x22a6de1e4:  cmp	w0, #8                          ; =8
0x22a6de1e8:  mov	w14, #640
0x22a6de1ec:  mov	w17, #512
0x22a6de1f0:  csel	w14, w17, w14, eq
0x22a6de1f4:  cmp	w11, #1                         ; =1
0x22a6de1f8:  cset	w17, eq
0x22a6de1fc:  lsr	w0, w9, w17
0x22a6de200:  add	w0, w0, #17                     ; =17
0x22a6de204:  lsr	w0, w0, #4
0x22a6de208:  mul	w14, w0, w14
0x22a6de20c:  lsr	w17, w10, w17
0x22a6de210:  add	w17, w17, #17                   ; =17
0x22a6de214:  lsr	w17, w17, #4
0x22a6de218:  mul	w17, w14, w17
0x22a6de21c:  b	#332 ; -> 0x22a6de368 _Filter8tapH_chroma_neon64+0x5c534
0x22a6de220:  sub	w14, w25, #7                    ; =7
0x22a6de224:  cmp	w14, #2                         ; =2
0x22a6de228:  b.hs	#228 ; -> 0x22a6de30c _Filter8tapH_chroma_neon64+0x5c4d8
0x22a6de22c:  mov	w8, #0
0x22a6de230:  mul	w9, w9, w10
0x22a6de234:  str	w9, [x23]
0x22a6de238:  lsr	w9, w9, #1
0x22a6de23c:  str	w9, [x13]
0x22a6de240:  b	#1180 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de244:  cbz	w24, #524 ; -> 0x22a6de450 _Filter8tapH_chroma_neon64+0x5c61c
0x22a6de248:  cmp	w24, #1                         ; =1
0x22a6de24c:  b.ne	#1056 ; -> 0x22a6de66c _Filter8tapH_chroma_neon64+0x5c838
0x22a6de250:  mov	w8, #0
0x22a6de254:  lsr	w11, w2, #4
0x22a6de258:  lsr	w14, w3, #3
0x22a6de25c:  orr	w14, w14, #0x1
0x22a6de260:  mul	w4, w11, w14
0x22a6de264:  mul	w0, w4, w0
0x22a6de268:  sbfiz	w0, w0, #4, #25
0x22a6de26c:  add	w0, w0, #511                    ; =511
0x22a6de270:  and	w0, w0, #0xfffffe00
0x22a6de274:  str	w0, [x23]
0x22a6de278:  lsl	w0, w2, #3
0x22a6de27c:  and	w0, w0, #0x7fffff80
0x22a6de280:  lsr	w2, w3, #4
0x22a6de284:  mul	w0, w0, w2
0x22a6de288:  str	w0, [x13]
0x22a6de28c:  add	w13, w14, #7                    ; =7
0x22a6de290:  lsr	w13, w13, #3
0x22a6de294:  lsl	w11, w11, #5
0x22a6de298:  add	w11, w11, #127                  ; =127
0x22a6de29c:  and	w11, w11, #0x7fffff80
0x22a6de2a0:  mov	w14, #511
0x22a6de2a4:  madd	w13, w13, w11, w14
0x22a6de2a8:  and	w13, w13, #0x7ffffe00
0x22a6de2ac:  str	w13, [x12]
0x22a6de2b0:  mov	w12, #3
0x22a6de2b4:  str	w12, [x16]
0x22a6de2b8:  str	w11, [x15]
0x22a6de2bc:  stp	w10, w1, [x20]
0x22a6de2c0:  add	w9, w9, #23                     ; =23
0x22a6de2c4:  and	w9, w9, #0x7ffffff0
0x22a6de2c8:  b	#60 ; -> 0x22a6de304 _Filter8tapH_chroma_neon64+0x5c4d0
0x22a6de2cc:  cbz	w24, #608 ; -> 0x22a6de52c _Filter8tapH_chroma_neon64+0x5c6f8
0x22a6de2d0:  cmp	w24, #1                         ; =1
0x22a6de2d4:  b.ne	#656 ; -> 0x22a6de564 _Filter8tapH_chroma_neon64+0x5c730
0x22a6de2d8:  mov	w8, #0
0x22a6de2dc:  lsr	w11, w2, #4
0x22a6de2e0:  lsr	w12, w3, #4
0x22a6de2e4:  mul	w11, w11, w12
0x22a6de2e8:  lsl	w12, w11, #8
0x22a6de2ec:  add	w12, w12, #511                  ; =511
0x22a6de2f0:  and	w12, w12, #0x7ffffe00
0x22a6de2f4:  str	w12, [x23]
0x22a6de2f8:  lsl	w11, w11, #7
0x22a6de2fc:  str	w11, [x13]
0x22a6de300:  stp	w10, w1, [x20]
0x22a6de304:  stp	w9, w17, [x19]
0x22a6de308:  b	#980 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de30c:  add	w14, w9, #35                    ; =35
0x22a6de310:  lsr	w15, w14, #5
0x22a6de314:  add	w17, w10, #31                   ; =31
0x22a6de318:  lsl	w14, w17, #5
0x22a6de31c:  and	w14, w14, #0xfffffc00
0x22a6de320:  mul	w14, w0, w14
0x22a6de324:  asr	w14, w14, #3
0x22a6de328:  mul	w14, w14, w15
0x22a6de32c:  str	w14, [x23]
0x22a6de330:  cmp	w11, #1                         ; =1
0x22a6de334:  cset	w16, eq
0x22a6de338:  lsr	w14, w9, w16
0x22a6de33c:  add	w14, w14, #19                   ; =19
0x22a6de340:  lsr	w14, w14, #4
0x22a6de344:  lsr	w16, w10, w16
0x22a6de348:  cbz	w11, #568 ; -> 0x22a6de580 _Filter8tapH_chroma_neon64+0x5c74c
0x22a6de34c:  lsl	w1, w16, #5
0x22a6de350:  add	w1, w1, #480                    ; =480
0x22a6de354:  and	w1, w1, #0xfffffe00
0x22a6de358:  mul	w0, w1, w0
0x22a6de35c:  asr	w0, w0, #3
0x22a6de360:  b	#548 ; -> 0x22a6de584 _Filter8tapH_chroma_neon64+0x5c750
0x22a6de364:  mov	w17, #0
0x22a6de368:  mov	x14, #0
0x22a6de36c:  str	w17, [x13]
0x22a6de370:  sub	w13, w16, #1                    ; =1
0x22a6de374:  clz	w13, w13
0x22a6de378:  sub	w15, w15, #1                    ; =1
0x22a6de37c:  clz	w15, w15
0x22a6de380:  add	w13, w13, w15
0x22a6de384:  neg	w13, w13
0x22a6de388:  mov	w15, #32
0x22a6de38c:  lsl	w13, w15, w13
0x22a6de390:  add	w13, w13, #127                  ; =127
0x22a6de394:  and	w13, w13, #0xffffff80
0x22a6de398:  str	w13, [x12]
0x22a6de39c:  cmp	w11, #1                         ; =1
0x22a6de3a0:  cset	w11, eq
0x22a6de3a4:  lsr	w12, w10, w11
0x22a6de3a8:  add	w12, w12, #17                   ; =17
0x22a6de3ac:  lsr	w12, w12, #4
0x22a6de3b0:  sub	w12, w12, #1                    ; =1
0x22a6de3b4:  clz	w12, w12
0x22a6de3b8:  lsr	w11, w9, w11
0x22a6de3bc:  add	w11, w11, #17                   ; =17
0x22a6de3c0:  lsr	w11, w11, #4
0x22a6de3c4:  sub	w11, w11, #1                    ; =1
0x22a6de3c8:  clz	w11, w11
0x22a6de3cc:  add	w11, w12, w11
0x22a6de3d0:  neg	w11, w11
0x22a6de3d4:  mov	w12, #8
0x22a6de3d8:  lsl	w11, w12, w11
0x22a6de3dc:  add	w11, w11, #127                  ; =127
0x22a6de3e0:  and	w11, w11, #0xffffff80
0x22a6de3e4:  str	w11, [x8]
0x22a6de3e8:  sub	w8, w10, #1                     ; =1
0x22a6de3ec:  mov	w12, #1
0x22a6de3f0:  mov	w10, #264
0x22a6de3f4:  adrp	x11, #1142784 ; @ 0x22a7f5000 _JVTLibDecoDispose+0x61e24
0x22a6de3f8:  add	x11, x11, #288                  ; =288
0x22a6de3fc:  ands	w13, w12, #0x1
0x22a6de400:  csel	x12, xzr, x10, ne
0x22a6de404:  add	x15, x11, x12
0x22a6de408:  ldp	w12, w16, [x15, #4]
0x22a6de40c:  ldr	w15, [x15, #12]
0x22a6de410:  mul	w17, w16, w12
0x22a6de414:  sdiv	w15, w15, w17
0x22a6de418:  madd	w17, w15, w12, w8
0x22a6de41c:  mneg	w12, w15, w12
0x22a6de420:  and	w12, w17, w12
0x22a6de424:  str	w12, [x20, x14, lsl #2]
0x22a6de428:  lsr	w12, w9, w14
0x22a6de42c:  add	w12, w16, w12
0x22a6de430:  add	w12, w12, #3                    ; =3
0x22a6de434:  neg	w15, w16
0x22a6de438:  and	w12, w12, w15
0x22a6de43c:  str	w12, [x19, x14, lsl #2]
0x22a6de440:  mov	w14, #1
0x22a6de444:  mov	w12, #0
0x22a6de448:  cbnz	w13, #-76 ; -> 0x22a6de3fc _Filter8tapH_chroma_neon64+0x5c5c8
0x22a6de44c:  b	#544 ; -> 0x22a6de66c _Filter8tapH_chroma_neon64+0x5c838
0x22a6de450:  lsr	w17, w2, #4
0x22a6de454:  add	w1, w9, #31                     ; =31
0x22a6de458:  and	w2, w1, #0x7fffffe0
0x22a6de45c:  lsr	w1, w2, #3
0x22a6de460:  orr	w3, w1, #0x1
0x22a6de464:  mul	w3, w17, w3
0x22a6de468:  mul	w3, w3, w0
0x22a6de46c:  sbfiz	w3, w3, #4, #25
0x22a6de470:  add	w3, w3, #511                    ; =511
0x22a6de474:  and	w3, w3, #0xfffffe00
0x22a6de478:  str	w3, [x23]
0x22a6de47c:  cbz	w11, #36 ; -> 0x22a6de4a0 _Filter8tapH_chroma_neon64+0x5c66c
0x22a6de480:  add	w3, w10, #31                    ; =31
0x22a6de484:  lsr	w3, w3, #4
0x22a6de488:  and	w3, w3, #0x7fffffe
0x22a6de48c:  cmp	w11, #1                         ; =1
0x22a6de490:  mov	w11, #9
0x22a6de494:  mov	w4, #7
0x22a6de498:  csel	w11, w4, w11, eq
0x22a6de49c:  lsl	w11, w3, w11
0x22a6de4a0:  lsr	w2, w2, #4
0x22a6de4a4:  mul	w11, w11, w2
0x22a6de4a8:  str	w11, [x13]
0x22a6de4ac:  add	w11, w1, #8                     ; =8
0x22a6de4b0:  lsr	w1, w11, #3
0x22a6de4b4:  lsl	w11, w17, #5
0x22a6de4b8:  add	w11, w11, #127                  ; =127
0x22a6de4bc:  and	w11, w11, #0x7fffff80
0x22a6de4c0:  mov	w13, #511
0x22a6de4c4:  madd	w17, w1, w11, w13
0x22a6de4c8:  and	w17, w17, #0x7ffffe00
0x22a6de4cc:  str	w17, [x12]
0x22a6de4d0:  cmp	w0, #10                         ; =10
0x22a6de4d4:  b.ne	#28 ; -> 0x22a6de4f0 _Filter8tapH_chroma_neon64+0x5c6bc
0x22a6de4d8:  lsl	w10, w10, #1
0x22a6de4dc:  add	w10, w10, #62                   ; =62
0x22a6de4e0:  and	w10, w10, #0xffffffc0
0x22a6de4e4:  madd	w10, w2, w10, w13
0x22a6de4e8:  and	w10, w10, #0xfffffe00
0x22a6de4ec:  str	w10, [x8]
0x22a6de4f0:  mov	w8, #0
0x22a6de4f4:  mov	w10, #3
0x22a6de4f8:  str	w10, [x16]
0x22a6de4fc:  str	w11, [x15]
0x22a6de500:  add	w10, w22, #31                   ; =31
0x22a6de504:  and	w10, w10, #0x7fffffe0
0x22a6de508:  lsr	w11, w10, w14
0x22a6de50c:  lsl	w11, w11, #1
0x22a6de510:  stp	w10, w11, [x20]
0x22a6de514:  add	w9, w9, #39                     ; =39
0x22a6de518:  and	w9, w9, #0x7fffffe0
0x22a6de51c:  add	w10, w21, #31                   ; =31
0x22a6de520:  and	w10, w10, #0x7fffffe0
0x22a6de524:  lsr	w10, w10, w14
0x22a6de528:  b	#432 ; -> 0x22a6de6d8 _Filter8tapH_chroma_neon64+0x5c8a4
0x22a6de52c:  add	w10, w10, #31                   ; =31
0x22a6de530:  lsr	w10, w10, #4
0x22a6de534:  and	w16, w10, #0x7fffffe
0x22a6de538:  add	w9, w9, #31                     ; =31
0x22a6de53c:  lsr	w9, w9, #4
0x22a6de540:  and	w15, w9, #0x7fffffe
0x22a6de544:  mul	w9, w16, w15
0x22a6de548:  lsl	w17, w9, #8
0x22a6de54c:  str	w17, [x23]
0x22a6de550:  cbz	w11, #300 ; -> 0x22a6de67c _Filter8tapH_chroma_neon64+0x5c848
0x22a6de554:  cmp	w11, #1                         ; =1
0x22a6de558:  b.ne	#284 ; -> 0x22a6de674 _Filter8tapH_chroma_neon64+0x5c840
0x22a6de55c:  mov	w11, #128
0x22a6de560:  b	#280 ; -> 0x22a6de678 _Filter8tapH_chroma_neon64+0x5c844
0x22a6de564:  adrp	x0, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6de568:  ldr	x0, [x0, #2720]
0x22a6de56c:  mov	w1, #16
0x22a6de570:  bl	#94276224 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6de574:  cbnz	w0, #392 ; -> 0x22a6de6fc _Filter8tapH_chroma_neon64+0x5c8c8
0x22a6de578:  mov	w8, #-12910
0x22a6de57c:  b	#352 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de580:  mov	w0, #0
0x22a6de584:  mov	w1, #127
0x22a6de588:  madd	w0, w0, w14, w1
0x22a6de58c:  and	w0, w0, #0xffffff80
0x22a6de590:  str	w0, [x13]
0x22a6de594:  lsr	w13, w17, #5
0x22a6de598:  sub	w13, w13, #1                    ; =1
0x22a6de59c:  clz	w13, w13
0x22a6de5a0:  sub	w15, w15, #1                    ; =1
0x22a6de5a4:  clz	w15, w15
0x22a6de5a8:  add	w13, w13, w15
0x22a6de5ac:  neg	w13, w13
0x22a6de5b0:  mov	w15, #32
0x22a6de5b4:  lsl	w13, w15, w13
0x22a6de5b8:  add	w13, w13, #127                  ; =127
0x22a6de5bc:  and	w13, w13, #0xffffff80
0x22a6de5c0:  str	w13, [x12]
0x22a6de5c4:  cbz	w11, #56 ; -> 0x22a6de5fc _Filter8tapH_chroma_neon64+0x5c7c8
0x22a6de5c8:  add	w11, w16, #15                   ; =15
0x22a6de5cc:  lsr	w11, w11, #4
0x22a6de5d0:  sub	w11, w11, #1                    ; =1
0x22a6de5d4:  clz	w11, w11
0x22a6de5d8:  sub	w12, w14, #1                    ; =1
0x22a6de5dc:  clz	w12, w12
0x22a6de5e0:  add	w11, w12, w11
0x22a6de5e4:  neg	w11, w11
0x22a6de5e8:  mov	w12, #8
0x22a6de5ec:  lsl	w11, w12, w11
0x22a6de5f0:  add	w11, w11, #127                  ; =127
0x22a6de5f4:  and	w12, w11, #0xffffff80
0x22a6de5f8:  b	#8 ; -> 0x22a6de600 _Filter8tapH_chroma_neon64+0x5c7cc
0x22a6de5fc:  mov	w12, #0
0x22a6de600:  mov	x11, #0
0x22a6de604:  str	w12, [x8]
0x22a6de608:  sub	w8, w10, #1                     ; =1
0x22a6de60c:  mov	w13, #1
0x22a6de610:  mov	w10, #264
0x22a6de614:  adrp	x12, #1142784 ; @ 0x22a7f5000 _JVTLibDecoDispose+0x61e24
0x22a6de618:  add	x12, x12, #288                  ; =288
0x22a6de61c:  ands	w14, w13, #0x1
0x22a6de620:  csel	x13, xzr, x10, ne
0x22a6de624:  add	x15, x12, x13
0x22a6de628:  ldp	w13, w16, [x15, #4]
0x22a6de62c:  ldr	w15, [x15, #12]
0x22a6de630:  mul	w17, w16, w13
0x22a6de634:  sdiv	w15, w15, w17
0x22a6de638:  madd	w17, w15, w13, w8
0x22a6de63c:  mneg	w13, w15, w13
0x22a6de640:  and	w13, w17, w13
0x22a6de644:  str	w13, [x20, x11, lsl #2]
0x22a6de648:  lsr	w13, w9, w11
0x22a6de64c:  add	w13, w16, w13
0x22a6de650:  add	w13, w13, #3                    ; =3
0x22a6de654:  neg	w15, w16
0x22a6de658:  and	w13, w13, w15
0x22a6de65c:  str	w13, [x19, x11, lsl #2]
0x22a6de660:  mov	w11, #1
0x22a6de664:  mov	w13, #0
0x22a6de668:  cbnz	w14, #-76 ; -> 0x22a6de61c _Filter8tapH_chroma_neon64+0x5c7e8
0x22a6de66c:  mov	w8, #0
0x22a6de670:  b	#108 ; -> 0x22a6de6dc _Filter8tapH_chroma_neon64+0x5c8a8
0x22a6de674:  mov	w11, #512
0x22a6de678:  mul	w11, w11, w16
0x22a6de67c:  mul	w11, w11, w15
0x22a6de680:  str	w11, [x13]
0x22a6de684:  cmp	w0, #10                         ; =10
0x22a6de688:  b.ne	#44 ; -> 0x22a6de6b4 _Filter8tapH_chroma_neon64+0x5c880
0x22a6de68c:  lsl	w10, w10, #6
0x22a6de690:  and	w10, w10, #0x7fffff80
0x22a6de694:  mov	w11, #511
0x22a6de698:  madd	w10, w10, w15, w11
0x22a6de69c:  and	w10, w10, #0x7ffffe00
0x22a6de6a0:  str	w10, [x12]
0x22a6de6a4:  lsl	w9, w9, #5
0x22a6de6a8:  add	w9, w9, #511                    ; =511
0x22a6de6ac:  and	w9, w9, #0x7ffffe00
0x22a6de6b0:  str	w9, [x8]
0x22a6de6b4:  mov	w8, #0
0x22a6de6b8:  add	w9, w22, #31                    ; =31
0x22a6de6bc:  and	w9, w9, #0x7fffffe0
0x22a6de6c0:  lsr	w10, w9, w14
0x22a6de6c4:  lsl	w10, w10, #1
0x22a6de6c8:  stp	w9, w10, [x20]
0x22a6de6cc:  add	w9, w21, #31                    ; =31
0x22a6de6d0:  and	w9, w9, #0x7fffffe0
0x22a6de6d4:  lsr	w10, w9, w14
0x22a6de6d8:  stp	w9, w10, [x19]
0x22a6de6dc:  mov	x0, x8
0x22a6de6e0:  ldp	x29, x30, [sp, #80]
0x22a6de6e4:  ldp	x20, x19, [sp, #64]
0x22a6de6e8:  ldp	x22, x21, [sp, #48]
0x22a6de6ec:  ldp	x24, x23, [sp, #32]
0x22a6de6f0:  ldp	x26, x25, [sp, #16]
0x22a6de6f4:  add	sp, sp, #96                     ; =96
0x22a6de6f8:  retab
0x22a6de6fc:  adrp	x8, #1130496 ; @ 0x22a7f2000 _JVTLibDecoDispose+0x5ee24
0x22a6de700:  ldr	d0, [x8, #3992]
0x22a6de704:  str	s0, [sp]
0x22a6de708:  str	w24, [sp, #4]
0x22a6de70c:  adrp	x0, #-1024000 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6de710:  add	x0, x0, #0                      ; =0
0x22a6de714:  adrp	x1, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6de718:  ldr	x1, [x1, #2720]
0x22a6de71c:  adrp	x3, #1245184 ; @ 0x22a80e000 _JVTLibDecoDispose+0x7ae24
0x22a6de720:  add	x3, x3, #2578                   ; =2578
0x22a6de724:  mov	x4, sp
0x22a6de728:  mov	w2, #16
0x22a6de72c:  mov	w5, #8
0x22a6de730:  bl	#94337328 ; -> 0x2300d6060 __os_log_error_impl_stub
0x22a6de734:  b	#-444 ; -> 0x22a6de578 _Filter8tapH_chroma_neon64+0x5c744
