fffffff008a8ff00: b.ne 0xfffffff008a8ff3c                ; __ZN22AppleARM64ErrorHandler16_dpcErrorHandlerEmyb+0x94
fffffff008a8ff04: ubfx x10, x1, #6, #43
fffffff008a8ff08: mov w11, #0x2bc
fffffff008a8ff0c: adrp x12, 0xfffffff007431000           ; page @0xfffffff007431000
fffffff008a8ff10: add x12, x12, #0xa9f                   ; STR "AppleEverestErrorHandler.cpp" @0xfffffff007431a9f
fffffff008a8ff14: stp x12, x11, [sp, #48]
fffffff008a8ff18: stp x1, x10, [sp, #32]
fffffff008a8ff1c: cmp w2, #0x0
fffffff008a8ff20: mov w10, #0x45
fffffff008a8ff24: mov w11, #0x50
fffffff008a8ff28: csel x10, x11, x10, ne
fffffff008a8ff2c: stp x10, x0, [sp, #16]
fffffff008a8ff30: adrp x0, 0xfffffff007431000            ; page @0xfffffff007431000
fffffff008a8ff34: add x0, x0, #0xe29                     ; STR ""DPC err (%s%s) on %c-core: FAR=%#lx DPC_ERR_STS=%#llx ErrDet_Info=%#llx" @%s:%d" @0xfffffff007431e29
fffffff008a8ff38: b 0xfffffff008a8ff6c                   ; __ZN22AppleARM64ErrorHandler16_dpcErrorHandlerEmyb+0xc4
fffffff008a8ff3c: mov w10, #0x2c0
fffffff008a8ff40: str x10, [sp, #48]
fffffff008a8ff44: adrp x10, 0xfffffff007431000           ; page @0xfffffff007431000
fffffff008a8ff48: add x10, x10, #0xa9f                   ; STR "AppleEverestErrorHandler.cpp" @0xfffffff007431a9f
fffffff008a8ff4c: stp x1, x10, [sp, #32]
fffffff008a8ff50: cmp w2, #0x0
fffffff008a8ff54: mov w10, #0x45
fffffff008a8ff58: mov w11, #0x50
fffffff008a8ff5c: csel x10, x11, x10, ne
fffffff008a8ff60: stp x10, x0, [sp, #16]
fffffff008a8ff64: adrp x0, 0xfffffff007431000            ; page @0xfffffff007431000
fffffff008a8ff68: add x0, x0, #0xe7a                     ; STR ""DPC err (%s%s) on %c-core: FAR=%#lx DPC_ERR_STS=%#llx" @%s:%d" @0xfffffff007431e7a
fffffff008a8ff6c: stp x8, x9, [sp]
fffffff008a8ff70: bl 0xfffffff008a90124                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x17c
fffffff008a8ff74: bti c
fffffff008a8ff78: b 0xfffffff008a900a4                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xfc
fffffff008a8ff7c: bti c
fffffff008a8ff80: pacibsp
fffffff008a8ff84: stp x29, x30, [sp, #-16]!
fffffff008a8ff88: mov x29, sp
fffffff008a8ff8c: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a8ff90: add x0, x0, #0x7f0                     ; ADDR @0xfffffff00b40c7f0
fffffff008a8ff94: adrp x1, 0xfffffff007431000            ; page @0xfffffff007431000
fffffff008a8ff98: add x1, x1, #0x928                     ; STR "AppleARM64ErrorHandler" @0xfffffff007431928
fffffff008a8ff9c: adrp x2, 0xfffffff007eda000            ; page @0xfffffff007eda000
fffffff008a8ffa0: ldr x2, [x2, #2848]                    ; MEM @0xfffffff007edab20 = 0x100000043f7b20
fffffff008a8ffa4: mov w3, #0x38
fffffff008a8ffa8: bl 0xfffffff008a90094                  ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xec
fffffff008a8ffac: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a8ffb0: add x16, x16, #0x258                   ; ADDR @0xfffffff007eda258
fffffff008a8ffb4: add x16, x16, #0x10                    ; ADDR @0xfffffff007eda268
fffffff008a8ffb8: mov x17, x0
fffffff008a8ffbc: movk x17, #0xcda1, lsl #48
fffffff008a8ffc0: pacda x16, x17
fffffff008a8ffc4: str x16, [x0]                          ; MEM @0xfffffff00b40c7f0
fffffff008a8ffc8: ldp x29, x30, [sp], #16
fffffff008a8ffcc: retab
fffffff008a8ffd0: bti c
fffffff008a8ffd4: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a8ffd8: add x0, x0, #0x7f0                     ; ADDR @0xfffffff00b40c7f0
fffffff008a8ffdc: b 0xfffffff008a900a4                   ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xfc
fffffff008a8ffe0: bti c
fffffff008a8ffe4: adrp x8, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a8ffe8: add x8, x8, #0x7e0                     ; ADDR @0xfffffff00b40c7e0
fffffff008a8ffec: ldr x16, [x8]                          ; MEM @0xfffffff00b40c7e0 = 0x0
fffffff008a8fff0: cbz x16, 0xfffffff008a8fffc            ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x54
fffffff008a8fff4: mov x17, #0xe4fe
fffffff008a8fff8: braa x16, x17
fffffff008a8fffc: mov w0, #0x0
fffffff008a90000: ret
fffffff008a90004: bti c
fffffff008a90008: adrp x8, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a9000c: add x8, x8, #0x718                     ; ADDR @0xfffffff00b40c718
fffffff008a90010: add x0, x8, #0x10                      ; STR "com.apple.AppleARM64ErrorHandler" @0xfffffff00b40c728
fffffff008a90014: ret
fffffff008a90018: bti c
fffffff008a9001c: adrp x8, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a90020: add x8, x8, #0x718                     ; ADDR @0xfffffff00b40c718
fffffff008a90024: add x0, x8, #0x50                      ; STR "1.0.0d1" @0xfffffff00b40c768
fffffff008a90028: ret
fffffff008a9002c: bti c
fffffff008a90030: adrp x8, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a90034: add x8, x8, #0x718                     ; ADDR @0xfffffff00b40c718
fffffff008a90038: ldr w0, [x8, #12]                      ; MEM @0xfffffff00b40c724 = 0x2e6d6f63ffffffff
fffffff008a9003c: ret
fffffff008a90040: bti c
fffffff008a90044: adrp x8, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a90048: add x8, x8, #0x7e8                     ; ADDR @0xfffffff00b40c7e8
fffffff008a9004c: ldr x16, [x8]                          ; MEM @0xfffffff00b40c7e8 = 0x0
fffffff008a90050: cbz x16, 0xfffffff008a9005c            ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0xb4
fffffff008a90054: mov x17, #0xe4fe
fffffff008a90058: braa x16, x17
fffffff008a9005c: mov w0, #0x0
fffffff008a90060: ret
fffffff008a90064: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90068: add x17, x17, #0xaa8                   ; ADDR @0xfffffff007edaaa8
fffffff008a9006c: ldr x16, [x17]                         ; MEM @0xfffffff007edaaa8 = 0x8011000003e521f4
fffffff008a90070: braa x16, x17
fffffff008a90074: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90078: add x17, x17, #0xab0                   ; ADDR @0xfffffff007edaab0
fffffff008a9007c: ldr x16, [x17]                         ; MEM @0xfffffff007edaab0 = 0x8011000003e52190
fffffff008a90080: braa x16, x17
fffffff008a90084: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90088: add x17, x17, #0xab8                   ; ADDR @0xfffffff007edaab8
fffffff008a9008c: ldr x16, [x17]                         ; MEM @0xfffffff007edaab8 = 0x8011000003fd0350
fffffff008a90090: braa x16, x17
fffffff008a90094: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90098: add x17, x17, #0xac0                   ; ADDR @0xfffffff007edaac0
fffffff008a9009c: ldr x16, [x17]                         ; MEM @0xfffffff007edaac0 = 0x8011000003e4eb4c
fffffff008a900a0: braa x16, x17
fffffff008a900a4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900a8: add x17, x17, #0xac8                   ; ADDR @0xfffffff007edaac8
fffffff008a900ac: ldr x16, [x17]                         ; MEM @0xfffffff007edaac8 = 0x8011000003e4f6d4
fffffff008a900b0: braa x16, x17
fffffff008a900b4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900b8: add x17, x17, #0xad0                   ; ADDR @0xfffffff007edaad0
fffffff008a900bc: ldr x16, [x17]                         ; MEM @0xfffffff007edaad0 = 0x8011000003ec3b00
fffffff008a900c0: braa x16, x17
fffffff008a900c4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900c8: add x17, x17, #0xad8                   ; ADDR @0xfffffff007edaad8
fffffff008a900cc: ldr x16, [x17]                         ; MEM @0xfffffff007edaad8 = 0x8011000003e4ecf4
fffffff008a900d0: braa x16, x17
fffffff008a900d4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900d8: add x17, x17, #0xae0                   ; ADDR @0xfffffff007edaae0
fffffff008a900dc: ldr x16, [x17]                         ; MEM @0xfffffff007edaae0 = 0x80110000014a68f0
fffffff008a900e0: braa x16, x17
fffffff008a900e4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900e8: add x17, x17, #0xae8                   ; ADDR @0xfffffff007edaae8
fffffff008a900ec: ldr x16, [x17]                         ; MEM @0xfffffff007edaae8 = 0x80110000014a6960
fffffff008a900f0: braa x16, x17
fffffff008a900f4: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a900f8: add x17, x17, #0xaf0                   ; STR "d" @0xfffffff007edaaf0
fffffff008a900fc: ldr x16, [x17]                         ; MEM @0xfffffff007edaaf0 = 0x8011000003e50064
fffffff008a90100: braa x16, x17
fffffff008a90104: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90108: add x17, x17, #0xaf8                   ; ADDR @0xfffffff007edaaf8
fffffff008a9010c: ldr x16, [x17]                         ; MEM @0xfffffff007edaaf8 = 0x8011000003975cc4
fffffff008a90110: braa x16, x17
fffffff008a90114: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90118: add x17, x17, #0xb00                   ; ADDR @0xfffffff007edab00
fffffff008a9011c: ldr x16, [x17]                         ; MEM @0xfffffff007edab00 = 0x8011000003fd088c
fffffff008a90120: braa x16, x17
fffffff008a90124: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90128: add x17, x17, #0xb08                   ; STR "`a" @0xfffffff007edab08
fffffff008a9012c: ldr x16, [x17]                         ; MEM @0xfffffff007edab08 = 0x8011000004006160
fffffff008a90130: braa x16, x17
fffffff008a90134: adrp x17, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a90138: add x17, x17, #0xb10                   ; ADDR @0xfffffff007edab10
fffffff008a9013c: ldr x16, [x17]                         ; MEM @0xfffffff007edab10 = 0x8011000003d2788c
fffffff008a90140: braa x16, x17
fffffff008a90150: bti c
fffffff008a90154: pacibsp
fffffff008a90158: stp x29, x30, [sp, #-16]!
fffffff008a9015c: mov x29, sp
fffffff008a90160: adrp x1, 0xfffffff007432000            ; page @0xfffffff007432000
fffffff008a90164: add x1, x1, #0xe18                     ; STR "AppleFAN53740" @0xfffffff007432e18
fffffff008a90168: adrp x2, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a9016c: ldr x2, [x2, #928]                     ; MEM @0xfffffff007edb3a0 = 0x10000004364758
fffffff008a90170: mov w3, #0xb0
fffffff008a90174: bl 0xfffffff008a916c4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4b4
fffffff008a90178: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a9017c: add x16, x16, #0xb0                    ; ADDR @0xfffffff007edb0b0
fffffff008a90180: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb0c0
fffffff008a90184: mov x17, x0
fffffff008a90188: movk x17, #0xcda1, lsl #48
fffffff008a9018c: pacda x16, x17
fffffff008a90190: str x16, [x0]
fffffff008a90194: ldp x29, x30, [sp], #16
fffffff008a90198: retab
fffffff008a9019c: bti c
fffffff008a901a0: b 0xfffffff008a916d4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4c4
fffffff008a901a4: bti c
fffffff008a901a8: pacibsp
fffffff008a901ac: stp x29, x30, [sp, #-16]!
fffffff008a901b0: mov x29, sp
fffffff008a901b4: bl 0xfffffff008a91744                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x534
fffffff008a901b8: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a901bc: add x16, x16, #0xb58                   ; ADDR @0xfffffff007edab58
fffffff008a901c0: add x16, x16, #0x10                    ; ADDR @0xfffffff007edab68
fffffff008a901c4: mov x17, x0
fffffff008a901c8: movk x17, #0xcda1, lsl #48
fffffff008a901cc: pacda x16, x17
fffffff008a901d0: str x16, [x0]
fffffff008a901d4: ldp x29, x30, [sp], #16
fffffff008a901d8: retab
fffffff008a901dc: bti c
fffffff008a901e0: pacibsp
fffffff008a901e4: stp x29, x30, [sp, #-16]!
fffffff008a901e8: mov x29, sp
fffffff008a901ec: bl 0xfffffff008a91744                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x534
fffffff008a901f0: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a901f4: add x16, x16, #0xb58                   ; ADDR @0xfffffff007edab58
fffffff008a901f8: add x16, x16, #0x10                    ; ADDR @0xfffffff007edab68
fffffff008a901fc: mov x17, x0
fffffff008a90200: movk x17, #0xcda1, lsl #48
fffffff008a90204: pacda x16, x17
fffffff008a90208: str x16, [x0]
fffffff008a9020c: ldp x29, x30, [sp], #16
fffffff008a90210: retab
fffffff008a90214: bti c
fffffff008a90218: b 0xfffffff008a91754                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x544
fffffff008a9021c: bti c
fffffff008a90220: b 0xfffffff008a91754                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x544
fffffff008a90224: bti c
fffffff008a90228: pacibsp
fffffff008a9022c: stp x20, x19, [sp, #-32]!
fffffff008a90230: stp x29, x30, [sp, #16]
fffffff008a90234: add x29, sp, #0x10
fffffff008a90238: mov x19, x0
fffffff008a9023c: bl 0xfffffff008a91754                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x544
fffffff008a90240: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90244: add x0, x0, #0x288                     ; ADDR @0xfffffff007edb288
fffffff008a90248: mov x1, x19
fffffff008a9024c: mov w2, #0xb0
fffffff008a90250: ldp x29, x30, [sp, #16]
fffffff008a90254: ldp x20, x19, [sp], #32
fffffff008a90258: autibsp
fffffff008a9025c: eor x16, x30, x30, lsl #1
fffffff008a90260: tbz x16, #62, 0xfffffff008a90268
fffffff008a90264: brk #0xc471
fffffff008a90268: b 0xfffffff008a916a4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x494
fffffff008a9026c: bti c
fffffff008a90270: mov x2, x1
fffffff008a90274: mov x1, x0
fffffff008a90278: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a9027c: add x0, x0, #0x288                     ; ADDR @0xfffffff007edb288
fffffff008a90280: b 0xfffffff008a916a4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x494
fffffff008a90284: bti c
fffffff008a90288: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a9028c: add x0, x0, #0x900                     ; ADDR @0xfffffff00b40c900
fffffff008a90290: ret
fffffff008a90294: bti c
fffffff008a90298: pacibsp
fffffff008a9029c: stp x29, x30, [sp, #-16]!
fffffff008a902a0: mov x29, sp
fffffff008a902a4: adrp x1, 0xfffffff007432000            ; page @0xfffffff007432000
fffffff008a902a8: add x1, x1, #0xe18                     ; STR "AppleFAN53740" @0xfffffff007432e18
fffffff008a902ac: adrp x2, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a902b0: ldr x2, [x2, #928]                     ; MEM @0xfffffff007edb3a0 = 0x10000004364758
fffffff008a902b4: mov w3, #0xb0
fffffff008a902b8: bl 0xfffffff008a916c4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4b4
fffffff008a902bc: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a902c0: add x16, x16, #0xb0                    ; ADDR @0xfffffff007edb0b0
fffffff008a902c4: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb0c0
fffffff008a902c8: mov x17, x0
fffffff008a902cc: movk x17, #0xcda1, lsl #48
fffffff008a902d0: pacda x16, x17
fffffff008a902d4: str x16, [x0]                          ; MEM @0xfffffff00b40c900
fffffff008a902d8: ldp x29, x30, [sp], #16
fffffff008a902dc: retab
fffffff008a902e0: bti c
fffffff008a902e4: pacibsp
fffffff008a902e8: stp x20, x19, [sp, #-32]!
fffffff008a902ec: stp x29, x30, [sp, #16]
fffffff008a902f0: add x29, sp, #0x10
fffffff008a902f4: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a902f8: add x0, x0, #0x288                     ; ADDR @0xfffffff007edb288
fffffff008a902fc: mov w1, #0xb0
fffffff008a90300: bl 0xfffffff008a916b4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4a4
fffffff008a90304: mov x19, x0
fffffff008a90308: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a9030c: add x20, x20, #0x900                   ; ADDR @0xfffffff00b40c900
fffffff008a90310: mov x1, x20
fffffff008a90314: bl 0xfffffff008a91744                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x534
fffffff008a90318: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a9031c: add x16, x16, #0xb58                   ; ADDR @0xfffffff007edab58
fffffff008a90320: add x16, x16, #0x10                    ; ADDR @0xfffffff007edab68
fffffff008a90324: mov x17, x0
fffffff008a90328: movk x17, #0xcda1, lsl #48
fffffff008a9032c: pacda x16, x17
fffffff008a90330: str x16, [x0]                          ; MEM @0xfffffff007edb288
fffffff008a90334: mov x0, x20
fffffff008a90338: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a9033c: mov x0, x19
fffffff008a90340: ldp x29, x30, [sp, #16]
fffffff008a90344: ldp x20, x19, [sp], #32
fffffff008a90348: retab
fffffff008a9034c: bti c
fffffff008a90350: mov x1, x0
fffffff008a90354: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90358: add x0, x0, #0x288                     ; ADDR @0xfffffff007edb288
fffffff008a9035c: b 0xfffffff008a916b4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4a4
fffffff008a90360: bti c
fffffff008a90364: pacibsp
fffffff008a90368: stp x20, x19, [sp, #-32]!
fffffff008a9036c: stp x29, x30, [sp, #16]
fffffff008a90370: add x29, sp, #0x10
fffffff008a90374: mov x19, x0
fffffff008a90378: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a9037c: add x20, x20, #0x900                   ; ADDR @0xfffffff00b40c900
fffffff008a90380: mov x1, x20
fffffff008a90384: bl 0xfffffff008a91744                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x534
fffffff008a90388: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a9038c: add x16, x16, #0xb58                   ; ADDR @0xfffffff007edab58
fffffff008a90390: add x16, x16, #0x10                    ; ADDR @0xfffffff007edab68
fffffff008a90394: mov x17, x0
fffffff008a90398: movk x17, #0xcda1, lsl #48
fffffff008a9039c: pacda x16, x17
fffffff008a903a0: str x16, [x0]                          ; MEM @0xfffffff007edb288
fffffff008a903a4: mov x0, x20
fffffff008a903a8: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a903ac: mov x0, x19
fffffff008a903b0: ldp x29, x30, [sp, #16]
fffffff008a903b4: ldp x20, x19, [sp], #32
fffffff008a903b8: retab
fffffff008a903bc: bti c
fffffff008a903c0: pacibsp
fffffff008a903c4: stp x20, x19, [sp, #-32]!
fffffff008a903c8: stp x29, x30, [sp, #16]
fffffff008a903cc: add x29, sp, #0x10
fffffff008a903d0: mov x19, x0
fffffff008a903d4: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a903d8: add x20, x20, #0x900                   ; ADDR @0xfffffff00b40c900
fffffff008a903dc: mov x1, x20
fffffff008a903e0: bl 0xfffffff008a91744                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x534
fffffff008a903e4: adrp x16, 0xfffffff007eda000           ; page @0xfffffff007eda000
fffffff008a903e8: add x16, x16, #0xb58                   ; ADDR @0xfffffff007edab58
fffffff008a903ec: add x16, x16, #0x10                    ; ADDR @0xfffffff007edab68
fffffff008a903f0: mov x17, x0
fffffff008a903f4: movk x17, #0xcda1, lsl #48
fffffff008a903f8: pacda x16, x17
fffffff008a903fc: str x16, [x0]                          ; MEM @0xfffffff007edb288
fffffff008a90400: mov x0, x20
fffffff008a90404: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a90408: mov x0, x19
fffffff008a9040c: ldp x29, x30, [sp, #16]
fffffff008a90410: ldp x20, x19, [sp], #32
fffffff008a90414: retab
fffffff008a90418: bti c
fffffff008a9041c: pacibsp
fffffff008a90420: stp x20, x19, [sp, #-32]!
fffffff008a90424: stp x29, x30, [sp, #16]
fffffff008a90428: add x29, sp, #0x10
fffffff008a9042c: mov x19, x1
fffffff008a90430: mov x20, x0
fffffff008a90434: ldr x1, [x0, #144]                     ; MEM @0xfffffff007edb318 = 0x8011000003e52190
fffffff008a90438: cbz x1, 0xfffffff008a90460             ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x4b8
fffffff008a9043c: ldr x0, [x20, #136]                    ; MEM @0xfffffff007edb310 = 0x8011000003e521f4
fffffff008a90440: cbz x0, 0xfffffff008a90460             ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x4b8
fffffff008a90444: ldr x16, [x0]
fffffff008a90448: mov x17, x0
fffffff008a9044c: movk x17, #0xcda1, lsl #48
fffffff008a90450: autda x16, x17
fffffff008a90454: ldr x8, [x16, #168]!
fffffff008a90458: movk x16, #0xa255, lsl #48
fffffff008a9045c: blraa x8, x16
fffffff008a90460: adrp x8, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90464: ldr x8, [x8, #944]                     ; MEM @0xfffffff007edb3b0 = 0x10000000d8d208
fffffff008a90468: add x2, x8, #0x2c8
fffffff008a9046c: ldr x16, [x8, #712]
fffffff008a90470: mov x0, x20
fffffff008a90474: mov x1, x19
fffffff008a90478: ldp x29, x30, [sp, #16]
fffffff008a9047c: ldp x20, x19, [sp], #32
fffffff008a90480: autibsp
fffffff008a90484: eor x17, x30, x30, lsl #1
fffffff008a90488: tbz x17, #62, 0xfffffff008a90490
fffffff008a9048c: brk #0xc471
fffffff008a90490: mov x17, x2
fffffff008a90494: movk x17, #0xb085, lsl #48
fffffff008a90498: braa x16, x17
fffffff008a9049c: bti c
fffffff008a904a0: pacibsp
fffffff008a904a4: stp x20, x19, [sp, #-32]!
fffffff008a904a8: stp x29, x30, [sp, #16]
fffffff008a904ac: add x29, sp, #0x10
fffffff008a904b0: mov x19, x0
fffffff008a904b4: ldr x0, [x0, #160]                     ; MEM @0xfffffff007edb328 = 0x8011000003e4f6d4
fffffff008a904b8: cbz x0, 0xfffffff008a904d8             ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x530
fffffff008a904bc: ldr x16, [x0]
fffffff008a904c0: mov x17, x0
fffffff008a904c4: movk x17, #0xcda1, lsl #48
fffffff008a904c8: autda x16, x17
fffffff008a904cc: ldr x8, [x16, #40]!
fffffff008a904d0: movk x16, #0x3a87, lsl #48
fffffff008a904d4: blraa x8, x16
fffffff008a904d8: str xzr, [x19, #160]                   ; MEM @0xfffffff007edb328
fffffff008a904dc: ldr x0, [x19, #144]                    ; MEM @0xfffffff007edb318 = 0x8011000003e52190
fffffff008a904e0: cbz x0, 0xfffffff008a90500             ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x558
fffffff008a904e4: ldr x16, [x0]
fffffff008a904e8: mov x17, x0
fffffff008a904ec: movk x17, #0xcda1, lsl #48
fffffff008a904f0: autda x16, x17
fffffff008a904f4: ldr x8, [x16, #40]!
fffffff008a904f8: movk x16, #0x3a87, lsl #48
fffffff008a904fc: blraa x8, x16
fffffff008a90500: str xzr, [x19, #144]                   ; MEM @0xfffffff007edb318
fffffff008a90504: ldr x0, [x19, #136]                    ; MEM @0xfffffff007edb310 = 0x8011000003e521f4
fffffff008a90508: cbz x0, 0xfffffff008a90528             ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x580
fffffff008a9050c: ldr x16, [x0]
fffffff008a90510: mov x17, x0
fffffff008a90514: movk x17, #0xcda1, lsl #48
fffffff008a90518: autda x16, x17
fffffff008a9051c: ldr x8, [x16, #40]!
fffffff008a90520: movk x16, #0x3a87, lsl #48
fffffff008a90524: blraa x8, x16
fffffff008a90528: str xzr, [x19, #136]                   ; MEM @0xfffffff007edb310
fffffff008a9052c: adrp x1, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90530: ldr x1, [x1, #944]                     ; MEM @0xfffffff007edb3b0 = 0x10000000d8d208
fffffff008a90534: ldr x16, [x1, #128]!
fffffff008a90538: mov x0, x19
fffffff008a9053c: ldp x29, x30, [sp, #16]
fffffff008a90540: ldp x20, x19, [sp], #32
fffffff008a90544: autibsp
fffffff008a90548: eor x17, x30, x30, lsl #1
fffffff008a9054c: tbz x17, #62, 0xfffffff008a90554
fffffff008a90550: brk #0xc471
fffffff008a90554: mov x17, x1
fffffff008a90558: movk x17, #0xedc5, lsl #48
fffffff008a9055c: braa x16, x17
fffffff008a90560: bti c
fffffff008a90564: mov x1, x0
fffffff008a90568: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a9056c: add x0, x0, #0x2c8                     ; ADDR @0xfffffff007edb2c8
fffffff008a90570: b 0xfffffff008a916b4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4a4
fffffff008a90574: bti c
fffffff008a90578: pacibsp
fffffff008a9057c: stp x20, x19, [sp, #-32]!
fffffff008a90580: stp x29, x30, [sp, #16]
fffffff008a90584: add x29, sp, #0x10
fffffff008a90588: mov x19, x0
fffffff008a9058c: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a90590: add x20, x20, #0x928                   ; ADDR @0xfffffff00b40c928
fffffff008a90594: mov x1, x20
fffffff008a90598: bl 0xfffffff008a91724                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x514
fffffff008a9059c: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a905a0: add x16, x16, #0x148                   ; ADDR @0xfffffff007edb148
fffffff008a905a4: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb158
fffffff008a905a8: mov x17, x0
fffffff008a905ac: movk x17, #0xcda1, lsl #48
fffffff008a905b0: pacda x16, x17
fffffff008a905b4: str x16, [x0]                          ; MEM @0xfffffff007edb2c8
fffffff008a905b8: mov x0, x20
fffffff008a905bc: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a905c0: mov x0, x19
fffffff008a905c4: ldp x29, x30, [sp, #16]
fffffff008a905c8: ldp x20, x19, [sp], #32
fffffff008a905cc: retab
fffffff008a905d0: bti c
fffffff008a905d4: sub w8, w1, #0x1                       ; ADDR @0xfffffff00b40c927
fffffff008a905d8: cmp w8, #0x2
fffffff008a905dc: b.hi 0xfffffff008a90640                ; AppleARM64ErrorHandler::AppleARM64ErrorHandler+0x698
fffffff008a905e0: ubfiz x8, x8, #3, #32
fffffff008a905e4: adrp x9, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a905e8: add x9, x9, #0x270                     ; ADDR @0xfffffff007edb270
fffffff008a905ec: cmp x8, w8, sxtw
fffffff008a905f0: add x10, x9, w8, sxtw
fffffff008a905f4: add x16, x9, x8
fffffff008a905f8: movk x16, #0x2bad, lsl #48
fffffff008a905fc: csel x10, x10, x16, eq
fffffff008a90600: ldr x1, [x10]
fffffff008a90604: ldr x0, [x0, #144]                     ; MEM @0xfffffff007edb358 = 0x80110000014a6960
fffffff008a90608: mov w2, w2
fffffff008a9060c: mov w3, w3
fffffff008a90610: ldr x16, [x0]
fffffff008a90614: mov x17, x0
fffffff008a90618: movk x17, #0xcda1, lsl #48
fffffff008a9061c: autda x16, x17
fffffff008a90620: ldr x8, [x16, #232]!
fffffff008a90624: mov x6, x16
fffffff008a90628: mov x16, x8
fffffff008a9062c: mov x4, #0x0
fffffff008a90630: mov x5, #0x0
fffffff008a90634: mov x17, x6
fffffff008a90638: movk x17, #0xf9ff, lsl #48
fffffff008a9063c: braa x16, x17
fffffff008a90640: mov w0, #0x2e6
fffffff008a90644: movk w0, #0xe000, lsl #16
fffffff008a90648: ret
fffffff008a9064c: bti c
fffffff008a90650: pacibsp
fffffff008a90654: sub sp, sp, #0x20
fffffff008a90658: stp x29, x30, [sp, #16]
fffffff008a9065c: add x29, sp, #0x10
fffffff008a90660: mov x4, x3
fffffff008a90664: mov x5, x2
fffffff008a90668: sturb w1, [x29, #-1]
fffffff008a9066c: ldr x0, [x0, #152]
fffffff008a90670: ldr x16, [x0]
fffffff008a90674: mov x17, x0
fffffff008a90678: movk x17, #0xcda1, lsl #48
fffffff008a9067c: autda x16, x17
fffffff008a90680: mov x17, #0x560
fffffff008a90684: add x16, x16, x17
fffffff008a90688: ldr x8, [x16]
fffffff008a9068c: sub x3, x29, #0x1
fffffff008a90690: mov w1, #0x2
fffffff008a90694: mov w2, #0x1
fffffff008a90698: movk x16, #0x4ebf, lsl #48
fffffff008a9069c: blraa x8, x16
fffffff008a906a0: ldp x29, x30, [sp, #16]
fffffff008a906a4: add sp, sp, #0x20
fffffff008a906a8: retab
fffffff008a906ac: bti c
fffffff008a906b0: sub w8, w1, #0x314
fffffff008a906b4: mov w9, #0x851f
fffffff008a906b8: movk w9, #0x51eb, lsl #16
fffffff008a906bc: umull x8, w8, w9
fffffff008a906c0: lsr x8, x8, #35
fffffff008a906c4: add w8, w8, #0xf
fffffff008a906c8: and w0, w8, #0xff
fffffff008a906cc: ret
fffffff008a906d0: bti c
fffffff008a906d4: sub w8, w1, #0x24c
fffffff008a906d8: mov w9, #0x851f
fffffff008a906dc: movk w9, #0x51eb, lsl #16
fffffff008a906e0: umull x8, w8, w9
fffffff008a906e4: lsr x8, x8, #35
fffffff008a906e8: add w8, w8, #0xf
fffffff008a906ec: and w0, w8, #0xff
fffffff008a906f0: ret
fffffff008a906f4: bti c
fffffff008a906f8: sub w8, w1, #0x19a
fffffff008a906fc: mov w9, #0x56bf
fffffff008a90700: movk w9, #0xecf, lsl #16
fffffff008a90704: umull x9, w8, w9
fffffff008a90708: lsr x9, x9, #32
fffffff008a9070c: sub w8, w8, w9
fffffff008a90710: add w8, w9, w8, lsr #1
fffffff008a90714: ubfx w0, w8, #6, #8
fffffff008a90718: ret
fffffff008a9071c: bti c
fffffff008a90720: pacibsp
fffffff008a90724: sub sp, sp, #0x20
fffffff008a90728: stp x29, x30, [sp, #16]
fffffff008a9072c: add x29, sp, #0x10
fffffff008a90730: mov x4, x3
fffffff008a90734: mov x5, x2
fffffff008a90738: sturb w1, [x29, #-1]
fffffff008a9073c: ldr x0, [x0, #152]
fffffff008a90740: ldr x16, [x0]
fffffff008a90744: mov x17, x0
fffffff008a90748: movk x17, #0xcda1, lsl #48
fffffff008a9074c: autda x16, x17
fffffff008a90750: mov x17, #0x560
fffffff008a90754: add x16, x16, x17
fffffff008a90758: ldr x8, [x16]
fffffff008a9075c: sub x3, x29, #0x1
fffffff008a90760: mov w1, #0x1
fffffff008a90764: mov w2, #0x1
fffffff008a90768: movk x16, #0x4ebf, lsl #48
fffffff008a9076c: blraa x8, x16
fffffff008a90770: ldp x29, x30, [sp, #16]
fffffff008a90774: add sp, sp, #0x20
fffffff008a90778: retab
fffffff008a9077c: bti c
fffffff008a90780: pacibsp
fffffff008a90784: stp x29, x30, [sp, #-16]!
fffffff008a90788: mov x29, sp
fffffff008a9078c: adrp x1, 0xfffffff007432000            ; page @0xfffffff007432000
fffffff008a90790: add x1, x1, #0xf57                     ; STR "AppleFAN53740VoltageFunction" @0xfffffff007432f57
fffffff008a90794: adrp x2, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90798: ldr x2, [x2, #904]                     ; MEM @0xfffffff007edb388 = 0x100000043f7b20
fffffff008a9079c: mov w3, #0x38
fffffff008a907a0: bl 0xfffffff008a916c4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4b4
fffffff008a907a4: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a907a8: add x16, x16, #0x1e8                   ; ADDR @0xfffffff007edb1e8
fffffff008a907ac: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb1f8
fffffff008a907b0: mov x17, x0
fffffff008a907b4: movk x17, #0xcda1, lsl #48
fffffff008a907b8: pacda x16, x17
fffffff008a907bc: str x16, [x0]
fffffff008a907c0: ldp x29, x30, [sp], #16
fffffff008a907c4: retab
fffffff008a907c8: bti c
fffffff008a907cc: b 0xfffffff008a916d4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4c4
fffffff008a907d0: bti c
fffffff008a907d4: pacibsp
fffffff008a907d8: stp x29, x30, [sp, #-16]!
fffffff008a907dc: mov x29, sp
fffffff008a907e0: bl 0xfffffff008a91724                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x514
fffffff008a907e4: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a907e8: add x16, x16, #0x148                   ; ADDR @0xfffffff007edb148
fffffff008a907ec: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb158
fffffff008a907f0: mov x17, x0
fffffff008a907f4: movk x17, #0xcda1, lsl #48
fffffff008a907f8: pacda x16, x17
fffffff008a907fc: str x16, [x0]
fffffff008a90800: ldp x29, x30, [sp], #16
fffffff008a90804: retab
fffffff008a90808: bti c
fffffff008a9080c: pacibsp
fffffff008a90810: stp x29, x30, [sp, #-16]!
fffffff008a90814: mov x29, sp
fffffff008a90818: bl 0xfffffff008a91724                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x514
fffffff008a9081c: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a90820: add x16, x16, #0x148                   ; ADDR @0xfffffff007edb148
fffffff008a90824: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb158
fffffff008a90828: mov x17, x0
fffffff008a9082c: movk x17, #0xcda1, lsl #48
fffffff008a90830: pacda x16, x17
fffffff008a90834: str x16, [x0]
fffffff008a90838: ldp x29, x30, [sp], #16
fffffff008a9083c: retab
fffffff008a90840: bti c
fffffff008a90844: b 0xfffffff008a91734                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x524
fffffff008a90848: bti c
fffffff008a9084c: b 0xfffffff008a91734                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x524
fffffff008a90850: bti c
fffffff008a90854: pacibsp
fffffff008a90858: stp x20, x19, [sp, #-32]!
fffffff008a9085c: stp x29, x30, [sp, #16]
fffffff008a90860: add x29, sp, #0x10
fffffff008a90864: mov x19, x0
fffffff008a90868: bl 0xfffffff008a91734                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x524
fffffff008a9086c: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90870: add x0, x0, #0x2c8                     ; ADDR @0xfffffff007edb2c8
fffffff008a90874: mov x1, x19
fffffff008a90878: mov w2, #0x38
fffffff008a9087c: ldp x29, x30, [sp, #16]
fffffff008a90880: ldp x20, x19, [sp], #32
fffffff008a90884: autibsp
fffffff008a90888: eor x16, x30, x30, lsl #1
fffffff008a9088c: tbz x16, #62, 0xfffffff008a90894
fffffff008a90890: brk #0xc471
fffffff008a90894: b 0xfffffff008a916a4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x494
fffffff008a90898: bti c
fffffff008a9089c: mov x2, x1
fffffff008a908a0: mov x1, x0
fffffff008a908a4: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a908a8: add x0, x0, #0x2c8                     ; ADDR @0xfffffff007edb2c8
fffffff008a908ac: b 0xfffffff008a916a4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x494
fffffff008a908b0: bti c
fffffff008a908b4: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a908b8: add x0, x0, #0x928                     ; ADDR @0xfffffff00b40c928
fffffff008a908bc: ret
fffffff008a908c0: bti c
fffffff008a908c4: pacibsp
fffffff008a908c8: stp x29, x30, [sp, #-16]!
fffffff008a908cc: mov x29, sp
fffffff008a908d0: adrp x1, 0xfffffff007432000            ; page @0xfffffff007432000
fffffff008a908d4: add x1, x1, #0xf57                     ; STR "AppleFAN53740VoltageFunction" @0xfffffff007432f57
fffffff008a908d8: adrp x2, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a908dc: ldr x2, [x2, #904]                     ; MEM @0xfffffff007edb388 = 0x100000043f7b20
fffffff008a908e0: mov w3, #0x38
fffffff008a908e4: bl 0xfffffff008a916c4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4b4
fffffff008a908e8: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a908ec: add x16, x16, #0x1e8                   ; ADDR @0xfffffff007edb1e8
fffffff008a908f0: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb1f8
fffffff008a908f4: mov x17, x0
fffffff008a908f8: movk x17, #0xcda1, lsl #48
fffffff008a908fc: pacda x16, x17
fffffff008a90900: str x16, [x0]                          ; MEM @0xfffffff00b40c928
fffffff008a90904: ldp x29, x30, [sp], #16
fffffff008a90908: retab
fffffff008a9090c: bti c
fffffff008a90910: pacibsp
fffffff008a90914: stp x20, x19, [sp, #-32]!
fffffff008a90918: stp x29, x30, [sp, #16]
fffffff008a9091c: add x29, sp, #0x10
fffffff008a90920: adrp x0, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90924: add x0, x0, #0x2c8                     ; ADDR @0xfffffff007edb2c8
fffffff008a90928: mov w1, #0x38
fffffff008a9092c: bl 0xfffffff008a916b4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4a4
fffffff008a90930: mov x19, x0
fffffff008a90934: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a90938: add x20, x20, #0x928                   ; ADDR @0xfffffff00b40c928
fffffff008a9093c: mov x1, x20
fffffff008a90940: bl 0xfffffff008a91724                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x514
fffffff008a90944: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a90948: add x16, x16, #0x148                   ; ADDR @0xfffffff007edb148
fffffff008a9094c: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb158
fffffff008a90950: mov x17, x0
fffffff008a90954: movk x17, #0xcda1, lsl #48
fffffff008a90958: pacda x16, x17
fffffff008a9095c: str x16, [x0]                          ; MEM @0xfffffff007edb2c8
fffffff008a90960: mov x0, x20
fffffff008a90964: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a90968: mov x0, x19
fffffff008a9096c: ldp x29, x30, [sp, #16]
fffffff008a90970: ldp x20, x19, [sp], #32
fffffff008a90974: retab
fffffff008a90978: bti c
fffffff008a9097c: pacibsp
fffffff008a90980: stp x20, x19, [sp, #-32]!
fffffff008a90984: stp x29, x30, [sp, #16]
fffffff008a90988: add x29, sp, #0x10
fffffff008a9098c: mov x19, x0
fffffff008a90990: adrp x20, 0xfffffff00b40c000           ; page @0xfffffff00b40c000
fffffff008a90994: add x20, x20, #0x928                   ; ADDR @0xfffffff00b40c928
fffffff008a90998: mov x1, x20
fffffff008a9099c: bl 0xfffffff008a91724                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x514
fffffff008a909a0: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a909a4: add x16, x16, #0x148                   ; ADDR @0xfffffff007edb148
fffffff008a909a8: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb158
fffffff008a909ac: mov x17, x0
fffffff008a909b0: movk x17, #0xcda1, lsl #48
fffffff008a909b4: pacda x16, x17
fffffff008a909b8: str x16, [x0]                          ; MEM @0xfffffff007edb2c8
fffffff008a909bc: mov x0, x20
fffffff008a909c0: bl 0xfffffff008a91774                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x564
fffffff008a909c4: mov x0, x19
fffffff008a909c8: ldp x29, x30, [sp, #16]
fffffff008a909cc: ldp x20, x19, [sp], #32
fffffff008a909d0: retab
fffffff008a909d4: bti c
fffffff008a909d8: b 0xfffffff008a916d4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4c4
fffffff008a909dc: bti c
fffffff008a909e0: b 0xfffffff008a916d4                   ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4c4
fffffff008a909e4: bti c
fffffff008a909e8: pacibsp
fffffff008a909ec: stp x29, x30, [sp, #-16]!
fffffff008a909f0: mov x29, sp
fffffff008a909f4: adrp x0, 0xfffffff00b40c000            ; page @0xfffffff00b40c000
fffffff008a909f8: add x0, x0, #0x900                     ; ADDR @0xfffffff00b40c900
fffffff008a909fc: adrp x1, 0xfffffff007432000            ; page @0xfffffff007432000
fffffff008a90a00: add x1, x1, #0xe18                     ; STR "AppleFAN53740" @0xfffffff007432e18
fffffff008a90a04: adrp x2, 0xfffffff007edb000            ; page @0xfffffff007edb000
fffffff008a90a08: ldr x2, [x2, #928]                     ; MEM @0xfffffff007edb3a0 = 0x10000004364758
fffffff008a90a0c: mov w3, #0xb0
fffffff008a90a10: bl 0xfffffff008a916c4                  ; __ZN13AppleFAN5374023selectOutputBypassGatedEjj+0x4b4
fffffff008a90a14: adrp x16, 0xfffffff007edb000           ; page @0xfffffff007edb000
fffffff008a90a18: add x16, x16, #0xb0                    ; ADDR @0xfffffff007edb0b0
fffffff008a90a1c: add x16, x16, #0x10                    ; ADDR @0xfffffff007edb0c0
