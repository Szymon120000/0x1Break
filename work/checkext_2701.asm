0xfffffff0086d2068: hint	#34
0xfffffff0086d206c: pacibsp
0xfffffff0086d2070: sub	sp, sp, #224                    ; =224
0xfffffff0086d2074: stp	x28, x27, [sp, #128]
0xfffffff0086d2078: stp	x26, x25, [sp, #144]
0xfffffff0086d207c: stp	x24, x23, [sp, #160]
0xfffffff0086d2080: stp	x22, x21, [sp, #176]
0xfffffff0086d2084: stp	x20, x19, [sp, #192]
0xfffffff0086d2088: stp	x29, x30, [sp, #208]
0xfffffff0086d208c: add	x29, sp, #208                   ; =208
0xfffffff0086d2090: stur	x2, [x29, #-96]
0xfffffff0086d2094: mov	x20, x1
0xfffffff0086d2098: mov	x9, #0
0xfffffff0086d209c: mov	w19, #0
0xfffffff0086d20a0: add	x21, x0, #16                    ; =16
0xfffffff0086d20a4: mov	w8, #1
0xfffffff0086d20a8: str	x19, [sp, #104]
0xfffffff0086d20ac: mov	x27, #0
0xfffffff0086d20b0: mov	w26, #0
0xfffffff0086d20b4: str	w8, [sp, #100]
0xfffffff0086d20b8: mov	w8, #1
0xfffffff0086d20bc: stur	x9, [x29, #-88]
0xfffffff0086d20c0: add	x19, x9, x9, lsl #4
0xfffffff0086d20c4: mov	x28, #0
0xfffffff0086d20c8: mov	w25, #0
0xfffffff0086d20cc: mov	x23, x8
0xfffffff0086d20d0: add	x24, x27, x27, lsl #4
0xfffffff0086d20d4: add	x8, x21, x19, lsl #4
0xfffffff0086d20d8: add	x9, x8, x24, lsl #3
0xfffffff0086d20dc: add	x22, x9, x28, lsl #3
0xfffffff0086d20e0: ldr	x0, [x22]
0xfffffff0086d20e4: cbz	x0, #48 ; -> 0xfffffff0086d2114 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0xac
0xfffffff0086d20e8: bl	#-37216 ; -> 0xfffffff0086c8f88 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x59c
0xfffffff0086d20ec: tbnz	w0, #2, #28 ; -> 0xfffffff0086d2108 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0xa0
0xfffffff0086d20f0: ldr	x0, [x22]
0xfffffff0086d20f4: bl	#-36620 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d20f8: ldr	w8, [x20, #268]
0xfffffff0086d20fc: cmp	w0, w8
0xfffffff0086d2100: b.lt	#196 ; -> 0xfffffff0086d21c4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x15c
0xfffffff0086d2104: add	w25, w25, #1                    ; =1
0xfffffff0086d2108: add	x28, x28, #1                    ; =1
0xfffffff0086d210c: cmp	x28, #17                        ; =17
0xfffffff0086d2110: b.ne	#-60 ; -> 0xfffffff0086d20d4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x6c
0xfffffff0086d2114: cbz	w25, #16 ; -> 0xfffffff0086d2124 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0xbc
0xfffffff0086d2118: ldr	w8, [x20, #264]
0xfffffff0086d211c: cmp	w25, w8
0xfffffff0086d2120: b.lt	#432 ; -> 0xfffffff0086d22d0 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x268
0xfffffff0086d2124: mov	w8, #0
0xfffffff0086d2128: cmp	w25, #0                         ; =0
0xfffffff0086d212c: cinc	w26, w26, ne
0xfffffff0086d2130: mov	w27, #1
0xfffffff0086d2134: tbnz	w23, #0, #-112 ; -> 0xfffffff0086d20c4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x5c
0xfffffff0086d2138: cbz	w26, #16 ; -> 0xfffffff0086d2148 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0xe0
0xfffffff0086d213c: ldr	w8, [x20, #260]
0xfffffff0086d2140: cmp	w26, w8
0xfffffff0086d2144: b.lt	#596 ; -> 0xfffffff0086d2398 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x330
0xfffffff0086d2148: mov	w8, #0
0xfffffff0086d214c: cmp	w26, #0                         ; =0
0xfffffff0086d2150: ldr	x19, [sp, #104]
0xfffffff0086d2154: cinc	w19, w19, ne
0xfffffff0086d2158: mov	w9, #1
0xfffffff0086d215c: ldr	w10, [sp, #100]
0xfffffff0086d2160: tbnz	w10, #0, #-184 ; -> 0xfffffff0086d20a8 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x40
0xfffffff0086d2164: cbz	w19, #556 ; -> 0xfffffff0086d2390 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x328
0xfffffff0086d2168: ldr	w8, [x20, #256]
0xfffffff0086d216c: cmp	w19, w8
0xfffffff0086d2170: b.ge	#544 ; -> 0xfffffff0086d2390 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x328
0xfffffff0086d2174: mov	w0, #76
0xfffffff0086d2178: mov	w1, #4
0xfffffff0086d217c: bl	#-243968 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d2180: cbz	w0, #300 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d2184: mov	w0, #76
0xfffffff0086d2188: bl	#-243908 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d218c: mov	x22, x0
0xfffffff0086d2190: bl	#240316 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d2194: mov	x21, x0
0xfffffff0086d2198: mov	w0, #4
0xfffffff0086d219c: bl	#-243872 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d21a0: ldr	w8, [x20, #256]
0xfffffff0086d21a4: cbz	w22, #700 ; -> 0xfffffff0086d2460 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x3f8
0xfffffff0086d21a8: stp	x19, x8, [sp, #56]
0xfffffff0086d21ac: ldur	x8, [x29, #-96]
0xfffffff0086d21b0: str	x8, [sp, #48]
0xfffffff0086d21b4: adrp	x8, #-20725760
0xfffffff0086d21b8: add	x8, x8, #3782                   ; =3782
0xfffffff0086d21bc: mov	w9, #466
0xfffffff0086d21c0: b	#348 ; -> 0xfffffff0086d231c __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x2b4
0xfffffff0086d21c4: mov	w0, #76
0xfffffff0086d21c8: mov	w1, #4
0xfffffff0086d21cc: bl	#-244048 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d21d0: cbz	w0, #220 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d21d4: mov	w0, #76
0xfffffff0086d21d8: bl	#-243988 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d21dc: mov	x23, x0
0xfffffff0086d21e0: bl	#240236 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d21e4: mov	x21, x0
0xfffffff0086d21e8: mov	w0, #4
0xfffffff0086d21ec: bl	#-243952 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d21f0: mov	x19, x0
0xfffffff0086d21f4: ldr	x0, [x22]
0xfffffff0086d21f8: bl	#-36880 ; -> 0xfffffff0086c91e8 __ZN11AVE_Surface8CopyDataEPS_iP10_S_AVE_Buf+0x7fc
0xfffffff0086d21fc: ldr	w8, [x20, #268]
0xfffffff0086d2200: cbz	w23, #80 ; -> 0xfffffff0086d2250 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x1e8
0xfffffff0086d2204: stp	x0, x8, [sp, #80]
0xfffffff0086d2208: stp	x27, x28, [sp, #64]
0xfffffff0086d220c: ldur	x8, [x29, #-88]
0xfffffff0086d2210: str	x8, [sp, #56]
0xfffffff0086d2214: ldur	x10, [x29, #-96]
0xfffffff0086d2218: adrp	x8, #-20725760
0xfffffff0086d221c: add	x8, x8, #3447                   ; =3447
0xfffffff0086d2220: mov	w9, #446
0xfffffff0086d2224: stp	x8, x10, [sp, #40]
0xfffffff0086d2228: adrp	x8, #-20725760
0xfffffff0086d222c: add	x8, x8, #3419                   ; =3419
0xfffffff0086d2230: stp	x8, x9, [sp, #24]
0xfffffff0086d2234: str	x19, [sp, #16]
0xfffffff0086d2238: mov	w8, #76
0xfffffff0086d223c: adrp	x0, #-20725760
0xfffffff0086d2240: add	x0, x0, #3348                   ; =3348
0xfffffff0086d2244: stp	x21, x8, [sp]
0xfffffff0086d2248: bl	#433824 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d224c: b	#96 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d2250: stp	x0, x8, [sp, #80]
0xfffffff0086d2254: stp	x27, x28, [sp, #64]
0xfffffff0086d2258: ldur	x8, [x29, #-88]
0xfffffff0086d225c: str	x8, [sp, #56]
0xfffffff0086d2260: ldur	x10, [x29, #-96]
0xfffffff0086d2264: adrp	x8, #-20725760
0xfffffff0086d2268: add	x8, x8, #3447                   ; =3447
0xfffffff0086d226c: mov	w9, #446
0xfffffff0086d2270: stp	x8, x10, [sp, #40]
0xfffffff0086d2274: adrp	x8, #-20725760
0xfffffff0086d2278: add	x8, x8, #3419                   ; =3419
0xfffffff0086d227c: stp	x8, x9, [sp, #24]
0xfffffff0086d2280: mov	w8, #76
0xfffffff0086d2284: adrp	x3, #-20357120
0xfffffff0086d2288: add	x3, x3, #2627                   ; =2627
0xfffffff0086d228c: stp	x8, x19, [sp, #8]
0xfffffff0086d2290: str	x21, [sp]
0xfffffff0086d2294: adrp	x0, #-21262336
0xfffffff0086d2298: add	x0, x0, #2064                   ; =2064
0xfffffff0086d229c: adrp	x1, #-9048064
0xfffffff0086d22a0: ldr	x1, [x1, #1024]
0xfffffff0086d22a4: mov	w2, #0
0xfffffff0086d22a8: bl	#433504 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d22ac: mov	w0, #-1019
0xfffffff0086d22b0: ldp	x29, x30, [sp, #208]
0xfffffff0086d22b4: ldp	x20, x19, [sp, #192]
0xfffffff0086d22b8: ldp	x22, x21, [sp, #176]
0xfffffff0086d22bc: ldp	x24, x23, [sp, #160]
0xfffffff0086d22c0: ldp	x26, x25, [sp, #144]
0xfffffff0086d22c4: ldp	x28, x27, [sp, #128]
0xfffffff0086d22c8: add	sp, sp, #224                    ; =224
0xfffffff0086d22cc: retab
0xfffffff0086d22d0: mov	w0, #76
0xfffffff0086d22d4: mov	w1, #4
0xfffffff0086d22d8: bl	#-244316 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d22dc: cbz	w0, #-48 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d22e0: mov	w0, #76
0xfffffff0086d22e4: bl	#-244256 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d22e8: mov	x22, x0
0xfffffff0086d22ec: bl	#239968 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d22f0: mov	x21, x0
0xfffffff0086d22f4: mov	w0, #4
0xfffffff0086d22f8: bl	#-244220 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d22fc: ldr	w8, [x20, #264]
0xfffffff0086d2300: cbz	w22, #60 ; -> 0xfffffff0086d233c __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x2d4
0xfffffff0086d2304: stp	x25, x8, [sp, #56]
0xfffffff0086d2308: ldur	x8, [x29, #-96]
0xfffffff0086d230c: str	x8, [sp, #48]
0xfffffff0086d2310: adrp	x8, #-20725760
0xfffffff0086d2314: add	x8, x8, #3584                   ; =3584
0xfffffff0086d2318: mov	w9, #452
0xfffffff0086d231c: stp	x9, x8, [sp, #32]
0xfffffff0086d2320: adrp	x8, #-20725760
0xfffffff0086d2324: add	x8, x8, #3419                   ; =3419
0xfffffff0086d2328: stp	x0, x8, [sp, #16]
0xfffffff0086d232c: mov	w8, #76
0xfffffff0086d2330: adrp	x0, #-20725760
0xfffffff0086d2334: add	x0, x0, #3523                   ; =3523
0xfffffff0086d2338: b	#-244 ; -> 0xfffffff0086d2244 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x1dc
0xfffffff0086d233c: stp	x25, x8, [sp, #56]
0xfffffff0086d2340: ldur	x10, [x29, #-96]
0xfffffff0086d2344: adrp	x8, #-20725760
0xfffffff0086d2348: add	x8, x8, #3584                   ; =3584
0xfffffff0086d234c: mov	w9, #452
0xfffffff0086d2350: stp	x8, x10, [sp, #40]
0xfffffff0086d2354: adrp	x8, #-20725760
0xfffffff0086d2358: add	x8, x8, #3419                   ; =3419
0xfffffff0086d235c: stp	x8, x9, [sp, #24]
0xfffffff0086d2360: mov	w8, #76
0xfffffff0086d2364: stp	x8, x0, [sp, #8]
0xfffffff0086d2368: str	x21, [sp]
0xfffffff0086d236c: adrp	x0, #-21262336
0xfffffff0086d2370: add	x0, x0, #2064                   ; =2064
0xfffffff0086d2374: adrp	x1, #-9048064
0xfffffff0086d2378: ldr	x1, [x1, #1024]
0xfffffff0086d237c: adrp	x3, #-20357120
0xfffffff0086d2380: add	x3, x3, #2697                   ; =2697
0xfffffff0086d2384: mov	w2, #0
0xfffffff0086d2388: bl	#433280 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d238c: b	#-224 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d2390: mov	w0, #0
0xfffffff0086d2394: b	#-228 ; -> 0xfffffff0086d22b0 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x248
0xfffffff0086d2398: mov	w0, #76
0xfffffff0086d239c: mov	w1, #4
0xfffffff0086d23a0: bl	#-244516 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d23a4: cbz	w0, #-248 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d23a8: mov	w0, #76
0xfffffff0086d23ac: bl	#-244456 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d23b0: mov	x22, x0
0xfffffff0086d23b4: bl	#239768 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d23b8: mov	x21, x0
0xfffffff0086d23bc: mov	w0, #4
0xfffffff0086d23c0: bl	#-244420 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d23c4: ldr	w8, [x20, #260]
0xfffffff0086d23c8: cbz	w22, #64 ; -> 0xfffffff0086d2408 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x3a0
0xfffffff0086d23cc: stp	x26, x8, [sp, #64]
0xfffffff0086d23d0: str	x25, [sp, #56]
0xfffffff0086d23d4: ldur	x10, [x29, #-96]
0xfffffff0086d23d8: adrp	x8, #-20725760
0xfffffff0086d23dc: add	x8, x8, #3712                   ; =3712
0xfffffff0086d23e0: mov	w9, #458
0xfffffff0086d23e4: stp	x8, x10, [sp, #40]
0xfffffff0086d23e8: adrp	x8, #-20725760
0xfffffff0086d23ec: add	x8, x8, #3419                   ; =3419
0xfffffff0086d23f0: stp	x8, x9, [sp, #24]
0xfffffff0086d23f4: str	x0, [sp, #16]
0xfffffff0086d23f8: mov	w8, #76
0xfffffff0086d23fc: adrp	x0, #-20725760
0xfffffff0086d2400: add	x0, x0, #3648                   ; =3648
0xfffffff0086d2404: b	#-448 ; -> 0xfffffff0086d2244 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x1dc
0xfffffff0086d2408: stp	x26, x8, [sp, #64]
0xfffffff0086d240c: str	x25, [sp, #56]
0xfffffff0086d2410: ldur	x10, [x29, #-96]
0xfffffff0086d2414: adrp	x8, #-20725760
0xfffffff0086d2418: add	x8, x8, #3712                   ; =3712
0xfffffff0086d241c: mov	w9, #458
0xfffffff0086d2420: stp	x8, x10, [sp, #40]
0xfffffff0086d2424: adrp	x8, #-20725760
0xfffffff0086d2428: add	x8, x8, #3419                   ; =3419
0xfffffff0086d242c: stp	x8, x9, [sp, #24]
0xfffffff0086d2430: mov	w8, #76
0xfffffff0086d2434: stp	x8, x0, [sp, #8]
0xfffffff0086d2438: str	x21, [sp]
0xfffffff0086d243c: adrp	x0, #-21262336
0xfffffff0086d2440: add	x0, x0, #2064                   ; =2064
0xfffffff0086d2444: adrp	x1, #-9048064
0xfffffff0086d2448: ldr	x1, [x1, #1024]
0xfffffff0086d244c: adrp	x3, #-20357120
0xfffffff0086d2450: add	x3, x3, #2757                   ; =2757
0xfffffff0086d2454: mov	w2, #0
0xfffffff0086d2458: bl	#433072 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d245c: b	#-432 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d2460: stp	x19, x8, [sp, #56]
0xfffffff0086d2464: ldur	x10, [x29, #-96]
0xfffffff0086d2468: adrp	x8, #-20725760
0xfffffff0086d246c: add	x8, x8, #3782                   ; =3782
0xfffffff0086d2470: mov	w9, #466
0xfffffff0086d2474: stp	x8, x10, [sp, #40]
0xfffffff0086d2478: adrp	x8, #-20725760
0xfffffff0086d247c: add	x8, x8, #3419                   ; =3419
0xfffffff0086d2480: stp	x8, x9, [sp, #24]
0xfffffff0086d2484: mov	w8, #76
0xfffffff0086d2488: stp	x8, x0, [sp, #8]
0xfffffff0086d248c: str	x21, [sp]
0xfffffff0086d2490: adrp	x0, #-21262336
0xfffffff0086d2494: add	x0, x0, #2064                   ; =2064
0xfffffff0086d2498: adrp	x1, #-9048064
0xfffffff0086d249c: ldr	x1, [x1, #1024]
0xfffffff0086d24a0: adrp	x3, #-20357120
0xfffffff0086d24a4: add	x3, x3, #2820                   ; =2820
0xfffffff0086d24a8: mov	w2, #0
0xfffffff0086d24ac: bl	#432988 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d24b0: b	#-516 ; -> 0xfffffff0086d22ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x244
0xfffffff0086d24b4: hint	#34
0xfffffff0086d24b8: pacibsp
0xfffffff0086d24bc: sub	sp, sp, #96                     ; =96
0xfffffff0086d24c0: stp	x20, x19, [sp, #64]
0xfffffff0086d24c4: stp	x29, x30, [sp, #80]
0xfffffff0086d24c8: add	x29, sp, #80                    ; =80
0xfffffff0086d24cc: cbz	x0, #24 ; -> 0xfffffff0086d24e4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x47c
0xfffffff0086d24d0: mov	x0, x1
0xfffffff0086d24d4: mov	x1, x2
0xfffffff0086d24d8: bl	#-244828 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d24dc: mov	w0, #0
0xfffffff0086d24e0: b	#184 ; -> 0xfffffff0086d2598 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x530
0xfffffff0086d24e4: mov	w0, #76
0xfffffff0086d24e8: mov	w1, #4
0xfffffff0086d24ec: bl	#-244848 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086d24f0: cbz	w0, #164 ; -> 0xfffffff0086d2594 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x52c
0xfffffff0086d24f4: mov	w0, #76
0xfffffff0086d24f8: bl	#-244788 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086d24fc: mov	x20, x0
0xfffffff0086d2500: bl	#239436 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086d2504: mov	x19, x0
0xfffffff0086d2508: mov	w0, #4
0xfffffff0086d250c: bl	#-244752 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086d2510: cbz	w20, #60 ; -> 0xfffffff0086d254c __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x4e4
0xfffffff0086d2514: adrp	x8, #-20725760
0xfffffff0086d2518: add	x8, x8, #2561                   ; =2561
0xfffffff0086d251c: mov	w9, #486
0xfffffff0086d2520: stp	x8, xzr, [sp, #40]
0xfffffff0086d2524: adrp	x8, #-20725760
0xfffffff0086d2528: add	x8, x8, #3840                   ; =3840
0xfffffff0086d252c: stp	x8, x9, [sp, #24]
0xfffffff0086d2530: str	x0, [sp, #16]
0xfffffff0086d2534: mov	w8, #76
0xfffffff0086d2538: adrp	x0, #-20946944
0xfffffff0086d253c: add	x0, x0, #556                    ; =556
0xfffffff0086d2540: stp	x19, x8, [sp]
0xfffffff0086d2544: bl	#433060 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086d2548: b	#76 ; -> 0xfffffff0086d2594 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x52c
0xfffffff0086d254c: adrp	x8, #-20725760
0xfffffff0086d2550: add	x8, x8, #2561                   ; =2561
0xfffffff0086d2554: mov	w9, #486
0xfffffff0086d2558: stp	x8, xzr, [sp, #40]
0xfffffff0086d255c: adrp	x8, #-20725760
0xfffffff0086d2560: add	x8, x8, #3840                   ; =3840
0xfffffff0086d2564: stp	x8, x9, [sp, #24]
0xfffffff0086d2568: mov	w8, #76
0xfffffff0086d256c: stp	x8, x0, [sp, #8]
0xfffffff0086d2570: str	x19, [sp]
0xfffffff0086d2574: adrp	x0, #-21262336
0xfffffff0086d2578: add	x0, x0, #2064                   ; =2064
0xfffffff0086d257c: adrp	x1, #-9048064
0xfffffff0086d2580: ldr	x1, [x1, #1024]
0xfffffff0086d2584: adrp	x3, #-20357120
0xfffffff0086d2588: add	x3, x3, #2880                   ; =2880
0xfffffff0086d258c: mov	w2, #0
0xfffffff0086d2590: bl	#432760 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086d2594: mov	w0, #-1001
0xfffffff0086d2598: ldp	x29, x30, [sp, #80]
0xfffffff0086d259c: ldp	x20, x19, [sp, #64]
0xfffffff0086d25a0: add	sp, sp, #96                     ; =96
0xfffffff0086d25a4: retab
0xfffffff0086d25a8: hint	#34
0xfffffff0086d25ac: pacibsp
0xfffffff0086d25b0: stp	x26, x25, [sp, #-80]!
0xfffffff0086d25b4: stp	x24, x23, [sp, #16]
0xfffffff0086d25b8: stp	x22, x21, [sp, #32]
0xfffffff0086d25bc: stp	x20, x19, [sp, #48]
0xfffffff0086d25c0: stp	x29, x30, [sp, #64]
0xfffffff0086d25c4: add	x29, sp, #64                    ; =64
0xfffffff0086d25c8: mov	x19, x2
0xfffffff0086d25cc: mov	x20, x1
0xfffffff0086d25d0: mov	x21, x0
0xfffffff0086d25d4: ldr	x0, [x1, #560]
0xfffffff0086d25d8: cbz	x0, #12 ; -> 0xfffffff0086d25e4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x57c
0xfffffff0086d25dc: bl	#-55784 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d25e0: str	w0, [x19]
0xfffffff0086d25e4: mov	x22, #0
0xfffffff0086d25e8: add	x23, x20, #568                  ; =568
0xfffffff0086d25ec: add	x24, x19, #4                    ; =4
0xfffffff0086d25f0: mov	w25, #30
0xfffffff0086d25f4: ldr	x0, [x23, x22, lsl #3]
0xfffffff0086d25f8: cbz	x0, #12 ; -> 0xfffffff0086d2604 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x59c
0xfffffff0086d25fc: bl	#-55816 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d2600: str	w0, [x24, x22, lsl #2]
0xfffffff0086d2604: add	x22, x22, #1                    ; =1
0xfffffff0086d2608: subs	x25, x25, #1                    ; =1
0xfffffff0086d260c: b.ne	#-24 ; -> 0xfffffff0086d25f4 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x58c
0xfffffff0086d2610: mov	x22, #0
0xfffffff0086d2614: add	x23, x20, #808                  ; =808
0xfffffff0086d2618: add	x24, x19, #124                  ; =124
0xfffffff0086d261c: mov	w25, #30
0xfffffff0086d2620: ldr	x0, [x23, x22, lsl #3]
0xfffffff0086d2624: cbz	x0, #12 ; -> 0xfffffff0086d2630 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x5c8
0xfffffff0086d2628: bl	#-55860 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d262c: str	w0, [x24, x22, lsl #2]
0xfffffff0086d2630: add	x22, x22, #1                    ; =1
0xfffffff0086d2634: subs	x25, x25, #1                    ; =1
0xfffffff0086d2638: b.ne	#-24 ; -> 0xfffffff0086d2620 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x5b8
0xfffffff0086d263c: mov	x22, #0
0xfffffff0086d2640: add	x23, x20, #1048                 ; =1048
0xfffffff0086d2644: add	x24, x19, #244                  ; =244
0xfffffff0086d2648: mov	w25, #30
0xfffffff0086d264c: ldr	x0, [x23, x22, lsl #3]
0xfffffff0086d2650: cbz	x0, #12 ; -> 0xfffffff0086d265c __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x5f4
0xfffffff0086d2654: bl	#-55904 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d2658: str	w0, [x24, x22, lsl #2]
0xfffffff0086d265c: add	x22, x22, #1                    ; =1
0xfffffff0086d2660: subs	x25, x25, #1                    ; =1
0xfffffff0086d2664: b.ne	#-24 ; -> 0xfffffff0086d264c __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x5e4
0xfffffff0086d2668: mov	x22, #0
0xfffffff0086d266c: add	x23, x20, #1528                 ; =1528
0xfffffff0086d2670: add	x24, x19, #364                  ; =364
0xfffffff0086d2674: mov	w25, #30
0xfffffff0086d2678: ldr	x0, [x23, x22, lsl #3]
0xfffffff0086d267c: cbz	x0, #12 ; -> 0xfffffff0086d2688 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x620
0xfffffff0086d2680: bl	#-55948 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d2684: str	w0, [x24, x22, lsl #2]
0xfffffff0086d2688: add	x22, x22, #1                    ; =1
0xfffffff0086d268c: subs	x25, x25, #1                    ; =1
0xfffffff0086d2690: b.ne	#-24 ; -> 0xfffffff0086d2678 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x610
0xfffffff0086d2694: cmp	w21, #2                         ; =2
0xfffffff0086d2698: b.ne	#96 ; -> 0xfffffff0086d26f8 __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x690
0xfffffff0086d269c: mov	x21, #0
0xfffffff0086d26a0: add	x22, x20, #2984                 ; =2984
0xfffffff0086d26a4: add	x23, x19, #484                  ; =484
0xfffffff0086d26a8: mov	w24, #10
0xfffffff0086d26ac: ldr	x0, [x22, x21, lsl #3]
0xfffffff0086d26b0: cbz	x0, #12 ; -> 0xfffffff0086d26bc __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x654
0xfffffff0086d26b4: bl	#-56000 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d26b8: str	w0, [x23, x21, lsl #2]
0xfffffff0086d26bc: add	x21, x21, #1                    ; =1
0xfffffff0086d26c0: subs	x24, x24, #1                    ; =1
0xfffffff0086d26c4: b.ne	#-24 ; -> 0xfffffff0086d26ac __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x644
0xfffffff0086d26c8: mov	x21, #0
0xfffffff0086d26cc: mov	w8, #5544
0xfffffff0086d26d0: add	x20, x20, x8
0xfffffff0086d26d4: add	x19, x19, #524                  ; =524
0xfffffff0086d26d8: mov	w22, #10
0xfffffff0086d26dc: ldr	x0, [x20, x21, lsl #3]
0xfffffff0086d26e0: cbz	x0, #12 ; -> 0xfffffff0086d26ec __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x684
0xfffffff0086d26e4: bl	#-56048 ; -> 0xfffffff0086c4bf4 __ZN11AVE_Surface6CreateEP11AVE_DevInfoyP9IOSurfaceyyPKcy+0x348
0xfffffff0086d26e8: str	w0, [x19, x21, lsl #2]
0xfffffff0086d26ec: add	x21, x21, #1                    ; =1
0xfffffff0086d26f0: subs	x22, x22, #1                    ; =1
0xfffffff0086d26f4: b.ne	#-24 ; -> 0xfffffff0086d26dc __Z27AVE_CheckExternalInSurfacesP17_S_AVE_SurfaceSetP21_S_AVE_SurfaceInfoSety+0x674
0xfffffff0086d26f8: mov	w0, #0
0xfffffff0086d26fc: ldp	x29, x30, [sp, #64]
0xfffffff0086d2700: ldp	x20, x19, [sp, #48]
0xfffffff0086d2704: ldp	x22, x21, [sp, #32]
0xfffffff0086d2708: ldp	x24, x23, [sp, #16]
0xfffffff0086d270c: ldp	x26, x25, [sp], #80
0xfffffff0086d2710: retab
