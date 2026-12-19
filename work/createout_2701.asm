0xfffffff0086d2714: hint	#34
0xfffffff0086d2718: pacibsp
0xfffffff0086d271c: sub	sp, sp, #368                    ; =368
0xfffffff0086d2720: stp	x28, x27, [sp, #272]
0xfffffff0086d2724: stp	x26, x25, [sp, #288]
0xfffffff0086d2728: stp	x24, x23, [sp, #304]
0xfffffff0086d272c: stp	x22, x21, [sp, #320]
0xfffffff0086d2730: stp	x20, x19, [sp, #336]
0xfffffff0086d2734: stp	x29, x30, [sp, #352]
0xfffffff0086d2738: add	x29, sp, #352                   ; =352
0xfffffff0086d273c: mov	x23, x5
0xfffffff0086d2740: mov	x27, x4
0xfffffff0086d2744: mov	x19, x2
0xfffffff0086d2748: adrp	x8, #-9048064
0xfffffff0086d274c: ldr	x8, [x8, #1016]
0xfffffff0086d2750: ldr	x8, [x8]
0xfffffff0086d2754: stur	x8, [x29, #-96]
0xfffffff0086d2758: movi	v0.2d, #0000000000000000
0xfffffff0086d275c: stp	q0, q0, [x29, #-128]
0xfffffff0086d2760: stp	q0, q0, [x29, #-160]
0xfffffff0086d2764: stur	x0, [x29, #-168]
0xfffffff0086d2768: cbz	x0, #124 ; -> 0xfffffff0086d27e4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xd0
0xfffffff0086d276c: cbz	x19, #120 ; -> 0xfffffff0086d27e4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xd0
0xfffffff0086d2770: cbz	x23, #116 ; -> 0xfffffff0086d27e4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xd0
0xfffffff0086d2774: mov	x28, x1
0xfffffff0086d2778: mov	w0, #7
0xfffffff0086d277c: bl	#218360 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2780: mov	x26, x0
0xfffffff0086d2784: ldr	x20, [x19, #288]
0xfffffff0086d2788: ldr	w22, [x19, #312]
0xfffffff0086d278c: str	x19, [sp, #152]
0xfffffff0086d2790: ldr	w24, [x19, #316]
0xfffffff0086d2794: ldp	x8, x21, [x0]
0xfffffff0086d2798: stp	x8, x27, [sp]
0xfffffff0086d279c: adrp	x2, #-20725760
0xfffffff0086d27a0: add	x2, x2, #3204                   ; =3204
0xfffffff0086d27a4: sub	x0, x29, #160                   ; =160
0xfffffff0086d27a8: mov	w1, #64
0xfffffff0086d27ac: bl	#-60512 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d27b0: add	x19, x23, #560                  ; =560
0xfffffff0086d27b4: ldr	x1, [x23, #560]
0xfffffff0086d27b8: cbz	w22, #160 ; -> 0xfffffff0086d2858 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x144
0xfffffff0086d27bc: cbz	x1, #348 ; -> 0xfffffff0086d2918 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x204
0xfffffff0086d27c0: mov	x0, x1
0xfffffff0086d27c4: bl	#-38364 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d27c8: ldr	x1, [x19]
0xfffffff0086d27cc: cmp	w0, w24
0xfffffff0086d27d0: b.ge	#324 ; -> 0xfffffff0086d2914 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x200
0xfffffff0086d27d4: ldur	x0, [x29, #-168]
0xfffffff0086d27d8: bl	#52916 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d27dc: str	xzr, [x19]
0xfffffff0086d27e0: b	#312 ; -> 0xfffffff0086d2918 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x204
0xfffffff0086d27e4: mov	w0, #76
0xfffffff0086d27e8: mov	w1, #4
0xfffffff0086d27ec: bl	#-245616 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d27f0: cbz	w0, #216 ; -> 0xfffffff0086d28c8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b4
0xfffffff0086d27f4: mov	w0, #76
0xfffffff0086d27f8: bl	#-245556 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d27fc: mov	x24, x0
0xfffffff0086d2800: bl	#238668 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d2804: mov	x22, x0
0xfffffff0086d2808: mov	w0, #4
0xfffffff0086d280c: bl	#-245520 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d2810: cbz	w24, #100 ; -> 0xfffffff0086d2874 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x160
0xfffffff0086d2814: stp	x27, x23, [sp, #64]
0xfffffff0086d2818: str	x19, [sp, #56]
0xfffffff0086d281c: ldur	x10, [x29, #-168]
0xfffffff0086d2820: adrp	x8, #-20725760
0xfffffff0086d2824: add	x8, x8, #3957                   ; =3957
0xfffffff0086d2828: mov	w9, #630
0xfffffff0086d282c: stp	x8, x10, [sp, #40]
0xfffffff0086d2830: adrp	x8, #-20725760
0xfffffff0086d2834: add	x8, x8, #3927                   ; =3927
0xfffffff0086d2838: stp	x8, x9, [sp, #24]
0xfffffff0086d283c: str	x0, [sp, #16]
0xfffffff0086d2840: mov	w8, #76
0xfffffff0086d2844: adrp	x0, #-20725760
0xfffffff0086d2848: add	x0, x0, #3868                   ; =3868
0xfffffff0086d284c: stp	x22, x8, [sp]
0xfffffff0086d2850: bl	#432280 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d2854: b	#116 ; -> 0xfffffff0086d28c8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b4
0xfffffff0086d2858: stp	x28, x27, [sp, #168]
0xfffffff0086d285c: cbz	x1, #356 ; -> 0xfffffff0086d29c0 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x2ac
0xfffffff0086d2860: ldur	x0, [x29, #-168]
0xfffffff0086d2864: bl	#52776 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2868: mov	x25, x0
0xfffffff0086d286c: str	xzr, [x19]
0xfffffff0086d2870: b	#340 ; -> 0xfffffff0086d29c4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x2b0
0xfffffff0086d2874: stp	x27, x23, [sp, #64]
0xfffffff0086d2878: str	x19, [sp, #56]
0xfffffff0086d287c: ldur	x10, [x29, #-168]
0xfffffff0086d2880: adrp	x8, #-20725760
0xfffffff0086d2884: add	x8, x8, #3957                   ; =3957
0xfffffff0086d2888: mov	w9, #630
0xfffffff0086d288c: stp	x8, x10, [sp, #40]
0xfffffff0086d2890: adrp	x8, #-20725760
0xfffffff0086d2894: add	x8, x8, #3927                   ; =3927
0xfffffff0086d2898: stp	x8, x9, [sp, #24]
0xfffffff0086d289c: mov	w8, #76
0xfffffff0086d28a0: stp	x8, x0, [sp, #8]
0xfffffff0086d28a4: str	x22, [sp]
0xfffffff0086d28a8: adrp	x0, #-21262336
0xfffffff0086d28ac: add	x0, x0, #2064                   ; =2064
0xfffffff0086d28b0: adrp	x1, #-9048064
0xfffffff0086d28b4: ldr	x1, [x1, #1024]
0xfffffff0086d28b8: adrp	x3, #-20357120
0xfffffff0086d28bc: add	x3, x3, #2927                   ; =2927
0xfffffff0086d28c0: mov	w2, #0
0xfffffff0086d28c4: bl	#431940 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d28c8: mov	w24, #-1001
0xfffffff0086d28cc: ldur	x0, [x29, #-168]
0xfffffff0086d28d0: mov	x1, x23
0xfffffff0086d28d4: bl	#3064 ; -> 0xfffffff0086d34cc __Z30AVE_DestroyExternalOutSurfacesP14AVE_SurfaceMgrP17_S_AVE_SurfaceSet
0xfffffff0086d28d8: ldur	x8, [x29, #-96]
0xfffffff0086d28dc: adrp	x9, #-9048064
0xfffffff0086d28e0: ldr	x9, [x9, #1016]
0xfffffff0086d28e4: ldr	x9, [x9]
0xfffffff0086d28e8: cmp	x9, x8
0xfffffff0086d28ec: b.ne	#3036 ; -> 0xfffffff0086d34c8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xdb4
0xfffffff0086d28f0: mov	x0, x24
0xfffffff0086d28f4: ldp	x29, x30, [sp, #352]
0xfffffff0086d28f8: ldp	x20, x19, [sp, #336]
0xfffffff0086d28fc: ldp	x22, x21, [sp, #320]
0xfffffff0086d2900: ldp	x24, x23, [sp, #304]
0xfffffff0086d2904: ldp	x26, x25, [sp, #288]
0xfffffff0086d2908: ldp	x28, x27, [sp, #272]
0xfffffff0086d290c: add	sp, sp, #368                    ; =368
0xfffffff0086d2910: retab
0xfffffff0086d2914: cbnz	x1, #168 ; -> 0xfffffff0086d29bc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x2a8
0xfffffff0086d2918: orr	x8, x20, x21
0xfffffff0086d291c: and	x25, x8, #0xffffffffffffefff
0xfffffff0086d2920: ldr	x6, [x26, #16]
0xfffffff0086d2924: str	x19, [sp, #8]
0xfffffff0086d2928: str	wzr, [sp]
0xfffffff0086d292c: sub	x3, x29, #160                   ; =160
0xfffffff0086d2930: ldur	x0, [x29, #-168]
0xfffffff0086d2934: mov	x1, x28
0xfffffff0086d2938: mov	x2, x27
0xfffffff0086d293c: mov	x4, x24
0xfffffff0086d2940: mov	x5, x25
0xfffffff0086d2944: mov	x7, #0
0xfffffff0086d2948: bl	#48220 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d294c: cbz	w0, #112 ; -> 0xfffffff0086d29bc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x2a8
0xfffffff0086d2950: mov	x24, x0
0xfffffff0086d2954: mov	w0, #76
0xfffffff0086d2958: mov	w1, #4
0xfffffff0086d295c: bl	#-245984 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d2960: cbz	w0, #-148 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d2964: mov	w0, #76
0xfffffff0086d2968: bl	#-245924 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d296c: mov	x22, x0
0xfffffff0086d2970: bl	#238300 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d2974: mov	x21, x0
0xfffffff0086d2978: mov	w0, #4
0xfffffff0086d297c: bl	#-245888 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d2980: cbz	w22, #2012 ; -> 0xfffffff0086d315c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xa48
0xfffffff0086d2984: stp	x25, x24, [sp, #56]
0xfffffff0086d2988: sub	x8, x29, #160                   ; =160
0xfffffff0086d298c: str	x8, [sp, #48]
0xfffffff0086d2990: adrp	x8, #-20946944
0xfffffff0086d2994: add	x8, x8, #2322                   ; =2322
0xfffffff0086d2998: mov	w9, #653
0xfffffff0086d299c: stp	x9, x8, [sp, #32]
0xfffffff0086d29a0: adrp	x8, #-20725760
0xfffffff0086d29a4: add	x8, x8, #3927                   ; =3927
0xfffffff0086d29a8: stp	x0, x8, [sp, #16]
0xfffffff0086d29ac: mov	w8, #76
0xfffffff0086d29b0: adrp	x0, #-20725760
0xfffffff0086d29b4: add	x0, x0, #4016                   ; =4016
0xfffffff0086d29b8: b	#2152 ; -> 0xfffffff0086d3220 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xb0c
0xfffffff0086d29bc: stp	x28, x27, [sp, #168]
0xfffffff0086d29c0: mov	w25, #0
0xfffffff0086d29c4: ldr	x19, [sp, #152]
0xfffffff0086d29c8: mov	w0, #8
0xfffffff0086d29cc: bl	#217768 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d29d0: mov	x27, x0
0xfffffff0086d29d4: ldr	x8, [x19, #336]
0xfffffff0086d29d8: ldp	x10, x9, [x0]
0xfffffff0086d29dc: orr	x8, x8, x9
0xfffffff0086d29e0: and	x26, x8, #0xffffffffffffefff
0xfffffff0086d29e4: ldrsw	x22, [x19, #360]
0xfffffff0086d29e8: ldr	w28, [x19, #364]
0xfffffff0086d29ec: ldr	x8, [sp, #176]
0xfffffff0086d29f0: stp	x10, x8, [sp]
0xfffffff0086d29f4: adrp	x2, #-20725760
0xfffffff0086d29f8: add	x2, x2, #3204                   ; =3204
0xfffffff0086d29fc: sub	x0, x29, #160                   ; =160
0xfffffff0086d2a00: mov	w1, #64
0xfffffff0086d2a04: bl	#-61112 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2a08: mov	x19, #0
0xfffffff0086d2a0c: add	x20, x23, #568                  ; =568
0xfffffff0086d2a10: add	x21, x20, x19, lsl #3
0xfffffff0086d2a14: ldr	x1, [x21]
0xfffffff0086d2a18: cmp	x19, x22
0xfffffff0086d2a1c: b.ge	#44 ; -> 0xfffffff0086d2a48 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x334
0xfffffff0086d2a20: cbz	x1, #68 ; -> 0xfffffff0086d2a64 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x350
0xfffffff0086d2a24: mov	x0, x1
0xfffffff0086d2a28: bl	#-38976 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2a2c: ldr	x1, [x21]
0xfffffff0086d2a30: cmp	w0, w28
0xfffffff0086d2a34: b.ge	#44 ; -> 0xfffffff0086d2a60 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x34c
0xfffffff0086d2a38: ldur	x0, [x29, #-168]
0xfffffff0086d2a3c: bl	#52304 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2a40: str	xzr, [x21]
0xfffffff0086d2a44: b	#32 ; -> 0xfffffff0086d2a64 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x350
0xfffffff0086d2a48: cbz	x1, #76 ; -> 0xfffffff0086d2a94 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x380
0xfffffff0086d2a4c: ldur	x0, [x29, #-168]
0xfffffff0086d2a50: bl	#52284 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2a54: mov	x25, x0
0xfffffff0086d2a58: str	xzr, [x21]
0xfffffff0086d2a5c: b	#56 ; -> 0xfffffff0086d2a94 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x380
0xfffffff0086d2a60: cbnz	x1, #52 ; -> 0xfffffff0086d2a94 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x380
0xfffffff0086d2a64: ldr	x6, [x27, #16]
0xfffffff0086d2a68: str	x21, [sp, #8]
0xfffffff0086d2a6c: str	wzr, [sp]
0xfffffff0086d2a70: sub	x3, x29, #160                   ; =160
0xfffffff0086d2a74: ldur	x0, [x29, #-168]
0xfffffff0086d2a78: ldp	x1, x2, [sp, #168]
0xfffffff0086d2a7c: mov	x4, x28
0xfffffff0086d2a80: mov	x5, x26
0xfffffff0086d2a84: mov	x7, #0
0xfffffff0086d2a88: bl	#47900 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2a8c: mov	w25, #0
0xfffffff0086d2a90: cbnz	w0, #1360 ; -> 0xfffffff0086d2fe0 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x8cc
0xfffffff0086d2a94: add	x19, x19, #1                    ; =1
0xfffffff0086d2a98: cmp	x19, #30                        ; =30
0xfffffff0086d2a9c: b.ne	#-140 ; -> 0xfffffff0086d2a10 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x2fc
0xfffffff0086d2aa0: mov	w0, #9
0xfffffff0086d2aa4: bl	#217552 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2aa8: mov	x27, x0
0xfffffff0086d2aac: ldr	x11, [sp, #152]
0xfffffff0086d2ab0: ldr	x8, [x11, #384]
0xfffffff0086d2ab4: ldp	x10, x9, [x0]
0xfffffff0086d2ab8: orr	x8, x8, x9
0xfffffff0086d2abc: and	x26, x8, #0xffffffffffffefff
0xfffffff0086d2ac0: ldrsw	x22, [x11, #408]
0xfffffff0086d2ac4: ldr	w28, [x11, #412]
0xfffffff0086d2ac8: ldr	x8, [sp, #176]
0xfffffff0086d2acc: stp	x10, x8, [sp]
0xfffffff0086d2ad0: adrp	x2, #-20860928
0xfffffff0086d2ad4: add	x2, x2, #3191                   ; =3191
0xfffffff0086d2ad8: sub	x0, x29, #160                   ; =160
0xfffffff0086d2adc: mov	w1, #64
0xfffffff0086d2ae0: bl	#-61332 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2ae4: mov	x19, #0
0xfffffff0086d2ae8: add	x20, x23, #808                  ; =808
0xfffffff0086d2aec: add	x21, x20, x19, lsl #3
0xfffffff0086d2af0: ldr	x1, [x21]
0xfffffff0086d2af4: cmp	x19, x22
0xfffffff0086d2af8: b.ge	#44 ; -> 0xfffffff0086d2b24 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x410
0xfffffff0086d2afc: cbz	x1, #68 ; -> 0xfffffff0086d2b40 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x42c
0xfffffff0086d2b00: mov	x0, x1
0xfffffff0086d2b04: bl	#-39196 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2b08: ldr	x1, [x21]
0xfffffff0086d2b0c: cmp	w0, w28
0xfffffff0086d2b10: b.ge	#44 ; -> 0xfffffff0086d2b3c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x428
0xfffffff0086d2b14: ldur	x0, [x29, #-168]
0xfffffff0086d2b18: bl	#52084 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2b1c: str	xzr, [x21]
0xfffffff0086d2b20: b	#32 ; -> 0xfffffff0086d2b40 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x42c
0xfffffff0086d2b24: cbz	x1, #76 ; -> 0xfffffff0086d2b70 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x45c
0xfffffff0086d2b28: ldur	x0, [x29, #-168]
0xfffffff0086d2b2c: bl	#52064 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2b30: mov	x25, x0
0xfffffff0086d2b34: str	xzr, [x21]
0xfffffff0086d2b38: b	#56 ; -> 0xfffffff0086d2b70 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x45c
0xfffffff0086d2b3c: cbnz	x1, #52 ; -> 0xfffffff0086d2b70 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x45c
0xfffffff0086d2b40: ldr	x6, [x27, #16]
0xfffffff0086d2b44: str	x21, [sp, #8]
0xfffffff0086d2b48: str	wzr, [sp]
0xfffffff0086d2b4c: sub	x3, x29, #160                   ; =160
0xfffffff0086d2b50: ldur	x0, [x29, #-168]
0xfffffff0086d2b54: ldp	x1, x2, [sp, #168]
0xfffffff0086d2b58: mov	x4, x28
0xfffffff0086d2b5c: mov	x5, x26
0xfffffff0086d2b60: mov	x7, #0
0xfffffff0086d2b64: bl	#47680 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2b68: mov	w25, #0
0xfffffff0086d2b6c: cbnz	w0, #1352 ; -> 0xfffffff0086d30b4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x9a0
0xfffffff0086d2b70: add	x19, x19, #1                    ; =1
0xfffffff0086d2b74: cmp	x19, #30                        ; =30
0xfffffff0086d2b78: b.ne	#-140 ; -> 0xfffffff0086d2aec __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x3d8
0xfffffff0086d2b7c: mov	w0, #10
0xfffffff0086d2b80: bl	#217332 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2b84: mov	x27, x0
0xfffffff0086d2b88: ldr	x11, [sp, #152]
0xfffffff0086d2b8c: ldr	x8, [x11, #432]
0xfffffff0086d2b90: ldp	x10, x9, [x0]
0xfffffff0086d2b94: orr	x8, x8, x9
0xfffffff0086d2b98: and	x26, x8, #0xffffffffffffefff
0xfffffff0086d2b9c: ldrsw	x22, [x11, #456]
0xfffffff0086d2ba0: ldr	w28, [x11, #460]
0xfffffff0086d2ba4: ldr	x8, [sp, #176]
0xfffffff0086d2ba8: stp	x10, x8, [sp]
0xfffffff0086d2bac: adrp	x2, #-20725760
0xfffffff0086d2bb0: add	x2, x2, #3204                   ; =3204
0xfffffff0086d2bb4: sub	x0, x29, #160                   ; =160
0xfffffff0086d2bb8: mov	w1, #64
0xfffffff0086d2bbc: bl	#-61552 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2bc0: mov	x19, #0
0xfffffff0086d2bc4: add	x20, x23, #1048                 ; =1048
0xfffffff0086d2bc8: add	x21, x20, x19, lsl #3
0xfffffff0086d2bcc: ldr	x1, [x21]
0xfffffff0086d2bd0: cmp	x19, x22
0xfffffff0086d2bd4: b.ge	#44 ; -> 0xfffffff0086d2c00 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x4ec
0xfffffff0086d2bd8: cbz	x1, #68 ; -> 0xfffffff0086d2c1c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x508
0xfffffff0086d2bdc: mov	x0, x1
0xfffffff0086d2be0: bl	#-39416 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2be4: ldr	x1, [x21]
0xfffffff0086d2be8: cmp	w0, w28
0xfffffff0086d2bec: b.ge	#44 ; -> 0xfffffff0086d2c18 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x504
0xfffffff0086d2bf0: ldur	x0, [x29, #-168]
0xfffffff0086d2bf4: bl	#51864 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2bf8: str	xzr, [x21]
0xfffffff0086d2bfc: b	#32 ; -> 0xfffffff0086d2c1c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x508
0xfffffff0086d2c00: cbz	x1, #76 ; -> 0xfffffff0086d2c4c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x538
0xfffffff0086d2c04: ldur	x0, [x29, #-168]
0xfffffff0086d2c08: bl	#51844 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2c0c: mov	x25, x0
0xfffffff0086d2c10: str	xzr, [x21]
0xfffffff0086d2c14: b	#56 ; -> 0xfffffff0086d2c4c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x538
0xfffffff0086d2c18: cbnz	x1, #52 ; -> 0xfffffff0086d2c4c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x538
0xfffffff0086d2c1c: ldr	x6, [x27, #16]
0xfffffff0086d2c20: str	x21, [sp, #8]
0xfffffff0086d2c24: str	wzr, [sp]
0xfffffff0086d2c28: sub	x3, x29, #160                   ; =160
0xfffffff0086d2c2c: ldur	x0, [x29, #-168]
0xfffffff0086d2c30: ldp	x1, x2, [sp, #168]
0xfffffff0086d2c34: mov	x4, x28
0xfffffff0086d2c38: mov	x5, x26
0xfffffff0086d2c3c: mov	x7, #0
0xfffffff0086d2c40: bl	#47460 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2c44: mov	w25, #0
0xfffffff0086d2c48: cbnz	w0, #1216 ; -> 0xfffffff0086d3108 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x9f4
0xfffffff0086d2c4c: add	x19, x19, #1                    ; =1
0xfffffff0086d2c50: cmp	x19, #30                        ; =30
0xfffffff0086d2c54: b.ne	#-140 ; -> 0xfffffff0086d2bc8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x4b4
0xfffffff0086d2c58: mov	w0, #12
0xfffffff0086d2c5c: bl	#217112 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2c60: mov	x27, x0
0xfffffff0086d2c64: ldr	x11, [sp, #152]
0xfffffff0086d2c68: ldr	x8, [x11, #528]
0xfffffff0086d2c6c: ldp	x10, x9, [x0]
0xfffffff0086d2c70: orr	x8, x8, x9
0xfffffff0086d2c74: and	x26, x8, #0xffffffffffffefff
0xfffffff0086d2c78: ldrsw	x22, [x11, #552]
0xfffffff0086d2c7c: ldr	w28, [x11, #556]
0xfffffff0086d2c80: ldr	x8, [sp, #176]
0xfffffff0086d2c84: stp	x10, x8, [sp]
0xfffffff0086d2c88: adrp	x2, #-20725760
0xfffffff0086d2c8c: add	x2, x2, #3204                   ; =3204
0xfffffff0086d2c90: sub	x0, x29, #160                   ; =160
0xfffffff0086d2c94: mov	w1, #64
0xfffffff0086d2c98: bl	#-61772 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2c9c: mov	x19, #0
0xfffffff0086d2ca0: add	x20, x23, #1528                 ; =1528
0xfffffff0086d2ca4: add	x21, x20, x19, lsl #3
0xfffffff0086d2ca8: ldr	x1, [x21]
0xfffffff0086d2cac: cmp	x19, x22
0xfffffff0086d2cb0: b.ge	#44 ; -> 0xfffffff0086d2cdc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x5c8
0xfffffff0086d2cb4: cbz	x1, #68 ; -> 0xfffffff0086d2cf8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x5e4
0xfffffff0086d2cb8: mov	x0, x1
0xfffffff0086d2cbc: bl	#-39636 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2cc0: ldr	x1, [x21]
0xfffffff0086d2cc4: cmp	w0, w28
0xfffffff0086d2cc8: b.ge	#44 ; -> 0xfffffff0086d2cf4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x5e0
0xfffffff0086d2ccc: ldur	x0, [x29, #-168]
0xfffffff0086d2cd0: bl	#51644 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2cd4: str	xzr, [x21]
0xfffffff0086d2cd8: b	#32 ; -> 0xfffffff0086d2cf8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x5e4
0xfffffff0086d2cdc: cbz	x1, #76 ; -> 0xfffffff0086d2d28 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x614
0xfffffff0086d2ce0: ldur	x0, [x29, #-168]
0xfffffff0086d2ce4: bl	#51624 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2ce8: mov	x25, x0
0xfffffff0086d2cec: str	xzr, [x21]
0xfffffff0086d2cf0: b	#56 ; -> 0xfffffff0086d2d28 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x614
0xfffffff0086d2cf4: cbnz	x1, #52 ; -> 0xfffffff0086d2d28 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x614
0xfffffff0086d2cf8: ldr	x6, [x27, #16]
0xfffffff0086d2cfc: str	x21, [sp, #8]
0xfffffff0086d2d00: str	wzr, [sp]
0xfffffff0086d2d04: sub	x3, x29, #160                   ; =160
0xfffffff0086d2d08: ldur	x0, [x29, #-168]
0xfffffff0086d2d0c: ldp	x1, x2, [sp, #168]
0xfffffff0086d2d10: mov	x4, x28
0xfffffff0086d2d14: mov	x5, x26
0xfffffff0086d2d18: mov	x7, #0
0xfffffff0086d2d1c: bl	#47240 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2d20: mov	w25, #0
0xfffffff0086d2d24: cbnz	w0, #1168 ; -> 0xfffffff0086d31b4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xaa0
0xfffffff0086d2d28: add	x19, x19, #1                    ; =1
0xfffffff0086d2d2c: cmp	x19, #30                        ; =30
0xfffffff0086d2d30: b.ne	#-140 ; -> 0xfffffff0086d2ca4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x590
0xfffffff0086d2d34: mov	w0, #19
0xfffffff0086d2d38: bl	#216892 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2d3c: mov	x27, x0
0xfffffff0086d2d40: ldr	x11, [sp, #152]
0xfffffff0086d2d44: ldr	x8, [x11, #864]
0xfffffff0086d2d48: ldp	x10, x9, [x0]
0xfffffff0086d2d4c: orr	x8, x8, x9
0xfffffff0086d2d50: and	x8, x8, #0xffffffffffffefff
0xfffffff0086d2d54: str	x8, [sp, #160]
0xfffffff0086d2d58: ldrsw	x9, [x11, #872]
0xfffffff0086d2d5c: ldrsw	x8, [x11, #876]
0xfffffff0086d2d60: stp	x8, x9, [sp, #128]
0xfffffff0086d2d64: ldrsw	x19, [x11, #888]
0xfffffff0086d2d68: ldr	w28, [x11, #892]
0xfffffff0086d2d6c: ldr	x8, [sp, #176]
0xfffffff0086d2d70: stp	x10, x8, [sp]
0xfffffff0086d2d74: adrp	x2, #-20725760
0xfffffff0086d2d78: add	x2, x2, #3204                   ; =3204
0xfffffff0086d2d7c: sub	x0, x29, #160                   ; =160
0xfffffff0086d2d80: mov	w1, #64
0xfffffff0086d2d84: bl	#-62008 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2d88: mov	x9, #0
0xfffffff0086d2d8c: str	x23, [sp, #104]
0xfffffff0086d2d90: add	x23, x23, #2984                 ; =2984
0xfffffff0086d2d94: mov	x10, #0
0xfffffff0086d2d98: mov	w8, #1
0xfffffff0086d2d9c: add	x26, x9, x9, lsl #2
0xfffffff0086d2da0: str	x9, [sp, #120]
0xfffffff0086d2da4: mov	x22, #0
0xfffffff0086d2da8: str	w8, [sp, #144]
0xfffffff0086d2dac: ldp	x8, x11, [sp, #128]
0xfffffff0086d2db0: cmp	x9, x11
0xfffffff0086d2db4: ccmp	x10, x8, #0, lt
0xfffffff0086d2db8: cset	w21, lt
0xfffffff0086d2dbc: str	x10, [sp, #112]
0xfffffff0086d2dc0: add	x20, x10, x10, lsl #2
0xfffffff0086d2dc4: cmp	x22, x19
0xfffffff0086d2dc8: csel	w8, wzr, w21, ge
0xfffffff0086d2dcc: add	x9, x23, x26, lsl #5
0xfffffff0086d2dd0: add	x10, x9, x20, lsl #4
0xfffffff0086d2dd4: add	x24, x10, x22, lsl #3
0xfffffff0086d2dd8: ldr	x1, [x24]
0xfffffff0086d2ddc: tbz	w8, #0, #44 ; -> 0xfffffff0086d2e08 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x6f4
0xfffffff0086d2de0: cbz	x1, #68 ; -> 0xfffffff0086d2e24 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x710
0xfffffff0086d2de4: mov	x0, x1
0xfffffff0086d2de8: bl	#-39936 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2dec: ldr	x1, [x24]
0xfffffff0086d2df0: cmp	w0, w28
0xfffffff0086d2df4: b.ge	#44 ; -> 0xfffffff0086d2e20 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x70c
0xfffffff0086d2df8: ldur	x0, [x29, #-168]
0xfffffff0086d2dfc: bl	#51344 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2e00: str	xzr, [x24]
0xfffffff0086d2e04: b	#32 ; -> 0xfffffff0086d2e24 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x710
0xfffffff0086d2e08: cbz	x1, #76 ; -> 0xfffffff0086d2e54 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x740
0xfffffff0086d2e0c: ldur	x0, [x29, #-168]
0xfffffff0086d2e10: bl	#51324 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2e14: mov	x25, x0
0xfffffff0086d2e18: str	xzr, [x24]
0xfffffff0086d2e1c: b	#56 ; -> 0xfffffff0086d2e54 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x740
0xfffffff0086d2e20: cbnz	x1, #52 ; -> 0xfffffff0086d2e54 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x740
0xfffffff0086d2e24: ldr	x6, [x27, #16]
0xfffffff0086d2e28: str	x24, [sp, #8]
0xfffffff0086d2e2c: str	wzr, [sp]
0xfffffff0086d2e30: sub	x3, x29, #160                   ; =160
0xfffffff0086d2e34: ldur	x0, [x29, #-168]
0xfffffff0086d2e38: ldp	x1, x2, [sp, #168]
0xfffffff0086d2e3c: mov	x4, x28
0xfffffff0086d2e40: ldr	x5, [sp, #160]
0xfffffff0086d2e44: mov	x7, #0
0xfffffff0086d2e48: bl	#46940 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2e4c: mov	w25, #0
0xfffffff0086d2e50: cbnz	w0, #484 ; -> 0xfffffff0086d3034 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x920
0xfffffff0086d2e54: add	x22, x22, #1                    ; =1
0xfffffff0086d2e58: cmp	x22, #10                        ; =10
0xfffffff0086d2e5c: b.ne	#-152 ; -> 0xfffffff0086d2dc4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x6b0
0xfffffff0086d2e60: mov	w8, #0
0xfffffff0086d2e64: mov	w10, #1
0xfffffff0086d2e68: ldr	x9, [sp, #120]
0xfffffff0086d2e6c: ldr	w11, [sp, #144]
0xfffffff0086d2e70: tbnz	w11, #0, #-204 ; -> 0xfffffff0086d2da4 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x690
0xfffffff0086d2e74: add	x9, x9, #1                      ; =1
0xfffffff0086d2e78: cmp	x9, #16                         ; =16
0xfffffff0086d2e7c: b.ne	#-232 ; -> 0xfffffff0086d2d94 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x680
0xfffffff0086d2e80: mov	w0, #20
0xfffffff0086d2e84: bl	#216560 ; -> 0xfffffff008707c74 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x85c
0xfffffff0086d2e88: mov	x27, x0
0xfffffff0086d2e8c: ldr	x11, [sp, #152]
0xfffffff0086d2e90: ldr	x8, [x11, #912]
0xfffffff0086d2e94: ldp	x10, x9, [x0]
0xfffffff0086d2e98: orr	x8, x8, x9
0xfffffff0086d2e9c: and	x8, x8, #0xffffffffffffefff
0xfffffff0086d2ea0: str	x8, [sp, #160]
0xfffffff0086d2ea4: ldrsw	x9, [x11, #920]
0xfffffff0086d2ea8: ldrsw	x8, [x11, #924]
0xfffffff0086d2eac: stp	x8, x9, [sp, #136]
0xfffffff0086d2eb0: ldrsw	x28, [x11, #936]
0xfffffff0086d2eb4: ldr	w23, [x11, #940]
0xfffffff0086d2eb8: ldr	x8, [sp, #176]
0xfffffff0086d2ebc: stp	x10, x8, [sp]
0xfffffff0086d2ec0: adrp	x2, #-20725760
0xfffffff0086d2ec4: add	x2, x2, #3204                   ; =3204
0xfffffff0086d2ec8: sub	x0, x29, #160                   ; =160
0xfffffff0086d2ecc: mov	w1, #64
0xfffffff0086d2ed0: bl	#-62340 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0086d2ed4: mov	x10, #0
0xfffffff0086d2ed8: mov	w8, #5544
0xfffffff0086d2edc: ldr	x9, [sp, #104]
0xfffffff0086d2ee0: add	x19, x9, x8
0xfffffff0086d2ee4: mov	x24, x25
0xfffffff0086d2ee8: mov	x9, #0
0xfffffff0086d2eec: mov	w8, #1
0xfffffff0086d2ef0: add	x26, x10, x10, lsl #2
0xfffffff0086d2ef4: str	x10, [sp, #128]
0xfffffff0086d2ef8: mov	x22, #0
0xfffffff0086d2efc: str	w8, [sp, #152]
0xfffffff0086d2f00: ldp	x8, x11, [sp, #136]
0xfffffff0086d2f04: cmp	x10, x11
0xfffffff0086d2f08: ccmp	x9, x8, #0, lt
0xfffffff0086d2f0c: cset	w21, lt
0xfffffff0086d2f10: str	x9, [sp, #120]
0xfffffff0086d2f14: add	x20, x9, x9, lsl #2
0xfffffff0086d2f18: cmp	x22, x28
0xfffffff0086d2f1c: csel	w8, wzr, w21, ge
0xfffffff0086d2f20: add	x9, x19, x26, lsl #5
0xfffffff0086d2f24: add	x10, x9, x20, lsl #4
0xfffffff0086d2f28: add	x25, x10, x22, lsl #3
0xfffffff0086d2f2c: ldr	x1, [x25]
0xfffffff0086d2f30: tbz	w8, #0, #44 ; -> 0xfffffff0086d2f5c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x848
0xfffffff0086d2f34: cbz	x1, #68 ; -> 0xfffffff0086d2f78 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x864
0xfffffff0086d2f38: mov	x0, x1
0xfffffff0086d2f3c: bl	#-40276 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d2f40: ldr	x1, [x25]
0xfffffff0086d2f44: cmp	w0, w23
0xfffffff0086d2f48: b.ge	#44 ; -> 0xfffffff0086d2f74 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x860
0xfffffff0086d2f4c: ldur	x0, [x29, #-168]
0xfffffff0086d2f50: bl	#51004 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2f54: str	xzr, [x25]
0xfffffff0086d2f58: b	#32 ; -> 0xfffffff0086d2f78 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x864
0xfffffff0086d2f5c: cbz	x1, #76 ; -> 0xfffffff0086d2fa8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x894
0xfffffff0086d2f60: ldur	x0, [x29, #-168]
0xfffffff0086d2f64: bl	#50984 ; -> 0xfffffff0086df68c __ZN14AVE_SurfaceMgr14DestroySurfaceEP11AVE_Surface
0xfffffff0086d2f68: mov	x24, x0
0xfffffff0086d2f6c: str	xzr, [x25]
0xfffffff0086d2f70: b	#56 ; -> 0xfffffff0086d2fa8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x894
0xfffffff0086d2f74: cbnz	x1, #52 ; -> 0xfffffff0086d2fa8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x894
0xfffffff0086d2f78: ldr	x6, [x27, #16]
0xfffffff0086d2f7c: str	x25, [sp, #8]
0xfffffff0086d2f80: str	wzr, [sp]
0xfffffff0086d2f84: sub	x3, x29, #160                   ; =160
0xfffffff0086d2f88: ldur	x0, [x29, #-168]
0xfffffff0086d2f8c: ldp	x1, x2, [sp, #168]
0xfffffff0086d2f90: mov	x4, x23
0xfffffff0086d2f94: ldr	x5, [sp, #160]
0xfffffff0086d2f98: mov	x7, #0
0xfffffff0086d2f9c: bl	#46600 ; -> 0xfffffff0086de5a4 __ZN14AVE_SurfaceMgr13CreateSurfaceEP4taskyPKciyyyjPP11AVE_Surface
0xfffffff0086d2fa0: mov	w24, #0
0xfffffff0086d2fa4: cbnz	w0, #1080 ; -> 0xfffffff0086d33dc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xcc8
0xfffffff0086d2fa8: add	x22, x22, #1                    ; =1
0xfffffff0086d2fac: cmp	x22, #10                        ; =10
0xfffffff0086d2fb0: b.ne	#-152 ; -> 0xfffffff0086d2f18 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x804
0xfffffff0086d2fb4: mov	w8, #0
0xfffffff0086d2fb8: mov	w9, #1
0xfffffff0086d2fbc: ldr	x10, [sp, #128]
0xfffffff0086d2fc0: ldr	w11, [sp, #152]
0xfffffff0086d2fc4: tbnz	w11, #0, #-204 ; -> 0xfffffff0086d2ef8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x7e4
0xfffffff0086d2fc8: add	x10, x10, #1                    ; =1
0xfffffff0086d2fcc: cmp	x10, #16                        ; =16
0xfffffff0086d2fd0: b.ne	#-232 ; -> 0xfffffff0086d2ee8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x7d4
0xfffffff0086d2fd4: ldr	x23, [sp, #104]
0xfffffff0086d2fd8: cbnz	w24, #-1804 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d2fdc: b	#-1796 ; -> 0xfffffff0086d28d8 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1c4
0xfffffff0086d2fe0: mov	x24, x0
0xfffffff0086d2fe4: mov	w0, #76
0xfffffff0086d2fe8: mov	w1, #4
0xfffffff0086d2fec: bl	#-247664 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d2ff0: cbz	w0, #-1828 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d2ff4: mov	w0, #76
0xfffffff0086d2ff8: bl	#-247604 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d2ffc: mov	x22, x0
0xfffffff0086d3000: bl	#236620 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d3004: mov	x21, x0
0xfffffff0086d3008: mov	w0, #4
0xfffffff0086d300c: bl	#-247568 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d3010: mov	x8, x24
0xfffffff0086d3014: cbz	w22, #536 ; -> 0xfffffff0086d322c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xb18
0xfffffff0086d3018: stp	x19, x8, [sp, #64]
0xfffffff0086d301c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3020: stp	x8, x26, [sp, #48]
0xfffffff0086d3024: adrp	x8, #-20951040
0xfffffff0086d3028: add	x8, x8, #2322                   ; =2322
0xfffffff0086d302c: mov	w9, #693
0xfffffff0086d3030: b	#468 ; -> 0xfffffff0086d3204 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xaf0
0xfffffff0086d3034: mov	x24, x0
0xfffffff0086d3038: mov	w0, #76
0xfffffff0086d303c: mov	w1, #4
0xfffffff0086d3040: bl	#-247748 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d3044: cbz	w0, #1148 ; -> 0xfffffff0086d34c0 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xdac
0xfffffff0086d3048: mov	w0, #76
0xfffffff0086d304c: bl	#-247688 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d3050: mov	x19, x0
0xfffffff0086d3054: bl	#236536 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d3058: mov	x21, x0
0xfffffff0086d305c: mov	w0, #4
0xfffffff0086d3060: bl	#-247652 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d3064: ldr	x23, [sp, #104]
0xfffffff0086d3068: mov	x8, x24
0xfffffff0086d306c: cbz	w19, #532 ; -> 0xfffffff0086d3280 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xb6c
0xfffffff0086d3070: stp	x22, x8, [sp, #80]
0xfffffff0086d3074: ldp	x8, x9, [sp, #112]
0xfffffff0086d3078: stp	x9, x8, [sp, #64]
0xfffffff0086d307c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3080: ldr	x9, [sp, #160]
0xfffffff0086d3084: stp	x8, x9, [sp, #48]
0xfffffff0086d3088: adrp	x8, #-20951040
0xfffffff0086d308c: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3090: mov	w9, #841
0xfffffff0086d3094: stp	x9, x8, [sp, #32]
0xfffffff0086d3098: adrp	x8, #-20729856
0xfffffff0086d309c: add	x8, x8, #3927                   ; =3927
0xfffffff0086d30a0: stp	x0, x8, [sp, #16]
0xfffffff0086d30a4: mov	w8, #76
0xfffffff0086d30a8: adrp	x0, #-20725760
0xfffffff0086d30ac: add	x0, x0, #55                     ; =55
0xfffffff0086d30b0: b	#368 ; -> 0xfffffff0086d3220 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xb0c
0xfffffff0086d30b4: mov	x24, x0
0xfffffff0086d30b8: mov	w0, #76
0xfffffff0086d30bc: mov	w1, #4
0xfffffff0086d30c0: bl	#-247876 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d30c4: cbz	w0, #-2040 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d30c8: mov	w0, #76
0xfffffff0086d30cc: bl	#-247816 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d30d0: mov	x22, x0
0xfffffff0086d30d4: bl	#236408 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d30d8: mov	x21, x0
0xfffffff0086d30dc: mov	w0, #4
0xfffffff0086d30e0: bl	#-247780 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d30e4: mov	x8, x24
0xfffffff0086d30e8: cbz	w22, #504 ; -> 0xfffffff0086d32e0 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xbcc
0xfffffff0086d30ec: stp	x19, x8, [sp, #64]
0xfffffff0086d30f0: sub	x8, x29, #160                   ; =160
0xfffffff0086d30f4: stp	x8, x26, [sp, #48]
0xfffffff0086d30f8: adrp	x8, #-20951040
0xfffffff0086d30fc: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3100: mov	w9, #728
0xfffffff0086d3104: b	#256 ; -> 0xfffffff0086d3204 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xaf0
0xfffffff0086d3108: mov	x24, x0
0xfffffff0086d310c: mov	w0, #76
0xfffffff0086d3110: mov	w1, #4
0xfffffff0086d3114: bl	#-247960 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d3118: cbz	w0, #-2124 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d311c: mov	w0, #76
0xfffffff0086d3120: bl	#-247900 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d3124: mov	x22, x0
0xfffffff0086d3128: bl	#236324 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d312c: mov	x21, x0
0xfffffff0086d3130: mov	w0, #4
0xfffffff0086d3134: bl	#-247864 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d3138: mov	x8, x24
0xfffffff0086d313c: cbz	w22, #504 ; -> 0xfffffff0086d3334 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xc20
0xfffffff0086d3140: stp	x19, x8, [sp, #64]
0xfffffff0086d3144: sub	x8, x29, #160                   ; =160
0xfffffff0086d3148: stp	x8, x26, [sp, #48]
0xfffffff0086d314c: adrp	x8, #-20951040
0xfffffff0086d3150: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3154: mov	w9, #763
0xfffffff0086d3158: b	#172 ; -> 0xfffffff0086d3204 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xaf0
0xfffffff0086d315c: mov	x8, x24
0xfffffff0086d3160: stp	x25, x8, [sp, #56]
0xfffffff0086d3164: sub	x8, x29, #160                   ; =160
0xfffffff0086d3168: str	x8, [sp, #48]
0xfffffff0086d316c: adrp	x8, #-20951040
0xfffffff0086d3170: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3174: mov	w9, #653
0xfffffff0086d3178: stp	x9, x8, [sp, #32]
0xfffffff0086d317c: adrp	x8, #-20729856
0xfffffff0086d3180: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3184: stp	x0, x8, [sp, #16]
0xfffffff0086d3188: mov	w8, #76
0xfffffff0086d318c: stp	x21, x8, [sp]
0xfffffff0086d3190: adrp	x0, #-21266432
0xfffffff0086d3194: add	x0, x0, #2064                   ; =2064
0xfffffff0086d3198: adrp	x1, #-9052160
0xfffffff0086d319c: ldr	x1, [x1, #1024]
0xfffffff0086d31a0: adrp	x3, #-20361216
0xfffffff0086d31a4: add	x3, x3, #2985                   ; =2985
0xfffffff0086d31a8: mov	w2, #0
0xfffffff0086d31ac: bl	#429660 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d31b0: b	#-2276 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d31b4: mov	x24, x0
0xfffffff0086d31b8: mov	w0, #76
0xfffffff0086d31bc: mov	w1, #4
0xfffffff0086d31c0: bl	#-248132 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d31c4: cbz	w0, #-2296 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d31c8: mov	w0, #76
0xfffffff0086d31cc: bl	#-248072 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d31d0: mov	x22, x0
0xfffffff0086d31d4: bl	#236152 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d31d8: mov	x21, x0
0xfffffff0086d31dc: mov	w0, #4
0xfffffff0086d31e0: bl	#-248036 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d31e4: mov	x8, x24
0xfffffff0086d31e8: cbz	w22, #416 ; -> 0xfffffff0086d3388 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xc74
0xfffffff0086d31ec: stp	x19, x8, [sp, #64]
0xfffffff0086d31f0: sub	x8, x29, #160                   ; =160
0xfffffff0086d31f4: stp	x8, x26, [sp, #48]
0xfffffff0086d31f8: adrp	x8, #-20951040
0xfffffff0086d31fc: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3200: mov	w9, #798
0xfffffff0086d3204: stp	x9, x8, [sp, #32]
0xfffffff0086d3208: adrp	x8, #-20729856
0xfffffff0086d320c: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3210: stp	x0, x8, [sp, #16]
0xfffffff0086d3214: mov	w8, #76
0xfffffff0086d3218: adrp	x0, #-20729856
0xfffffff0086d321c: add	x0, x0, #4082                   ; =4082
0xfffffff0086d3220: stp	x21, x8, [sp]
0xfffffff0086d3224: bl	#429764 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d3228: b	#-2396 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d322c: stp	x19, x8, [sp, #64]
0xfffffff0086d3230: sub	x8, x29, #160                   ; =160
0xfffffff0086d3234: stp	x8, x26, [sp, #48]
0xfffffff0086d3238: adrp	x8, #-20951040
0xfffffff0086d323c: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3240: mov	w9, #693
0xfffffff0086d3244: stp	x9, x8, [sp, #32]
0xfffffff0086d3248: adrp	x8, #-20729856
0xfffffff0086d324c: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3250: stp	x0, x8, [sp, #16]
0xfffffff0086d3254: mov	w8, #76
0xfffffff0086d3258: stp	x21, x8, [sp]
0xfffffff0086d325c: adrp	x0, #-21266432
0xfffffff0086d3260: add	x0, x0, #2064                   ; =2064
0xfffffff0086d3264: adrp	x1, #-9052160
0xfffffff0086d3268: ldr	x1, [x1, #1024]
0xfffffff0086d326c: adrp	x3, #-20361216
0xfffffff0086d3270: add	x3, x3, #3050                   ; =3050
0xfffffff0086d3274: mov	w2, #0
0xfffffff0086d3278: bl	#429456 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d327c: b	#-2480 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d3280: stp	x22, x8, [sp, #80]
0xfffffff0086d3284: ldp	x8, x9, [sp, #112]
0xfffffff0086d3288: stp	x9, x8, [sp, #64]
0xfffffff0086d328c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3290: ldr	x9, [sp, #160]
0xfffffff0086d3294: stp	x8, x9, [sp, #48]
0xfffffff0086d3298: adrp	x8, #-20951040
0xfffffff0086d329c: add	x8, x8, #2322                   ; =2322
0xfffffff0086d32a0: mov	w9, #841
0xfffffff0086d32a4: stp	x9, x8, [sp, #32]
0xfffffff0086d32a8: adrp	x8, #-20729856
0xfffffff0086d32ac: add	x8, x8, #3927                   ; =3927
0xfffffff0086d32b0: stp	x0, x8, [sp, #16]
0xfffffff0086d32b4: mov	w8, #76
0xfffffff0086d32b8: adrp	x3, #-20361216
0xfffffff0086d32bc: add	x3, x3, #3322                   ; =3322
0xfffffff0086d32c0: stp	x21, x8, [sp]
0xfffffff0086d32c4: adrp	x0, #-21266432
0xfffffff0086d32c8: add	x0, x0, #2064                   ; =2064
0xfffffff0086d32cc: adrp	x1, #-9052160
0xfffffff0086d32d0: ldr	x1, [x1, #1024]
0xfffffff0086d32d4: mov	w2, #0
0xfffffff0086d32d8: bl	#429360 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d32dc: b	#-2576 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d32e0: stp	x19, x8, [sp, #64]
0xfffffff0086d32e4: sub	x8, x29, #160                   ; =160
0xfffffff0086d32e8: stp	x8, x26, [sp, #48]
0xfffffff0086d32ec: adrp	x8, #-20951040
0xfffffff0086d32f0: add	x8, x8, #2322                   ; =2322
0xfffffff0086d32f4: mov	w9, #728
0xfffffff0086d32f8: stp	x9, x8, [sp, #32]
0xfffffff0086d32fc: adrp	x8, #-20729856
0xfffffff0086d3300: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3304: stp	x0, x8, [sp, #16]
0xfffffff0086d3308: mov	w8, #76
0xfffffff0086d330c: stp	x21, x8, [sp]
0xfffffff0086d3310: adrp	x0, #-21266432
0xfffffff0086d3314: add	x0, x0, #2064                   ; =2064
0xfffffff0086d3318: adrp	x1, #-9052160
0xfffffff0086d331c: ldr	x1, [x1, #1024]
0xfffffff0086d3320: adrp	x3, #-20361216
0xfffffff0086d3324: add	x3, x3, #3118                   ; =3118
0xfffffff0086d3328: mov	w2, #0
0xfffffff0086d332c: bl	#429276 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d3330: b	#-2660 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d3334: stp	x19, x8, [sp, #64]
0xfffffff0086d3338: sub	x8, x29, #160                   ; =160
0xfffffff0086d333c: stp	x8, x26, [sp, #48]
0xfffffff0086d3340: adrp	x8, #-20951040
0xfffffff0086d3344: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3348: mov	w9, #763
0xfffffff0086d334c: stp	x9, x8, [sp, #32]
0xfffffff0086d3350: adrp	x8, #-20729856
0xfffffff0086d3354: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3358: stp	x0, x8, [sp, #16]
0xfffffff0086d335c: mov	w8, #76
0xfffffff0086d3360: stp	x21, x8, [sp]
0xfffffff0086d3364: adrp	x0, #-21266432
0xfffffff0086d3368: add	x0, x0, #2064                   ; =2064
0xfffffff0086d336c: adrp	x1, #-9052160
0xfffffff0086d3370: ldr	x1, [x1, #1024]
0xfffffff0086d3374: adrp	x3, #-20361216
0xfffffff0086d3378: add	x3, x3, #3186                   ; =3186
0xfffffff0086d337c: mov	w2, #0
0xfffffff0086d3380: bl	#429192 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d3384: b	#-2744 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d3388: stp	x19, x8, [sp, #64]
0xfffffff0086d338c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3390: stp	x8, x26, [sp, #48]
0xfffffff0086d3394: adrp	x8, #-20951040
0xfffffff0086d3398: add	x8, x8, #2322                   ; =2322
0xfffffff0086d339c: mov	w9, #798
0xfffffff0086d33a0: stp	x9, x8, [sp, #32]
0xfffffff0086d33a4: adrp	x8, #-20729856
0xfffffff0086d33a8: add	x8, x8, #3927                   ; =3927
0xfffffff0086d33ac: stp	x0, x8, [sp, #16]
0xfffffff0086d33b0: mov	w8, #76
0xfffffff0086d33b4: stp	x21, x8, [sp]
0xfffffff0086d33b8: adrp	x0, #-21266432
0xfffffff0086d33bc: add	x0, x0, #2064                   ; =2064
0xfffffff0086d33c0: adrp	x1, #-9052160
0xfffffff0086d33c4: ldr	x1, [x1, #1024]
0xfffffff0086d33c8: adrp	x3, #-20361216
0xfffffff0086d33cc: add	x3, x3, #3254                   ; =3254
0xfffffff0086d33d0: mov	w2, #0
0xfffffff0086d33d4: bl	#429108 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d33d8: b	#-2828 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d33dc: mov	x25, x0
0xfffffff0086d33e0: mov	w0, #76
0xfffffff0086d33e4: mov	w1, #4
0xfffffff0086d33e8: bl	#-248684 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d33ec: cbz	w0, #208 ; -> 0xfffffff0086d34bc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xda8
0xfffffff0086d33f0: mov	w0, #76
0xfffffff0086d33f4: bl	#-248624 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d33f8: mov	x19, x0
0xfffffff0086d33fc: bl	#235600 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d3400: mov	x21, x0
0xfffffff0086d3404: mov	w0, #4
0xfffffff0086d3408: bl	#-248588 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d340c: cbz	w19, #80 ; -> 0xfffffff0086d345c __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xd48
0xfffffff0086d3410: stp	x22, x25, [sp, #80]
0xfffffff0086d3414: ldp	x8, x9, [sp, #120]
0xfffffff0086d3418: stp	x9, x8, [sp, #64]
0xfffffff0086d341c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3420: ldr	x9, [sp, #160]
0xfffffff0086d3424: stp	x8, x9, [sp, #48]
0xfffffff0086d3428: adrp	x8, #-20951040
0xfffffff0086d342c: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3430: mov	w9, #886
0xfffffff0086d3434: stp	x9, x8, [sp, #32]
0xfffffff0086d3438: adrp	x8, #-20729856
0xfffffff0086d343c: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3440: stp	x0, x8, [sp, #16]
0xfffffff0086d3444: mov	w8, #76
0xfffffff0086d3448: adrp	x0, #-20725760
0xfffffff0086d344c: add	x0, x0, #55                     ; =55
0xfffffff0086d3450: stp	x21, x8, [sp]
0xfffffff0086d3454: bl	#429204 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d3458: b	#100 ; -> 0xfffffff0086d34bc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0xda8
0xfffffff0086d345c: mov	x8, x25
0xfffffff0086d3460: stp	x22, x8, [sp, #80]
0xfffffff0086d3464: ldp	x8, x9, [sp, #120]
0xfffffff0086d3468: stp	x9, x8, [sp, #64]
0xfffffff0086d346c: sub	x8, x29, #160                   ; =160
0xfffffff0086d3470: ldr	x9, [sp, #160]
0xfffffff0086d3474: stp	x8, x9, [sp, #48]
0xfffffff0086d3478: adrp	x8, #-20951040
0xfffffff0086d347c: add	x8, x8, #2322                   ; =2322
0xfffffff0086d3480: mov	w9, #886
0xfffffff0086d3484: stp	x9, x8, [sp, #32]
0xfffffff0086d3488: adrp	x8, #-20729856
0xfffffff0086d348c: add	x8, x8, #3927                   ; =3927
0xfffffff0086d3490: stp	x0, x8, [sp, #16]
0xfffffff0086d3494: mov	w8, #76
0xfffffff0086d3498: adrp	x3, #-20361216
0xfffffff0086d349c: add	x3, x3, #3396                   ; =3396
0xfffffff0086d34a0: stp	x21, x8, [sp]
0xfffffff0086d34a4: adrp	x0, #-21266432
0xfffffff0086d34a8: add	x0, x0, #2064                   ; =2064
0xfffffff0086d34ac: adrp	x1, #-9052160
0xfffffff0086d34b0: ldr	x1, [x1, #1024]
0xfffffff0086d34b4: mov	w2, #0
0xfffffff0086d34b8: bl	#428880 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d34bc: mov	x24, x25
0xfffffff0086d34c0: ldr	x23, [sp, #104]
0xfffffff0086d34c4: b	#-3064 ; -> 0xfffffff0086d28cc __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet+0x1b8
0xfffffff0086d34c8: bl	#428832 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
