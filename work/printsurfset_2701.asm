0xfffffff0086cf490: hint	#34
0xfffffff0086cf494: pacibsp
0xfffffff0086cf498: sub	sp, sp, #192                    ; =192
0xfffffff0086cf49c: stp	x26, x25, [sp, #112]
0xfffffff0086cf4a0: stp	x24, x23, [sp, #128]
0xfffffff0086cf4a4: stp	x22, x21, [sp, #144]
0xfffffff0086cf4a8: stp	x20, x19, [sp, #160]
0xfffffff0086cf4ac: stp	x29, x30, [sp, #176]
0xfffffff0086cf4b0: add	x29, sp, #176                   ; =176
0xfffffff0086cf4b4: cbz	x0, #144 ; -> 0xfffffff0086cf544 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb4
0xfffffff0086cf4b8: mov	x21, x2
0xfffffff0086cf4bc: mov	x19, x1
0xfffffff0086cf4c0: mov	x20, x0
0xfffffff0086cf4c4: mov	x0, x1
0xfffffff0086cf4c8: mov	x1, x2
0xfffffff0086cf4cc: bl	#-232528 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf4d0: cbz	w0, #9844 ; -> 0xfffffff0086d1b44 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x26b4
0xfffffff0086cf4d4: mov	w0, #5
0xfffffff0086cf4d8: bl	#231324 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cf4dc: mov	x23, x0
0xfffffff0086cf4e0: mov	x0, x19
0xfffffff0086cf4e4: mov	x1, x21
0xfffffff0086cf4e8: bl	#-232556 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf4ec: cbz	w0, #428 ; -> 0xfffffff0086cf698 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x208
0xfffffff0086cf4f0: mov	x0, x19
0xfffffff0086cf4f4: bl	#-232496 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cf4f8: tbnz	w21, #31, #260 ; -> 0xfffffff0086cf5fc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x16c
0xfffffff0086cf4fc: and	w24, w21, #0x20
0xfffffff0086cf500: eor	w25, w0, #0x1
0xfffffff0086cf504: bl	#251720 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cf508: mov	x22, x0
0xfffffff0086cf50c: mov	x0, x21
0xfffffff0086cf510: bl	#-232468 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cf514: ldr	x8, [x23]
0xfffffff0086cf518: ldr	x9, [x20, #192]
0xfffffff0086cf51c: orr	w12, w25, w24, lsr #5
0xfffffff0086cf520: ldp	w10, w11, [x20, #216]
0xfffffff0086cf524: tbnz	w12, #0, #264 ; -> 0xfffffff0086cf62c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x19c
0xfffffff0086cf528: stp	x10, x11, [sp, #40]
0xfffffff0086cf52c: stp	x8, x9, [sp, #24]
0xfffffff0086cf530: stp	x19, x0, [sp, #8]
0xfffffff0086cf534: adrp	x0, #-20713472
0xfffffff0086cf538: add	x0, x0, #2620                   ; =2620
0xfffffff0086cf53c: str	x22, [sp]
0xfffffff0086cf540: b	#228 ; -> 0xfffffff0086cf624 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x194
0xfffffff0086cf544: mov	w0, #76
0xfffffff0086cf548: mov	w1, #4
0xfffffff0086cf54c: bl	#-232656 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf550: cbz	w0, #164 ; -> 0xfffffff0086cf5f4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x164
0xfffffff0086cf554: mov	w0, #76
0xfffffff0086cf558: bl	#-232596 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cf55c: mov	x20, x0
0xfffffff0086cf560: bl	#251628 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cf564: mov	x19, x0
0xfffffff0086cf568: mov	w0, #4
0xfffffff0086cf56c: bl	#-232560 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cf570: cbz	w20, #60 ; -> 0xfffffff0086cf5ac __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x11c
0xfffffff0086cf574: adrp	x8, #-20713472
0xfffffff0086cf578: add	x8, x8, #2561                   ; =2561
0xfffffff0086cf57c: mov	w9, #63
0xfffffff0086cf580: stp	x8, xzr, [sp, #40]
0xfffffff0086cf584: adrp	x8, #-20713472
0xfffffff0086cf588: add	x8, x8, #2577                   ; =2577
0xfffffff0086cf58c: stp	x8, x9, [sp, #24]
0xfffffff0086cf590: str	x0, [sp, #16]
0xfffffff0086cf594: mov	w8, #76
0xfffffff0086cf598: adrp	x0, #-20934656
0xfffffff0086cf59c: add	x0, x0, #556                    ; =556
0xfffffff0086cf5a0: stp	x19, x8, [sp]
0xfffffff0086cf5a4: bl	#445252 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cf5a8: b	#76 ; -> 0xfffffff0086cf5f4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x164
0xfffffff0086cf5ac: adrp	x8, #-20713472
0xfffffff0086cf5b0: add	x8, x8, #2561                   ; =2561
0xfffffff0086cf5b4: mov	w9, #63
0xfffffff0086cf5b8: stp	x8, xzr, [sp, #40]
0xfffffff0086cf5bc: adrp	x8, #-20713472
0xfffffff0086cf5c0: add	x8, x8, #2577                   ; =2577
0xfffffff0086cf5c4: stp	x8, x9, [sp, #24]
0xfffffff0086cf5c8: mov	w8, #76
0xfffffff0086cf5cc: stp	x8, x0, [sp, #8]
0xfffffff0086cf5d0: str	x19, [sp]
0xfffffff0086cf5d4: adrp	x0, #-21250048
0xfffffff0086cf5d8: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf5dc: adrp	x1, #-9035776
0xfffffff0086cf5e0: ldr	x1, [x1, #1024]
0xfffffff0086cf5e4: adrp	x3, #-20344832
0xfffffff0086cf5e8: add	x3, x3, #546                    ; =546
0xfffffff0086cf5ec: mov	w2, #0
0xfffffff0086cf5f0: bl	#444952 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf5f4: mov	w0, #-1001
0xfffffff0086cf5f8: b	#9548 ; -> 0xfffffff0086d1b44 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x26b4
0xfffffff0086cf5fc: cbz	w0, #104 ; -> 0xfffffff0086cf664 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1d4
0xfffffff0086cf600: neg	w8, w21
0xfffffff0086cf604: tbnz	w8, #5, #96 ; -> 0xfffffff0086cf664 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1d4
0xfffffff0086cf608: ldr	x8, [x23]
0xfffffff0086cf60c: ldr	x9, [x20, #192]
0xfffffff0086cf610: ldp	w10, w11, [x20, #216]
0xfffffff0086cf614: stp	x10, x11, [sp, #16]
0xfffffff0086cf618: stp	x8, x9, [sp]
0xfffffff0086cf61c: adrp	x0, #-20713472
0xfffffff0086cf620: add	x0, x0, #2601                   ; =2601
0xfffffff0086cf624: bl	#445124 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cf628: b	#112 ; -> 0xfffffff0086cf698 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x208
0xfffffff0086cf62c: stp	x10, x11, [sp, #40]
0xfffffff0086cf630: stp	x8, x9, [sp, #24]
0xfffffff0086cf634: mov	x8, x19
0xfffffff0086cf638: stp	x8, x0, [sp, #8]
0xfffffff0086cf63c: str	x22, [sp]
0xfffffff0086cf640: adrp	x0, #-21250048
0xfffffff0086cf644: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf648: adrp	x1, #-9035776
0xfffffff0086cf64c: ldr	x1, [x1, #1024]
0xfffffff0086cf650: adrp	x3, #-20344832
0xfffffff0086cf654: add	x3, x3, #611                    ; =611
0xfffffff0086cf658: mov	w2, #0
0xfffffff0086cf65c: bl	#444844 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf660: b	#56 ; -> 0xfffffff0086cf698 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x208
0xfffffff0086cf664: ldr	x8, [x23]
0xfffffff0086cf668: ldr	x9, [x20, #192]
0xfffffff0086cf66c: ldp	w10, w11, [x20, #216]
0xfffffff0086cf670: stp	x10, x11, [sp, #16]
0xfffffff0086cf674: stp	x8, x9, [sp]
0xfffffff0086cf678: adrp	x0, #-21250048
0xfffffff0086cf67c: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf680: adrp	x1, #-9035776
0xfffffff0086cf684: ldr	x1, [x1, #1024]
0xfffffff0086cf688: adrp	x3, #-20344832
0xfffffff0086cf68c: add	x3, x3, #593                    ; =593
0xfffffff0086cf690: mov	w2, #0
0xfffffff0086cf694: bl	#444788 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf698: mov	w0, #6
0xfffffff0086cf69c: bl	#230872 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cf6a0: mov	x23, x0
0xfffffff0086cf6a4: mov	x0, x19
0xfffffff0086cf6a8: mov	x1, x21
0xfffffff0086cf6ac: bl	#-233008 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf6b0: cbz	w0, #380 ; -> 0xfffffff0086cf82c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x39c
0xfffffff0086cf6b4: mov	x0, x19
0xfffffff0086cf6b8: bl	#-232948 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cf6bc: tbnz	w21, #31, #120 ; -> 0xfffffff0086cf734 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x2a4
0xfffffff0086cf6c0: and	w24, w21, #0x20
0xfffffff0086cf6c4: eor	w25, w0, #0x1
0xfffffff0086cf6c8: bl	#251268 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cf6cc: mov	x22, x0
0xfffffff0086cf6d0: mov	x0, x21
0xfffffff0086cf6d4: bl	#-232920 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cf6d8: ldr	x8, [x23]
0xfffffff0086cf6dc: ldr	x9, [x20, #240]
0xfffffff0086cf6e0: ldr	w10, [x20, #256]
0xfffffff0086cf6e4: ldr	w11, [x20, #260]
0xfffffff0086cf6e8: ldr	w12, [x20, #264]
0xfffffff0086cf6ec: ldr	w13, [x20, #268]
0xfffffff0086cf6f0: ldr	w14, [x20, #272]
0xfffffff0086cf6f4: ldr	w15, [x20, #276]
0xfffffff0086cf6f8: ldr	w16, [x20, #280]
0xfffffff0086cf6fc: orr	w1, w25, w24, lsr #5
0xfffffff0086cf700: ldr	w17, [x20, #284]
0xfffffff0086cf704: tbnz	w1, #0, #136 ; -> 0xfffffff0086cf78c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x2fc
0xfffffff0086cf708: stp	x16, x17, [sp, #88]
0xfffffff0086cf70c: stp	x14, x15, [sp, #72]
0xfffffff0086cf710: stp	x12, x13, [sp, #56]
0xfffffff0086cf714: stp	x10, x11, [sp, #40]
0xfffffff0086cf718: stp	x8, x9, [sp, #24]
0xfffffff0086cf71c: str	x0, [sp, #16]
0xfffffff0086cf720: mov	x8, x19
0xfffffff0086cf724: adrp	x0, #-20713472
0xfffffff0086cf728: add	x0, x0, #2694                   ; =2694
0xfffffff0086cf72c: stp	x22, x8, [sp]
0xfffffff0086cf730: b	#84 ; -> 0xfffffff0086cf784 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x2f4
0xfffffff0086cf734: cbz	w0, #156 ; -> 0xfffffff0086cf7d0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x340
0xfffffff0086cf738: neg	w8, w21
0xfffffff0086cf73c: tbnz	w8, #5, #148 ; -> 0xfffffff0086cf7d0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x340
0xfffffff0086cf740: ldr	x8, [x23]
0xfffffff0086cf744: ldr	x9, [x20, #240]
0xfffffff0086cf748: ldr	w10, [x20, #256]
0xfffffff0086cf74c: ldr	w11, [x20, #260]
0xfffffff0086cf750: ldr	w12, [x20, #264]
0xfffffff0086cf754: ldr	w13, [x20, #268]
0xfffffff0086cf758: ldr	w14, [x20, #272]
0xfffffff0086cf75c: ldr	w15, [x20, #276]
0xfffffff0086cf760: ldr	w16, [x20, #280]
0xfffffff0086cf764: ldr	w17, [x20, #284]
0xfffffff0086cf768: stp	x16, x17, [sp, #64]
0xfffffff0086cf76c: stp	x14, x15, [sp, #48]
0xfffffff0086cf770: stp	x12, x13, [sp, #32]
0xfffffff0086cf774: stp	x10, x11, [sp, #16]
0xfffffff0086cf778: adrp	x0, #-20713472
0xfffffff0086cf77c: add	x0, x0, #2655                   ; =2655
0xfffffff0086cf780: stp	x8, x9, [sp]
0xfffffff0086cf784: bl	#444772 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cf788: b	#164 ; -> 0xfffffff0086cf82c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x39c
0xfffffff0086cf78c: stp	x16, x17, [sp, #88]
0xfffffff0086cf790: stp	x14, x15, [sp, #72]
0xfffffff0086cf794: stp	x12, x13, [sp, #56]
0xfffffff0086cf798: stp	x10, x11, [sp, #40]
0xfffffff0086cf79c: stp	x8, x9, [sp, #24]
0xfffffff0086cf7a0: mov	x8, x19
0xfffffff0086cf7a4: adrp	x3, #-20344832
0xfffffff0086cf7a8: add	x3, x3, #683                    ; =683
0xfffffff0086cf7ac: stp	x8, x0, [sp, #8]
0xfffffff0086cf7b0: str	x22, [sp]
0xfffffff0086cf7b4: adrp	x0, #-21250048
0xfffffff0086cf7b8: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf7bc: adrp	x1, #-9035776
0xfffffff0086cf7c0: ldr	x1, [x1, #1024]
0xfffffff0086cf7c4: mov	w2, #0
0xfffffff0086cf7c8: bl	#444480 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf7cc: b	#96 ; -> 0xfffffff0086cf82c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x39c
0xfffffff0086cf7d0: ldr	x8, [x23]
0xfffffff0086cf7d4: ldr	x9, [x20, #240]
0xfffffff0086cf7d8: ldr	w10, [x20, #256]
0xfffffff0086cf7dc: ldr	w11, [x20, #260]
0xfffffff0086cf7e0: ldr	w12, [x20, #264]
0xfffffff0086cf7e4: ldr	w13, [x20, #268]
0xfffffff0086cf7e8: ldr	w14, [x20, #272]
0xfffffff0086cf7ec: ldr	w15, [x20, #276]
0xfffffff0086cf7f0: ldr	w16, [x20, #280]
0xfffffff0086cf7f4: ldr	w17, [x20, #284]
0xfffffff0086cf7f8: stp	x16, x17, [sp, #64]
0xfffffff0086cf7fc: stp	x14, x15, [sp, #48]
0xfffffff0086cf800: stp	x12, x13, [sp, #32]
0xfffffff0086cf804: stp	x10, x11, [sp, #16]
0xfffffff0086cf808: stp	x8, x9, [sp]
0xfffffff0086cf80c: adrp	x0, #-21250048
0xfffffff0086cf810: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf814: adrp	x1, #-9035776
0xfffffff0086cf818: ldr	x1, [x1, #1024]
0xfffffff0086cf81c: adrp	x3, #-20344832
0xfffffff0086cf820: add	x3, x3, #645                    ; =645
0xfffffff0086cf824: mov	w2, #0
0xfffffff0086cf828: bl	#444384 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf82c: mov	w0, #7
0xfffffff0086cf830: bl	#230468 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cf834: mov	x22, x0
0xfffffff0086cf838: mov	x0, x19
0xfffffff0086cf83c: mov	x1, x21
0xfffffff0086cf840: bl	#-233412 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf844: cbz	w0, #260 ; -> 0xfffffff0086cf948 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x4b8
0xfffffff0086cf848: mov	x0, x19
0xfffffff0086cf84c: bl	#-233352 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cf850: tbnz	w21, #31, #84 ; -> 0xfffffff0086cf8a4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x414
0xfffffff0086cf854: and	w24, w21, #0x20
0xfffffff0086cf858: eor	w25, w0, #0x1
0xfffffff0086cf85c: bl	#250864 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cf860: mov	x23, x0
0xfffffff0086cf864: mov	x0, x21
0xfffffff0086cf868: bl	#-233324 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cf86c: ldr	x8, [x22]
0xfffffff0086cf870: ldr	x9, [x20, #288]
0xfffffff0086cf874: ldr	w10, [x20, #312]
0xfffffff0086cf878: orr	w12, w25, w24, lsr #5
0xfffffff0086cf87c: ldr	w11, [x20, #316]
0xfffffff0086cf880: tbnz	w12, #0, #88 ; -> 0xfffffff0086cf8d8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x448
0xfffffff0086cf884: stp	x10, x11, [sp, #40]
0xfffffff0086cf888: stp	x8, x9, [sp, #24]
0xfffffff0086cf88c: str	x0, [sp, #16]
0xfffffff0086cf890: mov	x8, x19
0xfffffff0086cf894: adrp	x0, #-20713472
0xfffffff0086cf898: add	x0, x0, #2620                   ; =2620
0xfffffff0086cf89c: stp	x23, x8, [sp]
0xfffffff0086cf8a0: b	#48 ; -> 0xfffffff0086cf8d0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x440
0xfffffff0086cf8a4: cbz	w0, #108 ; -> 0xfffffff0086cf910 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x480
0xfffffff0086cf8a8: neg	w8, w21
0xfffffff0086cf8ac: tbnz	w8, #5, #100 ; -> 0xfffffff0086cf910 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x480
0xfffffff0086cf8b0: ldr	x8, [x22]
0xfffffff0086cf8b4: ldr	x9, [x20, #288]
0xfffffff0086cf8b8: ldr	w10, [x20, #312]
0xfffffff0086cf8bc: ldr	w11, [x20, #316]
0xfffffff0086cf8c0: stp	x10, x11, [sp, #16]
0xfffffff0086cf8c4: stp	x8, x9, [sp]
0xfffffff0086cf8c8: adrp	x0, #-20713472
0xfffffff0086cf8cc: add	x0, x0, #2601                   ; =2601
0xfffffff0086cf8d0: bl	#444440 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cf8d4: b	#116 ; -> 0xfffffff0086cf948 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x4b8
0xfffffff0086cf8d8: stp	x10, x11, [sp, #40]
0xfffffff0086cf8dc: stp	x8, x9, [sp, #24]
0xfffffff0086cf8e0: mov	x8, x19
0xfffffff0086cf8e4: stp	x8, x0, [sp, #8]
0xfffffff0086cf8e8: str	x23, [sp]
0xfffffff0086cf8ec: adrp	x0, #-21250048
0xfffffff0086cf8f0: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf8f4: adrp	x1, #-9035776
0xfffffff0086cf8f8: ldr	x1, [x1, #1024]
0xfffffff0086cf8fc: adrp	x3, #-20344832
0xfffffff0086cf900: add	x3, x3, #755                    ; =755
0xfffffff0086cf904: mov	w2, #0
0xfffffff0086cf908: bl	#444160 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf90c: b	#60 ; -> 0xfffffff0086cf948 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x4b8
0xfffffff0086cf910: ldr	x8, [x22]
0xfffffff0086cf914: ldr	x9, [x20, #288]
0xfffffff0086cf918: ldr	w10, [x20, #312]
0xfffffff0086cf91c: ldr	w11, [x20, #316]
0xfffffff0086cf920: stp	x10, x11, [sp, #16]
0xfffffff0086cf924: stp	x8, x9, [sp]
0xfffffff0086cf928: adrp	x0, #-21250048
0xfffffff0086cf92c: add	x0, x0, #2064                   ; =2064
0xfffffff0086cf930: adrp	x1, #-9035776
0xfffffff0086cf934: ldr	x1, [x1, #1024]
0xfffffff0086cf938: adrp	x3, #-20344832
0xfffffff0086cf93c: add	x3, x3, #737                    ; =737
0xfffffff0086cf940: mov	w2, #0
0xfffffff0086cf944: bl	#444100 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cf948: mov	w0, #8
0xfffffff0086cf94c: bl	#230184 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cf950: mov	x22, x0
0xfffffff0086cf954: mov	x0, x19
0xfffffff0086cf958: mov	x1, x21
0xfffffff0086cf95c: bl	#-233696 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cf960: cbz	w0, #260 ; -> 0xfffffff0086cfa64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x5d4
0xfffffff0086cf964: mov	x0, x19
0xfffffff0086cf968: bl	#-233636 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cf96c: tbnz	w21, #31, #84 ; -> 0xfffffff0086cf9c0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x530
0xfffffff0086cf970: and	w24, w21, #0x20
0xfffffff0086cf974: eor	w25, w0, #0x1
0xfffffff0086cf978: bl	#250580 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cf97c: mov	x23, x0
0xfffffff0086cf980: mov	x0, x21
0xfffffff0086cf984: bl	#-233608 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cf988: ldr	x8, [x22]
0xfffffff0086cf98c: ldr	x9, [x20, #336]
0xfffffff0086cf990: ldr	w10, [x20, #360]
0xfffffff0086cf994: orr	w12, w25, w24, lsr #5
0xfffffff0086cf998: ldr	w11, [x20, #364]
0xfffffff0086cf99c: tbnz	w12, #0, #88 ; -> 0xfffffff0086cf9f4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x564
0xfffffff0086cf9a0: stp	x10, x11, [sp, #40]
0xfffffff0086cf9a4: stp	x8, x9, [sp, #24]
0xfffffff0086cf9a8: str	x0, [sp, #16]
0xfffffff0086cf9ac: mov	x8, x19
0xfffffff0086cf9b0: adrp	x0, #-20713472
0xfffffff0086cf9b4: add	x0, x0, #2620                   ; =2620
0xfffffff0086cf9b8: stp	x23, x8, [sp]
0xfffffff0086cf9bc: b	#48 ; -> 0xfffffff0086cf9ec __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x55c
0xfffffff0086cf9c0: cbz	w0, #108 ; -> 0xfffffff0086cfa2c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x59c
0xfffffff0086cf9c4: neg	w8, w21
0xfffffff0086cf9c8: tbnz	w8, #5, #100 ; -> 0xfffffff0086cfa2c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x59c
0xfffffff0086cf9cc: ldr	x8, [x22]
0xfffffff0086cf9d0: ldr	x9, [x20, #336]
0xfffffff0086cf9d4: ldr	w10, [x20, #360]
0xfffffff0086cf9d8: ldr	w11, [x20, #364]
0xfffffff0086cf9dc: stp	x10, x11, [sp, #16]
0xfffffff0086cf9e0: stp	x8, x9, [sp]
0xfffffff0086cf9e4: adrp	x0, #-20713472
0xfffffff0086cf9e8: add	x0, x0, #2601                   ; =2601
0xfffffff0086cf9ec: bl	#444156 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cf9f0: b	#116 ; -> 0xfffffff0086cfa64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x5d4
0xfffffff0086cf9f4: stp	x10, x11, [sp, #40]
0xfffffff0086cf9f8: stp	x8, x9, [sp, #24]
0xfffffff0086cf9fc: mov	x8, x19
0xfffffff0086cfa00: stp	x8, x0, [sp, #8]
0xfffffff0086cfa04: str	x23, [sp]
0xfffffff0086cfa08: adrp	x0, #-21250048
0xfffffff0086cfa0c: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfa10: adrp	x1, #-9035776
0xfffffff0086cfa14: ldr	x1, [x1, #1024]
0xfffffff0086cfa18: adrp	x3, #-20344832
0xfffffff0086cfa1c: add	x3, x3, #807                    ; =807
0xfffffff0086cfa20: mov	w2, #0
0xfffffff0086cfa24: bl	#443876 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfa28: b	#60 ; -> 0xfffffff0086cfa64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x5d4
0xfffffff0086cfa2c: ldr	x8, [x22]
0xfffffff0086cfa30: ldr	x9, [x20, #336]
0xfffffff0086cfa34: ldr	w10, [x20, #360]
0xfffffff0086cfa38: ldr	w11, [x20, #364]
0xfffffff0086cfa3c: stp	x10, x11, [sp, #16]
0xfffffff0086cfa40: stp	x8, x9, [sp]
0xfffffff0086cfa44: adrp	x0, #-21250048
0xfffffff0086cfa48: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfa4c: adrp	x1, #-9035776
0xfffffff0086cfa50: ldr	x1, [x1, #1024]
0xfffffff0086cfa54: adrp	x3, #-20344832
0xfffffff0086cfa58: add	x3, x3, #789                    ; =789
0xfffffff0086cfa5c: mov	w2, #0
0xfffffff0086cfa60: bl	#443816 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfa64: mov	w0, #9
0xfffffff0086cfa68: bl	#229900 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cfa6c: mov	x22, x0
0xfffffff0086cfa70: mov	x0, x19
0xfffffff0086cfa74: mov	x1, x21
0xfffffff0086cfa78: bl	#-233980 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cfa7c: cbz	w0, #260 ; -> 0xfffffff0086cfb80 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x6f0
0xfffffff0086cfa80: mov	x0, x19
0xfffffff0086cfa84: bl	#-233920 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cfa88: tbnz	w21, #31, #84 ; -> 0xfffffff0086cfadc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x64c
0xfffffff0086cfa8c: and	w24, w21, #0x20
0xfffffff0086cfa90: eor	w25, w0, #0x1
0xfffffff0086cfa94: bl	#250296 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cfa98: mov	x23, x0
0xfffffff0086cfa9c: mov	x0, x21
0xfffffff0086cfaa0: bl	#-233892 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cfaa4: ldr	x8, [x22]
0xfffffff0086cfaa8: ldr	x9, [x20, #384]
0xfffffff0086cfaac: ldr	w10, [x20, #408]
0xfffffff0086cfab0: orr	w12, w25, w24, lsr #5
0xfffffff0086cfab4: ldr	w11, [x20, #412]
0xfffffff0086cfab8: tbnz	w12, #0, #88 ; -> 0xfffffff0086cfb10 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x680
0xfffffff0086cfabc: stp	x10, x11, [sp, #40]
0xfffffff0086cfac0: stp	x8, x9, [sp, #24]
0xfffffff0086cfac4: str	x0, [sp, #16]
0xfffffff0086cfac8: mov	x8, x19
0xfffffff0086cfacc: adrp	x0, #-20713472
0xfffffff0086cfad0: add	x0, x0, #2620                   ; =2620
0xfffffff0086cfad4: stp	x23, x8, [sp]
0xfffffff0086cfad8: b	#48 ; -> 0xfffffff0086cfb08 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x678
0xfffffff0086cfadc: cbz	w0, #108 ; -> 0xfffffff0086cfb48 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x6b8
0xfffffff0086cfae0: neg	w8, w21
0xfffffff0086cfae4: tbnz	w8, #5, #100 ; -> 0xfffffff0086cfb48 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x6b8
0xfffffff0086cfae8: ldr	x8, [x22]
0xfffffff0086cfaec: ldr	x9, [x20, #384]
0xfffffff0086cfaf0: ldr	w10, [x20, #408]
0xfffffff0086cfaf4: ldr	w11, [x20, #412]
0xfffffff0086cfaf8: stp	x10, x11, [sp, #16]
0xfffffff0086cfafc: stp	x8, x9, [sp]
0xfffffff0086cfb00: adrp	x0, #-20713472
0xfffffff0086cfb04: add	x0, x0, #2601                   ; =2601
0xfffffff0086cfb08: bl	#443872 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cfb0c: b	#116 ; -> 0xfffffff0086cfb80 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x6f0
0xfffffff0086cfb10: stp	x10, x11, [sp, #40]
0xfffffff0086cfb14: stp	x8, x9, [sp, #24]
0xfffffff0086cfb18: mov	x8, x19
0xfffffff0086cfb1c: stp	x8, x0, [sp, #8]
0xfffffff0086cfb20: str	x23, [sp]
0xfffffff0086cfb24: adrp	x0, #-21250048
0xfffffff0086cfb28: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfb2c: adrp	x1, #-9035776
0xfffffff0086cfb30: ldr	x1, [x1, #1024]
0xfffffff0086cfb34: adrp	x3, #-20344832
0xfffffff0086cfb38: add	x3, x3, #859                    ; =859
0xfffffff0086cfb3c: mov	w2, #0
0xfffffff0086cfb40: bl	#443592 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfb44: b	#60 ; -> 0xfffffff0086cfb80 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x6f0
0xfffffff0086cfb48: ldr	x8, [x22]
0xfffffff0086cfb4c: ldr	x9, [x20, #384]
0xfffffff0086cfb50: ldr	w10, [x20, #408]
0xfffffff0086cfb54: ldr	w11, [x20, #412]
0xfffffff0086cfb58: stp	x10, x11, [sp, #16]
0xfffffff0086cfb5c: stp	x8, x9, [sp]
0xfffffff0086cfb60: adrp	x0, #-21250048
0xfffffff0086cfb64: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfb68: adrp	x1, #-9035776
0xfffffff0086cfb6c: ldr	x1, [x1, #1024]
0xfffffff0086cfb70: adrp	x3, #-20344832
0xfffffff0086cfb74: add	x3, x3, #841                    ; =841
0xfffffff0086cfb78: mov	w2, #0
0xfffffff0086cfb7c: bl	#443532 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfb80: mov	w0, #10
0xfffffff0086cfb84: bl	#229616 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cfb88: mov	x22, x0
0xfffffff0086cfb8c: mov	x0, x19
0xfffffff0086cfb90: mov	x1, x21
0xfffffff0086cfb94: bl	#-234264 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cfb98: cbz	w0, #260 ; -> 0xfffffff0086cfc9c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x80c
0xfffffff0086cfb9c: mov	x0, x19
0xfffffff0086cfba0: bl	#-234204 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cfba4: tbnz	w21, #31, #84 ; -> 0xfffffff0086cfbf8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x768
0xfffffff0086cfba8: and	w24, w21, #0x20
0xfffffff0086cfbac: eor	w25, w0, #0x1
0xfffffff0086cfbb0: bl	#250012 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cfbb4: mov	x23, x0
0xfffffff0086cfbb8: mov	x0, x21
0xfffffff0086cfbbc: bl	#-234176 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cfbc0: ldr	x8, [x22]
0xfffffff0086cfbc4: ldr	x9, [x20, #432]
0xfffffff0086cfbc8: ldr	w10, [x20, #456]
0xfffffff0086cfbcc: orr	w12, w25, w24, lsr #5
0xfffffff0086cfbd0: ldr	w11, [x20, #460]
0xfffffff0086cfbd4: tbnz	w12, #0, #88 ; -> 0xfffffff0086cfc2c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x79c
0xfffffff0086cfbd8: stp	x10, x11, [sp, #40]
0xfffffff0086cfbdc: stp	x8, x9, [sp, #24]
0xfffffff0086cfbe0: str	x0, [sp, #16]
0xfffffff0086cfbe4: mov	x8, x19
0xfffffff0086cfbe8: adrp	x0, #-20713472
0xfffffff0086cfbec: add	x0, x0, #2620                   ; =2620
0xfffffff0086cfbf0: stp	x23, x8, [sp]
0xfffffff0086cfbf4: b	#48 ; -> 0xfffffff0086cfc24 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x794
0xfffffff0086cfbf8: cbz	w0, #108 ; -> 0xfffffff0086cfc64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x7d4
0xfffffff0086cfbfc: neg	w8, w21
0xfffffff0086cfc00: tbnz	w8, #5, #100 ; -> 0xfffffff0086cfc64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x7d4
0xfffffff0086cfc04: ldr	x8, [x22]
0xfffffff0086cfc08: ldr	x9, [x20, #432]
0xfffffff0086cfc0c: ldr	w10, [x20, #456]
0xfffffff0086cfc10: ldr	w11, [x20, #460]
0xfffffff0086cfc14: stp	x10, x11, [sp, #16]
0xfffffff0086cfc18: stp	x8, x9, [sp]
0xfffffff0086cfc1c: adrp	x0, #-20713472
0xfffffff0086cfc20: add	x0, x0, #2601                   ; =2601
0xfffffff0086cfc24: bl	#443588 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cfc28: b	#116 ; -> 0xfffffff0086cfc9c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x80c
0xfffffff0086cfc2c: stp	x10, x11, [sp, #40]
0xfffffff0086cfc30: stp	x8, x9, [sp, #24]
0xfffffff0086cfc34: mov	x8, x19
0xfffffff0086cfc38: stp	x8, x0, [sp, #8]
0xfffffff0086cfc3c: str	x23, [sp]
0xfffffff0086cfc40: adrp	x0, #-21250048
0xfffffff0086cfc44: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfc48: adrp	x1, #-9035776
0xfffffff0086cfc4c: ldr	x1, [x1, #1024]
0xfffffff0086cfc50: adrp	x3, #-20344832
0xfffffff0086cfc54: add	x3, x3, #911                    ; =911
0xfffffff0086cfc58: mov	w2, #0
0xfffffff0086cfc5c: bl	#443308 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfc60: b	#60 ; -> 0xfffffff0086cfc9c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x80c
0xfffffff0086cfc64: ldr	x8, [x22]
0xfffffff0086cfc68: ldr	x9, [x20, #432]
0xfffffff0086cfc6c: ldr	w10, [x20, #456]
0xfffffff0086cfc70: ldr	w11, [x20, #460]
0xfffffff0086cfc74: stp	x10, x11, [sp, #16]
0xfffffff0086cfc78: stp	x8, x9, [sp]
0xfffffff0086cfc7c: adrp	x0, #-21250048
0xfffffff0086cfc80: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfc84: adrp	x1, #-9035776
0xfffffff0086cfc88: ldr	x1, [x1, #1024]
0xfffffff0086cfc8c: adrp	x3, #-20344832
0xfffffff0086cfc90: add	x3, x3, #893                    ; =893
0xfffffff0086cfc94: mov	w2, #0
0xfffffff0086cfc98: bl	#443248 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfc9c: mov	w0, #11
0xfffffff0086cfca0: bl	#229332 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cfca4: mov	x22, x0
0xfffffff0086cfca8: mov	x0, x19
0xfffffff0086cfcac: mov	x1, x21
0xfffffff0086cfcb0: bl	#-234548 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cfcb4: cbz	w0, #260 ; -> 0xfffffff0086cfdb8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x928
0xfffffff0086cfcb8: mov	x0, x19
0xfffffff0086cfcbc: bl	#-234488 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cfcc0: tbnz	w21, #31, #84 ; -> 0xfffffff0086cfd14 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x884
0xfffffff0086cfcc4: and	w24, w21, #0x20
0xfffffff0086cfcc8: eor	w25, w0, #0x1
0xfffffff0086cfccc: bl	#249728 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cfcd0: mov	x23, x0
0xfffffff0086cfcd4: mov	x0, x21
0xfffffff0086cfcd8: bl	#-234460 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cfcdc: ldr	x8, [x22]
0xfffffff0086cfce0: ldr	x9, [x20, #480]
0xfffffff0086cfce4: ldr	w10, [x20, #504]
0xfffffff0086cfce8: orr	w12, w25, w24, lsr #5
0xfffffff0086cfcec: ldr	w11, [x20, #508]
0xfffffff0086cfcf0: tbnz	w12, #0, #88 ; -> 0xfffffff0086cfd48 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x8b8
0xfffffff0086cfcf4: stp	x10, x11, [sp, #40]
0xfffffff0086cfcf8: stp	x8, x9, [sp, #24]
0xfffffff0086cfcfc: str	x0, [sp, #16]
0xfffffff0086cfd00: mov	x8, x19
0xfffffff0086cfd04: adrp	x0, #-20713472
0xfffffff0086cfd08: add	x0, x0, #2620                   ; =2620
0xfffffff0086cfd0c: stp	x23, x8, [sp]
0xfffffff0086cfd10: b	#48 ; -> 0xfffffff0086cfd40 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x8b0
0xfffffff0086cfd14: cbz	w0, #108 ; -> 0xfffffff0086cfd80 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x8f0
0xfffffff0086cfd18: neg	w8, w21
0xfffffff0086cfd1c: tbnz	w8, #5, #100 ; -> 0xfffffff0086cfd80 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x8f0
0xfffffff0086cfd20: ldr	x8, [x22]
0xfffffff0086cfd24: ldr	x9, [x20, #480]
0xfffffff0086cfd28: ldr	w10, [x20, #504]
0xfffffff0086cfd2c: ldr	w11, [x20, #508]
0xfffffff0086cfd30: stp	x10, x11, [sp, #16]
0xfffffff0086cfd34: stp	x8, x9, [sp]
0xfffffff0086cfd38: adrp	x0, #-20713472
0xfffffff0086cfd3c: add	x0, x0, #2601                   ; =2601
0xfffffff0086cfd40: bl	#443304 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cfd44: b	#116 ; -> 0xfffffff0086cfdb8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x928
0xfffffff0086cfd48: stp	x10, x11, [sp, #40]
0xfffffff0086cfd4c: stp	x8, x9, [sp, #24]
0xfffffff0086cfd50: mov	x8, x19
0xfffffff0086cfd54: stp	x8, x0, [sp, #8]
0xfffffff0086cfd58: str	x23, [sp]
0xfffffff0086cfd5c: adrp	x0, #-21250048
0xfffffff0086cfd60: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfd64: adrp	x1, #-9035776
0xfffffff0086cfd68: ldr	x1, [x1, #1024]
0xfffffff0086cfd6c: adrp	x3, #-20344832
0xfffffff0086cfd70: add	x3, x3, #963                    ; =963
0xfffffff0086cfd74: mov	w2, #0
0xfffffff0086cfd78: bl	#443024 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfd7c: b	#60 ; -> 0xfffffff0086cfdb8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x928
0xfffffff0086cfd80: ldr	x8, [x22]
0xfffffff0086cfd84: ldr	x9, [x20, #480]
0xfffffff0086cfd88: ldr	w10, [x20, #504]
0xfffffff0086cfd8c: ldr	w11, [x20, #508]
0xfffffff0086cfd90: stp	x10, x11, [sp, #16]
0xfffffff0086cfd94: stp	x8, x9, [sp]
0xfffffff0086cfd98: adrp	x0, #-21250048
0xfffffff0086cfd9c: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfda0: adrp	x1, #-9035776
0xfffffff0086cfda4: ldr	x1, [x1, #1024]
0xfffffff0086cfda8: adrp	x3, #-20344832
0xfffffff0086cfdac: add	x3, x3, #945                    ; =945
0xfffffff0086cfdb0: mov	w2, #0
0xfffffff0086cfdb4: bl	#442964 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfdb8: mov	w0, #12
0xfffffff0086cfdbc: bl	#229048 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cfdc0: mov	x22, x0
0xfffffff0086cfdc4: mov	x0, x19
0xfffffff0086cfdc8: mov	x1, x21
0xfffffff0086cfdcc: bl	#-234832 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cfdd0: cbz	w0, #260 ; -> 0xfffffff0086cfed4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xa44
0xfffffff0086cfdd4: mov	x0, x19
0xfffffff0086cfdd8: bl	#-234772 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cfddc: tbnz	w21, #31, #84 ; -> 0xfffffff0086cfe30 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x9a0
0xfffffff0086cfde0: and	w24, w21, #0x20
0xfffffff0086cfde4: eor	w25, w0, #0x1
0xfffffff0086cfde8: bl	#249444 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cfdec: mov	x23, x0
0xfffffff0086cfdf0: mov	x0, x21
0xfffffff0086cfdf4: bl	#-234744 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cfdf8: ldr	x8, [x22]
0xfffffff0086cfdfc: ldr	x9, [x20, #528]
0xfffffff0086cfe00: ldr	w10, [x20, #552]
0xfffffff0086cfe04: orr	w12, w25, w24, lsr #5
0xfffffff0086cfe08: ldr	w11, [x20, #556]
0xfffffff0086cfe0c: tbnz	w12, #0, #88 ; -> 0xfffffff0086cfe64 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x9d4
0xfffffff0086cfe10: stp	x10, x11, [sp, #40]
0xfffffff0086cfe14: stp	x8, x9, [sp, #24]
0xfffffff0086cfe18: str	x0, [sp, #16]
0xfffffff0086cfe1c: mov	x8, x19
0xfffffff0086cfe20: adrp	x0, #-20713472
0xfffffff0086cfe24: add	x0, x0, #2620                   ; =2620
0xfffffff0086cfe28: stp	x23, x8, [sp]
0xfffffff0086cfe2c: b	#48 ; -> 0xfffffff0086cfe5c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x9cc
0xfffffff0086cfe30: cbz	w0, #108 ; -> 0xfffffff0086cfe9c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xa0c
0xfffffff0086cfe34: neg	w8, w21
0xfffffff0086cfe38: tbnz	w8, #5, #100 ; -> 0xfffffff0086cfe9c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xa0c
0xfffffff0086cfe3c: ldr	x8, [x22]
0xfffffff0086cfe40: ldr	x9, [x20, #528]
0xfffffff0086cfe44: ldr	w10, [x20, #552]
0xfffffff0086cfe48: ldr	w11, [x20, #556]
0xfffffff0086cfe4c: stp	x10, x11, [sp, #16]
0xfffffff0086cfe50: stp	x8, x9, [sp]
0xfffffff0086cfe54: adrp	x0, #-20713472
0xfffffff0086cfe58: add	x0, x0, #2601                   ; =2601
0xfffffff0086cfe5c: bl	#443020 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cfe60: b	#116 ; -> 0xfffffff0086cfed4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xa44
0xfffffff0086cfe64: stp	x10, x11, [sp, #40]
0xfffffff0086cfe68: stp	x8, x9, [sp, #24]
0xfffffff0086cfe6c: mov	x8, x19
0xfffffff0086cfe70: stp	x8, x0, [sp, #8]
0xfffffff0086cfe74: str	x23, [sp]
0xfffffff0086cfe78: adrp	x0, #-21250048
0xfffffff0086cfe7c: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfe80: adrp	x1, #-9035776
0xfffffff0086cfe84: ldr	x1, [x1, #1024]
0xfffffff0086cfe88: adrp	x3, #-20344832
0xfffffff0086cfe8c: add	x3, x3, #1015                   ; =1015
0xfffffff0086cfe90: mov	w2, #0
0xfffffff0086cfe94: bl	#442740 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfe98: b	#60 ; -> 0xfffffff0086cfed4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xa44
0xfffffff0086cfe9c: ldr	x8, [x22]
0xfffffff0086cfea0: ldr	x9, [x20, #528]
0xfffffff0086cfea4: ldr	w10, [x20, #552]
0xfffffff0086cfea8: ldr	w11, [x20, #556]
0xfffffff0086cfeac: stp	x10, x11, [sp, #16]
0xfffffff0086cfeb0: stp	x8, x9, [sp]
0xfffffff0086cfeb4: adrp	x0, #-21250048
0xfffffff0086cfeb8: add	x0, x0, #2064                   ; =2064
0xfffffff0086cfebc: adrp	x1, #-9035776
0xfffffff0086cfec0: ldr	x1, [x1, #1024]
0xfffffff0086cfec4: adrp	x3, #-20344832
0xfffffff0086cfec8: add	x3, x3, #997                    ; =997
0xfffffff0086cfecc: mov	w2, #0
0xfffffff0086cfed0: bl	#442680 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cfed4: mov	w0, #13
0xfffffff0086cfed8: bl	#228764 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086cfedc: mov	x23, x0
0xfffffff0086cfee0: mov	x0, x19
0xfffffff0086cfee4: mov	x1, x21
0xfffffff0086cfee8: bl	#-235116 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086cfeec: cbz	w0, #280 ; -> 0xfffffff0086d0004 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb74
0xfffffff0086cfef0: mov	x0, x19
0xfffffff0086cfef4: bl	#-235056 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086cfef8: tbnz	w21, #31, #88 ; -> 0xfffffff0086cff50 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xac0
0xfffffff0086cfefc: and	w24, w21, #0x20
0xfffffff0086cff00: eor	w25, w0, #0x1
0xfffffff0086cff04: bl	#249160 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086cff08: mov	x22, x0
0xfffffff0086cff0c: mov	x0, x21
0xfffffff0086cff10: bl	#-235028 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086cff14: ldr	x8, [x23]
0xfffffff0086cff18: ldr	x9, [x20, #576]
0xfffffff0086cff1c: ldr	w10, [x20, #596]
0xfffffff0086cff20: ldr	w11, [x20, #600]
0xfffffff0086cff24: orr	w13, w25, w24, lsr #5
0xfffffff0086cff28: ldr	w12, [x20, #604]
0xfffffff0086cff2c: tbnz	w13, #0, #96 ; -> 0xfffffff0086cff8c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xafc
0xfffffff0086cff30: stp	x11, x12, [sp, #48]
0xfffffff0086cff34: stp	x9, x10, [sp, #32]
0xfffffff0086cff38: stp	x0, x8, [sp, #16]
0xfffffff0086cff3c: mov	x8, x19
0xfffffff0086cff40: adrp	x0, #-20713472
0xfffffff0086cff44: add	x0, x0, #2771                   ; =2771
0xfffffff0086cff48: stp	x22, x8, [sp]
0xfffffff0086cff4c: b	#56 ; -> 0xfffffff0086cff84 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xaf4
0xfffffff0086cff50: cbz	w0, #116 ; -> 0xfffffff0086cffc4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb34
0xfffffff0086cff54: neg	w8, w21
0xfffffff0086cff58: tbnz	w8, #5, #108 ; -> 0xfffffff0086cffc4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb34
0xfffffff0086cff5c: ldr	x8, [x23]
0xfffffff0086cff60: ldr	x9, [x20, #576]
0xfffffff0086cff64: ldr	w10, [x20, #596]
0xfffffff0086cff68: ldr	w11, [x20, #600]
0xfffffff0086cff6c: ldr	w12, [x20, #604]
0xfffffff0086cff70: stp	x11, x12, [sp, #24]
0xfffffff0086cff74: stp	x9, x10, [sp, #8]
0xfffffff0086cff78: str	x8, [sp]
0xfffffff0086cff7c: adrp	x0, #-20713472
0xfffffff0086cff80: add	x0, x0, #2749                   ; =2749
0xfffffff0086cff84: bl	#442724 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086cff88: b	#124 ; -> 0xfffffff0086d0004 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb74
0xfffffff0086cff8c: stp	x11, x12, [sp, #48]
0xfffffff0086cff90: stp	x9, x10, [sp, #32]
0xfffffff0086cff94: stp	x0, x8, [sp, #16]
0xfffffff0086cff98: mov	x8, x19
0xfffffff0086cff9c: stp	x22, x8, [sp]
0xfffffff0086cffa0: adrp	x0, #-21250048
0xfffffff0086cffa4: add	x0, x0, #2064                   ; =2064
0xfffffff0086cffa8: adrp	x1, #-9035776
0xfffffff0086cffac: ldr	x1, [x1, #1024]
0xfffffff0086cffb0: adrp	x3, #-20344832
0xfffffff0086cffb4: add	x3, x3, #1070                   ; =1070
0xfffffff0086cffb8: mov	w2, #0
0xfffffff0086cffbc: bl	#442444 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086cffc0: b	#68 ; -> 0xfffffff0086d0004 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xb74
0xfffffff0086cffc4: ldr	x8, [x23]
0xfffffff0086cffc8: ldr	x9, [x20, #576]
0xfffffff0086cffcc: ldr	w10, [x20, #596]
0xfffffff0086cffd0: ldr	w11, [x20, #600]
0xfffffff0086cffd4: ldr	w12, [x20, #604]
0xfffffff0086cffd8: stp	x11, x12, [sp, #24]
0xfffffff0086cffdc: stp	x9, x10, [sp, #8]
0xfffffff0086cffe0: str	x8, [sp]
0xfffffff0086cffe4: adrp	x0, #-21250048
0xfffffff0086cffe8: add	x0, x0, #2064                   ; =2064
0xfffffff0086cffec: adrp	x1, #-9035776
0xfffffff0086cfff0: ldr	x1, [x1, #1024]
0xfffffff0086cfff4: adrp	x3, #-20344832
0xfffffff0086cfff8: add	x3, x3, #1049                   ; =1049
0xfffffff0086cfffc: mov	w2, #0
0xfffffff0086d0000: bl	#442376 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0004: mov	w0, #14
0xfffffff0086d0008: bl	#228460 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d000c: mov	x23, x0
0xfffffff0086d0010: mov	x0, x19
0xfffffff0086d0014: mov	x1, x21
0xfffffff0086d0018: bl	#-235420 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d001c: cbz	w0, #280 ; -> 0xfffffff0086d0134 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xca4
0xfffffff0086d0020: mov	x0, x19
0xfffffff0086d0024: bl	#-235360 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0028: tbnz	w21, #31, #88 ; -> 0xfffffff0086d0080 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xbf0
0xfffffff0086d002c: and	w24, w21, #0x20
0xfffffff0086d0030: eor	w25, w0, #0x1
0xfffffff0086d0034: bl	#248856 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0038: mov	x22, x0
0xfffffff0086d003c: mov	x0, x21
0xfffffff0086d0040: bl	#-235332 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0044: ldr	x8, [x23]
0xfffffff0086d0048: ldr	x9, [x20, #624]
0xfffffff0086d004c: ldr	w10, [x20, #644]
0xfffffff0086d0050: ldr	w11, [x20, #648]
0xfffffff0086d0054: orr	w13, w25, w24, lsr #5
0xfffffff0086d0058: ldr	w12, [x20, #652]
0xfffffff0086d005c: tbnz	w13, #0, #96 ; -> 0xfffffff0086d00bc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xc2c
0xfffffff0086d0060: stp	x11, x12, [sp, #48]
0xfffffff0086d0064: stp	x9, x10, [sp, #32]
0xfffffff0086d0068: stp	x0, x8, [sp, #16]
0xfffffff0086d006c: mov	x8, x19
0xfffffff0086d0070: adrp	x0, #-20717568
0xfffffff0086d0074: add	x0, x0, #2771                   ; =2771
0xfffffff0086d0078: stp	x22, x8, [sp]
0xfffffff0086d007c: b	#56 ; -> 0xfffffff0086d00b4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xc24
0xfffffff0086d0080: cbz	w0, #116 ; -> 0xfffffff0086d00f4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xc64
0xfffffff0086d0084: neg	w8, w21
0xfffffff0086d0088: tbnz	w8, #5, #108 ; -> 0xfffffff0086d00f4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xc64
0xfffffff0086d008c: ldr	x8, [x23]
0xfffffff0086d0090: ldr	x9, [x20, #624]
0xfffffff0086d0094: ldr	w10, [x20, #644]
0xfffffff0086d0098: ldr	w11, [x20, #648]
0xfffffff0086d009c: ldr	w12, [x20, #652]
0xfffffff0086d00a0: stp	x11, x12, [sp, #24]
0xfffffff0086d00a4: stp	x9, x10, [sp, #8]
0xfffffff0086d00a8: str	x8, [sp]
0xfffffff0086d00ac: adrp	x0, #-20717568
0xfffffff0086d00b0: add	x0, x0, #2749                   ; =2749
0xfffffff0086d00b4: bl	#442420 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d00b8: b	#124 ; -> 0xfffffff0086d0134 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xca4
0xfffffff0086d00bc: stp	x11, x12, [sp, #48]
0xfffffff0086d00c0: stp	x9, x10, [sp, #32]
0xfffffff0086d00c4: stp	x0, x8, [sp, #16]
0xfffffff0086d00c8: mov	x8, x19
0xfffffff0086d00cc: stp	x22, x8, [sp]
0xfffffff0086d00d0: adrp	x0, #-21254144
0xfffffff0086d00d4: add	x0, x0, #2064                   ; =2064
0xfffffff0086d00d8: adrp	x1, #-9039872
0xfffffff0086d00dc: ldr	x1, [x1, #1024]
0xfffffff0086d00e0: adrp	x3, #-20348928
0xfffffff0086d00e4: add	x3, x3, #1128                   ; =1128
0xfffffff0086d00e8: mov	w2, #0
0xfffffff0086d00ec: bl	#442140 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d00f0: b	#68 ; -> 0xfffffff0086d0134 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xca4
0xfffffff0086d00f4: ldr	x8, [x23]
0xfffffff0086d00f8: ldr	x9, [x20, #624]
0xfffffff0086d00fc: ldr	w10, [x20, #644]
0xfffffff0086d0100: ldr	w11, [x20, #648]
0xfffffff0086d0104: ldr	w12, [x20, #652]
0xfffffff0086d0108: stp	x11, x12, [sp, #24]
0xfffffff0086d010c: stp	x9, x10, [sp, #8]
0xfffffff0086d0110: str	x8, [sp]
0xfffffff0086d0114: adrp	x0, #-21254144
0xfffffff0086d0118: add	x0, x0, #2064                   ; =2064
0xfffffff0086d011c: adrp	x1, #-9039872
0xfffffff0086d0120: ldr	x1, [x1, #1024]
0xfffffff0086d0124: adrp	x3, #-20348928
0xfffffff0086d0128: add	x3, x3, #1107                   ; =1107
0xfffffff0086d012c: mov	w2, #0
0xfffffff0086d0130: bl	#442072 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0134: mov	w0, #15
0xfffffff0086d0138: bl	#228156 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d013c: mov	x23, x0
0xfffffff0086d0140: mov	x0, x19
0xfffffff0086d0144: mov	x1, x21
0xfffffff0086d0148: bl	#-235724 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d014c: cbz	w0, #300 ; -> 0xfffffff0086d0278 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xde8
0xfffffff0086d0150: mov	x0, x19
0xfffffff0086d0154: bl	#-235664 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0158: tbnz	w21, #31, #96 ; -> 0xfffffff0086d01b8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xd28
0xfffffff0086d015c: and	w24, w21, #0x20
0xfffffff0086d0160: eor	w25, w0, #0x1
0xfffffff0086d0164: bl	#248552 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0168: mov	x22, x0
0xfffffff0086d016c: mov	x0, x21
0xfffffff0086d0170: bl	#-235636 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0174: ldr	x8, [x23]
0xfffffff0086d0178: ldr	x9, [x20, #672]
0xfffffff0086d017c: ldr	w10, [x20, #688]
0xfffffff0086d0180: ldr	w11, [x20, #692]
0xfffffff0086d0184: ldr	w12, [x20, #696]
0xfffffff0086d0188: orr	w14, w25, w24, lsr #5
0xfffffff0086d018c: ldr	w13, [x20, #700]
0xfffffff0086d0190: tbnz	w14, #0, #104 ; -> 0xfffffff0086d01f8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xd68
0xfffffff0086d0194: stp	x12, x13, [sp, #56]
0xfffffff0086d0198: stp	x10, x11, [sp, #40]
0xfffffff0086d019c: stp	x8, x9, [sp, #24]
0xfffffff0086d01a0: str	x0, [sp, #16]
0xfffffff0086d01a4: mov	x8, x19
0xfffffff0086d01a8: adrp	x0, #-20717568
0xfffffff0086d01ac: add	x0, x0, #2834                   ; =2834
0xfffffff0086d01b0: stp	x22, x8, [sp]
0xfffffff0086d01b4: b	#60 ; -> 0xfffffff0086d01f0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xd60
0xfffffff0086d01b8: cbz	w0, #124 ; -> 0xfffffff0086d0234 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xda4
0xfffffff0086d01bc: neg	w8, w21
0xfffffff0086d01c0: tbnz	w8, #5, #116 ; -> 0xfffffff0086d0234 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xda4
0xfffffff0086d01c4: ldr	x8, [x23]
0xfffffff0086d01c8: ldr	x9, [x20, #672]
0xfffffff0086d01cc: ldr	w10, [x20, #688]
0xfffffff0086d01d0: ldr	w11, [x20, #692]
0xfffffff0086d01d4: ldr	w12, [x20, #696]
0xfffffff0086d01d8: ldr	w13, [x20, #700]
0xfffffff0086d01dc: stp	x12, x13, [sp, #32]
0xfffffff0086d01e0: stp	x10, x11, [sp, #16]
0xfffffff0086d01e4: stp	x8, x9, [sp]
0xfffffff0086d01e8: adrp	x0, #-20717568
0xfffffff0086d01ec: add	x0, x0, #2809                   ; =2809
0xfffffff0086d01f0: bl	#442104 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d01f4: b	#132 ; -> 0xfffffff0086d0278 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xde8
0xfffffff0086d01f8: stp	x12, x13, [sp, #56]
0xfffffff0086d01fc: stp	x10, x11, [sp, #40]
0xfffffff0086d0200: stp	x8, x9, [sp, #24]
0xfffffff0086d0204: mov	x8, x19
0xfffffff0086d0208: stp	x8, x0, [sp, #8]
0xfffffff0086d020c: str	x22, [sp]
0xfffffff0086d0210: adrp	x0, #-21254144
0xfffffff0086d0214: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0218: adrp	x1, #-9039872
0xfffffff0086d021c: ldr	x1, [x1, #1024]
0xfffffff0086d0220: adrp	x3, #-20348928
0xfffffff0086d0224: add	x3, x3, #1189                   ; =1189
0xfffffff0086d0228: mov	w2, #0
0xfffffff0086d022c: bl	#441820 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0230: b	#72 ; -> 0xfffffff0086d0278 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xde8
0xfffffff0086d0234: ldr	x8, [x23]
0xfffffff0086d0238: ldr	x9, [x20, #672]
0xfffffff0086d023c: ldr	w10, [x20, #688]
0xfffffff0086d0240: ldr	w11, [x20, #692]
0xfffffff0086d0244: ldr	w12, [x20, #696]
0xfffffff0086d0248: ldr	w13, [x20, #700]
0xfffffff0086d024c: stp	x12, x13, [sp, #32]
0xfffffff0086d0250: stp	x10, x11, [sp, #16]
0xfffffff0086d0254: stp	x8, x9, [sp]
0xfffffff0086d0258: adrp	x0, #-21254144
0xfffffff0086d025c: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0260: adrp	x1, #-9039872
0xfffffff0086d0264: ldr	x1, [x1, #1024]
0xfffffff0086d0268: adrp	x3, #-20348928
0xfffffff0086d026c: add	x3, x3, #1165                   ; =1165
0xfffffff0086d0270: mov	w2, #0
0xfffffff0086d0274: bl	#441748 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0278: mov	w0, #16
0xfffffff0086d027c: bl	#227832 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d0280: mov	x23, x0
0xfffffff0086d0284: mov	x0, x19
0xfffffff0086d0288: mov	x1, x21
0xfffffff0086d028c: bl	#-236048 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d0290: cbz	w0, #340 ; -> 0xfffffff0086d03e4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xf54
0xfffffff0086d0294: mov	x0, x19
0xfffffff0086d0298: bl	#-235988 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d029c: tbnz	w21, #31, #108 ; -> 0xfffffff0086d0308 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xe78
0xfffffff0086d02a0: and	w24, w21, #0x20
0xfffffff0086d02a4: eor	w25, w0, #0x1
0xfffffff0086d02a8: bl	#248228 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d02ac: mov	x22, x0
0xfffffff0086d02b0: mov	x0, x21
0xfffffff0086d02b4: bl	#-235960 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d02b8: ldr	x8, [x23]
0xfffffff0086d02bc: ldr	x9, [x20, #720]
0xfffffff0086d02c0: ldr	w10, [x20, #744]
0xfffffff0086d02c4: ldr	w11, [x20, #748]
0xfffffff0086d02c8: ldr	w12, [x20, #752]
0xfffffff0086d02cc: ldr	w13, [x20, #756]
0xfffffff0086d02d0: ldr	w14, [x20, #760]
0xfffffff0086d02d4: orr	w16, w25, w24, lsr #5
0xfffffff0086d02d8: ldr	w15, [x20, #764]
0xfffffff0086d02dc: tbnz	w16, #0, #120 ; -> 0xfffffff0086d0354 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xec4
0xfffffff0086d02e0: stp	x14, x15, [sp, #72]
0xfffffff0086d02e4: stp	x12, x13, [sp, #56]
0xfffffff0086d02e8: stp	x10, x11, [sp, #40]
0xfffffff0086d02ec: stp	x8, x9, [sp, #24]
0xfffffff0086d02f0: str	x0, [sp, #16]
0xfffffff0086d02f4: mov	x8, x19
0xfffffff0086d02f8: adrp	x0, #-20717568
0xfffffff0086d02fc: add	x0, x0, #2908                   ; =2908
0xfffffff0086d0300: stp	x22, x8, [sp]
0xfffffff0086d0304: b	#72 ; -> 0xfffffff0086d034c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xebc
0xfffffff0086d0308: cbz	w0, #140 ; -> 0xfffffff0086d0394 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xf04
0xfffffff0086d030c: neg	w8, w21
0xfffffff0086d0310: tbnz	w8, #5, #132 ; -> 0xfffffff0086d0394 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xf04
0xfffffff0086d0314: ldr	x8, [x23]
0xfffffff0086d0318: ldr	x9, [x20, #720]
0xfffffff0086d031c: ldr	w10, [x20, #744]
0xfffffff0086d0320: ldr	w11, [x20, #748]
0xfffffff0086d0324: ldr	w12, [x20, #752]
0xfffffff0086d0328: ldr	w13, [x20, #756]
0xfffffff0086d032c: ldr	w14, [x20, #760]
0xfffffff0086d0330: ldr	w15, [x20, #764]
0xfffffff0086d0334: stp	x14, x15, [sp, #48]
0xfffffff0086d0338: stp	x12, x13, [sp, #32]
0xfffffff0086d033c: stp	x10, x11, [sp, #16]
0xfffffff0086d0340: adrp	x0, #-20717568
0xfffffff0086d0344: add	x0, x0, #2875                   ; =2875
0xfffffff0086d0348: stp	x8, x9, [sp]
0xfffffff0086d034c: bl	#441756 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0350: b	#148 ; -> 0xfffffff0086d03e4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xf54
0xfffffff0086d0354: stp	x14, x15, [sp, #72]
0xfffffff0086d0358: stp	x12, x13, [sp, #56]
0xfffffff0086d035c: stp	x10, x11, [sp, #40]
0xfffffff0086d0360: stp	x8, x9, [sp, #24]
0xfffffff0086d0364: mov	x8, x19
0xfffffff0086d0368: adrp	x3, #-20348928
0xfffffff0086d036c: add	x3, x3, #1261                   ; =1261
0xfffffff0086d0370: stp	x8, x0, [sp, #8]
0xfffffff0086d0374: str	x22, [sp]
0xfffffff0086d0378: adrp	x0, #-21254144
0xfffffff0086d037c: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0380: adrp	x1, #-9039872
0xfffffff0086d0384: ldr	x1, [x1, #1024]
0xfffffff0086d0388: mov	w2, #0
0xfffffff0086d038c: bl	#441468 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0390: b	#84 ; -> 0xfffffff0086d03e4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xf54
0xfffffff0086d0394: ldr	x8, [x23]
0xfffffff0086d0398: ldr	x9, [x20, #720]
0xfffffff0086d039c: ldr	w10, [x20, #744]
0xfffffff0086d03a0: ldr	w11, [x20, #748]
0xfffffff0086d03a4: ldr	w12, [x20, #752]
0xfffffff0086d03a8: ldr	w13, [x20, #756]
0xfffffff0086d03ac: ldr	w14, [x20, #760]
0xfffffff0086d03b0: ldr	w15, [x20, #764]
0xfffffff0086d03b4: stp	x14, x15, [sp, #48]
0xfffffff0086d03b8: stp	x12, x13, [sp, #32]
0xfffffff0086d03bc: stp	x10, x11, [sp, #16]
0xfffffff0086d03c0: stp	x8, x9, [sp]
0xfffffff0086d03c4: adrp	x0, #-21254144
0xfffffff0086d03c8: add	x0, x0, #2064                   ; =2064
0xfffffff0086d03cc: adrp	x1, #-9039872
0xfffffff0086d03d0: ldr	x1, [x1, #1024]
0xfffffff0086d03d4: adrp	x3, #-20348928
0xfffffff0086d03d8: add	x3, x3, #1229                   ; =1229
0xfffffff0086d03dc: mov	w2, #0
0xfffffff0086d03e0: bl	#441384 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d03e4: mov	w0, #17
0xfffffff0086d03e8: bl	#227468 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d03ec: mov	x23, x0
0xfffffff0086d03f0: mov	x0, x19
0xfffffff0086d03f4: mov	x1, x21
0xfffffff0086d03f8: bl	#-236412 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d03fc: cbz	w0, #300 ; -> 0xfffffff0086d0528 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1098
0xfffffff0086d0400: mov	x0, x19
0xfffffff0086d0404: bl	#-236352 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0408: tbnz	w21, #31, #96 ; -> 0xfffffff0086d0468 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0xfd8
0xfffffff0086d040c: and	w24, w21, #0x20
0xfffffff0086d0410: eor	w25, w0, #0x1
0xfffffff0086d0414: bl	#247864 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0418: mov	x22, x0
0xfffffff0086d041c: mov	x0, x21
0xfffffff0086d0420: bl	#-236324 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0424: ldr	x8, [x23]
0xfffffff0086d0428: ldr	x9, [x20, #768]
0xfffffff0086d042c: ldr	w10, [x20, #780]
0xfffffff0086d0430: ldr	w11, [x20, #788]
0xfffffff0086d0434: ldr	w12, [x20, #792]
0xfffffff0086d0438: orr	w14, w25, w24, lsr #5
0xfffffff0086d043c: ldr	w13, [x20, #796]
0xfffffff0086d0440: tbnz	w14, #0, #104 ; -> 0xfffffff0086d04a8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1018
0xfffffff0086d0444: stp	x12, x13, [sp, #56]
0xfffffff0086d0448: stp	x10, x11, [sp, #40]
0xfffffff0086d044c: stp	x8, x9, [sp, #24]
0xfffffff0086d0450: str	x0, [sp, #16]
0xfffffff0086d0454: mov	x8, x19
0xfffffff0086d0458: adrp	x0, #-20717568
0xfffffff0086d045c: add	x0, x0, #2834                   ; =2834
0xfffffff0086d0460: stp	x22, x8, [sp]
0xfffffff0086d0464: b	#60 ; -> 0xfffffff0086d04a0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1010
0xfffffff0086d0468: cbz	w0, #124 ; -> 0xfffffff0086d04e4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1054
0xfffffff0086d046c: neg	w8, w21
0xfffffff0086d0470: tbnz	w8, #5, #116 ; -> 0xfffffff0086d04e4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1054
0xfffffff0086d0474: ldr	x8, [x23]
0xfffffff0086d0478: ldr	x9, [x20, #768]
0xfffffff0086d047c: ldr	w10, [x20, #780]
0xfffffff0086d0480: ldr	w11, [x20, #788]
0xfffffff0086d0484: ldr	w12, [x20, #792]
0xfffffff0086d0488: ldr	w13, [x20, #796]
0xfffffff0086d048c: stp	x12, x13, [sp, #32]
0xfffffff0086d0490: stp	x10, x11, [sp, #16]
0xfffffff0086d0494: stp	x8, x9, [sp]
0xfffffff0086d0498: adrp	x0, #-20717568
0xfffffff0086d049c: add	x0, x0, #2809                   ; =2809
0xfffffff0086d04a0: bl	#441416 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d04a4: b	#132 ; -> 0xfffffff0086d0528 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1098
0xfffffff0086d04a8: stp	x12, x13, [sp, #56]
0xfffffff0086d04ac: stp	x10, x11, [sp, #40]
0xfffffff0086d04b0: stp	x8, x9, [sp, #24]
0xfffffff0086d04b4: mov	x8, x19
0xfffffff0086d04b8: stp	x8, x0, [sp, #8]
0xfffffff0086d04bc: str	x22, [sp]
0xfffffff0086d04c0: adrp	x0, #-21254144
0xfffffff0086d04c4: add	x0, x0, #2064                   ; =2064
0xfffffff0086d04c8: adrp	x1, #-9039872
0xfffffff0086d04cc: ldr	x1, [x1, #1024]
0xfffffff0086d04d0: adrp	x3, #-20348928
0xfffffff0086d04d4: add	x3, x3, #1333                   ; =1333
0xfffffff0086d04d8: mov	w2, #0
0xfffffff0086d04dc: bl	#441132 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d04e0: b	#72 ; -> 0xfffffff0086d0528 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1098
0xfffffff0086d04e4: ldr	x8, [x23]
0xfffffff0086d04e8: ldr	x9, [x20, #768]
0xfffffff0086d04ec: ldr	w10, [x20, #780]
0xfffffff0086d04f0: ldr	w11, [x20, #788]
0xfffffff0086d04f4: ldr	w12, [x20, #792]
0xfffffff0086d04f8: ldr	w13, [x20, #796]
0xfffffff0086d04fc: stp	x12, x13, [sp, #32]
0xfffffff0086d0500: stp	x10, x11, [sp, #16]
0xfffffff0086d0504: stp	x8, x9, [sp]
0xfffffff0086d0508: adrp	x0, #-21254144
0xfffffff0086d050c: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0510: adrp	x1, #-9039872
0xfffffff0086d0514: ldr	x1, [x1, #1024]
0xfffffff0086d0518: adrp	x3, #-20348928
0xfffffff0086d051c: add	x3, x3, #1309                   ; =1309
0xfffffff0086d0520: mov	w2, #0
0xfffffff0086d0524: bl	#441060 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0528: mov	w0, #18
0xfffffff0086d052c: bl	#227144 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d0530: mov	x22, x0
0xfffffff0086d0534: mov	x0, x19
0xfffffff0086d0538: mov	x1, x21
0xfffffff0086d053c: bl	#-236736 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d0540: cbz	w0, #260 ; -> 0xfffffff0086d0644 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x11b4
0xfffffff0086d0544: mov	x0, x19
0xfffffff0086d0548: bl	#-236676 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d054c: tbnz	w21, #31, #84 ; -> 0xfffffff0086d05a0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1110
0xfffffff0086d0550: and	w24, w21, #0x20
0xfffffff0086d0554: eor	w25, w0, #0x1
0xfffffff0086d0558: bl	#247540 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d055c: mov	x23, x0
0xfffffff0086d0560: mov	x0, x21
0xfffffff0086d0564: bl	#-236648 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0568: ldr	x8, [x22]
0xfffffff0086d056c: ldr	x9, [x20, #816]
0xfffffff0086d0570: ldr	w10, [x20, #840]
0xfffffff0086d0574: orr	w12, w25, w24, lsr #5
0xfffffff0086d0578: ldr	w11, [x20, #844]
0xfffffff0086d057c: tbnz	w12, #0, #88 ; -> 0xfffffff0086d05d4 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1144
0xfffffff0086d0580: stp	x10, x11, [sp, #40]
0xfffffff0086d0584: stp	x8, x9, [sp, #24]
0xfffffff0086d0588: str	x0, [sp, #16]
0xfffffff0086d058c: mov	x8, x19
0xfffffff0086d0590: adrp	x0, #-20717568
0xfffffff0086d0594: add	x0, x0, #2620                   ; =2620
0xfffffff0086d0598: stp	x23, x8, [sp]
0xfffffff0086d059c: b	#48 ; -> 0xfffffff0086d05cc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x113c
0xfffffff0086d05a0: cbz	w0, #108 ; -> 0xfffffff0086d060c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x117c
0xfffffff0086d05a4: neg	w8, w21
0xfffffff0086d05a8: tbnz	w8, #5, #100 ; -> 0xfffffff0086d060c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x117c
0xfffffff0086d05ac: ldr	x8, [x22]
0xfffffff0086d05b0: ldr	x9, [x20, #816]
0xfffffff0086d05b4: ldr	w10, [x20, #840]
0xfffffff0086d05b8: ldr	w11, [x20, #844]
0xfffffff0086d05bc: stp	x10, x11, [sp, #16]
0xfffffff0086d05c0: stp	x8, x9, [sp]
0xfffffff0086d05c4: adrp	x0, #-20717568
0xfffffff0086d05c8: add	x0, x0, #2601                   ; =2601
0xfffffff0086d05cc: bl	#441116 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d05d0: b	#116 ; -> 0xfffffff0086d0644 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x11b4
0xfffffff0086d05d4: stp	x10, x11, [sp, #40]
0xfffffff0086d05d8: stp	x8, x9, [sp, #24]
0xfffffff0086d05dc: mov	x8, x19
0xfffffff0086d05e0: stp	x8, x0, [sp, #8]
0xfffffff0086d05e4: str	x23, [sp]
0xfffffff0086d05e8: adrp	x0, #-21254144
0xfffffff0086d05ec: add	x0, x0, #2064                   ; =2064
0xfffffff0086d05f0: adrp	x1, #-9039872
0xfffffff0086d05f4: ldr	x1, [x1, #1024]
0xfffffff0086d05f8: adrp	x3, #-20348928
0xfffffff0086d05fc: add	x3, x3, #1391                   ; =1391
0xfffffff0086d0600: mov	w2, #0
0xfffffff0086d0604: bl	#440836 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0608: b	#60 ; -> 0xfffffff0086d0644 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x11b4
0xfffffff0086d060c: ldr	x8, [x22]
0xfffffff0086d0610: ldr	x9, [x20, #816]
0xfffffff0086d0614: ldr	w10, [x20, #840]
0xfffffff0086d0618: ldr	w11, [x20, #844]
0xfffffff0086d061c: stp	x10, x11, [sp, #16]
0xfffffff0086d0620: stp	x8, x9, [sp]
0xfffffff0086d0624: adrp	x0, #-21254144
0xfffffff0086d0628: add	x0, x0, #2064                   ; =2064
0xfffffff0086d062c: adrp	x1, #-9039872
0xfffffff0086d0630: ldr	x1, [x1, #1024]
0xfffffff0086d0634: adrp	x3, #-20348928
0xfffffff0086d0638: add	x3, x3, #1373                   ; =1373
0xfffffff0086d063c: mov	w2, #0
0xfffffff0086d0640: bl	#440776 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0644: mov	w0, #19
0xfffffff0086d0648: bl	#226860 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d064c: mov	x23, x0
0xfffffff0086d0650: mov	x0, x19
0xfffffff0086d0654: mov	x1, x21
0xfffffff0086d0658: bl	#-237020 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d065c: cbz	w0, #300 ; -> 0xfffffff0086d0788 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x12f8
0xfffffff0086d0660: mov	x0, x19
0xfffffff0086d0664: bl	#-236960 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0668: tbnz	w21, #31, #96 ; -> 0xfffffff0086d06c8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1238
0xfffffff0086d066c: and	w24, w21, #0x20
0xfffffff0086d0670: eor	w25, w0, #0x1
0xfffffff0086d0674: bl	#247256 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0678: mov	x22, x0
0xfffffff0086d067c: mov	x0, x21
0xfffffff0086d0680: bl	#-236932 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0684: ldr	x8, [x23]
0xfffffff0086d0688: ldr	x9, [x20, #864]
0xfffffff0086d068c: ldr	w10, [x20, #872]
0xfffffff0086d0690: ldr	w11, [x20, #876]
0xfffffff0086d0694: ldr	w12, [x20, #888]
0xfffffff0086d0698: orr	w14, w25, w24, lsr #5
0xfffffff0086d069c: ldr	w13, [x20, #892]
0xfffffff0086d06a0: tbnz	w14, #0, #104 ; -> 0xfffffff0086d0708 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1278
0xfffffff0086d06a4: stp	x12, x13, [sp, #56]
0xfffffff0086d06a8: stp	x10, x11, [sp, #40]
0xfffffff0086d06ac: stp	x8, x9, [sp, #24]
0xfffffff0086d06b0: str	x0, [sp, #16]
0xfffffff0086d06b4: mov	x8, x19
0xfffffff0086d06b8: adrp	x0, #-20717568
0xfffffff0086d06bc: add	x0, x0, #2834                   ; =2834
0xfffffff0086d06c0: stp	x22, x8, [sp]
0xfffffff0086d06c4: b	#60 ; -> 0xfffffff0086d0700 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1270
0xfffffff0086d06c8: cbz	w0, #124 ; -> 0xfffffff0086d0744 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x12b4
0xfffffff0086d06cc: neg	w8, w21
0xfffffff0086d06d0: tbnz	w8, #5, #116 ; -> 0xfffffff0086d0744 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x12b4
0xfffffff0086d06d4: ldr	x8, [x23]
0xfffffff0086d06d8: ldr	x9, [x20, #864]
0xfffffff0086d06dc: ldr	w10, [x20, #872]
0xfffffff0086d06e0: ldr	w11, [x20, #876]
0xfffffff0086d06e4: ldr	w12, [x20, #888]
0xfffffff0086d06e8: ldr	w13, [x20, #892]
0xfffffff0086d06ec: stp	x12, x13, [sp, #32]
0xfffffff0086d06f0: stp	x10, x11, [sp, #16]
0xfffffff0086d06f4: stp	x8, x9, [sp]
0xfffffff0086d06f8: adrp	x0, #-20717568
0xfffffff0086d06fc: add	x0, x0, #2809                   ; =2809
0xfffffff0086d0700: bl	#440808 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0704: b	#132 ; -> 0xfffffff0086d0788 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x12f8
0xfffffff0086d0708: stp	x12, x13, [sp, #56]
0xfffffff0086d070c: stp	x10, x11, [sp, #40]
0xfffffff0086d0710: stp	x8, x9, [sp, #24]
0xfffffff0086d0714: mov	x8, x19
0xfffffff0086d0718: stp	x8, x0, [sp, #8]
0xfffffff0086d071c: str	x22, [sp]
0xfffffff0086d0720: adrp	x0, #-21254144
0xfffffff0086d0724: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0728: adrp	x1, #-9039872
0xfffffff0086d072c: ldr	x1, [x1, #1024]
0xfffffff0086d0730: adrp	x3, #-20348928
0xfffffff0086d0734: add	x3, x3, #1449                   ; =1449
0xfffffff0086d0738: mov	w2, #0
0xfffffff0086d073c: bl	#440524 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0740: b	#72 ; -> 0xfffffff0086d0788 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x12f8
0xfffffff0086d0744: ldr	x8, [x23]
0xfffffff0086d0748: ldr	x9, [x20, #864]
0xfffffff0086d074c: ldr	w10, [x20, #872]
0xfffffff0086d0750: ldr	w11, [x20, #876]
0xfffffff0086d0754: ldr	w12, [x20, #888]
0xfffffff0086d0758: ldr	w13, [x20, #892]
0xfffffff0086d075c: stp	x12, x13, [sp, #32]
0xfffffff0086d0760: stp	x10, x11, [sp, #16]
0xfffffff0086d0764: stp	x8, x9, [sp]
0xfffffff0086d0768: adrp	x0, #-21254144
0xfffffff0086d076c: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0770: adrp	x1, #-9039872
0xfffffff0086d0774: ldr	x1, [x1, #1024]
0xfffffff0086d0778: adrp	x3, #-20348928
0xfffffff0086d077c: add	x3, x3, #1425                   ; =1425
0xfffffff0086d0780: mov	w2, #0
0xfffffff0086d0784: bl	#440452 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0788: mov	w0, #20
0xfffffff0086d078c: bl	#226536 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d0790: mov	x23, x0
0xfffffff0086d0794: mov	x0, x19
0xfffffff0086d0798: mov	x1, x21
0xfffffff0086d079c: bl	#-237344 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d07a0: cbz	w0, #300 ; -> 0xfffffff0086d08cc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x143c
0xfffffff0086d07a4: mov	x0, x19
0xfffffff0086d07a8: bl	#-237284 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d07ac: tbnz	w21, #31, #96 ; -> 0xfffffff0086d080c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x137c
0xfffffff0086d07b0: and	w24, w21, #0x20
0xfffffff0086d07b4: eor	w25, w0, #0x1
0xfffffff0086d07b8: bl	#246932 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d07bc: mov	x22, x0
0xfffffff0086d07c0: mov	x0, x21
0xfffffff0086d07c4: bl	#-237256 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d07c8: ldr	x8, [x23]
0xfffffff0086d07cc: ldr	x9, [x20, #912]
0xfffffff0086d07d0: ldr	w10, [x20, #920]
0xfffffff0086d07d4: ldr	w11, [x20, #924]
0xfffffff0086d07d8: ldr	w12, [x20, #936]
0xfffffff0086d07dc: orr	w14, w25, w24, lsr #5
0xfffffff0086d07e0: ldr	w13, [x20, #940]
0xfffffff0086d07e4: tbnz	w14, #0, #104 ; -> 0xfffffff0086d084c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x13bc
0xfffffff0086d07e8: stp	x12, x13, [sp, #56]
0xfffffff0086d07ec: stp	x10, x11, [sp, #40]
0xfffffff0086d07f0: stp	x8, x9, [sp, #24]
0xfffffff0086d07f4: str	x0, [sp, #16]
0xfffffff0086d07f8: mov	x8, x19
0xfffffff0086d07fc: adrp	x0, #-20717568
0xfffffff0086d0800: add	x0, x0, #2834                   ; =2834
0xfffffff0086d0804: stp	x22, x8, [sp]
0xfffffff0086d0808: b	#60 ; -> 0xfffffff0086d0844 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x13b4
0xfffffff0086d080c: cbz	w0, #124 ; -> 0xfffffff0086d0888 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x13f8
0xfffffff0086d0810: neg	w8, w21
0xfffffff0086d0814: tbnz	w8, #5, #116 ; -> 0xfffffff0086d0888 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x13f8
0xfffffff0086d0818: ldr	x8, [x23]
0xfffffff0086d081c: ldr	x9, [x20, #912]
0xfffffff0086d0820: ldr	w10, [x20, #920]
0xfffffff0086d0824: ldr	w11, [x20, #924]
0xfffffff0086d0828: ldr	w12, [x20, #936]
0xfffffff0086d082c: ldr	w13, [x20, #940]
0xfffffff0086d0830: stp	x12, x13, [sp, #32]
0xfffffff0086d0834: stp	x10, x11, [sp, #16]
0xfffffff0086d0838: stp	x8, x9, [sp]
0xfffffff0086d083c: adrp	x0, #-20717568
0xfffffff0086d0840: add	x0, x0, #2809                   ; =2809
0xfffffff0086d0844: bl	#440484 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0848: b	#132 ; -> 0xfffffff0086d08cc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x143c
0xfffffff0086d084c: stp	x12, x13, [sp, #56]
0xfffffff0086d0850: stp	x10, x11, [sp, #40]
0xfffffff0086d0854: stp	x8, x9, [sp, #24]
0xfffffff0086d0858: mov	x8, x19
0xfffffff0086d085c: stp	x8, x0, [sp, #8]
0xfffffff0086d0860: str	x22, [sp]
0xfffffff0086d0864: adrp	x0, #-21254144
0xfffffff0086d0868: add	x0, x0, #2064                   ; =2064
0xfffffff0086d086c: adrp	x1, #-9039872
0xfffffff0086d0870: ldr	x1, [x1, #1024]
0xfffffff0086d0874: adrp	x3, #-20348928
0xfffffff0086d0878: add	x3, x3, #1513                   ; =1513
0xfffffff0086d087c: mov	w2, #0
0xfffffff0086d0880: bl	#440200 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0884: b	#72 ; -> 0xfffffff0086d08cc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x143c
0xfffffff0086d0888: ldr	x8, [x23]
0xfffffff0086d088c: ldr	x9, [x20, #912]
0xfffffff0086d0890: ldr	w10, [x20, #920]
0xfffffff0086d0894: ldr	w11, [x20, #924]
0xfffffff0086d0898: ldr	w12, [x20, #936]
0xfffffff0086d089c: ldr	w13, [x20, #940]
0xfffffff0086d08a0: stp	x12, x13, [sp, #32]
0xfffffff0086d08a4: stp	x10, x11, [sp, #16]
0xfffffff0086d08a8: stp	x8, x9, [sp]
0xfffffff0086d08ac: adrp	x0, #-21254144
0xfffffff0086d08b0: add	x0, x0, #2064                   ; =2064
0xfffffff0086d08b4: adrp	x1, #-9039872
0xfffffff0086d08b8: ldr	x1, [x1, #1024]
0xfffffff0086d08bc: adrp	x3, #-20348928
0xfffffff0086d08c0: add	x3, x3, #1489                   ; =1489
0xfffffff0086d08c4: mov	w2, #0
0xfffffff0086d08c8: bl	#440128 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d08cc: mov	w0, #21
0xfffffff0086d08d0: bl	#226212 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d08d4: mov	x22, x0
0xfffffff0086d08d8: mov	x0, x19
0xfffffff0086d08dc: mov	x1, x21
0xfffffff0086d08e0: bl	#-237668 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d08e4: cbz	w0, #260 ; -> 0xfffffff0086d09e8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1558
0xfffffff0086d08e8: mov	x0, x19
0xfffffff0086d08ec: bl	#-237608 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d08f0: tbnz	w21, #31, #84 ; -> 0xfffffff0086d0944 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x14b4
0xfffffff0086d08f4: and	w24, w21, #0x20
0xfffffff0086d08f8: eor	w25, w0, #0x1
0xfffffff0086d08fc: bl	#246608 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0900: mov	x23, x0
0xfffffff0086d0904: mov	x0, x21
0xfffffff0086d0908: bl	#-237580 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d090c: ldr	x8, [x22]
0xfffffff0086d0910: ldr	x9, [x20, #960]
0xfffffff0086d0914: ldr	w10, [x20, #984]
0xfffffff0086d0918: orr	w12, w25, w24, lsr #5
0xfffffff0086d091c: ldr	w11, [x20, #988]
0xfffffff0086d0920: tbnz	w12, #0, #88 ; -> 0xfffffff0086d0978 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x14e8
0xfffffff0086d0924: stp	x10, x11, [sp, #40]
0xfffffff0086d0928: stp	x8, x9, [sp, #24]
0xfffffff0086d092c: str	x0, [sp, #16]
0xfffffff0086d0930: mov	x8, x19
0xfffffff0086d0934: adrp	x0, #-20717568
0xfffffff0086d0938: add	x0, x0, #2620                   ; =2620
0xfffffff0086d093c: stp	x23, x8, [sp]
0xfffffff0086d0940: b	#48 ; -> 0xfffffff0086d0970 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x14e0
0xfffffff0086d0944: cbz	w0, #108 ; -> 0xfffffff0086d09b0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1520
0xfffffff0086d0948: neg	w8, w21
0xfffffff0086d094c: tbnz	w8, #5, #100 ; -> 0xfffffff0086d09b0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1520
0xfffffff0086d0950: ldr	x8, [x22]
0xfffffff0086d0954: ldr	x9, [x20, #960]
0xfffffff0086d0958: ldr	w10, [x20, #984]
0xfffffff0086d095c: ldr	w11, [x20, #988]
0xfffffff0086d0960: stp	x10, x11, [sp, #16]
0xfffffff0086d0964: stp	x8, x9, [sp]
0xfffffff0086d0968: adrp	x0, #-20717568
0xfffffff0086d096c: add	x0, x0, #2601                   ; =2601
0xfffffff0086d0970: bl	#440184 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0974: b	#116 ; -> 0xfffffff0086d09e8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1558
0xfffffff0086d0978: stp	x10, x11, [sp, #40]
0xfffffff0086d097c: stp	x8, x9, [sp, #24]
0xfffffff0086d0980: mov	x8, x19
0xfffffff0086d0984: stp	x8, x0, [sp, #8]
0xfffffff0086d0988: str	x23, [sp]
0xfffffff0086d098c: adrp	x0, #-21254144
0xfffffff0086d0990: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0994: adrp	x1, #-9039872
0xfffffff0086d0998: ldr	x1, [x1, #1024]
0xfffffff0086d099c: adrp	x3, #-20348928
0xfffffff0086d09a0: add	x3, x3, #1571                   ; =1571
0xfffffff0086d09a4: mov	w2, #0
0xfffffff0086d09a8: bl	#439904 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d09ac: b	#60 ; -> 0xfffffff0086d09e8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1558
0xfffffff0086d09b0: ldr	x8, [x22]
0xfffffff0086d09b4: ldr	x9, [x20, #960]
0xfffffff0086d09b8: ldr	w10, [x20, #984]
0xfffffff0086d09bc: ldr	w11, [x20, #988]
0xfffffff0086d09c0: stp	x10, x11, [sp, #16]
0xfffffff0086d09c4: stp	x8, x9, [sp]
0xfffffff0086d09c8: adrp	x0, #-21254144
0xfffffff0086d09cc: add	x0, x0, #2064                   ; =2064
0xfffffff0086d09d0: adrp	x1, #-9039872
0xfffffff0086d09d4: ldr	x1, [x1, #1024]
0xfffffff0086d09d8: adrp	x3, #-20348928
0xfffffff0086d09dc: add	x3, x3, #1553                   ; =1553
0xfffffff0086d09e0: mov	w2, #0
0xfffffff0086d09e4: bl	#439844 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d09e8: mov	w0, #40
0xfffffff0086d09ec: bl	#225928 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d09f0: mov	x22, x0
0xfffffff0086d09f4: mov	x0, x19
0xfffffff0086d09f8: mov	x1, x21
0xfffffff0086d09fc: bl	#-237952 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d0a00: cbz	w0, #260 ; -> 0xfffffff0086d0b04 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1674
0xfffffff0086d0a04: mov	x0, x19
0xfffffff0086d0a08: bl	#-237892 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0a0c: tbnz	w21, #31, #84 ; -> 0xfffffff0086d0a60 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x15d0
0xfffffff0086d0a10: and	w24, w21, #0x20
0xfffffff0086d0a14: eor	w25, w0, #0x1
0xfffffff0086d0a18: bl	#246324 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0a1c: mov	x23, x0
0xfffffff0086d0a20: mov	x0, x21
0xfffffff0086d0a24: bl	#-237864 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0a28: ldr	x8, [x22]
0xfffffff0086d0a2c: ldr	x9, [x20, #1632]
0xfffffff0086d0a30: ldr	w10, [x20, #1656]
0xfffffff0086d0a34: orr	w12, w25, w24, lsr #5
0xfffffff0086d0a38: ldr	w11, [x20, #1660]
0xfffffff0086d0a3c: tbnz	w12, #0, #88 ; -> 0xfffffff0086d0a94 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1604
0xfffffff0086d0a40: stp	x10, x11, [sp, #40]
0xfffffff0086d0a44: stp	x8, x9, [sp, #24]
0xfffffff0086d0a48: str	x0, [sp, #16]
0xfffffff0086d0a4c: mov	x8, x19
0xfffffff0086d0a50: adrp	x0, #-20717568
0xfffffff0086d0a54: add	x0, x0, #2620                   ; =2620
0xfffffff0086d0a58: stp	x23, x8, [sp]
0xfffffff0086d0a5c: b	#48 ; -> 0xfffffff0086d0a8c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x15fc
0xfffffff0086d0a60: cbz	w0, #108 ; -> 0xfffffff0086d0acc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x163c
0xfffffff0086d0a64: neg	w8, w21
0xfffffff0086d0a68: tbnz	w8, #5, #100 ; -> 0xfffffff0086d0acc __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x163c
0xfffffff0086d0a6c: ldr	x8, [x22]
0xfffffff0086d0a70: ldr	x9, [x20, #1632]
0xfffffff0086d0a74: ldr	w10, [x20, #1656]
0xfffffff0086d0a78: ldr	w11, [x20, #1660]
0xfffffff0086d0a7c: stp	x10, x11, [sp, #16]
0xfffffff0086d0a80: stp	x8, x9, [sp]
0xfffffff0086d0a84: adrp	x0, #-20717568
0xfffffff0086d0a88: add	x0, x0, #2601                   ; =2601
0xfffffff0086d0a8c: bl	#439900 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0a90: b	#116 ; -> 0xfffffff0086d0b04 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1674
0xfffffff0086d0a94: stp	x10, x11, [sp, #40]
0xfffffff0086d0a98: stp	x8, x9, [sp, #24]
0xfffffff0086d0a9c: mov	x8, x19
0xfffffff0086d0aa0: stp	x8, x0, [sp, #8]
0xfffffff0086d0aa4: str	x23, [sp]
0xfffffff0086d0aa8: adrp	x0, #-21254144
0xfffffff0086d0aac: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0ab0: adrp	x1, #-9039872
0xfffffff0086d0ab4: ldr	x1, [x1, #1024]
0xfffffff0086d0ab8: adrp	x3, #-20348928
0xfffffff0086d0abc: add	x3, x3, #1623                   ; =1623
0xfffffff0086d0ac0: mov	w2, #0
0xfffffff0086d0ac4: bl	#439620 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0ac8: b	#60 ; -> 0xfffffff0086d0b04 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1674
0xfffffff0086d0acc: ldr	x8, [x22]
0xfffffff0086d0ad0: ldr	x9, [x20, #1632]
0xfffffff0086d0ad4: ldr	w10, [x20, #1656]
0xfffffff0086d0ad8: ldr	w11, [x20, #1660]
0xfffffff0086d0adc: stp	x10, x11, [sp, #16]
0xfffffff0086d0ae0: stp	x8, x9, [sp]
0xfffffff0086d0ae4: adrp	x0, #-21254144
0xfffffff0086d0ae8: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0aec: adrp	x1, #-9039872
0xfffffff0086d0af0: ldr	x1, [x1, #1024]
0xfffffff0086d0af4: adrp	x3, #-20348928
0xfffffff0086d0af8: add	x3, x3, #1605                   ; =1605
0xfffffff0086d0afc: mov	w2, #0
0xfffffff0086d0b00: bl	#439560 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0b04: mov	w0, #22
0xfffffff0086d0b08: bl	#225644 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d0b0c: mov	x22, x0
0xfffffff0086d0b10: mov	x0, x19
0xfffffff0086d0b14: mov	x1, x21
0xfffffff0086d0b18: bl	#-238236 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d0b1c: cbz	w0, #260 ; -> 0xfffffff0086d0c20 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1790
0xfffffff0086d0b20: mov	x0, x19
0xfffffff0086d0b24: bl	#-238176 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d0b28: tbnz	w21, #31, #84 ; -> 0xfffffff0086d0b7c __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x16ec
0xfffffff0086d0b2c: and	w24, w21, #0x20
0xfffffff0086d0b30: eor	w25, w0, #0x1
0xfffffff0086d0b34: bl	#246040 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d0b38: mov	x23, x0
0xfffffff0086d0b3c: mov	x0, x21
0xfffffff0086d0b40: bl	#-238148 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d0b44: ldr	x8, [x22]
0xfffffff0086d0b48: ldr	x9, [x20, #1008]
0xfffffff0086d0b4c: ldr	w10, [x20, #1032]
0xfffffff0086d0b50: orr	w12, w25, w24, lsr #5
0xfffffff0086d0b54: ldr	w11, [x20, #1036]
0xfffffff0086d0b58: tbnz	w12, #0, #88 ; -> 0xfffffff0086d0bb0 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1720
0xfffffff0086d0b5c: stp	x10, x11, [sp, #40]
0xfffffff0086d0b60: stp	x8, x9, [sp, #24]
0xfffffff0086d0b64: str	x0, [sp, #16]
0xfffffff0086d0b68: mov	x8, x19
0xfffffff0086d0b6c: adrp	x0, #-20717568
0xfffffff0086d0b70: add	x0, x0, #2620                   ; =2620
0xfffffff0086d0b74: stp	x23, x8, [sp]
0xfffffff0086d0b78: b	#48 ; -> 0xfffffff0086d0ba8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1718
0xfffffff0086d0b7c: cbz	w0, #108 ; -> 0xfffffff0086d0be8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1758
0xfffffff0086d0b80: neg	w8, w21
0xfffffff0086d0b84: tbnz	w8, #5, #100 ; -> 0xfffffff0086d0be8 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1758
0xfffffff0086d0b88: ldr	x8, [x22]
0xfffffff0086d0b8c: ldr	x9, [x20, #1008]
0xfffffff0086d0b90: ldr	w10, [x20, #1032]
0xfffffff0086d0b94: ldr	w11, [x20, #1036]
0xfffffff0086d0b98: stp	x10, x11, [sp, #16]
0xfffffff0086d0b9c: stp	x8, x9, [sp]
0xfffffff0086d0ba0: adrp	x0, #-20717568
0xfffffff0086d0ba4: add	x0, x0, #2601                   ; =2601
0xfffffff0086d0ba8: bl	#439616 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d0bac: b	#116 ; -> 0xfffffff0086d0c20 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1790
0xfffffff0086d0bb0: stp	x10, x11, [sp, #40]
0xfffffff0086d0bb4: stp	x8, x9, [sp, #24]
0xfffffff0086d0bb8: mov	x8, x19
0xfffffff0086d0bbc: stp	x8, x0, [sp, #8]
0xfffffff0086d0bc0: str	x23, [sp]
0xfffffff0086d0bc4: adrp	x0, #-21254144
0xfffffff0086d0bc8: add	x0, x0, #2064                   ; =2064
0xfffffff0086d0bcc: adrp	x1, #-9039872
0xfffffff0086d0bd0: ldr	x1, [x1, #1024]
0xfffffff0086d0bd4: adrp	x3, #-20348928
0xfffffff0086d0bd8: add	x3, x3, #1675                   ; =1675
0xfffffff0086d0bdc: mov	w2, #0
0xfffffff0086d0be0: bl	#439336 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d0be4: b	#60 ; -> 0xfffffff0086d0c20 __Z23AVE_PrintSurfaceInfoSetP21_S_AVE_SurfaceInfoSetji+0x1790
0xfffffff0086d0be8: ldr	x8, [x22]
0xfffffff0086d0bec: ldr	x9, [x20, #1008]
0xfffffff0086d0bf0: ldr	w10, [x20, #1032]
0xfffffff0086d0bf4: ldr	w11, [x20, #1036]
0xfffffff0086d0bf8: stp	x10, x11, [sp, #16]
0xfffffff0086d0bfc: stp	x8, x9, [sp]
