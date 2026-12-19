00000000fffffff0086fc9d0 <__ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii>:
fffffff0086fc9d0: hint	#34
fffffff0086fc9d4: pacibsp
fffffff0086fc9d8: sub	sp, sp, #288                    ; =288
fffffff0086fc9dc: stp	x28, x27, [sp, #192]
fffffff0086fc9e0: stp	x26, x25, [sp, #208]
fffffff0086fc9e4: stp	x24, x23, [sp, #224]
fffffff0086fc9e8: stp	x22, x21, [sp, #240]
fffffff0086fc9ec: stp	x20, x19, [sp, #256]
fffffff0086fc9f0: stp	x29, x30, [sp, #272]
fffffff0086fc9f4: add	x29, sp, #272                   ; =272
fffffff0086fc9f8: mov	x20, x7
fffffff0086fc9fc: mov	x25, x6
fffffff0086fca00: mov	x26, x5
fffffff0086fca04: mov	x24, x4
fffffff0086fca08: mov	x23, x3
fffffff0086fca0c: mov	x22, x2
fffffff0086fca10: mov	x21, x1
fffffff0086fca14: mov	x19, x0
fffffff0086fca18: mov	w0, #227
fffffff0086fca1c: mov	w1, #6
fffffff0086fca20: bl	#-418212	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fca24: cbz	w0, #200	 ; -> 0xfffffff0086fcaec __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x11c
fffffff0086fca28: mov	w0, #227
fffffff0086fca2c: bl	#-418152	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fca30: mov	x28, x0
fffffff0086fca34: bl	#66072	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fca38: mov	x27, x0
fffffff0086fca3c: mov	w0, #6
fffffff0086fca40: bl	#-418116	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fca44: cbz	w28, #68	 ; -> 0xfffffff0086fca88 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0xb8
fffffff0086fca48: stp	x25, x20, [sp, #88]
fffffff0086fca4c: stp	x24, x26, [sp, #72]
fffffff0086fca50: stp	x22, x23, [sp, #56]
fffffff0086fca54: stp	x19, x21, [sp, #40]
fffffff0086fca58: adrp	x8, #-21123072
fffffff0086fca5c: add	x9, x8, #1692                   ; =1692
fffffff0086fca60: adrp	x8, #-20865024
fffffff0086fca64: add	x8, x8, #449                    ; =449
fffffff0086fca68: stp	x8, x9, [sp, #24]
fffffff0086fca6c: str	x0, [sp, #16]
fffffff0086fca70: mov	w8, #227
fffffff0086fca74: adrp	x0, #-20869120
fffffff0086fca78: add	x0, x0, #546                    ; =546
fffffff0086fca7c: stp	x27, x8, [sp]
fffffff0086fca80: bl	#259688	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086fca84: b	#104	 ; -> 0xfffffff0086fcaec __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x11c
fffffff0086fca88: mov	x8, x20
fffffff0086fca8c: stp	x25, x8, [sp, #88]
fffffff0086fca90: mov	x8, x26
fffffff0086fca94: str	x8, [sp, #80]
fffffff0086fca98: mov	x8, x24
fffffff0086fca9c: mov	x9, x23
fffffff0086fcaa0: stp	x9, x8, [sp, #64]
fffffff0086fcaa4: mov	x8, x22
fffffff0086fcaa8: stp	x21, x8, [sp, #48]
fffffff0086fcaac: adrp	x8, #-21123072
fffffff0086fcab0: add	x8, x8, #1692                   ; =1692
fffffff0086fcab4: stp	x8, x19, [sp, #32]
fffffff0086fcab8: adrp	x8, #-20865024
fffffff0086fcabc: add	x8, x8, #449                    ; =449
fffffff0086fcac0: stp	x0, x8, [sp, #16]
fffffff0086fcac4: mov	w8, #227
fffffff0086fcac8: adrp	x3, #-20496384
fffffff0086fcacc: add	x3, x3, #3276                   ; =3276
fffffff0086fcad0: stp	x27, x8, [sp]
fffffff0086fcad4: adrp	x0, #-21434368
fffffff0086fcad8: add	x0, x0, #2064                   ; =2064
fffffff0086fcadc: adrp	x1, #-9220096
fffffff0086fcae0: ldr	x1, [x1, #1024]
fffffff0086fcae4: mov	w2, #0
fffffff0086fcae8: bl	#259360	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fcaec: sub	w8, w22, #1                     ; =1
fffffff0086fcaf0: cmp	w8, #4                          ; =4
fffffff0086fcaf4: b.hs	#376	 ; -> 0xfffffff0086fcc6c __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x29c
fffffff0086fcaf8: sub	w8, w23, #1                     ; =1
fffffff0086fcafc: cmp	w8, #9                          ; =9
fffffff0086fcb00: b.hs	#468	 ; -> 0xfffffff0086fccd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x304
fffffff0086fcb04: cbz	x25, #568	 ; -> 0xfffffff0086fcd3c __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x36c
fffffff0086fcb08: cmp	w20, #4                         ; =4
fffffff0086fcb0c: b.hi	#560	 ; -> 0xfffffff0086fcd3c __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x36c
fffffff0086fcb10: stp	x20, x26, [x29, #-128]
fffffff0086fcb14: stp	x25, x24, [x29, #-112]
fffffff0086fcb18: stur	x23, [x29, #-96]
fffffff0086fcb1c: stp	x21, x22, [sp, #128]
fffffff0086fcb20: mov	x28, #0
fffffff0086fcb24: add	x20, x19, #14, lsl #12          ; =57344
fffffff0086fcb28: add	x23, x19, #8                    ; =8
fffffff0086fcb2c: mov	w8, #59528
fffffff0086fcb30: add	x25, x19, x8
fffffff0086fcb34: mov	w26, #1240
fffffff0086fcb38: mov	x24, #0
fffffff0086fcb3c: add	x8, x28, x28, lsl #1
fffffff0086fcb40: lsl	x22, x8, #2
fffffff0086fcb44: add	x27, x25, x28, lsl #5
fffffff0086fcb48: mov	w21, #12
fffffff0086fcb4c: add	x8, x24, x22
fffffff0086fcb50: mul	x8, x8, x26
fffffff0086fcb54: add	x1, x23, x8
fffffff0086fcb58: str	wzr, [x1, #24]
fffffff0086fcb5c: mov	x0, x27
fffffff0086fcb60: bl	#-1585776	 ; -> 0xfffffff0085798f0 _AVE_DLList_Reverse+0x134
fffffff0086fcb64: add	x24, x24, #1                    ; =1
fffffff0086fcb68: subs	x21, x21, #1                    ; =1
fffffff0086fcb6c: b.ne	#-32	 ; -> 0xfffffff0086fcb4c __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x17c
fffffff0086fcb70: add	x28, x28, #1                    ; =1
fffffff0086fcb74: cmp	x28, #4                         ; =4
fffffff0086fcb78: b.ne	#-64	 ; -> 0xfffffff0086fcb38 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x168
fffffff0086fcb7c: ldr	x22, [sp, #136]
fffffff0086fcb80: str	w22, [x20, #2312]
fffffff0086fcb84: ldp	x8, x9, [x29, #-104]
fffffff0086fcb88: str	w9, [x20, #2332]
fffffff0086fcb8c: str	w8, [x20, #2336]
fffffff0086fcb90: mov	x8, #-1
fffffff0086fcb94: str	x8, [x20, #2344]
fffffff0086fcb98: ldp	x8, x1, [x29, #-120]
fffffff0086fcb9c: str	w8, [x20, #2872]
fffffff0086fcba0: add	x8, x20, #2840                  ; =2840
fffffff0086fcba4: movi	v0.2d, #0000000000000000
fffffff0086fcba8: str	q0, [x8]
fffffff0086fcbac: add	x8, x20, #2856                  ; =2856
fffffff0086fcbb0: adrp	x9, #-21135360
fffffff0086fcbb4: ldr	q0, [x9, #2800]
fffffff0086fcbb8: str	q0, [x8]
fffffff0086fcbbc: ldur	x8, [x29, #-128]
fffffff0086fcbc0: lsl	w2, w8, #2
fffffff0086fcbc4: mov	w8, #59660
fffffff0086fcbc8: add	x0, x19, x8
fffffff0086fcbcc: bl	#259308	 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
fffffff0086fcbd0: mov	x23, #0
fffffff0086fcbd4: mov	w8, #59704
fffffff0086fcbd8: add	x25, x19, x8
fffffff0086fcbdc: mov	w26, #60152
fffffff0086fcbe0: mov	w24, #8
fffffff0086fcbe4: ldr	x21, [sp, #128]
fffffff0086fcbe8: lsl	x8, x23, #6
fffffff0086fcbec: sub	x8, x8, x23, lsl #3
fffffff0086fcbf0: add	x28, x25, x8
fffffff0086fcbf4: mov	x0, x19
fffffff0086fcbf8: mov	x1, #0
fffffff0086fcbfc: mov	w2, #3
fffffff0086fcc00: mov	x3, x28
fffffff0086fcc04: bl	#1384	 ; -> 0xfffffff0086fd16c __ZN9AVE_SVERC25InitBitAllocateRatioArrayEx23_E_AVE_SVERC_Motion_LvlP26_S_AVE_SVERC_BitRatio_Info
fffffff0086fcc08: cbnz	w0, #572	 ; -> 0xfffffff0086fce44 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x474
fffffff0086fcc0c: add	x0, x19, x26
fffffff0086fcc10: mov	x1, x28
fffffff0086fcc14: bl	#-1585956	 ; -> 0xfffffff0085798f0 _AVE_DLList_Reverse+0x134
fffffff0086fcc18: add	x23, x23, #1                    ; =1
fffffff0086fcc1c: subs	x24, x24, #1                    ; =1
fffffff0086fcc20: b.ne	#-56	 ; -> 0xfffffff0086fcbe8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x218
fffffff0086fcc24: mov	x20, #0
fffffff0086fcc28: mov	w23, #22456
fffffff0086fcc2c: movk	w23, #1, lsl #16
fffffff0086fcc30: mov	w8, #60224
fffffff0086fcc34: add	x24, x19, x8
fffffff0086fcc38: mov	w22, #3
fffffff0086fcc3c: mov	w25, #9256
fffffff0086fcc40: mul	x8, x20, x25
fffffff0086fcc44: add	x1, x24, x8
fffffff0086fcc48: add	x0, x19, x23
fffffff0086fcc4c: bl	#-1586012	 ; -> 0xfffffff0085798f0 _AVE_DLList_Reverse+0x134
fffffff0086fcc50: add	x20, x20, #1                    ; =1
fffffff0086fcc54: subs	x22, x22, #1                    ; =1
fffffff0086fcc58: b.ne	#-24	 ; -> 0xfffffff0086fcc40 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x270
fffffff0086fcc5c: mov	w27, #0
fffffff0086fcc60: str	x21, [x19]
fffffff0086fcc64: ldr	x22, [sp, #136]
fffffff0086fcc68: b	#632	 ; -> 0xfffffff0086fcee0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x510
fffffff0086fcc6c: mov	w0, #227
fffffff0086fcc70: mov	w1, #4
fffffff0086fcc74: bl	#-418808	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fcc78: cbz	w0, #860	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fcc7c: mov	w0, #227
fffffff0086fcc80: bl	#-418748	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fcc84: mov	x28, x0
fffffff0086fcc88: bl	#65476	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fcc8c: mov	x27, x0
fffffff0086fcc90: mov	w0, #4
fffffff0086fcc94: bl	#-418712	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fcc98: mov	x8, x20
fffffff0086fcc9c: cbz	w28, #308	 ; -> 0xfffffff0086fcdd0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x400
fffffff0086fcca0: stp	x25, x8, [sp, #104]
fffffff0086fcca4: mov	x8, x26
fffffff0086fcca8: str	x8, [sp, #96]
fffffff0086fccac: mov	x8, x24
fffffff0086fccb0: mov	x9, x23
fffffff0086fccb4: stp	x9, x8, [sp, #80]
fffffff0086fccb8: mov	x8, x22
fffffff0086fccbc: adrp	x9, #-20869120
fffffff0086fccc0: add	x9, x9, #679                    ; =679
fffffff0086fccc4: stp	x21, x8, [sp, #64]
fffffff0086fccc8: stp	x9, x19, [sp, #48]
fffffff0086fcccc: mov	w8, #192
fffffff0086fccd0: b	#208	 ; -> 0xfffffff0086fcda0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x3d0
fffffff0086fccd4: mov	w0, #227
fffffff0086fccd8: mov	w1, #4
fffffff0086fccdc: bl	#-418912	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fcce0: cbz	w0, #756	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fcce4: mov	w0, #227
fffffff0086fcce8: bl	#-418852	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fccec: mov	x28, x0
fffffff0086fccf0: bl	#65372	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fccf4: mov	x27, x0
fffffff0086fccf8: mov	w0, #4
fffffff0086fccfc: bl	#-418816	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fcd00: mov	x8, x20
fffffff0086fcd04: cbz	w28, #492	 ; -> 0xfffffff0086fcef0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x520
fffffff0086fcd08: stp	x25, x8, [sp, #104]
fffffff0086fcd0c: mov	x8, x26
fffffff0086fcd10: str	x8, [sp, #96]
fffffff0086fcd14: mov	x8, x24
fffffff0086fcd18: mov	x9, x23
fffffff0086fcd1c: stp	x9, x8, [sp, #80]
fffffff0086fcd20: mov	x8, x22
fffffff0086fcd24: adrp	x9, #-20869120
fffffff0086fcd28: add	x9, x9, #707                    ; =707
fffffff0086fcd2c: stp	x21, x8, [sp, #64]
fffffff0086fcd30: stp	x9, x19, [sp, #48]
fffffff0086fcd34: mov	w8, #198
fffffff0086fcd38: b	#104	 ; -> 0xfffffff0086fcda0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x3d0
fffffff0086fcd3c: mov	w0, #227
fffffff0086fcd40: mov	w1, #4
fffffff0086fcd44: bl	#-419016	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fcd48: cbz	w0, #652	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fcd4c: mov	w0, #227
fffffff0086fcd50: bl	#-418956	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fcd54: mov	x28, x0
fffffff0086fcd58: bl	#65268	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fcd5c: mov	x27, x0
fffffff0086fcd60: mov	w0, #4
fffffff0086fcd64: bl	#-418920	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fcd68: mov	x8, x20
fffffff0086fcd6c: cbz	w28, #504	 ; -> 0xfffffff0086fcf64 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x594
fffffff0086fcd70: stp	x25, x8, [sp, #104]
fffffff0086fcd74: mov	x8, x26
fffffff0086fcd78: str	x8, [sp, #96]
fffffff0086fcd7c: mov	x8, x24
fffffff0086fcd80: mov	x9, x23
fffffff0086fcd84: stp	x9, x8, [sp, #80]
fffffff0086fcd88: mov	x8, x22
fffffff0086fcd8c: adrp	x9, #-20869120
fffffff0086fcd90: add	x9, x9, #765                    ; =765
fffffff0086fcd94: stp	x21, x8, [sp, #64]
fffffff0086fcd98: stp	x9, x19, [sp, #48]
fffffff0086fcd9c: mov	w8, #204
fffffff0086fcda0: adrp	x9, #-21123072
fffffff0086fcda4: add	x9, x9, #1692                   ; =1692
fffffff0086fcda8: stp	x9, x8, [sp, #32]
fffffff0086fcdac: adrp	x8, #-20865024
fffffff0086fcdb0: add	x8, x8, #449                    ; =449
fffffff0086fcdb4: stp	x0, x8, [sp, #16]
fffffff0086fcdb8: mov	w8, #227
fffffff0086fcdbc: adrp	x0, #-20869120
fffffff0086fcdc0: add	x0, x0, #602                    ; =602
fffffff0086fcdc4: stp	x27, x8, [sp]
fffffff0086fcdc8: bl	#258848	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086fcdcc: b	#520	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fcdd0: stp	x25, x8, [sp, #104]
fffffff0086fcdd4: mov	x8, x26
fffffff0086fcdd8: str	x8, [sp, #96]
fffffff0086fcddc: mov	x8, x24
fffffff0086fcde0: mov	x9, x23
fffffff0086fcde4: stp	x9, x8, [sp, #80]
fffffff0086fcde8: mov	x8, x22
fffffff0086fcdec: stp	x21, x8, [sp, #64]
fffffff0086fcdf0: adrp	x8, #-20869120
fffffff0086fcdf4: add	x8, x8, #679                    ; =679
fffffff0086fcdf8: stp	x8, x19, [sp, #48]
fffffff0086fcdfc: mov	w8, #192
fffffff0086fce00: adrp	x9, #-21123072
fffffff0086fce04: add	x9, x9, #1692                   ; =1692
fffffff0086fce08: stp	x9, x8, [sp, #32]
fffffff0086fce0c: adrp	x8, #-20865024
fffffff0086fce10: add	x8, x8, #449                    ; =449
fffffff0086fce14: stp	x0, x8, [sp, #16]
fffffff0086fce18: mov	w8, #227
fffffff0086fce1c: adrp	x3, #-20496384
fffffff0086fce20: add	x3, x3, #3331                   ; =3331
fffffff0086fce24: stp	x27, x8, [sp]
fffffff0086fce28: adrp	x0, #-21434368
fffffff0086fce2c: add	x0, x0, #2064                   ; =2064
fffffff0086fce30: adrp	x1, #-9220096
fffffff0086fce34: ldr	x1, [x1, #1024]
fffffff0086fce38: mov	w2, #0
fffffff0086fce3c: bl	#258508	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fce40: b	#404	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fce44: mov	x27, x0
fffffff0086fce48: mov	w0, #227
fffffff0086fce4c: mov	w1, #4
fffffff0086fce50: bl	#-419284	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fce54: cbz	w0, #140	 ; -> 0xfffffff0086fcee0 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x510
fffffff0086fce58: mov	w0, #227
fffffff0086fce5c: bl	#-419224	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fce60: mov	x28, x0
fffffff0086fce64: bl	#65000	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fce68: str	x0, [sp, #120]
fffffff0086fce6c: mov	w0, #4
fffffff0086fce70: bl	#-419188	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fce74: ldr	w8, [x20, #2312]
fffffff0086fce78: ldr	w9, [x20, #2332]
fffffff0086fce7c: ldp	x24, x23, [x29, #-104]
fffffff0086fce80: ldp	x26, x25, [x29, #-120]
fffffff0086fce84: cbz	w28, #632	 ; -> 0xfffffff0086fd0fc __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x72c
fffffff0086fce88: mov	w10, #3
fffffff0086fce8c: stp	x10, x27, [sp, #88]
fffffff0086fce90: stp	x8, x9, [sp, #72]
fffffff0086fce94: adrp	x9, #-21118976
fffffff0086fce98: add	x10, x9, #2322                  ; =2322
fffffff0086fce9c: stp	x19, x21, [sp, #56]
fffffff0086fcea0: mov	w8, #237
fffffff0086fcea4: adrp	x9, #-21123072
fffffff0086fcea8: add	x9, x9, #1692                   ; =1692
fffffff0086fceac: stp	x8, x10, [sp, #40]
fffffff0086fceb0: adrp	x8, #-20865024
fffffff0086fceb4: add	x8, x8, #449                    ; =449
fffffff0086fceb8: stp	x8, x9, [sp, #24]
fffffff0086fcebc: str	x0, [sp, #16]
fffffff0086fcec0: mov	w8, #227
fffffff0086fcec4: adrp	x0, #-20869120
fffffff0086fcec8: add	x0, x0, #847                    ; =847
fffffff0086fcecc: str	x8, [sp, #8]
fffffff0086fced0: ldr	x8, [sp, #120]
fffffff0086fced4: str	x8, [sp]
fffffff0086fced8: bl	#258576	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086fcedc: b	#12	 ; -> 0xfffffff0086fcee8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x518
fffffff0086fcee0: ldp	x24, x23, [x29, #-104]
fffffff0086fcee4: ldp	x26, x25, [x29, #-120]
fffffff0086fcee8: ldur	x20, [x29, #-128]
fffffff0086fceec: b	#236	 ; -> 0xfffffff0086fcfd8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x608
fffffff0086fcef0: stp	x25, x8, [sp, #104]
fffffff0086fcef4: mov	x8, x26
fffffff0086fcef8: str	x8, [sp, #96]
fffffff0086fcefc: mov	x8, x24
fffffff0086fcf00: mov	x9, x23
fffffff0086fcf04: stp	x9, x8, [sp, #80]
fffffff0086fcf08: mov	x8, x22
fffffff0086fcf0c: stp	x21, x8, [sp, #64]
fffffff0086fcf10: adrp	x8, #-20869120
fffffff0086fcf14: add	x8, x8, #707                    ; =707
fffffff0086fcf18: stp	x8, x19, [sp, #48]
fffffff0086fcf1c: mov	w8, #198
fffffff0086fcf20: adrp	x9, #-21123072
fffffff0086fcf24: add	x9, x9, #1692                   ; =1692
fffffff0086fcf28: stp	x9, x8, [sp, #32]
fffffff0086fcf2c: adrp	x8, #-20865024
fffffff0086fcf30: add	x8, x8, #449                    ; =449
fffffff0086fcf34: stp	x0, x8, [sp, #16]
fffffff0086fcf38: mov	w8, #227
fffffff0086fcf3c: adrp	x3, #-20496384
fffffff0086fcf40: add	x3, x3, #3407                   ; =3407
fffffff0086fcf44: stp	x27, x8, [sp]
fffffff0086fcf48: adrp	x0, #-21434368
fffffff0086fcf4c: add	x0, x0, #2064                   ; =2064
fffffff0086fcf50: adrp	x1, #-9220096
fffffff0086fcf54: ldr	x1, [x1, #1024]
fffffff0086fcf58: mov	w2, #0
fffffff0086fcf5c: bl	#258220	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fcf60: b	#116	 ; -> 0xfffffff0086fcfd4 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x604
fffffff0086fcf64: stp	x25, x8, [sp, #104]
fffffff0086fcf68: mov	x8, x26
fffffff0086fcf6c: str	x8, [sp, #96]
fffffff0086fcf70: mov	x8, x24
fffffff0086fcf74: mov	x9, x23
fffffff0086fcf78: stp	x9, x8, [sp, #80]
fffffff0086fcf7c: mov	x8, x22
fffffff0086fcf80: stp	x21, x8, [sp, #64]
fffffff0086fcf84: adrp	x8, #-20869120
fffffff0086fcf88: add	x8, x8, #765                    ; =765
fffffff0086fcf8c: stp	x8, x19, [sp, #48]
fffffff0086fcf90: mov	w8, #204
fffffff0086fcf94: adrp	x9, #-21123072
fffffff0086fcf98: add	x9, x9, #1692                   ; =1692
fffffff0086fcf9c: stp	x9, x8, [sp, #32]
fffffff0086fcfa0: adrp	x8, #-20865024
fffffff0086fcfa4: add	x8, x8, #449                    ; =449
fffffff0086fcfa8: stp	x0, x8, [sp, #16]
fffffff0086fcfac: mov	w8, #227
fffffff0086fcfb0: adrp	x3, #-20496384
fffffff0086fcfb4: add	x3, x3, #3483                   ; =3483
fffffff0086fcfb8: stp	x27, x8, [sp]
fffffff0086fcfbc: adrp	x0, #-21434368
fffffff0086fcfc0: add	x0, x0, #2064                   ; =2064
fffffff0086fcfc4: adrp	x1, #-9220096
fffffff0086fcfc8: ldr	x1, [x1, #1024]
fffffff0086fcfcc: mov	w2, #0
fffffff0086fcfd0: bl	#258104	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fcfd4: mov	w27, #-1001
fffffff0086fcfd8: mov	w0, #227
fffffff0086fcfdc: mov	w1, #6
fffffff0086fcfe0: bl	#-419684	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086fcfe4: cbz	w0, #244	 ; -> 0xfffffff0086fd0d8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x708
fffffff0086fcfe8: mov	x28, x21
fffffff0086fcfec: mov	x21, x20
fffffff0086fcff0: mov	w0, #227
fffffff0086fcff4: bl	#-419632	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086fcff8: mov	x20, x0
fffffff0086fcffc: bl	#64592	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086fd000: stur	x0, [x29, #-96]
fffffff0086fd004: mov	w0, #6
fffffff0086fd008: bl	#-419596	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086fd00c: mov	x8, x27
fffffff0086fd010: mov	x9, x21
fffffff0086fd014: cbz	w20, #92	 ; -> 0xfffffff0086fd070 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x6a0
fffffff0086fd018: stp	x9, x8, [sp, #96]
fffffff0086fd01c: mov	x8, x26
fffffff0086fd020: stp	x8, x25, [sp, #80]
fffffff0086fd024: mov	x8, x24
fffffff0086fd028: mov	x9, x23
fffffff0086fd02c: stp	x9, x8, [sp, #64]
fffffff0086fd030: mov	x8, x22
fffffff0086fd034: stp	x28, x8, [sp, #48]
fffffff0086fd038: adrp	x8, #-21127168
fffffff0086fd03c: add	x8, x8, #1692                   ; =1692
fffffff0086fd040: stp	x8, x19, [sp, #32]
fffffff0086fd044: adrp	x8, #-20869120
fffffff0086fd048: add	x8, x8, #449                    ; =449
fffffff0086fd04c: stp	x0, x8, [sp, #16]
fffffff0086fd050: mov	w8, #227
fffffff0086fd054: adrp	x0, #-20873216
fffffff0086fd058: add	x0, x0, #941                    ; =941
fffffff0086fd05c: str	x8, [sp, #8]
fffffff0086fd060: ldur	x8, [x29, #-96]
fffffff0086fd064: str	x8, [sp]
fffffff0086fd068: bl	#258176	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086fd06c: b	#108	 ; -> 0xfffffff0086fd0d8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x708
fffffff0086fd070: stp	x9, x8, [sp, #96]
fffffff0086fd074: mov	x8, x26
fffffff0086fd078: stp	x8, x25, [sp, #80]
fffffff0086fd07c: mov	x8, x24
fffffff0086fd080: mov	x9, x23
fffffff0086fd084: stp	x9, x8, [sp, #64]
fffffff0086fd088: mov	x8, x22
fffffff0086fd08c: stp	x28, x8, [sp, #48]
fffffff0086fd090: adrp	x8, #-21127168
fffffff0086fd094: add	x8, x8, #1692                   ; =1692
fffffff0086fd098: stp	x8, x19, [sp, #32]
fffffff0086fd09c: adrp	x8, #-20869120
fffffff0086fd0a0: add	x8, x8, #449                    ; =449
fffffff0086fd0a4: stp	x0, x8, [sp, #16]
fffffff0086fd0a8: mov	w8, #227
fffffff0086fd0ac: adrp	x3, #-20500480
fffffff0086fd0b0: add	x3, x3, #3652                   ; =3652
fffffff0086fd0b4: str	x8, [sp, #8]
fffffff0086fd0b8: ldur	x8, [x29, #-96]
fffffff0086fd0bc: str	x8, [sp]
fffffff0086fd0c0: adrp	x0, #-21438464
fffffff0086fd0c4: add	x0, x0, #2064                   ; =2064
fffffff0086fd0c8: adrp	x1, #-9224192
fffffff0086fd0cc: ldr	x1, [x1, #1024]
fffffff0086fd0d0: mov	w2, #0
fffffff0086fd0d4: bl	#257844	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fd0d8: mov	x0, x27
fffffff0086fd0dc: ldp	x29, x30, [sp, #272]
fffffff0086fd0e0: ldp	x20, x19, [sp, #256]
fffffff0086fd0e4: ldp	x22, x21, [sp, #240]
fffffff0086fd0e8: ldp	x24, x23, [sp, #224]
fffffff0086fd0ec: ldp	x26, x25, [sp, #208]
fffffff0086fd0f0: ldp	x28, x27, [sp, #192]
fffffff0086fd0f4: add	sp, sp, #288                    ; =288
fffffff0086fd0f8: retab
fffffff0086fd0fc: mov	x10, x27
fffffff0086fd100: str	x10, [sp, #96]
fffffff0086fd104: mov	w10, #3
fffffff0086fd108: stp	x9, x10, [sp, #80]
fffffff0086fd10c: stp	x21, x8, [sp, #64]
fffffff0086fd110: adrp	x8, #-21123072
fffffff0086fd114: add	x8, x8, #2322                   ; =2322
fffffff0086fd118: stp	x8, x19, [sp, #48]
fffffff0086fd11c: mov	w8, #237
fffffff0086fd120: adrp	x9, #-21127168
fffffff0086fd124: add	x9, x9, #1692                   ; =1692
fffffff0086fd128: stp	x9, x8, [sp, #32]
fffffff0086fd12c: adrp	x8, #-20869120
fffffff0086fd130: add	x8, x8, #449                    ; =449
fffffff0086fd134: stp	x0, x8, [sp, #16]
fffffff0086fd138: mov	w8, #227
fffffff0086fd13c: adrp	x3, #-20500480
fffffff0086fd140: add	x3, x3, #3559                   ; =3559
fffffff0086fd144: str	x8, [sp, #8]
fffffff0086fd148: ldr	x8, [sp, #120]
fffffff0086fd14c: str	x8, [sp]
fffffff0086fd150: adrp	x0, #-21438464
fffffff0086fd154: add	x0, x0, #2064                   ; =2064
fffffff0086fd158: adrp	x1, #-9224192
fffffff0086fd15c: ldr	x1, [x1, #1024]
fffffff0086fd160: mov	w2, #0
fffffff0086fd164: bl	#257700	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086fd168: b	#-640	 ; -> 0xfffffff0086fcee8 __ZN9AVE_SVERC4InitEyi14_E_AVE_GOPModeiiPii+0x518

