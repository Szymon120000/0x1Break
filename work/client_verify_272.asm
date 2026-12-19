0xfffffff0086136c8: hint	#34
0xfffffff0086136cc: pacibsp
0xfffffff0086136d0: sub	sp, sp, #144                    ; =144
0xfffffff0086136d4: stp	x24, x23, [sp, #80]
0xfffffff0086136d8: stp	x22, x21, [sp, #96]
0xfffffff0086136dc: stp	x20, x19, [sp, #112]
0xfffffff0086136e0: stp	x29, x30, [sp, #128]
0xfffffff0086136e4: add	x29, sp, #128                   ; =128
0xfffffff0086136e8: mov	x21, x2
0xfffffff0086136ec: mov	x22, x1
0xfffffff0086136f0: mov	x20, x0
0xfffffff0086136f4: bl	#-2488 ; -> 0xfffffff008612d3c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data
0xfffffff0086136f8: mov	x19, x0
0xfffffff0086136fc: cbz	w0, #112 ; -> 0xfffffff00861376c __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xa4
0xfffffff008613700: mov	w0, #116
0xfffffff008613704: mov	w1, #4
0xfffffff008613708: bl	#754144 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00861370c: cbz	w0, #660 ; -> 0xfffffff0086139a0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d8
0xfffffff008613710: mov	w0, #116
0xfffffff008613714: bl	#754204 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008613718: mov	x23, x0
0xfffffff00861371c: bl	#1239692 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008613720: mov	x21, x0
0xfffffff008613724: mov	w0, #4
0xfffffff008613728: bl	#754240 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00861372c: cbz	w23, #272 ; -> 0xfffffff00861383c __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x174
0xfffffff008613730: stp	x22, x19, [sp, #56]
0xfffffff008613734: adrp	x8, #-20144128
0xfffffff008613738: add	x8, x8, #1442                   ; =1442
0xfffffff00861373c: mov	w9, #1598
0xfffffff008613740: stp	x8, x20, [sp, #40]
0xfffffff008613744: adrp	x8, #-20049920
0xfffffff008613748: add	x8, x8, #3253                   ; =3253
0xfffffff00861374c: stp	x8, x9, [sp, #24]
0xfffffff008613750: str	x0, [sp, #16]
0xfffffff008613754: mov	w8, #116
0xfffffff008613758: adrp	x0, #-20049920
0xfffffff00861375c: add	x0, x0, #3194                   ; =3194
0xfffffff008613760: stp	x21, x8, [sp]
0xfffffff008613764: bl	#1433332 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008613768: b	#568 ; -> 0xfffffff0086139a0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d8
0xfffffff00861376c: mov	w8, #6984
0xfffffff008613770: add	x0, x20, x8
0xfffffff008613774: mov	x1, x21
0xfffffff008613778: mov	w2, #1472
0xfffffff00861377c: bl	#1433260 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff008613780: mov	w8, #8456
0xfffffff008613784: mov	w9, #5288
0xfffffff008613788: add	x0, x20, x8
0xfffffff00861378c: add	x1, x21, x9
0xfffffff008613790: mov	w2, #276
0xfffffff008613794: bl	#1433236 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff008613798: mov	w8, #8732
0xfffffff00861379c: mov	w9, #5564
0xfffffff0086137a0: add	x0, x20, x8
0xfffffff0086137a4: add	x1, x21, x9
0xfffffff0086137a8: mov	w2, #708
0xfffffff0086137ac: bl	#1433212 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0086137b0: ldr	w8, [x20, #8024]
0xfffffff0086137b4: cmp	w8, #0                          ; =0
0xfffffff0086137b8: b.gt	#12 ; -> 0xfffffff0086137c4 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xfc
0xfffffff0086137bc: mov	w8, #30
0xfffffff0086137c0: str	w8, [x20, #8024]
0xfffffff0086137c4: ldr	w8, [x20, #624]
0xfffffff0086137c8: cmp	w8, #3                          ; =3
0xfffffff0086137cc: b.eq	#320 ; -> 0xfffffff00861390c __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x244
0xfffffff0086137d0: cmp	w8, #2                          ; =2
0xfffffff0086137d4: b.eq	#188 ; -> 0xfffffff008613890 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1c8
0xfffffff0086137d8: cmp	w8, #1                          ; =1
0xfffffff0086137dc: b.ne	#408 ; -> 0xfffffff008613974 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2ac
0xfffffff0086137e0: mov	w8, #11828
0xfffffff0086137e4: ldr	q0, [x21, #6272]
0xfffffff0086137e8: add	x8, x20, x8
0xfffffff0086137ec: ldr	q1, [x21, #6288]
0xfffffff0086137f0: ldr	q2, [x21, #6304]
0xfffffff0086137f4: ldr	q3, [x21, #6320]
0xfffffff0086137f8: ldr	q4, [x21, #6336]
0xfffffff0086137fc: ldr	q5, [x21, #6352]
0xfffffff008613800: ldr	q6, [x21, #6368]
0xfffffff008613804: ldr	q7, [x21, #6384]
0xfffffff008613808: stp	q6, q7, [x8, #96]
0xfffffff00861380c: stp	q4, q5, [x8, #64]
0xfffffff008613810: stp	q2, q3, [x8, #32]
0xfffffff008613814: stp	q0, q1, [x8]
0xfffffff008613818: mov	w8, #13116
0xfffffff00861381c: add	x0, x20, x8
0xfffffff008613820: mov	w1, #1056
0xfffffff008613824: bl	#1432980 ; -> 0xfffffff0087715b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff008613828: mov	w8, #11956
0xfffffff00861382c: add	x0, x20, x8
0xfffffff008613830: mov	w1, #1032
0xfffffff008613834: bl	#1432964 ; -> 0xfffffff0087715b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff008613838: b	#316 ; -> 0xfffffff008613974 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2ac
0xfffffff00861383c: mov	x8, x19
0xfffffff008613840: stp	x22, x8, [sp, #56]
0xfffffff008613844: adrp	x8, #-20144128
0xfffffff008613848: add	x8, x8, #1442                   ; =1442
0xfffffff00861384c: mov	w9, #1598
0xfffffff008613850: stp	x8, x20, [sp, #40]
0xfffffff008613854: adrp	x8, #-20049920
0xfffffff008613858: add	x8, x8, #3253                   ; =3253
0xfffffff00861385c: stp	x8, x9, [sp, #24]
0xfffffff008613860: mov	w8, #116
0xfffffff008613864: stp	x8, x0, [sp, #8]
0xfffffff008613868: str	x21, [sp]
0xfffffff00861386c: adrp	x0, #-20459520
0xfffffff008613870: add	x0, x0, #1232                   ; =1232
0xfffffff008613874: adrp	x1, #-8200192
0xfffffff008613878: ldr	x1, [x1, #3800]
0xfffffff00861387c: adrp	x3, #-19742720
0xfffffff008613880: add	x3, x3, #353                    ; =353
0xfffffff008613884: mov	w2, #0
0xfffffff008613888: bl	#1432816 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00861388c: b	#276 ; -> 0xfffffff0086139a0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d8
0xfffffff008613890: mov	w8, #14176
0xfffffff008613894: mov	w9, #6272
0xfffffff008613898: add	x0, x20, x8
0xfffffff00861389c: add	x1, x21, x9
0xfffffff0086138a0: mov	w2, #10960
0xfffffff0086138a4: bl	#1432964 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0086138a8: mov	w8, #25136
0xfffffff0086138ac: mov	w9, #17232
0xfffffff0086138b0: add	x0, x20, x8
0xfffffff0086138b4: add	x1, x21, x9
0xfffffff0086138b8: mov	w2, #14568
0xfffffff0086138bc: bl	#1432940 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0086138c0: mov	w8, #39704
0xfffffff0086138c4: mov	w9, #31800
0xfffffff0086138c8: add	x0, x20, x8
0xfffffff0086138cc: add	x1, x21, x9
0xfffffff0086138d0: mov	w2, #17152
0xfffffff0086138d4: bl	#1432916 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0086138d8: mov	w8, #56856
0xfffffff0086138dc: mov	w9, #48952
0xfffffff0086138e0: add	x0, x20, x8
0xfffffff0086138e4: add	x1, x21, x9
0xfffffff0086138e8: mov	w2, #3016
0xfffffff0086138ec: bl	#1432892 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0086138f0: mov	w8, #59872
0xfffffff0086138f4: mov	w9, #51968
0xfffffff0086138f8: add	x0, x20, x8
0xfffffff0086138fc: add	x1, x21, x9
0xfffffff008613900: mov	w2, #24024
0xfffffff008613904: bl	#1432868 ; -> 0xfffffff008771628 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff008613908: b	#108 ; -> 0xfffffff008613974 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2ac
0xfffffff00861390c: mov	w8, #11828
0xfffffff008613910: ldr	q0, [x21, #6272]
0xfffffff008613914: add	x8, x20, x8
0xfffffff008613918: ldr	q1, [x21, #6288]
0xfffffff00861391c: ldr	x9, [x21, #6304]
0xfffffff008613920: str	x9, [x8, #32]
0xfffffff008613924: stp	q0, q1, [x8]
0xfffffff008613928: mov	w8, #11956
0xfffffff00861392c: add	x8, x20, x8
0xfffffff008613930: str	wzr, [x20, #12436]
0xfffffff008613934: movi	v0.2d, #0000000000000000
0xfffffff008613938: stp	q0, q0, [x8]
0xfffffff00861393c: stp	q0, q0, [x8, #32]
0xfffffff008613940: stp	q0, q0, [x8, #64]
0xfffffff008613944: stp	q0, q0, [x8, #96]
0xfffffff008613948: stp	q0, q0, [x8, #128]
0xfffffff00861394c: stp	q0, q0, [x8, #160]
0xfffffff008613950: stp	q0, q0, [x8, #192]
0xfffffff008613954: stp	q0, q0, [x8, #224]
0xfffffff008613958: stp	q0, q0, [x8, #256]
0xfffffff00861395c: stp	q0, q0, [x8, #288]
0xfffffff008613960: stp	q0, q0, [x8, #320]
0xfffffff008613964: stp	q0, q0, [x8, #352]
0xfffffff008613968: stp	q0, q0, [x8, #384]
0xfffffff00861396c: stp	q0, q0, [x8, #416]
0xfffffff008613970: stp	q0, q0, [x8, #448]
0xfffffff008613974: add	x0, x20, #3160                  ; =3160
0xfffffff008613978: add	x1, x21, #1472                  ; =1472
0xfffffff00861397c: mov	w2, #3816
0xfffffff008613980: bl	#1432728 ; -> 0xfffffff008771618 __ZN11AVE_Surface9KernelMapEv.cold.1+0x700
0xfffffff008613984: ldr	w8, [x20, #616]
0xfffffff008613988: cmp	w8, #1                          ; =1
0xfffffff00861398c: b.ne	#12 ; -> 0xfffffff008613998 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d0
0xfffffff008613990: ldr	w8, [x20, #7076]
0xfffffff008613994: str	w8, [x20, #620]
0xfffffff008613998: ldr	w8, [x20, #7008]
0xfffffff00861399c: str	w8, [x20, #636]
0xfffffff0086139a0: mov	x0, x19
0xfffffff0086139a4: ldp	x29, x30, [sp, #128]
0xfffffff0086139a8: ldp	x20, x19, [sp, #112]
0xfffffff0086139ac: ldp	x22, x21, [sp, #96]
0xfffffff0086139b0: ldp	x24, x23, [sp, #80]
0xfffffff0086139b4: add	sp, sp, #144                    ; =144
0xfffffff0086139b8: retab
