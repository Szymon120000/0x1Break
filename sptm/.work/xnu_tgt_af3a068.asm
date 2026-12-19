fffffff00af39f00: adrp x2, 0xfffffff00b368000            ; page @0xfffffff00b368000
fffffff00af39f04: add x2, x2, #0x6b8                     ; ADDR @0xfffffff00b3686b8
fffffff00af39f08: mov w3, #0x58
fffffff00af39f0c: bl 0xfffffff00ae52b4c                  ; __ZN11OSMetaClassC2EPKcPKS_j
fffffff00af39f10: adrp x8, 0xfffffff00b2ef000            ; page @0xfffffff00b2ef000
fffffff00af39f14: ldrb w8, [x8, #2778]                   ; MEM @0xfffffff00b2efada = 0x80
fffffff00af39f18: tbnz w8, #6, 0xfffffff00af39f40
fffffff00af39f1c: adrp x0, 0xfffffff0070b4000            ; page @0xfffffff0070b4000
fffffff00af39f20: add x0, x0, #0x846                     ; STR "iokit.IOMemoryMap" @0xfffffff0070b4846
fffffff00af39f24: mov w1, #0x58
fffffff00af39f28: mov w2, #0x2000000
fffffff00af39f2c: mov w3, #0xffff
fffffff00af39f30: mov x4, #0x0
fffffff00af39f34: bl 0xfffffff00a8541f4                  ; zone_create_ext
fffffff00af39f38: adrp x8, 0xfffffff007d57000            ; page @0xfffffff007d57000
fffffff00af39f3c: str x0, [x8, #1024]                    ; MEM @0xfffffff007d57400
fffffff00af39f40: adrp x16, 0xfffffff007d57000           ; page @0xfffffff007d57000
fffffff00af39f44: add x16, x16, #0x408                   ; ADDR @0xfffffff007d57408
fffffff00af39f48: add x16, x16, #0x10                    ; ADDR @0xfffffff007d57418
fffffff00af39f4c: mov x17, x19
fffffff00af39f50: movk x17, #0xcda1, lsl #48
fffffff00af39f54: pacda x16, x17
fffffff00af39f58: str x16, [x19]
fffffff00af39f5c: mov x0, x19
fffffff00af39f60: ldp x29, x30, [sp, #16]
fffffff00af39f64: ldp x20, x19, [sp], #32
fffffff00af39f68: retab
fffffff00af39f6c: pacibsp
fffffff00af39f70: stp x20, x19, [sp, #-32]!
fffffff00af39f74: stp x29, x30, [sp, #16]
fffffff00af39f78: add x29, sp, #0x10
fffffff00af39f7c: adrp x8, 0xfffffff007d57000            ; page @0xfffffff007d57000
fffffff00af39f80: ldr x8, [x8, #1024]                    ; MEM @0xfffffff007d57400 = 0x0
fffffff00af39f84: cbz x8, 0xfffffff00af39f98             ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x10a4
fffffff00af39f88: ldp x0, x1, [x8]
fffffff00af39f8c: mov w2, #0x4
fffffff00af39f90: bl 0xfffffff00a852ce4                  ; zba_grow+0x1538
fffffff00af39f94: b 0xfffffff00af39fc4                   ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x10d0
fffffff00af39f98: mov x19, x0
fffffff00af39f9c: adrp x0, 0xfffffff007d50000            ; page @0xfffffff007d50000
fffffff00af39fa0: add x0, x0, #0x1b8                     ; ADDR @0xfffffff007d501b8
fffffff00af39fa4: mov x1, x19
fffffff00af39fa8: mov w2, #0x1004
fffffff00af39fac: movk w2, #0x4, lsl #16
fffffff00af39fb0: mov x3, #0x0
fffffff00af39fb4: bl 0xfffffff00a7e0968                  ; kalloc_type_assign_zone_fixed+0x2b4
fffffff00af39fb8: adrp x8, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af39fbc: add x8, x8, #0xe18                     ; ADDR @0xfffffff00b367e18
fffffff00af39fc0: ldadd x19, x8, [x8]
fffffff00af39fc4: ldp x29, x30, [sp, #16]
fffffff00af39fc8: ldp x20, x19, [sp], #32
fffffff00af39fcc: retab
fffffff00af39fd0: bti c
fffffff00af39fd4: mov w8, #0x1
fffffff00af39fd8: str w8, [x0, #8]                       ; MEM @0xfffffff007d501c0
fffffff00af39fdc: adrp x16, 0xfffffff007d57000           ; page @0xfffffff007d57000
fffffff00af39fe0: add x16, x16, #0x328                   ; ADDR @0xfffffff007d57328
fffffff00af39fe4: add x16, x16, #0x10                    ; ADDR @0xfffffff007d57338
fffffff00af39fe8: mov x17, x0
fffffff00af39fec: movk x17, #0xcda1, lsl #48
fffffff00af39ff0: pacda x16, x17
fffffff00af39ff4: str x16, [x0]                          ; MEM @0xfffffff007d501b8
fffffff00af39ff8: stp xzr, xzr, [x0, #16]                ; MEM @0xfffffff007d501c8
fffffff00af39ffc: adrp x9, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af3a000: add x9, x9, #0x20                      ; ADDR @0xfffffff00b367020
fffffff00af3a004: add x10, x9, #0x24                     ; ADDR @0xfffffff00b367044
fffffff00af3a008: ldadd w8, w10, [x10]
fffffff00af3a00c: cbnz w10, 0xfffffff00af3a018           ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1124
fffffff00af3a010: ldr x9, [x9, #16]                      ; MEM @0xfffffff00b367030 = 0x0
fffffff00af3a014: cbnz x9, 0xfffffff00af3a004            ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1110
fffffff00af3a018: ret
fffffff00af3a01c: bti c
fffffff00af3a020: mov w8, #0x1
fffffff00af3a024: str w8, [x0, #8]                       ; MEM @0xfffffff007d501c0
fffffff00af3a028: adrp x16, 0xfffffff007d57000           ; page @0xfffffff007d57000
fffffff00af3a02c: add x16, x16, #0x328                   ; ADDR @0xfffffff007d57328
fffffff00af3a030: add x16, x16, #0x10                    ; ADDR @0xfffffff007d57338
fffffff00af3a034: mov x17, x0
fffffff00af3a038: movk x17, #0xcda1, lsl #48
fffffff00af3a03c: pacda x16, x17
fffffff00af3a040: str x16, [x0]                          ; MEM @0xfffffff007d501b8
fffffff00af3a044: stp xzr, xzr, [x0, #16]                ; MEM @0xfffffff007d501c8
fffffff00af3a048: adrp x9, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af3a04c: add x9, x9, #0x20                      ; ADDR @0xfffffff00b367020
fffffff00af3a050: add x10, x9, #0x24                     ; ADDR @0xfffffff00b367044
fffffff00af3a054: ldadd w8, w10, [x10]
fffffff00af3a058: cbnz w10, 0xfffffff00af3a064           ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1170
fffffff00af3a05c: ldr x9, [x9, #16]                      ; MEM @0xfffffff00b367030 = 0x0
fffffff00af3a060: cbnz x9, 0xfffffff00af3a050            ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x115c
fffffff00af3a064: ret
fffffff00af3a068: bti c
fffffff00af3a06c: ldr x16, [x0]                          ; MEM @0xfffffff007d501b8 = 0x0
fffffff00af3a070: mov x17, x0
fffffff00af3a074: movk x17, #0xcda1, lsl #48
fffffff00af3a078: autda x16, x17
fffffff00af3a07c: ldr x8, [x16, #128]!
fffffff00af3a080: mov x4, x16
fffffff00af3a084: mov x16, x8
fffffff00af3a088: mov x1, #0x0
fffffff00af3a08c: mov x2, #0x0
fffffff00af3a090: mov w3, #0x0
fffffff00af3a094: mov x17, x4
fffffff00af3a098: movk x17, #0xacfe, lsl #48
fffffff00af3a09c: braa x16, x17
fffffff00af3a0a0: bti c
fffffff00af3a0a4: cbz x1, 0xfffffff00af3a0d8             ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x11e4
fffffff00af3a0a8: pacibsp
fffffff00af3a0ac: stp x22, x21, [sp, #-48]!
fffffff00af3a0b0: stp x20, x19, [sp, #16]
fffffff00af3a0b4: stp x29, x30, [sp, #32]
fffffff00af3a0b8: add x29, sp, #0x20
fffffff00af3a0bc: mov x19, x1
fffffff00af3a0c0: mov x20, x0
fffffff00af3a0c4: ldr x8, [x0, #24]                      ; MEM @0xfffffff007d501d0 = 0x0
fffffff00af3a0c8: cbz x8, 0xfffffff00af3a0e0             ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x11ec
fffffff00af3a0cc: mov x8, x19
fffffff00af3a0d0: movk x8, #0xcda1, lsl #48
fffffff00af3a0d4: b 0xfffffff00af3a128                   ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1234
fffffff00af3a0d8: mov w0, #0x0
fffffff00af3a0dc: ret
fffffff00af3a0e0: ldr x8, [x20, #48]                     ; MEM @0xfffffff007d501e8 = 0x100000043625f8
fffffff00af3a0e4: mov x21, x2
fffffff00af3a0e8: add x22, x8, x2
fffffff00af3a0ec: ldr x16, [x19]
fffffff00af3a0f0: mov x17, x19
fffffff00af3a0f4: movk x17, #0xcda1, lsl #48
fffffff00af3a0f8: autda x16, x17
fffffff00af3a0fc: ldr x8, [x16, #176]!
fffffff00af3a100: mov x0, x19
fffffff00af3a104: movk x16, #0xb392, lsl #48
fffffff00af3a108: blraa x8, x16
fffffff00af3a10c: cmp x22, x0
fffffff00af3a110: b.ls 0xfffffff00af3a11c                ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1228
fffffff00af3a114: mov w0, #0x0
fffffff00af3a118: b 0xfffffff00af3a1a4                   ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x12b0
fffffff00af3a11c: mov x8, x19
fffffff00af3a120: movk x8, #0xcda1, lsl #48
fffffff00af3a124: str x21, [x20, #32]                    ; MEM @0xfffffff007d501d8
fffffff00af3a128: ldr x16, [x19]
fffffff00af3a12c: autda x16, x8
fffffff00af3a130: ldr x8, [x16, #32]!
fffffff00af3a134: mov x0, x19
fffffff00af3a138: movk x16, #0x2e4a, lsl #48
fffffff00af3a13c: blraa x8, x16
fffffff00af3a140: ldr x0, [x20, #16]                     ; MEM @0xfffffff007d501c8 = 0x4
fffffff00af3a144: cbz x0, 0xfffffff00af3a19c             ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x12a8
fffffff00af3a148: cmp x0, x19
fffffff00af3a14c: b.eq 0xfffffff00af3a180                ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x128c
fffffff00af3a150: ldr x16, [x0]
fffffff00af3a154: mov x17, x0
fffffff00af3a158: movk x17, #0xcda1, lsl #48
fffffff00af3a15c: autda x16, x17
fffffff00af3a160: mov x17, #0x110
fffffff00af3a164: add x16, x16, x17
fffffff00af3a168: ldr x8, [x16]
fffffff00af3a16c: mov x1, x20
fffffff00af3a170: movk x16, #0x1c75, lsl #48
fffffff00af3a174: blraa x8, x16
fffffff00af3a178: ldr x0, [x20, #16]                     ; MEM @0xfffffff007d501c8 = 0x4
fffffff00af3a17c: cbz x0, 0xfffffff00af3a19c             ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x12a8
fffffff00af3a180: ldr x16, [x0]
fffffff00af3a184: mov x17, x0
fffffff00af3a188: movk x17, #0xcda1, lsl #48
fffffff00af3a18c: autda x16, x17
fffffff00af3a190: ldr x8, [x16, #40]!
fffffff00af3a194: movk x16, #0x3a87, lsl #48
fffffff00af3a198: blraa x8, x16
fffffff00af3a19c: str x19, [x20, #16]                    ; MEM @0xfffffff007d501c8
fffffff00af3a1a0: mov w0, #0x1
fffffff00af3a1a4: ldp x29, x30, [sp, #32]
fffffff00af3a1a8: ldp x20, x19, [sp, #16]
fffffff00af3a1ac: ldp x22, x21, [sp], #48
fffffff00af3a1b0: autibsp
fffffff00af3a1b4: ret
fffffff00af3a1b8: pacibsp
fffffff00af3a1bc: sub sp, sp, #0x40
fffffff00af3a1c0: stp x22, x21, [sp, #16]
fffffff00af3a1c4: stp x20, x19, [sp, #32]
fffffff00af3a1c8: stp x29, x30, [sp, #48]
fffffff00af3a1cc: add x29, sp, #0x30
fffffff00af3a1d0: ldr x9, [x0, #40]
fffffff00af3a1d4: add x19, x9, x2
fffffff00af3a1d8: add x9, x19, x3
fffffff00af3a1dc: mov w10, #0x3fff
fffffff00af3a1e0: adds x20, x9, x10
fffffff00af3a1e4: b.cs 0xfffffff00af3a30c                ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1418
fffffff00af3a1e8: mov x8, x0
fffffff00af3a1ec: ldr x0, [x0, #64]
fffffff00af3a1f0: ands w3, w1, #0x3
fffffff00af3a1f4: b.eq 0xfffffff00af3a244                ; __ZNK18IOMemoryDescriptor18copySharingContextEPKc+0x1350
fffffff00af3a1f8: ldr x11, [x8, #16]
fffffff00af3a1fc: adrp x8, 0xfffffff007d8f000            ; page @0xfffffff007d8f000
