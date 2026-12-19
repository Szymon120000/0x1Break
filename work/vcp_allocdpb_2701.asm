0x22a6324e4:  pacibsp
0x22a6324e8:  sub	sp, sp, #240                    ; =240
0x22a6324ec:  stp	x28, x27, [sp, #144]
0x22a6324f0:  stp	x26, x25, [sp, #160]
0x22a6324f4:  stp	x24, x23, [sp, #176]
0x22a6324f8:  stp	x22, x21, [sp, #192]
0x22a6324fc:  stp	x20, x19, [sp, #208]
0x22a632500:  stp	x29, x30, [sp, #224]
0x22a632504:  add	x29, sp, #224                   ; =224
0x22a632508:  mov	x20, x3
0x22a63250c:  mov	x21, x2
0x22a632510:  mov	x22, x1
0x22a632514:  mov	x25, x0
0x22a632518:  adrp	x8, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a63251c:  ldr	x8, [x8, #1464]
0x22a632520:  ldr	x8, [x8]
0x22a632524:  stur	x8, [x29, #-88]
0x22a632528:  adrp	x8, #1034706944 ; @ 0x2680f8000 _objc_lookUpImpOrForward_stub+0x30500
0x22a63252c:  ldr	x8, [x8, #2664]
0x22a632530:  ldr	x1, [x8]
0x22a632534:  bl	#95060508 ; -> 0x2300da750 _CFDictionaryGetValue_stub
0x22a632538:  mov	x23, x0
0x22a63253c:  adrp	x8, #1034706944 ; @ 0x2680f8000 _objc_lookUpImpOrForward_stub+0x30500
0x22a632540:  ldr	x8, [x8, #2656]
0x22a632544:  ldr	x1, [x8]
0x22a632548:  mov	x0, x25
0x22a63254c:  bl	#95060484 ; -> 0x2300da750 _CFDictionaryGetValue_stub
0x22a632550:  mov	x19, x0
0x22a632554:  adrp	x1, #1235087360 ; @ 0x274011000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x5030
0x22a632558:  add	x1, x1, #1456                   ; =1456
0x22a63255c:  mov	x0, x25
0x22a632560:  bl	#95060464 ; -> 0x2300da750 _CFDictionaryGetValue_stub
0x22a632564:  mov	x24, x0
0x22a632568:  adrp	x8, #1034641408 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a63256c:  ldr	x8, [x8, #56]
0x22a632570:  ldr	x1, [x8]
0x22a632574:  mov	x0, x25
0x22a632578:  bl	#95060440 ; -> 0x2300da750 _CFDictionaryGetValue_stub
0x22a63257c:  str	xzr, [sp, #80]
0x22a632580:  cbz	x23, #232 ; -> 0x22a632668 _VCPCompressionAllocateDPB+0x184
0x22a632584:  mov	x26, x0
0x22a632588:  bl	#95069160 ; -> 0x2300dc970 _CFNumberGetTypeID_stub
0x22a63258c:  mov	x27, x0
0x22a632590:  mov	x0, x23
0x22a632594:  bl	#95069068 ; -> 0x2300dc920 _CFGetTypeID_stub
0x22a632598:  cmp	x27, x0
0x22a63259c:  ccmp	x19, #0, #4, eq
0x22a6325a0:  b.eq	#200 ; -> 0x22a632668 _VCPCompressionAllocateDPB+0x184
0x22a6325a4:  bl	#95068540 ; -> 0x2300dc720 _CFBooleanGetTypeID_stub
0x22a6325a8:  mov	x27, x0
0x22a6325ac:  mov	x0, x19
0x22a6325b0:  bl	#95069040 ; -> 0x2300dc920 _CFGetTypeID_stub
0x22a6325b4:  cmp	x27, x0
0x22a6325b8:  ccmp	x24, #0, #4, eq
0x22a6325bc:  b.eq	#172 ; -> 0x22a632668 _VCPCompressionAllocateDPB+0x184
0x22a6325c0:  bl	#95069104 ; -> 0x2300dc970 _CFNumberGetTypeID_stub
0x22a6325c4:  mov	x27, x0
0x22a6325c8:  mov	x0, x24
0x22a6325cc:  bl	#95069012 ; -> 0x2300dc920 _CFGetTypeID_stub
0x22a6325d0:  cmp	x27, x0
0x22a6325d4:  b.ne	#148 ; -> 0x22a632668 _VCPCompressionAllocateDPB+0x184
0x22a6325d8:  cbz	x26, #44 ; -> 0x22a632604 _VCPCompressionAllocateDPB+0x120
0x22a6325dc:  bl	#95069076 ; -> 0x2300dc970 _CFNumberGetTypeID_stub
0x22a6325e0:  mov	x25, x0
0x22a6325e4:  mov	x0, x26
0x22a6325e8:  bl	#95068984 ; -> 0x2300dc920 _CFGetTypeID_stub
0x22a6325ec:  cmp	x25, x0
0x22a6325f0:  b.ne	#20 ; -> 0x22a632604 _VCPCompressionAllocateDPB+0x120
0x22a6325f4:  add	x2, sp, #80                     ; =80
0x22a6325f8:  mov	x0, x26
0x22a6325fc:  mov	w1, #4
0x22a632600:  bl	#95069056 ; -> 0x2300dc980 _CFNumberGetValue_stub
0x22a632604:  stp	xzr, xzr, [sp, #64]
0x22a632608:  stp	xzr, xzr, [sp, #48]
0x22a63260c:  add	x2, sp, #52                     ; =52
0x22a632610:  mov	x0, x23
0x22a632614:  mov	w1, #3
0x22a632618:  bl	#95069032 ; -> 0x2300dc980 _CFNumberGetValue_stub
0x22a63261c:  add	x2, sp, #48                     ; =48
0x22a632620:  mov	x0, x24
0x22a632624:  mov	w1, #3
0x22a632628:  bl	#95069016 ; -> 0x2300dc980 _CFNumberGetValue_stub
0x22a63262c:  mov	x0, x19
0x22a632630:  bl	#95068416 ; -> 0x2300dc730 _CFBooleanGetValue_stub
0x22a632634:  str	w0, [sp, #40]
0x22a632638:  ldr	w24, [sp, #48]
0x22a63263c:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632640:  ldr	x8, [x8, #40]
0x22a632644:  cmn	x8, #1                          ; =1
0x22a632648:  b.ne	#1248 ; -> 0x22a632b28 _VCPCompressionAllocateDPB+0x644
0x22a63264c:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632650:  ldrb	w8, [x8, #48]
0x22a632654:  adrp	x23, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632658:  adrp	x28, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a63265c:  tbz	w8, #0, #156 ; -> 0x22a6326f8 _VCPCompressionAllocateDPB+0x214
0x22a632660:  mov	w19, #1
0x22a632664:  b	#204 ; -> 0x22a632730 _VCPCompressionAllocateDPB+0x24c
0x22a632668:  adrp	x0, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a63266c:  ldr	x0, [x0, #2720]
0x22a632670:  mov	w1, #16
0x22a632674:  bl	#94980476 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a632678:  cbnz	w0, #68 ; -> 0x22a6326bc _VCPCompressionAllocateDPB+0x1d8
0x22a63267c:  mov	x25, #0
0x22a632680:  ldur	x8, [x29, #-88]
0x22a632684:  adrp	x9, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a632688:  ldr	x9, [x9, #1464]
0x22a63268c:  ldr	x9, [x9]
0x22a632690:  cmp	x9, x8
0x22a632694:  b.ne	#1340 ; -> 0x22a632bd0 _VCPCompressionAllocateDPB+0x6ec
0x22a632698:  mov	x0, x25
0x22a63269c:  ldp	x29, x30, [sp, #224]
0x22a6326a0:  ldp	x20, x19, [sp, #208]
0x22a6326a4:  ldp	x22, x21, [sp, #192]
0x22a6326a8:  ldp	x24, x23, [sp, #176]
0x22a6326ac:  ldp	x26, x25, [sp, #160]
0x22a6326b0:  ldp	x28, x27, [sp, #144]
0x22a6326b4:  add	sp, sp, #240                    ; =240
0x22a6326b8:  retab
0x22a6326bc:  adrp	x8, #1839104 ; @ 0x22a7f3000 _JVTLibDecoDispose+0x5fe24
0x22a6326c0:  ldr	d0, [x8]
0x22a6326c4:  str	s0, [sp, #112]
0x22a6326c8:  stur	x25, [sp, #116]
0x22a6326cc:  adrp	x0, #-319488 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a6326d0:  add	x0, x0, #0                      ; =0
0x22a6326d4:  adrp	x1, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6326d8:  ldr	x1, [x1, #2720]
0x22a6326dc:  adrp	x3, #1945600 ; @ 0x22a80d000 _JVTLibDecoDispose+0x79e24
0x22a6326e0:  add	x3, x3, #3944                   ; =3944
0x22a6326e4:  add	x4, sp, #112                    ; =112
0x22a6326e8:  mov	w2, #16
0x22a6326ec:  mov	w5, #12
0x22a6326f0:  bl	#95041904 ; -> 0x2300d6060 __os_log_error_impl_stub
0x22a6326f4:  b	#-120 ; -> 0x22a63267c _VCPCompressionAllocateDPB+0x198
0x22a6326f8:  ldr	x8, [x23, #496]
0x22a6326fc:  cmn	x8, #1                          ; =1
0x22a632700:  b.ne	#1124 ; -> 0x22a632b64 _VCPCompressionAllocateDPB+0x680
0x22a632704:  ldr	w8, [x28, #508]
0x22a632708:  cmp	w8, #13                         ; =13
0x22a63270c:  b.lo	#32 ; -> 0x22a63272c _VCPCompressionAllocateDPB+0x248
0x22a632710:  ldr	w8, [sp, #40]
0x22a632714:  tst	w8, #0xff
0x22a632718:  ldr	w8, [x28, #508]
0x22a63271c:  mov	w9, #255
0x22a632720:  ccmp	w8, w9, #4, eq
0x22a632724:  cset	w19, ne
0x22a632728:  b	#8 ; -> 0x22a632730 _VCPCompressionAllocateDPB+0x24c
0x22a63272c:  mov	w19, #0
0x22a632730:  mov	x0, x24
0x22a632734:  bl	#295228 ; -> 0x22a67a870 .cxx_construct+0x222f8
0x22a632738:  mov	x25, x0
0x22a63273c:  mov	w8, #25393
0x22a632740:  movk	w8, #26742, lsl #16
0x22a632744:  cmp	w22, w8
0x22a632748:  b.eq	#116 ; -> 0x22a6327bc _VCPCompressionAllocateDPB+0x2d8
0x22a63274c:  mov	w8, #25393
0x22a632750:  movk	w8, #24950, lsl #16
0x22a632754:  cmp	w22, w8
0x22a632758:  b.ne	#236 ; -> 0x22a632844 _VCPCompressionAllocateDPB+0x360
0x22a63275c:  add	w8, w21, #15                    ; =15
0x22a632760:  and	w22, w8, #0xfffffff0
0x22a632764:  ldr	x8, [x23, #496]
0x22a632768:  cmn	x8, #1                          ; =1
0x22a63276c:  b.ne	#1052 ; -> 0x22a632b88 _VCPCompressionAllocateDPB+0x6a4
0x22a632770:  ldr	w8, [x28, #508]
0x22a632774:  cmp	w8, #17                         ; =17
0x22a632778:  mov	w8, #192
0x22a63277c:  mov	w9, #128
0x22a632780:  csel	w8, w9, w8, hi
0x22a632784:  cmp	w22, w8
0x22a632788:  csel	w26, w22, w8, gt
0x22a63278c:  add	w8, w20, #15                    ; =15
0x22a632790:  and	w8, w8, #0xfffffff0
0x22a632794:  ldr	w9, [x28, #508]
0x22a632798:  cmp	w9, #17                         ; =17
0x22a63279c:  mov	w9, #96
0x22a6327a0:  mov	w10, #64
0x22a6327a4:  csel	w9, w10, w9, hi
0x22a6327a8:  cmp	w8, w9
0x22a6327ac:  csel	w28, w8, w9, gt
0x22a6327b0:  mov	w27, #1
0x22a6327b4:  cbnz	w19, #84 ; -> 0x22a632808 _VCPCompressionAllocateDPB+0x324
0x22a6327b8:  b	#156 ; -> 0x22a632854 _VCPCompressionAllocateDPB+0x370
0x22a6327bc:  add	w8, w21, #31                    ; =31
0x22a6327c0:  and	w22, w8, #0xffffffe0
0x22a6327c4:  ldr	x8, [x23, #496]
0x22a6327c8:  cmn	x8, #1                          ; =1
0x22a6327cc:  b.ne	#992 ; -> 0x22a632bac _VCPCompressionAllocateDPB+0x6c8
0x22a6327d0:  mov	w27, #0
0x22a6327d4:  ldr	w8, [x28, #508]
0x22a6327d8:  cmp	w8, #17                         ; =17
0x22a6327dc:  mov	w8, #160
0x22a6327e0:  mov	w9, #128
0x22a6327e4:  csel	w8, w9, w8, hi
0x22a6327e8:  cmp	w22, w8
0x22a6327ec:  csel	w26, w22, w8, gt
0x22a6327f0:  add	w8, w20, #31                    ; =31
0x22a6327f4:  and	w8, w8, #0xffffffe0
0x22a6327f8:  cmp	w8, #64                         ; =64
0x22a6327fc:  mov	w9, #64
0x22a632800:  csel	w28, w8, w9, gt
0x22a632804:  cbz	w19, #80 ; -> 0x22a632854 _VCPCompressionAllocateDPB+0x370
0x22a632808:  mov	x0, x24
0x22a63280c:  bl	#699248 ; -> 0x22a6dd37c _Filter8tapH_chroma_neon64+0x5b548
0x22a632810:  mov	x19, x0
0x22a632814:  ldr	x3, [sp, #80]
0x22a632818:  mov	x0, x26
0x22a63281c:  mov	x1, x28
0x22a632820:  mov	x2, x27
0x22a632824:  bl	#700780 ; -> 0x22a6dd990 _Filter8tapH_chroma_neon64+0x5bb5c
0x22a632828:  mov	x23, x0
0x22a63282c:  str	w19, [sp, #44]
0x22a632830:  cbz	w19, #616 ; -> 0x22a632a98 _VCPCompressionAllocateDPB+0x5b4
0x22a632834:  cbz	x23, #612 ; -> 0x22a632a98 _VCPCompressionAllocateDPB+0x5b4
0x22a632838:  mov	x24, #0
0x22a63283c:  mov	w19, #1
0x22a632840:  b	#264 ; -> 0x22a632948 _VCPCompressionAllocateDPB+0x464
0x22a632844:  mov	w26, #0
0x22a632848:  mov	w28, #0
0x22a63284c:  mov	w27, #0
0x22a632850:  cbnz	w19, #-72 ; -> 0x22a632808 _VCPCompressionAllocateDPB+0x324
0x22a632854:  str	wzr, [sp, #44]
0x22a632858:  mov	x23, #0
0x22a63285c:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632860:  ldr	x8, [x8, #496]
0x22a632864:  cmn	x8, #1                          ; =1
0x22a632868:  b.ne	#728 ; -> 0x22a632b40 _VCPCompressionAllocateDPB+0x65c
0x22a63286c:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632870:  ldr	w2, [x8, #508]
0x22a632874:  add	x8, sp, #56                     ; =56
0x22a632878:  str	x8, [sp, #32]
0x22a63287c:  add	x8, sp, #60                     ; =60
0x22a632880:  add	x9, sp, #64                     ; =64
0x22a632884:  stp	x9, x8, [sp, #16]
0x22a632888:  add	x8, sp, #68                     ; =68
0x22a63288c:  add	x9, sp, #72                     ; =72
0x22a632890:  add	x5, sp, #112                    ; =112
0x22a632894:  add	x6, sp, #104                    ; =104
0x22a632898:  add	x7, sp, #76                     ; =76
0x22a63289c:  stp	x9, x8, [sp]
0x22a6328a0:  mov	x0, x26
0x22a6328a4:  mov	x1, x28
0x22a6328a8:  mov	x3, x27
0x22a6328ac:  mov	x4, x24
0x22a6328b0:  bl	#702316 ; -> 0x22a6de01c _Filter8tapH_chroma_neon64+0x5c1e8
0x22a6328b4:  cbz	w0, #88 ; -> 0x22a63290c _VCPCompressionAllocateDPB+0x428
0x22a6328b8:  adrp	x0, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6328bc:  ldr	x0, [x0, #2720]
0x22a6328c0:  mov	w1, #16
0x22a6328c4:  bl	#94979884 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a6328c8:  cbnz	w0, #560 ; -> 0x22a632af8 _VCPCompressionAllocateDPB+0x614
0x22a6328cc:  mov	x24, #0
0x22a6328d0:  mov	x25, #0
0x22a6328d4:  mov	w19, #1
0x22a6328d8:  cbz	x23, #12 ; -> 0x22a6328e4 _VCPCompressionAllocateDPB+0x400
0x22a6328dc:  mov	x0, x23
0x22a6328e0:  bl	#95041168 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6328e4:  cbz	x24, #12 ; -> 0x22a6328f0 _VCPCompressionAllocateDPB+0x40c
0x22a6328e8:  mov	x0, x24
0x22a6328ec:  bl	#95041156 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6328f0:  cmp	x25, #0                         ; =0
0x22a6328f4:  csel	w8, wzr, w19, eq
0x22a6328f8:  cmp	w8, #1                          ; =1
0x22a6328fc:  b.ne	#-636 ; -> 0x22a632680 _VCPCompressionAllocateDPB+0x19c
0x22a632900:  mov	x0, x25
0x22a632904:  bl	#95041132 ; -> 0x2300d5f70 _CFRelease_stub
0x22a632908:  b	#-652 ; -> 0x22a63267c _VCPCompressionAllocateDPB+0x198
0x22a63290c:  ldp	w9, w8, [sp, #72]
0x22a632910:  stp	w8, w9, [sp, #96]
0x22a632914:  ldp	w9, w8, [sp, #64]
0x22a632918:  stp	w8, w9, [sp, #88]
0x22a63291c:  add	x5, sp, #96                     ; =96
0x22a632920:  add	x6, sp, #88                     ; =88
0x22a632924:  mov	x0, x26
0x22a632928:  mov	x1, x28
0x22a63292c:  mov	x2, x27
0x22a632930:  mov	x3, x25
0x22a632934:  mov	x4, x24
0x22a632938:  mov	x7, #0
0x22a63293c:  bl	#703996 ; -> 0x22a6de738 _Filter8tapH_chroma_neon64+0x5c904
0x22a632940:  mov	x24, x0
0x22a632944:  mov	w19, #0
0x22a632948:  adrp	x2, #1034555392 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a63294c:  ldr	x2, [x2, #824]
0x22a632950:  mov	x0, #0
0x22a632954:  mov	x1, #0
0x22a632958:  bl	#95067496 ; -> 0x2300dc6c0 _CFArrayCreateMutable_stub
0x22a63295c:  mov	x25, x0
0x22a632960:  mov	w27, #0
0x22a632964:  adrp	x8, #1034637312 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a632968:  ldr	x8, [x8, #3896]
0x22a63296c:  ldr	x26, [x8]
0x22a632970:  sxtw	x21, w21
0x22a632974:  sxtw	x20, w20
0x22a632978:  ldr	w8, [sp, #52]
0x22a63297c:  cmp	w8, #1                          ; =1
0x22a632980:  b.lt	#240 ; -> 0x22a632a70 _VCPCompressionAllocateDPB+0x58c
0x22a632984:  mov	w22, #0
0x22a632988:  cbz	w19, #76 ; -> 0x22a6329d4 _VCPCompressionAllocateDPB+0x4f0
0x22a63298c:  str	xzr, [sp, #112]
0x22a632990:  add	x5, sp, #112                    ; =112
0x22a632994:  mov	x0, #0
0x22a632998:  mov	x1, x21
0x22a63299c:  mov	x2, x20
0x22a6329a0:  ldr	w3, [sp, #44]
0x22a6329a4:  mov	x4, x23
0x22a6329a8:  bl	#95084520 ; -> 0x2300e0990 _CVPixelBufferCreate_stub
0x22a6329ac:  cbnz	w0, #-216 ; -> 0x22a6328d4 _VCPCompressionAllocateDPB+0x3f0
0x22a6329b0:  ldr	x0, [sp, #112]
0x22a6329b4:  bl	#95084604 ; -> 0x2300e09f0 _CVPixelBufferGetIOSurface_stub
0x22a6329b8:  mov	x28, x0
0x22a6329bc:  cbz	x0, #12 ; -> 0x22a6329c8 _VCPCompressionAllocateDPB+0x4e4
0x22a6329c0:  mov	x0, x28
0x22a6329c4:  bl	#95055148 ; -> 0x2300d96f0 _CFRetain_stub
0x22a6329c8:  ldr	x0, [sp, #112]
0x22a6329cc:  bl	#95040932 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6329d0:  b	#84 ; -> 0x22a632a24 _VCPCompressionAllocateDPB+0x540
0x22a6329d4:  mov	x0, x24
0x22a6329d8:  bl	#95087944 ; -> 0x2300e1720 _IOSurfaceCreate_stub
0x22a6329dc:  cbz	x0, #-264 ; -> 0x22a6328d4 _VCPCompressionAllocateDPB+0x3f0
0x22a6329e0:  mov	x28, x0
0x22a6329e4:  mov	x1, x26
0x22a6329e8:  adrp	x2, #1235087360 ; @ 0x274011000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x5030
0x22a6329ec:  add	x2, x2, #1488                   ; =1488
0x22a6329f0:  bl	#95085392 ; -> 0x2300e0d40 _IOSurfaceSetValue_stub
0x22a6329f4:  tbz	w27, #0, #48 ; -> 0x22a632a24 _VCPCompressionAllocateDPB+0x540
0x22a6329f8:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6329fc:  ldr	x8, [x8, #496]
0x22a632a00:  cmn	x8, #1                          ; =1
0x22a632a04:  b.ne	#72 ; -> 0x22a632a4c _VCPCompressionAllocateDPB+0x568
0x22a632a08:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632a0c:  ldr	w8, [x8, #508]
0x22a632a10:  cmp	w8, #12                         ; =12
0x22a632a14:  b.hi	#16 ; -> 0x22a632a24 _VCPCompressionAllocateDPB+0x540
0x22a632a18:  ldp	w1, w2, [sp, #56]
0x22a632a1c:  mov	x0, x28
0x22a632a20:  bl	#710868 ; -> 0x22a6e02f4 _Filter8tapH_chroma_neon64+0x5e4c0
0x22a632a24:  mov	x0, x25
0x22a632a28:  mov	x1, x28
0x22a632a2c:  bl	#95067236 ; -> 0x2300dc690 _CFArrayAppendValue_stub
0x22a632a30:  mov	x0, x28
0x22a632a34:  bl	#95040828 ; -> 0x2300d5f70 _CFRelease_stub
0x22a632a38:  add	w22, w22, #1                    ; =1
0x22a632a3c:  ldr	w8, [sp, #52]
0x22a632a40:  cmp	w22, w8
0x22a632a44:  b.lt	#-188 ; -> 0x22a632988 _VCPCompressionAllocateDPB+0x4a4
0x22a632a48:  b	#40 ; -> 0x22a632a70 _VCPCompressionAllocateDPB+0x58c
0x22a632a4c:  adrp	x16, #479232 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a632a50:  add	x16, x16, #3064                 ; =3064
0x22a632a54:  paciza	x16
0x22a632a58:  mov	x2, x16
0x22a632a5c:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632a60:  add	x0, x0, #496                    ; =496
0x22a632a64:  mov	x1, #0
0x22a632a68:  bl	#95089240 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a632a6c:  b	#-100 ; -> 0x22a632a08 _VCPCompressionAllocateDPB+0x524
0x22a632a70:  ldr	w9, [sp, #40]
0x22a632a74:  cmp	w9, #0                          ; =0
0x22a632a78:  cset	w9, ne
0x22a632a7c:  eor	w10, w27, #0x1
0x22a632a80:  mov	w27, #1
0x22a632a84:  and	w9, w9, w10
0x22a632a88:  tbnz	w9, #0, #-268 ; -> 0x22a63297c _VCPCompressionAllocateDPB+0x498
0x22a632a8c:  mov	w19, #0
0x22a632a90:  cbnz	x23, #-436 ; -> 0x22a6328dc _VCPCompressionAllocateDPB+0x3f8
0x22a632a94:  b	#-432 ; -> 0x22a6328e4 _VCPCompressionAllocateDPB+0x400
0x22a632a98:  adrp	x8, #1171140608 ; @ 0x270315000 _TtC14IdentityLookup12StoreWrapper+0x80
0x22a632a9c:  ldr	w8, [x8, #1944]
0x22a632aa0:  cmp	w8, #3                          ; =3
0x22a632aa4:  b.lt	#-584 ; -> 0x22a63285c _VCPCompressionAllocateDPB+0x378
0x22a632aa8:  adrp	x0, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a632aac:  ldr	x0, [x0, #2720]
0x22a632ab0:  mov	w1, #0
0x22a632ab4:  bl	#94979388 ; -> 0x2300c6ff0 _os_log_type_enabled_stub
0x22a632ab8:  cbz	w0, #-604 ; -> 0x22a63285c _VCPCompressionAllocateDPB+0x378
0x22a632abc:  adrp	x8, #1835008 ; @ 0x22a7f2000 _JVTLibDecoDispose+0x5ee24
0x22a632ac0:  ldr	d0, [x8, #3992]
0x22a632ac4:  str	s0, [sp, #112]
0x22a632ac8:  str	w24, [sp, #116]
0x22a632acc:  adrp	x0, #-319488 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a632ad0:  add	x0, x0, #0                      ; =0
0x22a632ad4:  adrp	x1, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a632ad8:  ldr	x1, [x1, #2720]
0x22a632adc:  adrp	x3, #1945600 ; @ 0x22a80d000 _JVTLibDecoDispose+0x79e24
0x22a632ae0:  add	x3, x3, #3988                   ; =3988
0x22a632ae4:  add	x4, sp, #112                    ; =112
0x22a632ae8:  mov	w2, #0
0x22a632aec:  mov	w5, #8
0x22a632af0:  bl	#94978416 ; -> 0x2300c6c60 __os_log_impl_stub
0x22a632af4:  b	#-664 ; -> 0x22a63285c _VCPCompressionAllocateDPB+0x378
0x22a632af8:  strh	wzr, [sp, #96]
0x22a632afc:  adrp	x0, #-319488 ; @ 0x22a5e4000 _audit_stringCoreWiFi+0x1fea
0x22a632b00:  add	x0, x0, #0                      ; =0
0x22a632b04:  adrp	x1, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a632b08:  ldr	x1, [x1, #2720]
0x22a632b0c:  adrp	x3, #1945600 ; @ 0x22a80d000 _JVTLibDecoDispose+0x79e24
0x22a632b10:  add	x3, x3, #4038                   ; =4038
0x22a632b14:  add	x4, sp, #96                     ; =96
0x22a632b18:  mov	w2, #16
0x22a632b1c:  mov	w5, #2
0x22a632b20:  bl	#95040832 ; -> 0x2300d6060 __os_log_error_impl_stub
0x22a632b24:  b	#-600 ; -> 0x22a6328cc _VCPCompressionAllocateDPB+0x3e8
0x22a632b28:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632b2c:  add	x0, x0, #40                     ; =40
0x22a632b30:  adrp	x1, #1235075072 ; @ 0x27400e000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x2030
0x22a632b34:  add	x1, x1, #2632                   ; =2632
0x22a632b38:  bl	#95040888 ; -> 0x2300d60b0 __os_log_error_impl_stub+0x50
0x22a632b3c:  b	#-1264 ; -> 0x22a63264c _VCPCompressionAllocateDPB+0x168
0x22a632b40:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632b44:  add	x0, x0, #496                    ; =496
0x22a632b48:  adrp	x16, #479232 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a632b4c:  add	x16, x16, #3064                 ; =3064
0x22a632b50:  paciza	x16
0x22a632b54:  mov	x2, x16
0x22a632b58:  mov	x1, #0
0x22a632b5c:  bl	#95088996 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a632b60:  b	#-756 ; -> 0x22a63286c _VCPCompressionAllocateDPB+0x388
0x22a632b64:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632b68:  add	x0, x0, #496                    ; =496
0x22a632b6c:  adrp	x16, #479232 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a632b70:  add	x16, x16, #3064                 ; =3064
0x22a632b74:  paciza	x16
0x22a632b78:  mov	x2, x16
0x22a632b7c:  mov	x1, #0
0x22a632b80:  bl	#95088960 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a632b84:  b	#-1152 ; -> 0x22a632704 _VCPCompressionAllocateDPB+0x220
0x22a632b88:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632b8c:  add	x0, x0, #496                    ; =496
0x22a632b90:  adrp	x16, #479232 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a632b94:  add	x16, x16, #3064                 ; =3064
0x22a632b98:  paciza	x16
0x22a632b9c:  mov	x2, x16
0x22a632ba0:  mov	x1, #0
0x22a632ba4:  bl	#95088924 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a632ba8:  b	#-1080 ; -> 0x22a632770 _VCPCompressionAllocateDPB+0x28c
0x22a632bac:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632bb0:  add	x0, x0, #496                    ; =496
0x22a632bb4:  adrp	x16, #479232 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a632bb8:  add	x16, x16, #3064                 ; =3064
0x22a632bbc:  paciza	x16
0x22a632bc0:  mov	x2, x16
0x22a632bc4:  mov	x1, #0
0x22a632bc8:  bl	#95088888 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a632bcc:  b	#-1020 ; -> 0x22a6327d0 _VCPCompressionAllocateDPB+0x2ec
0x22a632bd0:  bl	#94978176 ; -> 0x2300c6c50 ___stack_chk_fail_stub
0x22a632bd4:  pacibsp
0x22a632bd8:  sub	sp, sp, #112                    ; =112
0x22a632bdc:  stp	x24, x23, [sp, #48]
0x22a632be0:  stp	x22, x21, [sp, #64]
0x22a632be4:  stp	x20, x19, [sp, #80]
0x22a632be8:  stp	x29, x30, [sp, #96]
0x22a632bec:  add	x29, sp, #96                    ; =96
0x22a632bf0:  mov	x21, x2
0x22a632bf4:  mov	x22, x1
0x22a632bf8:  mov	x23, x0
0x22a632bfc:  mov	x20, #16457
0x22a632c00:  movk	x20, #61668, lsl #16
0x22a632c04:  movk	x20, #3136, lsl #32
0x22a632c08:  movk	x20, #258, lsl #48
0x22a632c0c:  mov	w0, #104
0x22a632c10:  mov	x1, x20
0x22a632c14:  bl	#95088716 ; -> 0x2300e1c60 __ZdlPvSt19__type_descriptor_t_stub+0x50
0x22a632c18:  mov	x19, x0
0x22a632c1c:  stp	w23, w22, [x0]
0x22a632c20:  stp	wzr, wzr, [x0, #12]
0x22a632c24:  str	w21, [x0, #8]
0x22a632c28:  movi	v0.2d, #0000000000000000
0x22a632c2c:  mov	x21, x0
0x22a632c30:  str	q0, [x21, #56]!
0x22a632c34:  add	x8, sp, #8                      ; =8
0x22a632c38:  adrp	x16, #1035481088 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a632c3c:  ldr	x16, [x16, #1448]
0x22a632c40:  mov	x17, x8
0x22a632c44:  movk	x17, #27361, lsl #48
0x22a632c48:  pacda	x16, x17
0x22a632c4c:  adrp	x9, #1839104 ; @ 0x22a7f3000 _JVTLibDecoDispose+0x5fe24
0x22a632c50:  ldr	d1, [x9, #184]
0x22a632c54:  stur	d1, [x0, #44]
0x22a632c58:  stur	q0, [x0, #72]
0x22a632c5c:  stur	q0, [x0, #88]
0x22a632c60:  str	x16, [sp, #8]
0x22a632c64:  adrp	x9, #1839104 ; @ 0x22a7f3000 _JVTLibDecoDispose+0x5fe24
0x22a632c68:  ldr	d0, [x9, #200]
0x22a632c6c:  str	d0, [sp, #16]
0x22a632c70:  add	x8, x8, #16                     ; =16
0x22a632c74:  adrp	x16, #765952 ; @ 0x22a6ed000 _Filter8tapH_chroma_neon64+0x6b1cc
0x22a632c78:  add	x16, x16, #560                  ; =560
0x22a632c7c:  pacia	x16, x8
0x22a632c80:  adrp	x8, #1045233664 ; @ 0x268b02000 __OBJC_LABEL_PROTOCOL_$_RTCReportingMessageSentNotifier+0x6680
0x22a632c84:  add	x8, x8, #1552                   ; =1552
0x22a632c88:  stp	x16, x8, [sp, #24]
0x22a632c8c:  str	x0, [sp, #40]
0x22a632c90:  mov	x1, #22755
0x22a632c94:  movk	x1, #2566, lsl #16
0x22a632c98:  movk	x1, #3136, lsl #32
0x22a632c9c:  movk	x1, #10, lsl #48
0x22a632ca0:  mov	w0, #32
0x22a632ca4:  bl	#95088572 ; -> 0x2300e1c60 __ZdlPvSt19__type_descriptor_t_stub+0x50
0x22a632ca8:  mov	x22, x0
0x22a632cac:  add	x1, sp, #8                      ; =8
0x22a632cb0:  bl	#375204 ; -> 0x22a68e654 _Filter8tapH_chroma_neon64+0xc820
0x22a632cb4:  add	x0, x19, #96                    ; =96
0x22a632cb8:  mov	x1, x22
0x22a632cbc:  bl	#-2212 ; -> 0x22a632418 _VCPCompressionSessionInvalidate+0x5bc
0x22a632cc0:  strb	wzr, [x19, #48]
0x22a632cc4:  adrp	x0, #1235091456 ; @ 0x274012000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x6030
0x22a632cc8:  add	x0, x0, #208                    ; =208
0x22a632ccc:  adrp	x1, #1235079168 ; @ 0x27400f000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x3030
0x22a632cd0:  add	x1, x1, #2032                   ; =2032
0x22a632cd4:  mov	x2, #0
0x22a632cd8:  bl	#95053928 ; -> 0x2300d9540 _CFPreferencesGetAppBooleanValue_stub
0x22a632cdc:  cbz	w0, #12 ; -> 0x22a632ce8 _VCPAVEContextCreate+0x114
0x22a632ce0:  mov	w8, #1
0x22a632ce4:  strb	w8, [x19, #48]
0x22a632ce8:  strb	wzr, [x19, #49]
0x22a632cec:  adrp	x0, #1235091456 ; @ 0x274012000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x6030
0x22a632cf0:  add	x0, x0, #240                    ; =240
0x22a632cf4:  adrp	x1, #1235079168 ; @ 0x27400f000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x3030
0x22a632cf8:  add	x1, x1, #2032                   ; =2032
0x22a632cfc:  mov	x2, #0
0x22a632d00:  bl	#95053888 ; -> 0x2300d9540 _CFPreferencesGetAppBooleanValue_stub
0x22a632d04:  cbz	w0, #12 ; -> 0x22a632d10 _VCPAVEContextCreate+0x13c
0x22a632d08:  mov	w8, #1
0x22a632d0c:  strb	w8, [x19, #49]
0x22a632d10:  strb	wzr, [x19, #50]
0x22a632d14:  adrp	x0, #1235091456 ; @ 0x274012000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x6030
0x22a632d18:  add	x0, x0, #272                    ; =272
0x22a632d1c:  adrp	x1, #1235079168 ; @ 0x27400f000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x3030
0x22a632d20:  add	x1, x1, #2032                   ; =2032
0x22a632d24:  mov	x2, #0
0x22a632d28:  bl	#95053848 ; -> 0x2300d9540 _CFPreferencesGetAppBooleanValue_stub
0x22a632d2c:  cbz	w0, #12 ; -> 0x22a632d38 _VCPAVEContextCreate+0x164
0x22a632d30:  mov	w8, #1
0x22a632d34:  strb	w8, [x19, #50]
0x22a632d38:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632d3c:  ldr	x8, [x8, #40]
0x22a632d40:  cmn	x8, #1                          ; =1
0x22a632d44:  b.ne	#44 ; -> 0x22a632d70 _VCPAVEContextCreate+0x19c
0x22a632d48:  adrp	x8, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632d4c:  ldrb	w8, [x8, #48]
0x22a632d50:  strb	w8, [x19, #51]
0x22a632d54:  mov	x0, x19
0x22a632d58:  ldp	x29, x30, [sp, #96]
0x22a632d5c:  ldp	x20, x19, [sp, #80]
0x22a632d60:  ldp	x22, x21, [sp, #64]
0x22a632d64:  ldp	x24, x23, [sp, #48]
0x22a632d68:  add	sp, sp, #112                    ; =112
0x22a632d6c:  retab
0x22a632d70:  adrp	x0, #1171144704 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a632d74:  add	x0, x0, #40                     ; =40
0x22a632d78:  adrp	x1, #1235075072 ; @ 0x27400e000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x2030
0x22a632d7c:  add	x1, x1, #2632                   ; =2632
0x22a632d80:  bl	#95040304 ; -> 0x2300d60b0 __os_log_error_impl_stub+0x50
0x22a632d84:  b	#-60 ; -> 0x22a632d48 _VCPAVEContextCreate+0x174
0x22a632d88:  mov	x2, x22
0x22a632d8c:  mov	x22, x0
0x22a632d90:  mov	x1, #22755
0x22a632d94:  movk	x1, #2566, lsl #16
0x22a632d98:  movk	x1, #3136, lsl #32
0x22a632d9c:  movk	x1, #10, lsl #48
0x22a632da0:  mov	x0, x2
0x22a632da4:  bl	#95088236 ; -> 0x2300e1c10 __ZdlPvSt19__type_descriptor_t_stub
0x22a632da8:  b	#12 ; -> 0x22a632db4 _VCPAVEContextCreate+0x1e0
0x22a632dac:  b	#4 ; -> 0x22a632db0 _VCPAVEContextCreate+0x1dc
0x22a632db0:  mov	x22, x0
0x22a632db4:  add	x0, x19, #96                    ; =96
0x22a632db8:  mov	x1, #0
0x22a632dbc:  bl	#-2468 ; -> 0x22a632418 _VCPCompressionSessionInvalidate+0x5bc
0x22a632dc0:  add	x0, x19, #88                    ; =88
0x22a632dc4:  mov	x1, #0
0x22a632dc8:  bl	#63176 ; -> 0x22a642490 _VCPDecompressionSessionInvalidate+0x488
0x22a632dcc:  add	x0, x19, #80                    ; =80
0x22a632dd0:  mov	x1, #0
0x22a632dd4:  bl	#63164 ; -> 0x22a642490 _VCPDecompressionSessionInvalidate+0x488
0x22a632dd8:  add	x0, x19, #72                    ; =72
0x22a632ddc:  mov	x1, #0
0x22a632de0:  bl	#63152 ; -> 0x22a642490 _VCPDecompressionSessionInvalidate+0x488
0x22a632de4:  add	x0, x19, #64                    ; =64
0x22a632de8:  mov	x1, #0
0x22a632dec:  bl	#63140 ; -> 0x22a642490 _VCPDecompressionSessionInvalidate+0x488
0x22a632df0:  mov	x0, x21
0x22a632df4:  bl	#-149248 ; -> 0x22a60e6f4 _VCPRateControlSessionCompleteFrames+0x2d24
0x22a632df8:  mov	x0, x19
0x22a632dfc:  mov	x1, x20
0x22a632e00:  bl	#95088144 ; -> 0x2300e1c10 __ZdlPvSt19__type_descriptor_t_stub
0x22a632e04:  mov	x0, x22
0x22a632e08:  bl	#95040056 ; -> 0x2300d6040 __Unwind_Resume_stub
