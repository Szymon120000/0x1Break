fffffff00ae53550: ret
fffffff00ae53554: mov w8, #0x4005
fffffff00ae53558: movk w8, #0xdc00, lsl #16
fffffff00ae5355c: cmp w0, w8
fffffff00ae53560: b.gt 0xfffffff00ae53590                ; __ZN11OSMetaClass8logErrorEi+0x88
fffffff00ae53564: mov w8, #0x4003
fffffff00ae53568: movk w8, #0xdc00, lsl #16
fffffff00ae5356c: cmp w0, w8
fffffff00ae53570: b.eq 0xfffffff00ae535e8                ; __ZN11OSMetaClass8logErrorEi+0xe0
fffffff00ae53574: mov w8, #0x4005
fffffff00ae53578: movk w8, #0xdc00, lsl #16
fffffff00ae5357c: cmp w0, w8
fffffff00ae53580: b.ne 0xfffffff00ae53624                ; __ZN11OSMetaClass8logErrorEi+0x11c
fffffff00ae53584: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae53588: add x8, x8, #0x823                     ; STR "OSMetaClass: Allocation failure for OSMetaClass internal dictionaries." @0xfffffff0070aa823
fffffff00ae5358c: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae53590: mov w8, #0x4006
fffffff00ae53594: movk w8, #0xdc00, lsl #16
fffffff00ae53598: cmp w0, w8
fffffff00ae5359c: b.eq 0xfffffff00ae535f4                ; __ZN11OSMetaClass8logErrorEi+0xec
fffffff00ae535a0: mov w8, #0x4007
fffffff00ae535a4: movk w8, #0xdc00, lsl #16
fffffff00ae535a8: cmp w0, w8
fffffff00ae535ac: b.ne 0xfffffff00ae53624                ; __ZN11OSMetaClass8logErrorEi+0x11c
fffffff00ae535b0: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae535b4: add x8, x8, #0x8b7                     ; STR "OSMetaClass: Failed to record class in kext." @0xfffffff0070aa8b7
fffffff00ae535b8: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae535bc: mov w8, #0x4008
fffffff00ae535c0: movk w8, #0xdc00, lsl #16
fffffff00ae535c4: cmp w0, w8
fffffff00ae535c8: b.eq 0xfffffff00ae5360c                ; __ZN11OSMetaClass8logErrorEi+0x104
fffffff00ae535cc: mov w8, #0x4009
fffffff00ae535d0: movk w8, #0xdc00, lsl #16
fffffff00ae535d4: cmp w0, w8
fffffff00ae535d8: b.ne 0xfffffff00ae53624                ; __ZN11OSMetaClass8logErrorEi+0x11c
fffffff00ae535dc: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae535e0: add x8, x8, #0x948                     ; STR "OSMetaClass: Instance construction error; unknown superclass." @0xfffffff0070aa948
fffffff00ae535e4: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae535e8: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae535ec: add x8, x8, #0x7e1                     ; STR "OSMetaClass: preModLoad() wasn't called (runtime internal error)." @0xfffffff0070aa7e1
fffffff00ae535f0: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae535f4: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae535f8: add x8, x8, #0x86a                     ; STR "OSMetaClass: Allocation failure for internal kext recording set/set missing." @0xfffffff0070aa86a
fffffff00ae535fc: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae53600: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae53604: add x8, x8, #0x8e4                     ; STR "OSMetaClass: Duplicate class encountered." @0xfffffff0070aa8e4
fffffff00ae53608: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae5360c: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae53610: add x8, x8, #0x90e                     ; STR "OSMetaClass: Can't associate a class with its superclass." @0xfffffff0070aa90e
fffffff00ae53614: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae53618: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae5361c: add x8, x8, #0x986                     ; STR "OSMetaClass: Kext not found for metaclass." @0xfffffff0070aa986
fffffff00ae53620: b 0xfffffff00ae5362c                   ; __ZN11OSMetaClass8logErrorEi+0x124
fffffff00ae53624: adrp x8, 0xfffffff0070aa000            ; page @0xfffffff0070aa000
fffffff00ae53628: add x8, x8, #0x9b1                     ; STR "OSMetaClass: Runtime internal error." @0xfffffff0070aa9b1
fffffff00ae5362c: pacibsp
fffffff00ae53630: sub sp, sp, #0x20
fffffff00ae53634: stp x29, x30, [sp, #16]
fffffff00ae53638: add x29, sp, #0x10
fffffff00ae5363c: adrp x9, 0xfffffff00b2ee000            ; page @0xfffffff00b2ee000
fffffff00ae53640: ldr w1, [x9, #672]                     ; MEM @0xfffffff00b2ee2a0 = 0x100040021
fffffff00ae53644: str x8, [sp]
fffffff00ae53648: adrp x2, 0xfffffff0070b6000            ; page @0xfffffff0070b6000
fffffff00ae5364c: add x2, x2, #0x112                     ; STR "%s" @0xfffffff0070b6112
fffffff00ae53650: mov x0, #0x0
fffffff00ae53654: bl 0xfffffff00ae60248                  ; __ZN6OSKext30removePersonalitiesFromCatalogEv+0x1c4
fffffff00ae53658: ldp x29, x30, [sp, #16]
fffffff00ae5365c: add sp, sp, #0x20
fffffff00ae53660: retab
fffffff00ae53664: pacibsp
fffffff00ae53668: stp x24, x23, [sp, #-64]!
fffffff00ae5366c: stp x22, x21, [sp, #16]
fffffff00ae53670: stp x20, x19, [sp, #32]
fffffff00ae53674: stp x29, x30, [sp, #48]
fffffff00ae53678: add x29, sp, #0x30
fffffff00ae5367c: mov x22, x6
fffffff00ae53680: mov x21, x5
fffffff00ae53684: mov x19, x4
fffffff00ae53688: mov x23, x3
fffffff00ae5368c: mov x20, x0
fffffff00ae53690: bl 0xfffffff00ae52b4c                  ; __ZN11OSMetaClassC2EPKcPKS_j
fffffff00ae53694: adrp x8, 0xfffffff00b2ef000            ; page @0xfffffff00b2ef000
fffffff00ae53698: ldrb w8, [x8, #2778]                   ; MEM @0xfffffff00b2efada = 0x80
fffffff00ae5369c: tbnz w8, #6, 0xfffffff00ae536bc
fffffff00ae536a0: mov w1, w23
fffffff00ae536a4: orr x2, x22, #0x2000000
fffffff00ae536a8: mov x0, x21
fffffff00ae536ac: mov w3, #0xffff
fffffff00ae536b0: mov x4, #0x0
fffffff00ae536b4: bl 0xfffffff00a8541f4                  ; zone_create_ext
fffffff00ae536b8: str x0, [x19]
fffffff00ae536bc: mov x0, x20
fffffff00ae536c0: ldp x29, x30, [sp, #48]
fffffff00ae536c4: ldp x20, x19, [sp, #32]
fffffff00ae536c8: ldp x22, x21, [sp, #16]
fffffff00ae536cc: ldp x24, x23, [sp], #64
fffffff00ae536d0: retab
fffffff00ae536d4: pacibsp
fffffff00ae536d8: stp x22, x21, [sp, #-48]!
fffffff00ae536dc: stp x20, x19, [sp, #16]
fffffff00ae536e0: stp x29, x30, [sp, #32]
fffffff00ae536e4: add x29, sp, #0x20
fffffff00ae536e8: mov x19, x0
fffffff00ae536ec: mov x8, #0x0
fffffff00ae536f0: adrp x16, 0xfffffff007d4d000           ; page @0xfffffff007d4d000
fffffff00ae536f4: add x16, x16, #0x78                    ; ADDR @0xfffffff007d4d078
fffffff00ae536f8: add x16, x16, #0x10                    ; ADDR @0xfffffff007d4d088
fffffff00ae536fc: mov x17, x0
fffffff00ae53700: movk x17, #0xcda1, lsl #48
fffffff00ae53704: pacda x16, x17
fffffff00ae53708: str x16, [x0]
fffffff00ae5370c: ldr x9, [x0, #8]
fffffff00ae53710: ldr x21, [x9, #8]
fffffff00ae53714: adrp x22, 0xfffffff00b365000           ; page @0xfffffff00b365000
fffffff00ae53718: ldr x0, [x22, #2776]                   ; MEM @0xfffffff00b365ad8 = 0x0
fffffff00ae5371c: mrs x20, tpidr_el1
fffffff00ae53720: ldr w9, [x20, #1256]
fffffff00ae53724: add x10, x0, #0x8
fffffff00ae53728: casa x8, x9, [x10]
fffffff00ae5372c: cmp x8, #0x0
fffffff00ae53730: b.ne 0xfffffff00ae538c0                ; __ZN11OSMetaClass8logErrorEi+0x3b8
fffffff00ae53734: adrp x8, 0xfffffff00b3a6000            ; page @0xfffffff00b3a6000
fffffff00ae53738: ldr x0, [x8, #3416]                    ; MEM @0xfffffff00b3a6d58 = 0x0
fffffff00ae5373c: cbz x0, 0xfffffff00ae53794             ; __ZN11OSMetaClass8logErrorEi+0x28c
fffffff00ae53740: ldr x1, [x19, #24]
fffffff00ae53744: ldr x16, [x0]
fffffff00ae53748: mov x17, x0
fffffff00ae5374c: movk x17, #0xcda1, lsl #48
fffffff00ae53750: autda x16, x17
fffffff00ae53754: cbz x21, 0xfffffff00ae53804            ; __ZN11OSMetaClass8logErrorEi+0x2fc
fffffff00ae53758: add x8, x16, #0x108
fffffff00ae5375c: ldr x9, [x16, #264]
fffffff00ae53760: mov x17, x8
fffffff00ae53764: movk x17, #0x9a44, lsl #48
fffffff00ae53768: blraa x9, x17
fffffff00ae5376c: ldr x0, [x22, #2776]                   ; MEM @0xfffffff00b365ad8 = 0x0
fffffff00ae53770: add x8, x0, #0x8
fffffff00ae53774: ldr w9, [x20, #1256]
fffffff00ae53778: mov x2, x9
fffffff00ae5377c: casl w2, wzr, [x8]
fffffff00ae53780: cmp w2, w9
fffffff00ae53784: b.eq 0xfffffff00ae537b4                ; __ZN11OSMetaClass8logErrorEi+0x2ac
fffffff00ae53788: mov x1, x20
fffffff00ae5378c: bl 0xfffffff00a7e6b40                  ; lck_mtx_destroy+0xc48
fffffff00ae53790: b 0xfffffff00ae537b4                   ; __ZN11OSMetaClass8logErrorEi+0x2ac
fffffff00ae53794: ldr x0, [x22, #2776]                   ; MEM @0xfffffff00b365ad8 = 0x0
fffffff00ae53798: add x8, x0, #0x8
fffffff00ae5379c: ldr w9, [x20, #1256]
fffffff00ae537a0: mov x2, x9
fffffff00ae537a4: casl w2, wzr, [x8]
fffffff00ae537a8: cmp w2, w9
fffffff00ae537ac: b.ne 0xfffffff00ae538d0                ; __ZN11OSMetaClass8logErrorEi+0x3c8
fffffff00ae537b0: cbz x21, 0xfffffff00ae53834            ; __ZN11OSMetaClass8logErrorEi+0x32c
fffffff00ae537b4: ldr x16, [x21]
fffffff00ae537b8: mov x17, x21
fffffff00ae537bc: movk x17, #0xcda1, lsl #48
fffffff00ae537c0: autda x16, x17
fffffff00ae537c4: mov x17, #0x168
fffffff00ae537c8: add x16, x16, x17
fffffff00ae537cc: ldr x8, [x16]
fffffff00ae537d0: mov x0, x21
fffffff00ae537d4: mov x1, x19
fffffff00ae537d8: movk x16, #0x68d2, lsl #48
fffffff00ae537dc: blraa x8, x16
fffffff00ae537e0: ldr x0, [x19, #24]
fffffff00ae537e4: ldr x16, [x0]
fffffff00ae537e8: mov x17, x0
fffffff00ae537ec: movk x17, #0xcda1, lsl #48
fffffff00ae537f0: autda x16, x17
fffffff00ae537f4: ldr x8, [x16, #40]!
fffffff00ae537f8: movk x16, #0x3a87, lsl #48
fffffff00ae537fc: blraa x8, x16
fffffff00ae53800: b 0xfffffff00ae53834                   ; __ZN11OSMetaClass8logErrorEi+0x32c
fffffff00ae53804: add x8, x16, #0x118
fffffff00ae53808: ldr x9, [x16, #280]
fffffff00ae5380c: mov x17, x8
fffffff00ae53810: movk x17, #0xe68c, lsl #48
fffffff00ae53814: blraa x9, x17
fffffff00ae53818: ldr x0, [x22, #2776]                   ; MEM @0xfffffff00b365ad8 = 0x0
fffffff00ae5381c: add x8, x0, #0x8
fffffff00ae53820: ldr w9, [x20, #1256]
fffffff00ae53824: mov x2, x9
fffffff00ae53828: casl w2, wzr, [x8]
fffffff00ae5382c: cmp w2, w9
fffffff00ae53830: b.ne 0xfffffff00ae538e0                ; __ZN11OSMetaClass8logErrorEi+0x3d8
fffffff00ae53834: adrp x8, 0xfffffff00b3a6000            ; page @0xfffffff00b3a6000
fffffff00ae53838: ldr x8, [x8, #3408]                    ; MEM @0xfffffff00b3a6d50 = 0x0
fffffff00ae5383c: cbz x8, 0xfffffff00ae53890             ; __ZN11OSMetaClass8logErrorEi+0x388
fffffff00ae53840: ldr w11, [x8, #16]
fffffff00ae53844: cbz w11, 0xfffffff00ae53890            ; __ZN11OSMetaClass8logErrorEi+0x388
fffffff00ae53848: mov x10, #0x0
fffffff00ae5384c: ldr x9, [x8, #24]
fffffff00ae53850: ldr x12, [x9, x10, lsl #3]
fffffff00ae53854: cmp x19, x12
fffffff00ae53858: b.eq 0xfffffff00ae5386c                ; __ZN11OSMetaClass8logErrorEi+0x364
fffffff00ae5385c: add x10, x10, #0x1
fffffff00ae53860: cmp x11, x10
fffffff00ae53864: b.ne 0xfffffff00ae53850                ; __ZN11OSMetaClass8logErrorEi+0x348
fffffff00ae53868: b 0xfffffff00ae53890                   ; __ZN11OSMetaClass8logErrorEi+0x388
fffffff00ae5386c: sub w11, w11, #0x1
fffffff00ae53870: str w11, [x8, #16]
fffffff00ae53874: subs w8, w11, w10
fffffff00ae53878: b.ls 0xfffffff00ae53890                ; __ZN11OSMetaClass8logErrorEi+0x388
fffffff00ae5387c: ubfiz x2, x8, #3, #32
