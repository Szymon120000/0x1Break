0xfffffff00872344c: hint	#34
0xfffffff008723450: pacibsp
0xfffffff008723454: sub	sp, sp, #176                    ; =176
0xfffffff008723458: stp	x26, x25, [sp, #96]
0xfffffff00872345c: stp	x24, x23, [sp, #112]
0xfffffff008723460: stp	x22, x21, [sp, #128]
0xfffffff008723464: stp	x20, x19, [sp, #144]
0xfffffff008723468: stp	x29, x30, [sp, #160]
0xfffffff00872346c: add	x29, sp, #160                   ; =160
0xfffffff008723470: mov	x21, x2
0xfffffff008723474: mov	x20, x1
0xfffffff008723478: mov	x19, x0
0xfffffff00872347c: mov	w0, #81
0xfffffff008723480: mov	w1, #6
0xfffffff008723484: bl	#-576520 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723488: cbz	w0, #92 ; -> 0xfffffff0087234e4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x98
0xfffffff00872348c: mov	w0, #81
0xfffffff008723490: bl	#-576460 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723494: mov	x23, x0
0xfffffff008723498: bl	#-92236 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00872349c: mov	x22, x0
0xfffffff0087234a0: mov	w0, #6
0xfffffff0087234a4: bl	#-576424 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087234a8: ldr	x8, [x19, #248]
0xfffffff0087234ac: cbz	w23, #372 ; -> 0xfffffff008723620 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x1d4
0xfffffff0087234b0: stp	x20, x21, [sp, #56]
0xfffffff0087234b4: stp	x19, x8, [sp, #40]
0xfffffff0087234b8: adrp	x8, #-21090304
0xfffffff0087234bc: add	x9, x8, #2575                   ; =2575
0xfffffff0087234c0: adrp	x8, #-21000192
0xfffffff0087234c4: add	x8, x8, #610                    ; =610
0xfffffff0087234c8: stp	x8, x9, [sp, #24]
0xfffffff0087234cc: str	x0, [sp, #16]
0xfffffff0087234d0: mov	w8, #81
0xfffffff0087234d4: adrp	x0, #-21250048
0xfffffff0087234d8: add	x0, x0, #423                    ; =423
0xfffffff0087234dc: stp	x22, x8, [sp]
0xfffffff0087234e0: bl	#101384 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087234e4: cbz	x20, #392 ; -> 0xfffffff00872366c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x220
0xfffffff0087234e8: cbz	x21, #388 ; -> 0xfffffff00872366c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x220
0xfffffff0087234ec: ldr	x8, [x19, #216]
0xfffffff0087234f0: cbz	x8, #168 ; -> 0xfffffff008723598 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x14c
0xfffffff0087234f4: ldr	x8, [x19, #256]
0xfffffff0087234f8: cbz	x8, #160 ; -> 0xfffffff008723598 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x14c
0xfffffff0087234fc: ldr	x8, [x19, #352]
0xfffffff008723500: cbz	x8, #152 ; -> 0xfffffff008723598 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x14c
0xfffffff008723504: ldp	w0, w1, [x19, #240]
0xfffffff008723508: mov	x2, x20
0xfffffff00872350c: bl	#-21924 ; -> 0xfffffff00871df68 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start
0xfffffff008723510: cbz	w0, #888 ; -> 0xfffffff008723888 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x43c
0xfffffff008723514: mov	x22, x0
0xfffffff008723518: mov	w23, #4
0xfffffff00872351c: mov	w0, #81
0xfffffff008723520: mov	w1, #4
0xfffffff008723524: bl	#-576680 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723528: cbz	w0, #648 ; -> 0xfffffff0087237b0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x364
0xfffffff00872352c: mov	w0, #81
0xfffffff008723530: bl	#-576620 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723534: mov	x24, x0
0xfffffff008723538: bl	#-92396 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00872353c: mov	x23, x0
0xfffffff008723540: mov	w0, #4
0xfffffff008723544: bl	#-576584 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723548: ldr	x8, [x19, #248]
0xfffffff00872354c: cbz	w24, #972 ; -> 0xfffffff008723918 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x4cc
0xfffffff008723550: stp	x21, x22, [sp, #80]
0xfffffff008723554: adrp	x9, #-21278720
0xfffffff008723558: add	x9, x9, #2322                   ; =2322
0xfffffff00872355c: stp	x8, x20, [sp, #64]
0xfffffff008723560: stp	x9, x19, [sp, #48]
0xfffffff008723564: mov	w8, #1776
0xfffffff008723568: adrp	x9, #-21090304
0xfffffff00872356c: add	x9, x9, #2575                   ; =2575
0xfffffff008723570: stp	x9, x8, [sp, #32]
0xfffffff008723574: adrp	x8, #-21000192
0xfffffff008723578: add	x8, x8, #610                    ; =610
0xfffffff00872357c: stp	x0, x8, [sp, #16]
0xfffffff008723580: mov	w8, #81
0xfffffff008723584: adrp	x0, #-20996096
0xfffffff008723588: add	x0, x0, #146                    ; =146
0xfffffff00872358c: stp	x23, x8, [sp]
0xfffffff008723590: bl	#101208 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723594: b	#992 ; -> 0xfffffff008723974 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x528
0xfffffff008723598: mov	w23, #4
0xfffffff00872359c: mov	w0, #81
0xfffffff0087235a0: mov	w1, #4
0xfffffff0087235a4: bl	#-576808 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087235a8: cbz	w0, #516 ; -> 0xfffffff0087237ac __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x360
0xfffffff0087235ac: mov	w0, #81
0xfffffff0087235b0: bl	#-576748 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087235b4: mov	x23, x0
0xfffffff0087235b8: bl	#-92524 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087235bc: mov	x22, x0
0xfffffff0087235c0: mov	w0, #4
0xfffffff0087235c4: bl	#-576712 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087235c8: ldr	x9, [x19, #216]
0xfffffff0087235cc: ldp	x8, x10, [x19, #248]
0xfffffff0087235d0: ldr	x11, [x19, #352]
0xfffffff0087235d4: cbz	w23, #380 ; -> 0xfffffff008723750 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x304
0xfffffff0087235d8: stp	x10, x11, [sp, #80]
0xfffffff0087235dc: adrp	x10, #-20996096
0xfffffff0087235e0: add	x10, x10, #654                  ; =654
0xfffffff0087235e4: stp	x8, x9, [sp, #64]
0xfffffff0087235e8: stp	x10, x19, [sp, #48]
0xfffffff0087235ec: mov	w8, #1771
0xfffffff0087235f0: adrp	x9, #-21090304
0xfffffff0087235f4: add	x9, x9, #2575                   ; =2575
0xfffffff0087235f8: stp	x9, x8, [sp, #32]
0xfffffff0087235fc: adrp	x8, #-21000192
0xfffffff008723600: add	x8, x8, #610                    ; =610
0xfffffff008723604: stp	x0, x8, [sp, #16]
0xfffffff008723608: mov	w8, #81
0xfffffff00872360c: adrp	x0, #-20996096
0xfffffff008723610: add	x0, x0, #442                    ; =442
0xfffffff008723614: stp	x22, x8, [sp]
0xfffffff008723618: bl	#101072 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00872361c: b	#396 ; -> 0xfffffff0087237a8 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x35c
0xfffffff008723620: stp	x20, x21, [sp, #56]
0xfffffff008723624: stp	x19, x8, [sp, #40]
0xfffffff008723628: adrp	x8, #-21090304
0xfffffff00872362c: add	x9, x8, #2575                   ; =2575
0xfffffff008723630: adrp	x8, #-21000192
0xfffffff008723634: add	x8, x8, #610                    ; =610
0xfffffff008723638: stp	x8, x9, [sp, #24]
0xfffffff00872363c: mov	w8, #81
0xfffffff008723640: stp	x8, x0, [sp, #8]
0xfffffff008723644: str	x22, [sp]
0xfffffff008723648: adrp	x0, #-21594112
0xfffffff00872364c: add	x0, x0, #2064                   ; =2064
0xfffffff008723650: adrp	x1, #-9379840
0xfffffff008723654: ldr	x1, [x1, #1024]
0xfffffff008723658: adrp	x3, #-20623360
0xfffffff00872365c: add	x3, x3, #3355                   ; =3355
0xfffffff008723660: mov	w2, #0
0xfffffff008723664: bl	#100772 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723668: cbnz	x20, #-384 ; -> 0xfffffff0087234e8 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x9c
0xfffffff00872366c: mov	w23, #4
0xfffffff008723670: mov	w0, #81
0xfffffff008723674: mov	w1, #4
0xfffffff008723678: bl	#-577020 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00872367c: cbz	w0, #204 ; -> 0xfffffff008723748 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2fc
0xfffffff008723680: mov	w0, #81
0xfffffff008723684: bl	#-576960 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723688: mov	x23, x0
0xfffffff00872368c: bl	#-92736 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723690: mov	x22, x0
0xfffffff008723694: mov	w0, #4
0xfffffff008723698: bl	#-576924 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00872369c: ldr	x8, [x19, #248]
0xfffffff0087236a0: cbz	w23, #76 ; -> 0xfffffff0087236ec __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2a0
0xfffffff0087236a4: stp	x20, x21, [sp, #72]
0xfffffff0087236a8: adrp	x9, #-20996096
0xfffffff0087236ac: add	x10, x9, #112                   ; =112
0xfffffff0087236b0: stp	x19, x8, [sp, #56]
0xfffffff0087236b4: mov	w8, #1766
0xfffffff0087236b8: adrp	x9, #-21090304
0xfffffff0087236bc: add	x9, x9, #2575                   ; =2575
0xfffffff0087236c0: stp	x8, x10, [sp, #40]
0xfffffff0087236c4: adrp	x8, #-21000192
0xfffffff0087236c8: add	x8, x8, #610                    ; =610
0xfffffff0087236cc: stp	x8, x9, [sp, #24]
0xfffffff0087236d0: str	x0, [sp, #16]
0xfffffff0087236d4: mov	w8, #81
0xfffffff0087236d8: adrp	x0, #-21102592
0xfffffff0087236dc: add	x0, x0, #3849                   ; =3849
0xfffffff0087236e0: stp	x22, x8, [sp]
0xfffffff0087236e4: bl	#100868 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087236e8: b	#92 ; -> 0xfffffff008723744 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2f8
0xfffffff0087236ec: stp	x20, x21, [sp, #72]
0xfffffff0087236f0: stp	x19, x8, [sp, #56]
0xfffffff0087236f4: adrp	x8, #-20996096
0xfffffff0087236f8: add	x10, x8, #112                   ; =112
0xfffffff0087236fc: mov	w8, #1766
0xfffffff008723700: adrp	x9, #-21090304
0xfffffff008723704: add	x9, x9, #2575                   ; =2575
0xfffffff008723708: stp	x8, x10, [sp, #40]
0xfffffff00872370c: adrp	x8, #-21000192
0xfffffff008723710: add	x8, x8, #610                    ; =610
0xfffffff008723714: stp	x8, x9, [sp, #24]
0xfffffff008723718: mov	w8, #81
0xfffffff00872371c: adrp	x3, #-20623360
0xfffffff008723720: add	x3, x3, #3398                   ; =3398
0xfffffff008723724: stp	x8, x0, [sp, #8]
0xfffffff008723728: str	x22, [sp]
0xfffffff00872372c: adrp	x0, #-21594112
0xfffffff008723730: add	x0, x0, #2064                   ; =2064
0xfffffff008723734: adrp	x1, #-9379840
0xfffffff008723738: ldr	x1, [x1, #1024]
0xfffffff00872373c: mov	w2, #0
0xfffffff008723740: bl	#100552 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723744: mov	w23, #4
0xfffffff008723748: mov	w22, #-1001
0xfffffff00872374c: b	#100 ; -> 0xfffffff0087237b0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x364
0xfffffff008723750: stp	x10, x11, [sp, #80]
0xfffffff008723754: stp	x8, x9, [sp, #64]
0xfffffff008723758: adrp	x8, #-20996096
0xfffffff00872375c: add	x8, x8, #654                    ; =654
0xfffffff008723760: stp	x8, x19, [sp, #48]
0xfffffff008723764: mov	w8, #1771
0xfffffff008723768: adrp	x9, #-21090304
0xfffffff00872376c: add	x9, x9, #2575                   ; =2575
0xfffffff008723770: stp	x9, x8, [sp, #32]
0xfffffff008723774: adrp	x8, #-21000192
0xfffffff008723778: add	x8, x8, #610                    ; =610
0xfffffff00872377c: stp	x0, x8, [sp, #16]
0xfffffff008723780: mov	w8, #81
0xfffffff008723784: adrp	x3, #-20623360
0xfffffff008723788: add	x3, x3, #3460                   ; =3460
0xfffffff00872378c: stp	x22, x8, [sp]
0xfffffff008723790: adrp	x0, #-21594112
0xfffffff008723794: add	x0, x0, #2064                   ; =2064
0xfffffff008723798: adrp	x1, #-9379840
0xfffffff00872379c: ldr	x1, [x1, #1024]
0xfffffff0087237a0: mov	w2, #0
0xfffffff0087237a4: bl	#100452 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0087237a8: mov	w23, #4
0xfffffff0087237ac: mov	w22, #-1011
0xfffffff0087237b0: mov	w0, #81
0xfffffff0087237b4: mov	x1, x23
0xfffffff0087237b8: bl	#-577340 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087237bc: cbz	w0, #172 ; -> 0xfffffff008723868 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x41c
0xfffffff0087237c0: mov	w0, #81
0xfffffff0087237c4: bl	#-577280 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087237c8: mov	x25, x0
0xfffffff0087237cc: bl	#-93056 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087237d0: mov	x24, x0
0xfffffff0087237d4: mov	x0, x23
0xfffffff0087237d8: bl	#-577244 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087237dc: ldr	x8, [x19, #248]
0xfffffff0087237e0: mov	x9, x22
0xfffffff0087237e4: cbz	w25, #60 ; -> 0xfffffff008723820 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3d4
0xfffffff0087237e8: stp	x21, x9, [sp, #64]
0xfffffff0087237ec: stp	x8, x20, [sp, #48]
0xfffffff0087237f0: adrp	x8, #-21090304
0xfffffff0087237f4: add	x8, x8, #2575                   ; =2575
0xfffffff0087237f8: stp	x8, x19, [sp, #32]
0xfffffff0087237fc: adrp	x8, #-21000192
0xfffffff008723800: add	x8, x8, #610                    ; =610
0xfffffff008723804: stp	x0, x8, [sp, #16]
0xfffffff008723808: mov	w8, #81
0xfffffff00872380c: adrp	x0, #-21102592
0xfffffff008723810: add	x0, x0, #3912                   ; =3912
0xfffffff008723814: stp	x24, x8, [sp]
0xfffffff008723818: bl	#100560 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00872381c: b	#76 ; -> 0xfffffff008723868 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x41c
0xfffffff008723820: stp	x21, x9, [sp, #64]
0xfffffff008723824: stp	x8, x20, [sp, #48]
0xfffffff008723828: adrp	x8, #-21090304
0xfffffff00872382c: add	x8, x8, #2575                   ; =2575
0xfffffff008723830: stp	x8, x19, [sp, #32]
0xfffffff008723834: adrp	x8, #-21000192
0xfffffff008723838: add	x8, x8, #610                    ; =610
0xfffffff00872383c: stp	x0, x8, [sp, #16]
0xfffffff008723840: mov	w8, #81
0xfffffff008723844: stp	x24, x8, [sp]
0xfffffff008723848: adrp	x0, #-21594112
0xfffffff00872384c: add	x0, x0, #2064                   ; =2064
0xfffffff008723850: adrp	x1, #-9379840
0xfffffff008723854: ldr	x1, [x1, #1024]
0xfffffff008723858: adrp	x3, #-20623360
0xfffffff00872385c: add	x3, x3, #3591                   ; =3591
0xfffffff008723860: mov	w2, #0
0xfffffff008723864: bl	#100260 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723868: mov	x0, x22
0xfffffff00872386c: ldp	x29, x30, [sp, #160]
0xfffffff008723870: ldp	x20, x19, [sp, #144]
0xfffffff008723874: ldp	x22, x21, [sp, #128]
0xfffffff008723878: ldp	x24, x23, [sp, #112]
0xfffffff00872387c: ldp	x26, x25, [sp, #96]
0xfffffff008723880: add	sp, sp, #176                    ; =176
0xfffffff008723884: retab
0xfffffff008723888: ldr	x0, [x19, #352]
0xfffffff00872388c: ldr	w2, [x20, #40]
0xfffffff008723890: add	x8, x20, #18, lsl #12           ; =73728
0xfffffff008723894: add	x8, x8, #3088                   ; =3088
0xfffffff008723898: ldr	w3, [x8]
0xfffffff00872389c: add	x1, x20, #24                    ; =24
0xfffffff0087238a0: add	x4, x20, #556                   ; =556
0xfffffff0087238a4: add	x5, x20, #832                   ; =832
0xfffffff0087238a8: add	x6, x20, #44                    ; =44
0xfffffff0087238ac: bl	#-1305636 ; -> 0xfffffff0085e4c88 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc
0xfffffff0087238b0: mov	x22, x0
0xfffffff0087238b4: ldr	x10, [x19, #352]
0xfffffff0087238b8: ldr	d0, [x10, #1456]
0xfffffff0087238bc: str	d0, [x21, #32]
0xfffffff0087238c0: ldr	w8, [x10, #728]
0xfffffff0087238c4: cmp	w8, #1                          ; =1
0xfffffff0087238c8: b.lt	#60 ; -> 0xfffffff008723904 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x4b8
0xfffffff0087238cc: mov	x9, #0
0xfffffff0087238d0: add	x10, x10, #736                  ; =736
0xfffffff0087238d4: add	x11, x21, #48                   ; =48
0xfffffff0087238d8: mov	w12, #120
0xfffffff0087238dc: mov	x13, #20
0xfffffff0087238e0: mov	w14, #4
0xfffffff0087238e4: madd	x15, x9, x12, x13
0xfffffff0087238e8: ldr	w15, [x10, x15]
0xfffffff0087238ec: add	x16, x9, x9, lsl #1
0xfffffff0087238f0: orr	x16, x14, x16, lsl #4
0xfffffff0087238f4: str	w15, [x11, x16]
0xfffffff0087238f8: add	x9, x9, #1                      ; =1
0xfffffff0087238fc: subs	x8, x8, #1                      ; =1
0xfffffff008723900: b.ne	#-28 ; -> 0xfffffff0087238e4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x498
0xfffffff008723904: cmp	w22, #0                         ; =0
0xfffffff008723908: mov	w8, #4
0xfffffff00872390c: mov	w9, #6
0xfffffff008723910: csel	w23, w9, w8, eq
0xfffffff008723914: b	#-356 ; -> 0xfffffff0087237b0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x364
0xfffffff008723918: mov	x9, x22
0xfffffff00872391c: stp	x21, x9, [sp, #80]
0xfffffff008723920: stp	x8, x20, [sp, #64]
0xfffffff008723924: adrp	x8, #-21278720
0xfffffff008723928: add	x8, x8, #2322                   ; =2322
0xfffffff00872392c: stp	x8, x19, [sp, #48]
0xfffffff008723930: mov	w8, #1776
0xfffffff008723934: adrp	x9, #-21090304
0xfffffff008723938: add	x9, x9, #2575                   ; =2575
0xfffffff00872393c: stp	x9, x8, [sp, #32]
0xfffffff008723940: adrp	x8, #-21000192
0xfffffff008723944: add	x8, x8, #610                    ; =610
0xfffffff008723948: stp	x0, x8, [sp, #16]
0xfffffff00872394c: mov	w8, #81
0xfffffff008723950: adrp	x3, #-20623360
0xfffffff008723954: add	x3, x3, #3520                   ; =3520
0xfffffff008723958: stp	x23, x8, [sp]
0xfffffff00872395c: adrp	x0, #-21594112
0xfffffff008723960: add	x0, x0, #2064                   ; =2064
0xfffffff008723964: adrp	x1, #-9379840
0xfffffff008723968: ldr	x1, [x1, #1024]
0xfffffff00872396c: mov	w2, #0
0xfffffff008723970: bl	#99992 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723974: mov	w23, #4
0xfffffff008723978: b	#-456 ; -> 0xfffffff0087237b0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x364
0xfffffff00872397c: hint	#34
0xfffffff008723980: pacibsp
0xfffffff008723984: sub	sp, sp, #208                    ; =208
0xfffffff008723988: stp	x28, x27, [sp, #112]
0xfffffff00872398c: stp	x26, x25, [sp, #128]
0xfffffff008723990: stp	x24, x23, [sp, #144]
0xfffffff008723994: stp	x22, x21, [sp, #160]
0xfffffff008723998: stp	x20, x19, [sp, #176]
0xfffffff00872399c: stp	x29, x30, [sp, #192]
0xfffffff0087239a0: add	x29, sp, #192                   ; =192
0xfffffff0087239a4: mov	x21, x2
0xfffffff0087239a8: mov	x20, x1
0xfffffff0087239ac: mov	x19, x0
0xfffffff0087239b0: mov	w0, #81
0xfffffff0087239b4: mov	w1, #8
0xfffffff0087239b8: bl	#-577852 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087239bc: cbz	w0, #156 ; -> 0xfffffff008723a58 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x60c
0xfffffff0087239c0: mov	w0, #81
0xfffffff0087239c4: bl	#-577792 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087239c8: mov	x23, x0
0xfffffff0087239cc: bl	#-93568 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087239d0: mov	x22, x0
0xfffffff0087239d4: mov	w0, #8
0xfffffff0087239d8: bl	#-577756 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087239dc: cbz	w23, #56 ; -> 0xfffffff008723a14 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x5c8
0xfffffff0087239e0: stp	x20, x21, [sp, #48]
0xfffffff0087239e4: adrp	x8, #-21000192
0xfffffff0087239e8: add	x8, x8, #1999                   ; =1999
0xfffffff0087239ec: stp	x8, x19, [sp, #32]
0xfffffff0087239f0: adrp	x8, #-21000192
0xfffffff0087239f4: add	x8, x8, #610                    ; =610
0xfffffff0087239f8: stp	x0, x8, [sp, #16]
0xfffffff0087239fc: mov	w8, #81
0xfffffff008723a00: adrp	x0, #-21168128
0xfffffff008723a04: add	x0, x0, #1015                   ; =1015
0xfffffff008723a08: stp	x22, x8, [sp]
0xfffffff008723a0c: bl	#100060 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723a10: b	#72 ; -> 0xfffffff008723a58 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x60c
0xfffffff008723a14: stp	x20, x21, [sp, #48]
0xfffffff008723a18: adrp	x8, #-21000192
0xfffffff008723a1c: add	x8, x8, #1999                   ; =1999
0xfffffff008723a20: stp	x8, x19, [sp, #32]
0xfffffff008723a24: adrp	x8, #-21000192
0xfffffff008723a28: add	x8, x8, #610                    ; =610
0xfffffff008723a2c: stp	x0, x8, [sp, #16]
0xfffffff008723a30: mov	w8, #81
0xfffffff008723a34: stp	x22, x8, [sp]
0xfffffff008723a38: adrp	x0, #-21594112
0xfffffff008723a3c: add	x0, x0, #2064                   ; =2064
0xfffffff008723a40: adrp	x1, #-9379840
0xfffffff008723a44: ldr	x1, [x1, #1024]
0xfffffff008723a48: adrp	x3, #-20627456
0xfffffff008723a4c: add	x3, x3, #3257                   ; =3257
0xfffffff008723a50: mov	w2, #0
0xfffffff008723a54: bl	#99764 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723a58: ldr	x23, [x21, #48]
0xfffffff008723a5c: ldr	w27, [x21, #56]
0xfffffff008723a60: ldr	x24, [x21, #88]
0xfffffff008723a64: ldr	w28, [x21, #96]
0xfffffff008723a68: cbz	x23, #140 ; -> 0xfffffff008723af4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x6a8
0xfffffff008723a6c: cmp	w27, #48                        ; =48
0xfffffff008723a70: ccmp	x24, #0, #4, hs
0xfffffff008723a74: ccmp	w28, #31, #0, ne
0xfffffff008723a78: b.ls	#124 ; -> 0xfffffff008723af4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x6a8
0xfffffff008723a7c: ldp	x2, x3, [x23]
0xfffffff008723a80: ldr	x4, [x23, #16]
0xfffffff008723a84: mov	w26, #8
0xfffffff008723a88: mov	w27, #68
0xfffffff008723a8c: movk	w27, #11174, lsl #16
0xfffffff008723a90: mov	w0, #68
0xfffffff008723a94: movk	w0, #11174, lsl #16
0xfffffff008723a98: mov	w1, #8
0xfffffff008723a9c: mov	x5, #0
0xfffffff008723aa0: bl	#99800 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff008723aa4: mov	x0, x19
0xfffffff008723aa8: mov	x1, x23
0xfffffff008723aac: mov	x2, x24
0xfffffff008723ab0: bl	#544 ; -> 0xfffffff008723cd0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x884
0xfffffff008723ab4: mov	x25, x0
0xfffffff008723ab8: bl	#-93624 ; -> 0xfffffff00870cd00 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x534
0xfffffff008723abc: mov	x22, x0
0xfffffff008723ac0: ldp	x2, x3, [x23]
0xfffffff008723ac4: stp	x2, x3, [x24]
0xfffffff008723ac8: ldr	x4, [x23, #16]
0xfffffff008723acc: str	x4, [x24, #16]
0xfffffff008723ad0: str	w25, [x24, #24]
0xfffffff008723ad4: add	w0, w27, #4                     ; =4
0xfffffff008723ad8: mov	w1, #8
0xfffffff008723adc: mov	x5, #0
0xfffffff008723ae0: bl	#99736 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff008723ae4: cmp	w22, #0                         ; =0
0xfffffff008723ae8: mov	w8, #4
0xfffffff008723aec: csel	w26, w26, w8, eq
0xfffffff008723af0: b	#264 ; -> 0xfffffff008723bf8 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x7ac
0xfffffff008723af4: mov	w22, #700
0xfffffff008723af8: movk	w22, #57344, lsl #16
0xfffffff008723afc: mov	w26, #4
0xfffffff008723b00: mov	w0, #81
0xfffffff008723b04: mov	w1, #4
0xfffffff008723b08: bl	#-578188 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723b0c: cbz	w0, #124 ; -> 0xfffffff008723b88 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x73c
0xfffffff008723b10: mov	w0, #81
0xfffffff008723b14: bl	#-578128 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723b18: mov	x26, x0
0xfffffff008723b1c: bl	#-93904 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723b20: mov	x25, x0
0xfffffff008723b24: mov	w0, #4
0xfffffff008723b28: bl	#-578092 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723b2c: mov	w8, #32
0xfffffff008723b30: cbz	w26, #96 ; -> 0xfffffff008723b90 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x744
0xfffffff008723b34: stp	x28, x8, [sp, #88]
0xfffffff008723b38: mov	w8, #48
0xfffffff008723b3c: adrp	x9, #-21000192
0xfffffff008723b40: add	x10, x9, #2007                  ; =2007
0xfffffff008723b44: stp	x8, x24, [sp, #72]
0xfffffff008723b48: stp	x23, x27, [sp, #56]
0xfffffff008723b4c: mov	w8, #603
0xfffffff008723b50: adrp	x9, #-21000192
0xfffffff008723b54: add	x9, x9, #1999                   ; =1999
0xfffffff008723b58: stp	x8, x10, [sp, #40]
0xfffffff008723b5c: adrp	x8, #-21000192
0xfffffff008723b60: add	x8, x8, #610                    ; =610
0xfffffff008723b64: stp	x8, x9, [sp, #24]
0xfffffff008723b68: str	x0, [sp, #16]
0xfffffff008723b6c: mov	w8, #81
0xfffffff008723b70: adrp	x0, #-21000192
0xfffffff008723b74: add	x0, x0, #1035                   ; =1035
0xfffffff008723b78: stp	x25, x8, [sp]
0xfffffff008723b7c: bl	#99692 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723b80: mov	w25, #0
0xfffffff008723b84: b	#112 ; -> 0xfffffff008723bf4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x7a8
0xfffffff008723b88: mov	w25, #0
0xfffffff008723b8c: b	#108 ; -> 0xfffffff008723bf8 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x7ac
0xfffffff008723b90: stp	x28, x8, [sp, #88]
0xfffffff008723b94: mov	w8, #48
0xfffffff008723b98: stp	x8, x24, [sp, #72]
0xfffffff008723b9c: stp	x23, x27, [sp, #56]
0xfffffff008723ba0: adrp	x8, #-21000192
0xfffffff008723ba4: add	x10, x8, #2007                  ; =2007
0xfffffff008723ba8: mov	w8, #603
0xfffffff008723bac: adrp	x9, #-21000192
0xfffffff008723bb0: add	x9, x9, #1999                   ; =1999
0xfffffff008723bb4: stp	x8, x10, [sp, #40]
0xfffffff008723bb8: adrp	x8, #-21000192
0xfffffff008723bbc: add	x8, x8, #610                    ; =610
0xfffffff008723bc0: stp	x8, x9, [sp, #24]
0xfffffff008723bc4: mov	w8, #81
0xfffffff008723bc8: adrp	x3, #-20627456
0xfffffff008723bcc: add	x3, x3, #3295                   ; =3295
0xfffffff008723bd0: stp	x8, x0, [sp, #8]
0xfffffff008723bd4: str	x25, [sp]
0xfffffff008723bd8: adrp	x0, #-21594112
0xfffffff008723bdc: add	x0, x0, #2064                   ; =2064
0xfffffff008723be0: adrp	x1, #-9379840
0xfffffff008723be4: ldr	x1, [x1, #1024]
0xfffffff008723be8: mov	w2, #0
0xfffffff008723bec: bl	#99356 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723bf0: mov	w25, #0
0xfffffff008723bf4: mov	w26, #4
0xfffffff008723bf8: mov	w0, #81
0xfffffff008723bfc: mov	x1, x26
0xfffffff008723c00: bl	#-578436 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723c04: cbz	w0, #168 ; -> 0xfffffff008723cac __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x860
0xfffffff008723c08: mov	w0, #81
0xfffffff008723c0c: bl	#-578376 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723c10: mov	x24, x0
0xfffffff008723c14: bl	#-94152 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723c18: mov	x23, x0
0xfffffff008723c1c: mov	x0, x26
0xfffffff008723c20: bl	#-578340 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723c24: cbz	w24, #60 ; -> 0xfffffff008723c60 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x814
0xfffffff008723c28: stp	x22, x25, [sp, #64]
0xfffffff008723c2c: stp	x20, x21, [sp, #48]
0xfffffff008723c30: adrp	x8, #-21000192
0xfffffff008723c34: add	x8, x8, #1999                   ; =1999
0xfffffff008723c38: stp	x8, x19, [sp, #32]
0xfffffff008723c3c: adrp	x8, #-21000192
0xfffffff008723c40: add	x8, x8, #610                    ; =610
0xfffffff008723c44: stp	x0, x8, [sp, #16]
0xfffffff008723c48: mov	w8, #81
0xfffffff008723c4c: adrp	x0, #-21000192
0xfffffff008723c50: add	x0, x0, #1224                   ; =1224
0xfffffff008723c54: stp	x23, x8, [sp]
0xfffffff008723c58: bl	#99472 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723c5c: b	#80 ; -> 0xfffffff008723cac __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x860
0xfffffff008723c60: mov	x8, x22
0xfffffff008723c64: stp	x8, x25, [sp, #64]
0xfffffff008723c68: stp	x20, x21, [sp, #48]
0xfffffff008723c6c: adrp	x8, #-21000192
0xfffffff008723c70: add	x8, x8, #1999                   ; =1999
0xfffffff008723c74: stp	x8, x19, [sp, #32]
0xfffffff008723c78: adrp	x8, #-21000192
0xfffffff008723c7c: add	x8, x8, #610                    ; =610
0xfffffff008723c80: stp	x0, x8, [sp, #16]
0xfffffff008723c84: mov	w8, #81
0xfffffff008723c88: stp	x23, x8, [sp]
0xfffffff008723c8c: adrp	x0, #-21594112
0xfffffff008723c90: add	x0, x0, #2064                   ; =2064
0xfffffff008723c94: adrp	x1, #-9379840
0xfffffff008723c98: ldr	x1, [x1, #1024]
0xfffffff008723c9c: adrp	x3, #-20627456
0xfffffff008723ca0: add	x3, x3, #3363                   ; =3363
0xfffffff008723ca4: mov	w2, #0
0xfffffff008723ca8: bl	#99168 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723cac: mov	x0, x22
0xfffffff008723cb0: ldp	x29, x30, [sp, #192]
0xfffffff008723cb4: ldp	x20, x19, [sp, #176]
0xfffffff008723cb8: ldp	x22, x21, [sp, #160]
0xfffffff008723cbc: ldp	x24, x23, [sp, #144]
0xfffffff008723cc0: ldp	x26, x25, [sp, #128]
0xfffffff008723cc4: ldp	x28, x27, [sp, #112]
0xfffffff008723cc8: add	sp, sp, #208                    ; =208
0xfffffff008723ccc: retab
0xfffffff008723cd0: hint	#34
0xfffffff008723cd4: pacibsp
0xfffffff008723cd8: sub	sp, sp, #176                    ; =176
0xfffffff008723cdc: stp	x26, x25, [sp, #96]
0xfffffff008723ce0: stp	x24, x23, [sp, #112]
0xfffffff008723ce4: stp	x22, x21, [sp, #128]
0xfffffff008723ce8: stp	x20, x19, [sp, #144]
0xfffffff008723cec: stp	x29, x30, [sp, #160]
0xfffffff008723cf0: add	x29, sp, #160                   ; =160
0xfffffff008723cf4: mov	x21, x2
0xfffffff008723cf8: mov	x20, x1
0xfffffff008723cfc: mov	x19, x0
0xfffffff008723d00: mov	w0, #81
0xfffffff008723d04: mov	w1, #6
0xfffffff008723d08: bl	#-578700 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723d0c: cbz	w0, #92 ; -> 0xfffffff008723d68 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x91c
0xfffffff008723d10: mov	w0, #81
0xfffffff008723d14: bl	#-578640 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723d18: mov	x23, x0
0xfffffff008723d1c: bl	#-94416 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723d20: mov	x22, x0
0xfffffff008723d24: mov	w0, #6
0xfffffff008723d28: bl	#-578604 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723d2c: ldr	x8, [x19, #248]
0xfffffff008723d30: cbz	w23, #372 ; -> 0xfffffff008723ea4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xa58
0xfffffff008723d34: stp	x20, x21, [sp, #56]
0xfffffff008723d38: stp	x19, x8, [sp, #40]
0xfffffff008723d3c: adrp	x8, #-21090304
0xfffffff008723d40: add	x9, x8, #2715                   ; =2715
0xfffffff008723d44: adrp	x8, #-21000192
0xfffffff008723d48: add	x8, x8, #610                    ; =610
0xfffffff008723d4c: stp	x8, x9, [sp, #24]
0xfffffff008723d50: str	x0, [sp, #16]
0xfffffff008723d54: mov	w8, #81
0xfffffff008723d58: adrp	x0, #-21250048
0xfffffff008723d5c: add	x0, x0, #423                    ; =423
0xfffffff008723d60: stp	x22, x8, [sp]
0xfffffff008723d64: bl	#99204 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723d68: cbz	x20, #392 ; -> 0xfffffff008723ef0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xaa4
0xfffffff008723d6c: cbz	x21, #388 ; -> 0xfffffff008723ef0 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xaa4
0xfffffff008723d70: ldr	x8, [x19, #216]
0xfffffff008723d74: cbz	x8, #168 ; -> 0xfffffff008723e1c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x9d0
0xfffffff008723d78: ldr	x8, [x19, #256]
0xfffffff008723d7c: cbz	x8, #160 ; -> 0xfffffff008723e1c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x9d0
0xfffffff008723d80: ldr	x8, [x19, #352]
0xfffffff008723d84: cbz	x8, #152 ; -> 0xfffffff008723e1c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x9d0
0xfffffff008723d88: ldp	w0, w1, [x19, #240]
0xfffffff008723d8c: mov	x2, x20
0xfffffff008723d90: bl	#-23180 ; -> 0xfffffff00871e304 __Z25AVE_UCCmd_CheckParam_Stop12_E_AVE_DevID17_E_AVE_ClientTypeP20S_AVE_UCInParam_Stop
0xfffffff008723d94: cbz	w0, #888 ; -> 0xfffffff00872410c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xcc0
0xfffffff008723d98: mov	x22, x0
0xfffffff008723d9c: mov	w23, #4
0xfffffff008723da0: mov	w0, #81
0xfffffff008723da4: mov	w1, #4
0xfffffff008723da8: bl	#-578860 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723dac: cbz	w0, #648 ; -> 0xfffffff008724034 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe8
0xfffffff008723db0: mov	w0, #81
0xfffffff008723db4: bl	#-578800 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723db8: mov	x24, x0
0xfffffff008723dbc: bl	#-94576 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723dc0: mov	x23, x0
0xfffffff008723dc4: mov	w0, #4
0xfffffff008723dc8: bl	#-578764 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723dcc: ldr	x8, [x19, #248]
0xfffffff008723dd0: cbz	w24, #868 ; -> 0xfffffff008724134 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xce8
0xfffffff008723dd4: stp	x21, x22, [sp, #80]
0xfffffff008723dd8: adrp	x9, #-21278720
0xfffffff008723ddc: add	x9, x9, #2322                   ; =2322
0xfffffff008723de0: stp	x8, x20, [sp, #64]
0xfffffff008723de4: stp	x9, x19, [sp, #48]
0xfffffff008723de8: mov	w8, #1824
0xfffffff008723dec: adrp	x9, #-21090304
0xfffffff008723df0: add	x9, x9, #2715                   ; =2715
0xfffffff008723df4: stp	x9, x8, [sp, #32]
0xfffffff008723df8: adrp	x8, #-21000192
0xfffffff008723dfc: add	x8, x8, #610                    ; =610
0xfffffff008723e00: stp	x0, x8, [sp, #16]
0xfffffff008723e04: mov	w8, #81
0xfffffff008723e08: adrp	x0, #-20996096
0xfffffff008723e0c: add	x0, x0, #146                    ; =146
0xfffffff008723e10: stp	x23, x8, [sp]
0xfffffff008723e14: bl	#99028 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723e18: b	#888 ; -> 0xfffffff008724190 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xd44
0xfffffff008723e1c: mov	w23, #4
0xfffffff008723e20: mov	w0, #81
0xfffffff008723e24: mov	w1, #4
0xfffffff008723e28: bl	#-578988 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723e2c: cbz	w0, #516 ; -> 0xfffffff008724030 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe4
0xfffffff008723e30: mov	w0, #81
0xfffffff008723e34: bl	#-578928 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723e38: mov	x23, x0
0xfffffff008723e3c: bl	#-94704 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723e40: mov	x22, x0
0xfffffff008723e44: mov	w0, #4
0xfffffff008723e48: bl	#-578892 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723e4c: ldr	x9, [x19, #216]
0xfffffff008723e50: ldp	x8, x10, [x19, #248]
0xfffffff008723e54: ldr	x11, [x19, #352]
0xfffffff008723e58: cbz	w23, #380 ; -> 0xfffffff008723fd4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb88
0xfffffff008723e5c: stp	x10, x11, [sp, #80]
0xfffffff008723e60: adrp	x10, #-20996096
0xfffffff008723e64: add	x10, x10, #654                  ; =654
0xfffffff008723e68: stp	x8, x9, [sp, #64]
0xfffffff008723e6c: stp	x10, x19, [sp, #48]
0xfffffff008723e70: mov	w8, #1819
0xfffffff008723e74: adrp	x9, #-21090304
0xfffffff008723e78: add	x9, x9, #2715                   ; =2715
0xfffffff008723e7c: stp	x9, x8, [sp, #32]
0xfffffff008723e80: adrp	x8, #-21000192
0xfffffff008723e84: add	x8, x8, #610                    ; =610
0xfffffff008723e88: stp	x0, x8, [sp, #16]
0xfffffff008723e8c: mov	w8, #81
0xfffffff008723e90: adrp	x0, #-20996096
0xfffffff008723e94: add	x0, x0, #442                    ; =442
0xfffffff008723e98: stp	x22, x8, [sp]
0xfffffff008723e9c: bl	#98892 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723ea0: b	#396 ; -> 0xfffffff00872402c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe0
0xfffffff008723ea4: stp	x20, x21, [sp, #56]
0xfffffff008723ea8: stp	x19, x8, [sp, #40]
0xfffffff008723eac: adrp	x8, #-21090304
0xfffffff008723eb0: add	x9, x8, #2715                   ; =2715
0xfffffff008723eb4: adrp	x8, #-21000192
0xfffffff008723eb8: add	x8, x8, #610                    ; =610
0xfffffff008723ebc: stp	x8, x9, [sp, #24]
0xfffffff008723ec0: mov	w8, #81
0xfffffff008723ec4: stp	x8, x0, [sp, #8]
0xfffffff008723ec8: str	x22, [sp]
0xfffffff008723ecc: adrp	x0, #-21594112
0xfffffff008723ed0: add	x0, x0, #2064                   ; =2064
0xfffffff008723ed4: adrp	x1, #-9379840
0xfffffff008723ed8: ldr	x1, [x1, #1024]
0xfffffff008723edc: adrp	x3, #-20623360
0xfffffff008723ee0: add	x3, x3, #3636                   ; =3636
0xfffffff008723ee4: mov	w2, #0
0xfffffff008723ee8: bl	#98592 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723eec: cbnz	x20, #-384 ; -> 0xfffffff008723d6c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x920
0xfffffff008723ef0: mov	w23, #4
0xfffffff008723ef4: mov	w0, #81
0xfffffff008723ef8: mov	w1, #4
0xfffffff008723efc: bl	#-579200 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723f00: cbz	w0, #204 ; -> 0xfffffff008723fcc __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb80
0xfffffff008723f04: mov	w0, #81
0xfffffff008723f08: bl	#-579140 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723f0c: mov	x23, x0
0xfffffff008723f10: bl	#-94916 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723f14: mov	x22, x0
0xfffffff008723f18: mov	w0, #4
0xfffffff008723f1c: bl	#-579104 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723f20: ldr	x8, [x19, #248]
0xfffffff008723f24: cbz	w23, #76 ; -> 0xfffffff008723f70 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb24
0xfffffff008723f28: stp	x20, x21, [sp, #72]
0xfffffff008723f2c: adrp	x9, #-20996096
0xfffffff008723f30: add	x10, x9, #112                   ; =112
0xfffffff008723f34: stp	x19, x8, [sp, #56]
0xfffffff008723f38: mov	w8, #1814
0xfffffff008723f3c: adrp	x9, #-21090304
0xfffffff008723f40: add	x9, x9, #2715                   ; =2715
0xfffffff008723f44: stp	x8, x10, [sp, #40]
0xfffffff008723f48: adrp	x8, #-21000192
0xfffffff008723f4c: add	x8, x8, #610                    ; =610
0xfffffff008723f50: stp	x8, x9, [sp, #24]
0xfffffff008723f54: str	x0, [sp, #16]
0xfffffff008723f58: mov	w8, #81
0xfffffff008723f5c: adrp	x0, #-21102592
0xfffffff008723f60: add	x0, x0, #3849                   ; =3849
0xfffffff008723f64: stp	x22, x8, [sp]
0xfffffff008723f68: bl	#98688 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723f6c: b	#92 ; -> 0xfffffff008723fc8 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb7c
0xfffffff008723f70: stp	x20, x21, [sp, #72]
0xfffffff008723f74: stp	x19, x8, [sp, #56]
0xfffffff008723f78: adrp	x8, #-20996096
0xfffffff008723f7c: add	x10, x8, #112                   ; =112
0xfffffff008723f80: mov	w8, #1814
0xfffffff008723f84: adrp	x9, #-21090304
0xfffffff008723f88: add	x9, x9, #2715                   ; =2715
0xfffffff008723f8c: stp	x8, x10, [sp, #40]
0xfffffff008723f90: adrp	x8, #-21000192
0xfffffff008723f94: add	x8, x8, #610                    ; =610
0xfffffff008723f98: stp	x8, x9, [sp, #24]
0xfffffff008723f9c: mov	w8, #81
0xfffffff008723fa0: adrp	x3, #-20623360
0xfffffff008723fa4: add	x3, x3, #3679                   ; =3679
0xfffffff008723fa8: stp	x8, x0, [sp, #8]
0xfffffff008723fac: str	x22, [sp]
0xfffffff008723fb0: adrp	x0, #-21594112
0xfffffff008723fb4: add	x0, x0, #2064                   ; =2064
0xfffffff008723fb8: adrp	x1, #-9379840
0xfffffff008723fbc: ldr	x1, [x1, #1024]
0xfffffff008723fc0: mov	w2, #0
0xfffffff008723fc4: bl	#98372 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723fc8: mov	w23, #4
0xfffffff008723fcc: mov	w22, #-1001
0xfffffff008723fd0: b	#100 ; -> 0xfffffff008724034 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe8
0xfffffff008723fd4: stp	x10, x11, [sp, #80]
0xfffffff008723fd8: stp	x8, x9, [sp, #64]
0xfffffff008723fdc: adrp	x8, #-20996096
0xfffffff008723fe0: add	x8, x8, #654                    ; =654
0xfffffff008723fe4: stp	x8, x19, [sp, #48]
0xfffffff008723fe8: mov	w8, #1819
0xfffffff008723fec: adrp	x9, #-21090304
0xfffffff008723ff0: add	x9, x9, #2715                   ; =2715
0xfffffff008723ff4: stp	x9, x8, [sp, #32]
0xfffffff008723ff8: adrp	x8, #-21000192
0xfffffff008723ffc: add	x8, x8, #610                    ; =610
0xfffffff008724000: stp	x0, x8, [sp, #16]
0xfffffff008724004: mov	w8, #81
0xfffffff008724008: adrp	x3, #-20627456
0xfffffff00872400c: add	x3, x3, #3741                   ; =3741
0xfffffff008724010: stp	x22, x8, [sp]
0xfffffff008724014: adrp	x0, #-21598208
0xfffffff008724018: add	x0, x0, #2064                   ; =2064
0xfffffff00872401c: adrp	x1, #-9383936
0xfffffff008724020: ldr	x1, [x1, #1024]
0xfffffff008724024: mov	w2, #0
0xfffffff008724028: bl	#98272 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00872402c: mov	w23, #4
0xfffffff008724030: mov	w22, #-1011
0xfffffff008724034: mov	w0, #81
0xfffffff008724038: mov	x1, x23
0xfffffff00872403c: bl	#-579520 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008724040: cbz	w0, #172 ; -> 0xfffffff0087240ec __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xca0
0xfffffff008724044: mov	w0, #81
0xfffffff008724048: bl	#-579460 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00872404c: mov	x25, x0
0xfffffff008724050: bl	#-95236 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008724054: mov	x24, x0
0xfffffff008724058: mov	x0, x23
0xfffffff00872405c: bl	#-579424 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008724060: ldr	x8, [x19, #248]
0xfffffff008724064: mov	x9, x22
0xfffffff008724068: cbz	w25, #60 ; -> 0xfffffff0087240a4 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xc58
0xfffffff00872406c: stp	x21, x9, [sp, #64]
0xfffffff008724070: stp	x8, x20, [sp, #48]
0xfffffff008724074: adrp	x8, #-21094400
0xfffffff008724078: add	x8, x8, #2715                   ; =2715
0xfffffff00872407c: stp	x8, x19, [sp, #32]
0xfffffff008724080: adrp	x8, #-21004288
0xfffffff008724084: add	x8, x8, #610                    ; =610
0xfffffff008724088: stp	x0, x8, [sp, #16]
0xfffffff00872408c: mov	w8, #81
0xfffffff008724090: adrp	x0, #-21106688
0xfffffff008724094: add	x0, x0, #3912                   ; =3912
0xfffffff008724098: stp	x24, x8, [sp]
0xfffffff00872409c: bl	#98380 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087240a0: b	#76 ; -> 0xfffffff0087240ec __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xca0
0xfffffff0087240a4: stp	x21, x9, [sp, #64]
0xfffffff0087240a8: stp	x8, x20, [sp, #48]
0xfffffff0087240ac: adrp	x8, #-21094400
0xfffffff0087240b0: add	x8, x8, #2715                   ; =2715
0xfffffff0087240b4: stp	x8, x19, [sp, #32]
0xfffffff0087240b8: adrp	x8, #-21004288
0xfffffff0087240bc: add	x8, x8, #610                    ; =610
0xfffffff0087240c0: stp	x0, x8, [sp, #16]
0xfffffff0087240c4: mov	w8, #81
0xfffffff0087240c8: stp	x24, x8, [sp]
0xfffffff0087240cc: adrp	x0, #-21598208
0xfffffff0087240d0: add	x0, x0, #2064                   ; =2064
0xfffffff0087240d4: adrp	x1, #-9383936
0xfffffff0087240d8: ldr	x1, [x1, #1024]
0xfffffff0087240dc: adrp	x3, #-20627456
0xfffffff0087240e0: add	x3, x3, #3872                   ; =3872
0xfffffff0087240e4: mov	w2, #0
0xfffffff0087240e8: bl	#98080 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0087240ec: mov	x0, x22
0xfffffff0087240f0: ldp	x29, x30, [sp, #160]
0xfffffff0087240f4: ldp	x20, x19, [sp, #144]
0xfffffff0087240f8: ldp	x22, x21, [sp, #128]
0xfffffff0087240fc: ldp	x24, x23, [sp, #112]
0xfffffff008724100: ldp	x26, x25, [sp, #96]
0xfffffff008724104: add	sp, sp, #176                    ; =176
0xfffffff008724108: retab
0xfffffff00872410c: ldr	x0, [x19, #352]
0xfffffff008724110: ldr	w2, [x20, #40]
0xfffffff008724114: add	x1, x20, #24                    ; =24
0xfffffff008724118: bl	#-1294524 ; -> 0xfffffff0085e805c __Z19AVE_Client_PrintAllP13_S_AVE_ClientjiPKci+0xd20
0xfffffff00872411c: mov	x22, x0
0xfffffff008724120: cmp	w0, #0                          ; =0
0xfffffff008724124: mov	w8, #4
0xfffffff008724128: mov	w9, #6
0xfffffff00872412c: csel	w23, w9, w8, eq
0xfffffff008724130: b	#-252 ; -> 0xfffffff008724034 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe8
0xfffffff008724134: mov	x9, x22
0xfffffff008724138: stp	x21, x9, [sp, #80]
0xfffffff00872413c: stp	x8, x20, [sp, #64]
0xfffffff008724140: adrp	x8, #-21282816
0xfffffff008724144: add	x8, x8, #2322                   ; =2322
0xfffffff008724148: stp	x8, x19, [sp, #48]
0xfffffff00872414c: mov	w8, #1824
0xfffffff008724150: adrp	x9, #-21094400
0xfffffff008724154: add	x9, x9, #2715                   ; =2715
0xfffffff008724158: stp	x9, x8, [sp, #32]
0xfffffff00872415c: adrp	x8, #-21004288
0xfffffff008724160: add	x8, x8, #610                    ; =610
0xfffffff008724164: stp	x0, x8, [sp, #16]
0xfffffff008724168: mov	w8, #81
0xfffffff00872416c: adrp	x3, #-20627456
0xfffffff008724170: add	x3, x3, #3801                   ; =3801
0xfffffff008724174: stp	x23, x8, [sp]
0xfffffff008724178: adrp	x0, #-21598208
0xfffffff00872417c: add	x0, x0, #2064                   ; =2064
0xfffffff008724180: adrp	x1, #-9383936
0xfffffff008724184: ldr	x1, [x1, #1024]
0xfffffff008724188: mov	w2, #0
0xfffffff00872418c: bl	#97916 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008724190: mov	w23, #4
0xfffffff008724194: b	#-352 ; -> 0xfffffff008724034 __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xbe8
