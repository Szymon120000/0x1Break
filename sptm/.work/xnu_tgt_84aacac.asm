fffffff0084aa700: mov w23, #0x3
fffffff0084aa704: ldr x16, [x22]
fffffff0084aa708: mov x17, x22
fffffff0084aa70c: movk x17, #0xcda1, lsl #48
fffffff0084aa710: autda x16, x17
fffffff0084aa714: ldr x8, [x16, #40]!
fffffff0084aa718: mov x0, x22
fffffff0084aa71c: movk x16, #0x3a87, lsl #48
fffffff0084aa720: blraa x8, x16
fffffff0084aa724: b 0xfffffff0084aa72c                   ; __ZN16AppleARMBootPerf19locateProfileRegionEPyS0_+0x148
fffffff0084aa728: mov w23, #0x2
fffffff0084aa72c: ldr x16, [x19]
fffffff0084aa730: autda x16, x25
fffffff0084aa734: ldr x8, [x16, #40]!
fffffff0084aa738: mov x0, x19
fffffff0084aa73c: movk x16, #0x3a87, lsl #48
fffffff0084aa740: blraa x8, x16
fffffff0084aa744: mov x0, x23
fffffff0084aa748: ldp x29, x30, [sp, #64]
fffffff0084aa74c: ldp x20, x19, [sp, #48]
fffffff0084aa750: ldp x22, x21, [sp, #32]
fffffff0084aa754: ldp x24, x23, [sp, #16]
fffffff0084aa758: ldp x26, x25, [sp], #80
fffffff0084aa75c: retab
fffffff0084aa760: bti c
fffffff0084aa764: pacibsp
fffffff0084aa768: sub sp, sp, #0x30
fffffff0084aa76c: stp x20, x19, [sp, #16]
fffffff0084aa770: stp x29, x30, [sp, #32]
fffffff0084aa774: add x29, sp, #0x20
fffffff0084aa778: mov x19, x2
fffffff0084aa77c: cmp x2, #0xf
fffffff0084aa780: b.hi 0xfffffff0084aa798                ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x38
fffffff0084aa784: mov w8, #0x10
fffffff0084aa788: stp x19, x8, [sp]
fffffff0084aa78c: adrp x0, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa790: add x0, x0, #0x9f0                     ; DATA __PRELINK_TEXT,__text @0xfffffff0071629f0+0x1569f0
fffffff0084aa794: b 0xfffffff0084aa7ec                   ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x8c
fffffff0084aa798: ldr w8, [x1]
fffffff0084aa79c: mov w9, #0x5243
fffffff0084aa7a0: movk w9, #0x4254, lsl #16
fffffff0084aa7a4: cmp w8, w9
fffffff0084aa7a8: b.ne 0xfffffff0084aa7e0                ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x80
fffffff0084aa7ac: and x8, x19, #0xfffffff8
fffffff0084aa7b0: sub x8, x8, #0x10
fffffff0084aa7b4: mov x9, #0xaaaaaaaaaaaaaaaa
fffffff0084aa7b8: movk x9, #0xaaab
fffffff0084aa7bc: umulh x8, x8, x9
fffffff0084aa7c0: lsr x9, x8, #4
fffffff0084aa7c4: ldr w8, [x1, #4]
fffffff0084aa7c8: cmp w8, w9
fffffff0084aa7cc: b.ls 0xfffffff0084aa804                ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0xa4
fffffff0084aa7d0: stp x8, x9, [sp]
fffffff0084aa7d4: adrp x0, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa7d8: add x0, x0, #0xa6e                     ; DATA __PRELINK_TEXT,__text @0xfffffff007162a6e+0x156a6e
fffffff0084aa7dc: b 0xfffffff0084aa7ec                   ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x8c
fffffff0084aa7e0: str x8, [sp]
fffffff0084aa7e4: adrp x0, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa7e8: add x0, x0, #0xa32                     ; DATA __PRELINK_TEXT,__text @0xfffffff007162a32+0x156a32
fffffff0084aa7ec: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084aa7f0: mov x0, x19
fffffff0084aa7f4: ldp x29, x30, [sp, #32]
fffffff0084aa7f8: ldp x20, x19, [sp, #16]
fffffff0084aa7fc: add sp, sp, #0x30
fffffff0084aa800: retab
fffffff0084aa804: ldr w9, [x1, #8]
fffffff0084aa808: cmp w9, #0x8
fffffff0084aa80c: b.ne 0xfffffff0084aa820                ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0xc0
fffffff0084aa810: mov w9, #0x18
fffffff0084aa814: mov w10, #0x10
fffffff0084aa818: madd w19, w8, w9, w10
fffffff0084aa81c: b 0xfffffff0084aa7f0                   ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x90
fffffff0084aa820: str x9, [sp]
fffffff0084aa824: adrp x0, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa828: add x0, x0, #0xab6                     ; DATA __PRELINK_TEXT,__text @0xfffffff007162ab6+0x156ab6
fffffff0084aa82c: b 0xfffffff0084aa7ec                   ; __ZN16AppleARMBootPerf24getActualProfileDataSizeEPvy+0x8c
fffffff0084aa830: bti c
fffffff0084aa834: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084aa838: bti c
fffffff0084aa83c: pacibsp
fffffff0084aa840: stp x29, x30, [sp, #-16]!
fffffff0084aa844: mov x29, sp
fffffff0084aa848: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084aa84c: add x0, x0, #0xad8                     ; ADDR @0xfffffff00b3fbad8
fffffff0084aa850: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa854: add x1, x1, #0x849                     ; STR "AppleARMBootPerf" @0xfffffff007162849
fffffff0084aa858: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aa85c: ldr x2, [x2, #2016]                    ; MEM @0xfffffff007e137e0 = 0x10000004364758
fffffff0084aa860: mov w3, #0x90
fffffff0084aa864: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084aa868: adrp x16, 0xfffffff007dfb000           ; page @0xfffffff007dfb000
fffffff0084aa86c: add x16, x16, #0xf78                   ; ADDR @0xfffffff007dfbf78
fffffff0084aa870: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfbf88
fffffff0084aa874: mov x17, x0
fffffff0084aa878: movk x17, #0xcda1, lsl #48
fffffff0084aa87c: pacda x16, x17
fffffff0084aa880: str x16, [x0]                          ; MEM @0xfffffff00b3fbad8
fffffff0084aa884: ldp x29, x30, [sp], #16
fffffff0084aa888: retab
fffffff0084aa88c: bti c
fffffff0084aa890: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084aa894: add x0, x0, #0xad8                     ; ADDR @0xfffffff00b3fbad8
fffffff0084aa898: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084aa89c: bti c
fffffff0084aa8a0: pacibsp
fffffff0084aa8a4: stp x29, x30, [sp, #-16]!
fffffff0084aa8a8: mov x29, sp
fffffff0084aa8ac: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa8b0: add x1, x1, #0xb5d                     ; STR "AppleARMFunction" @0xfffffff007162b5d
fffffff0084aa8b4: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aa8b8: ldr x2, [x2, #1984]                    ; MEM @0xfffffff007e137c0 = 0x100000043646b8
fffffff0084aa8bc: mov w3, #0x28
fffffff0084aa8c0: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084aa8c4: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aa8c8: add x16, x16, #0xb0                    ; ADDR @0xfffffff007dfc0b0
fffffff0084aa8cc: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc0c0
fffffff0084aa8d0: mov x17, x0
fffffff0084aa8d4: movk x17, #0xcda1, lsl #48
fffffff0084aa8d8: pacda x16, x17
fffffff0084aa8dc: str x16, [x0]                          ; MEM @0xfffffff00b3fbad8
fffffff0084aa8e0: ldp x29, x30, [sp], #16
fffffff0084aa8e4: retab
fffffff0084aa8e8: bti c
fffffff0084aa8ec: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084aa8f0: bti c
fffffff0084aa8f4: pacibsp
fffffff0084aa8f8: stp x29, x30, [sp, #-16]!
fffffff0084aa8fc: mov x29, sp
fffffff0084aa900: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084aa904: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aa908: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc010
fffffff0084aa90c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc020
fffffff0084aa910: mov x17, x0
fffffff0084aa914: movk x17, #0xcda1, lsl #48
fffffff0084aa918: pacda x16, x17
fffffff0084aa91c: str x16, [x0]                          ; MEM @0xfffffff00b3fbad8
fffffff0084aa920: ldp x29, x30, [sp], #16
fffffff0084aa924: retab
fffffff0084aa928: bti c
fffffff0084aa92c: pacibsp
fffffff0084aa930: stp x29, x30, [sp, #-16]!
fffffff0084aa934: mov x29, sp
fffffff0084aa938: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084aa93c: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aa940: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc010
fffffff0084aa944: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc020
fffffff0084aa948: mov x17, x0
fffffff0084aa94c: movk x17, #0xcda1, lsl #48
fffffff0084aa950: pacda x16, x17
fffffff0084aa954: str x16, [x0]                          ; MEM @0xfffffff00b3fbad8
fffffff0084aa958: ldp x29, x30, [sp], #16
fffffff0084aa95c: retab
fffffff0084aa960: bti c
fffffff0084aa964: b 0xfffffff0084fc7fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084aa968: bti c
fffffff0084aa96c: b 0xfffffff0084fc7fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084aa970: bti c
fffffff0084aa974: pacibsp
fffffff0084aa978: stp x20, x19, [sp, #-32]!
fffffff0084aa97c: stp x29, x30, [sp, #16]
fffffff0084aa980: add x29, sp, #0x10
fffffff0084aa984: mov x19, x0
fffffff0084aa988: bl 0xfffffff0084fc7fc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084aa98c: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084aa990: add x0, x0, #0xbe0                     ; ADDR @0xfffffff007e11be0
fffffff0084aa994: mov x1, x19
fffffff0084aa998: mov w2, #0x28
fffffff0084aa99c: ldp x29, x30, [sp, #16]
fffffff0084aa9a0: ldp x20, x19, [sp], #32
fffffff0084aa9a4: autibsp
fffffff0084aa9a8: eor x16, x30, x30, lsl #1
fffffff0084aa9ac: tbz x16, #62, 0xfffffff0084aa9b4
fffffff0084aa9b0: brk #0xc471
fffffff0084aa9b4: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084aa9b8: bti c
fffffff0084aa9bc: mov x2, x1
fffffff0084aa9c0: mov x1, x0
fffffff0084aa9c4: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084aa9c8: add x0, x0, #0xbe0                     ; ADDR @0xfffffff007e11be0
fffffff0084aa9cc: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084aa9d0: bti c
fffffff0084aa9d4: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084aa9d8: add x0, x0, #0xb20                     ; ADDR @0xfffffff00b3fbb20
fffffff0084aa9dc: ret
fffffff0084aa9e0: bti c
fffffff0084aa9e4: pacibsp
fffffff0084aa9e8: stp x29, x30, [sp, #-16]!
fffffff0084aa9ec: mov x29, sp
fffffff0084aa9f0: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084aa9f4: add x1, x1, #0xb5d                     ; STR "AppleARMFunction" @0xfffffff007162b5d
fffffff0084aa9f8: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aa9fc: ldr x2, [x2, #1984]                    ; MEM @0xfffffff007e137c0 = 0x100000043646b8
fffffff0084aaa00: mov w3, #0x28
fffffff0084aaa04: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084aaa08: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aaa0c: add x16, x16, #0xb0                    ; ADDR @0xfffffff007dfc0b0
fffffff0084aaa10: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc0c0
fffffff0084aaa14: mov x17, x0
fffffff0084aaa18: movk x17, #0xcda1, lsl #48
fffffff0084aaa1c: pacda x16, x17
fffffff0084aaa20: str x16, [x0]                          ; MEM @0xfffffff00b3fbb20
fffffff0084aaa24: ldp x29, x30, [sp], #16
fffffff0084aaa28: retab
fffffff0084aaa2c: bti c
fffffff0084aaa30: pacibsp
fffffff0084aaa34: stp x20, x19, [sp, #-32]!
fffffff0084aaa38: stp x29, x30, [sp, #16]
fffffff0084aaa3c: add x29, sp, #0x10
fffffff0084aaa40: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084aaa44: add x0, x0, #0xbe0                     ; ADDR @0xfffffff007e11be0
fffffff0084aaa48: mov w1, #0x28
fffffff0084aaa4c: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084aaa50: mov x19, x0
fffffff0084aaa54: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084aaa58: add x20, x20, #0xb20                   ; ADDR @0xfffffff00b3fbb20
fffffff0084aaa5c: mov x1, x20
fffffff0084aaa60: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084aaa64: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aaa68: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc010
fffffff0084aaa6c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc020
fffffff0084aaa70: mov x17, x0
fffffff0084aaa74: movk x17, #0xcda1, lsl #48
fffffff0084aaa78: pacda x16, x17
fffffff0084aaa7c: str x16, [x0]                          ; MEM @0xfffffff007e11be0
fffffff0084aaa80: mov x0, x20
fffffff0084aaa84: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084aaa88: mov x0, x19
fffffff0084aaa8c: ldp x29, x30, [sp, #16]
fffffff0084aaa90: ldp x20, x19, [sp], #32
fffffff0084aaa94: retab
fffffff0084aaa98: bti c
fffffff0084aaa9c: mov x1, x0
fffffff0084aaaa0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084aaaa4: add x0, x0, #0xbe0                     ; ADDR @0xfffffff007e11be0
fffffff0084aaaa8: b 0xfffffff0084fc20c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084aaaac: bti c
fffffff0084aaab0: pacibsp
fffffff0084aaab4: stp x20, x19, [sp, #-32]!
fffffff0084aaab8: stp x29, x30, [sp, #16]
fffffff0084aaabc: add x29, sp, #0x10
fffffff0084aaac0: mov x19, x0
fffffff0084aaac4: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084aaac8: add x20, x20, #0xb20                   ; ADDR @0xfffffff00b3fbb20
fffffff0084aaacc: mov x1, x20
fffffff0084aaad0: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084aaad4: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aaad8: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc010
fffffff0084aaadc: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc020
fffffff0084aaae0: mov x17, x0
fffffff0084aaae4: movk x17, #0xcda1, lsl #48
fffffff0084aaae8: pacda x16, x17
fffffff0084aaaec: str x16, [x0]                          ; MEM @0xfffffff007e11be0
fffffff0084aaaf0: mov x0, x20
fffffff0084aaaf4: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084aaaf8: mov x0, x19
fffffff0084aaafc: ldp x29, x30, [sp, #16]
fffffff0084aab00: ldp x20, x19, [sp], #32
fffffff0084aab04: retab
fffffff0084aab08: bti c
fffffff0084aab0c: pacibsp
fffffff0084aab10: stp x20, x19, [sp, #-32]!
fffffff0084aab14: stp x29, x30, [sp, #16]
fffffff0084aab18: add x29, sp, #0x10
fffffff0084aab1c: mov x19, x0
fffffff0084aab20: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084aab24: add x20, x20, #0xb20                   ; ADDR @0xfffffff00b3fbb20
fffffff0084aab28: mov x1, x20
fffffff0084aab2c: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084aab30: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aab34: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc010
fffffff0084aab38: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfc020
fffffff0084aab3c: mov x17, x0
fffffff0084aab40: movk x17, #0xcda1, lsl #48
fffffff0084aab44: pacda x16, x17
fffffff0084aab48: str x16, [x0]                          ; MEM @0xfffffff007e11be0
fffffff0084aab4c: mov x0, x20
fffffff0084aab50: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084aab54: mov x0, x19
fffffff0084aab58: ldp x29, x30, [sp, #16]
fffffff0084aab5c: ldp x20, x19, [sp], #32
fffffff0084aab60: retab
fffffff0084aab64: bti c
fffffff0084aab68: mov w2, #0x0
fffffff0084aab6c: b 0xfffffff0084aab70                   ; AppleARMBootPerf::AppleARMBootPerf+0x30c
fffffff0084aab70: bti c
fffffff0084aab74: mov w8, #0x2bc
fffffff0084aab78: movk w8, #0xe000, lsl #16
fffffff0084aab7c: add w8, w8, #0x6
fffffff0084aab80: cbz x0, 0xfffffff0084aaca4             ; AppleARMBootPerf::AppleARMBootPerf+0x440
fffffff0084aab84: pacibsp
fffffff0084aab88: stp x22, x21, [sp, #-48]!
fffffff0084aab8c: stp x20, x19, [sp, #16]
fffffff0084aab90: stp x29, x30, [sp, #32]
fffffff0084aab94: add x29, sp, #0x20
fffffff0084aab98: mov x19, x1
fffffff0084aab9c: cbz x1, 0xfffffff0084aac94             ; AppleARMBootPerf::AppleARMBootPerf+0x430
fffffff0084aaba0: mov x20, x2
fffffff0084aaba4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aaba8: ldr x8, [x8, #2184]                    ; MEM @0xfffffff007e13888 = 0x10000004362678
fffffff0084aabac: ldr x1, [x8]
fffffff0084aabb0: ldr x16, [x0]                          ; MEM @0xfffffff007e11be0 = 0x0
fffffff0084aabb4: mov x17, x0
fffffff0084aabb8: movk x17, #0xcda1, lsl #48
fffffff0084aabbc: autda x16, x17
fffffff0084aabc0: mov x17, #0x108
fffffff0084aabc4: add x16, x16, x17
fffffff0084aabc8: ldr x8, [x16]
fffffff0084aabcc: movk x16, #0x82eb, lsl #48
fffffff0084aabd0: blraa x8, x16
fffffff0084aabd4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aabd8: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084aabdc: ldr x1, [x8]
fffffff0084aabe0: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084aabe4: cbz x0, 0xfffffff0084aac8c             ; AppleARMBootPerf::AppleARMBootPerf+0x428
fffffff0084aabe8: bl 0xfffffff0084ab698                  ; __ZN16AppleARMFunction23getFunctionParentSymbolEPK6OSData
fffffff0084aabec: mov x21, x0
fffffff0084aabf0: tbz w20, #0, 0xfffffff0084aac2c
fffffff0084aabf4: adrp x8, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084aabf8: ldr x1, [x8, #2840]                    ; MEM @0xfffffff00b3fbb18 = 0x0
fffffff0084aabfc: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aac00: ldr x8, [x8, #2296]                    ; MEM @0xfffffff007e138f8 = 0x10000000d8e5c8
fffffff0084aac04: ldr x8, [x8]
fffffff0084aac08: ldr x2, [x8]
fffffff0084aac0c: ldr x16, [x19]                         ; MEM @0xfffffff00b3fbb20 = 0x0
fffffff0084aac10: mov x17, x19
fffffff0084aac14: movk x17, #0xcda1, lsl #48
fffffff0084aac18: autda x16, x17
fffffff0084aac1c: ldr x8, [x16, #184]!
fffffff0084aac20: mov x0, x19
fffffff0084aac24: movk x16, #0x4578, lsl #48
fffffff0084aac28: blraa x8, x16
fffffff0084aac2c: mov x0, #0x0
fffffff0084aac30: mov w1, #0x0
fffffff0084aac34: bl 0xfffffff0084fc78c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x830
fffffff0084aac38: mov x20, x0
fffffff0084aac3c: ldr x16, [x19]                         ; MEM @0xfffffff00b3fbb20 = 0x0
fffffff0084aac40: mov x17, x19
fffffff0084aac44: movk x17, #0xcda1, lsl #48
fffffff0084aac48: autda x16, x17
fffffff0084aac4c: ldr x8, [x16, #184]!
fffffff0084aac50: mov x0, x19
fffffff0084aac54: mov x1, x21
fffffff0084aac58: mov x2, x20
fffffff0084aac5c: movk x16, #0x4578, lsl #48
fffffff0084aac60: blraa x8, x16
fffffff0084aac64: ldr x16, [x20]
fffffff0084aac68: mov x17, x20
fffffff0084aac6c: movk x17, #0xcda1, lsl #48
fffffff0084aac70: autda x16, x17
fffffff0084aac74: ldr x8, [x16, #40]!
fffffff0084aac78: mov x0, x20
fffffff0084aac7c: movk x16, #0x3a87, lsl #48
fffffff0084aac80: blraa x8, x16
fffffff0084aac84: mov w8, #0x0
fffffff0084aac88: b 0xfffffff0084aac94                   ; AppleARMBootPerf::AppleARMBootPerf+0x430
fffffff0084aac8c: mov w8, #0x2bc
fffffff0084aac90: movk w8, #0xe000, lsl #16
fffffff0084aac94: ldp x29, x30, [sp, #32]
fffffff0084aac98: ldp x20, x19, [sp, #16]
fffffff0084aac9c: ldp x22, x21, [sp], #48
fffffff0084aaca0: autibsp
fffffff0084aaca4: mov x0, x8
fffffff0084aaca8: ret
fffffff0084aacac: bti c
fffffff0084aacb0: pacibsp
fffffff0084aacb4: sub sp, sp, #0x30
fffffff0084aacb8: stp x20, x19, [sp, #16]
fffffff0084aacbc: stp x29, x30, [sp, #32]
fffffff0084aacc0: add x29, sp, #0x20
fffffff0084aacc4: mov x20, x0
fffffff0084aacc8: mov x0, x1
fffffff0084aaccc: bl 0xfffffff0084fc83c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8e0
fffffff0084aacd0: cbz x0, 0xfffffff0084aad24             ; AppleARMBootPerf::AppleARMBootPerf+0x4c0
fffffff0084aacd4: mov x19, x0
fffffff0084aacd8: str xzr, [sp, #8]
fffffff0084aacdc: add x4, sp, #0x8
fffffff0084aace0: mov x0, x20
fffffff0084aace4: mov x1, x19
fffffff0084aace8: mov x2, #0xffffffffffffffff
fffffff0084aacec: mov w3, #0x0
fffffff0084aacf0: bl 0xfffffff0084aadb8                  ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_
fffffff0084aacf4: ldr x8, [sp, #8]
fffffff0084aacf8: cmp w0, #0x0
fffffff0084aacfc: csel x20, x8, xzr, eq
fffffff0084aad00: ldr x16, [x19]                         ; MEM @0xfffffff007e11be0 = 0x0
fffffff0084aad04: mov x17, x19
fffffff0084aad08: movk x17, #0xcda1, lsl #48
fffffff0084aad0c: autda x16, x17
fffffff0084aad10: ldr x8, [x16, #40]!
fffffff0084aad14: mov x0, x19
fffffff0084aad18: movk x16, #0x3a87, lsl #48
fffffff0084aad1c: blraa x8, x16
fffffff0084aad20: b 0xfffffff0084aad28                   ; AppleARMBootPerf::AppleARMBootPerf+0x4c4
fffffff0084aad24: mov x20, #0x0
fffffff0084aad28: mov x0, x20
fffffff0084aad2c: ldp x29, x30, [sp, #32]
fffffff0084aad30: ldp x20, x19, [sp, #16]
fffffff0084aad34: add sp, sp, #0x30
fffffff0084aad38: retab
fffffff0084aad3c: bti c
fffffff0084aad40: pacibsp
fffffff0084aad44: sub sp, sp, #0x20
fffffff0084aad48: stp x29, x30, [sp, #16]
fffffff0084aad4c: add x29, sp, #0x10
fffffff0084aad50: str xzr, [sp, #8]
fffffff0084aad54: add x4, sp, #0x8
fffffff0084aad58: mov x2, #0xffffffffffffffff
fffffff0084aad5c: mov w3, #0x0
fffffff0084aad60: bl 0xfffffff0084aadb8                  ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_
fffffff0084aad64: ldr x8, [sp, #8]
fffffff0084aad68: cmp w0, #0x0
fffffff0084aad6c: csel x0, x8, xzr, eq
fffffff0084aad70: ldp x29, x30, [sp, #16]
fffffff0084aad74: add sp, sp, #0x20
fffffff0084aad78: retab
fffffff0084aad7c: bti c
fffffff0084aad80: pacibsp
fffffff0084aad84: sub sp, sp, #0x20
fffffff0084aad88: stp x29, x30, [sp, #16]
fffffff0084aad8c: add x29, sp, #0x10
fffffff0084aad90: str xzr, [sp, #8]
fffffff0084aad94: add x4, sp, #0x8
fffffff0084aad98: mov w3, #0x0
fffffff0084aad9c: bl 0xfffffff0084aadb8                  ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_
fffffff0084aada0: ldr x8, [sp, #8]
fffffff0084aada4: cmp w0, #0x0
fffffff0084aada8: csel x0, x8, xzr, eq
fffffff0084aadac: ldp x29, x30, [sp, #16]
fffffff0084aadb0: add sp, sp, #0x20
fffffff0084aadb4: retab
fffffff0084aadb8: bti c
fffffff0084aadbc: pacibsp
fffffff0084aadc0: sub sp, sp, #0xd0
fffffff0084aadc4: stp x28, x27, [sp, #112]
fffffff0084aadc8: stp x26, x25, [sp, #128]
fffffff0084aadcc: stp x24, x23, [sp, #144]
fffffff0084aadd0: stp x22, x21, [sp, #160]
fffffff0084aadd4: stp x20, x19, [sp, #176]
fffffff0084aadd8: stp x29, x30, [sp, #192]
fffffff0084aaddc: add x29, sp, #0xc0
fffffff0084aade0: stur xzr, [x29, #-88]
fffffff0084aade4: add x8, sp, #0x48
fffffff0084aade8: stp xzr, x8, [sp, #72]
fffffff0084aadec: adrp x8, 0xfffffff00715f000            ; page @0xfffffff00715f000
fffffff0084aadf0: ldr d0, [x8, #1896]                    ; MEM @0xfffffff00715f768 = 0x2000000000
fffffff0084aadf4: mov w28, #0x2c9
fffffff0084aadf8: movk w28, #0xe000, lsl #16
fffffff0084aadfc: str d0, [sp, #88]
fffffff0084aae00: str xzr, [sp, #96]
fffffff0084aae04: str xzr, [sp, #64]
fffffff0084aae08: sub w24, w28, #0x7
fffffff0084aae0c: cbz x0, 0xfffffff0084aafa0             ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x1e8
fffffff0084aae10: mov x21, x1
fffffff0084aae14: cbz x1, 0xfffffff0084aafa0             ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x1e8
fffffff0084aae18: mov x19, x4
fffffff0084aae1c: mov x20, x3
fffffff0084aae20: mov x25, x2
fffffff0084aae24: mov x23, x0
fffffff0084aae28: ldr x16, [x0]
fffffff0084aae2c: mov x17, x0
fffffff0084aae30: movk x17, #0xcda1, lsl #48
fffffff0084aae34: autda x16, x17
fffffff0084aae38: mov x17, #0x108
fffffff0084aae3c: add x16, x16, x17
fffffff0084aae40: ldr x8, [x16]
fffffff0084aae44: mov x1, x21
fffffff0084aae48: movk x16, #0x82eb, lsl #48
fffffff0084aae4c: blraa x8, x16
fffffff0084aae50: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aae54: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084aae58: ldr x1, [x8]
fffffff0084aae5c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084aae60: cbz x0, 0xfffffff0084aaf98             ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x1e0
fffffff0084aae64: mov x22, x0
fffffff0084aae68: ldr x16, [x0]
fffffff0084aae6c: mov x17, x0
fffffff0084aae70: movk x17, #0xcda1, lsl #48
fffffff0084aae74: autda x16, x17
fffffff0084aae78: ldr x8, [x16, #160]!
fffffff0084aae7c: movk x16, #0xbb9b, lsl #48
fffffff0084aae80: blraa x8, x16
fffffff0084aae84: cmp w0, #0x8
fffffff0084aae88: b.cc 0xfffffff0084aaf98                ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x1e0
fffffff0084aae8c: mov x0, x23
fffffff0084aae90: mov x1, x21
fffffff0084aae94: bl 0xfffffff0084ab484                  ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x6cc
fffffff0084aae98: cbz x0, 0xfffffff0084aaf98             ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x1e0
fffffff0084aae9c: mov x23, x0
fffffff0084aaea0: cbz w20, 0xfffffff0084aafd0            ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x218
fffffff0084aaea4: bl 0xfffffff0084fc07c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x120
fffffff0084aaea8: cbz x0, 0xfffffff0084aaff0             ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x238
fffffff0084aaeac: mov x26, x0
fffffff0084aaeb0: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084aaeb4: ldr x8, [x8, #2216]                    ; MEM @0xfffffff007e138a8 = 0x10000004364090
fffffff0084aaeb8: ldr x0, [x8]
fffffff0084aaebc: add x8, sp, #0x8
fffffff0084aaec0: adrp x16, 0xfffffff007e13000           ; page @0xfffffff007e13000
fffffff0084aaec4: ldr x16, [x16, #1816]                  ; MEM @0xfffffff007e13718 = 0x10000004364ce0
fffffff0084aaec8: mov x17, x8
fffffff0084aaecc: movk x17, #0x6ae1, lsl #48
fffffff0084aaed0: pacda x16, x17
fffffff0084aaed4: str x16, [sp, #8]
fffffff0084aaed8: adrp x9, 0xfffffff00715f000            ; page @0xfffffff00715f000
fffffff0084aaedc: ldr d0, [x9, #1904]                    ; MEM @0xfffffff00715f770 = 0x42000000
fffffff0084aaee0: str d0, [sp, #16]
fffffff0084aaee4: add x9, x8, #0x10
fffffff0084aaee8: adrp x16, 0xfffffff0084ab000           ; page @0xfffffff0084ab000
fffffff0084aaeec: add x16, x16, #0x568                   ; ADDR @0xfffffff0084ab568
fffffff0084aaef0: pacia x16, x9
fffffff0084aaef4: str x16, [sp, #24]
fffffff0084aaef8: add x8, x8, #0x18
fffffff0084aaefc: adrp x16, 0xfffffff007dfc000           ; page @0xfffffff007dfc000
fffffff0084aaf00: add x16, x16, #0x138                   ; ADDR @0xfffffff007dfc138
fffffff0084aaf04: mov x17, x8
fffffff0084aaf08: movk x17, #0xc0bb, lsl #48
fffffff0084aaf0c: pacda x16, x17
fffffff0084aaf10: add x8, sp, #0x48
fffffff0084aaf14: str x16, [sp, #32]
fffffff0084aaf18: stp x8, x26, [sp, #40]
fffffff0084aaf1c: str wzr, [sp, #56]
fffffff0084aaf20: add x3, sp, #0x8
fffffff0084aaf24: mov x1, x23
fffffff0084aaf28: mov w2, #0x0
fffffff0084aaf2c: bl 0xfffffff0084fc99c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa40
fffffff0084aaf30: mov x27, x0
fffffff0084aaf34: mov x0, x26
fffffff0084aaf38: bl 0xfffffff0084fc09c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x140
fffffff0084aaf3c: mov w24, #0x0
fffffff0084aaf40: ldr x1, [sp, #80]
fffffff0084aaf44: ldr x8, [x1, #24]!
fffffff0084aaf48: cbnz x8, 0xfffffff0084ab04c            ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x294
fffffff0084aaf4c: cmn x25, #0x1
fffffff0084aaf50: b.eq 0xfffffff0084ab018                ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x260
fffffff0084aaf54: lsr x8, x25, #3
fffffff0084aaf58: mov x9, #0xf7cf
fffffff0084aaf5c: movk x9, #0xe353, lsl #16
fffffff0084aaf60: movk x9, #0x9ba5, lsl #32
fffffff0084aaf64: movk x9, #0x20c4, lsl #48
fffffff0084aaf68: umulh x8, x8, x9
fffffff0084aaf6c: lsr x0, x8, #4
fffffff0084aaf70: add x2, sp, #0x40
fffffff0084aaf74: mov w1, #0x3e8
fffffff0084aaf78: bl 0xfffffff0084fca9c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb40
fffffff0084aaf7c: ldr x8, [sp, #80]
fffffff0084aaf80: ldr x2, [sp, #64]
fffffff0084aaf84: add x1, x8, #0x18
fffffff0084aaf88: mov x0, x26
fffffff0084aaf8c: mov w3, #0x1
fffffff0084aaf90: bl 0xfffffff0084fc0bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x160
fffffff0084aaf94: b 0xfffffff0084ab024                   ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x26c
fffffff0084aaf98: mov w24, #0x2c9
fffffff0084aaf9c: movk w24, #0xe000, lsl #16
fffffff0084aafa0: add x0, sp, #0x48
fffffff0084aafa4: mov w1, #0x8
fffffff0084aafa8: bl 0xfffffff0084fc25c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x300
fffffff0084aafac: mov x0, x24
fffffff0084aafb0: ldp x29, x30, [sp, #192]
fffffff0084aafb4: ldp x20, x19, [sp, #176]
fffffff0084aafb8: ldp x22, x21, [sp, #160]
fffffff0084aafbc: ldp x24, x23, [sp, #144]
fffffff0084aafc0: ldp x26, x25, [sp, #128]
fffffff0084aafc4: ldp x28, x27, [sp, #112]
fffffff0084aafc8: add sp, sp, #0xd0
fffffff0084aafcc: retab
fffffff0084aafd0: mov x0, x23
fffffff0084aafd4: mov x1, x25
fffffff0084aafd8: bl 0xfffffff0084fc97c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa20
fffffff0084aafdc: ldr x8, [sp, #80]
fffffff0084aafe0: str x0, [x8, #24]
fffffff0084aafe4: cmp x0, #0x0
fffffff0084aafe8: csel w24, w28, wzr, eq
fffffff0084aafec: b 0xfffffff0084ab07c                   ; __ZN16AppleARMFunction12withProviderEP15IORegistryEntryPK8OSSymbolybPPS_+0x2c4
fffffff0084aaff0: ldr x16, [x23]
fffffff0084aaff4: mov x17, x23
fffffff0084aaff8: movk x17, #0xcda1, lsl #48
fffffff0084aaffc: autda x16, x17
