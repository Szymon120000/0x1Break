fffffff008a8f180: str x16, [x0]
fffffff008a8f184: ldp x29, x30, [sp], #16
fffffff008a8f188: retab
fffffff008a8f18c: bti c
fffffff008a8f190: pacibsp
fffffff008a8f194: stp x29, x30, [sp, #-16]!
fffffff008a8f198: mov x29, sp
fffffff008a8f19c: bl 0xfffffff008a900d4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x12c
fffffff008a8f1a0: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8f1a4: add x16, x16, #0x1b8                   ; ADDR @0xfffffff007eda1b8
fffffff008a8f1a8: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda1c8
fffffff008a8f1ac: mov x17, x0
fffffff008a8f1b0: movk x17, #0xcda1, lsl #48
fffffff008a8f1b4: pacda x16, x17
fffffff008a8f1b8: str x16, [x0]
fffffff008a8f1bc: ldp x29, x30, [sp], #16
fffffff008a8f1c0: retab
fffffff008a8f1c4: bti c
fffffff008a8f1c8: b 0xfffffff008a900e4                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x13c
fffffff008a8f1cc: bti c
fffffff008a8f1d0: b 0xfffffff008a900e4                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x13c
fffffff008a8f1d4: bti c
fffffff008a8f1d8: pacibsp
fffffff008a8f1dc: stp x20, x19, [sp, #-32]!
fffffff008a8f1e0: stp x29, x30, [sp, #16]
fffffff008a8f1e4: add x29, sp, #0x10
fffffff008a8f1e8: mov x19, x0
fffffff008a8f1ec: bl 0xfffffff008a900e4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x13c
fffffff008a8f1f0: adrp x0, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8f1f4: add x0, x0, #0xa68                     ; ADDR @0xfffffff007edaa68
fffffff008a8f1f8: mov x1, x19
fffffff008a8f1fc: mov w2, #0x38
fffffff008a8f200: ldp x29, x30, [sp, #16]
fffffff008a8f204: ldp x20, x19, [sp], #32
fffffff008a8f208: autibsp
fffffff008a8f20c: eor x16, x30, x30, lsl #1
fffffff008a8f210: tbz x16, #62, 0xfffffff008a8f218
fffffff008a8f214: brk #0xc471
fffffff008a8f218: b 0xfffffff008a90064                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xbc
fffffff008a8f21c: bti c
fffffff008a8f220: mov x2, x1
fffffff008a8f224: mov x1, x0
fffffff008a8f228: adrp x0, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8f22c: add x0, x0, #0xa68                     ; ADDR @0xfffffff007edaa68
fffffff008a8f230: b 0xfffffff008a90064                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xbc
fffffff008a8f234: bti c
fffffff008a8f238: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a8f23c: add x0, x0, #0x7f0                     ; ADDR @0xfffffff00b40c7f0
fffffff008a8f240: ret
fffffff008a8f244: bti c
fffffff008a8f248: pacibsp
fffffff008a8f24c: stp x29, x30, [sp, #-16]!
fffffff008a8f250: mov x29, sp
fffffff008a8f254: adrp x1, 0xfffffff007431000            ; page @0xfffffff007431000
fffffff008a8f258: add x1, x1, #0x928                     ; STR "AppleARM64ErrorHandler" @0xfffffff007431928
fffffff008a8f25c: adrp x2, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8f260: ldr x2, [x2, #2848]                    ; MEM @0xfffffff007edab20 = 0x100000043f7b20
fffffff008a8f264: mov w3, #0x38
fffffff008a8f268: bl 0xfffffff008a90094                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xec
fffffff008a8f26c: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8f270: add x16, x16, #0x258                   ; ADDR @0xfffffff007eda258
fffffff008a8f274: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda268
fffffff008a8f278: mov x17, x0
fffffff008a8f27c: movk x17, #0xcda1, lsl #48
fffffff008a8f280: pacda x16, x17
fffffff008a8f284: str x16, [x0]                          ; MEM @0xfffffff00b40c7f0
fffffff008a8f288: ldp x29, x30, [sp], #16
fffffff008a8f28c: retab
fffffff008a8f290: bti c
fffffff008a8f294: pacibsp
fffffff008a8f298: stp x20, x19, [sp, #-32]!
fffffff008a8f29c: stp x29, x30, [sp, #16]
fffffff008a8f2a0: add x29, sp, #0x10
fffffff008a8f2a4: adrp x0, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8f2a8: add x0, x0, #0xa68                     ; ADDR @0xfffffff007edaa68
fffffff008a8f2ac: mov w1, #0x38
fffffff008a8f2b0: bl 0xfffffff008a90074                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xcc
fffffff008a8f2b4: mov x19, x0
fffffff008a8f2b8: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a8f2bc: add x20, x20, #0x7f0                   ; ADDR @0xfffffff00b40c7f0
fffffff008a8f2c0: mov x1, x20
fffffff008a8f2c4: bl 0xfffffff008a900d4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x12c
fffffff008a8f2c8: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8f2cc: add x16, x16, #0x1b8                   ; ADDR @0xfffffff007eda1b8
fffffff008a8f2d0: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda1c8
fffffff008a8f2d4: mov x17, x0
fffffff008a8f2d8: movk x17, #0xcda1, lsl #48
fffffff008a8f2dc: pacda x16, x17
fffffff008a8f2e0: str x16, [x0]                          ; MEM @0xfffffff007edaa68
fffffff008a8f2e4: mov x0, x20
fffffff008a8f2e8: bl 0xfffffff008a900f4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x14c
fffffff008a8f2ec: mov x0, x19
fffffff008a8f2f0: ldp x29, x30, [sp, #16]
fffffff008a8f2f4: ldp x20, x19, [sp], #32
fffffff008a8f2f8: retab
fffffff008a8f2fc: bti c
fffffff008a8f300: mov x1, x0
fffffff008a8f304: adrp x0, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8f308: add x0, x0, #0xa68                     ; ADDR @0xfffffff007edaa68
fffffff008a8f30c: b 0xfffffff008a90074                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xcc
fffffff008a8f310: bti c
fffffff008a8f314: pacibsp
fffffff008a8f318: stp x20, x19, [sp, #-32]!
fffffff008a8f31c: stp x29, x30, [sp, #16]
fffffff008a8f320: add x29, sp, #0x10
fffffff008a8f324: mov x19, x0
fffffff008a8f328: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a8f32c: add x20, x20, #0x7f0                   ; ADDR @0xfffffff00b40c7f0
fffffff008a8f330: mov x1, x20
fffffff008a8f334: bl 0xfffffff008a900d4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x12c
fffffff008a8f338: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8f33c: add x16, x16, #0x1b8                   ; ADDR @0xfffffff007eda1b8
fffffff008a8f340: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda1c8
fffffff008a8f344: mov x17, x0
fffffff008a8f348: movk x17, #0xcda1, lsl #48
fffffff008a8f34c: pacda x16, x17
fffffff008a8f350: str x16, [x0]                          ; MEM @0xfffffff007edaa68
fffffff008a8f354: mov x0, x20
fffffff008a8f358: bl 0xfffffff008a900f4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x14c
fffffff008a8f35c: mov x0, x19
fffffff008a8f360: ldp x29, x30, [sp, #16]
fffffff008a8f364: ldp x20, x19, [sp], #32
fffffff008a8f368: retab
fffffff008a8f36c: bti c
fffffff008a8f370: pacibsp
fffffff008a8f374: stp x20, x19, [sp, #-32]!
fffffff008a8f378: stp x29, x30, [sp, #16]
fffffff008a8f37c: add x29, sp, #0x10
fffffff008a8f380: mov x19, x0
fffffff008a8f384: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a8f388: add x20, x20, #0x7f0                   ; ADDR @0xfffffff00b40c7f0
fffffff008a8f38c: mov x1, x20
fffffff008a8f390: bl 0xfffffff008a900d4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x12c
fffffff008a8f394: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8f398: add x16, x16, #0x1b8                   ; ADDR @0xfffffff007eda1b8
fffffff008a8f39c: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda1c8
fffffff008a8f3a0: mov x17, x0
fffffff008a8f3a4: movk x17, #0xcda1, lsl #48
fffffff008a8f3a8: pacda x16, x17
fffffff008a8f3ac: str x16, [x0]                          ; MEM @0xfffffff007edaa68
fffffff008a8f3b0: mov x0, x20
fffffff008a8f3b4: bl 0xfffffff008a900f4                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x14c
fffffff008a8f3b8: mov x0, x19
fffffff008a8f3bc: ldp x29, x30, [sp, #16]
fffffff008a8f3c0: ldp x20, x19, [sp], #32
fffffff008a8f3c4: retab
fffffff008a8f3c8: bti c
fffffff008a8f3cc: pacibsp
fffffff008a8f3d0: stp x29, x30, [sp, #-16]!
fffffff008a8f3d4: mov x29, sp
fffffff008a8f3d8: bl 0xfffffff008a8f3e8                  ; __ZN22AppleARM64ErrorHandler16_llcErrorHandlerEmyyy
fffffff008a8f3dc: mov w0, #0x0
fffffff008a8f3e0: ldp x29, x30, [sp], #16
fffffff008a8f3e4: retab
fffffff008a8f3e8: bti c
fffffff008a8f3ec: pacibsp
fffffff008a8f3f0: sub sp, sp, #0x100
fffffff008a8f3f4: stp x28, x27, [sp, #160]
fffffff008a8f3f8: stp x26, x25, [sp, #176]
fffffff008a8f3fc: stp x24, x23, [sp, #192]
fffffff008a8f400: stp x22, x21, [sp, #208]
fffffff008a8f404: stp x20, x19, [sp, #224]
fffffff008a8f408: stp x29, x30, [sp, #240]
fffffff008a8f40c: add x29, sp, #0xf0
fffffff008a8f410: mov x0, x1
fffffff008a8f414: mrs x8, mpidr_el1
fffffff008a8f418: ands x8, x8, #0xff0000
fffffff008a8f41c: b.eq 0xfffffff008a8f450                ; __ZN22AppleARM64ErrorHandler16_llcErrorHandlerEmyyy+0x68
fffffff008a8f420: mov x9, #0x0
fffffff008a8f424: mov x11, #0x0
fffffff008a8f428: mov x26, #0x0
fffffff008a8f42c: mov x27, #0x0
fffffff008a8f430: mrs x19, s3_4_c15_c0_0
fffffff008a8f434: mrs x10, s3_3_c15_c0_0
fffffff008a8f438: mrs x12, s3_6_c15_c0_0
fffffff008a8f43c: mrs x28, s3_5_c15_c0_5
fffffff008a8f440: mov x25, x10
fffffff008a8f444: mov x21, x12
fffffff008a8f448: mov x24, x28
fffffff008a8f44c: b 0xfffffff008a8f47c                   ; __ZN22AppleARM64ErrorHandler16_llcErrorHandlerEmyyy+0x94
fffffff008a8f450: mov x10, #0x0
fffffff008a8f454: mov x12, #0x0
fffffff008a8f458: mov x28, #0x0
fffffff008a8f45c: mrs x9, s3_4_c15_c0_2
fffffff008a8f460: mrs x11, s3_3_c15_c2_0
fffffff008a8f464: mrs x26, s3_6_c15_c2_0
fffffff008a8f468: mrs x27, s3_5_c15_c0_5
fffffff008a8f46c: mov x19, x9
fffffff008a8f470: mov x25, x11
fffffff008a8f474: mov x21, x26
fffffff008a8f478: mov x24, x27
fffffff008a8f47c: mrs x20, s3_3_c15_c8_0
