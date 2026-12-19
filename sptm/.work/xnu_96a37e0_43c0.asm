fffffff0096a37e0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37e4: add x17, x17, #0x5d0                   ; ADDR @0xfffffff0080995d0
fffffff0096a37e8: ldr x16, [x17]                         ; MEM @0xfffffff0080995d0 = 0x8011000003d2788c
fffffff0096a37ec: braa x16, x17
fffffff0096a37f0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37f4: add x17, x17, #0x5d8                   ; ADDR @0xfffffff0080995d8
fffffff0096a37f8: ldr x16, [x17]                         ; MEM @0xfffffff0080995d8 = 0x80110000039607e4
fffffff0096a37fc: braa x16, x17
fffffff0096a3800: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3804: add x17, x17, #0x5e0                   ; ADDR @0xfffffff0080995e0
fffffff0096a3808: ldr x16, [x17]                         ; MEM @0xfffffff0080995e0 = 0x8011000003963e6c
fffffff0096a380c: braa x16, x17
fffffff0096a3810: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3814: add x17, x17, #0x5e8                   ; ADDR @0xfffffff0080995e8
fffffff0096a3818: ldr x16, [x17]                         ; MEM @0xfffffff0080995e8 = 0x8011000003963f14
fffffff0096a381c: braa x16, x17
fffffff0096a3820: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3824: add x17, x17, #0x5f0                   ; ADDR @0xfffffff0080995f0
fffffff0096a3828: ldr x16, [x17]                         ; MEM @0xfffffff0080995f0 = 0x80110000039640a8
fffffff0096a382c: braa x16, x17
fffffff0096a3830: bti c
fffffff0096a3834: pacibsp
fffffff0096a3838: stp x29, x30, [sp, #-16]!
fffffff0096a383c: mov x29, sp
fffffff0096a3840: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3844: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a3848: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a384c: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a3850: mov w3, #0x120
fffffff0096a3854: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a3858: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a385c: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a3860: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a3864: mov x17, x0
fffffff0096a3868: movk x17, #0xcda1, lsl #48
fffffff0096a386c: pacda x16, x17
fffffff0096a3870: str x16, [x0]
fffffff0096a3874: ldp x29, x30, [sp], #16
fffffff0096a3878: retab
fffffff0096a387c: bti c
fffffff0096a3880: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a3884: bti c
fffffff0096a3888: pacibsp
fffffff0096a388c: stp x29, x30, [sp, #-16]!
fffffff0096a3890: mov x29, sp
fffffff0096a3894: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3898: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a389c: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a38a0: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a38a4: mov x17, x0
fffffff0096a38a8: movk x17, #0xcda1, lsl #48
fffffff0096a38ac: pacda x16, x17
fffffff0096a38b0: str x16, [x0]
fffffff0096a38b4: ldp x29, x30, [sp], #16
fffffff0096a38b8: retab
fffffff0096a38bc: bti c
fffffff0096a38c0: pacibsp
fffffff0096a38c4: stp x29, x30, [sp, #-16]!
fffffff0096a38c8: mov x29, sp
fffffff0096a38cc: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a38d0: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a38d4: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a38d8: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a38dc: mov x17, x0
fffffff0096a38e0: movk x17, #0xcda1, lsl #48
fffffff0096a38e4: pacda x16, x17
fffffff0096a38e8: str x16, [x0]
fffffff0096a38ec: ldp x29, x30, [sp], #16
fffffff0096a38f0: retab
fffffff0096a38f4: bti c
fffffff0096a38f8: b 0xfffffff0096af6b8                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a38fc: bti c
fffffff0096a3900: b 0xfffffff0096af6b8                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a3904: bti c
fffffff0096a3908: pacibsp
fffffff0096a390c: stp x20, x19, [sp, #-32]!
fffffff0096a3910: stp x29, x30, [sp, #16]
fffffff0096a3914: add x29, sp, #0x10
fffffff0096a3918: mov x19, x0
fffffff0096a391c: bl 0xfffffff0096af6b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a3920: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a3924: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3928: mov x1, x19
fffffff0096a392c: mov w2, #0x120
fffffff0096a3930: ldp x29, x30, [sp, #16]
fffffff0096a3934: ldp x20, x19, [sp], #32
fffffff0096a3938: autibsp
fffffff0096a393c: eor x16, x30, x30, lsl #1
fffffff0096a3940: tbz x16, #62, 0xfffffff0096a3948
fffffff0096a3944: brk #0xc471
fffffff0096a3948: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a394c: bti c
fffffff0096a3950: mov x2, x1
fffffff0096a3954: mov x1, x0
fffffff0096a3958: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a395c: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3960: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a3964: bti c
fffffff0096a3968: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a396c: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a3970: ret
fffffff0096a3974: bti c
fffffff0096a3978: pacibsp
fffffff0096a397c: stp x29, x30, [sp, #-16]!
fffffff0096a3980: mov x29, sp
fffffff0096a3984: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3988: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a398c: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3990: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a3994: mov w3, #0x120
fffffff0096a3998: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a399c: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a39a0: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a39a4: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a39a8: mov x17, x0
fffffff0096a39ac: movk x17, #0xcda1, lsl #48
fffffff0096a39b0: pacda x16, x17
fffffff0096a39b4: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a39b8: ldp x29, x30, [sp], #16
fffffff0096a39bc: retab
fffffff0096a39c0: bti c
fffffff0096a39c4: pacibsp
fffffff0096a39c8: stp x20, x19, [sp, #-32]!
fffffff0096a39cc: stp x29, x30, [sp, #16]
fffffff0096a39d0: add x29, sp, #0x10
fffffff0096a39d4: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a39d8: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a39dc: mov w1, #0x120
fffffff0096a39e0: bl 0xfffffff0096af678                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a39e4: mov x19, x0
fffffff0096a39e8: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a39ec: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a39f0: mov x1, x20
fffffff0096a39f4: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a39f8: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a39fc: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3a00: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3a04: mov x17, x0
fffffff0096a3a08: movk x17, #0xcda1, lsl #48
fffffff0096a3a0c: pacda x16, x17
fffffff0096a3a10: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3a14: mov x0, x20
fffffff0096a3a18: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3a1c: mov x0, x19
fffffff0096a3a20: ldp x29, x30, [sp, #16]
fffffff0096a3a24: ldp x20, x19, [sp], #32
fffffff0096a3a28: retab
fffffff0096a3a2c: bti c
fffffff0096a3a30: mov x1, x0
fffffff0096a3a34: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a3a38: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3a3c: b 0xfffffff0096af678                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a3a40: bti c
fffffff0096a3a44: pacibsp
fffffff0096a3a48: stp x20, x19, [sp, #-32]!
fffffff0096a3a4c: stp x29, x30, [sp, #16]
fffffff0096a3a50: add x29, sp, #0x10
fffffff0096a3a54: mov x19, x0
fffffff0096a3a58: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a3a5c: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a3a60: mov x1, x20
fffffff0096a3a64: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3a68: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3a6c: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3a70: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3a74: mov x17, x0
fffffff0096a3a78: movk x17, #0xcda1, lsl #48
fffffff0096a3a7c: pacda x16, x17
fffffff0096a3a80: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3a84: mov x0, x20
fffffff0096a3a88: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3a8c: mov x0, x19
fffffff0096a3a90: ldp x29, x30, [sp, #16]
fffffff0096a3a94: ldp x20, x19, [sp], #32
fffffff0096a3a98: retab
fffffff0096a3a9c: bti c
fffffff0096a3aa0: pacibsp
fffffff0096a3aa4: stp x20, x19, [sp, #-32]!
fffffff0096a3aa8: stp x29, x30, [sp, #16]
fffffff0096a3aac: add x29, sp, #0x10
fffffff0096a3ab0: mov x19, x0
fffffff0096a3ab4: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a3ab8: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a3abc: mov x1, x20
fffffff0096a3ac0: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3ac4: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3ac8: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3acc: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3ad0: mov x17, x0
fffffff0096a3ad4: movk x17, #0xcda1, lsl #48
fffffff0096a3ad8: pacda x16, x17
fffffff0096a3adc: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3ae0: mov x0, x20
fffffff0096a3ae4: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3ae8: mov x0, x19
fffffff0096a3aec: ldp x29, x30, [sp, #16]
fffffff0096a3af0: ldp x20, x19, [sp], #32
fffffff0096a3af4: retab
fffffff0096a3af8: bti c
fffffff0096a3afc: pacibsp
fffffff0096a3b00: sub sp, sp, #0x50
fffffff0096a3b04: stp x22, x21, [sp, #32]
fffffff0096a3b08: stp x20, x19, [sp, #48]
fffffff0096a3b0c: stp x29, x30, [sp, #64]
fffffff0096a3b10: add x29, sp, #0x40
fffffff0096a3b14: mov x20, x1
fffffff0096a3b18: mov x19, x0
fffffff0096a3b1c: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3b20: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a3b24: add x9, x8, #0x2c0
fffffff0096a3b28: ldr x8, [x8, #704]
fffffff0096a3b2c: mov x17, x9
fffffff0096a3b30: movk x17, #0x3c68, lsl #48
fffffff0096a3b34: blraa x8, x17
fffffff0096a3b38: cbz w0, 0xfffffff0096a3f90             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3b3c: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3b40: mov x17, x20
fffffff0096a3b44: movk x17, #0xcda1, lsl #48
fffffff0096a3b48: autda x16, x17
fffffff0096a3b4c: mov x17, #0x118
fffffff0096a3b50: add x16, x16, x17
fffffff0096a3b54: ldr x8, [x16]
fffffff0096a3b58: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3b5c: add x1, x1, #0xd18                     ; STR "chip-revision" @0xfffffff0077b5d18
fffffff0096a3b60: mov x0, x20
fffffff0096a3b64: movk x16, #0x37a5, lsl #48
fffffff0096a3b68: blraa x8, x16
fffffff0096a3b6c: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3b70: ldr x8, [x8, #1080]                    ; MEM @0xfffffff00809c438 = 0x10000000d8d798
fffffff0096a3b74: ldr x1, [x8]
fffffff0096a3b78: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a3b7c: cbz x0, 0xfffffff0096a3ba8             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x6fc
fffffff0096a3b80: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3b84: mov x17, x0
fffffff0096a3b88: movk x17, #0xcda1, lsl #48
fffffff0096a3b8c: autda x16, x17
fffffff0096a3b90: ldr x8, [x16, #216]!
fffffff0096a3b94: movk x16, #0xd240, lsl #48
fffffff0096a3b98: blraa x8, x16
fffffff0096a3b9c: ldr w8, [x0]                           ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3ba0: str w8, [x19, #232]                    ; MEM @0xfffffff00809c0a8
fffffff0096a3ba4: b 0xfffffff0096a3bac                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x700
fffffff0096a3ba8: ldr w8, [x19, #232]                    ; MEM @0xfffffff00809c0a8 = 0x3000000061
fffffff0096a3bac: mov w9, #0x41000000
fffffff0096a3bb0: add w9, w9, w8, lsl #20
fffffff0096a3bb4: asr w9, w9, #24
fffffff0096a3bb8: mov w10, #0x30
fffffff0096a3bbc: bfxil w10, w8, #0, #4
fffffff0096a3bc0: stp x9, x10, [sp]
fffffff0096a3bc4: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3bc8: add x0, x0, #0xd26                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5d26+0x7a9d26
fffffff0096a3bcc: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3bd0: bl 0xfffffff0096af8c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b50
fffffff0096a3bd4: ldr x16, [x0]                          ; MEM @0xfffffff0077b5d26 = 0x363148656c707041
fffffff0096a3bd8: mov x17, x0
fffffff0096a3bdc: movk x17, #0xcda1, lsl #48
fffffff0096a3be0: autda x16, x17
fffffff0096a3be4: ldr x8, [x16, #224]!
fffffff0096a3be8: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3bec: add x1, x1, #0xd4e                     ; STR "IOPMSystemSleepType" @0xfffffff0077b5d4e
fffffff0096a3bf0: mov w2, #0x7
fffffff0096a3bf4: mov w3, #0x20
fffffff0096a3bf8: movk x16, #0x13f6, lsl #48
fffffff0096a3bfc: blraa x8, x16
fffffff0096a3c00: mov x17, x19
fffffff0096a3c04: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3c08: movk x17, #0xcda1, lsl #48
fffffff0096a3c0c: autda x16, x17
fffffff0096a3c10: mov x17, x16
fffffff0096a3c14: xpacd x17
fffffff0096a3c18: cmp x16, x17
fffffff0096a3c1c: b.eq 0xfffffff0096a3c24                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x778
fffffff0096a3c20: brk #0xc472
fffffff0096a3c24: add x8, x16, #0x5e0
fffffff0096a3c28: ldr x9, [x16, #1504]
fffffff0096a3c2c: mov x0, x19
fffffff0096a3c30: mov x1, #0x0
fffffff0096a3c34: mov w2, #0x1
fffffff0096a3c38: mov w3, #0x100
fffffff0096a3c3c: mov x17, x8
fffffff0096a3c40: movk x17, #0x9a80, lsl #48
fffffff0096a3c44: blraa x9, x17
fffffff0096a3c48: cbnz x0, 0xfffffff0096a3c58            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x7ac
fffffff0096a3c4c: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3c50: add x0, x0, #0xd62                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5d62+0x7a9d62
fffffff0096a3c54: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3c58: adrp x16, 0xfffffff0096a3000           ; page @0xfffffff0096a3000
fffffff0096a3c5c: add x16, x16, #0xfb0                   ; ADDR @0xfffffff0096a3fb0
fffffff0096a3c60: mov x17, #0xbd41
fffffff0096a3c64: pacia x16, x17
fffffff0096a3c68: str x16, [x19, #224]                   ; MEM @0xfffffff00809c0a0
fffffff0096a3c6c: mov x0, x19
fffffff0096a3c70: mov x1, #0x0
fffffff0096a3c74: bl 0xfffffff0096af778                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a00
fffffff0096a3c78: str x0, [x19, #216]                    ; MEM @0xfffffff00809c098
fffffff0096a3c7c: cbz x0, 0xfffffff0096a3f90             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3c80: mov x22, x20
fffffff0096a3c84: movk x22, #0xcda1, lsl #48
fffffff0096a3c88: mov x21, x19
fffffff0096a3c8c: movk x21, #0xcda1, lsl #48
fffffff0096a3c90: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3c94: autda x16, x21
fffffff0096a3c98: mov x17, #0x378
fffffff0096a3c9c: add x16, x16, x17
fffffff0096a3ca0: ldr x8, [x16]
fffffff0096a3ca4: mov x0, x19
fffffff0096a3ca8: movk x16, #0x638e, lsl #48
fffffff0096a3cac: blraa x8, x16
fffffff0096a3cb0: ldr x1, [x19, #216]                    ; MEM @0xfffffff00809c098 = 0x0
fffffff0096a3cb4: ldr x16, [x0]                          ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3cb8: mov x17, x0
fffffff0096a3cbc: movk x17, #0xcda1, lsl #48
fffffff0096a3cc0: autda x16, x17
fffffff0096a3cc4: ldr x8, [x16, #160]!
fffffff0096a3cc8: movk x16, #0x11e8, lsl #48
fffffff0096a3ccc: blraa x8, x16
fffffff0096a3cd0: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3cd4: mov x17, x0
fffffff0096a3cd8: ldr x16, [x0]
fffffff0096a3cdc: movk x17, #0xcda1, lsl #48
fffffff0096a3ce0: autda x16, x17
fffffff0096a3ce4: mov x17, x16
fffffff0096a3ce8: xpacd x17
fffffff0096a3cec: cmp x16, x17
fffffff0096a3cf0: b.eq 0xfffffff0096a3cf8                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x84c
fffffff0096a3cf4: brk #0xc472
fffffff0096a3cf8: add x8, x16, #0x118
fffffff0096a3cfc: ldr x9, [x16, #280]
fffffff0096a3d00: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3d04: add x1, x1, #0xda5                     ; STR "no-clock-gate" @0xfffffff0077b5da5
fffffff0096a3d08: mov x17, x8
fffffff0096a3d0c: movk x17, #0x37a5, lsl #48
fffffff0096a3d10: blraa x9, x17
fffffff0096a3d14: cbz x0, 0xfffffff0096a3d20             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x874
fffffff0096a3d18: mov w8, #0x1
fffffff0096a3d1c: strb w8, [x19, #236]                   ; MEM @0xfffffff00809c0ac
fffffff0096a3d20: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3d24: ldr x16, [x0]
fffffff0096a3d28: mov x17, x0
fffffff0096a3d2c: movk x17, #0xcda1, lsl #48
fffffff0096a3d30: autda x16, x17
fffffff0096a3d34: mov x17, #0x118
fffffff0096a3d38: add x16, x16, x17
fffffff0096a3d3c: ldr x8, [x16]
fffffff0096a3d40: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3d44: add x1, x1, #0xdb3                     ; STR "no-power-gate" @0xfffffff0077b5db3
fffffff0096a3d48: movk x16, #0x37a5, lsl #48
fffffff0096a3d4c: blraa x8, x16
fffffff0096a3d50: cbz x0, 0xfffffff0096a3d5c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x8b0
fffffff0096a3d54: mov w8, #0x1
fffffff0096a3d58: strb w8, [x19, #237]                   ; MEM @0xfffffff00809c0ad
fffffff0096a3d5c: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3d60: autda x16, x22
fffffff0096a3d64: mov x17, #0x3d0
fffffff0096a3d68: add x16, x16, x17
fffffff0096a3d6c: ldr x8, [x16]
fffffff0096a3d70: mov x0, x20
fffffff0096a3d74: mov w1, #0x0
fffffff0096a3d78: mov w2, #0x0
fffffff0096a3d7c: movk x16, #0xd52d, lsl #48
fffffff0096a3d80: blraa x8, x16
fffffff0096a3d84: str x0, [x19, #256]                    ; MEM @0xfffffff00809c0c0
fffffff0096a3d88: cbz x0, 0xfffffff0096a3f74             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xac8
fffffff0096a3d8c: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3d90: mov x17, x0
fffffff0096a3d94: movk x17, #0xcda1, lsl #48
fffffff0096a3d98: autda x16, x17
fffffff0096a3d9c: ldr x8, [x16, #120]!
fffffff0096a3da0: movk x16, #0x34f6, lsl #48
fffffff0096a3da4: blraa x8, x16
fffffff0096a3da8: mov x17, x22
fffffff0096a3dac: str x0, [x19, #264]                    ; MEM @0xfffffff00809c0c8
fffffff0096a3db0: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3db4: autda x16, x17
fffffff0096a3db8: mov x17, x16
fffffff0096a3dbc: xpacd x17
fffffff0096a3dc0: cmp x16, x17
fffffff0096a3dc4: b.eq 0xfffffff0096a3dcc                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x920
fffffff0096a3dc8: brk #0xc472
fffffff0096a3dcc: add x8, x16, #0x3d0
fffffff0096a3dd0: ldr x9, [x16, #976]
fffffff0096a3dd4: mov x0, x20
fffffff0096a3dd8: mov w1, #0x1
fffffff0096a3ddc: mov w2, #0x0
fffffff0096a3de0: mov x17, x8
fffffff0096a3de4: movk x17, #0xd52d, lsl #48
fffffff0096a3de8: blraa x9, x17
fffffff0096a3dec: str x0, [x19, #272]                    ; MEM @0xfffffff00809c0d0
fffffff0096a3df0: cbz x0, 0xfffffff0096a3f80             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xad4
fffffff0096a3df4: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3df8: mov x17, x0
fffffff0096a3dfc: movk x17, #0xcda1, lsl #48
fffffff0096a3e00: autda x16, x17
fffffff0096a3e04: ldr x8, [x16, #120]!
fffffff0096a3e08: movk x16, #0x34f6, lsl #48
fffffff0096a3e0c: blraa x8, x16
fffffff0096a3e10: str x0, [x19, #280]                    ; MEM @0xfffffff00809c0d8
fffffff0096a3e14: ldp x0, x22, [x19, #256]               ; MEM @0xfffffff00809c0c0
fffffff0096a3e18: bl 0xfffffff0096af728                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19b0
fffffff0096a3e1c: stp x22, x0, [sp, #8]
fffffff0096a3e20: str x19, [sp]
fffffff0096a3e24: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3e28: add x0, x0, #0xe33                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5e33+0x7a9e33
fffffff0096a3e2c: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3e30: ldp x0, x22, [x19, #272]               ; MEM @0xfffffff00809c0d0
fffffff0096a3e34: bl 0xfffffff0096af728                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19b0
fffffff0096a3e38: stp x22, x0, [sp, #8]
fffffff0096a3e3c: str x19, [sp]
fffffff0096a3e40: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3e44: add x0, x0, #0xe79                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5e79+0x7a9e79
fffffff0096a3e48: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3e4c: mov x0, x20
fffffff0096a3e50: mov x1, x19
fffffff0096a3e54: bl 0xfffffff0096af7c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a50
fffffff0096a3e58: mov x17, x21
fffffff0096a3e5c: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3e60: autda x16, x17
fffffff0096a3e64: mov x17, x16
fffffff0096a3e68: xpacd x17
fffffff0096a3e6c: cmp x16, x17
fffffff0096a3e70: b.eq 0xfffffff0096a3e78                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x9cc
fffffff0096a3e74: brk #0xc472
fffffff0096a3e78: add x8, x16, #0x5a8
fffffff0096a3e7c: ldr x9, [x16, #1448]
fffffff0096a3e80: mov x0, x19
fffffff0096a3e84: mov x1, x20
fffffff0096a3e88: mov x17, x8
fffffff0096a3e8c: movk x17, #0xee55, lsl #48
fffffff0096a3e90: blraa x9, x17
fffffff0096a3e94: ldrb w8, [x19, #236]                   ; MEM @0xfffffff00809c0ac = 0x30
fffffff0096a3e98: tbnz w8, #0, 0xfffffff0096a3ee4
fffffff0096a3e9c: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3ea0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3ea4: add x1, x1, #0xebf                     ; STR "function-clock_gate" @0xfffffff0077b5ebf
fffffff0096a3ea8: bl 0xfffffff0096af7b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a40
fffffff0096a3eac: mov x3, x19
fffffff0096a3eb0: str x0, [x3, #240]!                    ; MEM @0xfffffff00809c0b0
fffffff0096a3eb4: cbz x0, 0xfffffff0096a3fa8             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xafc
fffffff0096a3eb8: ldp x0, x1, [x19, #216]                ; MEM @0xfffffff00809c098
fffffff0096a3ebc: ldr x16, [x0]
fffffff0096a3ec0: mov x17, x0
fffffff0096a3ec4: movk x17, #0xcda1, lsl #48
fffffff0096a3ec8: autda x16, x17
fffffff0096a3ecc: ldr x8, [x16, #232]!
fffffff0096a3ed0: mov x2, #0x0
fffffff0096a3ed4: mov x4, #0x0
fffffff0096a3ed8: mov x5, #0x0
fffffff0096a3edc: movk x16, #0xf9ff, lsl #48
fffffff0096a3ee0: blraa x8, x16
fffffff0096a3ee4: ldrb w8, [x19, #237]                   ; MEM @0xfffffff00809c0ad = 0x0
fffffff0096a3ee8: tbnz w8, #0, 0xfffffff0096a3f34
fffffff0096a3eec: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3ef0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3ef4: add x1, x1, #0xf33                     ; STR "function-power_gate" @0xfffffff0077b5f33
fffffff0096a3ef8: bl 0xfffffff0096af7b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a40
fffffff0096a3efc: mov x3, x19
fffffff0096a3f00: str x0, [x3, #248]!                    ; MEM @0xfffffff00809c0b8
fffffff0096a3f04: cbz x0, 0xfffffff0096a3fac             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb00
fffffff0096a3f08: ldp x0, x1, [x19, #216]                ; MEM @0xfffffff00809c098
fffffff0096a3f0c: ldr x16, [x0]
fffffff0096a3f10: mov x17, x0
fffffff0096a3f14: movk x17, #0xcda1, lsl #48
fffffff0096a3f18: autda x16, x17
fffffff0096a3f1c: ldr x8, [x16, #232]!
fffffff0096a3f20: mov x2, #0x0
fffffff0096a3f24: mov x4, #0x0
fffffff0096a3f28: mov x5, #0x0
fffffff0096a3f2c: movk x16, #0xf9ff, lsl #48
fffffff0096a3f30: blraa x8, x16
fffffff0096a3f34: mov w0, #0x38
fffffff0096a3f38: bl 0xfffffff0096af838                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ac0
fffffff0096a3f3c: bl 0xfffffff0096af828                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ab0
fffffff0096a3f40: str x0, [x19, #184]                    ; MEM @0xfffffff00809c078
fffffff0096a3f44: cbz x0, 0xfffffff0096a3fa4             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xaf8
fffffff0096a3f48: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3f4c: autda x16, x21
fffffff0096a3f50: mov x17, #0x2a0
fffffff0096a3f54: add x16, x16, x17
fffffff0096a3f58: ldr x8, [x16]
fffffff0096a3f5c: mov x0, x19
fffffff0096a3f60: mov w1, #0x0
fffffff0096a3f64: movk x16, #0x7d59, lsl #48
fffffff0096a3f68: blraa x8, x16
fffffff0096a3f6c: mov w0, #0x1
fffffff0096a3f70: b 0xfffffff0096a3f90                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3f74: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3f78: add x0, x0, #0xdc1                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5dc1+0x7a9dc1
fffffff0096a3f7c: b 0xfffffff0096a3f88                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xadc
fffffff0096a3f80: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3f84: add x0, x0, #0xdfa                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5dfa+0x7a9dfa
fffffff0096a3f88: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3f8c: mov w0, #0x0
fffffff0096a3f90: ldp x29, x30, [sp, #64]
fffffff0096a3f94: ldp x20, x19, [sp, #48]
fffffff0096a3f98: ldp x22, x21, [sp, #32]
fffffff0096a3f9c: add sp, sp, #0x50
fffffff0096a3fa0: retab
fffffff0096a3fa4: bl 0xfffffff0096adf80                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x208
fffffff0096a3fa8: bl 0xfffffff0096adf20                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a8
fffffff0096a3fac: bl 0xfffffff0096adf50                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1d8
fffffff0096a3fb0: bti c
fffffff0096a3fb4: pacibsp
fffffff0096a3fb8: stp x20, x19, [sp, #-32]!
fffffff0096a3fbc: stp x29, x30, [sp, #16]
fffffff0096a3fc0: add x29, sp, #0x10
fffffff0096a3fc4: mov x19, x0
fffffff0096a3fc8: cbz x1, 0xfffffff0096a400c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb60
fffffff0096a3fcc: mov x20, x1
fffffff0096a3fd0: ldr x8, [x20]
fffffff0096a3fd4: cbnz x8, 0xfffffff0096a4040            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb94
fffffff0096a3fd8: ldr x0, [x19, #216]
fffffff0096a3fdc: ldr x16, [x0]
fffffff0096a3fe0: mov x17, x0
fffffff0096a3fe4: movk x17, #0xcda1, lsl #48
fffffff0096a3fe8: autda x16, x17
fffffff0096a3fec: mov x17, #0x100
fffffff0096a3ff0: add x16, x16, x17
fffffff0096a3ff4: ldr x8, [x16]
fffffff0096a3ff8: mov x1, x20
fffffff0096a3ffc: mov w2, #0x0
fffffff0096a4000: movk x16, #0x6db9, lsl #48
fffffff0096a4004: blraa x8, x16
fffffff0096a4008: b 0xfffffff0096a3fd0                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb24
fffffff0096a400c: cbz x2, 0xfffffff0096a4050             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xba4
fffffff0096a4010: ldr x0, [x19, #216]
fffffff0096a4014: ldr x16, [x0]
fffffff0096a4018: mov x17, x0
fffffff0096a401c: movk x17, #0xcda1, lsl #48
fffffff0096a4020: autda x16, x17
fffffff0096a4024: mov x17, #0x108
fffffff0096a4028: add x16, x16, x17
fffffff0096a402c: ldr x8, [x16]
fffffff0096a4030: mov x1, x2
fffffff0096a4034: mov w2, #0x0
fffffff0096a4038: movk x16, #0xf36c, lsl #48
fffffff0096a403c: blraa x8, x16
fffffff0096a4040: mov w0, #0x0
fffffff0096a4044: ldp x29, x30, [sp, #16]
fffffff0096a4048: ldp x20, x19, [sp], #32
fffffff0096a404c: retab
fffffff0096a4050: mov w0, #0x2c2
fffffff0096a4054: movk w0, #0xe000, lsl #16
fffffff0096a4058: b 0xfffffff0096a4044                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb98
fffffff0096a405c: bti c
fffffff0096a4060: pacibsp
fffffff0096a4064: stp x26, x25, [sp, #-80]!
fffffff0096a4068: stp x24, x23, [sp, #16]
fffffff0096a406c: stp x22, x21, [sp, #32]
fffffff0096a4070: stp x20, x19, [sp, #48]
fffffff0096a4074: stp x29, x30, [sp, #64]
fffffff0096a4078: add x29, sp, #0x40
fffffff0096a407c: mov x19, x6
fffffff0096a4080: mov x20, x5
fffffff0096a4084: mov x21, x4
fffffff0096a4088: mov x22, x3
fffffff0096a408c: mov x23, x2
fffffff0096a4090: mov x25, x1
fffffff0096a4094: mov x24, x0
fffffff0096a4098: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a409c: ldr x8, [x8, #1152]                    ; MEM @0xfffffff00809c480 = 0x100000043f7b00
fffffff0096a40a0: ldr x8, [x8]
fffffff0096a40a4: cmp x1, x8
fffffff0096a40a8: b.eq 0xfffffff0096a40c8                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc1c
fffffff0096a40ac: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a40b0: ldr x8, [x8, #1168]                    ; MEM @0xfffffff00809c490 = 0x100000043632d0
fffffff0096a40b4: ldr x8, [x8]
fffffff0096a40b8: cmp x8, x25
fffffff0096a40bc: b.ne 0xfffffff0096a4120                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc74
fffffff0096a40c0: mov w0, #0x0
fffffff0096a40c4: b 0xfffffff0096a4184                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd8
fffffff0096a40c8: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a40cc: ldr x8, [x8, #1080]                    ; MEM @0xfffffff00809c438 = 0x10000000d8d798
fffffff0096a40d0: ldr x1, [x8]
fffffff0096a40d4: mov x0, x20
fffffff0096a40d8: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a40dc: cbz x0, 0xfffffff0096a417c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd0
fffffff0096a40e0: ldr x16, [x0]
fffffff0096a40e4: mov x17, x0
fffffff0096a40e8: movk x17, #0xcda1, lsl #48
fffffff0096a40ec: autda x16, x17
fffffff0096a40f0: ldr x8, [x16, #216]!
fffffff0096a40f4: movk x16, #0xd240, lsl #48
fffffff0096a40f8: blraa x8, x16
fffffff0096a40fc: ldr w8, [x0, #4]
fffffff0096a4100: mov w9, #0x7248
fffffff0096a4104: movk w9, #0x4572, lsl #16
fffffff0096a4108: cmp w8, w9
fffffff0096a410c: b.ne 0xfffffff0096a4120                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc74
fffffff0096a4110: mov w0, #0x0
fffffff0096a4114: ldr x8, [x24, #184]
fffffff0096a4118: str x8, [x19]
fffffff0096a411c: b 0xfffffff0096a4184                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd8
fffffff0096a4120: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4124: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a4128: add x7, x8, #0x3b8
fffffff0096a412c: ldr x16, [x8, #952]
fffffff0096a4130: mov x0, x24
fffffff0096a4134: mov x1, x25
fffffff0096a4138: mov x2, x23
fffffff0096a413c: mov x3, x22
fffffff0096a4140: mov x4, x21
fffffff0096a4144: mov x5, x20
fffffff0096a4148: mov x6, x19
fffffff0096a414c: ldp x29, x30, [sp, #64]
fffffff0096a4150: ldp x20, x19, [sp, #48]
fffffff0096a4154: ldp x22, x21, [sp, #32]
fffffff0096a4158: ldp x24, x23, [sp, #16]
fffffff0096a415c: ldp x26, x25, [sp], #80
fffffff0096a4160: autibsp
fffffff0096a4164: eor x17, x30, x30, lsl #1
fffffff0096a4168: tbz x17, #62, 0xfffffff0096a4170
fffffff0096a416c: brk #0xc471
fffffff0096a4170: mov x17, x7
fffffff0096a4174: movk x17, #0x988, lsl #48
fffffff0096a4178: braa x16, x17
fffffff0096a417c: mov w0, #0x2c2
fffffff0096a4180: movk w0, #0xe000, lsl #16
fffffff0096a4184: ldp x29, x30, [sp, #64]
fffffff0096a4188: ldp x20, x19, [sp, #48]
fffffff0096a418c: ldp x22, x21, [sp, #32]
fffffff0096a4190: ldp x24, x23, [sp, #16]
fffffff0096a4194: ldp x26, x25, [sp], #80
fffffff0096a4198: retab
fffffff0096a419c: bti c
fffffff0096a41a0: mov w0, #0x1
fffffff0096a41a4: ret
fffffff0096a41a8: bti c
fffffff0096a41ac: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a41b0: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a41b4: add x2, x8, #0x5b0
fffffff0096a41b8: ldr x16, [x8, #1456]
fffffff0096a41bc: mov x17, x2
fffffff0096a41c0: movk x17, #0xa9f0, lsl #48
fffffff0096a41c4: braa x16, x17
fffffff0096a41c8: bti c
fffffff0096a41cc: ldrb w8, [x0, #236]
fffffff0096a41d0: tbz w8, #0, 0xfffffff0096a41e0
fffffff0096a41d4: mov w0, #0x2c7
fffffff0096a41d8: movk w0, #0xe000, lsl #16
fffffff0096a41dc: ret
fffffff0096a41e0: pacibsp
fffffff0096a41e4: stp x22, x21, [sp, #-48]!
fffffff0096a41e8: stp x20, x19, [sp, #16]
fffffff0096a41ec: stp x29, x30, [sp, #32]
fffffff0096a41f0: add x29, sp, #0x20
fffffff0096a41f4: mov x19, x2
fffffff0096a41f8: mov x20, x1
fffffff0096a41fc: mov x21, x0
fffffff0096a4200: mov x2, x0
fffffff0096a4204: ldr x0, [x2, #240]!
fffffff0096a4208: cbnz x0, 0xfffffff0096a423c            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xd90
fffffff0096a420c: ldp x0, x1, [x21, #216]
fffffff0096a4210: ldr x16, [x0]
fffffff0096a4214: mov x17, x0
fffffff0096a4218: movk x17, #0xcda1, lsl #48
fffffff0096a421c: autda x16, x17
fffffff0096a4220: ldr x8, [x16, #232]!
fffffff0096a4224: mov x3, #0x0
fffffff0096a4228: mov x4, #0x0
fffffff0096a422c: mov x5, #0x0
fffffff0096a4230: movk x16, #0xf9ff, lsl #48
fffffff0096a4234: blraa x8, x16
fffffff0096a4238: ldr x0, [x21, #240]
fffffff0096a423c: mov w1, w20
fffffff0096a4240: mov w2, w19
fffffff0096a4244: ldr x16, [x0]
fffffff0096a4248: mov x17, x0
fffffff0096a424c: movk x17, #0xcda1, lsl #48
fffffff0096a4250: autda x16, x17
fffffff0096a4254: ldr x8, [x16, #128]!
fffffff0096a4258: mov x4, x16
fffffff0096a425c: mov x16, x8
fffffff0096a4260: mov x3, #0x0
fffffff0096a4264: ldp x29, x30, [sp, #32]
fffffff0096a4268: ldp x20, x19, [sp, #16]
fffffff0096a426c: ldp x22, x21, [sp], #48
fffffff0096a4270: autibsp
fffffff0096a4274: eor x17, x30, x30, lsl #1
fffffff0096a4278: tbz x17, #62, 0xfffffff0096a4280
fffffff0096a427c: brk #0xc471
fffffff0096a4280: mov x17, x4
fffffff0096a4284: movk x17, #0x7547, lsl #48
fffffff0096a4288: braa x16, x17
fffffff0096a428c: bti c
fffffff0096a4290: ldrb w8, [x0, #237]
fffffff0096a4294: tbz w8, #0, 0xfffffff0096a42a4
fffffff0096a4298: mov w0, #0x2c7
fffffff0096a429c: movk w0, #0xe000, lsl #16
fffffff0096a42a0: ret
fffffff0096a42a4: pacibsp
fffffff0096a42a8: stp x22, x21, [sp, #-48]!
fffffff0096a42ac: stp x20, x19, [sp, #16]
fffffff0096a42b0: stp x29, x30, [sp, #32]
fffffff0096a42b4: add x29, sp, #0x20
fffffff0096a42b8: mov x19, x3
fffffff0096a42bc: mov x20, x2
fffffff0096a42c0: mov x21, x1
fffffff0096a42c4: mov x22, x0
fffffff0096a42c8: mov x2, x0
fffffff0096a42cc: ldr x0, [x2, #248]!
fffffff0096a42d0: cbnz x0, 0xfffffff0096a4304            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xe58
fffffff0096a42d4: ldp x0, x1, [x22, #216]
fffffff0096a42d8: ldr x16, [x0]
fffffff0096a42dc: mov x17, x0
fffffff0096a42e0: movk x17, #0xcda1, lsl #48
fffffff0096a42e4: autda x16, x17
fffffff0096a42e8: ldr x8, [x16, #232]!
fffffff0096a42ec: mov x3, #0x0
fffffff0096a42f0: mov x4, #0x0
fffffff0096a42f4: mov x5, #0x0
fffffff0096a42f8: movk x16, #0xf9ff, lsl #48
fffffff0096a42fc: blraa x8, x16
fffffff0096a4300: ldr x0, [x22, #248]
fffffff0096a4304: mov w1, w21
fffffff0096a4308: mov w2, w20
fffffff0096a430c: ldr x16, [x0]
fffffff0096a4310: mov x17, x0
fffffff0096a4314: movk x17, #0xcda1, lsl #48
fffffff0096a4318: autda x16, x17
fffffff0096a431c: ldr x8, [x16, #128]!
fffffff0096a4320: mov x4, x16
fffffff0096a4324: mov x16, x8
fffffff0096a4328: mov x3, x19
fffffff0096a432c: ldp x29, x30, [sp, #32]
fffffff0096a4330: ldp x20, x19, [sp, #16]
fffffff0096a4334: ldp x22, x21, [sp], #48
fffffff0096a4338: autibsp
fffffff0096a433c: eor x17, x30, x30, lsl #1
fffffff0096a4340: tbz x17, #62, 0xfffffff0096a4348
fffffff0096a4344: brk #0xc471
fffffff0096a4348: mov x17, x4
fffffff0096a434c: movk x17, #0x7547, lsl #48
fffffff0096a4350: braa x16, x17
fffffff0096a4354: bti c
fffffff0096a4358: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a435c: bti c
fffffff0096a4360: pacibsp
fffffff0096a4364: stp x29, x30, [sp, #-16]!
fffffff0096a4368: mov x29, sp
fffffff0096a436c: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a4370: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a4374: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a4378: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a437c: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4380: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a4384: mov w3, #0x120
fffffff0096a4388: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a438c: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4390: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a4394: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a4398: mov x17, x0
fffffff0096a439c: movk x17, #0xcda1, lsl #48
fffffff0096a43a0: pacda x16, x17
fffffff0096a43a4: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a43a8: ldp x29, x30, [sp], #16
fffffff0096a43ac: retab
fffffff0096a43b0: bti c
fffffff0096a43b4: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a43b8: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a43bc: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
