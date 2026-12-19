0xfffffff0085f050c: hint	#34
0xfffffff0085f0510: pacibsp
0xfffffff0085f0514: stp	x22, x21, [sp, #-48]!
0xfffffff0085f0518: stp	x20, x19, [sp, #16]
0xfffffff0085f051c: stp	x29, x30, [sp, #32]
0xfffffff0085f0520: add	x29, sp, #32                    ; =32
0xfffffff0085f0524: mov	x19, x5
0xfffffff0085f0528: mov	x20, x4
0xfffffff0085f052c: mov	x21, x3
0xfffffff0085f0530: bl	#20932 ; -> 0xfffffff0085f56f4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x58c
0xfffffff0085f0534: cbz	x0, #208 ; -> 0xfffffff0085f0604 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x484
0xfffffff0085f0538: mov	x8, x0
0xfffffff0085f053c: mov	x9, x0
0xfffffff0085f0540: ldr	w10, [x9], #4
0xfffffff0085f0544: cmp	w10, #1                         ; =1
0xfffffff0085f0548: b.lt	#76 ; -> 0xfffffff0085f0594 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x414
0xfffffff0085f054c: mov	x11, #0
0xfffffff0085f0550: mov	w12, #12
0xfffffff0085f0554: mov	x13, #4
0xfffffff0085f0558: madd	x15, x11, x12, x13
0xfffffff0085f055c: cmp	x15, w15, sxtw
0xfffffff0085f0560: add	x14, x9, w15, sxtw
0xfffffff0085f0564: add	x16, x9, x15
0xfffffff0085f0568: movk	x16, #11181, lsl #48
0xfffffff0085f056c: csel	x14, x14, x16, eq
0xfffffff0085f0570: ldr	w15, [x14]
0xfffffff0085f0574: cmp	w21, w15
0xfffffff0085f0578: b.lt	#16 ; -> 0xfffffff0085f0588 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x408
0xfffffff0085f057c: ldr	w14, [x14, #4]
0xfffffff0085f0580: cmp	w20, w14
0xfffffff0085f0584: b.ge	#24 ; -> 0xfffffff0085f059c __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x41c
0xfffffff0085f0588: add	x11, x11, #1                    ; =1
0xfffffff0085f058c: subs	x10, x10, #1                    ; =1
0xfffffff0085f0590: b.ne	#-56 ; -> 0xfffffff0085f0558 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x3d8
0xfffffff0085f0594: mov	w0, #-1002
0xfffffff0085f0598: b	#8 ; -> 0xfffffff0085f05a0 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x420
0xfffffff0085f059c: mov	w0, #0
0xfffffff0085f05a0: ldr	w9, [x8, #52]
0xfffffff0085f05a4: cmp	w9, #1                          ; =1
0xfffffff0085f05a8: b.lt	#92 ; -> 0xfffffff0085f0604 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x484
0xfffffff0085f05ac: mov	x10, #0
0xfffffff0085f05b0: add	x8, x8, #56                     ; =56
0xfffffff0085f05b4: add	x11, x10, x10, lsl #1
0xfffffff0085f05b8: lsl	x12, x11, #2
0xfffffff0085f05bc: cmp	x12, w12, sxtw
0xfffffff0085f05c0: add	x11, x8, w12, sxtw
0xfffffff0085f05c4: add	x16, x8, x12
0xfffffff0085f05c8: movk	x16, #11181, lsl #48
0xfffffff0085f05cc: csel	x11, x11, x16, eq
0xfffffff0085f05d0: ldr	w12, [x11, #4]
0xfffffff0085f05d4: cmp	w21, w12
0xfffffff0085f05d8: b.gt	#32 ; -> 0xfffffff0085f05f8 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x478
0xfffffff0085f05dc: ldr	w12, [x11, #8]
0xfffffff0085f05e0: cmp	w20, w12
0xfffffff0085f05e4: b.gt	#20 ; -> 0xfffffff0085f05f8 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x478
0xfffffff0085f05e8: ldr	w11, [x11]
0xfffffff0085f05ec: cmp	w19, w11
0xfffffff0085f05f0: b.eq	#24 ; -> 0xfffffff0085f0608 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x488
0xfffffff0085f05f4: tbnz	w11, #31, #20 ; -> 0xfffffff0085f0608 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x488
0xfffffff0085f05f8: add	x10, x10, #1                    ; =1
0xfffffff0085f05fc: subs	x9, x9, #1                      ; =1
0xfffffff0085f0600: b.ne	#-76 ; -> 0xfffffff0085f05b4 __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x434
0xfffffff0085f0604: mov	w0, #-1002
0xfffffff0085f0608: ldp	x29, x30, [sp, #32]
0xfffffff0085f060c: ldp	x20, x19, [sp, #16]
0xfffffff0085f0610: ldp	x22, x21, [sp], #48
0xfffffff0085f0614: retab
0xfffffff0085f0618: hint	#34
0xfffffff0085f061c: pacibsp
0xfffffff0085f0620: sub	sp, sp, #176                    ; =176
0xfffffff0085f0624: stp	x26, x25, [sp, #96]
0xfffffff0085f0628: stp	x24, x23, [sp, #112]
0xfffffff0085f062c: stp	x22, x21, [sp, #128]
0xfffffff0085f0630: stp	x20, x19, [sp, #144]
0xfffffff0085f0634: stp	x29, x30, [sp, #160]
0xfffffff0085f0638: add	x29, sp, #160                   ; =160
0xfffffff0085f063c: mov	x20, x5
0xfffffff0085f0640: mov	x19, x4
0xfffffff0085f0644: mov	x22, x3
0xfffffff0085f0648: mov	x21, x2
0xfffffff0085f064c: mov	x24, x1
0xfffffff0085f0650: mov	x23, x0
0xfffffff0085f0654: mov	w1, #1
0xfffffff0085f0658: mov	x2, x24
0xfffffff0085f065c: bl	#20904 ; -> 0xfffffff0085f5804 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x69c
0xfffffff0085f0660: cbz	x0, #184 ; -> 0xfffffff0085f0718 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x100
0xfffffff0085f0664: ldr	w8, [x0]
0xfffffff0085f0668: cmp	w8, #1                          ; =1
0xfffffff0085f066c: b.lt	#68 ; -> 0xfffffff0085f06b0 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x98
0xfffffff0085f0670: mov	x10, #0
0xfffffff0085f0674: add	x11, x0, #4                     ; =4
0xfffffff0085f0678: add	x9, x0, #12                     ; =12
0xfffffff0085f067c: lsl	x12, x10, #4
0xfffffff0085f0680: cmp	x12, w12, sxtw
0xfffffff0085f0684: add	x13, x11, w12, sxtw
0xfffffff0085f0688: add	x16, x11, x12
0xfffffff0085f068c: movk	x16, #11181, lsl #48
0xfffffff0085f0690: csel	x13, x13, x16, eq
0xfffffff0085f0694: ldr	w12, [x13]
0xfffffff0085f0698: cmp	w12, w19
0xfffffff0085f069c: b.eq	#236 ; -> 0xfffffff0085f0788 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x170
0xfffffff0085f06a0: add	x10, x10, #1                    ; =1
0xfffffff0085f06a4: add	x9, x9, #16                     ; =16
0xfffffff0085f06a8: subs	x8, x8, #1                      ; =1
0xfffffff0085f06ac: b.ne	#-48 ; -> 0xfffffff0085f067c __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x64
0xfffffff0085f06b0: mov	w0, #3
0xfffffff0085f06b4: mov	w1, #4
0xfffffff0085f06b8: bl	#680388 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f06bc: cbz	w0, #428 ; -> 0xfffffff0085f0868 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x250
0xfffffff0085f06c0: mov	w0, #3
0xfffffff0085f06c4: bl	#680448 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f06c8: mov	x21, x0
0xfffffff0085f06cc: bl	#1164672 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f06d0: mov	x20, x0
0xfffffff0085f06d4: mov	w0, #4
0xfffffff0085f06d8: bl	#680484 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f06dc: cbz	w21, #324 ; -> 0xfffffff0085f0820 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x208
0xfffffff0085f06e0: adrp	x8, #-20021248
0xfffffff0085f06e4: add	x8, x8, #1510                   ; =1510
0xfffffff0085f06e8: mov	w9, #249
0xfffffff0085f06ec: stp	x8, x19, [sp, #40]
0xfffffff0085f06f0: adrp	x8, #-19914752
0xfffffff0085f06f4: add	x8, x8, #1083                   ; =1083
0xfffffff0085f06f8: stp	x8, x9, [sp, #24]
0xfffffff0085f06fc: str	x0, [sp, #16]
0xfffffff0085f0700: mov	w8, #3
0xfffffff0085f0704: adrp	x0, #-19914752
0xfffffff0085f0708: add	x0, x0, #1123                   ; =1123
0xfffffff0085f070c: stp	x20, x8, [sp]
0xfffffff0085f0710: bl	#1358296 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f0714: b	#340 ; -> 0xfffffff0085f0868 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x250
0xfffffff0085f0718: mov	w0, #3
0xfffffff0085f071c: mov	w1, #4
0xfffffff0085f0720: bl	#680284 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f0724: cbz	w0, #412 ; -> 0xfffffff0085f08c0 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x2a8
0xfffffff0085f0728: mov	w0, #3
0xfffffff0085f072c: bl	#680344 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f0730: mov	x20, x0
0xfffffff0085f0734: bl	#1164568 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f0738: mov	x19, x0
0xfffffff0085f073c: mov	w0, #4
0xfffffff0085f0740: bl	#680380 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f0744: cbz	w20, #300 ; -> 0xfffffff0085f0870 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x258
0xfffffff0085f0748: mov	w8, #1
0xfffffff0085f074c: stp	x8, x24, [sp, #56]
0xfffffff0085f0750: adrp	x8, #-19914752
0xfffffff0085f0754: add	x8, x8, #1108                   ; =1108
0xfffffff0085f0758: mov	w9, #237
0xfffffff0085f075c: stp	x8, x23, [sp, #40]
0xfffffff0085f0760: adrp	x8, #-19914752
0xfffffff0085f0764: add	x8, x8, #1083                   ; =1083
0xfffffff0085f0768: stp	x8, x9, [sp, #24]
0xfffffff0085f076c: str	x0, [sp, #16]
0xfffffff0085f0770: mov	w8, #3
0xfffffff0085f0774: adrp	x0, #-19914752
0xfffffff0085f0778: add	x0, x0, #1008                   ; =1008
0xfffffff0085f077c: stp	x19, x8, [sp]
0xfffffff0085f0780: bl	#1358184 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f0784: b	#316 ; -> 0xfffffff0085f08c0 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x2a8
0xfffffff0085f0788: mov	w0, #0
0xfffffff0085f078c: ldp	w11, w8, [x9, #-4]
0xfffffff0085f0790: cmp	w20, #0                         ; =0
0xfffffff0085f0794: mov	w10, #2
0xfffffff0085f0798: csel	w10, w10, wzr, gt
0xfffffff0085f079c: asr	w25, w11, w10
0xfffffff0085f07a0: asr	w26, w8, w10
0xfffffff0085f07a4: cmp	w25, w21
0xfffffff0085f07a8: ccmp	w26, w22, #0, le
0xfffffff0085f07ac: b.le	#368 ; -> 0xfffffff0085f091c __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x304
0xfffffff0085f07b0: mov	w0, #3
0xfffffff0085f07b4: mov	w1, #4
0xfffffff0085f07b8: bl	#680132 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f07bc: cbz	w0, #348 ; -> 0xfffffff0085f0918 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x300
0xfffffff0085f07c0: mov	w0, #3
0xfffffff0085f07c4: bl	#680192 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f07c8: mov	x24, x0
0xfffffff0085f07cc: bl	#1164416 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f07d0: mov	x23, x0
0xfffffff0085f07d4: mov	w0, #4
0xfffffff0085f07d8: bl	#680228 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f07dc: cbz	w24, #236 ; -> 0xfffffff0085f08c8 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x2b0
0xfffffff0085f07e0: stp	x21, x22, [sp, #80]
0xfffffff0085f07e4: stp	x19, x20, [sp, #64]
0xfffffff0085f07e8: stp	x25, x26, [sp, #48]
0xfffffff0085f07ec: adrp	x8, #-19914752
0xfffffff0085f07f0: add	x8, x8, #1292                   ; =1292
0xfffffff0085f07f4: mov	w9, #259
0xfffffff0085f07f8: stp	x9, x8, [sp, #32]
0xfffffff0085f07fc: adrp	x8, #-19914752
0xfffffff0085f0800: add	x8, x8, #1083                   ; =1083
0xfffffff0085f0804: stp	x0, x8, [sp, #16]
0xfffffff0085f0808: mov	w8, #3
0xfffffff0085f080c: adrp	x0, #-19914752
0xfffffff0085f0810: add	x0, x0, #1196                   ; =1196
0xfffffff0085f0814: stp	x23, x8, [sp]
0xfffffff0085f0818: bl	#1358032 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f081c: b	#252 ; -> 0xfffffff0085f0918 __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x300
0xfffffff0085f0820: adrp	x8, #-20021248
0xfffffff0085f0824: add	x8, x8, #1510                   ; =1510
0xfffffff0085f0828: mov	w9, #249
0xfffffff0085f082c: stp	x8, x19, [sp, #40]
0xfffffff0085f0830: adrp	x8, #-19914752
0xfffffff0085f0834: add	x8, x8, #1083                   ; =1083
0xfffffff0085f0838: stp	x8, x9, [sp, #24]
0xfffffff0085f083c: mov	w8, #3
0xfffffff0085f0840: stp	x8, x0, [sp, #8]
0xfffffff0085f0844: str	x20, [sp]
0xfffffff0085f0848: adrp	x0, #-20336640
0xfffffff0085f084c: add	x0, x0, #2064                   ; =2064
0xfffffff0085f0850: adrp	x1, #-8122368
0xfffffff0085f0854: ldr	x1, [x1, #1024]
0xfffffff0085f0858: adrp	x3, #-19615744
0xfffffff0085f085c: add	x3, x3, #1666                   ; =1666
0xfffffff0085f0860: mov	w2, #0
0xfffffff0085f0864: bl	#1357732 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f0868: mov	w0, #-1002
0xfffffff0085f086c: b	#176 ; -> 0xfffffff0085f091c __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x304
0xfffffff0085f0870: mov	w8, #1
0xfffffff0085f0874: stp	x8, x24, [sp, #56]
0xfffffff0085f0878: adrp	x8, #-19914752
0xfffffff0085f087c: add	x8, x8, #1108                   ; =1108
0xfffffff0085f0880: mov	w9, #237
0xfffffff0085f0884: stp	x8, x23, [sp, #40]
0xfffffff0085f0888: adrp	x8, #-19914752
0xfffffff0085f088c: add	x8, x8, #1083                   ; =1083
0xfffffff0085f0890: stp	x8, x9, [sp, #24]
0xfffffff0085f0894: mov	w8, #3
0xfffffff0085f0898: stp	x8, x0, [sp, #8]
0xfffffff0085f089c: str	x19, [sp]
0xfffffff0085f08a0: adrp	x0, #-20336640
0xfffffff0085f08a4: add	x0, x0, #2064                   ; =2064
0xfffffff0085f08a8: adrp	x1, #-8122368
0xfffffff0085f08ac: ldr	x1, [x1, #1024]
0xfffffff0085f08b0: adrp	x3, #-19615744
0xfffffff0085f08b4: add	x3, x3, #1592                   ; =1592
0xfffffff0085f08b8: mov	w2, #0
0xfffffff0085f08bc: bl	#1357644 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f08c0: mov	w0, #-1022
0xfffffff0085f08c4: b	#88 ; -> 0xfffffff0085f091c __Z24AVE_Enc_CheckSearchRange12_E_AVE_DevID14_E_AVE_EncTypeiiii+0x304
0xfffffff0085f08c8: stp	x21, x22, [sp, #80]
0xfffffff0085f08cc: stp	x19, x20, [sp, #64]
0xfffffff0085f08d0: stp	x25, x26, [sp, #48]
0xfffffff0085f08d4: adrp	x8, #-19914752
0xfffffff0085f08d8: add	x8, x8, #1292                   ; =1292
0xfffffff0085f08dc: mov	w9, #259
0xfffffff0085f08e0: stp	x9, x8, [sp, #32]
0xfffffff0085f08e4: adrp	x8, #-19914752
0xfffffff0085f08e8: add	x8, x8, #1083                   ; =1083
0xfffffff0085f08ec: stp	x0, x8, [sp, #16]
0xfffffff0085f08f0: mov	w8, #3
0xfffffff0085f08f4: adrp	x3, #-19615744
0xfffffff0085f08f8: add	x3, x3, #1738                   ; =1738
0xfffffff0085f08fc: stp	x23, x8, [sp]
