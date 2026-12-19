0x22a6de738:  pacibsp
0x22a6de73c:  stp	x28, x27, [sp, #-96]!
0x22a6de740:  stp	x26, x25, [sp, #16]
0x22a6de744:  stp	x24, x23, [sp, #32]
0x22a6de748:  stp	x22, x21, [sp, #48]
0x22a6de74c:  stp	x20, x19, [sp, #64]
0x22a6de750:  stp	x29, x30, [sp, #80]
0x22a6de754:  add	x29, sp, #80                    ; =80
0x22a6de758:  sub	sp, sp, #480                    ; =480
0x22a6de75c:  str	x7, [sp, #120]
0x22a6de760:  str	x6, [sp, #232]
0x22a6de764:  stur	x5, [x29, #-256]
0x22a6de768:  mov	x19, x4
0x22a6de76c:  mov	x20, x3
0x22a6de770:  mov	x21, x2
0x22a6de774:  stp	w0, w1, [x29, #-204]
0x22a6de778:  adrp	x8, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6de77c:  ldr	x8, [x8, #1464]
0x22a6de780:  ldr	x8, [x8]
0x22a6de784:  stur	x8, [x29, #-96]
0x22a6de788:  stp	xzr, xzr, [x29, #-112]
0x22a6de78c:  stur	xzr, [x29, #-124]
0x22a6de790:  stur	xzr, [x29, #-132]
0x22a6de794:  adrp	x8, #1170440192 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6de798:  ldr	x8, [x8, #496]
0x22a6de79c:  cmn	x8, #1                          ; =1
0x22a6de7a0:  b.ne	#6956 ; -> 0x22a6e02cc _Filter8tapH_chroma_neon64+0x5e498
0x22a6de7a4:  adrp	x8, #1170440192 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6de7a8:  ldr	w8, [x8, #508]
0x22a6de7ac:  adds	w9, w20, #7                     ; =7
0x22a6de7b0:  add	w10, w20, #14                   ; =14
0x22a6de7b4:  csel	w9, w10, w9, lt
0x22a6de7b8:  asr	w10, w9, #3
0x22a6de7bc:  ldur	w9, [x29, #-204]
0x22a6de7c0:  stur	w10, [x29, #-220]
0x22a6de7c4:  mul	w11, w10, w9
0x22a6de7c8:  ldur	w9, [x29, #-200]
0x22a6de7cc:  stp	w9, w11, [x29, #-140]
0x22a6de7d0:  stur	xzr, [x29, #-148]
0x22a6de7d4:  stur	xzr, [x29, #-156]
0x22a6de7d8:  sub	x9, x29, #112                   ; =112
0x22a6de7dc:  add	x25, x9, #8                     ; =8
0x22a6de7e0:  and	w9, w8, #0xff
0x22a6de7e4:  cmp	w9, #19                         ; =19
0x22a6de7e8:  b.hi	#276 ; -> 0x22a6de8fc _Filter8tapH_chroma_neon64+0x5cac8
0x22a6de7ec:  mov	w9, #1
0x22a6de7f0:  lsl	w9, w9, w8
0x22a6de7f4:  tst	w9, #0x3e000
0x22a6de7f8:  b.eq	#120 ; -> 0x22a6de870 _Filter8tapH_chroma_neon64+0x5ca3c
0x22a6de7fc:  mov	w8, #30256
0x22a6de800:  movk	w8, #9784, lsl #16
0x22a6de804:  mov	w9, #5
0x22a6de808:  stp	w9, w9, [x29, #-148]
0x22a6de80c:  mov	w9, #3
0x22a6de810:  stp	w9, w9, [x29, #-156]
0x22a6de814:  mov	w9, #26159
0x22a6de818:  movk	w9, #12152, lsl #16
0x22a6de81c:  cmp	w19, w9
0x22a6de820:  b.le	#276 ; -> 0x22a6de934 _Filter8tapH_chroma_neon64+0x5cb00
0x22a6de824:  mov	w9, #26994
0x22a6de828:  movk	w9, #26724, lsl #16
0x22a6de82c:  cmp	w19, w9
0x22a6de830:  b.le	#600 ; -> 0x22a6dea88 _Filter8tapH_chroma_neon64+0x5cc54
0x22a6de834:  mov	w9, #26159
0x22a6de838:  movk	w9, #31800, lsl #16
0x22a6de83c:  cmp	w19, w9
0x22a6de840:  b.le	#1200 ; -> 0x22a6decf0 _Filter8tapH_chroma_neon64+0x5cebc
0x22a6de844:  mov	w9, #26159
0x22a6de848:  movk	w9, #31864, lsl #16
0x22a6de84c:  cmp	w19, w9
0x22a6de850:  b.gt	#1540 ; -> 0x22a6dee54 _Filter8tapH_chroma_neon64+0x5d020
0x22a6de854:  mov	w9, #26160
0x22a6de858:  movk	w9, #31800, lsl #16
0x22a6de85c:  cmp	w19, w9
0x22a6de860:  b.eq	#1108 ; -> 0x22a6decb4 _Filter8tapH_chroma_neon64+0x5ce80
0x22a6de864:  mov	w9, #30256
0x22a6de868:  movk	w9, #31800, lsl #16
0x22a6de86c:  b	#1084 ; -> 0x22a6deca8 _Filter8tapH_chroma_neon64+0x5ce74
0x22a6de870:  tst	w9, #0x1800
0x22a6de874:  b.ne	#276 ; -> 0x22a6de988 _Filter8tapH_chroma_neon64+0x5cb54
0x22a6de878:  mov	w9, #1
0x22a6de87c:  lsl	w9, w9, w8
0x22a6de880:  tst	w9, #0xc0000
0x22a6de884:  b.eq	#120 ; -> 0x22a6de8fc _Filter8tapH_chroma_neon64+0x5cac8
0x22a6de888:  mov	w8, #30256
0x22a6de88c:  movk	w8, #9784, lsl #16
0x22a6de890:  mov	w9, #5
0x22a6de894:  stp	w9, w9, [x29, #-148]
0x22a6de898:  mov	w9, #3
0x22a6de89c:  stp	w9, w9, [x29, #-156]
0x22a6de8a0:  mov	w9, #26159
0x22a6de8a4:  movk	w9, #12152, lsl #16
0x22a6de8a8:  cmp	w19, w9
0x22a6de8ac:  b.le	#792 ; -> 0x22a6debc4 _Filter8tapH_chroma_neon64+0x5cd90
0x22a6de8b0:  mov	w9, #26994
0x22a6de8b4:  movk	w9, #26724, lsl #16
0x22a6de8b8:  cmp	w19, w9
0x22a6de8bc:  b.le	#1204 ; -> 0x22a6ded70 _Filter8tapH_chroma_neon64+0x5cf3c
0x22a6de8c0:  mov	w9, #26159
0x22a6de8c4:  movk	w9, #31800, lsl #16
0x22a6de8c8:  cmp	w19, w9
0x22a6de8cc:  b.le	#1684 ; -> 0x22a6def60 _Filter8tapH_chroma_neon64+0x5d12c
0x22a6de8d0:  mov	w9, #26159
0x22a6de8d4:  movk	w9, #31864, lsl #16
0x22a6de8d8:  cmp	w19, w9
0x22a6de8dc:  b.gt	#2184 ; -> 0x22a6df164 _Filter8tapH_chroma_neon64+0x5d330
0x22a6de8e0:  mov	w9, #26160
0x22a6de8e4:  movk	w9, #31800, lsl #16
0x22a6de8e8:  cmp	w19, w9
0x22a6de8ec:  b.eq	#1564 ; -> 0x22a6def08 _Filter8tapH_chroma_neon64+0x5d0d4
0x22a6de8f0:  mov	w9, #30256
0x22a6de8f4:  movk	w9, #31800, lsl #16
0x22a6de8f8:  b	#1540 ; -> 0x22a6deefc _Filter8tapH_chroma_neon64+0x5d0c8
0x22a6de8fc:  sub	w8, w8, #7                      ; =7
0x22a6de900:  cmp	w8, #4                          ; =4
0x22a6de904:  b.hs	#456 ; -> 0x22a6deacc _Filter8tapH_chroma_neon64+0x5cc98
0x22a6de908:  cmp	w20, #8                         ; =8
0x22a6de90c:  b.gt	#260 ; -> 0x22a6dea10 _Filter8tapH_chroma_neon64+0x5cbdc
0x22a6de910:  str	wzr, [sp, #300]
0x22a6de914:  mov	w9, #4
0x22a6de918:  stp	w9, w9, [x29, #-148]
0x22a6de91c:  mov	w8, #4
0x22a6de920:  str	w8, [sp, #244]
0x22a6de924:  stur	wzr, [x29, #-156]
0x22a6de928:  mov	w20, #4
0x22a6de92c:  str	w8, [sp, #296]
0x22a6de930:  b	#2224 ; -> 0x22a6df1e0 _Filter8tapH_chroma_neon64+0x5d3ac
0x22a6de934:  mov	w9, #26159
0x22a6de938:  movk	w9, #11576, lsl #16
0x22a6de93c:  cmp	w19, w9
0x22a6de940:  b.gt	#268 ; -> 0x22a6dea4c _Filter8tapH_chroma_neon64+0x5cc18
0x22a6de944:  mov	w9, #12591
0x22a6de948:  movk	w9, #9804, lsl #16
0x22a6de94c:  cmp	w19, w9
0x22a6de950:  b.gt	#772 ; -> 0x22a6dec54 _Filter8tapH_chroma_neon64+0x5ce20
0x22a6de954:  mov	w9, #26160
0x22a6de958:  movk	w9, #9784, lsl #16
0x22a6de95c:  cmp	w19, w9
0x22a6de960:  b.eq	#852 ; -> 0x22a6decb4 _Filter8tapH_chroma_neon64+0x5ce80
0x22a6de964:  mov	w9, #30256
0x22a6de968:  movk	w9, #9784, lsl #16
0x22a6de96c:  cmp	w19, w9
0x22a6de970:  b.eq	#1320 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6de974:  mov	w8, #12344
0x22a6de978:  movk	w8, #9804, lsl #16
0x22a6de97c:  cmp	w19, w8
0x22a6de980:  b.ne	#1828 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6de984:  b	#1292 ; -> 0x22a6dee90 _Filter8tapH_chroma_neon64+0x5d05c
0x22a6de988:  mov	w10, #1
0x22a6de98c:  stur	w10, [x29, #-144]
0x22a6de990:  cmp	w20, #8                         ; =8
0x22a6de994:  cset	w8, gt
0x22a6de998:  mov	w9, #4
0x22a6de99c:  csinc	w9, w9, wzr, le
0x22a6de9a0:  str	w9, [sp, #244]
0x22a6de9a4:  stp	w10, w9, [x29, #-152]
0x22a6de9a8:  stur	w8, [x29, #-156]
0x22a6de9ac:  mov	w8, #12343
0x22a6de9b0:  movk	w8, #19504, lsl #16
0x22a6de9b4:  cmp	w19, w8
0x22a6de9b8:  b.le	#608 ; -> 0x22a6dec18 _Filter8tapH_chroma_neon64+0x5cde4
0x22a6de9bc:  mov	w8, #26994
0x22a6de9c0:  movk	w8, #26724, lsl #16
0x22a6de9c4:  cmp	w19, w8
0x22a6de9c8:  b.le	#1048 ; -> 0x22a6dede0 _Filter8tapH_chroma_neon64+0x5cfac
0x22a6de9cc:  mov	w8, #26995
0x22a6de9d0:  movk	w8, #26724, lsl #16
0x22a6de9d4:  cmp	w19, w8
0x22a6de9d8:  b.eq	#1064 ; -> 0x22a6dee00 _Filter8tapH_chroma_neon64+0x5cfcc
0x22a6de9dc:  mov	w8, #12848
0x22a6de9e0:  movk	w8, #30772, lsl #16
0x22a6de9e4:  cmp	w19, w8
0x22a6de9e8:  b.eq	#1492 ; -> 0x22a6defbc _Filter8tapH_chroma_neon64+0x5d188
0x22a6de9ec:  mov	w8, #12848
0x22a6de9f0:  movk	w8, #30822, lsl #16
0x22a6de9f4:  cmp	w19, w8
0x22a6de9f8:  b.ne	#1516 ; -> 0x22a6defe4 _Filter8tapH_chroma_neon64+0x5d1b0
0x22a6de9fc:  mov	w8, #4
0x22a6dea00:  str	w8, [sp, #296]
0x22a6dea04:  mov	w19, #26160
0x22a6dea08:  movk	w19, #23416, lsl #16
0x22a6dea0c:  b	#1476 ; -> 0x22a6defd0 _Filter8tapH_chroma_neon64+0x5d19c
0x22a6dea10:  mov	w8, #12847
0x22a6dea14:  movk	w8, #30772, lsl #16
0x22a6dea18:  cmp	w19, w8
0x22a6dea1c:  b.gt	#192 ; -> 0x22a6deadc _Filter8tapH_chroma_neon64+0x5cca8
0x22a6dea20:  mov	w8, #12592
0x22a6dea24:  movk	w8, #19504, lsl #16
0x22a6dea28:  cmp	w19, w8
0x22a6dea2c:  b.eq	#20 ; -> 0x22a6dea40 _Filter8tapH_chroma_neon64+0x5cc0c
0x22a6dea30:  mov	w8, #26995
0x22a6dea34:  movk	w8, #26724, lsl #16
0x22a6dea38:  cmp	w19, w8
0x22a6dea3c:  b.ne	#200 ; -> 0x22a6deb04 _Filter8tapH_chroma_neon64+0x5ccd0
0x22a6dea40:  mov	w8, #26160
0x22a6dea44:  movk	w8, #23928, lsl #16
0x22a6dea48:  b	#996 ; -> 0x22a6dee2c _Filter8tapH_chroma_neon64+0x5cff8
0x22a6dea4c:  mov	w9, #30255
0x22a6dea50:  movk	w9, #11640, lsl #16
0x22a6dea54:  cmp	w19, w9
0x22a6dea58:  b.gt	#552 ; -> 0x22a6dec80 _Filter8tapH_chroma_neon64+0x5ce4c
0x22a6dea5c:  mov	w9, #26160
0x22a6dea60:  movk	w9, #11576, lsl #16
0x22a6dea64:  cmp	w19, w9
0x22a6dea68:  b.eq	#588 ; -> 0x22a6decb4 _Filter8tapH_chroma_neon64+0x5ce80
0x22a6dea6c:  mov	w9, #30256
0x22a6dea70:  movk	w9, #11576, lsl #16
0x22a6dea74:  cmp	w19, w9
0x22a6dea78:  b.eq	#1056 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6dea7c:  mov	w8, #26160
0x22a6dea80:  movk	w8, #11640, lsl #16
0x22a6dea84:  b	#660 ; -> 0x22a6ded18 _Filter8tapH_chroma_neon64+0x5cee4
0x22a6dea88:  mov	w9, #12405
0x22a6dea8c:  movk	w9, #13362, lsl #16
0x22a6dea90:  cmp	w19, w9
0x22a6dea94:  b.gt	#552 ; -> 0x22a6decbc _Filter8tapH_chroma_neon64+0x5ce88
0x22a6dea98:  mov	w9, #26160
0x22a6dea9c:  movk	w9, #12152, lsl #16
0x22a6deaa0:  cmp	w19, w9
0x22a6deaa4:  b.eq	#992 ; -> 0x22a6dee84 _Filter8tapH_chroma_neon64+0x5d050
0x22a6deaa8:  mov	w9, #30256
0x22a6deaac:  movk	w9, #12152, lsl #16
0x22a6deab0:  cmp	w19, w9
0x22a6deab4:  b.eq	#960 ; -> 0x22a6dee74 _Filter8tapH_chroma_neon64+0x5d040
0x22a6deab8:  mov	w9, #12390
0x22a6deabc:  movk	w9, #13362, lsl #16
0x22a6deac0:  cmp	w19, w9
0x22a6deac4:  b.ne	#1504 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6deac8:  b	#492 ; -> 0x22a6decb4 _Filter8tapH_chroma_neon64+0x5ce80
0x22a6deacc:  str	wzr, [sp, #244]
0x22a6dead0:  mov	w20, #0
0x22a6dead4:  str	xzr, [sp, #296]
0x22a6dead8:  b	#1800 ; -> 0x22a6df1e0 _Filter8tapH_chroma_neon64+0x5d3ac
0x22a6deadc:  mov	w8, #26160
0x22a6deae0:  movk	w8, #23416, lsl #16
0x22a6deae4:  mov	w9, #12848
0x22a6deae8:  movk	w9, #30772, lsl #16
0x22a6deaec:  cmp	w19, w9
0x22a6deaf0:  b.eq	#824 ; -> 0x22a6dee28 _Filter8tapH_chroma_neon64+0x5cff4
0x22a6deaf4:  mov	w9, #12848
0x22a6deaf8:  movk	w9, #30822, lsl #16
0x22a6deafc:  cmp	w19, w9
0x22a6deb00:  b.eq	#812 ; -> 0x22a6dee2c _Filter8tapH_chroma_neon64+0x5cff8
0x22a6deb04:  adrp	x0, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6deb08:  ldr	x0, [x0, #2720]
0x22a6deb0c:  mov	w1, #16
0x22a6deb10:  bl	#94274784 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6deb14:  cbz	w0, #5948 ; -> 0x22a6e0250 _Filter8tapH_chroma_neon64+0x5e41c
0x22a6deb18:  ubfx	w8, w19, #24, #7
0x22a6deb1c:  orr	w9, w8, #0x20
0x22a6deb20:  cmp	w8, #127                        ; =127
0x22a6deb24:  mov	w10, #126
0x22a6deb28:  csel	w8, w10, w8, eq
0x22a6deb2c:  mov	w11, #96
0x22a6deb30:  tst	w11, w19, lsr #24
0x22a6deb34:  csel	w8, w9, w8, eq
0x22a6deb38:  ubfx	w9, w19, #16, #7
0x22a6deb3c:  orr	w12, w9, #0x20
0x22a6deb40:  cmp	w9, #127                        ; =127
0x22a6deb44:  csel	w9, w10, w9, eq
0x22a6deb48:  tst	w11, w19, lsr #16
0x22a6deb4c:  csel	w9, w12, w9, eq
0x22a6deb50:  ubfx	w12, w19, #8, #7
0x22a6deb54:  orr	w13, w12, #0x20
0x22a6deb58:  cmp	w12, #127                       ; =127
0x22a6deb5c:  csel	w12, w10, w12, eq
0x22a6deb60:  tst	w11, w19, lsr #8
0x22a6deb64:  csel	w11, w13, w12, eq
0x22a6deb68:  and	w12, w19, #0x7f
0x22a6deb6c:  orr	w13, w12, #0x20
0x22a6deb70:  movi	v0.4h, #4, lsl #8
0x22a6deb74:  stur	s0, [x29, #-192]
0x22a6deb78:  stur	w8, [x29, #-188]
0x22a6deb7c:  cmp	w12, #127                       ; =127
0x22a6deb80:  csel	w8, w10, w12, eq
0x22a6deb84:  mov	w10, #1024
0x22a6deb88:  sturh	w10, [x29, #-184]
0x22a6deb8c:  stur	w9, [x29, #-182]
0x22a6deb90:  tst	w19, #0x60
0x22a6deb94:  sturh	w10, [x29, #-178]
0x22a6deb98:  stur	w11, [x29, #-176]
0x22a6deb9c:  csel	w8, w13, w8, eq
0x22a6deba0:  sturh	w10, [x29, #-172]
0x22a6deba4:  stur	w8, [x29, #-170]
0x22a6deba8:  adrp	x0, #-1024000 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6debac:  add	x0, x0, #0                      ; =0
0x22a6debb0:  adrp	x1, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6debb4:  ldr	x1, [x1, #2720]
0x22a6debb8:  adrp	x3, #1245184 ; @ 0x22a80e000 _JVTLibDecoDispose+0x7ae24
0x22a6debbc:  add	x3, x3, #2606                   ; =2606
0x22a6debc0:  b	#5760 ; -> 0x22a6e0240 _Filter8tapH_chroma_neon64+0x5e40c
0x22a6debc4:  mov	w9, #26159
0x22a6debc8:  movk	w9, #11576, lsl #16
0x22a6debcc:  cmp	w19, w9
0x22a6debd0:  b.gt	#356 ; -> 0x22a6ded34 _Filter8tapH_chroma_neon64+0x5cf00
0x22a6debd4:  mov	w9, #12591
0x22a6debd8:  movk	w9, #9804, lsl #16
0x22a6debdc:  cmp	w19, w9
0x22a6debe0:  b.gt	#712 ; -> 0x22a6deea8 _Filter8tapH_chroma_neon64+0x5d074
0x22a6debe4:  mov	w9, #26160
0x22a6debe8:  movk	w9, #9784, lsl #16
0x22a6debec:  cmp	w19, w9
0x22a6debf0:  b.eq	#792 ; -> 0x22a6def08 _Filter8tapH_chroma_neon64+0x5d0d4
0x22a6debf4:  mov	w9, #30256
0x22a6debf8:  movk	w9, #9784, lsl #16
0x22a6debfc:  cmp	w19, w9
0x22a6dec00:  b.eq	#1440 ; -> 0x22a6df1a0 _Filter8tapH_chroma_neon64+0x5d36c
0x22a6dec04:  mov	w8, #12344
0x22a6dec08:  movk	w8, #9804, lsl #16
0x22a6dec0c:  cmp	w19, w8
0x22a6dec10:  b.ne	#5492 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6dec14:  b	#5472 ; -> 0x22a6e0174 _Filter8tapH_chroma_neon64+0x5e340
0x22a6dec18:  mov	w8, #13413
0x22a6dec1c:  movk	w8, #13364, lsl #16
0x22a6dec20:  cmp	w19, w8
0x22a6dec24:  b.gt	#400 ; -> 0x22a6dedb4 _Filter8tapH_chroma_neon64+0x5cf80
0x22a6dec28:  mov	w8, #12390
0x22a6dec2c:  movk	w8, #13362, lsl #16
0x22a6dec30:  cmp	w19, w8
0x22a6dec34:  b.eq	#480 ; -> 0x22a6dee14 _Filter8tapH_chroma_neon64+0x5cfe0
0x22a6dec38:  mov	w8, #12406
0x22a6dec3c:  movk	w8, #13362, lsl #16
0x22a6dec40:  cmp	w19, w8
0x22a6dec44:  b.ne	#928 ; -> 0x22a6defe4 _Filter8tapH_chroma_neon64+0x5d1b0
0x22a6dec48:  mov	w8, #26160
0x22a6dec4c:  movk	w8, #23864, lsl #16
0x22a6dec50:  b	#884 ; -> 0x22a6defc4 _Filter8tapH_chroma_neon64+0x5d190
0x22a6dec54:  mov	w8, #12592
0x22a6dec58:  movk	w8, #9804, lsl #16
0x22a6dec5c:  cmp	w19, w8
0x22a6dec60:  b.eq	#196 ; -> 0x22a6ded24 _Filter8tapH_chroma_neon64+0x5cef0
0x22a6dec64:  mov	w8, #26160
0x22a6dec68:  movk	w8, #9848, lsl #16
0x22a6dec6c:  cmp	w19, w8
0x22a6dec70:  b.eq	#532 ; -> 0x22a6dee84 _Filter8tapH_chroma_neon64+0x5d050
0x22a6dec74:  mov	w8, #30256
0x22a6dec78:  movk	w8, #9848, lsl #16
0x22a6dec7c:  b	#496 ; -> 0x22a6dee6c _Filter8tapH_chroma_neon64+0x5d038
0x22a6dec80:  mov	w9, #30256
0x22a6dec84:  movk	w9, #11640, lsl #16
0x22a6dec88:  cmp	w19, w9
0x22a6dec8c:  b.eq	#488 ; -> 0x22a6dee74 _Filter8tapH_chroma_neon64+0x5d040
0x22a6dec90:  mov	w9, #26160
0x22a6dec94:  movk	w9, #12088, lsl #16
0x22a6dec98:  cmp	w19, w9
0x22a6dec9c:  b.eq	#24 ; -> 0x22a6decb4 _Filter8tapH_chroma_neon64+0x5ce80
0x22a6deca0:  mov	w9, #30256
0x22a6deca4:  movk	w9, #12088, lsl #16
0x22a6deca8:  cmp	w19, w9
0x22a6decac:  b.eq	#492 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6decb0:  b	#1012 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6decb4:  sub	w8, w8, #1, lsl #12             ; =4096
0x22a6decb8:  b	#480 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6decbc:  mov	w9, #12406
0x22a6decc0:  movk	w9, #13362, lsl #16
0x22a6decc4:  cmp	w19, w9
0x22a6decc8:  b.eq	#464 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6deccc:  mov	w8, #12344
0x22a6decd0:  movk	w8, #19504, lsl #16
0x22a6decd4:  cmp	w19, w8
0x22a6decd8:  b.eq	#440 ; -> 0x22a6dee90 _Filter8tapH_chroma_neon64+0x5d05c
0x22a6decdc:  mov	w8, #12592
0x22a6dece0:  movk	w8, #19504, lsl #16
0x22a6dece4:  cmp	w19, w8
0x22a6dece8:  b.ne	#956 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6decec:  b	#56 ; -> 0x22a6ded24 _Filter8tapH_chroma_neon64+0x5cef0
0x22a6decf0:  mov	w8, #26995
0x22a6decf4:  movk	w8, #26724, lsl #16
0x22a6decf8:  cmp	w19, w8
0x22a6decfc:  b.eq	#40 ; -> 0x22a6ded24 _Filter8tapH_chroma_neon64+0x5cef0
0x22a6ded00:  mov	w8, #12848
0x22a6ded04:  movk	w8, #30772, lsl #16
0x22a6ded08:  cmp	w19, w8
0x22a6ded0c:  b.eq	#360 ; -> 0x22a6dee74 _Filter8tapH_chroma_neon64+0x5d040
0x22a6ded10:  mov	w8, #12848
0x22a6ded14:  movk	w8, #30822, lsl #16
0x22a6ded18:  cmp	w19, w8
0x22a6ded1c:  b.ne	#904 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6ded20:  b	#356 ; -> 0x22a6dee84 _Filter8tapH_chroma_neon64+0x5d050
0x22a6ded24:  mov	w8, #12344
0x22a6ded28:  movk	w8, #9804, lsl #16
0x22a6ded2c:  add	w8, w8, #248                    ; =248
0x22a6ded30:  b	#360 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6ded34:  mov	w9, #30255
0x22a6ded38:  movk	w9, #11640, lsl #16
0x22a6ded3c:  cmp	w19, w9
0x22a6ded40:  b.gt	#404 ; -> 0x22a6deed4 _Filter8tapH_chroma_neon64+0x5d0a0
0x22a6ded44:  mov	w9, #26160
0x22a6ded48:  movk	w9, #11576, lsl #16
0x22a6ded4c:  cmp	w19, w9
0x22a6ded50:  b.eq	#440 ; -> 0x22a6def08 _Filter8tapH_chroma_neon64+0x5d0d4
0x22a6ded54:  mov	w9, #30256
0x22a6ded58:  movk	w9, #11576, lsl #16
0x22a6ded5c:  cmp	w19, w9
0x22a6ded60:  b.eq	#1088 ; -> 0x22a6df1a0 _Filter8tapH_chroma_neon64+0x5d36c
0x22a6ded64:  mov	w8, #26160
0x22a6ded68:  movk	w8, #11640, lsl #16
0x22a6ded6c:  b	#540 ; -> 0x22a6def88 _Filter8tapH_chroma_neon64+0x5d154
0x22a6ded70:  mov	w9, #12405
0x22a6ded74:  movk	w9, #13362, lsl #16
0x22a6ded78:  cmp	w19, w9
0x22a6ded7c:  b.gt	#432 ; -> 0x22a6def2c _Filter8tapH_chroma_neon64+0x5d0f8
0x22a6ded80:  mov	w9, #26160
0x22a6ded84:  movk	w9, #12152, lsl #16
0x22a6ded88:  cmp	w19, w9
0x22a6ded8c:  b.eq	#1036 ; -> 0x22a6df198 _Filter8tapH_chroma_neon64+0x5d364
0x22a6ded90:  mov	w9, #30256
0x22a6ded94:  movk	w9, #12152, lsl #16
0x22a6ded98:  cmp	w19, w9
0x22a6ded9c:  b.eq	#1000 ; -> 0x22a6df184 _Filter8tapH_chroma_neon64+0x5d350
0x22a6deda0:  mov	w9, #12390
0x22a6deda4:  movk	w9, #13362, lsl #16
0x22a6deda8:  cmp	w19, w9
0x22a6dedac:  b.ne	#5080 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6dedb0:  b	#344 ; -> 0x22a6def08 _Filter8tapH_chroma_neon64+0x5d0d4
0x22a6dedb4:  mov	w8, #13414
0x22a6dedb8:  movk	w8, #13364, lsl #16
0x22a6dedbc:  cmp	w19, w8
0x22a6dedc0:  b.eq	#488 ; -> 0x22a6defa8 _Filter8tapH_chroma_neon64+0x5d174
0x22a6dedc4:  mov	w8, #13430
0x22a6dedc8:  movk	w8, #13364, lsl #16
0x22a6dedcc:  cmp	w19, w8
0x22a6dedd0:  b.ne	#532 ; -> 0x22a6defe4 _Filter8tapH_chroma_neon64+0x5d1b0
0x22a6dedd4:  mov	w19, #30260
0x22a6dedd8:  movk	w19, #23864, lsl #16
0x22a6deddc:  b	#472 ; -> 0x22a6defb4 _Filter8tapH_chroma_neon64+0x5d180
0x22a6dede0:  mov	w8, #12344
0x22a6dede4:  movk	w8, #19504, lsl #16
0x22a6dede8:  cmp	w19, w8
0x22a6dedec:  b.eq	#40 ; -> 0x22a6dee14 _Filter8tapH_chroma_neon64+0x5cfe0
0x22a6dedf0:  mov	w8, #12592
0x22a6dedf4:  movk	w8, #19504, lsl #16
0x22a6dedf8:  cmp	w19, w8
0x22a6dedfc:  b.ne	#488 ; -> 0x22a6defe4 _Filter8tapH_chroma_neon64+0x5d1b0
0x22a6dee00:  mov	w8, #4
0x22a6dee04:  str	w8, [sp, #296]
0x22a6dee08:  mov	w19, #26160
0x22a6dee0c:  movk	w19, #23928, lsl #16
0x22a6dee10:  b	#448 ; -> 0x22a6defd0 _Filter8tapH_chroma_neon64+0x5d19c
0x22a6dee14:  mov	w8, #4
0x22a6dee18:  str	w8, [sp, #296]
0x22a6dee1c:  mov	w19, #26160
0x22a6dee20:  movk	w19, #23864, lsl #16
0x22a6dee24:  b	#428 ; -> 0x22a6defd0 _Filter8tapH_chroma_neon64+0x5d19c
0x22a6dee28:  orr	w8, w8, #0x1000
0x22a6dee2c:  str	wzr, [sp, #300]
0x22a6dee30:  mov	w10, #1
0x22a6dee34:  stp	w10, w10, [x29, #-148]
0x22a6dee38:  stp	w10, w10, [x29, #-156]
0x22a6dee3c:  mov	w9, #1
0x22a6dee40:  str	w9, [sp, #244]
0x22a6dee44:  mov	w9, #4
0x22a6dee48:  str	w9, [sp, #296]
0x22a6dee4c:  mov	w20, #1
0x22a6dee50:  b	#908 ; -> 0x22a6df1dc _Filter8tapH_chroma_neon64+0x5d3a8
0x22a6dee54:  mov	w8, #26160
0x22a6dee58:  movk	w8, #31864, lsl #16
0x22a6dee5c:  cmp	w19, w8
0x22a6dee60:  b.eq	#36 ; -> 0x22a6dee84 _Filter8tapH_chroma_neon64+0x5d050
0x22a6dee64:  mov	w8, #30256
0x22a6dee68:  movk	w8, #31864, lsl #16
0x22a6dee6c:  cmp	w19, w8
0x22a6dee70:  b.ne	#564 ; -> 0x22a6df0a4 _Filter8tapH_chroma_neon64+0x5d270
0x22a6dee74:  mov	w8, #26160
0x22a6dee78:  movk	w8, #9848, lsl #16
0x22a6dee7c:  orr	w8, w8, #0x1000
0x22a6dee80:  b	#24 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6dee84:  mov	w8, #26160
0x22a6dee88:  movk	w8, #9848, lsl #16
0x22a6dee8c:  b	#12 ; -> 0x22a6dee98 _Filter8tapH_chroma_neon64+0x5d064
0x22a6dee90:  mov	w8, #12344
0x22a6dee94:  movk	w8, #9804, lsl #16
0x22a6dee98:  str	wzr, [sp, #296]
0x22a6dee9c:  mov	w9, #4
0x22a6deea0:  stp	w9, w9, [x29, #-124]
0x22a6deea4:  b	#804 ; -> 0x22a6df1c8 _Filter8tapH_chroma_neon64+0x5d394
0x22a6deea8:  mov	w8, #12592
0x22a6deeac:  movk	w8, #9804, lsl #16
0x22a6deeb0:  cmp	w19, w8
0x22a6deeb4:  b.eq	#224 ; -> 0x22a6def94 _Filter8tapH_chroma_neon64+0x5d160
0x22a6deeb8:  mov	w8, #26160
0x22a6deebc:  movk	w8, #9848, lsl #16
0x22a6deec0:  cmp	w19, w8
0x22a6deec4:  b.eq	#724 ; -> 0x22a6df198 _Filter8tapH_chroma_neon64+0x5d364
0x22a6deec8:  mov	w8, #30256
0x22a6deecc:  movk	w8, #9848, lsl #16
0x22a6deed0:  b	#684 ; -> 0x22a6df17c _Filter8tapH_chroma_neon64+0x5d348
0x22a6deed4:  mov	w9, #30256
0x22a6deed8:  movk	w9, #11640, lsl #16
0x22a6deedc:  cmp	w19, w9
0x22a6deee0:  b.eq	#676 ; -> 0x22a6df184 _Filter8tapH_chroma_neon64+0x5d350
0x22a6deee4:  mov	w9, #26160
0x22a6deee8:  movk	w9, #12088, lsl #16
0x22a6deeec:  cmp	w19, w9
0x22a6deef0:  b.eq	#24 ; -> 0x22a6def08 _Filter8tapH_chroma_neon64+0x5d0d4
0x22a6deef4:  mov	w9, #30256
0x22a6deef8:  movk	w9, #12088, lsl #16
0x22a6deefc:  cmp	w19, w9
0x22a6def00:  b.eq	#672 ; -> 0x22a6df1a0 _Filter8tapH_chroma_neon64+0x5d36c
0x22a6def04:  b	#4736 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6def08:  sub	w8, w8, #1, lsl #12             ; =4096
0x22a6def0c:  cbnz	w21, #664 ; -> 0x22a6df1a4 _Filter8tapH_chroma_neon64+0x5d370
0x22a6def10:  str	wzr, [sp, #296]
0x22a6def14:  mov	w10, #4
0x22a6def18:  mov	w9, #2
0x22a6def1c:  stp	w9, w10, [x29, #-124]
0x22a6def20:  mov	w10, #6
0x22a6def24:  stur	w10, [x29, #-128]
0x22a6def28:  b	#660 ; -> 0x22a6df1bc _Filter8tapH_chroma_neon64+0x5d388
0x22a6def2c:  mov	w9, #12406
0x22a6def30:  movk	w9, #13362, lsl #16
0x22a6def34:  cmp	w19, w9
0x22a6def38:  b.eq	#616 ; -> 0x22a6df1a0 _Filter8tapH_chroma_neon64+0x5d36c
0x22a6def3c:  mov	w8, #12344
0x22a6def40:  movk	w8, #19504, lsl #16
0x22a6def44:  cmp	w19, w8
0x22a6def48:  b.eq	#4652 ; -> 0x22a6e0174 _Filter8tapH_chroma_neon64+0x5e340
0x22a6def4c:  mov	w8, #12592
0x22a6def50:  movk	w8, #19504, lsl #16
0x22a6def54:  cmp	w19, w8
0x22a6def58:  b.ne	#4652 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6def5c:  b	#56 ; -> 0x22a6def94 _Filter8tapH_chroma_neon64+0x5d160
0x22a6def60:  mov	w8, #26995
0x22a6def64:  movk	w8, #26724, lsl #16
0x22a6def68:  cmp	w19, w8
0x22a6def6c:  b.eq	#40 ; -> 0x22a6def94 _Filter8tapH_chroma_neon64+0x5d160
0x22a6def70:  mov	w8, #12848
0x22a6def74:  movk	w8, #30772, lsl #16
0x22a6def78:  cmp	w19, w8
0x22a6def7c:  b.eq	#520 ; -> 0x22a6df184 _Filter8tapH_chroma_neon64+0x5d350
0x22a6def80:  mov	w8, #12848
0x22a6def84:  movk	w8, #30822, lsl #16
0x22a6def88:  cmp	w19, w8
0x22a6def8c:  b.ne	#4600 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6def90:  b	#520 ; -> 0x22a6df198 _Filter8tapH_chroma_neon64+0x5d364
0x22a6def94:  mov	w8, #12344
0x22a6def98:  movk	w8, #9804, lsl #16
0x22a6def9c:  add	w8, w8, #248                    ; =248
0x22a6defa0:  cbz	w21, #-144 ; -> 0x22a6def10 _Filter8tapH_chroma_neon64+0x5d0dc
0x22a6defa4:  b	#512 ; -> 0x22a6df1a4 _Filter8tapH_chroma_neon64+0x5d370
0x22a6defa8:  mov	w8, #26160
0x22a6defac:  movk	w8, #23864, lsl #16
0x22a6defb0:  orr	w19, w8, #0x4
0x22a6defb4:  mov	w8, #2
0x22a6defb8:  b	#20 ; -> 0x22a6defcc _Filter8tapH_chroma_neon64+0x5d198
0x22a6defbc:  mov	w8, #26160
0x22a6defc0:  movk	w8, #23416, lsl #16
0x22a6defc4:  orr	w19, w8, #0x1000
0x22a6defc8:  mov	w8, #4
0x22a6defcc:  str	w8, [sp, #296]
0x22a6defd0:  str	wzr, [sp, #300]
0x22a6defd4:  mov	w8, #4
0x22a6defd8:  stur	w8, [x29, #-120]
0x22a6defdc:  mov	w20, #1
0x22a6defe0:  b	#512 ; -> 0x22a6df1e0 _Filter8tapH_chroma_neon64+0x5d3ac
0x22a6defe4:  adrp	x0, #1034776576 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6defe8:  ldr	x0, [x0, #2720]
0x22a6defec:  mov	w1, #16
0x22a6deff0:  bl	#94273536 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6deff4:  cbz	w0, #4700 ; -> 0x22a6e0250 _Filter8tapH_chroma_neon64+0x5e41c
0x22a6deff8:  ubfx	w8, w19, #24, #7
0x22a6deffc:  orr	w9, w8, #0x20
0x22a6df000:  cmp	w8, #127                        ; =127
0x22a6df004:  mov	w10, #126
0x22a6df008:  csel	w8, w10, w8, eq
0x22a6df00c:  mov	w11, #96
0x22a6df010:  tst	w11, w19, lsr #24
0x22a6df014:  csel	w8, w9, w8, eq
0x22a6df018:  ubfx	w9, w19, #16, #7
0x22a6df01c:  orr	w12, w9, #0x20
0x22a6df020:  cmp	w9, #127                        ; =127
0x22a6df024:  csel	w9, w10, w9, eq
0x22a6df028:  tst	w11, w19, lsr #16
0x22a6df02c:  csel	w9, w12, w9, eq
0x22a6df030:  ubfx	w12, w19, #8, #7
0x22a6df034:  orr	w13, w12, #0x20
0x22a6df038:  cmp	w12, #127                       ; =127
0x22a6df03c:  csel	w12, w10, w12, eq
0x22a6df040:  tst	w11, w19, lsr #8
0x22a6df044:  csel	w11, w13, w12, eq
0x22a6df048:  and	w12, w19, #0x7f
0x22a6df04c:  orr	w13, w12, #0x20
0x22a6df050:  movi	v0.4h, #4, lsl #8
0x22a6df054:  stur	s0, [x29, #-192]
0x22a6df058:  stur	w8, [x29, #-188]
0x22a6df05c:  cmp	w12, #127                       ; =127
0x22a6df060:  csel	w8, w10, w12, eq
0x22a6df064:  mov	w10, #1024
0x22a6df068:  sturh	w10, [x29, #-184]
0x22a6df06c:  stur	w9, [x29, #-182]
0x22a6df070:  tst	w19, #0x60
0x22a6df074:  sturh	w10, [x29, #-178]
0x22a6df078:  stur	w11, [x29, #-176]
0x22a6df07c:  csel	w8, w13, w8, eq
0x22a6df080:  sturh	w10, [x29, #-172]
0x22a6df084:  stur	w8, [x29, #-170]
0x22a6df088:  adrp	x0, #-1028096 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6df08c:  add	x0, x0, #0                      ; =0
0x22a6df090:  adrp	x1, #1034772480 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6df094:  ldr	x1, [x1, #2720]
0x22a6df098:  adrp	x3, #1241088 ; @ 0x22a80e000 _JVTLibDecoDispose+0x7ae24
0x22a6df09c:  add	x3, x3, #2606                   ; =2606
0x22a6df0a0:  b	#4512 ; -> 0x22a6e0240 _Filter8tapH_chroma_neon64+0x5e40c
0x22a6df0a4:  adrp	x0, #1034772480 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6df0a8:  ldr	x0, [x0, #2720]
0x22a6df0ac:  mov	w1, #16
0x22a6df0b0:  bl	#94273344 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6df0b4:  cbz	w0, #4508 ; -> 0x22a6e0250 _Filter8tapH_chroma_neon64+0x5e41c
0x22a6df0b8:  ubfx	w8, w19, #24, #7
0x22a6df0bc:  orr	w9, w8, #0x20
0x22a6df0c0:  cmp	w8, #127                        ; =127
0x22a6df0c4:  mov	w10, #126
0x22a6df0c8:  csel	w8, w10, w8, eq
0x22a6df0cc:  mov	w11, #96
0x22a6df0d0:  tst	w11, w19, lsr #24
0x22a6df0d4:  csel	w8, w9, w8, eq
0x22a6df0d8:  ubfx	w9, w19, #16, #7
0x22a6df0dc:  orr	w12, w9, #0x20
0x22a6df0e0:  cmp	w9, #127                        ; =127
0x22a6df0e4:  csel	w9, w10, w9, eq
0x22a6df0e8:  tst	w11, w19, lsr #16
0x22a6df0ec:  csel	w9, w12, w9, eq
0x22a6df0f0:  ubfx	w12, w19, #8, #7
0x22a6df0f4:  orr	w13, w12, #0x20
0x22a6df0f8:  cmp	w12, #127                       ; =127
0x22a6df0fc:  csel	w12, w10, w12, eq
0x22a6df100:  tst	w11, w19, lsr #8
0x22a6df104:  csel	w11, w13, w12, eq
0x22a6df108:  and	w12, w19, #0x7f
0x22a6df10c:  orr	w13, w12, #0x20
0x22a6df110:  movi	v0.4h, #4, lsl #8
0x22a6df114:  stur	s0, [x29, #-192]
0x22a6df118:  stur	w8, [x29, #-188]
0x22a6df11c:  cmp	w12, #127                       ; =127
0x22a6df120:  csel	w8, w10, w12, eq
0x22a6df124:  mov	w10, #1024
0x22a6df128:  sturh	w10, [x29, #-184]
0x22a6df12c:  stur	w9, [x29, #-182]
0x22a6df130:  tst	w19, #0x60
0x22a6df134:  sturh	w10, [x29, #-178]
0x22a6df138:  stur	w11, [x29, #-176]
0x22a6df13c:  csel	w8, w13, w8, eq
0x22a6df140:  sturh	w10, [x29, #-172]
0x22a6df144:  stur	w8, [x29, #-170]
0x22a6df148:  adrp	x0, #-1028096 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6df14c:  add	x0, x0, #0                      ; =0
0x22a6df150:  adrp	x1, #1034772480 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6df154:  ldr	x1, [x1, #2720]
0x22a6df158:  adrp	x3, #1241088 ; @ 0x22a80e000 _JVTLibDecoDispose+0x7ae24
0x22a6df15c:  add	x3, x3, #2606                   ; =2606
0x22a6df160:  b	#4320 ; -> 0x22a6e0240 _Filter8tapH_chroma_neon64+0x5e40c
0x22a6df164:  mov	w8, #26160
0x22a6df168:  movk	w8, #31864, lsl #16
0x22a6df16c:  cmp	w19, w8
0x22a6df170:  b.eq	#40 ; -> 0x22a6df198 _Filter8tapH_chroma_neon64+0x5d364
0x22a6df174:  mov	w8, #30256
0x22a6df178:  movk	w8, #31864, lsl #16
0x22a6df17c:  cmp	w19, w8
0x22a6df180:  b.ne	#4100 ; -> 0x22a6e0184 _Filter8tapH_chroma_neon64+0x5e350
0x22a6df184:  mov	w8, #26160
0x22a6df188:  movk	w8, #9848, lsl #16
0x22a6df18c:  orr	w8, w8, #0x1000
0x22a6df190:  cbz	w21, #-640 ; -> 0x22a6def10 _Filter8tapH_chroma_neon64+0x5d0dc
0x22a6df194:  b	#16 ; -> 0x22a6df1a4 _Filter8tapH_chroma_neon64+0x5d370
0x22a6df198:  mov	w8, #26160
0x22a6df19c:  movk	w8, #9848, lsl #16
0x22a6df1a0:  cbz	w21, #-656 ; -> 0x22a6def10 _Filter8tapH_chroma_neon64+0x5d0dc
0x22a6df1a4:  cmp	w21, #1                         ; =1
0x22a6df1a8:  b.ne	#28 ; -> 0x22a6df1c4 _Filter8tapH_chroma_neon64+0x5d390
0x22a6df1ac:  str	wzr, [sp, #296]
0x22a6df1b0:  mov	w9, #4
0x22a6df1b4:  stp	w9, w9, [x29, #-124]
0x22a6df1b8:  stur	w9, [x29, #-128]
0x22a6df1bc:  stur	w9, [x29, #-132]
0x22a6df1c0:  b	#8 ; -> 0x22a6df1c8 _Filter8tapH_chroma_neon64+0x5d394
0x22a6df1c4:  str	wzr, [sp, #296]
0x22a6df1c8:  mov	w9, #1
0x22a6df1cc:  str	w9, [sp, #300]
0x22a6df1d0:  mov	w9, #5
0x22a6df1d4:  str	w9, [sp, #244]
0x22a6df1d8:  mov	w20, #5
0x22a6df1dc:  mov	x19, x8
0x22a6df1e0:  adrp	x2, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df1e4:  ldr	x2, [x2, #840]
0x22a6df1e8:  adrp	x3, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df1ec:  ldr	x3, [x3, #856]
0x22a6df1f0:  mov	x0, #0
0x22a6df1f4:  mov	x1, #0
0x22a6df1f8:  bl	#94352680 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6df1fc:  cbz	x0, #4180 ; -> 0x22a6e0250 _Filter8tapH_chroma_neon64+0x5e41c
0x22a6df200:  mov	x23, x0
0x22a6df204:  sub	x2, x29, #136                   ; =136
0x22a6df208:  sub	x4, x29, #140                   ; =140
0x22a6df20c:  ldr	w0, [sp, #296]
0x22a6df210:  ldur	w1, [x29, #-220]
0x22a6df214:  ldur	w22, [x29, #-204]
0x22a6df218:  mov	x3, x22
0x22a6df21c:  mov	x5, x20
0x22a6df220:  mov	x6, x21
0x22a6df224:  ldr	w7, [sp, #300]
0x22a6df228:  bl	#58580 ; -> 0x22a6ed6fc _Filter8tapH_chroma_neon64+0x6b8c8
0x22a6df22c:  stur	w22, [x29, #-192]
0x22a6df230:  sub	x2, x29, #192                   ; =192
0x22a6df234:  mov	x0, #0
0x22a6df238:  mov	w1, #3
0x22a6df23c:  bl	#94361348 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df240:  cbz	x0, #40 ; -> 0x22a6df268 _Filter8tapH_chroma_neon64+0x5d434
0x22a6df244:  mov	x20, x0
0x22a6df248:  adrp	x8, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df24c:  ldr	x8, [x8, #80]
0x22a6df250:  ldr	x1, [x8]
0x22a6df254:  mov	x0, x23
0x22a6df258:  mov	x2, x20
0x22a6df25c:  bl	#94361236 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df260:  mov	x0, x20
0x22a6df264:  bl	#94334220 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df268:  ldur	w8, [x29, #-200]
0x22a6df26c:  stur	w8, [x29, #-192]
0x22a6df270:  sub	x2, x29, #192                   ; =192
0x22a6df274:  mov	x0, #0
0x22a6df278:  mov	w1, #3
0x22a6df27c:  bl	#94361284 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df280:  cbz	x0, #40 ; -> 0x22a6df2a8 _Filter8tapH_chroma_neon64+0x5d474
0x22a6df284:  mov	x20, x0
0x22a6df288:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df28c:  ldr	x8, [x8, #3872]
0x22a6df290:  ldr	x1, [x8]
0x22a6df294:  mov	x0, x23
0x22a6df298:  mov	x2, x20
0x22a6df29c:  bl	#94361172 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df2a0:  mov	x0, x20
0x22a6df2a4:  bl	#94334156 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df2a8:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df2ac:  ldr	x8, [x8, #3752]
0x22a6df2b0:  ldr	x22, [x8]
0x22a6df2b4:  ldur	w8, [x29, #-136]
0x22a6df2b8:  stur	x8, [x29, #-240]
0x22a6df2bc:  stur	w8, [x29, #-192]
0x22a6df2c0:  sub	x2, x29, #192                   ; =192
0x22a6df2c4:  mov	x0, #0
0x22a6df2c8:  mov	w1, #3
0x22a6df2cc:  bl	#94361204 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df2d0:  cbz	x0, #32 ; -> 0x22a6df2f0 _Filter8tapH_chroma_neon64+0x5d4bc
0x22a6df2d4:  mov	x20, x0
0x22a6df2d8:  mov	x0, x23
0x22a6df2dc:  mov	x1, x22
0x22a6df2e0:  mov	x2, x20
0x22a6df2e4:  bl	#94361100 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df2e8:  mov	x0, x20
0x22a6df2ec:  bl	#94334084 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df2f0:  ldur	w8, [x29, #-220]
0x22a6df2f4:  stur	w8, [x29, #-192]
0x22a6df2f8:  sub	x2, x29, #192                   ; =192
0x22a6df2fc:  mov	x0, #0
0x22a6df300:  mov	w1, #3
0x22a6df304:  bl	#94361148 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df308:  cbz	x0, #40 ; -> 0x22a6df330 _Filter8tapH_chroma_neon64+0x5d4fc
0x22a6df30c:  mov	x20, x0
0x22a6df310:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df314:  ldr	x8, [x8, #3744]
0x22a6df318:  ldr	x1, [x8]
0x22a6df31c:  mov	x0, x23
0x22a6df320:  mov	x2, x20
0x22a6df324:  bl	#94361036 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df328:  mov	x0, x20
0x22a6df32c:  bl	#94334020 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df330:  stur	wzr, [x29, #-192]
0x22a6df334:  sub	x2, x29, #192                   ; =192
0x22a6df338:  mov	x0, #0
0x22a6df33c:  mov	w1, #3
0x22a6df340:  bl	#94361088 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df344:  cbz	x0, #40 ; -> 0x22a6df36c _Filter8tapH_chroma_neon64+0x5d538
0x22a6df348:  mov	x20, x0
0x22a6df34c:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df350:  ldr	x8, [x8, #3760]
0x22a6df354:  ldr	x1, [x8]
0x22a6df358:  mov	x0, x23
0x22a6df35c:  mov	x2, x20
0x22a6df360:  bl	#94360976 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df364:  mov	x0, x20
0x22a6df368:  bl	#94333960 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df36c:  stur	w19, [x29, #-192]
0x22a6df370:  sub	x2, x29, #192                   ; =192
0x22a6df374:  mov	x0, #0
0x22a6df378:  mov	w1, #3
0x22a6df37c:  bl	#94361028 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df380:  cbz	x0, #40 ; -> 0x22a6df3a8 _Filter8tapH_chroma_neon64+0x5d574
0x22a6df384:  mov	x19, x0
0x22a6df388:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df38c:  ldr	x8, [x8, #3912]
0x22a6df390:  ldr	x1, [x8]
0x22a6df394:  mov	x0, x23
0x22a6df398:  mov	x2, x19
0x22a6df39c:  bl	#94360916 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df3a0:  mov	x0, x19
0x22a6df3a4:  bl	#94333900 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df3a8:  str	x22, [sp, #8]
0x22a6df3ac:  str	w21, [sp, #228]
0x22a6df3b0:  ldur	w10, [x29, #-140]
0x22a6df3b4:  mov	w9, #511
0x22a6df3b8:  ldur	x8, [x29, #-240]
0x22a6df3bc:  stur	x10, [x29, #-232]
0x22a6df3c0:  madd	w8, w10, w8, w9
0x22a6df3c4:  and	w27, w8, #0xfffffe00
0x22a6df3c8:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df3cc:  ldr	x8, [x8, #3736]
0x22a6df3d0:  ldr	x1, [x8]
0x22a6df3d4:  adrp	x8, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df3d8:  ldr	x8, [x8, #408]
0x22a6df3dc:  ldr	x9, [x8]
0x22a6df3e0:  adrp	x8, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df3e4:  ldr	x8, [x8, #392]
0x22a6df3e8:  ldr	x8, [x8]
0x22a6df3ec:  ldr	w19, [sp, #296]
0x22a6df3f0:  cmp	w19, #0                         ; =0
0x22a6df3f4:  str	x9, [sp, #16]
0x22a6df3f8:  csel	x2, x8, x9, eq
0x22a6df3fc:  mov	x0, x23
0x22a6df400:  bl	#94360816 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df404:  stur	w19, [x29, #-192]
0x22a6df408:  sub	x2, x29, #192                   ; =192
0x22a6df40c:  mov	x0, #0
0x22a6df410:  mov	w1, #3
0x22a6df414:  bl	#94360876 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df418:  cbz	x0, #40 ; -> 0x22a6df440 _Filter8tapH_chroma_neon64+0x5d60c
0x22a6df41c:  mov	x19, x0
0x22a6df420:  adrp	x8, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df424:  ldr	x8, [x8, #3728]
0x22a6df428:  ldr	x1, [x8]
0x22a6df42c:  mov	x0, x23
0x22a6df430:  mov	x2, x19
0x22a6df434:  bl	#94360764 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df438:  mov	x0, x19
0x22a6df43c:  bl	#94333748 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df440:  str	x23, [sp, #24]
0x22a6df444:  mov	w8, #0
0x22a6df448:  mov	x23, #0
0x22a6df44c:  stur	wzr, [x29, #-244]
0x22a6df450:  str	xzr, [sp, #112]
0x22a6df454:  mov	w19, #0
0x22a6df458:  ldur	w10, [x29, #-204]
0x22a6df45c:  sub	w9, w10, #1                     ; =1
0x22a6df460:  str	w9, [sp, #100]
0x22a6df464:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df468:  ldr	x9, [x9, #3928]
0x22a6df46c:  ldr	x9, [x9]
0x22a6df470:  str	x9, [sp, #176]
0x22a6df474:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df478:  ldr	x9, [x9, #4000]
0x22a6df47c:  ldr	x9, [x9]
0x22a6df480:  str	x9, [sp, #192]
0x22a6df484:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df488:  ldr	x9, [x9, #3992]
0x22a6df48c:  ldr	x9, [x9]
0x22a6df490:  str	x9, [sp, #184]
0x22a6df494:  adrp	x9, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df498:  ldr	x9, [x9, #40]
0x22a6df49c:  ldr	x9, [x9]
0x22a6df4a0:  str	x9, [sp, #168]
0x22a6df4a4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4a8:  ldr	x9, [x9, #4080]
0x22a6df4ac:  ldr	x9, [x9]
0x22a6df4b0:  str	x9, [sp, #160]
0x22a6df4b4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4b8:  ldr	x9, [x9, #3976]
0x22a6df4bc:  ldr	x9, [x9]
0x22a6df4c0:  str	x9, [sp, #152]
0x22a6df4c4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4c8:  ldr	x9, [x9, #3968]
0x22a6df4cc:  ldr	x9, [x9]
0x22a6df4d0:  str	x9, [sp, #80]
0x22a6df4d4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4d8:  ldr	x9, [x9, #3960]
0x22a6df4dc:  ldr	x9, [x9]
0x22a6df4e0:  str	x9, [sp, #72]
0x22a6df4e4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4e8:  ldr	x9, [x9, #3944]
0x22a6df4ec:  ldr	x9, [x9]
0x22a6df4f0:  str	x9, [sp, #216]
0x22a6df4f4:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df4f8:  ldr	x9, [x9, #3936]
0x22a6df4fc:  ldr	x9, [x9]
0x22a6df500:  str	x9, [sp, #208]
0x22a6df504:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df508:  ldr	x9, [x9, #4032]
0x22a6df50c:  ldr	x9, [x9]
0x22a6df510:  str	x9, [sp, #64]
0x22a6df514:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df518:  ldr	x9, [x9, #4024]
0x22a6df51c:  ldr	x9, [x9]
0x22a6df520:  str	x9, [sp, #56]
0x22a6df524:  adrp	x9, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df528:  ldr	x9, [x9, #24]
0x22a6df52c:  ldr	x9, [x9]
0x22a6df530:  str	x9, [sp, #144]
0x22a6df534:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df538:  ldr	x9, [x9, #4088]
0x22a6df53c:  ldr	x9, [x9]
0x22a6df540:  str	x9, [sp, #136]
0x22a6df544:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df548:  ldr	x9, [x9, #3984]
0x22a6df54c:  ldr	x9, [x9]
0x22a6df550:  str	x9, [sp, #128]
0x22a6df554:  add	w9, w10, #15                    ; =15
0x22a6df558:  str	w9, [sp, #96]
0x22a6df55c:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df560:  ldr	x9, [x9, #3952]
0x22a6df564:  ldr	x9, [x9]
0x22a6df568:  str	x9, [sp, #48]
0x22a6df56c:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df570:  ldr	x9, [x9, #4056]
0x22a6df574:  ldr	x9, [x9]
0x22a6df578:  str	x9, [sp, #40]
0x22a6df57c:  adrp	x9, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df580:  ldr	x9, [x9, #4064]
0x22a6df584:  adrp	x10, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df588:  ldr	x10, [x10, #32]
0x22a6df58c:  adrp	x11, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df590:  ldr	x11, [x11, #4072]
0x22a6df594:  adrp	x12, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df598:  ldr	x12, [x12, #8]
0x22a6df59c:  adrp	x13, #1033932800 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6df5a0:  ldr	x13, [x13, #16]
0x22a6df5a4:  adrp	x14, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df5a8:  ldr	x14, [x14, #3704]
0x22a6df5ac:  adrp	x15, #1033928704 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6df5b0:  ldr	x15, [x15, #4016]
0x22a6df5b4:  ldr	x9, [x9]
0x22a6df5b8:  str	x9, [sp, #32]
0x22a6df5bc:  ldr	x9, [x10]
0x22a6df5c0:  str	x9, [sp, #288]
0x22a6df5c4:  ldr	x10, [x11]
0x22a6df5c8:  ldr	x9, [x12]
0x22a6df5cc:  stp	x9, x10, [sp, #272]
0x22a6df5d0:  ldr	x10, [x13]
0x22a6df5d4:  ldr	x9, [x14]
0x22a6df5d8:  stp	x9, x10, [sp, #256]
0x22a6df5dc:  ldr	x9, [x15]
0x22a6df5e0:  str	x9, [sp, #248]
0x22a6df5e4:  ldur	w9, [x29, #-220]
0x22a6df5e8:  lsl	w9, w9, #7
0x22a6df5ec:  str	w9, [sp, #92]
0x22a6df5f0:  sub	x24, x29, #112                  ; =112
0x22a6df5f4:  sub	x22, x29, #120                  ; =120
0x22a6df5f8:  sub	x28, x29, #128                  ; =128
0x22a6df5fc:  sub	x26, x29, #144                  ; =144
0x22a6df600:  sub	x21, x29, #152                  ; =152
0x22a6df604:  mov	w9, #1
0x22a6df608:  str	x25, [sp, #104]
0x22a6df60c:  stur	w9, [x29, #-196]
0x22a6df610:  tbz	w8, #0, #68 ; -> 0x22a6df654 _Filter8tapH_chroma_neon64+0x5d820
0x22a6df614:  ldp	w3, w8, [x29, #-204]
0x22a6df618:  asr	w8, w8, #1
0x22a6df61c:  stur	w8, [x29, #-200]
0x22a6df620:  stur	w8, [x29, #-140]
0x22a6df624:  sub	x2, x29, #136                   ; =136
0x22a6df628:  sub	x4, x29, #140                   ; =140
0x22a6df62c:  ldr	w8, [sp, #300]
0x22a6df630:  and	w7, w8, #0x1
0x22a6df634:  ldr	w0, [sp, #296]
0x22a6df638:  ldur	w1, [x29, #-220]
0x22a6df63c:  ldr	w5, [sp, #244]
0x22a6df640:  ldr	w6, [sp, #228]
0x22a6df644:  bl	#57528 ; -> 0x22a6ed6fc _Filter8tapH_chroma_neon64+0x6b8c8
0x22a6df648:  ldp	w9, w8, [x29, #-140]
0x22a6df64c:  stp	x8, x9, [x29, #-240]
0x22a6df650:  mul	w27, w9, w8
0x22a6df654:  mov	x0, #0
0x22a6df658:  mov	x1, #0
0x22a6df65c:  adrp	x2, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df660:  ldr	x2, [x2, #840]
0x22a6df664:  adrp	x3, #1033846784 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6df668:  ldr	x3, [x3, #856]
0x22a6df66c:  bl	#94351540 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6df670:  str	x0, [x24]
0x22a6df674:  cbz	x0, #2796 ; -> 0x22a6e0160 _Filter8tapH_chroma_neon64+0x5e32c
0x22a6df678:  mov	x20, x0
0x22a6df67c:  ldr	w24, [x21]
0x22a6df680:  stur	x26, [x29, #-216]
0x22a6df684:  cbz	w24, #2040 ; -> 0x22a6dfe7c _Filter8tapH_chroma_neon64+0x5e048
0x22a6df688:  cmp	w24, #3                         ; =3
0x22a6df68c:  b.eq	#840 ; -> 0x22a6df9d4 _Filter8tapH_chroma_neon64+0x5dba0
0x22a6df690:  cmp	w24, #1                         ; =1
0x22a6df694:  b.ne	#2040 ; -> 0x22a6dfe8c _Filter8tapH_chroma_neon64+0x5e058
0x22a6df698:  mov	w8, #16
0x22a6df69c:  stur	w8, [x29, #-192]
0x22a6df6a0:  sub	x2, x29, #192                   ; =192
0x22a6df6a4:  mov	x0, #0
0x22a6df6a8:  mov	w1, #3
0x22a6df6ac:  bl	#94360212 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df6b0:  cbz	x0, #32 ; -> 0x22a6df6d0 _Filter8tapH_chroma_neon64+0x5d89c
0x22a6df6b4:  mov	x26, x0
0x22a6df6b8:  mov	x0, x20
0x22a6df6bc:  ldr	x1, [sp, #192]
0x22a6df6c0:  mov	x2, x26
0x22a6df6c4:  bl	#94360108 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df6c8:  mov	x0, x26
0x22a6df6cc:  bl	#94333092 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df6d0:  mov	w8, #8
0x22a6df6d4:  stur	w8, [x29, #-192]
0x22a6df6d8:  sub	x2, x29, #192                   ; =192
0x22a6df6dc:  mov	x0, #0
0x22a6df6e0:  mov	w1, #3
0x22a6df6e4:  bl	#94360156 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df6e8:  cbz	x0, #32 ; -> 0x22a6df708 _Filter8tapH_chroma_neon64+0x5d8d4
0x22a6df6ec:  mov	x26, x0
0x22a6df6f0:  mov	x0, x20
0x22a6df6f4:  ldr	x1, [sp, #184]
0x22a6df6f8:  mov	x2, x26
0x22a6df6fc:  bl	#94360052 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df700:  mov	x0, x26
0x22a6df704:  bl	#94333036 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df708:  ldur	x8, [x29, #-232]
0x22a6df70c:  tst	w8, #0x7
0x22a6df710:  b.ne	#2640 ; -> 0x22a6e0160 _Filter8tapH_chroma_neon64+0x5e32c
0x22a6df714:  ldr	w8, [x28]
0x22a6df718:  str	w8, [sp, #200]
0x22a6df71c:  add	w8, w8, #15                     ; =15
0x22a6df720:  and	w8, w8, #0xfffffff0
0x22a6df724:  ldr	w9, [sp, #96]
0x22a6df728:  add	w8, w9, w8
0x22a6df72c:  asr	w27, w8, #4
0x22a6df730:  ldr	w21, [x22]
0x22a6df734:  stur	w27, [x29, #-192]
0x22a6df738:  sub	x2, x29, #192                   ; =192
0x22a6df73c:  mov	x0, #0
0x22a6df740:  mov	w1, #3
0x22a6df744:  bl	#94360060 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df748:  cbz	x0, #32 ; -> 0x22a6df768 _Filter8tapH_chroma_neon64+0x5d934
0x22a6df74c:  mov	x26, x0
0x22a6df750:  mov	x0, x20
0x22a6df754:  ldr	x1, [sp, #168]
0x22a6df758:  mov	x2, x26
0x22a6df75c:  bl	#94359956 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df760:  mov	x0, x26
0x22a6df764:  bl	#94332940 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df768:  add	w8, w21, #7                     ; =7
0x22a6df76c:  and	w8, w8, #0xfffffff8
0x22a6df770:  ldur	x9, [x29, #-232]
0x22a6df774:  add	w8, w9, w8
0x22a6df778:  add	w8, w8, #63                     ; =63
0x22a6df77c:  asr	w22, w8, #3
0x22a6df780:  and	w8, w22, #0xfffffff8
0x22a6df784:  str	w8, [sp, #204]
0x22a6df788:  stur	w8, [x29, #-192]
0x22a6df78c:  sub	x2, x29, #192                   ; =192
0x22a6df790:  mov	x0, #0
0x22a6df794:  mov	w1, #3
0x22a6df798:  bl	#94359976 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df79c:  cbz	x0, #32 ; -> 0x22a6df7bc _Filter8tapH_chroma_neon64+0x5d988
0x22a6df7a0:  mov	x26, x0
0x22a6df7a4:  mov	x0, x20
0x22a6df7a8:  ldr	x1, [sp, #160]
0x22a6df7ac:  mov	x2, x26
0x22a6df7b0:  bl	#94359872 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df7b4:  mov	x0, x26
0x22a6df7b8:  bl	#94332856 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df7bc:  mov	w8, #4
0x22a6df7c0:  stur	w8, [x29, #-192]
0x22a6df7c4:  sub	x2, x29, #192                   ; =192
0x22a6df7c8:  mov	x0, #0
0x22a6df7cc:  mov	w1, #3
0x22a6df7d0:  bl	#94359920 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df7d4:  cbz	x0, #32 ; -> 0x22a6df7f4 _Filter8tapH_chroma_neon64+0x5d9c0
0x22a6df7d8:  mov	x26, x0
0x22a6df7dc:  mov	x0, x20
0x22a6df7e0:  ldr	x1, [sp, #176]
0x22a6df7e4:  mov	x2, x26
0x22a6df7e8:  bl	#94359816 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df7ec:  mov	x0, x26
0x22a6df7f0:  bl	#94332800 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df7f4:  lsl	w8, w27, #5
0x22a6df7f8:  add	w8, w8, #127                    ; =127
0x22a6df7fc:  and	w28, w8, #0xffffff80
0x22a6df800:  stur	w28, [x29, #-192]
0x22a6df804:  sub	x2, x29, #192                   ; =192
0x22a6df808:  mov	x0, #0
0x22a6df80c:  mov	w1, #3
0x22a6df810:  bl	#94359856 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df814:  cbz	x0, #32 ; -> 0x22a6df834 _Filter8tapH_chroma_neon64+0x5da00
0x22a6df818:  mov	x26, x0
0x22a6df81c:  mov	x0, x20
0x22a6df820:  ldr	x1, [sp, #48]
0x22a6df824:  mov	x2, x26
0x22a6df828:  bl	#94359752 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df82c:  mov	x0, x26
0x22a6df830:  bl	#94332736 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df834:  mov	w8, #1
0x22a6df838:  stur	w8, [x29, #-192]
0x22a6df83c:  sub	x2, x29, #192                   ; =192
0x22a6df840:  mov	x0, #0
0x22a6df844:  mov	w1, #3
0x22a6df848:  bl	#94359800 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df84c:  cbz	x0, #32 ; -> 0x22a6df86c _Filter8tapH_chroma_neon64+0x5da38
0x22a6df850:  mov	x26, x0
0x22a6df854:  mov	x0, x20
0x22a6df858:  ldr	x1, [sp, #40]
0x22a6df85c:  mov	x2, x26
0x22a6df860:  bl	#94359696 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df864:  mov	x0, x26
0x22a6df868:  bl	#94332680 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df86c:  mov	w8, #3
0x22a6df870:  stur	w8, [x29, #-192]
0x22a6df874:  sub	x2, x29, #192                   ; =192
0x22a6df878:  mov	x0, #0
0x22a6df87c:  mov	w1, #3
0x22a6df880:  bl	#94359744 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df884:  cbz	x0, #32 ; -> 0x22a6df8a4 _Filter8tapH_chroma_neon64+0x5da70
0x22a6df888:  mov	x26, x0
0x22a6df88c:  mov	x0, x20
0x22a6df890:  ldr	x1, [sp, #32]
0x22a6df894:  mov	x2, x26
0x22a6df898:  bl	#94359640 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df89c:  mov	x0, x26
0x22a6df8a0:  bl	#94332624 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df8a4:  stur	w19, [x29, #-192]
0x22a6df8a8:  sub	x2, x29, #192                   ; =192
0x22a6df8ac:  mov	x0, #0
0x22a6df8b0:  mov	w1, #3
0x22a6df8b4:  bl	#94359692 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df8b8:  cbz	x0, #32 ; -> 0x22a6df8d8 _Filter8tapH_chroma_neon64+0x5daa4
0x22a6df8bc:  mov	x26, x0
0x22a6df8c0:  mov	x0, x20
0x22a6df8c4:  ldr	x1, [sp, #128]
0x22a6df8c8:  mov	x2, x26
0x22a6df8cc:  bl	#94359588 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df8d0:  mov	x0, x26
0x22a6df8d4:  bl	#94332572 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df8d8:  stur	w21, [x29, #-192]
0x22a6df8dc:  sub	x2, x29, #192                   ; =192
0x22a6df8e0:  mov	x0, #0
0x22a6df8e4:  mov	w1, #3
0x22a6df8e8:  bl	#94359640 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df8ec:  cbz	x0, #32 ; -> 0x22a6df90c _Filter8tapH_chroma_neon64+0x5dad8
0x22a6df8f0:  mov	x26, x0
0x22a6df8f4:  mov	x0, x20
0x22a6df8f8:  ldr	x1, [sp, #144]
0x22a6df8fc:  mov	x2, x26
0x22a6df900:  bl	#94359536 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df904:  mov	x0, x26
0x22a6df908:  bl	#94332520 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df90c:  ldr	w8, [sp, #200]
0x22a6df910:  stur	w8, [x29, #-192]
0x22a6df914:  sub	x2, x29, #192                   ; =192
0x22a6df918:  mov	x0, #0
0x22a6df91c:  mov	w1, #3
0x22a6df920:  bl	#94359584 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df924:  cbz	x0, #32 ; -> 0x22a6df944 _Filter8tapH_chroma_neon64+0x5db10
0x22a6df928:  mov	x26, x0
0x22a6df92c:  mov	x0, x20
0x22a6df930:  ldr	x1, [sp, #136]
0x22a6df934:  mov	x2, x26
0x22a6df938:  bl	#94359480 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df93c:  mov	x0, x26
0x22a6df940:  bl	#94332464 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df944:  orr	w8, w22, #0x7
0x22a6df948:  add	w9, w8, #7                      ; =7
0x22a6df94c:  cmp	w8, #0                          ; =0
0x22a6df950:  csel	w8, w9, w8, lt
0x22a6df954:  asr	w8, w8, #3
0x22a6df958:  mov	w9, #511
0x22a6df95c:  madd	w8, w8, w28, w9
0x22a6df960:  and	w8, w8, #0xfffffe00
0x22a6df964:  ldr	x9, [sp, #232]
0x22a6df968:  ldr	w9, [x9, x23, lsl #2]
0x22a6df96c:  cmp	w8, w9
0x22a6df970:  csel	w21, w8, w9, gt
0x22a6df974:  add	w8, w21, w19
0x22a6df978:  stur	w8, [x29, #-192]
0x22a6df97c:  sub	x2, x29, #192                   ; =192
0x22a6df980:  mov	x0, #0
0x22a6df984:  mov	w1, #3
0x22a6df988:  bl	#94359480 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6df98c:  cbz	x0, #32 ; -> 0x22a6df9ac _Filter8tapH_chroma_neon64+0x5db78
0x22a6df990:  mov	x26, x0
0x22a6df994:  mov	x0, x20
0x22a6df998:  ldr	x1, [sp, #152]
0x22a6df99c:  mov	x2, x26
0x22a6df9a0:  bl	#94359376 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6df9a4:  mov	x0, x26
0x22a6df9a8:  bl	#94332360 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6df9ac:  ldr	w8, [sp, #92]
0x22a6df9b0:  mul	w8, w8, w27
0x22a6df9b4:  ldr	w9, [sp, #204]
0x22a6df9b8:  mul	w8, w8, w9
0x22a6df9bc:  ldur	x9, [x29, #-256]
0x22a6df9c0:  ldr	w9, [x9, x23, lsl #2]
0x22a6df9c4:  cmp	w8, w9
0x22a6df9c8:  csel	w8, w8, w9, gt
0x22a6df9cc:  add	w27, w8, w21
0x22a6df9d0:  b	#1212 ; -> 0x22a6dfe8c _Filter8tapH_chroma_neon64+0x5e058
0x22a6df9d4:  ldur	w8, [x29, #-196]
0x22a6df9d8:  tst	w8, #0x1
0x22a6df9dc:  mov	w8, #-16
0x22a6df9e0:  mov	w9, #-32
0x22a6df9e4:  csel	w26, w9, w8, ne
0x22a6df9e8:  mov	w8, #16
0x22a6df9ec:  mov	w9, #32
0x22a6df9f0:  csel	w27, w9, w8, ne
0x22a6df9f4:  ldur	x8, [x29, #-232]
0x22a6df9f8:  add	w8, w27, w8
0x22a6df9fc:  mov	w10, #4
0x22a6dfa00:  cinc	w21, w10, ne
0x22a6dfa04:  mov	w10, #8
0x22a6dfa08:  mov	w11, #10
0x22a6dfa0c:  csel	w11, w11, w10, ne
0x22a6dfa10:  str	w11, [sp, #300]
0x22a6dfa14:  ldr	w11, [x22]
0x22a6dfa18:  stur	w11, [x29, #-244]
0x22a6dfa1c:  add	w8, w8, w11
0x22a6dfa20:  csel	x9, x9, x10, ne
0x22a6dfa24:  sub	w8, w8, #1                      ; =1
0x22a6dfa28:  and	w8, w8, w26
0x22a6dfa2c:  stur	w8, [x29, #-232]
0x22a6dfa30:  stur	w8, [x29, #-140]
0x22a6dfa34:  stur	x9, [x29, #-192]
0x22a6dfa38:  sub	x2, x29, #192                   ; =192
0x22a6dfa3c:  mov	x0, #0
0x22a6dfa40:  mov	w1, #4
0x22a6dfa44:  bl	#94359292 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfa48:  cbz	x0, #32 ; -> 0x22a6dfa68 _Filter8tapH_chroma_neon64+0x5dc34
0x22a6dfa4c:  mov	x22, x0
0x22a6dfa50:  mov	x0, x20
0x22a6dfa54:  ldr	x1, [sp, #176]
0x22a6dfa58:  mov	x2, x22
0x22a6dfa5c:  bl	#94359188 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfa60:  mov	x0, x22
0x22a6dfa64:  bl	#94332172 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfa68:  stur	x27, [x29, #-192]
0x22a6dfa6c:  sub	x2, x29, #192                   ; =192
0x22a6dfa70:  mov	x0, #0
0x22a6dfa74:  mov	w1, #4
0x22a6dfa78:  bl	#94359240 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfa7c:  cbz	x0, #32 ; -> 0x22a6dfa9c _Filter8tapH_chroma_neon64+0x5dc68
0x22a6dfa80:  mov	x22, x0
0x22a6dfa84:  mov	x0, x20
0x22a6dfa88:  ldr	x1, [sp, #192]
0x22a6dfa8c:  mov	x2, x22
0x22a6dfa90:  bl	#94359136 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfa94:  mov	x0, x22
0x22a6dfa98:  bl	#94332120 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfa9c:  stur	x27, [x29, #-192]
0x22a6dfaa0:  sub	x2, x29, #192                   ; =192
0x22a6dfaa4:  mov	x0, #0
0x22a6dfaa8:  mov	w1, #4
0x22a6dfaac:  bl	#94359188 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfab0:  cbz	x0, #32 ; -> 0x22a6dfad0 _Filter8tapH_chroma_neon64+0x5dc9c
0x22a6dfab4:  mov	x22, x0
0x22a6dfab8:  mov	x0, x20
0x22a6dfabc:  ldr	x1, [sp, #184]
0x22a6dfac0:  mov	x2, x22
0x22a6dfac4:  bl	#94359084 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfac8:  mov	x0, x22
0x22a6dfacc:  bl	#94332068 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfad0:  ldr	w8, [sp, #100]
0x22a6dfad4:  add	w8, w27, w8
0x22a6dfad8:  and	w26, w8, w26
0x22a6dfadc:  lsr	w8, w26, w21
0x22a6dfae0:  stur	x8, [x29, #-192]
0x22a6dfae4:  sub	x2, x29, #192                   ; =192
0x22a6dfae8:  mov	x0, #0
0x22a6dfaec:  mov	w1, #4
0x22a6dfaf0:  bl	#94359120 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfaf4:  cbz	x0, #32 ; -> 0x22a6dfb14 _Filter8tapH_chroma_neon64+0x5dce0
0x22a6dfaf8:  mov	x22, x0
0x22a6dfafc:  mov	x0, x20
0x22a6dfb00:  ldr	x1, [sp, #168]
0x22a6dfb04:  mov	x2, x22
0x22a6dfb08:  bl	#94359016 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfb0c:  mov	x0, x22
0x22a6dfb10:  bl	#94332000 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfb14:  ldur	w8, [x29, #-232]
0x22a6dfb18:  lsr	w8, w8, w21
0x22a6dfb1c:  stur	x8, [x29, #-192]
0x22a6dfb20:  sub	x2, x29, #192                   ; =192
0x22a6dfb24:  mov	x0, #0
0x22a6dfb28:  mov	w1, #4
0x22a6dfb2c:  bl	#94359060 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfb30:  cbz	x0, #32 ; -> 0x22a6dfb50 _Filter8tapH_chroma_neon64+0x5dd1c
0x22a6dfb34:  mov	x22, x0
0x22a6dfb38:  mov	x0, x20
0x22a6dfb3c:  ldr	x1, [sp, #160]
0x22a6dfb40:  mov	x2, x22
0x22a6dfb44:  bl	#94358956 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfb48:  mov	x0, x22
0x22a6dfb4c:  bl	#94331940 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfb50:  stur	w19, [x29, #-192]
0x22a6dfb54:  sub	x2, x29, #192                   ; =192
0x22a6dfb58:  mov	x0, #0
0x22a6dfb5c:  mov	w1, #3
0x22a6dfb60:  bl	#94359008 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfb64:  cbz	x0, #32 ; -> 0x22a6dfb84 _Filter8tapH_chroma_neon64+0x5dd50
0x22a6dfb68:  mov	x22, x0
0x22a6dfb6c:  mov	x0, x20
0x22a6dfb70:  ldr	x1, [sp, #152]
0x22a6dfb74:  mov	x2, x22
0x22a6dfb78:  bl	#94358904 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfb7c:  mov	x0, x22
0x22a6dfb80:  bl	#94331888 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfb84:  ldur	w8, [x29, #-220]
0x22a6dfb88:  ldr	w9, [sp, #300]
0x22a6dfb8c:  lsl	w25, w8, w9
0x22a6dfb90:  stur	x25, [x29, #-192]
0x22a6dfb94:  sub	x2, x29, #192                   ; =192
0x22a6dfb98:  mov	x0, #0
0x22a6dfb9c:  mov	w1, #4
0x22a6dfba0:  bl	#94358944 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfba4:  cbz	x0, #32 ; -> 0x22a6dfbc4 _Filter8tapH_chroma_neon64+0x5dd90
0x22a6dfba8:  mov	x22, x0
0x22a6dfbac:  mov	x0, x20
0x22a6dfbb0:  ldr	x1, [sp, #80]
0x22a6dfbb4:  mov	x2, x22
0x22a6dfbb8:  bl	#94358840 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfbbc:  mov	x0, x22
0x22a6dfbc0:  bl	#94331824 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfbc4:  lsl	w8, w26, w21
0x22a6dfbc8:  ldur	w9, [x29, #-220]
0x22a6dfbcc:  mul	w26, w8, w9
0x22a6dfbd0:  stur	x26, [x29, #-192]
0x22a6dfbd4:  sub	x2, x29, #192                   ; =192
0x22a6dfbd8:  mov	x0, #0
0x22a6dfbdc:  mov	w1, #4
0x22a6dfbe0:  bl	#94358880 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfbe4:  cbz	x0, #32 ; -> 0x22a6dfc04 _Filter8tapH_chroma_neon64+0x5ddd0
0x22a6dfbe8:  mov	x22, x0
0x22a6dfbec:  mov	x0, x20
0x22a6dfbf0:  ldr	x1, [sp, #72]
0x22a6dfbf4:  mov	x2, x22
0x22a6dfbf8:  bl	#94358776 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfbfc:  mov	x0, x22
0x22a6dfc00:  bl	#94331760 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfc04:  stur	x26, [x29, #-192]
0x22a6dfc08:  sub	x2, x29, #192                   ; =192
0x22a6dfc0c:  mov	x0, #0
0x22a6dfc10:  mov	w1, #4
0x22a6dfc14:  bl	#94358828 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfc18:  cbz	x0, #32 ; -> 0x22a6dfc38 _Filter8tapH_chroma_neon64+0x5de04
0x22a6dfc1c:  mov	x22, x0
0x22a6dfc20:  mov	x0, x20
0x22a6dfc24:  ldr	x1, [sp, #216]
0x22a6dfc28:  mov	x2, x22
0x22a6dfc2c:  bl	#94358724 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfc30:  mov	x0, x22
0x22a6dfc34:  bl	#94331708 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfc38:  stur	x25, [x29, #-192]
0x22a6dfc3c:  sub	x2, x29, #192                   ; =192
0x22a6dfc40:  mov	x0, #0
0x22a6dfc44:  mov	w1, #4
0x22a6dfc48:  bl	#94358776 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfc4c:  cbz	x0, #32 ; -> 0x22a6dfc6c _Filter8tapH_chroma_neon64+0x5de38
0x22a6dfc50:  mov	x22, x0
0x22a6dfc54:  mov	x0, x20
0x22a6dfc58:  ldr	x1, [sp, #208]
0x22a6dfc5c:  mov	x2, x22
0x22a6dfc60:  bl	#94358672 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfc64:  mov	x0, x22
0x22a6dfc68:  bl	#94331656 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfc6c:  stur	x27, [x29, #-192]
0x22a6dfc70:  sub	x2, x29, #192                   ; =192
0x22a6dfc74:  mov	x0, #0
0x22a6dfc78:  mov	w1, #4
0x22a6dfc7c:  bl	#94358724 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfc80:  cbz	x0, #32 ; -> 0x22a6dfca0 _Filter8tapH_chroma_neon64+0x5de6c
0x22a6dfc84:  mov	x22, x0
0x22a6dfc88:  mov	x0, x20
0x22a6dfc8c:  ldr	x1, [sp, #64]
0x22a6dfc90:  mov	x2, x22
0x22a6dfc94:  bl	#94358620 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfc98:  mov	x0, x22
0x22a6dfc9c:  bl	#94331604 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfca0:  stur	x27, [x29, #-192]
0x22a6dfca4:  sub	x2, x29, #192                   ; =192
0x22a6dfca8:  mov	x0, #0
0x22a6dfcac:  mov	w1, #4
0x22a6dfcb0:  bl	#94358672 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfcb4:  cbz	x0, #32 ; -> 0x22a6dfcd4 _Filter8tapH_chroma_neon64+0x5dea0
0x22a6dfcb8:  mov	x22, x0
0x22a6dfcbc:  mov	x0, x20
0x22a6dfcc0:  ldr	x1, [sp, #56]
0x22a6dfcc4:  mov	x2, x22
0x22a6dfcc8:  bl	#94358568 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfccc:  mov	x0, x22
0x22a6dfcd0:  bl	#94331552 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfcd4:  ldur	w8, [x29, #-244]
0x22a6dfcd8:  stur	w8, [x29, #-192]
0x22a6dfcdc:  sub	x2, x29, #192                   ; =192
0x22a6dfce0:  mov	x0, #0
0x22a6dfce4:  mov	w1, #3
0x22a6dfce8:  bl	#94358616 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfcec:  cbz	x0, #32 ; -> 0x22a6dfd0c _Filter8tapH_chroma_neon64+0x5ded8
0x22a6dfcf0:  mov	x22, x0
0x22a6dfcf4:  mov	x0, x20
0x22a6dfcf8:  ldr	x1, [sp, #144]
0x22a6dfcfc:  mov	x2, x22
0x22a6dfd00:  bl	#94358512 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfd04:  mov	x0, x22
0x22a6dfd08:  bl	#94331496 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfd0c:  str	x26, [sp, #112]
0x22a6dfd10:  ldr	w8, [x28]
0x22a6dfd14:  stur	w8, [x29, #-192]
0x22a6dfd18:  sub	x2, x29, #192                   ; =192
0x22a6dfd1c:  mov	x0, #0
0x22a6dfd20:  mov	w1, #3
0x22a6dfd24:  bl	#94358556 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfd28:  cbz	x0, #32 ; -> 0x22a6dfd48 _Filter8tapH_chroma_neon64+0x5df14
0x22a6dfd2c:  mov	x22, x0
0x22a6dfd30:  mov	x0, x20
0x22a6dfd34:  ldr	x1, [sp, #136]
0x22a6dfd38:  mov	x2, x22
0x22a6dfd3c:  bl	#94358452 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfd40:  mov	x0, x22
0x22a6dfd44:  bl	#94331436 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfd48:  ldur	x27, [x29, #-240]
0x22a6dfd4c:  ldur	w8, [x29, #-232]
0x22a6dfd50:  mul	w8, w27, w8
0x22a6dfd54:  sxtw	x8, w8
0x22a6dfd58:  add	x8, x8, #127                    ; =127
0x22a6dfd5c:  and	x8, x8, #0xffffffffffffff80
0x22a6dfd60:  ldur	x9, [x29, #-256]
0x22a6dfd64:  ldrsw	x9, [x9, x23, lsl #2]
0x22a6dfd68:  cmp	x8, x9
0x22a6dfd6c:  csel	x25, x8, x9, hi
0x22a6dfd70:  ldp	w10, w8, [x29, #-200]
0x22a6dfd74:  tst	w8, #0x1
0x22a6dfd78:  mov	w8, #15
0x22a6dfd7c:  mov	w9, #31
0x22a6dfd80:  csel	w8, w9, w8, ne
0x22a6dfd84:  ldur	w9, [x29, #-204]
0x22a6dfd88:  add	w9, w8, w9
0x22a6dfd8c:  lsr	w9, w9, w21
0x22a6dfd90:  add	w8, w10, w8
0x22a6dfd94:  lsr	w21, w8, w21
0x22a6dfd98:  ucvtf	s0, w9
0x22a6dfd9c:  mov	w8, #3
0x22a6dfda0:  mov	w9, #5
0x22a6dfda4:  csel	w22, w9, w8, ne
0x22a6dfda8:  bl	#94380168 ; -> 0x2300e1e30 _log2f_stub
0x22a6dfdac:  fcvtpu	w26, s0
0x22a6dfdb0:  ucvtf	s0, w21
0x22a6dfdb4:  bl	#94380156 ; -> 0x2300e1e30 _log2f_stub
0x22a6dfdb8:  fcvtpu	w8, s0
0x22a6dfdbc:  mov	w9, #1
0x22a6dfdc0:  lsl	w9, w9, w26
0x22a6dfdc4:  lsl	w8, w9, w8
0x22a6dfdc8:  lsl	w8, w8, w22
0x22a6dfdcc:  add	x8, x8, #127                    ; =127
0x22a6dfdd0:  and	x8, x8, #0x1ffffff80
0x22a6dfdd4:  sxtw	x9, w27
0x22a6dfdd8:  add	x8, x8, w27, sxtw
0x22a6dfddc:  add	x8, x8, x25
0x22a6dfde0:  sub	x8, x8, #1                      ; =1
0x22a6dfde4:  udiv	x8, x8, x9
0x22a6dfde8:  stur	x8, [x29, #-232]
0x22a6dfdec:  stur	w8, [x29, #-140]
0x22a6dfdf0:  add	w8, w19, w25
0x22a6dfdf4:  stur	w8, [x29, #-192]
0x22a6dfdf8:  sub	x2, x29, #192                   ; =192
0x22a6dfdfc:  mov	x0, #0
0x22a6dfe00:  mov	w1, #3
0x22a6dfe04:  bl	#94358332 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfe08:  cbz	x0, #32 ; -> 0x22a6dfe28 _Filter8tapH_chroma_neon64+0x5dff4
0x22a6dfe0c:  mov	x22, x0
0x22a6dfe10:  mov	x0, x20
0x22a6dfe14:  ldr	x1, [sp, #128]
0x22a6dfe18:  mov	x2, x22
0x22a6dfe1c:  bl	#94358228 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfe20:  mov	x0, x22
0x22a6dfe24:  bl	#94331212 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfe28:  ldp	x8, x10, [x29, #-240]
0x22a6dfe2c:  mov	w9, #127
0x22a6dfe30:  madd	w8, w8, w10, w9
0x22a6dfe34:  and	w8, w8, #0xffffff80
0x22a6dfe38:  ldur	x9, [x29, #-256]
0x22a6dfe3c:  ldr	w9, [x9, x23, lsl #2]
0x22a6dfe40:  ldr	x10, [sp, #232]
0x22a6dfe44:  ldr	w10, [x10, x23, lsl #2]
0x22a6dfe48:  add	w9, w10, w9
0x22a6dfe4c:  cmp	w8, w9
0x22a6dfe50:  csel	w27, w8, w9, gt
0x22a6dfe54:  ldr	x9, [sp, #120]
0x22a6dfe58:  cbz	x9, #12 ; -> 0x22a6dfe64 _Filter8tapH_chroma_neon64+0x5e030
0x22a6dfe5c:  sub	w8, w27, w25
0x22a6dfe60:  str	w8, [x9, x23, lsl #2]
0x22a6dfe64:  mov	w8, #1
0x22a6dfe68:  stur	w8, [x29, #-244]
0x22a6dfe6c:  ldur	w8, [x29, #-196]
0x22a6dfe70:  str	w8, [sp, #300]
0x22a6dfe74:  ldr	x25, [sp, #104]
0x22a6dfe78:  b	#20 ; -> 0x22a6dfe8c _Filter8tapH_chroma_neon64+0x5e058
0x22a6dfe7c:  ldur	x8, [x29, #-256]
0x22a6dfe80:  ldr	w8, [x8, x23, lsl #2]
0x22a6dfe84:  cmp	w27, w8
0x22a6dfe88:  csel	w27, w27, w8, gt
0x22a6dfe8c:  ldur	w8, [x29, #-204]
0x22a6dfe90:  stur	w8, [x29, #-192]
0x22a6dfe94:  sub	x2, x29, #192                   ; =192
0x22a6dfe98:  mov	x0, #0
0x22a6dfe9c:  mov	w1, #3
0x22a6dfea0:  bl	#94358176 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfea4:  cbz	x0, #32 ; -> 0x22a6dfec4 _Filter8tapH_chroma_neon64+0x5e090
0x22a6dfea8:  mov	x26, x0
0x22a6dfeac:  mov	x0, x20
0x22a6dfeb0:  ldr	x1, [sp, #288]
0x22a6dfeb4:  mov	x2, x26
0x22a6dfeb8:  bl	#94358072 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfebc:  mov	x0, x26
0x22a6dfec0:  bl	#94331056 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfec4:  ldur	w8, [x29, #-200]
0x22a6dfec8:  stur	w8, [x29, #-192]
0x22a6dfecc:  sub	x2, x29, #192                   ; =192
0x22a6dfed0:  mov	x0, #0
0x22a6dfed4:  mov	w1, #3
0x22a6dfed8:  bl	#94358120 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfedc:  cbz	x0, #32 ; -> 0x22a6dfefc _Filter8tapH_chroma_neon64+0x5e0c8
0x22a6dfee0:  mov	x26, x0
0x22a6dfee4:  mov	x0, x20
0x22a6dfee8:  ldr	x1, [sp, #280]
0x22a6dfeec:  mov	x2, x26
0x22a6dfef0:  bl	#94358016 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dfef4:  mov	x0, x26
0x22a6dfef8:  bl	#94331000 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dfefc:  stur	w19, [x29, #-192]
0x22a6dff00:  sub	x2, x29, #192                   ; =192
0x22a6dff04:  mov	x0, #0
0x22a6dff08:  mov	w1, #3
0x22a6dff0c:  bl	#94358068 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dff10:  cbz	x0, #32 ; -> 0x22a6dff30 _Filter8tapH_chroma_neon64+0x5e0fc
0x22a6dff14:  mov	x26, x0
0x22a6dff18:  mov	x0, x20
0x22a6dff1c:  ldr	x1, [sp, #272]
0x22a6dff20:  mov	x2, x26
0x22a6dff24:  bl	#94357964 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dff28:  mov	x0, x26
0x22a6dff2c:  bl	#94330948 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dff30:  ldur	w8, [x29, #-244]
0x22a6dff34:  tbnz	w8, #0, #116 ; -> 0x22a6dffa8 _Filter8tapH_chroma_neon64+0x5e174
0x22a6dff38:  ldur	x8, [x29, #-240]
0x22a6dff3c:  stur	w8, [x29, #-192]
0x22a6dff40:  sub	x2, x29, #192                   ; =192
0x22a6dff44:  mov	x0, #0
0x22a6dff48:  mov	w1, #3
0x22a6dff4c:  bl	#94358004 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dff50:  cbz	x0, #32 ; -> 0x22a6dff70 _Filter8tapH_chroma_neon64+0x5e13c
0x22a6dff54:  mov	x26, x0
0x22a6dff58:  mov	x0, x20
0x22a6dff5c:  ldr	x1, [sp, #216]
0x22a6dff60:  mov	x2, x26
0x22a6dff64:  bl	#94357900 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dff68:  mov	x0, x26
0x22a6dff6c:  bl	#94330884 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dff70:  ldur	w8, [x29, #-220]
0x22a6dff74:  stur	w8, [x29, #-192]
0x22a6dff78:  sub	x2, x29, #192                   ; =192
0x22a6dff7c:  mov	x0, #0
0x22a6dff80:  mov	w1, #3
0x22a6dff84:  bl	#94357948 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dff88:  cbz	x0, #32 ; -> 0x22a6dffa8 _Filter8tapH_chroma_neon64+0x5e174
0x22a6dff8c:  mov	x26, x0
0x22a6dff90:  mov	x0, x20
0x22a6dff94:  ldr	x1, [sp, #208]
0x22a6dff98:  mov	x2, x26
0x22a6dff9c:  bl	#94357844 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dffa0:  mov	x0, x26
0x22a6dffa4:  bl	#94330828 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dffa8:  stur	w27, [x29, #-192]
0x22a6dffac:  sub	x2, x29, #192                   ; =192
0x22a6dffb0:  mov	x0, #0
0x22a6dffb4:  mov	w1, #3
0x22a6dffb8:  bl	#94357896 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dffbc:  cbz	x0, #32 ; -> 0x22a6dffdc _Filter8tapH_chroma_neon64+0x5e1a8
0x22a6dffc0:  mov	x26, x0
0x22a6dffc4:  mov	x0, x20
0x22a6dffc8:  ldr	x1, [sp, #264]
0x22a6dffcc:  mov	x2, x26
0x22a6dffd0:  bl	#94357792 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dffd4:  mov	x0, x26
0x22a6dffd8:  bl	#94330776 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dffdc:  ldur	x8, [x29, #-216]
0x22a6dffe0:  ldr	w8, [x8]
0x22a6dffe4:  stur	w8, [x29, #-192]
0x22a6dffe8:  sub	x2, x29, #192                   ; =192
0x22a6dffec:  mov	x0, #0
0x22a6dfff0:  mov	w1, #3
0x22a6dfff4:  bl	#94357836 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dfff8:  cbz	x0, #32 ; -> 0x22a6e0018 _Filter8tapH_chroma_neon64+0x5e1e4
0x22a6dfffc:  mov	x26, x0
0x22a6e0000:  mov	x0, x20
0x22a6e0004:  ldr	x1, [sp, #256]
0x22a6e0008:  mov	x2, x26
0x22a6e000c:  bl	#94357732 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e0010:  mov	x0, x26
0x22a6e0014:  bl	#94330716 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e0018:  stur	w24, [x29, #-192]
0x22a6e001c:  sub	x2, x29, #192                   ; =192
0x22a6e0020:  mov	x0, #0
0x22a6e0024:  mov	w1, #3
0x22a6e0028:  bl	#94357784 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6e002c:  cbz	x0, #32 ; -> 0x22a6e004c _Filter8tapH_chroma_neon64+0x5e218
0x22a6e0030:  mov	x26, x0
0x22a6e0034:  mov	x0, x20
0x22a6e0038:  ldr	x1, [sp, #248]
0x22a6e003c:  mov	x2, x26
0x22a6e0040:  bl	#94357680 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e0044:  mov	x0, x26
0x22a6e0048:  bl	#94330664 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e004c:  mov	w9, #0
0x22a6e0050:  add	w19, w27, w19
0x22a6e0054:  sub	x22, x29, #124                  ; =124
0x22a6e0058:  sub	x28, x29, #132                  ; =132
0x22a6e005c:  sub	x26, x29, #148                  ; =148
0x22a6e0060:  sub	x21, x29, #156                  ; =156
0x22a6e0064:  mov	w8, #1
0x22a6e0068:  mov	x24, x25
0x22a6e006c:  mov	w23, #1
0x22a6e0070:  mov	x27, x19
0x22a6e0074:  ldur	w10, [x29, #-196]
0x22a6e0078:  tbnz	w10, #0, #-2668 ; -> 0x22a6df60c _Filter8tapH_chroma_neon64+0x5d7d8
0x22a6e007c:  ldr	x22, [sp, #24]
0x22a6e0080:  ldur	w8, [x29, #-244]
0x22a6e0084:  tbz	w8, #0, #64 ; -> 0x22a6e00c4 _Filter8tapH_chroma_neon64+0x5e290
0x22a6e0088:  ldr	x8, [sp, #112]
0x22a6e008c:  mov	w8, w8
0x22a6e0090:  stur	x8, [x29, #-192]
0x22a6e0094:  sub	x2, x29, #192                   ; =192
0x22a6e0098:  mov	x0, #0
0x22a6e009c:  mov	w1, #4
0x22a6e00a0:  bl	#94357664 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6e00a4:  cbz	x0, #32 ; -> 0x22a6e00c4 _Filter8tapH_chroma_neon64+0x5e290
0x22a6e00a8:  mov	x20, x0
0x22a6e00ac:  mov	x0, x22
0x22a6e00b0:  ldr	x1, [sp, #8]
0x22a6e00b4:  mov	x2, x20
0x22a6e00b8:  bl	#94357560 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e00bc:  mov	x0, x20
0x22a6e00c0:  bl	#94330544 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e00c4:  adrp	x3, #1033842688 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6e00c8:  ldr	x3, [x3, #824]
0x22a6e00cc:  sub	x1, x29, #112                   ; =112
0x22a6e00d0:  mov	x0, #0
0x22a6e00d4:  mov	w2, #2
0x22a6e00d8:  bl	#94356936 ; -> 0x2300dc6a0 _CFArrayCreate_stub
0x22a6e00dc:  cbz	x0, #144 ; -> 0x22a6e016c _Filter8tapH_chroma_neon64+0x5e338
0x22a6e00e0:  mov	x21, x0
0x22a6e00e4:  adrp	x8, #1033928704 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6e00e8:  ldr	x8, [x8]
0x22a6e00ec:  ldr	x1, [x8]
0x22a6e00f0:  mov	x0, x22
0x22a6e00f4:  mov	x2, x21
0x22a6e00f8:  bl	#94357496 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e00fc:  stur	w19, [x29, #-192]
0x22a6e0100:  sub	x2, x29, #192                   ; =192
0x22a6e0104:  mov	x0, #0
0x22a6e0108:  mov	w1, #3
0x22a6e010c:  bl	#94357556 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6e0110:  cbz	x0, #40 ; -> 0x22a6e0138 _Filter8tapH_chroma_neon64+0x5e304
0x22a6e0114:  mov	x20, x0
0x22a6e0118:  adrp	x8, #1033924608 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6e011c:  ldr	x8, [x8, #3712]
0x22a6e0120:  ldr	x1, [x8]
0x22a6e0124:  mov	x0, x22
0x22a6e0128:  mov	x2, x20
0x22a6e012c:  bl	#94357444 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e0130:  mov	x0, x20
0x22a6e0134:  bl	#94330428 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e0138:  adrp	x8, #1033924608 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6e013c:  ldr	x8, [x8, #3880]
0x22a6e0140:  ldr	x1, [x8]
0x22a6e0144:  mov	x0, x22
0x22a6e0148:  ldr	x2, [sp, #16]
0x22a6e014c:  bl	#94357412 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6e0150:  mov	x0, x21
0x22a6e0154:  bl	#94330396 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e0158:  mov	w19, #1
0x22a6e015c:  b	#252 ; -> 0x22a6e0258 _Filter8tapH_chroma_neon64+0x5e424
0x22a6e0160:  mov	w19, #0
0x22a6e0164:  ldr	x22, [sp, #24]
0x22a6e0168:  b	#240 ; -> 0x22a6e0258 _Filter8tapH_chroma_neon64+0x5e424
0x22a6e016c:  mov	w19, #0
0x22a6e0170:  b	#232 ; -> 0x22a6e0258 _Filter8tapH_chroma_neon64+0x5e424
0x22a6e0174:  mov	w8, #12344
0x22a6e0178:  movk	w8, #9804, lsl #16
0x22a6e017c:  cbz	w21, #-4716 ; -> 0x22a6def10 _Filter8tapH_chroma_neon64+0x5d0dc
0x22a6e0180:  b	#-4060 ; -> 0x22a6df1a4 _Filter8tapH_chroma_neon64+0x5d370
0x22a6e0184:  adrp	x0, #1034768384 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6e0188:  ldr	x0, [x0, #2720]
0x22a6e018c:  mov	w1, #16
0x22a6e0190:  bl	#94269024 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6e0194:  cbz	w0, #188 ; -> 0x22a6e0250 _Filter8tapH_chroma_neon64+0x5e41c
0x22a6e0198:  ubfx	w8, w19, #24, #7
0x22a6e019c:  orr	w9, w8, #0x20
0x22a6e01a0:  cmp	w8, #127                        ; =127
0x22a6e01a4:  mov	w10, #126
0x22a6e01a8:  csel	w8, w10, w8, eq
0x22a6e01ac:  mov	w11, #96
0x22a6e01b0:  tst	w11, w19, lsr #24
0x22a6e01b4:  csel	w8, w9, w8, eq
0x22a6e01b8:  ubfx	w9, w19, #16, #7
0x22a6e01bc:  orr	w12, w9, #0x20
0x22a6e01c0:  cmp	w9, #127                        ; =127
0x22a6e01c4:  csel	w9, w10, w9, eq
0x22a6e01c8:  tst	w11, w19, lsr #16
0x22a6e01cc:  csel	w9, w12, w9, eq
0x22a6e01d0:  ubfx	w12, w19, #8, #7
0x22a6e01d4:  orr	w13, w12, #0x20
0x22a6e01d8:  cmp	w12, #127                       ; =127
0x22a6e01dc:  csel	w12, w10, w12, eq
0x22a6e01e0:  tst	w11, w19, lsr #8
0x22a6e01e4:  csel	w11, w13, w12, eq
0x22a6e01e8:  and	w12, w19, #0x7f
0x22a6e01ec:  orr	w13, w12, #0x20
0x22a6e01f0:  movi	v0.4h, #4, lsl #8
0x22a6e01f4:  stur	s0, [x29, #-192]
0x22a6e01f8:  stur	w8, [x29, #-188]
0x22a6e01fc:  cmp	w12, #127                       ; =127
0x22a6e0200:  csel	w8, w10, w12, eq
0x22a6e0204:  mov	w10, #1024
0x22a6e0208:  sturh	w10, [x29, #-184]
0x22a6e020c:  stur	w9, [x29, #-182]
0x22a6e0210:  tst	w19, #0x60
0x22a6e0214:  sturh	w10, [x29, #-178]
0x22a6e0218:  stur	w11, [x29, #-176]
0x22a6e021c:  csel	w8, w13, w8, eq
0x22a6e0220:  sturh	w10, [x29, #-172]
0x22a6e0224:  stur	w8, [x29, #-170]
0x22a6e0228:  adrp	x0, #-1032192 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6e022c:  add	x0, x0, #0                      ; =0
0x22a6e0230:  adrp	x1, #1034768384 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6e0234:  ldr	x1, [x1, #2720]
0x22a6e0238:  adrp	x3, #1236992 ; @ 0x22a80e000 _JVTLibDecoDispose+0x7ae24
0x22a6e023c:  add	x3, x3, #2606                   ; =2606
0x22a6e0240:  sub	x4, x29, #192                   ; =192
0x22a6e0244:  mov	w2, #16
0x22a6e0248:  mov	w5, #26
0x22a6e024c:  bl	#94330388 ; -> 0x2300d6060 __os_log_error_impl_stub
0x22a6e0250:  mov	w19, #0
0x22a6e0254:  mov	x22, #0
0x22a6e0258:  sub	x8, x29, #112                   ; =112
0x22a6e025c:  mov	w9, #1
0x22a6e0260:  mov	x20, x9
0x22a6e0264:  ldr	x0, [x8]
0x22a6e0268:  cbz	x0, #8 ; -> 0x22a6e0270 _Filter8tapH_chroma_neon64+0x5e43c
0x22a6e026c:  bl	#94330116 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e0270:  mov	w9, #0
0x22a6e0274:  mov	x8, x25
0x22a6e0278:  tbnz	w20, #0, #-24 ; -> 0x22a6e0260 _Filter8tapH_chroma_neon64+0x5e42c
0x22a6e027c:  tbnz	w19, #0, #20 ; -> 0x22a6e0290 _Filter8tapH_chroma_neon64+0x5e45c
0x22a6e0280:  cbz	x22, #16 ; -> 0x22a6e0290 _Filter8tapH_chroma_neon64+0x5e45c
0x22a6e0284:  mov	x0, x22
0x22a6e0288:  bl	#94330088 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6e028c:  mov	x22, #0
0x22a6e0290:  ldur	x8, [x29, #-96]
0x22a6e0294:  adrp	x9, #1034768384 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6e0298:  ldr	x9, [x9, #1464]
0x22a6e029c:  ldr	x9, [x9]
0x22a6e02a0:  cmp	x9, x8
0x22a6e02a4:  b.ne	#76 ; -> 0x22a6e02f0 _Filter8tapH_chroma_neon64+0x5e4bc
0x22a6e02a8:  mov	x0, x22
0x22a6e02ac:  add	sp, sp, #480                    ; =480
0x22a6e02b0:  ldp	x29, x30, [sp, #80]
0x22a6e02b4:  ldp	x20, x19, [sp, #64]
0x22a6e02b8:  ldp	x22, x21, [sp, #48]
0x22a6e02bc:  ldp	x24, x23, [sp, #32]
0x22a6e02c0:  ldp	x26, x25, [sp, #16]
0x22a6e02c4:  ldp	x28, x27, [sp], #96
0x22a6e02c8:  retab
0x22a6e02cc:  adrp	x0, #1170432000 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6e02d0:  add	x0, x0, #496                    ; =496
0x22a6e02d4:  adrp	x16, #-233472 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a6e02d8:  add	x16, x16, #3064                 ; =3064
0x22a6e02dc:  paciza	x16
0x22a6e02e0:  mov	x2, x16
0x22a6e02e4:  mov	x1, #0
0x22a6e02e8:  bl	#94378456 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a6e02ec:  b	#-6984 ; -> 0x22a6de7a4 _Filter8tapH_chroma_neon64+0x5c970
0x22a6e02f0:  bl	#94267744 ; -> 0x2300c6c50 ___stack_chk_fail_stub
