fffffff009cbe3d4: bti c
fffffff009cbe3d8: pacibsp
fffffff009cbe3dc: sub sp, sp, #0x60
fffffff009cbe3e0: stp x22, x21, [sp, #48]
fffffff009cbe3e4: stp x20, x19, [sp, #64]
fffffff009cbe3e8: stp x29, x30, [sp, #80]
fffffff009cbe3ec: add x29, sp, #0x50
fffffff009cbe3f0: mov x20, x1
fffffff009cbe3f4: mov x19, x0
fffffff009cbe3f8: stur wzr, [x29, #-36]
fffffff009cbe3fc: adrp x8, 0xfffffff00815b000            ; page @0xfffffff00815b000
fffffff009cbe400: ldr x8, [x8, #2568]                    ; MEM @0xfffffff00815ba08 = 0x10000000d8d208
fffffff009cbe404: add x9, x8, #0x2c0
fffffff009cbe408: ldr x8, [x8, #704]
fffffff009cbe40c: mov x17, x9
fffffff009cbe410: movk x17, #0x3c68, lsl #48
fffffff009cbe414: blraa x8, x17
fffffff009cbe418: tbz w0, #0, 0xfffffff009cbe914
fffffff009cbe41c: mov x1, x19
fffffff009cbe420: ldr x8, [x1, #152]!
fffffff009cbe424: mov x9, #0xc48
fffffff009cbe428: movk x9, #0x2101, lsl #32
fffffff009cbe42c: movk x9, #0xda00, lsl #48
fffffff009cbe430: cmp x8, x9
fffffff009cbe434: b.ne 0xfffffff009cbe984                ; _panic+0x5b0
fffffff009cbe438: str x20, [x19, #168]
fffffff009cbe43c: bl 0xfffffff009cd25e8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x5e0
fffffff009cbe440: str w0, [x19, #184]
fffffff009cbe444: ldr x0, [x19, #168]
fffffff009cbe448: adrp x8, 0xfffffff00815b000            ; page @0xfffffff00815b000
fffffff009cbe44c: ldr x8, [x8, #2496]                    ; MEM @0xfffffff00815b9c0 = 0x10000000dfa750
fffffff009cbe450: ldr x1, [x8]
fffffff009cbe454: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe458: str x0, [x19, #176]
fffffff009cbe45c: cbz x0, 0xfffffff009cbe918             ; _panic+0x544
fffffff009cbe460: ldr x16, [x20]
fffffff009cbe464: mov x17, x20
fffffff009cbe468: movk x17, #0xcda1, lsl #48
fffffff009cbe46c: autda x16, x17
fffffff009cbe470: mov x17, #0x1e8
fffffff009cbe474: add x16, x16, x17
fffffff009cbe478: ldr x8, [x16]
fffffff009cbe47c: mov x0, x20
fffffff009cbe480: mov x1, #0x0
fffffff009cbe484: movk x16, #0xc9c, lsl #48
fffffff009cbe488: blraa x8, x16
fffffff009cbe48c: str x0, [x19, #3120]
fffffff009cbe490: str xzr, [x19, #2448]
fffffff009cbe494: strb wzr, [x19, #2457]
fffffff009cbe498: mov x0, #0x0
fffffff009cbe49c: bl 0xfffffff009cd2358                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x350
fffffff009cbe4a0: cmp w0, #0x0
fffffff009cbe4a4: cset w8, ne
fffffff009cbe4a8: strb w8, [x19, #2456]
fffffff009cbe4ac: str xzr, [x19, #3032]
fffffff009cbe4b0: ldr x0, [x19, #168]
fffffff009cbe4b4: ldr x16, [x0]
fffffff009cbe4b8: mov x17, x0
fffffff009cbe4bc: movk x17, #0xcda1, lsl #48
fffffff009cbe4c0: autda x16, x17
fffffff009cbe4c4: mov x17, x16
fffffff009cbe4c8: xpacd x17
fffffff009cbe4cc: cmp x16, x17
fffffff009cbe4d0: b.eq 0xfffffff009cbe4d8                ; _panic+0x104
fffffff009cbe4d4: brk #0xc472
fffffff009cbe4d8: add x8, x16, #0x118
fffffff009cbe4dc: ldr x9, [x16, #280]
fffffff009cbe4e0: adrp x1, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe4e4: add x1, x1, #0xfb9                     ; STR "dart-options" @0xfffffff0078b7fb9
fffffff009cbe4e8: mov x17, x8
fffffff009cbe4ec: movk x17, #0x37a5, lsl #48
fffffff009cbe4f0: blraa x9, x17
fffffff009cbe4f4: adrp x8, 0xfffffff00815b000            ; page @0xfffffff00815b000
fffffff009cbe4f8: ldr x8, [x8, #2504]                    ; MEM @0xfffffff00815b9c8 = 0x10000000d8d798
fffffff009cbe4fc: ldr x20, [x8]
fffffff009cbe500: mov x1, x20
fffffff009cbe504: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe508: cbz x0, 0xfffffff009cbe55c             ; _panic+0x188
fffffff009cbe50c: mov x21, x0
fffffff009cbe510: ldr x16, [x0]
fffffff009cbe514: mov x17, x0
fffffff009cbe518: movk x17, #0xcda1, lsl #48
fffffff009cbe51c: autda x16, x17
fffffff009cbe520: ldr x8, [x16, #160]!
fffffff009cbe524: movk x16, #0xbb9b, lsl #48
fffffff009cbe528: blraa x8, x16
fffffff009cbe52c: cmp w0, #0x3
fffffff009cbe530: b.ls 0xfffffff009cbe954                ; _panic+0x580
fffffff009cbe534: mov x8, x21
fffffff009cbe538: movk x8, #0xcda1, lsl #48
fffffff009cbe53c: ldr x16, [x21]
fffffff009cbe540: autda x16, x8
fffffff009cbe544: ldr x8, [x16, #216]!
fffffff009cbe548: mov x0, x21
fffffff009cbe54c: movk x16, #0xd240, lsl #48
fffffff009cbe550: blraa x8, x16
fffffff009cbe554: ldr w8, [x0]
fffffff009cbe558: b 0xfffffff009cbe560                   ; _panic+0x18c
fffffff009cbe55c: mov w8, #0x0
fffffff009cbe560: str w8, [x19, #2440]
fffffff009cbe564: ldr x0, [x19, #168]
fffffff009cbe568: ldr x16, [x0]
fffffff009cbe56c: mov x17, x0
fffffff009cbe570: movk x17, #0xcda1, lsl #48
fffffff009cbe574: autda x16, x17
fffffff009cbe578: mov x17, #0x118
fffffff009cbe57c: add x16, x16, x17
fffffff009cbe580: ldr x8, [x16]
fffffff009cbe584: adrp x1, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe588: add x1, x1, #0xfc6                     ; STR "smmu-options" @0xfffffff0078b7fc6
fffffff009cbe58c: movk x16, #0x37a5, lsl #48
fffffff009cbe590: blraa x8, x16
fffffff009cbe594: mov x1, x20
fffffff009cbe598: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe59c: cbz x0, 0xfffffff009cbe5f0             ; _panic+0x21c
fffffff009cbe5a0: mov x21, x0
fffffff009cbe5a4: ldr x16, [x0]
fffffff009cbe5a8: mov x17, x0
fffffff009cbe5ac: movk x17, #0xcda1, lsl #48
fffffff009cbe5b0: autda x16, x17
fffffff009cbe5b4: ldr x8, [x16, #160]!
fffffff009cbe5b8: movk x16, #0xbb9b, lsl #48
fffffff009cbe5bc: blraa x8, x16
fffffff009cbe5c0: cmp w0, #0x3
fffffff009cbe5c4: b.ls 0xfffffff009cbe960                ; _panic+0x58c
fffffff009cbe5c8: mov x8, x21
fffffff009cbe5cc: movk x8, #0xcda1, lsl #48
fffffff009cbe5d0: ldr x16, [x21]
fffffff009cbe5d4: autda x16, x8
fffffff009cbe5d8: ldr x8, [x16, #216]!
fffffff009cbe5dc: mov x0, x21
fffffff009cbe5e0: movk x16, #0xd240, lsl #48
fffffff009cbe5e4: blraa x8, x16
fffffff009cbe5e8: ldr w8, [x0]
fffffff009cbe5ec: b 0xfffffff009cbe5f4                   ; _panic+0x220
fffffff009cbe5f0: mov w8, #0x0
fffffff009cbe5f4: str w8, [x19, #2444]
fffffff009cbe5f8: ldr x0, [x19, #168]
fffffff009cbe5fc: ldr x16, [x0]
fffffff009cbe600: mov x17, x0
fffffff009cbe604: movk x17, #0xcda1, lsl #48
fffffff009cbe608: autda x16, x17
fffffff009cbe60c: mov x17, #0x118
fffffff009cbe610: add x16, x16, x17
fffffff009cbe614: ldr x8, [x16]
fffffff009cbe618: adrp x1, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe61c: add x1, x1, #0xfd3                     ; STR "manual-availability" @0xfffffff0078b7fd3
fffffff009cbe620: movk x16, #0x37a5, lsl #48
fffffff009cbe624: blraa x8, x16
fffffff009cbe628: mov x1, x20
fffffff009cbe62c: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe630: cbz x0, 0xfffffff009cbe640             ; _panic+0x26c
fffffff009cbe634: ldr w8, [x19, #2440]
fffffff009cbe638: orr w8, w8, #0x80000000
fffffff009cbe63c: str w8, [x19, #2440]
fffffff009cbe640: strh wzr, [x19, #2458]
fffffff009cbe644: ldr x0, [x19, #168]
fffffff009cbe648: ldr x16, [x0]
fffffff009cbe64c: mov x17, x0
fffffff009cbe650: movk x17, #0xcda1, lsl #48
fffffff009cbe654: autda x16, x17
fffffff009cbe658: mov x17, #0x118
fffffff009cbe65c: add x16, x16, x17
fffffff009cbe660: ldr x8, [x16]
fffffff009cbe664: adrp x1, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe668: add x1, x1, #0xfe7                     ; STR "relaxed-rw-protections" @0xfffffff0078b7fe7
fffffff009cbe66c: movk x16, #0x37a5, lsl #48
fffffff009cbe670: blraa x8, x16
fffffff009cbe674: mov x1, x20
fffffff009cbe678: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe67c: cbz x0, 0xfffffff009cbe688             ; _panic+0x2b4
fffffff009cbe680: mov w8, #0x1
fffffff009cbe684: strb w8, [x19, #2459]
fffffff009cbe688: ldr x21, [x19, #136]
fffffff009cbe68c: ldr x0, [x19, #168]
fffffff009cbe690: ldr x16, [x0]
fffffff009cbe694: mov x17, x0
fffffff009cbe698: movk x17, #0xcda1, lsl #48
fffffff009cbe69c: autda x16, x17
fffffff009cbe6a0: mov x17, #0x118
fffffff009cbe6a4: add x16, x16, x17
fffffff009cbe6a8: ldr x8, [x16]
fffffff009cbe6ac: mov x1, x21
fffffff009cbe6b0: movk x16, #0x37a5, lsl #48
fffffff009cbe6b4: blraa x8, x16
fffffff009cbe6b8: mov x1, x20
fffffff009cbe6bc: bl 0xfffffff009cd2418                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x410
fffffff009cbe6c0: cbz x0, 0xfffffff009cbe710             ; _panic+0x33c
fffffff009cbe6c4: mov x20, x0
fffffff009cbe6c8: ldr x0, [x19, #144]
fffffff009cbe6cc: cbnz x0, 0xfffffff009cbe6e0            ; _panic+0x30c
fffffff009cbe6d0: mov w0, #0x4
fffffff009cbe6d4: bl 0xfffffff009cd23e8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x3e0
fffffff009cbe6d8: str x0, [x19, #144]
fffffff009cbe6dc: cbz x0, 0xfffffff009cbe9b4             ; _panic+0x5e0
fffffff009cbe6e0: ldr x16, [x0]
fffffff009cbe6e4: mov x17, x0
fffffff009cbe6e8: movk x17, #0xcda1, lsl #48
fffffff009cbe6ec: autda x16, x17
fffffff009cbe6f0: mov x17, #0x100
fffffff009cbe6f4: add x16, x16, x17
fffffff009cbe6f8: ldr x8, [x16]
fffffff009cbe6fc: mov x1, x21
fffffff009cbe700: mov x2, x20
fffffff009cbe704: movk x16, #0xc323, lsl #48
fffffff009cbe708: blraa x8, x16
fffffff009cbe70c: tbz w0, #0, 0xfffffff009cbe98c
fffffff009cbe710: ldr x0, [x19, #168]
fffffff009cbe714: ldr x16, [x0]
fffffff009cbe718: mov x17, x0
fffffff009cbe71c: movk x17, #0xcda1, lsl #48
fffffff009cbe720: autda x16, x17
fffffff009cbe724: mov x17, #0x118
fffffff009cbe728: add x16, x16, x17
fffffff009cbe72c: ldr x8, [x16]
fffffff009cbe730: adrp x20, 0xfffffff0078b8000           ; page @0xfffffff0078b8000
fffffff009cbe734: add x20, x20, #0x6e                    ; STR "noncompliant-dead-mappings" @0xfffffff0078b806e
fffffff009cbe738: mov x1, x20
fffffff009cbe73c: movk x16, #0x37a5, lsl #48
fffffff009cbe740: blraa x8, x16
fffffff009cbe744: cmp x0, #0x0
fffffff009cbe748: cset w2, ne
fffffff009cbe74c: ldr x16, [x19]
fffffff009cbe750: mov x17, x19
fffffff009cbe754: movk x17, #0xcda1, lsl #48
fffffff009cbe758: autda x16, x17
fffffff009cbe75c: ldr x8, [x16, #216]!
fffffff009cbe760: mov x0, x19
fffffff009cbe764: mov x1, x20
fffffff009cbe768: movk x16, #0x122e, lsl #48
fffffff009cbe76c: blraa x8, x16
fffffff009cbe770: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe774: add x0, x0, #0x89                      ; STR "dart-all" @0xfffffff0078b8089
fffffff009cbe778: sub x1, x29, #0x24
fffffff009cbe77c: mov w2, #0x4
fffffff009cbe780: bl 0xfffffff009cd2368                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x360
fffffff009cbe784: cbz w0, 0xfffffff009cbe79c             ; _panic+0x3c8
fffffff009cbe788: ldur w8, [x29, #-36]
fffffff009cbe78c: ldr w9, [x19, #164]
fffffff009cbe790: and w8, w9, w8
fffffff009cbe794: orr w8, w8, #0x20000
fffffff009cbe798: str w8, [x19, #160]
fffffff009cbe79c: ldr x0, [x19, #3120]
fffffff009cbe7a0: sub x1, x29, #0x24
fffffff009cbe7a4: mov w2, #0x4
fffffff009cbe7a8: bl 0xfffffff009cd2368                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x360
fffffff009cbe7ac: cbz w0, 0xfffffff009cbe7c4             ; _panic+0x3f0
fffffff009cbe7b0: ldur w8, [x29, #-36]
fffffff009cbe7b4: ldr w9, [x19, #164]
fffffff009cbe7b8: and w8, w9, w8
fffffff009cbe7bc: orr w8, w8, #0x20000
fffffff009cbe7c0: str w8, [x19, #160]
fffffff009cbe7c4: movi v0.2d, #0x0
fffffff009cbe7c8: str q0, [x19, #2256]
fffffff009cbe7cc: str q0, [x19, #2240]
fffffff009cbe7d0: str q0, [x19, #2272]
fffffff009cbe7d4: str q0, [x19, #2288]
fffffff009cbe7d8: str q0, [x19, #2304]
fffffff009cbe7dc: str q0, [x19, #2320]
fffffff009cbe7e0: str q0, [x19, #2336]
fffffff009cbe7e4: str q0, [x19, #2352]
fffffff009cbe7e8: str q0, [x19, #2368]
fffffff009cbe7ec: str q0, [x19, #2384]
fffffff009cbe7f0: str wzr, [x19, #3080]
fffffff009cbe7f4: str wzr, [x19, #3104]
fffffff009cbe7f8: add x8, x19, #0xbf8
fffffff009cbe7fc: str xzr, [x19, #3064]
fffffff009cbe800: str x8, [x19, #3072]
fffffff009cbe804: adrp x0, 0xfffffff00815a000            ; page @0xfffffff00815a000
fffffff009cbe808: add x0, x0, #0xfa8                     ; ADDR @0xfffffff00815afa8
fffffff009cbe80c: bl 0xfffffff009cd22b8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x2b0
fffffff009cbe810: str x0, [x19, #3088]
fffffff009cbe814: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe818: add x0, x0, #0xc6                      ; STR "registerErrorHandler" @0xfffffff0078b80c6
fffffff009cbe81c: bl 0xfffffff009cd24d8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x4d0
fffffff009cbe820: str x0, [x19, #3096]
fffffff009cbe824: cbz x0, 0xfffffff009cbe924             ; _panic+0x550
fffffff009cbe828: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe82c: add x0, x0, #0xdb                      ; STR "setParameter" @0xfffffff0078b80db
fffffff009cbe830: bl 0xfffffff009cd24d8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x4d0
fffffff009cbe834: str x0, [x19, #3128]
fffffff009cbe838: cbz x0, 0xfffffff009cbe930             ; _panic+0x55c
fffffff009cbe83c: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe840: add x0, x0, #0xe8                      ; STR "set-log-options" @0xfffffff0078b80e8
fffffff009cbe844: bl 0xfffffff009cd24d8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x4d0
fffffff009cbe848: str x0, [x19, #3136]
fffffff009cbe84c: cbz x0, 0xfffffff009cbe93c             ; _panic+0x568
fffffff009cbe850: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe854: add x0, x0, #0xf8                      ; STR "IODARTClient" @0xfffffff0078b80f8
fffffff009cbe858: bl 0xfffffff009cd24c8                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x4c0
fffffff009cbe85c: cbz x0, 0xfffffff009cbe948             ; _panic+0x574
fffffff009cbe860: mov x2, x0
fffffff009cbe864: mov x20, x19
fffffff009cbe868: adrp x8, 0xfffffff00815b000            ; page @0xfffffff00815b000
fffffff009cbe86c: ldr x8, [x8, #2632]                    ; MEM @0xfffffff00815ba48 = 0x100000043647a0
fffffff009cbe870: movk x20, #0xcda1, lsl #48
fffffff009cbe874: ldr x1, [x8]
fffffff009cbe878: ldr x16, [x19]
fffffff009cbe87c: autda x16, x20
fffffff009cbe880: ldr x8, [x16, #184]!
fffffff009cbe884: mov x0, x19
fffffff009cbe888: movk x16, #0x4578, lsl #48
fffffff009cbe88c: blraa x8, x16
fffffff009cbe890: ldr x0, [x19, #168]
fffffff009cbe894: mov x17, x0
fffffff009cbe898: ldr x16, [x0]
fffffff009cbe89c: movk x17, #0xcda1, lsl #48
fffffff009cbe8a0: autda x16, x17
fffffff009cbe8a4: mov x17, x16
fffffff009cbe8a8: xpacd x17
fffffff009cbe8ac: cmp x16, x17
fffffff009cbe8b0: b.eq 0xfffffff009cbe8b8                ; _panic+0x4e4
fffffff009cbe8b4: brk #0xc472
fffffff009cbe8b8: add x8, x16, #0x118
fffffff009cbe8bc: ldr x9, [x16, #280]
fffffff009cbe8c0: adrp x1, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe8c4: add x1, x1, #0x105                     ; STR "AAPL,phandle" @0xfffffff0078b8105
fffffff009cbe8c8: mov x17, x8
fffffff009cbe8cc: movk x17, #0x37a5, lsl #48
fffffff009cbe8d0: blraa x9, x17
fffffff009cbe8d4: cbz x0, 0xfffffff009cbe8fc             ; _panic+0x528
fffffff009cbe8d8: mov x2, x0
fffffff009cbe8dc: ldr x16, [x19]
fffffff009cbe8e0: autda x16, x20
fffffff009cbe8e4: ldr x8, [x16, #200]!
fffffff009cbe8e8: adrp x1, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe8ec: add x1, x1, #0x112                     ; STR "iommu-dart-identity" @0xfffffff0078b8112
fffffff009cbe8f0: mov x0, x19
fffffff009cbe8f4: movk x16, #0xff53, lsl #48
fffffff009cbe8f8: blraa x8, x16
fffffff009cbe8fc: mov w0, #0x1
fffffff009cbe900: ldp x29, x30, [sp, #80]
fffffff009cbe904: ldp x20, x19, [sp, #64]
fffffff009cbe908: ldp x22, x21, [sp, #48]
fffffff009cbe90c: add sp, sp, #0x60
fffffff009cbe910: retab
fffffff009cbe914: bl 0xfffffff009cd1c9c                  ; _OUTLINED_FUNCTION_1+0x60
fffffff009cbe918: ldr x8, [x19, #3120]
fffffff009cbe91c: mov w9, #0x47
fffffff009cbe920: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe924: ldr x8, [x19, #3120]
fffffff009cbe928: mov w9, #0xa4
fffffff009cbe92c: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe930: ldr x8, [x19, #3120]
fffffff009cbe934: mov w9, #0xae
fffffff009cbe938: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe93c: ldr x8, [x19, #3120]
fffffff009cbe940: mov w9, #0xb0
fffffff009cbe944: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe948: ldr x8, [x19, #3120]
fffffff009cbe94c: mov w9, #0xb4
fffffff009cbe950: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe954: ldr x8, [x19, #3120]
fffffff009cbe958: mov w9, #0x52
fffffff009cbe95c: b 0xfffffff009cbe968                   ; _panic+0x594
fffffff009cbe960: ldr x8, [x19, #3120]
fffffff009cbe964: mov w9, #0x5a
fffffff009cbe968: adrp x10, 0xfffffff0078b7000           ; page @0xfffffff0078b7000
fffffff009cbe96c: add x10, x10, #0xf39                   ; STR "/IODART.cpp" @0xfffffff0078b7f39
fffffff009cbe970: stp x10, x9, [sp, #8]
fffffff009cbe974: str x8, [sp]
fffffff009cbe978: adrp x0, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe97c: add x0, x0, #0xf9e                     ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0078b7f9e
fffffff009cbe980: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cbe984: mov x0, x20
fffffff009cbe988: bl 0xfffffff009cd1ccc                  ; __ZN6IODART5startEP9IOService.cold.2
fffffff009cbe98c: ldr x8, [x19, #3120]
fffffff009cbe990: mov w9, #0x73
fffffff009cbe994: str x9, [sp, #32]
fffffff009cbe998: adrp x9, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbe99c: add x9, x9, #0xf93                     ; STR "IODART.cpp" @0xfffffff0078b7f93
fffffff009cbe9a0: stp x20, x9, [sp, #16]
fffffff009cbe9a4: stp x8, x21, [sp]
fffffff009cbe9a8: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cbe9ac: add x0, x0, #0x33                      ; STR ""%s: failed to save global mapper property %s : %p" @%s:%d" @0xfffffff0078b8033
fffffff009cbe9b0: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cbe9b4: bl 0xfffffff009cd1d44                  ; __ZN6IODART5startEP9IOService.cold.3
fffffff009cbe9b8: bti c
fffffff009cbe9bc: pacibsp
fffffff009cbe9c0: sub sp, sp, #0x30
fffffff009cbe9c4: stp x29, x30, [sp, #32]
fffffff009cbe9c8: add x29, sp, #0x20
fffffff009cbe9cc: cbz x1, 0xfffffff009cbea04             ; _panic+0x630
fffffff009cbe9d0: ldrh w8, [x1]                          ; MEM @0xfffffff0078b8112 = 0x6f69
fffffff009cbe9d4: mov w9, #0x1902
fffffff009cbe9d8: cmp w8, w9
fffffff009cbe9dc: b.ne 0xfffffff009cbea04                ; _panic+0x630
fffffff009cbe9e0: ldrh w8, [x1, #2]                      ; MEM @0xfffffff0078b8114 = 0x6d6d
fffffff009cbe9e4: cmp w8, #0x70
fffffff009cbe9e8: b.ne 0xfffffff009cbea04                ; _panic+0x630
fffffff009cbe9ec: ldrb w8, [x0, #2443]                   ; MEM @0xfffffff0078b89be = 0x61
fffffff009cbe9f0: tbnz w8, #6, 0xfffffff009cbea10
fffffff009cbe9f4: mov x0, x1
fffffff009cbe9f8: ldp x29, x30, [sp, #32]
fffffff009cbe9fc: add sp, sp, #0x30
fffffff009cbea00: retab
fffffff009cbea04: ldr x8, [x0, #3120]                    ; MEM @0xfffffff0078b8d42 = 0x282064656c696166
fffffff009cbea08: mov w9, #0xc6
fffffff009cbea0c: b 0xfffffff009cbea18                   ; _panic+0x644
fffffff009cbea10: ldr x8, [x0, #3120]                    ; MEM @0xfffffff0078b8d42 = 0x282064656c696166
fffffff009cbea14: mov w9, #0xc9
fffffff009cbea18: adrp x10, 0xfffffff0078b7000           ; page @0xfffffff0078b7000
fffffff009cbea1c: add x10, x10, #0xf39                   ; STR "/IODART.cpp" @0xfffffff0078b7f39
fffffff009cbea20: stp x10, x9, [sp, #8]
fffffff009cbea24: str x8, [sp]
fffffff009cbea28: adrp x0, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cbea2c: add x0, x0, #0xf9e                     ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0078b7f9e
