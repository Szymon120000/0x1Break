0xfffffff0087325ac: hint	#34
0xfffffff0087325b0: pacibsp
0xfffffff0087325b4: sub	sp, sp, #192                    ; =192
0xfffffff0087325b8: stp	x28, x27, [sp, #96]
0xfffffff0087325bc: stp	x26, x25, [sp, #112]
0xfffffff0087325c0: stp	x24, x23, [sp, #128]
0xfffffff0087325c4: stp	x22, x21, [sp, #144]
0xfffffff0087325c8: stp	x20, x19, [sp, #160]
0xfffffff0087325cc: stp	x29, x30, [sp, #176]
0xfffffff0087325d0: add	x29, sp, #176                   ; =176
0xfffffff0087325d4: mov	x22, x3
0xfffffff0087325d8: mov	x21, x2
0xfffffff0087325dc: mov	x20, x1
0xfffffff0087325e0: mov	x19, x0
0xfffffff0087325e4: mov	w0, #192
0xfffffff0087325e8: mov	w1, #6
0xfffffff0087325ec: bl	#-638320 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087325f0: cbz	w0, #156 ; -> 0xfffffff00873268c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0xe0
0xfffffff0087325f4: mov	w0, #192
0xfffffff0087325f8: bl	#-638260 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087325fc: mov	x24, x0
0xfffffff008732600: bl	#-154036 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008732604: mov	x23, x0
0xfffffff008732608: mov	w0, #6
0xfffffff00873260c: bl	#-638224 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008732610: cbz	w24, #48 ; -> 0xfffffff008732640 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x94
0xfffffff008732614: stp	x21, x22, [sp, #48]
0xfffffff008732618: stp	x19, x20, [sp, #32]
0xfffffff00873261c: adrp	x8, #-21053440
0xfffffff008732620: add	x8, x8, #1697                   ; =1697
0xfffffff008732624: stp	x0, x8, [sp, #16]
0xfffffff008732628: mov	w8, #192
0xfffffff00873262c: adrp	x0, #-21053440
0xfffffff008732630: add	x0, x0, #1659                   ; =1659
0xfffffff008732634: stp	x23, x8, [sp]
0xfffffff008732638: bl	#39600 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00873263c: b	#80 ; -> 0xfffffff00873268c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0xe0
0xfffffff008732640: mov	x8, x22
0xfffffff008732644: mov	x9, x21
0xfffffff008732648: stp	x9, x8, [sp, #48]
0xfffffff00873264c: mov	x8, x20
0xfffffff008732650: mov	x9, x19
0xfffffff008732654: stp	x9, x8, [sp, #32]
0xfffffff008732658: adrp	x8, #-21053440
0xfffffff00873265c: add	x8, x8, #1697                   ; =1697
0xfffffff008732660: stp	x0, x8, [sp, #16]
0xfffffff008732664: mov	w8, #192
0xfffffff008732668: stp	x23, x8, [sp]
0xfffffff00873266c: adrp	x0, #-21655552
0xfffffff008732670: add	x0, x0, #2064                   ; =2064
0xfffffff008732674: adrp	x1, #-9441280
0xfffffff008732678: ldr	x1, [x1, #1024]
0xfffffff00873267c: adrp	x3, #-20676608
0xfffffff008732680: add	x3, x3, #3704                   ; =3704
0xfffffff008732684: mov	w2, #0
0xfffffff008732688: bl	#39296 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00873268c: mov	x0, x22
0xfffffff008732690: bl	#-727616 ; -> 0xfffffff008680c50 __Z14HEVC_FindLevel15_E_HEVC_Profile12_E_HEVC_Tieriiii+0x440
0xfffffff008732694: cbz	x0, #12 ; -> 0xfffffff0087326a0 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0xf4
0xfffffff008732698: ldr	w27, [x0, #8]
0xfffffff00873269c: b	#8 ; -> 0xfffffff0087326a4 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0xf8
0xfffffff0087326a0: mov	w27, #0
0xfffffff0087326a4: mul	w26, w20, w19
0xfffffff0087326a8: cmp	w21, #3                         ; =3
0xfffffff0087326ac: b.ne	#12 ; -> 0xfffffff0087326b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x10c
0xfffffff0087326b0: mov	w23, #1
0xfffffff0087326b4: b	#48 ; -> 0xfffffff0087326e4 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x138
0xfffffff0087326b8: mov	w8, #16
0xfffffff0087326bc: mov	w9, #12
0xfffffff0087326c0: add	w10, w27, w27, lsl #1
0xfffffff0087326c4: cmp	w26, w10, asr #2
0xfffffff0087326c8: mov	w10, #8
0xfffffff0087326cc: mov	w11, #6
0xfffffff0087326d0: csel	w10, w11, w10, gt
0xfffffff0087326d4: cmp	w26, w27, asr #1
0xfffffff0087326d8: csel	w9, w9, w10, le
0xfffffff0087326dc: cmp	w26, w27, asr #2
0xfffffff0087326e0: csel	w23, w8, w9, le
0xfffffff0087326e4: mov	w0, #192
0xfffffff0087326e8: mov	w1, #8
0xfffffff0087326ec: bl	#-638576 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087326f0: cbz	w0, #200 ; -> 0xfffffff0087327b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x20c
0xfffffff0087326f4: mov	w0, #192
0xfffffff0087326f8: bl	#-638516 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087326fc: mov	x25, x0
0xfffffff008732700: bl	#-154292 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008732704: mov	x24, x0
0xfffffff008732708: mov	w0, #8
0xfffffff00873270c: bl	#-638480 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008732710: cbz	w25, #76 ; -> 0xfffffff00873275c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x1b0
0xfffffff008732714: stp	x26, x27, [sp, #80]
0xfffffff008732718: mov	x8, x22
0xfffffff00873271c: stp	x8, x23, [sp, #64]
0xfffffff008732720: mov	x8, x21
0xfffffff008732724: mov	x9, x20
0xfffffff008732728: stp	x9, x8, [sp, #48]
0xfffffff00873272c: mov	x8, x19
0xfffffff008732730: mov	w9, #253
0xfffffff008732734: stp	x9, x8, [sp, #32]
0xfffffff008732738: adrp	x8, #-21053440
0xfffffff00873273c: add	x8, x8, #1697                   ; =1697
0xfffffff008732740: stp	x0, x8, [sp, #16]
0xfffffff008732744: mov	w8, #192
0xfffffff008732748: adrp	x0, #-21053440
0xfffffff00873274c: add	x0, x0, #1717                   ; =1717
0xfffffff008732750: stp	x24, x8, [sp]
0xfffffff008732754: bl	#39316 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008732758: b	#96 ; -> 0xfffffff0087327b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x20c
0xfffffff00873275c: stp	x26, x27, [sp, #80]
0xfffffff008732760: mov	x8, x23
0xfffffff008732764: mov	x9, x22
0xfffffff008732768: stp	x9, x8, [sp, #64]
0xfffffff00873276c: mov	x8, x21
0xfffffff008732770: mov	x9, x20
0xfffffff008732774: stp	x9, x8, [sp, #48]
0xfffffff008732778: mov	x8, x19
0xfffffff00873277c: mov	w9, #253
0xfffffff008732780: stp	x9, x8, [sp, #32]
0xfffffff008732784: adrp	x8, #-21053440
0xfffffff008732788: add	x8, x8, #1697                   ; =1697
0xfffffff00873278c: stp	x0, x8, [sp, #16]
0xfffffff008732790: mov	w8, #192
0xfffffff008732794: adrp	x3, #-20676608
0xfffffff008732798: add	x3, x3, #3741                   ; =3741
0xfffffff00873279c: stp	x24, x8, [sp]
0xfffffff0087327a0: adrp	x0, #-21655552
0xfffffff0087327a4: add	x0, x0, #2064                   ; =2064
0xfffffff0087327a8: adrp	x1, #-9441280
0xfffffff0087327ac: ldr	x1, [x1, #1024]
0xfffffff0087327b0: mov	w2, #0
0xfffffff0087327b4: bl	#38996 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0087327b8: mov	w0, #192
0xfffffff0087327bc: mov	w1, #6
0xfffffff0087327c0: bl	#-638788 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087327c4: cbz	w0, #152 ; -> 0xfffffff00873285c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2b0
0xfffffff0087327c8: mov	w0, #192
0xfffffff0087327cc: bl	#-638728 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087327d0: mov	x25, x0
0xfffffff0087327d4: bl	#-154504 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087327d8: mov	x24, x0
0xfffffff0087327dc: mov	w0, #6
0xfffffff0087327e0: bl	#-638692 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087327e4: mov	x8, x23
0xfffffff0087327e8: cbz	w25, #52 ; -> 0xfffffff00873281c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x270
0xfffffff0087327ec: stp	x22, x8, [sp, #56]
0xfffffff0087327f0: stp	x20, x21, [sp, #40]
0xfffffff0087327f4: adrp	x8, #-21053440
0xfffffff0087327f8: add	x8, x8, #1697                   ; =1697
0xfffffff0087327fc: stp	x8, x19, [sp, #24]
0xfffffff008732800: str	x0, [sp, #16]
0xfffffff008732804: mov	w8, #192
0xfffffff008732808: adrp	x0, #-21053440
0xfffffff00873280c: add	x0, x0, #1761                   ; =1761
0xfffffff008732810: stp	x24, x8, [sp]
0xfffffff008732814: bl	#39124 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008732818: b	#68 ; -> 0xfffffff00873285c __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2b0
0xfffffff00873281c: stp	x22, x8, [sp, #56]
0xfffffff008732820: stp	x20, x21, [sp, #40]
0xfffffff008732824: adrp	x8, #-21053440
0xfffffff008732828: add	x8, x8, #1697                   ; =1697
0xfffffff00873282c: stp	x8, x19, [sp, #24]
0xfffffff008732830: mov	w8, #192
0xfffffff008732834: stp	x8, x0, [sp, #8]
0xfffffff008732838: str	x24, [sp]
0xfffffff00873283c: adrp	x0, #-21655552
0xfffffff008732840: add	x0, x0, #2064                   ; =2064
0xfffffff008732844: adrp	x1, #-9441280
0xfffffff008732848: ldr	x1, [x1, #1024]
0xfffffff00873284c: adrp	x3, #-20676608
0xfffffff008732850: add	x3, x3, #3784                   ; =3784
0xfffffff008732854: mov	w2, #0
0xfffffff008732858: bl	#38832 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00873285c: mov	x0, x23
0xfffffff008732860: ldp	x29, x30, [sp, #176]
0xfffffff008732864: ldp	x20, x19, [sp, #160]
0xfffffff008732868: ldp	x22, x21, [sp, #144]
0xfffffff00873286c: ldp	x24, x23, [sp, #128]
0xfffffff008732870: ldp	x26, x25, [sp, #112]
0xfffffff008732874: ldp	x28, x27, [sp, #96]
0xfffffff008732878: add	sp, sp, #192                    ; =192
0xfffffff00873287c: retab
0xfffffff008732880: hint	#34
0xfffffff008732884: cbz	x1, #12 ; -> 0xfffffff008732890 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2e4
0xfffffff008732888: mov	w2, #7284
0xfffffff00873288c: b	#38956 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff008732890: ret
0xfffffff008732894: hint	#34
0xfffffff008732898: cbz	x1, #12 ; -> 0xfffffff0087328a4 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2f8
0xfffffff00873289c: mov	w2, #7284
0xfffffff0087328a0: b	#38936 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0087328a4: ret
0xfffffff0087328a8: hint	#34
0xfffffff0087328ac: ret
0xfffffff0087328b0: hint	#34
0xfffffff0087328b4: ret
0xfffffff0087328b8: hint	#34
0xfffffff0087328bc: tbnz	w6, #0, #268 ; -> 0xfffffff0087329c8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x41c
0xfffffff0087328c0: ldr	w8, [x2, #280]
0xfffffff0087328c4: subs	w9, w8, #1                      ; =1
0xfffffff0087328c8: b.le	#48 ; -> 0xfffffff0087328f8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x34c
0xfffffff0087328cc: ldr	w10, [x2, #248]
0xfffffff0087328d0: cbnz	w10, #64 ; -> 0xfffffff008732910 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x364
0xfffffff0087328d4: add	x8, x0, #536                    ; =536
0xfffffff0087328d8: ubfiz	x9, x9, #2, #32
0xfffffff0087328dc: cmp	x9, w9, sxtw
0xfffffff0087328e0: add	x10, x8, w9, sxtw
0xfffffff0087328e4: add	x16, x8, x9
0xfffffff0087328e8: movk	x16, #11181, lsl #48
0xfffffff0087328ec: csel	x10, x10, x16, eq
0xfffffff0087328f0: str	wzr, [x10]
0xfffffff0087328f4: b	#68 ; -> 0xfffffff008732938 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x38c
0xfffffff0087328f8: ldr	w9, [x2, #252]
0xfffffff0087328fc: cmp	w9, #3                          ; =3
0xfffffff008732900: b.lt	#104 ; -> 0xfffffff008732968 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x3bc
0xfffffff008732904: ldr	w9, [x2, #248]
0xfffffff008732908: cmp	w9, #3                          ; =3
0xfffffff00873290c: b.ne	#92 ; -> 0xfffffff008732968 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x3bc
0xfffffff008732910: add	x9, x0, #536                    ; =536
0xfffffff008732914: sbfiz	x8, x8, #2, #32
0xfffffff008732918: sub	x8, x8, #4                      ; =4
0xfffffff00873291c: cmp	x8, w8, sxtw
0xfffffff008732920: add	x10, x9, w8, sxtw
0xfffffff008732924: add	x16, x9, x8
0xfffffff008732928: movk	x16, #11181, lsl #48
0xfffffff00873292c: csel	x10, x10, x16, eq
0xfffffff008732930: mov	w8, #2
0xfffffff008732934: str	w8, [x10]
0xfffffff008732938: add	x8, x0, #508                    ; =508
0xfffffff00873293c: ldrsw	x9, [x2, #280]
0xfffffff008732940: lsl	x9, x9, #2
0xfffffff008732944: sub	x9, x9, #4                      ; =4
0xfffffff008732948: cmp	x9, w9, sxtw
0xfffffff00873294c: add	x10, x8, w9, sxtw
0xfffffff008732950: add	x16, x8, x9
0xfffffff008732954: movk	x16, #11181, lsl #48
0xfffffff008732958: csel	x10, x10, x16, eq
0xfffffff00873295c: mov	w8, #4
0xfffffff008732960: str	w8, [x10]
0xfffffff008732964: b	#100 ; -> 0xfffffff0087329c8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x41c
0xfffffff008732968: ldrb	w8, [x2, #233]
0xfffffff00873296c: tbnz	w8, #2, #40 ; -> 0xfffffff008732994 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x3e8
0xfffffff008732970: cmp	w5, #1                          ; =1
0xfffffff008732974: b.ne	#16 ; -> 0xfffffff008732984 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x3d8
0xfffffff008732978: ldr	w8, [x1, #100]
0xfffffff00873297c: cmp	w8, #1                          ; =1
0xfffffff008732980: b.eq	#56 ; -> 0xfffffff0087329b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x40c
0xfffffff008732984: ldr	w8, [x2, #248]
0xfffffff008732988: cbz	w8, #48 ; -> 0xfffffff0087329b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x40c
0xfffffff00873298c: mov	w8, #1
0xfffffff008732990: b	#52 ; -> 0xfffffff0087329c4 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x418
0xfffffff008732994: mov	w8, #1
0xfffffff008732998: str	w8, [x0, #536]
0xfffffff00873299c: ldr	w8, [x2, #248]
0xfffffff0087329a0: cmp	w8, #4                          ; =4
0xfffffff0087329a4: b.eq	#28 ; -> 0xfffffff0087329c0 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x414
0xfffffff0087329a8: cmp	w8, #3                          ; =3
0xfffffff0087329ac: b.ne	#28 ; -> 0xfffffff0087329c8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x41c
0xfffffff0087329b0: mov	w8, #2
0xfffffff0087329b4: b	#16 ; -> 0xfffffff0087329c4 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x418
0xfffffff0087329b8: str	wzr, [x0, #536]
0xfffffff0087329bc: b	#12 ; -> 0xfffffff0087329c8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x41c
0xfffffff0087329c0: mov	w8, #3
0xfffffff0087329c4: str	w8, [x0, #536]
0xfffffff0087329c8: mov	w0, #0
0xfffffff0087329cc: ret
