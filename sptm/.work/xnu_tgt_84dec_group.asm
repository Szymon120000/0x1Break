fffffff0084deb00: movk x17, #0xcda1, lsl #48
fffffff0084deb04: pacda x16, x17
fffffff0084deb08: str x16, [x0]
fffffff0084deb0c: ldp x29, x30, [sp], #16
fffffff0084deb10: retab
fffffff0084deb14: bti c
fffffff0084deb18: adrp x0, 0xfffffff00b3fc000            ; page @0xfffffff00b3fc000
fffffff0084deb1c: add x0, x0, #0x388                     ; ADDR @0xfffffff00b3fc388
fffffff0084deb20: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084deb24: bti c
fffffff0084deb28: pacibsp
fffffff0084deb2c: sub sp, sp, #0x50
fffffff0084deb30: stp x22, x21, [sp, #32]
fffffff0084deb34: stp x20, x19, [sp, #48]
fffffff0084deb38: stp x29, x30, [sp, #64]
fffffff0084deb3c: add x29, sp, #0x40
fffffff0084deb40: mov x20, x1
fffffff0084deb44: mov x21, x0
fffffff0084deb48: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084deb4c: add x0, x0, #0xae0                     ; ADDR @0xfffffff007e12ae0
fffffff0084deb50: bl 0xfffffff0084fc10c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1b0
fffffff0084deb54: cbz x0, 0xfffffff0084dec04             ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0xe0
fffffff0084deb58: mov x19, x0
fffffff0084deb5c: str w21, [x0]                          ; MEM @0xfffffff007e12ae0
fffffff0084deb60: str w20, [x0, #52]                     ; MEM @0xfffffff007e12b14
fffffff0084deb64: adrp x22, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084deb68: add x22, x22, #0x908                   ; ADDR @0xfffffff00b3fb908
fffffff0084deb6c: ldrb w8, [x22]                         ; MEM @0xfffffff00b3fb908 = 0x2
fffffff0084deb70: tst w8, #0xfc
fffffff0084deb74: b.eq 0xfffffff0084debec                ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0xc8
fffffff0084deb78: ldr x0, [x19, #56]                     ; MEM @0xfffffff007e12b18 = 0x0
fffffff0084deb7c: cbnz x0, 0xfffffff0084deb8c            ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x68
fffffff0084deb80: mov x0, x21
fffffff0084deb84: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084deb88: str x0, [x19, #56]                     ; MEM @0xfffffff007e12b18
fffffff0084deb8c: stp x0, x20, [sp]
fffffff0084deb90: adrp x0, 0xfffffff00715e000            ; page @0xfffffff00715e000
fffffff0084deb94: add x0, x0, #0x20                      ; DATA __PRELINK_TEXT,__text @0xfffffff00715e020+0x152020
fffffff0084deb98: adrp x1, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084deb9c: ldr x1, [x1, #2168]                    ; MEM @0xfffffff007e13878 = 0x10000004364ac0
fffffff0084deba0: adrp x3, 0xfffffff007160000            ; page @0xfffffff007160000
fffffff0084deba4: add x3, x3, #0xf37                     ; DATA __PRELINK_TEXT,__text @0xfffffff007160f37+0x154f37
fffffff0084deba8: mov w2, #0x0
fffffff0084debac: bl 0xfffffff0084fca0c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xab0
fffffff0084debb0: ldrb w8, [x22, #1]                     ; MEM @0xfffffff00b3fb909 = 0x0
fffffff0084debb4: cbz w8, 0xfffffff0084debec             ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0xc8
fffffff0084debb8: ldr x0, [x19, #56]                     ; MEM @0xfffffff007e12b18 = 0x0
fffffff0084debbc: cbnz x0, 0xfffffff0084debcc            ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0xa8
fffffff0084debc0: ldr w0, [x19]                          ; MEM @0xfffffff007e12ae0 = 0x0
fffffff0084debc4: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084debc8: str x0, [x19, #56]                     ; MEM @0xfffffff007e12b18
fffffff0084debcc: stp x0, x20, [sp, #16]
fffffff0084debd0: adrp x8, 0xfffffff007167000            ; page @0xfffffff007167000
fffffff0084debd4: add x8, x8, #0x7ac                     ; STR "initWithInfo" @0xfffffff0071677ac
fffffff0084debd8: mov w9, #0x33
fffffff0084debdc: stp x8, x9, [sp]
fffffff0084debe0: adrp x0, 0xfffffff007169000            ; page @0xfffffff007169000
fffffff0084debe4: add x0, x0, #0xf2c                     ; DATA __PRELINK_TEXT,__text @0xfffffff007169f2c+0x15df2c
fffffff0084debe8: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084debec: mov x0, x19
fffffff0084debf0: ldp x29, x30, [sp, #64]
fffffff0084debf4: ldp x20, x19, [sp, #48]
fffffff0084debf8: ldp x22, x21, [sp, #32]
fffffff0084debfc: add sp, sp, #0x50
fffffff0084dec00: retab
fffffff0084dec04: bl 0xfffffff0084fb5a4                  ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj.cold.1
fffffff0084dec08: bti c
fffffff0084dec0c: pacibsp
fffffff0084dec10: stp x20, x19, [sp, #-32]!
fffffff0084dec14: stp x29, x30, [sp, #16]
fffffff0084dec18: add x29, sp, #0x10
fffffff0084dec1c: mov x19, x0
fffffff0084dec20: ldr x0, [x0, #56]                      ; MEM @0xfffffff007e12b18 = 0x0
fffffff0084dec24: cbnz x0, 0xfffffff0084dec34            ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x110
fffffff0084dec28: ldr w0, [x19]                          ; MEM @0xfffffff007e12ae0 = 0x0
fffffff0084dec2c: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084dec30: str x0, [x19, #56]                     ; MEM @0xfffffff007e12b18
fffffff0084dec34: ldp x29, x30, [sp, #16]
fffffff0084dec38: ldp x20, x19, [sp], #32
fffffff0084dec3c: retab
fffffff0084dec40: bti c
fffffff0084dec44: pacibsp
fffffff0084dec48: stp x20, x19, [sp, #-32]!
fffffff0084dec4c: stp x29, x30, [sp, #16]
fffffff0084dec50: add x29, sp, #0x10
fffffff0084dec54: mov x19, x0
fffffff0084dec58: cbz x0, 0xfffffff0084dec74             ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x150
fffffff0084dec5c: mov x0, x19
fffffff0084dec60: bl 0xfffffff0084dec84                  ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x160
fffffff0084dec64: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084dec68: add x0, x0, #0xb20                     ; ADDR @0xfffffff007e12b20
fffffff0084dec6c: mov x1, x19
fffffff0084dec70: bl 0xfffffff0084fc05c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x100
fffffff0084dec74: mov x0, x19
fffffff0084dec78: ldp x29, x30, [sp, #16]
fffffff0084dec7c: ldp x20, x19, [sp], #32
fffffff0084dec80: retab
fffffff0084dec84: bti c
fffffff0084dec88: pacibsp
fffffff0084dec8c: stp x20, x19, [sp, #-32]!
fffffff0084dec90: stp x29, x30, [sp, #16]
fffffff0084dec94: add x29, sp, #0x10
fffffff0084dec98: mov x19, x0
fffffff0084dec9c: cbz x0, 0xfffffff0084decb8             ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x194
fffffff0084deca0: mov x0, x19
fffffff0084deca4: bl 0xfffffff0084dec84                  ; __ZN12MCDataStream12initWithInfoE14MCDataStreamIdj+0x160
fffffff0084deca8: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084decac: add x0, x0, #0xb20                     ; ADDR @0xfffffff007e12b20
fffffff0084decb0: mov x1, x19
fffffff0084decb4: bl 0xfffffff0084fc05c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x100
fffffff0084decb8: mov x0, x19
fffffff0084decbc: ldp x29, x30, [sp, #16]
fffffff0084decc0: ldp x20, x19, [sp], #32
fffffff0084decc4: retab
fffffff0084decc8: bti c
fffffff0084deccc: pacibsp
fffffff0084decd0: sub sp, sp, #0x60
fffffff0084decd4: stp x22, x21, [sp, #48]
fffffff0084decd8: stp x20, x19, [sp, #64]
fffffff0084decdc: stp x29, x30, [sp, #80]
fffffff0084dece0: add x29, sp, #0x50
fffffff0084dece4: mov x20, x1
fffffff0084dece8: mov x21, x0
fffffff0084decec: cmp w1, #0x8
fffffff0084decf0: b.cc 0xfffffff0084ded94                ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0xcc
fffffff0084decf4: mov w19, #0x2c2
fffffff0084decf8: movk w19, #0xe000, lsl #16
fffffff0084decfc: adrp x22, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084ded00: add x22, x22, #0x908                   ; ADDR @0xfffffff00b3fb908
fffffff0084ded04: ldrb w8, [x22]                         ; MEM @0xfffffff00b3fb908 = 0x2
fffffff0084ded08: cbz w8, 0xfffffff0084dedcc             ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0x104
fffffff0084ded0c: ldr x0, [x21, #56]
fffffff0084ded10: cbnz x0, 0xfffffff0084ded20            ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0x58
fffffff0084ded14: ldr w0, [x21]
fffffff0084ded18: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084ded1c: str x0, [x21, #56]
fffffff0084ded20: mov w8, #0x8
fffffff0084ded24: stp x20, x8, [sp, #8]
fffffff0084ded28: str x0, [sp]
fffffff0084ded2c: adrp x0, 0xfffffff00715e000            ; page @0xfffffff00715e000
fffffff0084ded30: add x0, x0, #0x20                      ; DATA __PRELINK_TEXT,__text @0xfffffff00715e020+0x152020
fffffff0084ded34: adrp x1, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084ded38: ldr x1, [x1, #2168]                    ; MEM @0xfffffff007e13878 = 0x10000004364ac0
fffffff0084ded3c: adrp x3, 0xfffffff007160000            ; page @0xfffffff007160000
fffffff0084ded40: add x3, x3, #0xf76                     ; DATA __PRELINK_TEXT,__text @0xfffffff007160f76+0x154f76
fffffff0084ded44: mov w2, #0x0
fffffff0084ded48: bl 0xfffffff0084fca0c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xab0
fffffff0084ded4c: ldrb w8, [x22, #1]                     ; MEM @0xfffffff00b3fb909 = 0x0
fffffff0084ded50: cbz w8, 0xfffffff0084dedcc             ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0x104
fffffff0084ded54: ldr x0, [x21, #56]
fffffff0084ded58: cbnz x0, 0xfffffff0084ded68            ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0xa0
fffffff0084ded5c: ldr w0, [x21]
fffffff0084ded60: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084ded64: str x0, [x21, #56]
fffffff0084ded68: mov w8, #0x8
fffffff0084ded6c: stp x20, x8, [sp, #24]
fffffff0084ded70: adrp x8, 0xfffffff007169000            ; page @0xfffffff007169000
fffffff0084ded74: add x8, x8, #0xfbe                     ; STR "setInstanceRequestedSize" @0xfffffff007169fbe
fffffff0084ded78: mov w9, #0x3f
fffffff0084ded7c: stp x9, x0, [sp, #8]
fffffff0084ded80: str x8, [sp]
fffffff0084ded84: adrp x0, 0xfffffff007169000            ; page @0xfffffff007169000
fffffff0084ded88: add x0, x0, #0xf73                     ; DATA __PRELINK_TEXT,__text @0xfffffff007169f73+0x15df73
fffffff0084ded8c: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084ded90: b 0xfffffff0084dedcc                   ; __ZN12MCDataStream24setInstanceRequestedSizeEjj+0x104
fffffff0084ded94: mov w19, #0x0
fffffff0084ded98: add x8, x21, #0x10
fffffff0084ded9c: ubfiz x9, x20, #2, #32
fffffff0084deda0: cmp x9, w9, sxtw
fffffff0084deda4: add x10, x8, w9, sxtw
fffffff0084deda8: add x16, x8, x9
fffffff0084dedac: movk x16, #0x2bad, lsl #48
fffffff0084dedb0: csel x10, x10, x16, eq
fffffff0084dedb4: ldr w8, [x10]
fffffff0084dedb8: ldr w9, [x21, #12]
fffffff0084dedbc: sub w8, w9, w8
fffffff0084dedc0: str w2, [x10]
fffffff0084dedc4: add w8, w8, w2
fffffff0084dedc8: str w8, [x21, #12]
fffffff0084dedcc: mov x0, x19
fffffff0084dedd0: ldp x29, x30, [sp, #80]
fffffff0084dedd4: ldp x20, x19, [sp, #64]
fffffff0084dedd8: ldp x22, x21, [sp, #48]
fffffff0084deddc: add sp, sp, #0x60
fffffff0084dede0: retab
fffffff0084dede4: bti c
fffffff0084dede8: movi v0.2d, #0x0
fffffff0084dedec: stp q0, q0, [x0, #16]
fffffff0084dedf0: str wzr, [x0, #12]
fffffff0084dedf4: mov w0, #0x0
fffffff0084dedf8: ret
fffffff0084dedfc: bti c
fffffff0084dee00: ldr w0, [x0, #4]
fffffff0084dee04: ret
fffffff0084dee08: bti c
fffffff0084dee0c: ldr w0, [x0, #8]
fffffff0084dee10: ret
fffffff0084dee14: bti c
fffffff0084dee18: ldr w0, [x0, #12]
fffffff0084dee1c: ret
fffffff0084dee20: bti c
fffffff0084dee24: pacibsp
fffffff0084dee28: sub sp, sp, #0x50
fffffff0084dee2c: stp x22, x21, [sp, #32]
fffffff0084dee30: stp x20, x19, [sp, #48]
fffffff0084dee34: stp x29, x30, [sp, #64]
fffffff0084dee38: add x29, sp, #0x40
fffffff0084dee3c: mov x19, x1
fffffff0084dee40: mov x20, x0
fffffff0084dee44: cmp w1, #0x8
fffffff0084dee48: b.cc 0xfffffff0084deed8                ; __ZN12MCDataStream16getRequestedSizeEj+0xb8
fffffff0084dee4c: adrp x21, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084dee50: add x21, x21, #0x908                   ; ADDR @0xfffffff00b3fb908
fffffff0084dee54: ldrb w8, [x21]                         ; MEM @0xfffffff00b3fb908 = 0x2
fffffff0084dee58: cbz w8, 0xfffffff0084deed0             ; __ZN12MCDataStream16getRequestedSizeEj+0xb0
fffffff0084dee5c: ldr x0, [x20, #56]
fffffff0084dee60: cbnz x0, 0xfffffff0084dee70            ; __ZN12MCDataStream16getRequestedSizeEj+0x50
fffffff0084dee64: ldr w0, [x20]
fffffff0084dee68: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084dee6c: str x0, [x20, #56]
fffffff0084dee70: stp x0, x19, [sp]
fffffff0084dee74: adrp x0, 0xfffffff00715e000            ; page @0xfffffff00715e000
fffffff0084dee78: add x0, x0, #0x20                      ; DATA __PRELINK_TEXT,__text @0xfffffff00715e020+0x152020
fffffff0084dee7c: adrp x1, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084dee80: ldr x1, [x1, #2168]                    ; MEM @0xfffffff007e13878 = 0x10000004364ac0
fffffff0084dee84: adrp x3, 0xfffffff007160000            ; page @0xfffffff007160000
fffffff0084dee88: add x3, x3, #0xfb9                     ; STR "Request for size on stream %s instance %d is invalid" @0xfffffff007160fb9
fffffff0084dee8c: mov w2, #0x0
fffffff0084dee90: bl 0xfffffff0084fca0c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xab0
fffffff0084dee94: ldrb w8, [x21, #1]                     ; MEM @0xfffffff00b3fb909 = 0x0
fffffff0084dee98: cbz w8, 0xfffffff0084deed0             ; __ZN12MCDataStream16getRequestedSizeEj+0xb0
fffffff0084dee9c: ldr x0, [x20, #56]
fffffff0084deea0: cbnz x0, 0xfffffff0084deeb0            ; __ZN12MCDataStream16getRequestedSizeEj+0x90
fffffff0084deea4: ldr w0, [x20]
fffffff0084deea8: bl 0xfffffff0084def24                  ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId
fffffff0084deeac: str x0, [x20, #56]
fffffff0084deeb0: stp x0, x19, [sp, #16]
fffffff0084deeb4: adrp x8, 0xfffffff00716a000            ; page @0xfffffff00716a000
fffffff0084deeb8: add x8, x8, #0x14                      ; STR "getRequestedSize" @0xfffffff00716a014
fffffff0084deebc: mov w9, #0x5b
fffffff0084deec0: stp x8, x9, [sp]
fffffff0084deec4: adrp x0, 0xfffffff007169000            ; page @0xfffffff007169000
fffffff0084deec8: add x0, x0, #0xfd7                     ; DATA __PRELINK_TEXT,__text @0xfffffff007169fd7+0x15dfd7
fffffff0084deecc: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084deed0: mov w0, #0x0
fffffff0084deed4: b 0xfffffff0084deef8                   ; __ZN12MCDataStream16getRequestedSizeEj+0xd8
fffffff0084deed8: add x8, x20, #0x10
fffffff0084deedc: ubfiz x9, x19, #2, #32
fffffff0084deee0: cmp x9, w9, sxtw
fffffff0084deee4: add x10, x8, w9, sxtw
fffffff0084deee8: add x16, x8, x9
fffffff0084deeec: movk x16, #0x2bad, lsl #48
fffffff0084deef0: csel x10, x10, x16, eq
fffffff0084deef4: ldr w0, [x10]
fffffff0084deef8: ldp x29, x30, [sp, #64]
fffffff0084deefc: ldp x20, x19, [sp, #48]
fffffff0084def00: ldp x22, x21, [sp, #32]
fffffff0084def04: add sp, sp, #0x50
fffffff0084def08: retab
fffffff0084def0c: bti c
fffffff0084def10: ldr w0, [x0, #48]
fffffff0084def14: ret
fffffff0084def18: bti c
fffffff0084def1c: ldr w0, [x0]
fffffff0084def20: ret
fffffff0084def24: bti c
fffffff0084def28: pacibsp
fffffff0084def2c: sub sp, sp, #0x30
fffffff0084def30: stp x20, x19, [sp, #16]
fffffff0084def34: stp x29, x30, [sp, #32]
fffffff0084def38: add x29, sp, #0x20
fffffff0084def3c: cbz w0, 0xfffffff0084def90             ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0x6c
fffffff0084def40: adrp x9, 0xfffffff007e0c000            ; page @0xfffffff007e0c000
fffffff0084def44: add x9, x9, #0x120                     ; ADDR @0xfffffff007e0c120
fffffff0084def48: adrp x19, 0xfffffff00716a000           ; page @0xfffffff00716a000
fffffff0084def4c: add x19, x19, #0x38                    ; STR "kISP_WarperHDR" @0xfffffff00716a038
fffffff0084def50: mov x8, x9
fffffff0084def54: ldr w10, [x8, #16]!                    ; MEM @0xfffffff007e0c130 = 0x1
fffffff0084def58: cmp w10, w0
fffffff0084def5c: b.eq 0xfffffff0084def98                ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0x74
fffffff0084def60: ldr x19, [x9, #40]                     ; MEM @0xfffffff007e0c148 = 0x20000000166047
fffffff0084def64: mov x9, x8
fffffff0084def68: cbnz x19, 0xfffffff0084def54           ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0x30
fffffff0084def6c: adrp x19, 0xfffffff00b3fc000           ; page @0xfffffff00b3fc000
fffffff0084def70: add x19, x19, #0x760                   ; ADDR @0xfffffff00b3fc760
fffffff0084def74: str x0, [sp]
fffffff0084def78: adrp x2, 0xfffffff00716a000            ; page @0xfffffff00716a000
fffffff0084def7c: add x2, x2, #0x42c                     ; STR "0x%x (UNDEFINED)" @0xfffffff00716a42c
fffffff0084def80: mov x0, x19
fffffff0084def84: mov w1, #0x50
fffffff0084def88: bl 0xfffffff0084fcc8c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xd30
fffffff0084def8c: b 0xfffffff0084def98                   ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0x74
fffffff0084def90: adrp x19, 0xfffffff00716a000           ; page @0xfffffff00716a000
fffffff0084def94: add x19, x19, #0x25                    ; STR "kISP_PyramidFusion" @0xfffffff00716a025
fffffff0084def98: mov x0, x19
fffffff0084def9c: ldp x29, x30, [sp, #32]
fffffff0084defa0: ldp x20, x19, [sp, #16]
fffffff0084defa4: add sp, sp, #0x30
fffffff0084defa8: retab
fffffff0084defac: bti c
fffffff0084defb0: ldp w9, w8, [x0, #4]                   ; MEM @0xfffffff00716a029
fffffff0084defb4: sub w8, w8, w9
fffffff0084defb8: add w0, w8, #0x1
fffffff0084defbc: ret
fffffff0084defc0: bti c
fffffff0084defc4: mov w8, #0x2c2
fffffff0084defc8: movk w8, #0xe000, lsl #16
fffffff0084defcc: cbz x1, 0xfffffff0084df00c             ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0xe8
fffffff0084defd0: cbz w2, 0xfffffff0084df00c             ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0xe8
fffffff0084defd4: mov x8, #0x0
fffffff0084defd8: ldr w9, [x0, #4]
fffffff0084defdc: mov w10, w2
fffffff0084defe0: ldp w12, w11, [x0, #4]
fffffff0084defe4: sub w11, w11, w12
fffffff0084defe8: add w11, w11, #0x1
fffffff0084defec: cmp x8, x11
fffffff0084deff0: b.cs 0xfffffff0084df008                ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0xe4
fffffff0084deff4: add x11, x9, x8
fffffff0084deff8: str w11, [x1, x8, lsl #2]
fffffff0084deffc: add x8, x8, #0x1
fffffff0084df000: cmp x10, x8
fffffff0084df004: b.ne 0xfffffff0084defe0                ; __ZN12MCDataStream13getStreamNameE14MCDataStreamId+0xbc
fffffff0084df008: mov w8, #0x0
fffffff0084df00c: mov x0, x8
fffffff0084df010: ret
fffffff0084df014: bti c
fffffff0084df018: ldr w8, [x0, #64]
fffffff0084df01c: orr w8, w8, w1
fffffff0084df020: str w8, [x0, #64]
fffffff0084df024: ret
fffffff0084df028: bti c
fffffff0084df02c: ldr w8, [x0, #64]
fffffff0084df030: bic w8, w8, w1
fffffff0084df034: str w8, [x0, #64]
fffffff0084df038: ret
fffffff0084df03c: bti c
fffffff0084df040: ldr w0, [x0, #64]
fffffff0084df044: ret
fffffff0084df048: bti c
fffffff0084df04c: pacibsp
fffffff0084df050: stp x29, x30, [sp, #-16]!
fffffff0084df054: mov x29, sp
fffffff0084df058: adrp x1, 0xfffffff00716a000            ; page @0xfffffff00716a000
fffffff0084df05c: add x1, x1, #0x38f                     ; STR "MCDataStreamInfoObject" @0xfffffff00716a38f
fffffff0084df060: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084df064: ldr x2, [x2, #1984]                    ; MEM @0xfffffff007e137c0 = 0x100000043646b8
fffffff0084df068: mov w3, #0x20
fffffff0084df06c: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084df070: adrp x16, 0xfffffff007e0c000           ; page @0xfffffff007e0c000
fffffff0084df074: add x16, x16, #0x530                   ; ADDR @0xfffffff007e0c530
fffffff0084df078: add x16, x16, #0x10                    ; ADDR @0xfffffff007e0c540
fffffff0084df07c: mov x17, x0
fffffff0084df080: movk x17, #0xcda1, lsl #48
fffffff0084df084: pacda x16, x17
fffffff0084df088: str x16, [x0]
fffffff0084df08c: ldp x29, x30, [sp], #16
fffffff0084df090: retab
fffffff0084df094: bti c
fffffff0084df098: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084df09c: bti c
fffffff0084df0a0: pacibsp
fffffff0084df0a4: stp x29, x30, [sp, #-16]!
fffffff0084df0a8: mov x29, sp
fffffff0084df0ac: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084df0b0: adrp x16, 0xfffffff007e0c000           ; page @0xfffffff007e0c000
fffffff0084df0b4: add x16, x16, #0x4a0                   ; ADDR @0xfffffff007e0c4a0
fffffff0084df0b8: add x16, x16, #0x10                    ; ADDR @0xfffffff007e0c4b0
fffffff0084df0bc: mov x17, x0
fffffff0084df0c0: movk x17, #0xcda1, lsl #48
fffffff0084df0c4: pacda x16, x17
fffffff0084df0c8: str x16, [x0]
fffffff0084df0cc: ldp x29, x30, [sp], #16
fffffff0084df0d0: retab
fffffff0084df0d4: bti c
fffffff0084df0d8: pacibsp
fffffff0084df0dc: stp x29, x30, [sp, #-16]!
fffffff0084df0e0: mov x29, sp
fffffff0084df0e4: bl 0xfffffff0084fc7ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x890
fffffff0084df0e8: adrp x16, 0xfffffff007e0c000           ; page @0xfffffff007e0c000
fffffff0084df0ec: add x16, x16, #0x4a0                   ; ADDR @0xfffffff007e0c4a0
fffffff0084df0f0: add x16, x16, #0x10                    ; ADDR @0xfffffff007e0c4b0
fffffff0084df0f4: mov x17, x0
fffffff0084df0f8: movk x17, #0xcda1, lsl #48
fffffff0084df0fc: pacda x16, x17
fffffff0084df100: str x16, [x0]
fffffff0084df104: ldp x29, x30, [sp], #16
fffffff0084df108: retab
fffffff0084df10c: bti c
fffffff0084df110: b 0xfffffff0084fc7fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084df114: bti c
fffffff0084df118: b 0xfffffff0084fc7fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084df11c: bti c
fffffff0084df120: pacibsp
fffffff0084df124: stp x20, x19, [sp, #-32]!
fffffff0084df128: stp x29, x30, [sp, #16]
fffffff0084df12c: add x29, sp, #0x10
fffffff0084df130: mov x19, x0
fffffff0084df134: bl 0xfffffff0084fc7fc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8a0
fffffff0084df138: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084df13c: add x0, x0, #0xaa0                     ; ADDR @0xfffffff007e12aa0
fffffff0084df140: mov x1, x19
fffffff0084df144: mov w2, #0x20
fffffff0084df148: ldp x29, x30, [sp, #16]
fffffff0084df14c: ldp x20, x19, [sp], #32
fffffff0084df150: autibsp
fffffff0084df154: eor x16, x30, x30, lsl #1
fffffff0084df158: tbz x16, #62, 0xfffffff0084df160
fffffff0084df15c: brk #0xc471
fffffff0084df160: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084df164: bti c
fffffff0084df168: mov x2, x1
fffffff0084df16c: mov x1, x0
fffffff0084df170: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084df174: add x0, x0, #0xaa0                     ; ADDR @0xfffffff007e12aa0
fffffff0084df178: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084df17c: bti c
fffffff0084df180: adrp x0, 0xfffffff00b3fc000            ; page @0xfffffff00b3fc000
fffffff0084df184: add x0, x0, #0x3b0                     ; ADDR @0xfffffff00b3fc3b0
fffffff0084df188: ret
fffffff0084df18c: bti c
fffffff0084df190: pacibsp
fffffff0084df194: stp x29, x30, [sp, #-16]!
fffffff0084df198: mov x29, sp
fffffff0084df19c: adrp x1, 0xfffffff00716a000            ; page @0xfffffff00716a000
fffffff0084df1a0: add x1, x1, #0x38f                     ; STR "MCDataStreamInfoObject" @0xfffffff00716a38f
fffffff0084df1a4: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084df1a8: ldr x2, [x2, #1984]                    ; MEM @0xfffffff007e137c0 = 0x100000043646b8
fffffff0084df1ac: mov w3, #0x20
fffffff0084df1b0: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084df1b4: adrp x16, 0xfffffff007e0c000           ; page @0xfffffff007e0c000
fffffff0084df1b8: add x16, x16, #0x530                   ; ADDR @0xfffffff007e0c530
fffffff0084df1bc: add x16, x16, #0x10                    ; ADDR @0xfffffff007e0c540
fffffff0084df1c0: mov x17, x0
fffffff0084df1c4: movk x17, #0xcda1, lsl #48
fffffff0084df1c8: pacda x16, x17
fffffff0084df1cc: str x16, [x0]                          ; MEM @0xfffffff00b3fc3b0
fffffff0084df1d0: ldp x29, x30, [sp], #16
fffffff0084df1d4: retab
fffffff0084df1d8: bti c
fffffff0084df1dc: pacibsp
fffffff0084df1e0: stp x20, x19, [sp, #-32]!
fffffff0084df1e4: stp x29, x30, [sp, #16]
fffffff0084df1e8: add x29, sp, #0x10
fffffff0084df1ec: adrp x0, 0xfffffff007e12000            ; page @0xfffffff007e12000
fffffff0084df1f0: add x0, x0, #0xaa0                     ; ADDR @0xfffffff007e12aa0
fffffff0084df1f4: mov w1, #0x20
fffffff0084df1f8: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084df1fc: mov x19, x0
