fffffff0084b2288: bti c
fffffff0084b228c: b 0xfffffff0084fc9cc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa70
fffffff0084b2290: bti c
fffffff0084b2294: pacibsp
fffffff0084b2298: stp x20, x19, [sp, #-32]!
fffffff0084b229c: stp x29, x30, [sp, #16]
fffffff0084b22a0: add x29, sp, #0x10
fffffff0084b22a4: mov x19, x0
fffffff0084b22a8: bl 0xfffffff0084fc9cc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa70
fffffff0084b22ac: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b22b0: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b22b4: mov x1, x19
fffffff0084b22b8: mov w2, #0x108
fffffff0084b22bc: ldp x29, x30, [sp, #16]
fffffff0084b22c0: ldp x20, x19, [sp], #32
fffffff0084b22c4: autibsp
fffffff0084b22c8: eor x16, x30, x30, lsl #1
fffffff0084b22cc: tbz x16, #62, 0xfffffff0084b22d4
fffffff0084b22d0: brk #0xc471
fffffff0084b22d4: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b22d8: bti c
fffffff0084b22dc: mov x2, x1
fffffff0084b22e0: mov x1, x0
fffffff0084b22e4: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b22e8: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b22ec: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b22f0: bti c
fffffff0084b22f4: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b22f8: add x0, x0, #0xcb0                     ; ADDR @0xfffffff00b3fbcb0
fffffff0084b22fc: ret
fffffff0084b2300: bti c
fffffff0084b2304: pacibsp
fffffff0084b2308: stp x29, x30, [sp, #-16]!
fffffff0084b230c: mov x29, sp
fffffff0084b2310: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2314: add x1, x1, #0xc96                     ; STR "AppleARMIODevice" @0xfffffff007163c96
fffffff0084b2318: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b231c: ldr x2, [x2, #2016]                    ; MEM @0xfffffff007e137e0 = 0x10000004364758
fffffff0084b2320: mov w3, #0x108
fffffff0084b2324: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b2328: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b232c: add x16, x16, #0xd20                   ; ADDR @0xfffffff007dfed20
fffffff0084b2330: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfed30
fffffff0084b2334: mov x17, x0
fffffff0084b2338: movk x17, #0xcda1, lsl #48
fffffff0084b233c: pacda x16, x17
fffffff0084b2340: str x16, [x0]                          ; MEM @0xfffffff00b3fbcb0
fffffff0084b2344: ldp x29, x30, [sp], #16
fffffff0084b2348: retab
fffffff0084b234c: bti c
fffffff0084b2350: pacibsp
fffffff0084b2354: stp x20, x19, [sp, #-32]!
fffffff0084b2358: stp x29, x30, [sp, #16]
fffffff0084b235c: add x29, sp, #0x10
fffffff0084b2360: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b2364: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b2368: mov w1, #0x108
fffffff0084b236c: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b2370: mov x19, x0
fffffff0084b2374: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2378: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b237c: mov x1, x20
fffffff0084b2380: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b2384: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2388: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b238c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2390: mov x17, x0
fffffff0084b2394: movk x17, #0xcda1, lsl #48
fffffff0084b2398: pacda x16, x17
fffffff0084b239c: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b23a0: mov x0, x20
fffffff0084b23a4: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b23a8: mov x0, x19
fffffff0084b23ac: ldp x29, x30, [sp, #16]
fffffff0084b23b0: ldp x20, x19, [sp], #32
fffffff0084b23b4: retab
fffffff0084b23b8: bti c
fffffff0084b23bc: mov x1, x0
fffffff0084b23c0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b23c4: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b23c8: b 0xfffffff0084fc20c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b23cc: bti c
fffffff0084b23d0: pacibsp
fffffff0084b23d4: stp x20, x19, [sp, #-32]!
fffffff0084b23d8: stp x29, x30, [sp, #16]
fffffff0084b23dc: add x29, sp, #0x10
fffffff0084b23e0: mov x19, x0
fffffff0084b23e4: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b23e8: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b23ec: mov x1, x20
fffffff0084b23f0: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b23f4: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b23f8: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b23fc: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2400: mov x17, x0
fffffff0084b2404: movk x17, #0xcda1, lsl #48
fffffff0084b2408: pacda x16, x17
fffffff0084b240c: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b2410: mov x0, x20
fffffff0084b2414: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b2418: mov x0, x19
fffffff0084b241c: ldp x29, x30, [sp, #16]
fffffff0084b2420: ldp x20, x19, [sp], #32
fffffff0084b2424: retab
fffffff0084b2428: bti c
fffffff0084b242c: pacibsp
fffffff0084b2430: stp x20, x19, [sp, #-32]!
fffffff0084b2434: stp x29, x30, [sp, #16]
fffffff0084b2438: add x29, sp, #0x10
fffffff0084b243c: mov x19, x0
fffffff0084b2440: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2444: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b2448: mov x1, x20
fffffff0084b244c: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b2450: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2454: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b2458: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b245c: mov x17, x0
fffffff0084b2460: movk x17, #0xcda1, lsl #48
fffffff0084b2464: pacda x16, x17
fffffff0084b2468: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b246c: mov x0, x20
fffffff0084b2470: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b2474: mov x0, x19
fffffff0084b2478: ldp x29, x30, [sp, #16]
fffffff0084b247c: ldp x20, x19, [sp], #32
fffffff0084b2480: retab
fffffff0084b2484: bti c
fffffff0084b2488: ldr w3, [x0, #144]                     ; MEM @0xfffffff007e11ef0 = 0x2000000015fff1
fffffff0084b248c: cmp w1, w3
fffffff0084b2490: b.cs 0xfffffff0084b24e8                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x7a0
fffffff0084b2494: ldr x2, [x0, #152]                     ; MEM @0xfffffff007e11ef8 = 0x0
fffffff0084b2498: ubfiz x8, x1, #2, #32
fffffff0084b249c: cmp x8, w8, sxtw
fffffff0084b24a0: add x9, x2, w8, sxtw
fffffff0084b24a4: add x16, x2, x8
fffffff0084b24a8: movk x16, #0x2bad, lsl #48
fffffff0084b24ac: csel x9, x9, x16, eq
fffffff0084b24b0: ldr x0, [x0, #136]                     ; MEM @0xfffffff007e11ee8 = 0x0
fffffff0084b24b4: ldr w1, [x9]
fffffff0084b24b8: ldr x16, [x0]
fffffff0084b24bc: mov x17, x0
fffffff0084b24c0: movk x17, #0xcda1, lsl #48
fffffff0084b24c4: autda x16, x17
fffffff0084b24c8: mov x17, #0x548
fffffff0084b24cc: add x16, x16, x17
fffffff0084b24d0: ldr x8, [x16]
fffffff0084b24d4: mov x4, x16
fffffff0084b24d8: mov x16, x8
fffffff0084b24dc: mov x17, x4
fffffff0084b24e0: movk x17, #0x3b40, lsl #48
fffffff0084b24e4: braa x16, x17
fffffff0084b24e8: mov x0, #0x0
fffffff0084b24ec: ret
fffffff0084b24f0: bti c
fffffff0084b24f4: ldr w3, [x0, #144]
fffffff0084b24f8: cmp w1, w3
fffffff0084b24fc: b.cs 0xfffffff0084b2554                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x80c
fffffff0084b2500: ldr x2, [x0, #152]
fffffff0084b2504: ubfiz x8, x1, #2, #32
fffffff0084b2508: cmp x8, w8, sxtw
fffffff0084b250c: add x9, x2, w8, sxtw
fffffff0084b2510: add x16, x2, x8
fffffff0084b2514: movk x16, #0x2bad, lsl #48
fffffff0084b2518: csel x9, x9, x16, eq
fffffff0084b251c: ldr x0, [x0, #136]
fffffff0084b2520: ldr w1, [x9]
fffffff0084b2524: ldr x16, [x0]
fffffff0084b2528: mov x17, x0
fffffff0084b252c: movk x17, #0xcda1, lsl #48
fffffff0084b2530: autda x16, x17
fffffff0084b2534: mov x17, #0x550
fffffff0084b2538: add x16, x16, x17
fffffff0084b253c: ldr x8, [x16]
fffffff0084b2540: mov x4, x16
fffffff0084b2544: mov x16, x8
fffffff0084b2548: mov x17, x4
fffffff0084b254c: movk x17, #0x7545, lsl #48
fffffff0084b2550: braa x16, x17
fffffff0084b2554: mov x0, #0x0
fffffff0084b2558: ret
fffffff0084b255c: bti c
fffffff0084b2560: cbz x1, 0xfffffff0084b25a4             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x85c
fffffff0084b2564: ldr x8, [x0, #136]
fffffff0084b2568: ldr x2, [x0, #152]
fffffff0084b256c: ldr w3, [x0, #144]
fffffff0084b2570: ldr x16, [x8]
fffffff0084b2574: mov x17, x8
fffffff0084b2578: movk x17, #0xcda1, lsl #48
fffffff0084b257c: autda x16, x17
