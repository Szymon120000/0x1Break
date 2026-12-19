0xfffffff0086ea38c: hint	#34
0xfffffff0086ea390: pacibsp
0xfffffff0086ea394: sub	sp, sp, #144                    ; =144
0xfffffff0086ea398: stp	x22, x21, [sp, #96]
0xfffffff0086ea39c: stp	x20, x19, [sp, #112]
0xfffffff0086ea3a0: stp	x29, x30, [sp, #128]
0xfffffff0086ea3a4: add	x29, sp, #128                   ; =128
0xfffffff0086ea3a8: mov	x19, x0
0xfffffff0086ea3ac: mov	w0, #96
0xfffffff0086ea3b0: mov	w1, #7
0xfffffff0086ea3b4: bl	#-342840 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea3b8: cbz	w0, #160 ; -> 0xfffffff0086ea458 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0xcc
0xfffffff0086ea3bc: mov	w0, #96
0xfffffff0086ea3c0: bl	#-342780 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea3c4: mov	x21, x0
0xfffffff0086ea3c8: bl	#141444 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea3cc: mov	x20, x0
0xfffffff0086ea3d0: mov	w0, #7
0xfffffff0086ea3d4: bl	#-342744 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea3d8: ldr	x8, [x19, #8]
0xfffffff0086ea3dc: cbz	w21, #56 ; -> 0xfffffff0086ea414 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x88
0xfffffff0086ea3e0: stp	x19, x8, [sp, #40]
0xfffffff0086ea3e4: adrp	x8, #-20811776
0xfffffff0086ea3e8: add	x9, x8, #2489                   ; =2489
0xfffffff0086ea3ec: adrp	x8, #-20807680
0xfffffff0086ea3f0: add	x8, x8, #863                    ; =863
0xfffffff0086ea3f4: stp	x8, x9, [sp, #24]
0xfffffff0086ea3f8: str	x0, [sp, #16]
0xfffffff0086ea3fc: mov	w8, #96
0xfffffff0086ea400: adrp	x0, #-21049344
0xfffffff0086ea404: add	x0, x0, #1935                   ; =1935
0xfffffff0086ea408: stp	x20, x8, [sp]
0xfffffff0086ea40c: bl	#335068 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086ea410: b	#72 ; -> 0xfffffff0086ea458 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0xcc
0xfffffff0086ea414: stp	x19, x8, [sp, #40]
0xfffffff0086ea418: adrp	x8, #-20811776
0xfffffff0086ea41c: add	x9, x8, #2489                   ; =2489
0xfffffff0086ea420: adrp	x8, #-20807680
0xfffffff0086ea424: add	x8, x8, #863                    ; =863
0xfffffff0086ea428: stp	x8, x9, [sp, #24]
0xfffffff0086ea42c: mov	w8, #96
0xfffffff0086ea430: stp	x8, x0, [sp, #8]
0xfffffff0086ea434: str	x20, [sp]
0xfffffff0086ea438: adrp	x0, #-21360640
0xfffffff0086ea43c: add	x0, x0, #2064                   ; =2064
0xfffffff0086ea440: adrp	x1, #-9146368
0xfffffff0086ea444: ldr	x1, [x1, #1024]
0xfffffff0086ea448: adrp	x3, #-20434944
0xfffffff0086ea44c: add	x3, x3, #988                    ; =988
0xfffffff0086ea450: mov	w2, #0
0xfffffff0086ea454: bl	#334772 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086ea458: ldr	w8, [x19, #16]
0xfffffff0086ea45c: cmp	w8, #3                          ; =3
0xfffffff0086ea460: b.gt	#52 ; -> 0xfffffff0086ea494 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x108
0xfffffff0086ea464: cmp	w8, #1                          ; =1
0xfffffff0086ea468: b.eq	#92 ; -> 0xfffffff0086ea4c4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x138
0xfffffff0086ea46c: cmp	w8, #2                          ; =2
0xfffffff0086ea470: b.eq	#264 ; -> 0xfffffff0086ea578 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x1ec
0xfffffff0086ea474: cmp	w8, #3                          ; =3
0xfffffff0086ea478: b.ne	#124 ; -> 0xfffffff0086ea4f4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x168
0xfffffff0086ea47c: ldr	x0, [x19, #32]
0xfffffff0086ea480: ldr	x1, [x19, #48]
0xfffffff0086ea484: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea488: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea48c: bl	#-666844 ; -> 0xfffffff0086477b0 __Z24AVE_IOP_GetCurrTime_LetoP7AVE_Reg+0x180
0xfffffff0086ea490: b	#276 ; -> 0xfffffff0086ea5a4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x218
0xfffffff0086ea494: cmp	w8, #4                          ; =4
0xfffffff0086ea498: b.eq	#68 ; -> 0xfffffff0086ea4dc __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x150
0xfffffff0086ea49c: cmp	w8, #5                          ; =5
0xfffffff0086ea4a0: b.eq	#240 ; -> 0xfffffff0086ea590 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x204
0xfffffff0086ea4a4: cmp	w8, #6                          ; =6
0xfffffff0086ea4a8: b.ne	#76 ; -> 0xfffffff0086ea4f4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x168
0xfffffff0086ea4ac: ldr	x0, [x19, #32]
0xfffffff0086ea4b0: ldr	x1, [x19, #48]
0xfffffff0086ea4b4: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea4b8: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea4bc: bl	#-406996 ; -> 0xfffffff008686ee8 __Z26AVE_IOP_GetCurrTime_TethysP7AVE_Reg+0x178
0xfffffff0086ea4c0: b	#228 ; -> 0xfffffff0086ea5a4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x218
0xfffffff0086ea4c4: ldr	x0, [x19, #32]
0xfffffff0086ea4c8: ldr	x1, [x19, #48]
0xfffffff0086ea4cc: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea4d0: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea4d4: bl	#124252 ; -> 0xfffffff008708a30 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x1b4
0xfffffff0086ea4d8: b	#204 ; -> 0xfffffff0086ea5a4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x218
0xfffffff0086ea4dc: ldr	x0, [x19, #32]
0xfffffff0086ea4e0: ldr	x1, [x19, #48]
0xfffffff0086ea4e4: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea4e8: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea4ec: bl	#-1028224 ; -> 0xfffffff0085ef46c __Z19AVE_MCTF_PrintPFCfgP17_S_AVE_MCTF_PFCfgjiPKci+0x1d0
0xfffffff0086ea4f0: b	#180 ; -> 0xfffffff0086ea5a4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x218
0xfffffff0086ea4f4: mov	w0, #96
0xfffffff0086ea4f8: mov	w1, #5
0xfffffff0086ea4fc: bl	#-343168 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea500: cbz	w0, #112 ; -> 0xfffffff0086ea570 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x1e4
0xfffffff0086ea504: mov	w0, #96
0xfffffff0086ea508: bl	#-343108 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea50c: mov	x21, x0
0xfffffff0086ea510: bl	#141116 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea514: mov	x20, x0
0xfffffff0086ea518: mov	w0, #5
0xfffffff0086ea51c: bl	#-343072 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea520: ldr	x8, [x19, #8]
0xfffffff0086ea524: ldr	x9, [x19, #32]
0xfffffff0086ea528: ldr	x10, [x9, #96]
0xfffffff0086ea52c: ldr	w11, [x19, #16]
0xfffffff0086ea530: cbz	w21, #520 ; -> 0xfffffff0086ea738 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x3ac
0xfffffff0086ea534: stp	x10, x11, [sp, #72]
0xfffffff0086ea538: stp	x8, x9, [sp, #56]
0xfffffff0086ea53c: mov	w8, #2011
0xfffffff0086ea540: adrp	x9, #-20811776
0xfffffff0086ea544: add	x9, x9, #2489                   ; =2489
0xfffffff0086ea548: stp	x8, x19, [sp, #40]
0xfffffff0086ea54c: adrp	x8, #-20807680
0xfffffff0086ea550: add	x8, x8, #863                    ; =863
0xfffffff0086ea554: stp	x8, x9, [sp, #24]
0xfffffff0086ea558: str	x0, [sp, #16]
0xfffffff0086ea55c: mov	w8, #96
0xfffffff0086ea560: adrp	x0, #-20811776
0xfffffff0086ea564: add	x0, x0, #2505                   ; =2505
0xfffffff0086ea568: stp	x20, x8, [sp]
0xfffffff0086ea56c: bl	#334716 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086ea570: mov	w20, #0
0xfffffff0086ea574: b	#52 ; -> 0xfffffff0086ea5a8 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x21c
0xfffffff0086ea578: ldr	x0, [x19, #32]
0xfffffff0086ea57c: ldr	x1, [x19, #48]
0xfffffff0086ea580: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea584: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea588: bl	#205400 ; -> 0xfffffff00871c7e0 __Z25AVE_Prop_PFCfg_LRME_PrintP22_S_AVE_Prop_PFCfg_LRMEjiPKci+0x260
0xfffffff0086ea58c: b	#24 ; -> 0xfffffff0086ea5a4 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x218
0xfffffff0086ea590: ldr	x0, [x19, #32]
0xfffffff0086ea594: ldr	x1, [x19, #48]
0xfffffff0086ea598: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea59c: add	x2, x8, #1432                   ; =1432
0xfffffff0086ea5a0: bl	#-1497840 ; -> 0xfffffff00857cab0 __Z25AVE_DevCap_PixelFmt_PrintPK22_S_AVE_DevCap_PixelFmtjiPKci+0x30c
0xfffffff0086ea5a4: mov	x20, x0
0xfffffff0086ea5a8: mov	w0, #96
0xfffffff0086ea5ac: mov	w1, #6
0xfffffff0086ea5b0: bl	#-343348 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea5b4: cbz	w0, #168 ; -> 0xfffffff0086ea65c __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x2d0
0xfffffff0086ea5b8: mov	w0, #96
0xfffffff0086ea5bc: bl	#-343288 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea5c0: mov	x22, x0
0xfffffff0086ea5c4: bl	#140936 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea5c8: mov	x21, x0
0xfffffff0086ea5cc: mov	w0, #6
0xfffffff0086ea5d0: bl	#-343252 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea5d4: ldr	x8, [x19, #8]
0xfffffff0086ea5d8: cbz	w22, #60 ; -> 0xfffffff0086ea614 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x288
0xfffffff0086ea5dc: stp	x19, x8, [sp, #48]
0xfffffff0086ea5e0: mov	w8, #2017
0xfffffff0086ea5e4: adrp	x9, #-20811776
0xfffffff0086ea5e8: add	x9, x9, #2489                   ; =2489
0xfffffff0086ea5ec: stp	x9, x8, [sp, #32]
0xfffffff0086ea5f0: adrp	x8, #-20807680
0xfffffff0086ea5f4: add	x8, x8, #863                    ; =863
0xfffffff0086ea5f8: stp	x0, x8, [sp, #16]
0xfffffff0086ea5fc: mov	w8, #96
0xfffffff0086ea600: adrp	x0, #-20811776
0xfffffff0086ea604: add	x0, x0, #2573                   ; =2573
0xfffffff0086ea608: stp	x21, x8, [sp]
0xfffffff0086ea60c: bl	#334556 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086ea610: b	#76 ; -> 0xfffffff0086ea65c __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x2d0
0xfffffff0086ea614: stp	x19, x8, [sp, #48]
0xfffffff0086ea618: mov	w8, #2017
0xfffffff0086ea61c: adrp	x9, #-20811776
0xfffffff0086ea620: add	x9, x9, #2489                   ; =2489
0xfffffff0086ea624: stp	x9, x8, [sp, #32]
0xfffffff0086ea628: adrp	x8, #-20807680
0xfffffff0086ea62c: add	x8, x8, #863                    ; =863
0xfffffff0086ea630: stp	x0, x8, [sp, #16]
0xfffffff0086ea634: mov	w8, #96
0xfffffff0086ea638: stp	x21, x8, [sp]
0xfffffff0086ea63c: adrp	x0, #-21360640
0xfffffff0086ea640: add	x0, x0, #2064                   ; =2064
0xfffffff0086ea644: adrp	x1, #-9146368
0xfffffff0086ea648: ldr	x1, [x1, #1024]
0xfffffff0086ea64c: adrp	x3, #-20434944
0xfffffff0086ea650: add	x3, x3, #1092                   ; =1092
0xfffffff0086ea654: mov	w2, #0
0xfffffff0086ea658: bl	#334256 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086ea65c: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086ea660: add	x0, x8, #1432                   ; =1432
0xfffffff0086ea664: mov	w1, #96
0xfffffff0086ea668: mov	w2, #6
0xfffffff0086ea66c: bl	#-111068 ; -> 0xfffffff0086cf490 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji
0xfffffff0086ea670: mov	w0, #96
0xfffffff0086ea674: mov	w1, #7
0xfffffff0086ea678: bl	#-343548 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea67c: cbz	w0, #164 ; -> 0xfffffff0086ea720 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x394
0xfffffff0086ea680: mov	w0, #96
0xfffffff0086ea684: bl	#-343488 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea688: mov	x22, x0
0xfffffff0086ea68c: bl	#140736 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea690: mov	x21, x0
0xfffffff0086ea694: mov	w0, #7
0xfffffff0086ea698: bl	#-343452 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea69c: ldr	x8, [x19, #8]
0xfffffff0086ea6a0: cbz	w22, #56 ; -> 0xfffffff0086ea6d8 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x34c
0xfffffff0086ea6a4: stp	x8, x20, [sp, #48]
0xfffffff0086ea6a8: adrp	x8, #-20811776
0xfffffff0086ea6ac: add	x8, x8, #2489                   ; =2489
0xfffffff0086ea6b0: stp	x8, x19, [sp, #32]
0xfffffff0086ea6b4: adrp	x8, #-20807680
0xfffffff0086ea6b8: add	x8, x8, #863                    ; =863
0xfffffff0086ea6bc: stp	x0, x8, [sp, #16]
0xfffffff0086ea6c0: mov	w8, #96
0xfffffff0086ea6c4: adrp	x0, #-21049344
0xfffffff0086ea6c8: add	x0, x0, #2023                   ; =2023
0xfffffff0086ea6cc: stp	x21, x8, [sp]
0xfffffff0086ea6d0: bl	#334360 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086ea6d4: b	#76 ; -> 0xfffffff0086ea720 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x394
0xfffffff0086ea6d8: mov	x9, x20
0xfffffff0086ea6dc: stp	x8, x9, [sp, #48]
0xfffffff0086ea6e0: adrp	x8, #-20811776
0xfffffff0086ea6e4: add	x8, x8, #2489                   ; =2489
0xfffffff0086ea6e8: stp	x8, x19, [sp, #32]
0xfffffff0086ea6ec: adrp	x8, #-20807680
0xfffffff0086ea6f0: add	x8, x8, #863                    ; =863
0xfffffff0086ea6f4: stp	x0, x8, [sp, #16]
0xfffffff0086ea6f8: mov	w8, #96
0xfffffff0086ea6fc: stp	x21, x8, [sp]
0xfffffff0086ea700: adrp	x0, #-21360640
0xfffffff0086ea704: add	x0, x0, #2064                   ; =2064
0xfffffff0086ea708: adrp	x1, #-9146368
0xfffffff0086ea70c: ldr	x1, [x1, #1024]
0xfffffff0086ea710: adrp	x3, #-20434944
0xfffffff0086ea714: add	x3, x3, #1139                   ; =1139
0xfffffff0086ea718: mov	w2, #0
0xfffffff0086ea71c: bl	#334060 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086ea720: mov	x0, x20
0xfffffff0086ea724: ldp	x29, x30, [sp, #128]
0xfffffff0086ea728: ldp	x20, x19, [sp, #112]
0xfffffff0086ea72c: ldp	x22, x21, [sp, #96]
0xfffffff0086ea730: add	sp, sp, #144                    ; =144
0xfffffff0086ea734: retab
0xfffffff0086ea738: stp	x10, x11, [sp, #72]
0xfffffff0086ea73c: stp	x8, x9, [sp, #56]
0xfffffff0086ea740: mov	w8, #2011
0xfffffff0086ea744: adrp	x9, #-20811776
0xfffffff0086ea748: add	x9, x9, #2489                   ; =2489
0xfffffff0086ea74c: stp	x8, x19, [sp, #40]
0xfffffff0086ea750: adrp	x8, #-20807680
0xfffffff0086ea754: add	x8, x8, #863                    ; =863
0xfffffff0086ea758: stp	x8, x9, [sp, #24]
0xfffffff0086ea75c: mov	w8, #96
0xfffffff0086ea760: adrp	x3, #-20434944
0xfffffff0086ea764: add	x3, x3, #1025                   ; =1025
0xfffffff0086ea768: stp	x8, x0, [sp, #8]
0xfffffff0086ea76c: str	x20, [sp]
0xfffffff0086ea770: adrp	x0, #-21360640
0xfffffff0086ea774: add	x0, x0, #2064                   ; =2064
0xfffffff0086ea778: adrp	x1, #-9146368
0xfffffff0086ea77c: ldr	x1, [x1, #1024]
0xfffffff0086ea780: mov	w2, #0
0xfffffff0086ea784: bl	#333956 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086ea788: mov	w20, #0
0xfffffff0086ea78c: b	#-484 ; -> 0xfffffff0086ea5a8 __ZN10AVE_MD_SVE15CalcSurfaceInfoEv+0x21c
