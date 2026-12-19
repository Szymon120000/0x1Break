0xfffffff0085dc4c0: hint	#34
0xfffffff0085dc4c4: pacibsp
0xfffffff0085dc4c8: sub	sp, sp, #176                    ; =176
0xfffffff0085dc4cc: stp	x28, x27, [sp, #80]
0xfffffff0085dc4d0: stp	x26, x25, [sp, #96]
0xfffffff0085dc4d4: stp	x24, x23, [sp, #112]
0xfffffff0085dc4d8: stp	x22, x21, [sp, #128]
0xfffffff0085dc4dc: stp	x20, x19, [sp, #144]
0xfffffff0085dc4e0: stp	x29, x30, [sp, #160]
0xfffffff0085dc4e4: add	x29, sp, #160                   ; =160
0xfffffff0085dc4e8: mov	x21, x1
0xfffffff0085dc4ec: mov	x19, x0
0xfffffff0085dc4f0: ldr	w8, [x1, #100]
0xfffffff0085dc4f4: sub	w8, w8, #1                      ; =1
0xfffffff0085dc4f8: cmp	w8, #2                          ; =2
0xfffffff0085dc4fc: b.hs	#104 ; -> 0xfffffff0085dc564 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xa4
0xfffffff0085dc500: ldr	w8, [x21, #104]
0xfffffff0085dc504: sub	w8, w8, #1                      ; =1
0xfffffff0085dc508: cmp	w8, #1                          ; =1
0xfffffff0085dc50c: b.hi	#196 ; -> 0xfffffff0085dc5d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x110
0xfffffff0085dc510: mov	x25, #0
0xfffffff0085dc514: ldp	w22, w23, [x21, #60]
0xfffffff0085dc518: mov	w8, #17224
0xfffffff0085dc51c: add	x24, x21, x8
0xfffffff0085dc520: mov	w27, #7284
0xfffffff0085dc524: mov	x28, #448
0xfffffff0085dc528: madd	x26, x25, x27, x28
0xfffffff0085dc52c: ldr	w0, [x24, x26]
0xfffffff0085dc530: bl	#1313564 ; -> 0xfffffff00871d04c __Z25AVE_Prop_PFCfg_LRME_PrintP22_S_AVE_Prop_PFCfg_LRMEjiPKci+0xacc
0xfffffff0085dc534: cbnz	w0, #272 ; -> 0xfffffff0085dc644 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x184
0xfffffff0085dc538: add	x25, x25, #1                    ; =1
0xfffffff0085dc53c: ldrsw	x8, [x21, #104]
0xfffffff0085dc540: cmp	x25, x8
0xfffffff0085dc544: b.lt	#-28 ; -> 0xfffffff0085dc528 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x68
0xfffffff0085dc548: ldr	w8, [x21, #1272]
0xfffffff0085dc54c: cmp	w8, #1                          ; =1
0xfffffff0085dc550: b.ne	#552 ; -> 0xfffffff0085dc778 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2b8
0xfffffff0085dc554: ldr	w8, [x21, #100]
0xfffffff0085dc558: cmp	w8, #1                          ; =1
0xfffffff0085dc55c: cset	w5, ne
0xfffffff0085dc560: b	#540 ; -> 0xfffffff0085dc77c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff0085dc564: mov	w0, #116
0xfffffff0085dc568: mov	w1, #4
0xfffffff0085dc56c: bl	#762640 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc570: cbz	w0, #480 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc574: mov	w0, #116
0xfffffff0085dc578: bl	#762700 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc57c: mov	x22, x0
0xfffffff0085dc580: bl	#1246924 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc584: mov	x20, x0
0xfffffff0085dc588: mov	w0, #4
0xfffffff0085dc58c: bl	#762736 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc590: ldr	w8, [x21, #100]
0xfffffff0085dc594: mov	w9, #2
0xfffffff0085dc598: cbz	w22, #284 ; -> 0xfffffff0085dc6b4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1f4
0xfffffff0085dc59c: stp	xzr, x9, [sp, #64]
0xfffffff0085dc5a0: stp	x19, x8, [sp, #48]
0xfffffff0085dc5a4: adrp	x8, #-19849216
0xfffffff0085dc5a8: add	x8, x8, #369                    ; =369
0xfffffff0085dc5ac: mov	w9, #522
0xfffffff0085dc5b0: stp	x9, x8, [sp, #32]
0xfffffff0085dc5b4: adrp	x8, #-19849216
0xfffffff0085dc5b8: add	x8, x8, #926                    ; =926
0xfffffff0085dc5bc: stp	x0, x8, [sp, #16]
0xfffffff0085dc5c0: mov	w8, #116
0xfffffff0085dc5c4: adrp	x0, #-19849216
0xfffffff0085dc5c8: add	x0, x0, #280                    ; =280
0xfffffff0085dc5cc: b	#108 ; -> 0xfffffff0085dc638 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x178
0xfffffff0085dc5d0: mov	w0, #116
0xfffffff0085dc5d4: mov	w1, #4
0xfffffff0085dc5d8: bl	#762532 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc5dc: cbz	w0, #372 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc5e0: mov	w0, #116
0xfffffff0085dc5e4: bl	#762592 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc5e8: mov	x22, x0
0xfffffff0085dc5ec: bl	#1246816 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc5f0: mov	x20, x0
0xfffffff0085dc5f4: mov	w0, #4
0xfffffff0085dc5f8: bl	#762628 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc5fc: ldr	w8, [x21, #104]
0xfffffff0085dc600: mov	w9, #2
0xfffffff0085dc604: cbz	w22, #256 ; -> 0xfffffff0085dc704 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x244
0xfffffff0085dc608: stp	xzr, x9, [sp, #64]
0xfffffff0085dc60c: stp	x19, x8, [sp, #48]
0xfffffff0085dc610: adrp	x8, #-19849216
0xfffffff0085dc614: add	x8, x8, #555                    ; =555
0xfffffff0085dc618: mov	w9, #527
0xfffffff0085dc61c: stp	x9, x8, [sp, #32]
0xfffffff0085dc620: adrp	x8, #-19849216
0xfffffff0085dc624: add	x8, x8, #926                    ; =926
0xfffffff0085dc628: stp	x0, x8, [sp, #16]
0xfffffff0085dc62c: mov	w8, #116
0xfffffff0085dc630: adrp	x0, #-19849216
0xfffffff0085dc634: add	x0, x0, #483                    ; =483
0xfffffff0085dc638: stp	x20, x8, [sp]
0xfffffff0085dc63c: bl	#1440428 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dc640: b	#272 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc644: mov	x20, x0
0xfffffff0085dc648: mov	w0, #116
0xfffffff0085dc64c: mov	w1, #4
0xfffffff0085dc650: bl	#762412 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc654: cbz	w0, #256 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc658: mov	w0, #116
0xfffffff0085dc65c: bl	#762472 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc660: mov	x22, x0
0xfffffff0085dc664: bl	#1246696 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc668: mov	x21, x0
0xfffffff0085dc66c: mov	w0, #4
0xfffffff0085dc670: bl	#762508 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc674: ldr	w8, [x24, x26]
0xfffffff0085dc678: cbz	w22, #472 ; -> 0xfffffff0085dc850 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x390
0xfffffff0085dc67c: stp	x25, x8, [sp, #56]
0xfffffff0085dc680: adrp	x8, #-19939328
0xfffffff0085dc684: add	x8, x8, #2322                   ; =2322
0xfffffff0085dc688: mov	w9, #534
0xfffffff0085dc68c: stp	x8, x19, [sp, #40]
0xfffffff0085dc690: adrp	x8, #-19849216
0xfffffff0085dc694: add	x8, x8, #926                    ; =926
0xfffffff0085dc698: stp	x8, x9, [sp, #24]
0xfffffff0085dc69c: str	x0, [sp, #16]
0xfffffff0085dc6a0: mov	w8, #116
0xfffffff0085dc6a4: adrp	x0, #-19849216
0xfffffff0085dc6a8: add	x0, x0, #945                    ; =945
0xfffffff0085dc6ac: stp	x21, x8, [sp]
0xfffffff0085dc6b0: b	#340 ; -> 0xfffffff0085dc804 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff0085dc6b4: stp	xzr, x9, [sp, #64]
0xfffffff0085dc6b8: stp	x19, x8, [sp, #48]
0xfffffff0085dc6bc: adrp	x8, #-19849216
0xfffffff0085dc6c0: add	x8, x8, #369                    ; =369
0xfffffff0085dc6c4: mov	w9, #522
0xfffffff0085dc6c8: stp	x9, x8, [sp, #32]
0xfffffff0085dc6cc: adrp	x8, #-19849216
0xfffffff0085dc6d0: add	x8, x8, #926                    ; =926
0xfffffff0085dc6d4: stp	x0, x8, [sp, #16]
0xfffffff0085dc6d8: mov	w8, #116
0xfffffff0085dc6dc: stp	x20, x8, [sp]
0xfffffff0085dc6e0: adrp	x0, #-20254720
0xfffffff0085dc6e4: add	x0, x0, #2064                   ; =2064
0xfffffff0085dc6e8: adrp	x1, #-8040448
0xfffffff0085dc6ec: ldr	x1, [x1, #1024]
0xfffffff0085dc6f0: adrp	x3, #-19550208
0xfffffff0085dc6f4: add	x3, x3, #1609                   ; =1609
0xfffffff0085dc6f8: mov	w2, #0
0xfffffff0085dc6fc: bl	#1440012 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dc700: b	#80 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc704: stp	xzr, x9, [sp, #64]
0xfffffff0085dc708: stp	x19, x8, [sp, #48]
0xfffffff0085dc70c: adrp	x8, #-19849216
0xfffffff0085dc710: add	x8, x8, #555                    ; =555
0xfffffff0085dc714: mov	w9, #527
0xfffffff0085dc718: stp	x9, x8, [sp, #32]
0xfffffff0085dc71c: adrp	x8, #-19849216
0xfffffff0085dc720: add	x8, x8, #926                    ; =926
0xfffffff0085dc724: stp	x0, x8, [sp, #16]
0xfffffff0085dc728: mov	w8, #116
0xfffffff0085dc72c: stp	x20, x8, [sp]
0xfffffff0085dc730: adrp	x0, #-20254720
0xfffffff0085dc734: add	x0, x0, #2064                   ; =2064
0xfffffff0085dc738: adrp	x1, #-8040448
0xfffffff0085dc73c: ldr	x1, [x1, #1024]
0xfffffff0085dc740: adrp	x3, #-19550208
0xfffffff0085dc744: add	x3, x3, #1679                   ; =1679
0xfffffff0085dc748: mov	w2, #0
0xfffffff0085dc74c: bl	#1439932 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dc750: mov	w20, #-1001
0xfffffff0085dc754: mov	x0, x20
0xfffffff0085dc758: ldp	x29, x30, [sp, #160]
0xfffffff0085dc75c: ldp	x20, x19, [sp, #144]
0xfffffff0085dc760: ldp	x22, x21, [sp, #128]
0xfffffff0085dc764: ldp	x24, x23, [sp, #112]
0xfffffff0085dc768: ldp	x26, x25, [sp, #96]
0xfffffff0085dc76c: ldp	x28, x27, [sp, #80]
0xfffffff0085dc770: add	sp, sp, #176                    ; =176
0xfffffff0085dc774: retab
0xfffffff0085dc778: mov	w5, #1
0xfffffff0085dc77c: mov	x0, x19
0xfffffff0085dc780: mov	w1, #1
0xfffffff0085dc784: mov	w2, #2
0xfffffff0085dc788: mov	x3, x22
0xfffffff0085dc78c: mov	x4, x23
0xfffffff0085dc790: bl	#81276 ; -> 0xfffffff0085f050c __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x38c
0xfffffff0085dc794: cbz	w0, #120 ; -> 0xfffffff0085dc80c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x34c
0xfffffff0085dc798: mov	x20, x0
0xfffffff0085dc79c: mov	w0, #116
0xfffffff0085dc7a0: mov	w1, #4
0xfffffff0085dc7a4: bl	#762072 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc7a8: cbz	w0, #-84 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc7ac: mov	w0, #116
0xfffffff0085dc7b0: bl	#762132 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc7b4: mov	x25, x0
0xfffffff0085dc7b8: bl	#1246356 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc7bc: mov	x24, x0
0xfffffff0085dc7c0: mov	w0, #4
0xfffffff0085dc7c4: bl	#762168 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc7c8: ldr	w8, [x21, #1272]
0xfffffff0085dc7cc: cbz	w25, #212 ; -> 0xfffffff0085dc8a0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x3e0
0xfffffff0085dc7d0: stp	x23, x8, [sp, #64]
0xfffffff0085dc7d4: stp	x19, x22, [sp, #48]
0xfffffff0085dc7d8: adrp	x8, #-19939328
0xfffffff0085dc7dc: add	x8, x8, #2322                   ; =2322
0xfffffff0085dc7e0: mov	w9, #544
0xfffffff0085dc7e4: stp	x9, x8, [sp, #32]
0xfffffff0085dc7e8: adrp	x8, #-19849216
0xfffffff0085dc7ec: add	x8, x8, #926                    ; =926
0xfffffff0085dc7f0: stp	x0, x8, [sp, #16]
0xfffffff0085dc7f4: mov	w8, #116
0xfffffff0085dc7f8: adrp	x0, #-19849216
0xfffffff0085dc7fc: add	x0, x0, #1009                   ; =1009
0xfffffff0085dc800: stp	x24, x8, [sp]
0xfffffff0085dc804: bl	#1439972 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dc808: b	#-180 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc80c: ldr	w8, [x21, #104]
0xfffffff0085dc810: cmp	w8, #1                          ; =1
0xfffffff0085dc814: b.lt	#40 ; -> 0xfffffff0085dc83c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x37c
0xfffffff0085dc818: mov	x22, #0
0xfffffff0085dc81c: mov	w9, #7284
0xfffffff0085dc820: mov	x10, #452
0xfffffff0085dc824: madd	x23, x22, x9, x10
0xfffffff0085dc828: ldr	w11, [x24, x23]
0xfffffff0085dc82c: cbnz	w11, #304 ; -> 0xfffffff0085dc95c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x49c
0xfffffff0085dc830: add	x22, x22, #1                    ; =1
0xfffffff0085dc834: cmp	x8, x22
0xfffffff0085dc838: b.ne	#-20 ; -> 0xfffffff0085dc824 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x364
0xfffffff0085dc83c: ldr	w8, [x21, #1296]
0xfffffff0085dc840: cmp	w8, #9                          ; =9
0xfffffff0085dc844: b.hs	#172 ; -> 0xfffffff0085dc8f0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x430
0xfffffff0085dc848: mov	w20, #0
0xfffffff0085dc84c: b	#-248 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc850: stp	x25, x8, [sp, #56]
0xfffffff0085dc854: adrp	x8, #-19939328
0xfffffff0085dc858: add	x8, x8, #2322                   ; =2322
0xfffffff0085dc85c: mov	w9, #534
0xfffffff0085dc860: stp	x8, x19, [sp, #40]
0xfffffff0085dc864: adrp	x8, #-19849216
0xfffffff0085dc868: add	x8, x8, #926                    ; =926
0xfffffff0085dc86c: stp	x8, x9, [sp, #24]
0xfffffff0085dc870: mov	w8, #116
0xfffffff0085dc874: stp	x8, x0, [sp, #8]
0xfffffff0085dc878: str	x21, [sp]
0xfffffff0085dc87c: adrp	x0, #-20254720
0xfffffff0085dc880: add	x0, x0, #2064                   ; =2064
0xfffffff0085dc884: adrp	x1, #-8040448
0xfffffff0085dc888: ldr	x1, [x1, #1024]
0xfffffff0085dc88c: adrp	x3, #-19550208
0xfffffff0085dc890: add	x3, x3, #1750                   ; =1750
0xfffffff0085dc894: mov	w2, #0
0xfffffff0085dc898: bl	#1439600 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dc89c: b	#-328 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc8a0: stp	x23, x8, [sp, #64]
0xfffffff0085dc8a4: stp	x19, x22, [sp, #48]
0xfffffff0085dc8a8: adrp	x8, #-19939328
0xfffffff0085dc8ac: add	x8, x8, #2322                   ; =2322
0xfffffff0085dc8b0: mov	w9, #544
0xfffffff0085dc8b4: stp	x9, x8, [sp, #32]
0xfffffff0085dc8b8: adrp	x8, #-19849216
0xfffffff0085dc8bc: add	x8, x8, #926                    ; =926
0xfffffff0085dc8c0: stp	x0, x8, [sp, #16]
0xfffffff0085dc8c4: mov	w8, #116
0xfffffff0085dc8c8: stp	x24, x8, [sp]
0xfffffff0085dc8cc: adrp	x0, #-20254720
0xfffffff0085dc8d0: add	x0, x0, #2064                   ; =2064
0xfffffff0085dc8d4: adrp	x1, #-8040448
0xfffffff0085dc8d8: ldr	x1, [x1, #1024]
0xfffffff0085dc8dc: adrp	x3, #-19550208
0xfffffff0085dc8e0: add	x3, x3, #1813                   ; =1813
0xfffffff0085dc8e4: mov	w2, #0
0xfffffff0085dc8e8: bl	#1439520 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dc8ec: b	#-408 ; -> 0xfffffff0085dc754 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x294
0xfffffff0085dc8f0: mov	w0, #116
0xfffffff0085dc8f4: mov	w1, #4
0xfffffff0085dc8f8: bl	#761732 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc8fc: cbz	w0, #-428 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc900: mov	w0, #116
0xfffffff0085dc904: bl	#761792 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc908: mov	x22, x0
0xfffffff0085dc90c: bl	#1246016 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc910: mov	x20, x0
0xfffffff0085dc914: mov	w0, #4
0xfffffff0085dc918: bl	#761828 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc91c: ldr	w8, [x21, #1296]
0xfffffff0085dc920: mov	w9, #7
0xfffffff0085dc924: cbz	w22, #160 ; -> 0xfffffff0085dc9c4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x504
0xfffffff0085dc928: stp	x9, x9, [sp, #64]
0xfffffff0085dc92c: stp	x19, x8, [sp, #48]
0xfffffff0085dc930: adrp	x8, #-19849216
0xfffffff0085dc934: add	x8, x8, #1287                   ; =1287
0xfffffff0085dc938: mov	w9, #631
0xfffffff0085dc93c: stp	x9, x8, [sp, #32]
0xfffffff0085dc940: adrp	x8, #-19849216
0xfffffff0085dc944: add	x8, x8, #926                    ; =926
0xfffffff0085dc948: stp	x0, x8, [sp, #16]
0xfffffff0085dc94c: mov	w8, #116
0xfffffff0085dc950: adrp	x0, #-19849216
0xfffffff0085dc954: add	x0, x0, #1211                   ; =1211
0xfffffff0085dc958: b	#-800 ; -> 0xfffffff0085dc638 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x178
0xfffffff0085dc95c: mov	w0, #116
0xfffffff0085dc960: mov	w1, #4
0xfffffff0085dc964: bl	#761624 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dc968: cbz	w0, #-536 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dc96c: mov	w0, #116
0xfffffff0085dc970: bl	#761684 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dc974: mov	x21, x0
0xfffffff0085dc978: bl	#1245908 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dc97c: mov	x20, x0
0xfffffff0085dc980: mov	w0, #4
0xfffffff0085dc984: bl	#761720 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dc988: ldr	w8, [x24, x23]
0xfffffff0085dc98c: cbz	w21, #136 ; -> 0xfffffff0085dca14 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x554
0xfffffff0085dc990: stp	x22, x8, [sp, #56]
0xfffffff0085dc994: adrp	x8, #-19849216
0xfffffff0085dc998: add	x8, x8, #1158                   ; =1158
0xfffffff0085dc99c: mov	w9, #551
0xfffffff0085dc9a0: stp	x8, x19, [sp, #40]
0xfffffff0085dc9a4: adrp	x8, #-19849216
0xfffffff0085dc9a8: add	x8, x8, #926                    ; =926
0xfffffff0085dc9ac: stp	x8, x9, [sp, #24]
0xfffffff0085dc9b0: str	x0, [sp, #16]
0xfffffff0085dc9b4: mov	w8, #116
0xfffffff0085dc9b8: adrp	x0, #-19849216
0xfffffff0085dc9bc: add	x0, x0, #1081                   ; =1081
0xfffffff0085dc9c0: b	#-904 ; -> 0xfffffff0085dc638 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x178
0xfffffff0085dc9c4: stp	x9, x9, [sp, #64]
0xfffffff0085dc9c8: stp	x19, x8, [sp, #48]
0xfffffff0085dc9cc: adrp	x8, #-19849216
0xfffffff0085dc9d0: add	x8, x8, #1287                   ; =1287
0xfffffff0085dc9d4: mov	w9, #631
0xfffffff0085dc9d8: stp	x9, x8, [sp, #32]
0xfffffff0085dc9dc: adrp	x8, #-19849216
0xfffffff0085dc9e0: add	x8, x8, #926                    ; =926
0xfffffff0085dc9e4: stp	x0, x8, [sp, #16]
0xfffffff0085dc9e8: mov	w8, #116
0xfffffff0085dc9ec: stp	x20, x8, [sp]
0xfffffff0085dc9f0: adrp	x0, #-20254720
0xfffffff0085dc9f4: add	x0, x0, #2064                   ; =2064
0xfffffff0085dc9f8: adrp	x1, #-8040448
0xfffffff0085dc9fc: ldr	x1, [x1, #1024]
0xfffffff0085dca00: adrp	x3, #-19550208
0xfffffff0085dca04: add	x3, x3, #1960                   ; =1960
0xfffffff0085dca08: mov	w2, #0
0xfffffff0085dca0c: bl	#1439228 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dca10: b	#-704 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dca14: stp	x22, x8, [sp, #56]
0xfffffff0085dca18: adrp	x8, #-19849216
0xfffffff0085dca1c: add	x8, x8, #1158                   ; =1158
0xfffffff0085dca20: mov	w9, #551
0xfffffff0085dca24: stp	x8, x19, [sp, #40]
0xfffffff0085dca28: adrp	x8, #-19849216
0xfffffff0085dca2c: add	x8, x8, #926                    ; =926
0xfffffff0085dca30: stp	x8, x9, [sp, #24]
0xfffffff0085dca34: mov	w8, #116
0xfffffff0085dca38: stp	x8, x0, [sp, #8]
0xfffffff0085dca3c: str	x20, [sp]
0xfffffff0085dca40: adrp	x0, #-20254720
0xfffffff0085dca44: add	x0, x0, #2064                   ; =2064
0xfffffff0085dca48: adrp	x1, #-8040448
0xfffffff0085dca4c: ldr	x1, [x1, #1024]
0xfffffff0085dca50: adrp	x3, #-19550208
0xfffffff0085dca54: add	x3, x3, #1884                   ; =1884
0xfffffff0085dca58: mov	w2, #0
0xfffffff0085dca5c: bl	#1439148 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dca60: b	#-784 ; -> 0xfffffff0085dc750 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x290
0xfffffff0085dca64: hint	#34
0xfffffff0085dca68: pacibsp
0xfffffff0085dca6c: sub	sp, sp, #176                    ; =176
0xfffffff0085dca70: stp	x26, x25, [sp, #96]
0xfffffff0085dca74: stp	x24, x23, [sp, #112]
0xfffffff0085dca78: stp	x22, x21, [sp, #128]
0xfffffff0085dca7c: stp	x20, x19, [sp, #144]
0xfffffff0085dca80: stp	x29, x30, [sp, #160]
0xfffffff0085dca84: add	x29, sp, #160                   ; =160
0xfffffff0085dca88: mov	x20, x1
0xfffffff0085dca8c: mov	x19, x0
0xfffffff0085dca90: ldr	w8, [x1, #100]
0xfffffff0085dca94: sub	w8, w8, #1                      ; =1
0xfffffff0085dca98: cmp	w8, #2                          ; =2
0xfffffff0085dca9c: b.hs	#76 ; -> 0xfffffff0085dcae8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x628
0xfffffff0085dcaa0: ldr	w8, [x20, #104]
0xfffffff0085dcaa4: sub	w8, w8, #1                      ; =1
0xfffffff0085dcaa8: cmp	w8, #2                          ; =2
0xfffffff0085dcaac: b.hs	#168 ; -> 0xfffffff0085dcb54 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x694
0xfffffff0085dcab0: ldur	d0, [x20, #60]
0xfffffff0085dcab4: str	q0, [sp, #80]
0xfffffff0085dcab8: mov	x0, x19
0xfffffff0085dcabc: mov	w1, #1
0xfffffff0085dcac0: mov	w2, #3
0xfffffff0085dcac4: bl	#82860 ; -> 0xfffffff0085f0e70 __Z23AVE_Enc_GenerateTileMapiiiiiP14_S_AVE_TileMap+0x470
0xfffffff0085dcac8: cbz	x0, #336 ; -> 0xfffffff0085dcc18 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x758
0xfffffff0085dcacc: movi	v0.2s, #1
0xfffffff0085dcad0: ldr	q1, [sp, #80]
0xfffffff0085dcad4: add	v0.2s, v1.2s, v0.2s
0xfffffff0085dcad8: bic	v0.2s, #1
0xfffffff0085dcadc: ldr	d1, [x0]
0xfffffff0085dcae0: smax	v0.2s, v0.2s, v1.2s
0xfffffff0085dcae4: b	#312 ; -> 0xfffffff0085dcc1c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x75c
0xfffffff0085dcae8: mov	w0, #116
0xfffffff0085dcaec: mov	w1, #4
0xfffffff0085dcaf0: bl	#761228 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dcaf4: cbz	w0, #556 ; -> 0xfffffff0085dcd20 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x860
0xfffffff0085dcaf8: mov	w0, #116
0xfffffff0085dcafc: bl	#761288 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dcb00: mov	x22, x0
0xfffffff0085dcb04: bl	#1245512 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dcb08: mov	x21, x0
0xfffffff0085dcb0c: mov	w0, #4
0xfffffff0085dcb10: bl	#761324 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dcb14: ldr	w8, [x20, #100]
0xfffffff0085dcb18: mov	w9, #2
0xfffffff0085dcb1c: cbz	w22, #172 ; -> 0xfffffff0085dcbc8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x708
0xfffffff0085dcb20: stp	xzr, x9, [sp, #64]
0xfffffff0085dcb24: stp	x19, x8, [sp, #48]
0xfffffff0085dcb28: adrp	x8, #-19849216
0xfffffff0085dcb2c: add	x8, x8, #369                    ; =369
0xfffffff0085dcb30: mov	w9, #657
0xfffffff0085dcb34: stp	x9, x8, [sp, #32]
0xfffffff0085dcb38: adrp	x8, #-19849216
0xfffffff0085dcb3c: add	x8, x8, #1495                   ; =1495
0xfffffff0085dcb40: stp	x0, x8, [sp, #16]
0xfffffff0085dcb44: mov	w8, #116
0xfffffff0085dcb48: adrp	x0, #-19849216
0xfffffff0085dcb4c: add	x0, x0, #280                    ; =280
0xfffffff0085dcb50: b	#108 ; -> 0xfffffff0085dcbbc __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x6fc
0xfffffff0085dcb54: mov	w0, #116
0xfffffff0085dcb58: mov	w1, #4
0xfffffff0085dcb5c: bl	#761120 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dcb60: cbz	w0, #448 ; -> 0xfffffff0085dcd20 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x860
0xfffffff0085dcb64: mov	w0, #116
0xfffffff0085dcb68: bl	#761180 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dcb6c: mov	x22, x0
0xfffffff0085dcb70: bl	#1245404 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dcb74: mov	x21, x0
0xfffffff0085dcb78: mov	w0, #4
0xfffffff0085dcb7c: bl	#761216 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dcb80: ldr	w8, [x20, #104]
0xfffffff0085dcb84: mov	w9, #2
0xfffffff0085dcb88: cbz	w22, #332 ; -> 0xfffffff0085dccd4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x814
0xfffffff0085dcb8c: stp	xzr, x9, [sp, #64]
0xfffffff0085dcb90: stp	x19, x8, [sp, #48]
0xfffffff0085dcb94: adrp	x8, #-19849216
0xfffffff0085dcb98: add	x8, x8, #555                    ; =555
0xfffffff0085dcb9c: mov	w9, #662
0xfffffff0085dcba0: stp	x9, x8, [sp, #32]
0xfffffff0085dcba4: adrp	x8, #-19849216
0xfffffff0085dcba8: add	x8, x8, #1495                   ; =1495
0xfffffff0085dcbac: stp	x0, x8, [sp, #16]
0xfffffff0085dcbb0: mov	w8, #116
0xfffffff0085dcbb4: adrp	x0, #-19849216
0xfffffff0085dcbb8: add	x0, x0, #483                    ; =483
0xfffffff0085dcbbc: stp	x21, x8, [sp]
0xfffffff0085dcbc0: bl	#1439016 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dcbc4: b	#348 ; -> 0xfffffff0085dcd20 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x860
0xfffffff0085dcbc8: stp	xzr, x9, [sp, #64]
0xfffffff0085dcbcc: stp	x19, x8, [sp, #48]
0xfffffff0085dcbd0: adrp	x8, #-19849216
0xfffffff0085dcbd4: add	x8, x8, #369                    ; =369
0xfffffff0085dcbd8: mov	w9, #657
0xfffffff0085dcbdc: stp	x9, x8, [sp, #32]
0xfffffff0085dcbe0: adrp	x8, #-19849216
0xfffffff0085dcbe4: add	x8, x8, #1495                   ; =1495
0xfffffff0085dcbe8: stp	x0, x8, [sp, #16]
0xfffffff0085dcbec: mov	w8, #116
0xfffffff0085dcbf0: stp	x21, x8, [sp]
0xfffffff0085dcbf4: adrp	x0, #-20254720
0xfffffff0085dcbf8: add	x0, x0, #2064                   ; =2064
0xfffffff0085dcbfc: adrp	x1, #-8040448
0xfffffff0085dcc00: ldr	x1, [x1, #1024]
0xfffffff0085dcc04: adrp	x3, #-19550208
0xfffffff0085dcc08: add	x3, x3, #2035                   ; =2035
0xfffffff0085dcc0c: mov	w2, #0
0xfffffff0085dcc10: bl	#1438712 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dcc14: b	#268 ; -> 0xfffffff0085dcd20 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x860
0xfffffff0085dcc18: ldr	q0, [sp, #80]
0xfffffff0085dcc1c: ldr	w8, [x20, #1272]
0xfffffff0085dcc20: cmp	w8, #1                          ; =1
0xfffffff0085dcc24: b.ne	#20 ; -> 0xfffffff0085dcc38 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x778
0xfffffff0085dcc28: ldr	w8, [x20, #100]
0xfffffff0085dcc2c: cmp	w8, #1                          ; =1
0xfffffff0085dcc30: cset	w5, ne
0xfffffff0085dcc34: b	#8 ; -> 0xfffffff0085dcc3c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x77c
0xfffffff0085dcc38: mov	w5, #1
0xfffffff0085dcc3c: fmov	w23, s0
0xfffffff0085dcc40: mov	w24, v0.s[1]
0xfffffff0085dcc44: mov	x0, x19
0xfffffff0085dcc48: mov	w1, #1
0xfffffff0085dcc4c: mov	w2, #3
0xfffffff0085dcc50: mov	x3, x23
0xfffffff0085dcc54: mov	x4, x24
0xfffffff0085dcc58: bl	#80052 ; -> 0xfffffff0085f050c __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x38c
0xfffffff0085dcc5c: mov	x21, x0
0xfffffff0085dcc60: cbz	w0, #196 ; -> 0xfffffff0085dcd24 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x864
0xfffffff0085dcc64: mov	w0, #116
0xfffffff0085dcc68: mov	w1, #4
0xfffffff0085dcc6c: bl	#760848 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dcc70: cbz	w0, #180 ; -> 0xfffffff0085dcd24 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x864
0xfffffff0085dcc74: mov	w0, #116
0xfffffff0085dcc78: bl	#760908 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dcc7c: mov	x25, x0
0xfffffff0085dcc80: bl	#1245132 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dcc84: mov	x22, x0
0xfffffff0085dcc88: mov	w0, #4
0xfffffff0085dcc8c: bl	#760944 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dcc90: ldr	w8, [x20, #1272]
0xfffffff0085dcc94: cbz	w25, #176 ; -> 0xfffffff0085dcd44 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x884
0xfffffff0085dcc98: stp	x24, x8, [sp, #64]
0xfffffff0085dcc9c: stp	x19, x23, [sp, #48]
0xfffffff0085dcca0: adrp	x8, #-19939328
0xfffffff0085dcca4: add	x8, x8, #2322                   ; =2322
0xfffffff0085dcca8: mov	w9, #679
0xfffffff0085dccac: stp	x9, x8, [sp, #32]
0xfffffff0085dccb0: adrp	x8, #-19849216
0xfffffff0085dccb4: add	x8, x8, #1495                   ; =1495
0xfffffff0085dccb8: stp	x0, x8, [sp, #16]
0xfffffff0085dccbc: mov	w8, #116
0xfffffff0085dccc0: adrp	x0, #-19849216
0xfffffff0085dccc4: add	x0, x0, #1009                   ; =1009
0xfffffff0085dccc8: stp	x22, x8, [sp]
0xfffffff0085dcccc: bl	#1438748 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dccd0: b	#84 ; -> 0xfffffff0085dcd24 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x864
0xfffffff0085dccd4: stp	xzr, x9, [sp, #64]
0xfffffff0085dccd8: stp	x19, x8, [sp, #48]
0xfffffff0085dccdc: adrp	x8, #-19849216
0xfffffff0085dcce0: add	x8, x8, #555                    ; =555
0xfffffff0085dcce4: mov	w9, #662
0xfffffff0085dcce8: stp	x9, x8, [sp, #32]
0xfffffff0085dccec: adrp	x8, #-19849216
0xfffffff0085dccf0: add	x8, x8, #1495                   ; =1495
0xfffffff0085dccf4: stp	x0, x8, [sp, #16]
0xfffffff0085dccf8: mov	w8, #116
0xfffffff0085dccfc: stp	x21, x8, [sp]
0xfffffff0085dcd00: adrp	x0, #-20254720
0xfffffff0085dcd04: add	x0, x0, #2064                   ; =2064
0xfffffff0085dcd08: adrp	x1, #-8040448
0xfffffff0085dcd0c: ldr	x1, [x1, #1024]
0xfffffff0085dcd10: adrp	x3, #-19550208
0xfffffff0085dcd14: add	x3, x3, #2105                   ; =2105
0xfffffff0085dcd18: mov	w2, #0
0xfffffff0085dcd1c: bl	#1438444 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dcd20: mov	w21, #-1001
0xfffffff0085dcd24: mov	x0, x21
0xfffffff0085dcd28: ldp	x29, x30, [sp, #160]
0xfffffff0085dcd2c: ldp	x20, x19, [sp, #144]
0xfffffff0085dcd30: ldp	x22, x21, [sp, #128]
0xfffffff0085dcd34: ldp	x24, x23, [sp, #112]
0xfffffff0085dcd38: ldp	x26, x25, [sp, #96]
0xfffffff0085dcd3c: add	sp, sp, #176                    ; =176
0xfffffff0085dcd40: retab
0xfffffff0085dcd44: stp	x24, x8, [sp, #64]
0xfffffff0085dcd48: stp	x19, x23, [sp, #48]
0xfffffff0085dcd4c: adrp	x8, #-19939328
0xfffffff0085dcd50: add	x8, x8, #2322                   ; =2322
0xfffffff0085dcd54: mov	w9, #679
0xfffffff0085dcd58: stp	x9, x8, [sp, #32]
0xfffffff0085dcd5c: adrp	x8, #-19849216
0xfffffff0085dcd60: add	x8, x8, #1495                   ; =1495
0xfffffff0085dcd64: stp	x0, x8, [sp, #16]
0xfffffff0085dcd68: mov	w8, #116
0xfffffff0085dcd6c: stp	x22, x8, [sp]
0xfffffff0085dcd70: adrp	x0, #-20254720
0xfffffff0085dcd74: add	x0, x0, #2064                   ; =2064
0xfffffff0085dcd78: adrp	x1, #-8040448
0xfffffff0085dcd7c: ldr	x1, [x1, #1024]
0xfffffff0085dcd80: adrp	x3, #-19550208
0xfffffff0085dcd84: add	x3, x3, #2176                   ; =2176
0xfffffff0085dcd88: mov	w2, #0
0xfffffff0085dcd8c: bl	#1438332 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dcd90: b	#-108 ; -> 0xfffffff0085dcd24 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x864
