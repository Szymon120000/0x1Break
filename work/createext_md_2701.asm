0xfffffff0086ea790: hint	#34
0xfffffff0086ea794: pacibsp
0xfffffff0086ea798: sub	sp, sp, #192                    ; =192
0xfffffff0086ea79c: stp	x26, x25, [sp, #112]
0xfffffff0086ea7a0: stp	x24, x23, [sp, #128]
0xfffffff0086ea7a4: stp	x22, x21, [sp, #144]
0xfffffff0086ea7a8: stp	x20, x19, [sp, #160]
0xfffffff0086ea7ac: stp	x29, x30, [sp, #176]
0xfffffff0086ea7b0: add	x29, sp, #176                   ; =176
0xfffffff0086ea7b4: mov	x20, x1
0xfffffff0086ea7b8: mov	x19, x0
0xfffffff0086ea7bc: add	x23, x0, #25, lsl #12           ; =102400
0xfffffff0086ea7c0: mov	w0, #96
0xfffffff0086ea7c4: mov	w1, #7
0xfffffff0086ea7c8: bl	#-343884 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea7cc: cbz	w0, #160 ; -> 0xfffffff0086ea86c __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0xdc
0xfffffff0086ea7d0: mov	w0, #96
0xfffffff0086ea7d4: bl	#-343824 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea7d8: mov	x22, x0
0xfffffff0086ea7dc: bl	#140400 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea7e0: mov	x21, x0
0xfffffff0086ea7e4: mov	w0, #7
0xfffffff0086ea7e8: bl	#-343788 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea7ec: ldr	x8, [x19, #8]
0xfffffff0086ea7f0: cbz	w22, #56 ; -> 0xfffffff0086ea828 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x98
0xfffffff0086ea7f4: stp	x8, x20, [sp, #48]
0xfffffff0086ea7f8: adrp	x8, #-20811776
0xfffffff0086ea7fc: add	x8, x8, #2621                   ; =2621
0xfffffff0086ea800: stp	x8, x19, [sp, #32]
0xfffffff0086ea804: adrp	x8, #-20807680
0xfffffff0086ea808: add	x8, x8, #863                    ; =863
0xfffffff0086ea80c: stp	x0, x8, [sp, #16]
0xfffffff0086ea810: mov	w8, #96
0xfffffff0086ea814: adrp	x0, #-21049344
0xfffffff0086ea818: add	x0, x0, #3491                   ; =3491
0xfffffff0086ea81c: stp	x21, x8, [sp]
0xfffffff0086ea820: bl	#334024 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086ea824: b	#72 ; -> 0xfffffff0086ea86c __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0xdc
0xfffffff0086ea828: stp	x8, x20, [sp, #48]
0xfffffff0086ea82c: adrp	x8, #-20811776
0xfffffff0086ea830: add	x8, x8, #2621                   ; =2621
0xfffffff0086ea834: stp	x8, x19, [sp, #32]
0xfffffff0086ea838: adrp	x8, #-20807680
0xfffffff0086ea83c: add	x8, x8, #863                    ; =863
0xfffffff0086ea840: stp	x0, x8, [sp, #16]
0xfffffff0086ea844: mov	w8, #96
0xfffffff0086ea848: stp	x21, x8, [sp]
0xfffffff0086ea84c: adrp	x0, #-21360640
0xfffffff0086ea850: add	x0, x0, #2064                   ; =2064
0xfffffff0086ea854: adrp	x1, #-9146368
0xfffffff0086ea858: ldr	x1, [x1, #1024]
0xfffffff0086ea85c: adrp	x3, #-20434944
0xfffffff0086ea860: add	x3, x3, #1178                   ; =1178
0xfffffff0086ea864: mov	w2, #0
0xfffffff0086ea868: bl	#333728 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086ea86c: ldr	x8, [x19, #32]
0xfffffff0086ea870: ldr	x25, [x8, #6976]
0xfffffff0086ea874: ldr	x0, [x23, #1424]
0xfffffff0086ea878: ldr	x1, [x23, #1408]
0xfffffff0086ea87c: mov	w22, #38296
0xfffffff0086ea880: movk	w22, #1, lsl #16
0xfffffff0086ea884: ldr	x4, [x19, #8]
0xfffffff0086ea888: mov	w24, #40360
0xfffffff0086ea88c: movk	w24, #1, lsl #16
0xfffffff0086ea890: add	x3, x19, x22
0xfffffff0086ea894: add	x5, x19, x24
0xfffffff0086ea898: mov	x2, x20
0xfffffff0086ea89c: bl	#-101692 ; -> 0xfffffff0086d1b60 __Z28AVE_CreateExternalInSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceIDInSetP21_S_AVE_SurfaceInfoSetyP17_S_AVE_SurfaceSet
0xfffffff0086ea8a0: cbz	w0, #136 ; -> 0xfffffff0086ea928 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x198
0xfffffff0086ea8a4: mov	x21, x0
0xfffffff0086ea8a8: mov	w0, #96
0xfffffff0086ea8ac: mov	w1, #4
0xfffffff0086ea8b0: bl	#-344116 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea8b4: cbz	w0, #536 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086ea8b8: mov	w0, #96
0xfffffff0086ea8bc: bl	#-344056 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea8c0: mov	x23, x0
0xfffffff0086ea8c4: bl	#140168 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea8c8: mov	x22, x0
0xfffffff0086ea8cc: mov	w0, #4
0xfffffff0086ea8d0: bl	#-344020 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea8d4: ldr	x8, [x19, #8]
0xfffffff0086ea8d8: ldr	x9, [x19, #32]
0xfffffff0086ea8dc: ldr	x10, [x9, #96]
0xfffffff0086ea8e0: cbz	w23, #236 ; -> 0xfffffff0086ea9cc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x23c
0xfffffff0086ea8e4: stp	x20, x21, [sp, #88]
0xfffffff0086ea8e8: stp	x9, x10, [sp, #72]
0xfffffff0086ea8ec: adrp	x10, #-21045248
0xfffffff0086ea8f0: add	x10, x10, #2322                 ; =2322
0xfffffff0086ea8f4: stp	x19, x8, [sp, #56]
0xfffffff0086ea8f8: mov	w8, #2051
0xfffffff0086ea8fc: adrp	x9, #-20811776
0xfffffff0086ea900: add	x9, x9, #2621                   ; =2621
0xfffffff0086ea904: stp	x8, x10, [sp, #40]
0xfffffff0086ea908: adrp	x8, #-20807680
0xfffffff0086ea90c: add	x8, x8, #863                    ; =863
0xfffffff0086ea910: stp	x8, x9, [sp, #24]
0xfffffff0086ea914: str	x0, [sp, #16]
0xfffffff0086ea918: mov	w8, #96
0xfffffff0086ea91c: adrp	x0, #-20811776
0xfffffff0086ea920: add	x0, x0, #2644                   ; =2644
0xfffffff0086ea924: b	#416 ; -> 0xfffffff0086eaac4 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x334
0xfffffff0086ea928: ubfx	x3, x25, #11, #1
0xfffffff0086ea92c: ldr	x0, [x23, #1424]
0xfffffff0086ea930: ldr	x1, [x23, #1408]
0xfffffff0086ea934: ldr	x4, [x19, #8]
0xfffffff0086ea938: add	x2, x19, x22
0xfffffff0086ea93c: add	x5, x19, x24
0xfffffff0086ea940: bl	#-98860 ; -> 0xfffffff0086d2714 __Z29AVE_CreateExternalOutSurfacesP14AVE_SurfaceMgrP4taskP21_S_AVE_SurfaceInfoSetyyP17_S_AVE_SurfaceSet
0xfffffff0086ea944: cbz	w0, #236 ; -> 0xfffffff0086eaa30 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x2a0
0xfffffff0086ea948: mov	x21, x0
0xfffffff0086ea94c: mov	w0, #96
0xfffffff0086ea950: mov	w1, #4
0xfffffff0086ea954: bl	#-344280 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086ea958: cbz	w0, #372 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086ea95c: mov	w0, #96
0xfffffff0086ea960: bl	#-344220 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086ea964: mov	x23, x0
0xfffffff0086ea968: bl	#140004 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086ea96c: mov	x22, x0
0xfffffff0086ea970: mov	w0, #4
0xfffffff0086ea974: bl	#-344184 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086ea978: ldr	x8, [x19, #8]
0xfffffff0086ea97c: ldr	x9, [x19, #32]
0xfffffff0086ea980: ldr	x10, [x9, #96]
0xfffffff0086ea984: mov	x11, x21
0xfffffff0086ea988: cbz	w23, #540 ; -> 0xfffffff0086eaba4 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x414
0xfffffff0086ea98c: stp	x10, x11, [sp, #80]
0xfffffff0086ea990: adrp	x10, #-21045248
0xfffffff0086ea994: add	x10, x10, #2322                 ; =2322
0xfffffff0086ea998: stp	x8, x9, [sp, #64]
0xfffffff0086ea99c: stp	x10, x19, [sp, #48]
0xfffffff0086ea9a0: mov	w8, #2059
0xfffffff0086ea9a4: adrp	x9, #-20811776
0xfffffff0086ea9a8: add	x9, x9, #2621                   ; =2621
0xfffffff0086ea9ac: stp	x9, x8, [sp, #32]
0xfffffff0086ea9b0: adrp	x8, #-20807680
0xfffffff0086ea9b4: add	x8, x8, #863                    ; =863
0xfffffff0086ea9b8: stp	x0, x8, [sp, #16]
0xfffffff0086ea9bc: mov	w8, #96
0xfffffff0086ea9c0: adrp	x0, #-20811776
0xfffffff0086ea9c4: add	x0, x0, #2736                   ; =2736
0xfffffff0086ea9c8: b	#252 ; -> 0xfffffff0086eaac4 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x334
0xfffffff0086ea9cc: mov	x11, x21
0xfffffff0086ea9d0: stp	x20, x11, [sp, #88]
0xfffffff0086ea9d4: stp	x9, x10, [sp, #72]
0xfffffff0086ea9d8: stp	x19, x8, [sp, #56]
0xfffffff0086ea9dc: adrp	x8, #-21045248
0xfffffff0086ea9e0: add	x10, x8, #2322                  ; =2322
0xfffffff0086ea9e4: mov	w8, #2051
0xfffffff0086ea9e8: adrp	x9, #-20811776
0xfffffff0086ea9ec: add	x9, x9, #2621                   ; =2621
0xfffffff0086ea9f0: stp	x8, x10, [sp, #40]
0xfffffff0086ea9f4: adrp	x8, #-20807680
0xfffffff0086ea9f8: add	x8, x8, #863                    ; =863
0xfffffff0086ea9fc: stp	x8, x9, [sp, #24]
0xfffffff0086eaa00: mov	w8, #96
0xfffffff0086eaa04: adrp	x3, #-20434944
0xfffffff0086eaa08: add	x3, x3, #1218                   ; =1218
0xfffffff0086eaa0c: stp	x8, x0, [sp, #8]
0xfffffff0086eaa10: str	x22, [sp]
0xfffffff0086eaa14: adrp	x0, #-21360640
0xfffffff0086eaa18: add	x0, x0, #2064                   ; =2064
0xfffffff0086eaa1c: adrp	x1, #-9146368
0xfffffff0086eaa20: ldr	x1, [x1, #1024]
0xfffffff0086eaa24: mov	w2, #0
0xfffffff0086eaa28: bl	#333280 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086eaa2c: b	#160 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086eaa30: ldr	x2, [x19, #8]
0xfffffff0086eaa34: add	x0, x19, x24
0xfffffff0086eaa38: add	x1, x19, x22
0xfffffff0086eaa3c: bl	#-100820 ; -> 0xfffffff0086d2068 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety
0xfffffff0086eaa40: mov	x21, x0
0xfffffff0086eaa44: cbz	w0, #136 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086eaa48: mov	w0, #96
0xfffffff0086eaa4c: mov	w1, #4
0xfffffff0086eaa50: bl	#-344532 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086eaa54: cbz	w0, #120 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086eaa58: mov	w0, #96
0xfffffff0086eaa5c: bl	#-344472 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086eaa60: mov	x23, x0
0xfffffff0086eaa64: bl	#139752 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086eaa68: mov	x22, x0
0xfffffff0086eaa6c: mov	w0, #4
0xfffffff0086eaa70: bl	#-344436 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086eaa74: ldr	x8, [x19, #8]
0xfffffff0086eaa78: ldr	x9, [x19, #32]
0xfffffff0086eaa7c: ldr	x10, [x9, #96]
0xfffffff0086eaa80: mov	x11, x21
0xfffffff0086eaa84: cbz	w23, #380 ; -> 0xfffffff0086eac00 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x470
0xfffffff0086eaa88: stp	x10, x11, [sp, #80]
0xfffffff0086eaa8c: adrp	x10, #-21045248
0xfffffff0086eaa90: add	x10, x10, #2322                 ; =2322
0xfffffff0086eaa94: stp	x8, x9, [sp, #64]
0xfffffff0086eaa98: stp	x10, x19, [sp, #48]
0xfffffff0086eaa9c: mov	w8, #2065
0xfffffff0086eaaa0: adrp	x9, #-20811776
0xfffffff0086eaaa4: add	x9, x9, #2621                   ; =2621
0xfffffff0086eaaa8: stp	x9, x8, [sp, #32]
0xfffffff0086eaaac: adrp	x8, #-20807680
0xfffffff0086eaab0: add	x8, x8, #863                    ; =863
0xfffffff0086eaab4: stp	x0, x8, [sp, #16]
0xfffffff0086eaab8: mov	w8, #96
0xfffffff0086eaabc: adrp	x0, #-20811776
0xfffffff0086eaac0: add	x0, x0, #2826                   ; =2826
0xfffffff0086eaac4: stp	x22, x8, [sp]
0xfffffff0086eaac8: bl	#333344 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086eaacc: mov	w0, #96
0xfffffff0086eaad0: mov	w1, #7
0xfffffff0086eaad4: bl	#-344664 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086eaad8: cbz	w0, #172 ; -> 0xfffffff0086eab84 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x3f4
0xfffffff0086eaadc: mov	w0, #96
0xfffffff0086eaae0: bl	#-344604 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086eaae4: mov	x23, x0
0xfffffff0086eaae8: bl	#139620 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086eaaec: mov	x22, x0
0xfffffff0086eaaf0: mov	w0, #7
0xfffffff0086eaaf4: bl	#-344568 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086eaaf8: ldr	x8, [x19, #8]
0xfffffff0086eaafc: mov	x9, x21
0xfffffff0086eab00: cbz	w23, #60 ; -> 0xfffffff0086eab3c __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x3ac
0xfffffff0086eab04: stp	x20, x9, [sp, #56]
0xfffffff0086eab08: stp	x19, x8, [sp, #40]
0xfffffff0086eab0c: adrp	x8, #-20811776
0xfffffff0086eab10: add	x9, x8, #2621                   ; =2621
0xfffffff0086eab14: adrp	x8, #-20807680
0xfffffff0086eab18: add	x8, x8, #863                    ; =863
0xfffffff0086eab1c: stp	x8, x9, [sp, #24]
0xfffffff0086eab20: str	x0, [sp, #16]
0xfffffff0086eab24: mov	w8, #96
0xfffffff0086eab28: adrp	x0, #-21020672
0xfffffff0086eab2c: add	x0, x0, #2437                   ; =2437
0xfffffff0086eab30: stp	x22, x8, [sp]
0xfffffff0086eab34: bl	#333236 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086eab38: b	#76 ; -> 0xfffffff0086eab84 __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x3f4
0xfffffff0086eab3c: stp	x20, x9, [sp, #56]
0xfffffff0086eab40: stp	x19, x8, [sp, #40]
0xfffffff0086eab44: adrp	x8, #-20811776
0xfffffff0086eab48: add	x9, x8, #2621                   ; =2621
0xfffffff0086eab4c: adrp	x8, #-20807680
0xfffffff0086eab50: add	x8, x8, #863                    ; =863
0xfffffff0086eab54: stp	x8, x9, [sp, #24]
0xfffffff0086eab58: mov	w8, #96
0xfffffff0086eab5c: stp	x8, x0, [sp, #8]
0xfffffff0086eab60: str	x22, [sp]
0xfffffff0086eab64: adrp	x0, #-21360640
0xfffffff0086eab68: add	x0, x0, #2064                   ; =2064
0xfffffff0086eab6c: adrp	x1, #-9146368
0xfffffff0086eab70: ldr	x1, [x1, #1024]
0xfffffff0086eab74: adrp	x3, #-20434944
0xfffffff0086eab78: add	x3, x3, #1476                   ; =1476
0xfffffff0086eab7c: mov	w2, #0
0xfffffff0086eab80: bl	#332936 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086eab84: mov	x0, x21
0xfffffff0086eab88: ldp	x29, x30, [sp, #176]
0xfffffff0086eab8c: ldp	x20, x19, [sp, #160]
0xfffffff0086eab90: ldp	x22, x21, [sp, #144]
0xfffffff0086eab94: ldp	x24, x23, [sp, #128]
0xfffffff0086eab98: ldp	x26, x25, [sp, #112]
0xfffffff0086eab9c: add	sp, sp, #192                    ; =192
0xfffffff0086eaba0: retab
0xfffffff0086eaba4: stp	x10, x11, [sp, #80]
0xfffffff0086eaba8: stp	x8, x9, [sp, #64]
0xfffffff0086eabac: adrp	x8, #-21045248
0xfffffff0086eabb0: add	x8, x8, #2322                   ; =2322
0xfffffff0086eabb4: stp	x8, x19, [sp, #48]
0xfffffff0086eabb8: mov	w8, #2059
0xfffffff0086eabbc: adrp	x9, #-20811776
0xfffffff0086eabc0: add	x9, x9, #2621                   ; =2621
0xfffffff0086eabc4: stp	x9, x8, [sp, #32]
0xfffffff0086eabc8: adrp	x8, #-20807680
0xfffffff0086eabcc: add	x8, x8, #863                    ; =863
0xfffffff0086eabd0: stp	x0, x8, [sp, #16]
0xfffffff0086eabd4: mov	w8, #96
0xfffffff0086eabd8: adrp	x3, #-20434944
0xfffffff0086eabdc: add	x3, x3, #1309                   ; =1309
0xfffffff0086eabe0: stp	x22, x8, [sp]
0xfffffff0086eabe4: adrp	x0, #-21360640
0xfffffff0086eabe8: add	x0, x0, #2064                   ; =2064
0xfffffff0086eabec: adrp	x1, #-9146368
0xfffffff0086eabf0: ldr	x1, [x1, #1024]
0xfffffff0086eabf4: mov	w2, #0
0xfffffff0086eabf8: bl	#332816 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086eabfc: b	#-304 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
0xfffffff0086eac00: stp	x10, x11, [sp, #80]
0xfffffff0086eac04: stp	x8, x9, [sp, #64]
0xfffffff0086eac08: adrp	x8, #-21045248
0xfffffff0086eac0c: add	x8, x8, #2322                   ; =2322
0xfffffff0086eac10: stp	x8, x19, [sp, #48]
0xfffffff0086eac14: mov	w8, #2065
0xfffffff0086eac18: adrp	x9, #-20811776
0xfffffff0086eac1c: add	x9, x9, #2621                   ; =2621
0xfffffff0086eac20: stp	x9, x8, [sp, #32]
0xfffffff0086eac24: adrp	x8, #-20807680
0xfffffff0086eac28: add	x8, x8, #863                    ; =863
0xfffffff0086eac2c: stp	x0, x8, [sp, #16]
0xfffffff0086eac30: mov	w8, #96
0xfffffff0086eac34: adrp	x3, #-20434944
0xfffffff0086eac38: add	x3, x3, #1398                   ; =1398
0xfffffff0086eac3c: stp	x22, x8, [sp]
0xfffffff0086eac40: adrp	x0, #-21360640
0xfffffff0086eac44: add	x0, x0, #2064                   ; =2064
0xfffffff0086eac48: adrp	x1, #-9146368
0xfffffff0086eac4c: ldr	x1, [x1, #1024]
0xfffffff0086eac50: mov	w2, #0
0xfffffff0086eac54: bl	#332724 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086eac58: b	#-396 ; -> 0xfffffff0086eaacc __ZN10AVE_MD_SVE22CreateExternalSurfacesEP21_S_AVE_SurfaceIDInSet+0x33c
