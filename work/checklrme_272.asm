0xfffffff008612450: hint	#34
0xfffffff008612454: pacibsp
0xfffffff008612458: sub	sp, sp, #176                    ; =176
0xfffffff00861245c: stp	x26, x25, [sp, #96]
0xfffffff008612460: stp	x24, x23, [sp, #112]
0xfffffff008612464: stp	x22, x21, [sp, #128]
0xfffffff008612468: stp	x20, x19, [sp, #144]
0xfffffff00861246c: stp	x29, x30, [sp, #160]
0xfffffff008612470: add	x29, sp, #160                   ; =160
0xfffffff008612474: mov	x21, x3
0xfffffff008612478: mov	x19, x1
0xfffffff00861247c: ldr	w8, [x3, #104]
0xfffffff008612480: sub	w8, w8, #1                      ; =1
0xfffffff008612484: cmp	w8, #2                          ; =2
0xfffffff008612488: b.hs	#256 ; -> 0xfffffff008612588 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x138
0xfffffff00861248c: ldr	w8, [x21, #1296]
0xfffffff008612490: sub	w8, w8, #1                      ; =1
0xfffffff008612494: cmp	w8, #7                          ; =7
0xfffffff008612498: b.hs	#348 ; -> 0xfffffff0086125f4 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00861249c: ldr	w8, [x21, #1896]
0xfffffff0086124a0: cmp	w8, #8                          ; =8
0xfffffff0086124a4: b.hs	#444 ; -> 0xfffffff008612660 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x210
0xfffffff0086124a8: mov	w8, #17095
0xfffffff0086124ac: add	x24, x21, x8
0xfffffff0086124b0: ldr	w8, [x21, #6280]
0xfffffff0086124b4: cmp	w8, #6                          ; =6
0xfffffff0086124b8: b.hi	#612 ; -> 0xfffffff00861271c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0086124bc: ldr	w8, [x21, #10232]
0xfffffff0086124c0: cmp	w8, #15                         ; =15
0xfffffff0086124c4: b.hi	#600 ; -> 0xfffffff00861271c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0086124c8: ldr	w8, [x21, #11280]
0xfffffff0086124cc: cmp	w8, #16                         ; =16
0xfffffff0086124d0: b.hi	#588 ; -> 0xfffffff00861271c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0086124d4: ldrb	w8, [x24]
0xfffffff0086124d8: cmp	w8, #1                          ; =1
0xfffffff0086124dc: b.hi	#576 ; -> 0xfffffff00861271c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0086124e0: ldr	w8, [x21, #10228]
0xfffffff0086124e4: cmp	w8, #63                         ; =63
0xfffffff0086124e8: b.hs	#564 ; -> 0xfffffff00861271c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0086124ec: mov	w8, #12992
0xfffffff0086124f0: add	x24, x21, x8
0xfffffff0086124f4: ldrb	w8, [x24]
0xfffffff0086124f8: cmp	w8, #65                         ; =65
0xfffffff0086124fc: b.hs	#952 ; -> 0xfffffff0086128b4 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x464
0xfffffff008612500: mov	x23, x2
0xfffffff008612504: mov	x22, x0
0xfffffff008612508: mov	w8, #6272
0xfffffff00861250c: add	x1, x21, x8
0xfffffff008612510: mov	x0, x19
0xfffffff008612514: bl	#-13836 ; -> 0xfffffff00860ef08 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS
0xfffffff008612518: cbz	w0, #1032 ; -> 0xfffffff008612920 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4d0
0xfffffff00861251c: mov	x20, x0
0xfffffff008612520: mov	w0, #116
0xfffffff008612524: mov	w1, #4
0xfffffff008612528: bl	#758720 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00861252c: cbz	w0, #872 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff008612530: mov	w0, #116
0xfffffff008612534: bl	#758780 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612538: mov	x22, x0
0xfffffff00861253c: bl	#1244268 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612540: mov	x21, x0
0xfffffff008612544: mov	w0, #4
0xfffffff008612548: bl	#758816 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00861254c: cbz	w22, #1392 ; -> 0xfffffff008612abc __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x66c
0xfffffff008612550: adrp	x8, #-20140032
0xfffffff008612554: add	x8, x8, #1442                   ; =1442
0xfffffff008612558: mov	w9, #1433
0xfffffff00861255c: stp	x8, x19, [sp, #40]
0xfffffff008612560: adrp	x8, #-20045824
0xfffffff008612564: add	x8, x8, #2098                   ; =2098
0xfffffff008612568: stp	x8, x9, [sp, #24]
0xfffffff00861256c: str	x0, [sp, #16]
0xfffffff008612570: mov	w8, #116
0xfffffff008612574: adrp	x0, #-20049920
0xfffffff008612578: add	x0, x0, #2370                   ; =2370
0xfffffff00861257c: stp	x21, x8, [sp]
0xfffffff008612580: bl	#1437912 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008612584: b	#784 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff008612588: mov	w0, #116
0xfffffff00861258c: mov	w1, #4
0xfffffff008612590: bl	#758616 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612594: cbz	w0, #764 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612598: mov	w0, #116
0xfffffff00861259c: bl	#758676 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086125a0: mov	x22, x0
0xfffffff0086125a4: bl	#1244164 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086125a8: mov	x20, x0
0xfffffff0086125ac: mov	w0, #4
0xfffffff0086125b0: bl	#758712 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086125b4: ldr	w8, [x21, #104]
0xfffffff0086125b8: mov	w9, #2
0xfffffff0086125bc: cbz	w22, #272 ; -> 0xfffffff0086126cc __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x27c
0xfffffff0086125c0: stp	xzr, x9, [sp, #64]
0xfffffff0086125c4: stp	x19, x8, [sp, #48]
0xfffffff0086125c8: adrp	x8, #-20054016
0xfffffff0086125cc: add	x8, x8, #4039                   ; =4039
0xfffffff0086125d0: mov	w9, #1389
0xfffffff0086125d4: stp	x9, x8, [sp, #32]
0xfffffff0086125d8: adrp	x8, #-20045824
0xfffffff0086125dc: add	x8, x8, #2098                   ; =2098
0xfffffff0086125e0: stp	x0, x8, [sp, #16]
0xfffffff0086125e4: mov	w8, #116
0xfffffff0086125e8: adrp	x0, #-20054016
0xfffffff0086125ec: add	x0, x0, #3967                   ; =3967
0xfffffff0086125f0: b	#420 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff0086125f4: mov	w0, #116
0xfffffff0086125f8: mov	w1, #4
0xfffffff0086125fc: bl	#758508 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612600: cbz	w0, #656 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612604: mov	w0, #116
0xfffffff008612608: bl	#758568 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00861260c: mov	x22, x0
0xfffffff008612610: bl	#1244056 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612614: mov	x20, x0
0xfffffff008612618: mov	w0, #4
0xfffffff00861261c: bl	#758604 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612620: ldr	w8, [x21, #1296]
0xfffffff008612624: mov	w9, #7
0xfffffff008612628: cbz	w22, #376 ; -> 0xfffffff0086127a0 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x350
0xfffffff00861262c: stp	x8, x9, [sp, #56]
0xfffffff008612630: adrp	x8, #-20049920
0xfffffff008612634: add	x8, x8, #1599                   ; =1599
0xfffffff008612638: mov	w9, #1397
0xfffffff00861263c: stp	x8, x19, [sp, #40]
0xfffffff008612640: adrp	x8, #-20045824
0xfffffff008612644: add	x8, x8, #2098                   ; =2098
0xfffffff008612648: stp	x8, x9, [sp, #24]
0xfffffff00861264c: str	x0, [sp, #16]
0xfffffff008612650: mov	w8, #116
0xfffffff008612654: adrp	x0, #-20049920
0xfffffff008612658: add	x0, x0, #1526                   ; =1526
0xfffffff00861265c: b	#312 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff008612660: mov	w0, #116
0xfffffff008612664: mov	w1, #4
0xfffffff008612668: bl	#758400 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00861266c: cbz	w0, #548 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612670: mov	w0, #116
0xfffffff008612674: bl	#758460 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612678: mov	x22, x0
0xfffffff00861267c: bl	#1243948 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612680: mov	x20, x0
0xfffffff008612684: mov	w0, #4
0xfffffff008612688: bl	#758496 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00861268c: ldr	w8, [x21, #1896]
0xfffffff008612690: mov	w9, #7
0xfffffff008612694: cbz	w22, #348 ; -> 0xfffffff0086127f0 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x3a0
0xfffffff008612698: stp	x8, x9, [sp, #56]
0xfffffff00861269c: adrp	x8, #-20049920
0xfffffff0086126a0: add	x8, x8, #1813                   ; =1813
0xfffffff0086126a4: mov	w9, #1407
0xfffffff0086126a8: stp	x8, x19, [sp, #40]
0xfffffff0086126ac: adrp	x8, #-20045824
0xfffffff0086126b0: add	x8, x8, #2098                   ; =2098
0xfffffff0086126b4: stp	x8, x9, [sp, #24]
0xfffffff0086126b8: str	x0, [sp, #16]
0xfffffff0086126bc: mov	w8, #116
0xfffffff0086126c0: adrp	x0, #-20049920
0xfffffff0086126c4: add	x0, x0, #1727                   ; =1727
0xfffffff0086126c8: b	#204 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff0086126cc: stp	xzr, x9, [sp, #64]
0xfffffff0086126d0: stp	x19, x8, [sp, #48]
0xfffffff0086126d4: adrp	x8, #-20054016
0xfffffff0086126d8: add	x8, x8, #4039                   ; =4039
0xfffffff0086126dc: mov	w9, #1389
0xfffffff0086126e0: stp	x9, x8, [sp, #32]
0xfffffff0086126e4: adrp	x8, #-20045824
0xfffffff0086126e8: add	x8, x8, #2098                   ; =2098
0xfffffff0086126ec: stp	x0, x8, [sp, #16]
0xfffffff0086126f0: mov	w8, #116
0xfffffff0086126f4: stp	x20, x8, [sp]
0xfffffff0086126f8: adrp	x0, #-20455424
0xfffffff0086126fc: add	x0, x0, #1232                   ; =1232
0xfffffff008612700: adrp	x1, #-8196096
0xfffffff008612704: ldr	x1, [x1, #3800]
0xfffffff008612708: adrp	x3, #-19742720
0xfffffff00861270c: add	x3, x3, #2932                   ; =2932
0xfffffff008612710: mov	w2, #0
0xfffffff008612714: bl	#1437284 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612718: b	#376 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff00861271c: mov	w0, #116
0xfffffff008612720: mov	w1, #4
0xfffffff008612724: bl	#758212 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612728: cbz	w0, #360 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff00861272c: mov	w0, #116
0xfffffff008612730: bl	#758272 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612734: mov	x22, x0
0xfffffff008612738: bl	#1243760 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00861273c: mov	x20, x0
0xfffffff008612740: mov	w0, #4
0xfffffff008612744: bl	#758308 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612748: ldr	w8, [x21, #6280]
0xfffffff00861274c: ldr	w9, [x21, #10232]
0xfffffff008612750: ldr	w10, [x21, #11280]
0xfffffff008612754: ldrb	w11, [x24]
0xfffffff008612758: ldr	w12, [x21, #10228]
0xfffffff00861275c: cbz	w22, #228 ; -> 0xfffffff008612840 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x3f0
0xfffffff008612760: stp	x11, x12, [sp, #80]
0xfffffff008612764: stp	x9, x10, [sp, #64]
0xfffffff008612768: stp	x19, x8, [sp, #48]
0xfffffff00861276c: adrp	x8, #-20049920
0xfffffff008612770: add	x8, x8, #1995                   ; =1995
0xfffffff008612774: mov	w9, #1422
0xfffffff008612778: stp	x9, x8, [sp, #32]
0xfffffff00861277c: adrp	x8, #-20045824
0xfffffff008612780: add	x8, x8, #2098                   ; =2098
0xfffffff008612784: stp	x0, x8, [sp, #16]
0xfffffff008612788: mov	w8, #116
0xfffffff00861278c: adrp	x0, #-20049920
0xfffffff008612790: add	x0, x0, #1918                   ; =1918
0xfffffff008612794: stp	x20, x8, [sp]
0xfffffff008612798: bl	#1437376 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00861279c: b	#244 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff0086127a0: stp	x8, x9, [sp, #56]
0xfffffff0086127a4: adrp	x8, #-20049920
0xfffffff0086127a8: add	x8, x8, #1599                   ; =1599
0xfffffff0086127ac: mov	w9, #1397
0xfffffff0086127b0: stp	x8, x19, [sp, #40]
0xfffffff0086127b4: adrp	x8, #-20045824
0xfffffff0086127b8: add	x8, x8, #2098                   ; =2098
0xfffffff0086127bc: stp	x8, x9, [sp, #24]
0xfffffff0086127c0: mov	w8, #116
0xfffffff0086127c4: stp	x8, x0, [sp, #8]
0xfffffff0086127c8: str	x20, [sp]
0xfffffff0086127cc: adrp	x0, #-20455424
0xfffffff0086127d0: add	x0, x0, #1232                   ; =1232
0xfffffff0086127d4: adrp	x1, #-8196096
0xfffffff0086127d8: ldr	x1, [x1, #3800]
0xfffffff0086127dc: adrp	x3, #-19742720
0xfffffff0086127e0: add	x3, x3, #3003                   ; =3003
0xfffffff0086127e4: mov	w2, #0
0xfffffff0086127e8: bl	#1437072 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086127ec: b	#164 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff0086127f0: stp	x8, x9, [sp, #56]
0xfffffff0086127f4: adrp	x8, #-20049920
0xfffffff0086127f8: add	x8, x8, #1813                   ; =1813
0xfffffff0086127fc: mov	w9, #1407
0xfffffff008612800: stp	x8, x19, [sp, #40]
0xfffffff008612804: adrp	x8, #-20045824
0xfffffff008612808: add	x8, x8, #2098                   ; =2098
0xfffffff00861280c: stp	x8, x9, [sp, #24]
0xfffffff008612810: mov	w8, #116
0xfffffff008612814: stp	x8, x0, [sp, #8]
0xfffffff008612818: str	x20, [sp]
0xfffffff00861281c: adrp	x0, #-20455424
0xfffffff008612820: add	x0, x0, #1232                   ; =1232
0xfffffff008612824: adrp	x1, #-8196096
0xfffffff008612828: ldr	x1, [x1, #3800]
0xfffffff00861282c: adrp	x3, #-19742720
0xfffffff008612830: add	x3, x3, #3075                   ; =3075
0xfffffff008612834: mov	w2, #0
0xfffffff008612838: bl	#1436992 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00861283c: b	#84 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612840: stp	x11, x12, [sp, #80]
0xfffffff008612844: stp	x9, x10, [sp, #64]
0xfffffff008612848: stp	x19, x8, [sp, #48]
0xfffffff00861284c: adrp	x8, #-20049920
0xfffffff008612850: add	x8, x8, #1995                   ; =1995
0xfffffff008612854: mov	w9, #1422
0xfffffff008612858: stp	x9, x8, [sp, #32]
0xfffffff00861285c: adrp	x8, #-20045824
0xfffffff008612860: add	x8, x8, #2098                   ; =2098
0xfffffff008612864: stp	x0, x8, [sp, #16]
0xfffffff008612868: mov	w8, #116
0xfffffff00861286c: adrp	x3, #-19742720
0xfffffff008612870: add	x3, x3, #3160                   ; =3160
0xfffffff008612874: stp	x20, x8, [sp]
0xfffffff008612878: adrp	x0, #-20455424
0xfffffff00861287c: add	x0, x0, #1232                   ; =1232
0xfffffff008612880: adrp	x1, #-8196096
0xfffffff008612884: ldr	x1, [x1, #3800]
0xfffffff008612888: mov	w2, #0
0xfffffff00861288c: bl	#1436908 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612890: mov	w20, #-1001
0xfffffff008612894: mov	x0, x20
0xfffffff008612898: ldp	x29, x30, [sp, #160]
0xfffffff00861289c: ldp	x20, x19, [sp, #144]
0xfffffff0086128a0: ldp	x22, x21, [sp, #128]
0xfffffff0086128a4: ldp	x24, x23, [sp, #112]
0xfffffff0086128a8: ldp	x26, x25, [sp, #96]
0xfffffff0086128ac: add	sp, sp, #176                    ; =176
0xfffffff0086128b0: retab
0xfffffff0086128b4: mov	w0, #116
0xfffffff0086128b8: mov	w1, #4
0xfffffff0086128bc: bl	#757804 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086128c0: cbz	w0, #-48 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff0086128c4: mov	w0, #116
0xfffffff0086128c8: bl	#757864 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086128cc: mov	x21, x0
0xfffffff0086128d0: bl	#1243352 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086128d4: mov	x20, x0
0xfffffff0086128d8: mov	w0, #4
0xfffffff0086128dc: bl	#757900 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086128e0: ldrb	w8, [x24]
0xfffffff0086128e4: mov	w9, #64
0xfffffff0086128e8: cbz	w21, #272 ; -> 0xfffffff0086129f8 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x5a8
0xfffffff0086128ec: stp	x8, x9, [sp, #56]
0xfffffff0086128f0: adrp	x8, #-20049920
0xfffffff0086128f4: add	x8, x8, #2322                   ; =2322
0xfffffff0086128f8: mov	w9, #1427
0xfffffff0086128fc: stp	x8, x19, [sp, #40]
0xfffffff008612900: adrp	x8, #-20045824
0xfffffff008612904: add	x8, x8, #2098                   ; =2098
0xfffffff008612908: stp	x8, x9, [sp, #24]
0xfffffff00861290c: str	x0, [sp, #16]
0xfffffff008612910: mov	w8, #116
0xfffffff008612914: adrp	x0, #-20049920
0xfffffff008612918: add	x0, x0, #2241                   ; =2241
0xfffffff00861291c: b	#-392 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff008612920: mov	x24, #0
0xfffffff008612924: mov	w8, #17232
0xfffffff008612928: add	x8, x21, x8
0xfffffff00861292c: mov	w11, #1
0xfffffff008612930: mov	w9, #7284
0xfffffff008612934: mov	x10, x11
0xfffffff008612938: mul	x11, x24, x9
0xfffffff00861293c: add	x25, x8, x11
0xfffffff008612940: ldr	w11, [x25, #8]
0xfffffff008612944: cmp	w11, #6                         ; =6
0xfffffff008612948: b.hi	#256 ; -> 0xfffffff008612a48 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x5f8
0xfffffff00861294c: ldr	w11, [x25, #6956]
0xfffffff008612950: cmp	w11, #17                        ; =17
0xfffffff008612954: b.hs	#244 ; -> 0xfffffff008612a48 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x5f8
0xfffffff008612958: ldr	w11, [x25, #500]
0xfffffff00861295c: cmp	w11, #13                        ; =13
0xfffffff008612960: b.hs	#424 ; -> 0xfffffff008612b08 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x6b8
0xfffffff008612964: mov	w11, #0
0xfffffff008612968: mov	w24, #1
0xfffffff00861296c: tbnz	w10, #0, #-56 ; -> 0xfffffff008612934 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4e4
0xfffffff008612970: ldr	x0, [x22, #56]
0xfffffff008612974: bl	#1319932 ; -> 0xfffffff008754d70 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
0xfffffff008612978: mov	w8, #5720
0xfffffff00861297c: add	x1, x21, x8
0xfffffff008612980: bl	#1197808 ; -> 0xfffffff008737070 __ZN9AVE_SVERC5PrintEjiPKci+0x588
0xfffffff008612984: cbz	w0, #580 ; -> 0xfffffff008612bc8 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x778
0xfffffff008612988: mov	x20, x0
0xfffffff00861298c: mov	w0, #116
0xfffffff008612990: mov	w1, #4
0xfffffff008612994: bl	#757588 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612998: cbz	w0, #-260 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff00861299c: mov	w0, #116
0xfffffff0086129a0: bl	#757648 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086129a4: mov	x21, x0
0xfffffff0086129a8: bl	#1243136 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086129ac: mov	x19, x0
0xfffffff0086129b0: mov	w0, #4
0xfffffff0086129b4: bl	#757684 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086129b8: ldr	x8, [x22, #96]
0xfffffff0086129bc: cbz	w21, #736 ; -> 0xfffffff008612c9c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x84c
0xfffffff0086129c0: stp	x8, x23, [sp, #56]
0xfffffff0086129c4: adrp	x8, #-20140032
0xfffffff0086129c8: add	x8, x8, #1442                   ; =1442
0xfffffff0086129cc: mov	w9, #1461
0xfffffff0086129d0: stp	x8, x22, [sp, #40]
0xfffffff0086129d4: adrp	x8, #-20045824
0xfffffff0086129d8: add	x8, x8, #2098                   ; =2098
0xfffffff0086129dc: stp	x8, x9, [sp, #24]
0xfffffff0086129e0: str	x0, [sp, #16]
0xfffffff0086129e4: mov	w8, #116
0xfffffff0086129e8: adrp	x0, #-20045824
0xfffffff0086129ec: add	x0, x0, #1770                   ; =1770
0xfffffff0086129f0: stp	x19, x8, [sp]
0xfffffff0086129f4: b	#-1140 ; -> 0xfffffff008612580 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x130
0xfffffff0086129f8: stp	x8, x9, [sp, #56]
0xfffffff0086129fc: adrp	x8, #-20049920
0xfffffff008612a00: add	x8, x8, #2322                   ; =2322
0xfffffff008612a04: mov	w9, #1427
0xfffffff008612a08: stp	x8, x19, [sp, #40]
0xfffffff008612a0c: adrp	x8, #-20045824
0xfffffff008612a10: add	x8, x8, #2098                   ; =2098
0xfffffff008612a14: stp	x8, x9, [sp, #24]
0xfffffff008612a18: mov	w8, #116
0xfffffff008612a1c: stp	x8, x0, [sp, #8]
0xfffffff008612a20: str	x20, [sp]
0xfffffff008612a24: adrp	x0, #-20455424
0xfffffff008612a28: add	x0, x0, #1232                   ; =1232
0xfffffff008612a2c: adrp	x1, #-8196096
0xfffffff008612a30: ldr	x1, [x1, #3800]
0xfffffff008612a34: adrp	x3, #-19742720
0xfffffff008612a38: add	x3, x3, #3236                   ; =3236
0xfffffff008612a3c: mov	w2, #0
0xfffffff008612a40: bl	#1436472 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612a44: b	#-436 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612a48: mov	w0, #116
0xfffffff008612a4c: mov	w1, #4
0xfffffff008612a50: bl	#757400 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612a54: cbz	w0, #-452 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612a58: mov	w0, #116
0xfffffff008612a5c: bl	#757460 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612a60: mov	x21, x0
0xfffffff008612a64: bl	#1242948 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612a68: mov	x20, x0
0xfffffff008612a6c: mov	w0, #4
0xfffffff008612a70: bl	#757496 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612a74: ldr	w8, [x25, #8]
0xfffffff008612a78: ldr	w9, [x25, #6956]
0xfffffff008612a7c: mov	w10, #7
0xfffffff008612a80: cbz	w21, #244 ; -> 0xfffffff008612b74 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x724
0xfffffff008612a84: stp	x9, x10, [sp, #72]
0xfffffff008612a88: stp	x24, x8, [sp, #56]
0xfffffff008612a8c: adrp	x8, #-20049920
0xfffffff008612a90: add	x8, x8, #2528                   ; =2528
0xfffffff008612a94: mov	w9, #1444
0xfffffff008612a98: stp	x8, x19, [sp, #40]
0xfffffff008612a9c: adrp	x8, #-20045824
0xfffffff008612aa0: add	x8, x8, #2098                   ; =2098
0xfffffff008612aa4: stp	x8, x9, [sp, #24]
0xfffffff008612aa8: str	x0, [sp, #16]
0xfffffff008612aac: mov	w8, #116
0xfffffff008612ab0: adrp	x0, #-20049920
0xfffffff008612ab4: add	x0, x0, #2454                   ; =2454
0xfffffff008612ab8: b	#-804 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff008612abc: adrp	x8, #-20140032
0xfffffff008612ac0: add	x8, x8, #1442                   ; =1442
0xfffffff008612ac4: mov	w9, #1433
0xfffffff008612ac8: stp	x8, x19, [sp, #40]
0xfffffff008612acc: adrp	x8, #-20045824
0xfffffff008612ad0: add	x8, x8, #2098                   ; =2098
0xfffffff008612ad4: stp	x8, x9, [sp, #24]
0xfffffff008612ad8: mov	w8, #116
0xfffffff008612adc: stp	x8, x0, [sp, #8]
0xfffffff008612ae0: str	x21, [sp]
0xfffffff008612ae4: adrp	x0, #-20455424
0xfffffff008612ae8: add	x0, x0, #1232                   ; =1232
0xfffffff008612aec: adrp	x1, #-8196096
0xfffffff008612af0: ldr	x1, [x1, #3800]
0xfffffff008612af4: adrp	x3, #-19742720
0xfffffff008612af8: add	x3, x3, #3316                   ; =3316
0xfffffff008612afc: mov	w2, #0
0xfffffff008612b00: bl	#1436280 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612b04: b	#-624 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff008612b08: mov	w0, #116
0xfffffff008612b0c: mov	w1, #4
0xfffffff008612b10: bl	#757208 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612b14: cbz	w0, #-644 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612b18: mov	w0, #116
0xfffffff008612b1c: bl	#757268 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612b20: mov	x21, x0
0xfffffff008612b24: bl	#1242756 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612b28: mov	x20, x0
0xfffffff008612b2c: mov	w0, #4
0xfffffff008612b30: bl	#757304 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612b34: ldr	w8, [x25, #500]
0xfffffff008612b38: mov	w9, #12
0xfffffff008612b3c: cbz	w21, #160 ; -> 0xfffffff008612bdc __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x78c
0xfffffff008612b40: stp	x8, x9, [sp, #64]
0xfffffff008612b44: stp	x19, x24, [sp, #48]
0xfffffff008612b48: adrp	x8, #-20049920
0xfffffff008612b4c: add	x8, x8, #1465                   ; =1465
0xfffffff008612b50: mov	w9, #1453
0xfffffff008612b54: stp	x9, x8, [sp, #32]
0xfffffff008612b58: adrp	x8, #-20045824
0xfffffff008612b5c: add	x8, x8, #2098                   ; =2098
0xfffffff008612b60: stp	x0, x8, [sp, #16]
0xfffffff008612b64: mov	w8, #116
0xfffffff008612b68: adrp	x0, #-20049920
0xfffffff008612b6c: add	x0, x0, #1364                   ; =1364
0xfffffff008612b70: b	#-988 ; -> 0xfffffff008612794 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff008612b74: stp	x9, x10, [sp, #72]
0xfffffff008612b78: stp	x24, x8, [sp, #56]
0xfffffff008612b7c: adrp	x8, #-20049920
0xfffffff008612b80: add	x8, x8, #2528                   ; =2528
0xfffffff008612b84: mov	w9, #1444
0xfffffff008612b88: stp	x8, x19, [sp, #40]
0xfffffff008612b8c: adrp	x8, #-20045824
0xfffffff008612b90: add	x8, x8, #2098                   ; =2098
0xfffffff008612b94: stp	x8, x9, [sp, #24]
0xfffffff008612b98: mov	w8, #116
0xfffffff008612b9c: adrp	x3, #-19742720
0xfffffff008612ba0: add	x3, x3, #3399                   ; =3399
0xfffffff008612ba4: stp	x8, x0, [sp, #8]
0xfffffff008612ba8: str	x20, [sp]
0xfffffff008612bac: adrp	x0, #-20455424
0xfffffff008612bb0: add	x0, x0, #1232                   ; =1232
0xfffffff008612bb4: adrp	x1, #-8196096
0xfffffff008612bb8: ldr	x1, [x1, #3800]
0xfffffff008612bbc: mov	w2, #0
0xfffffff008612bc0: bl	#1436088 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612bc4: b	#-820 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612bc8: ldr	w8, [x21, #1056]
0xfffffff008612bcc: cmp	w8, #21                         ; =21
0xfffffff008612bd0: b.hs	#92 ; -> 0xfffffff008612c2c __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x7dc
0xfffffff008612bd4: mov	w20, #0
0xfffffff008612bd8: b	#-836 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff008612bdc: stp	x8, x9, [sp, #64]
0xfffffff008612be0: stp	x19, x24, [sp, #48]
0xfffffff008612be4: adrp	x8, #-20049920
0xfffffff008612be8: add	x8, x8, #1465                   ; =1465
0xfffffff008612bec: mov	w9, #1453
0xfffffff008612bf0: stp	x9, x8, [sp, #32]
0xfffffff008612bf4: adrp	x8, #-20045824
0xfffffff008612bf8: add	x8, x8, #2098                   ; =2098
0xfffffff008612bfc: stp	x0, x8, [sp, #16]
0xfffffff008612c00: mov	w8, #116
0xfffffff008612c04: stp	x20, x8, [sp]
0xfffffff008612c08: adrp	x0, #-20455424
0xfffffff008612c0c: add	x0, x0, #1232                   ; =1232
0xfffffff008612c10: adrp	x1, #-8196096
0xfffffff008612c14: ldr	x1, [x1, #3800]
0xfffffff008612c18: adrp	x3, #-19742720
0xfffffff008612c1c: add	x3, x3, #3472                   ; =3472
0xfffffff008612c20: mov	w2, #0
0xfffffff008612c24: bl	#1435988 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612c28: b	#-920 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612c2c: mov	w0, #116
0xfffffff008612c30: mov	w1, #4
0xfffffff008612c34: bl	#756916 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612c38: cbz	w0, #-936 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612c3c: mov	w0, #116
0xfffffff008612c40: bl	#756976 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612c44: mov	x20, x0
0xfffffff008612c48: bl	#1242464 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612c4c: mov	x19, x0
0xfffffff008612c50: mov	w0, #4
0xfffffff008612c54: bl	#757012 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612c58: ldr	x8, [x22, #96]
0xfffffff008612c5c: ldr	w9, [x21, #1056]
0xfffffff008612c60: cbz	w20, #140 ; -> 0xfffffff008612cec __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x89c
0xfffffff008612c64: stp	x23, x9, [sp, #64]
0xfffffff008612c68: stp	x22, x8, [sp, #48]
0xfffffff008612c6c: adrp	x8, #-20045824
0xfffffff008612c70: add	x8, x8, #1384                   ; =1384
0xfffffff008612c74: mov	w9, #1473
0xfffffff008612c78: stp	x9, x8, [sp, #32]
0xfffffff008612c7c: adrp	x8, #-20045824
0xfffffff008612c80: add	x8, x8, #2098                   ; =2098
0xfffffff008612c84: stp	x0, x8, [sp, #16]
0xfffffff008612c88: mov	w8, #116
0xfffffff008612c8c: adrp	x0, #-20045824
0xfffffff008612c90: add	x0, x0, #1304                   ; =1304
0xfffffff008612c94: stp	x19, x8, [sp]
0xfffffff008612c98: b	#-1280 ; -> 0xfffffff008612798 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x348
0xfffffff008612c9c: stp	x8, x23, [sp, #56]
0xfffffff008612ca0: adrp	x8, #-20140032
0xfffffff008612ca4: add	x8, x8, #1442                   ; =1442
0xfffffff008612ca8: mov	w9, #1461
0xfffffff008612cac: stp	x8, x22, [sp, #40]
0xfffffff008612cb0: adrp	x8, #-20045824
0xfffffff008612cb4: add	x8, x8, #2098                   ; =2098
0xfffffff008612cb8: stp	x8, x9, [sp, #24]
0xfffffff008612cbc: mov	w8, #116
0xfffffff008612cc0: stp	x8, x0, [sp, #8]
0xfffffff008612cc4: str	x19, [sp]
0xfffffff008612cc8: adrp	x0, #-20455424
0xfffffff008612ccc: add	x0, x0, #1232                   ; =1232
0xfffffff008612cd0: adrp	x1, #-8196096
0xfffffff008612cd4: ldr	x1, [x1, #3800]
0xfffffff008612cd8: adrp	x3, #-19742720
0xfffffff008612cdc: add	x3, x3, #3572                   ; =3572
0xfffffff008612ce0: mov	w2, #0
0xfffffff008612ce4: bl	#1435796 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612ce8: b	#-1108 ; -> 0xfffffff008612894 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x444
0xfffffff008612cec: stp	x23, x9, [sp, #64]
0xfffffff008612cf0: stp	x22, x8, [sp, #48]
0xfffffff008612cf4: adrp	x8, #-20045824
0xfffffff008612cf8: add	x8, x8, #1384                   ; =1384
0xfffffff008612cfc: mov	w9, #1473
0xfffffff008612d00: stp	x9, x8, [sp, #32]
0xfffffff008612d04: adrp	x8, #-20045824
0xfffffff008612d08: add	x8, x8, #2098                   ; =2098
0xfffffff008612d0c: stp	x0, x8, [sp, #16]
0xfffffff008612d10: mov	w8, #116
0xfffffff008612d14: stp	x19, x8, [sp]
0xfffffff008612d18: adrp	x0, #-20455424
0xfffffff008612d1c: add	x0, x0, #1232                   ; =1232
0xfffffff008612d20: adrp	x1, #-8196096
0xfffffff008612d24: ldr	x1, [x1, #3800]
0xfffffff008612d28: adrp	x3, #-19742720
0xfffffff008612d2c: add	x3, x3, #3634                   ; =3634
0xfffffff008612d30: mov	w2, #0
0xfffffff008612d34: bl	#1435716 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612d38: b	#-1192 ; -> 0xfffffff008612890 __Z24AVE_Client_CheckLRMEInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
