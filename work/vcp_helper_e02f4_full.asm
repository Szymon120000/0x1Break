0x22a6e02f4:  pacibsp
0x22a6e02f8:  sub	sp, sp, #288                    ; =288
0x22a6e02fc:  stp	x28, x27, [sp, #192]
0x22a6e0300:  stp	x26, x25, [sp, #208]
0x22a6e0304:  stp	x24, x23, [sp, #224]
0x22a6e0308:  stp	x22, x21, [sp, #240]
0x22a6e030c:  stp	x20, x19, [sp, #256]
0x22a6e0310:  stp	x29, x30, [sp, #272]
0x22a6e0314:  add	x29, sp, #272                   ; =272
0x22a6e0318:  mov	x20, x2
0x22a6e031c:  mov	x21, x1
0x22a6e0320:  mov	x19, x0
0x22a6e0324:  mov	w1, #0
0x22a6e0328:  mov	x2, #0
0x22a6e032c:  bl	#94374340 ; -> 0x2300e0cf0 _IOSurfaceLock_stub
0x22a6e0330:  str	x19, [sp]
0x22a6e0334:  str	x19, [sp, #64]
0x22a6e0338:  add	x19, sp, #24                    ; =24
0x22a6e033c:  add	x0, sp, #24                     ; =24
0x22a6e0340:  bl	#3172 ; -> 0x22a6e0fa4 _Filter8tapH_chroma_neon64+0x5f170
0x22a6e0344:  mov	x24, #0
0x22a6e0348:  add	x22, x19, #48                   ; =48
0x22a6e034c:  ldr	x8, [sp, #64]
0x22a6e0350:  str	x8, [sp, #8]
0x22a6e0354:  mov	w8, #-1
0x22a6e0358:  lsl	w8, w8, w20
0x22a6e035c:  mvn	w28, w8
0x22a6e0360:  mov	w8, #1
0x22a6e0364:  mov	x19, x8
0x22a6e0368:  lsl	x8, x24, #6
0x22a6e036c:  sub	x9, x8, x24, lsl #3
0x22a6e0370:  add	x8, x22, x9
0x22a6e0374:  ldr	w9, [x8, #32]
0x22a6e0378:  cmp	w9, #1                          ; =1
0x22a6e037c:  b.ne	#168 ; -> 0x22a6e0424 _Filter8tapH_chroma_neon64+0x5e5f0
0x22a6e0380:  ldr	x27, [x8, #8]
0x22a6e0384:  ldr	x25, [sp, #8]
0x22a6e0388:  mov	x0, x25
0x22a6e038c:  mov	x1, x24
0x22a6e0390:  bl	#94374016 ; -> 0x2300e0c10 _IOSurfaceGetCompressedTileWidthOfPlane_stub
0x22a6e0394:  str	x0, [sp, #16]
0x22a6e0398:  mov	x0, x25
0x22a6e039c:  mov	x1, x24
0x22a6e03a0:  bl	#94373984 ; -> 0x2300e0c00 _IOSurfaceGetCompressedTileHeightOfPlane_stub
0x22a6e03a4:  mov	x26, x0
0x22a6e03a8:  mov	x0, x25
0x22a6e03ac:  mov	x1, x24
0x22a6e03b0:  bl	#94374176 ; -> 0x2300e0cd0 _IOSurfaceGetWidthInCompressedTilesOfPlane_stub
0x22a6e03b4:  mov	x23, x0
0x22a6e03b8:  mov	x0, x25
0x22a6e03bc:  mov	x1, x24
0x22a6e03c0:  bl	#94374048 ; -> 0x2300e0c60 _IOSurfaceGetHeightInCompressedTilesOfPlane_stub
0x22a6e03c4:  cmp	w0, #1                          ; =1
0x22a6e03c8:  b.lt	#92 ; -> 0x22a6e0424 _Filter8tapH_chroma_neon64+0x5e5f0
0x22a6e03cc:  mov	w8, #0
0x22a6e03d0:  mov	w9, #0
0x22a6e03d4:  ldr	x10, [sp, #16]
0x22a6e03d8:  mul	w10, w26, w10
0x22a6e03dc:  cmp	w23, #1                         ; =1
0x22a6e03e0:  b.lt	#56 ; -> 0x22a6e0418 _Filter8tapH_chroma_neon64+0x5e5e4
0x22a6e03e4:  mov	w11, #0
0x22a6e03e8:  lsr	w12, w8, w20
0x22a6e03ec:  mul	w12, w12, w21
0x22a6e03f0:  and	w13, w8, w28
0x22a6e03f4:  lsl	w14, w11, w20
0x22a6e03f8:  add	w14, w14, w13
0x22a6e03fc:  add	w14, w12, w14, lsl #2
0x22a6e0400:  and	w15, w9, #0xfffffff
0x22a6e0404:  str	w15, [x27, w14, uxtw]
0x22a6e0408:  add	w9, w9, w10
0x22a6e040c:  add	w11, w11, #1                    ; =1
0x22a6e0410:  cmp	w23, w11
0x22a6e0414:  b.ne	#-32 ; -> 0x22a6e03f4 _Filter8tapH_chroma_neon64+0x5e5c0
0x22a6e0418:  add	w8, w8, #1                      ; =1
0x22a6e041c:  cmp	w8, w0
0x22a6e0420:  b.ne	#-68 ; -> 0x22a6e03dc _Filter8tapH_chroma_neon64+0x5e5a8
0x22a6e0424:  mov	w8, #0
0x22a6e0428:  mov	w24, #1
0x22a6e042c:  tbnz	w19, #0, #-200 ; -> 0x22a6e0364 _Filter8tapH_chroma_neon64+0x5e530
0x22a6e0430:  ldr	x0, [sp]
0x22a6e0434:  mov	w1, #0
0x22a6e0438:  mov	x2, #0
0x22a6e043c:  ldp	x29, x30, [sp, #272]
0x22a6e0440:  ldp	x20, x19, [sp, #256]
0x22a6e0444:  ldp	x22, x21, [sp, #240]
0x22a6e0448:  ldp	x24, x23, [sp, #224]
0x22a6e044c:  ldp	x26, x25, [sp, #208]
0x22a6e0450:  ldp	x28, x27, [sp, #192]
0x22a6e0454:  add	sp, sp, #288                    ; =288
0x22a6e0458:  autibsp
0x22a6e045c:  eor	x16, x30, x30, lsl #1
0x22a6e0460:  tbz	x16, #62, #8 ; -> 0x22a6e0468 _Filter8tapH_chroma_neon64+0x5e634
0x22a6e0464:  brk	#0xc471
0x22a6e0468:  b	#94374120 ; -> 0x2300e0d50 _IOSurfaceUnlock_stub
