fffffff0084b2864: bti c
fffffff0084b2868: ldr w8, [x0, #160]
fffffff0084b286c: cmp w2, w8
fffffff0084b2870: b.cs 0xfffffff0084b2968                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x36c
fffffff0084b2874: pacibsp
fffffff0084b2878: stp x22, x21, [sp, #-48]!
fffffff0084b287c: stp x20, x19, [sp, #16]
fffffff0084b2880: stp x29, x30, [sp, #32]
fffffff0084b2884: add x29, sp, #0x20
fffffff0084b2888: mov x21, x2
fffffff0084b288c: mov x19, x1
fffffff0084b2890: mov x20, x0
fffffff0084b2894: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2898: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b289c: ldrb w8, [x8, #1]
fffffff0084b28a0: tbz w8, #2, 0xfffffff0084b28f4
fffffff0084b28a4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b28a8: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b28ac: ldr w8, [x8]
fffffff0084b28b0: tst w8, #0xfffffff7
fffffff0084b28b4: b.eq 0xfffffff0084b28f4                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x2f8
fffffff0084b28b8: mov w4, w19
fffffff0084b28bc: ldr x8, [x20, #168]
fffffff0084b28c0: mov w2, w21
fffffff0084b28c4: mov x9, x21
fffffff0084b28c8: ubfiz x9, x9, #2, #32
fffffff0084b28cc: cmp x9, w9, sxtw
fffffff0084b28d0: add x10, x8, w9, sxtw
fffffff0084b28d4: add x16, x8, x9
fffffff0084b28d8: movk x16, #0x2bad, lsl #48
fffffff0084b28dc: csel x10, x10, x16, eq
fffffff0084b28e0: ldr w3, [x10]
fffffff0084b28e4: mov w0, #0x5070000
fffffff0084b28e8: mov x1, x20
fffffff0084b28ec: mov x5, #0x0
fffffff0084b28f0: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b28f4: ldr x8, [x20, #168]
fffffff0084b28f8: ubfiz x9, x21, #2, #32
fffffff0084b28fc: cmp x9, w9, sxtw
fffffff0084b2900: add x10, x8, w9, sxtw
fffffff0084b2904: add x16, x8, x9
fffffff0084b2908: movk x16, #0x2bad, lsl #48
fffffff0084b290c: csel x10, x10, x16, eq
fffffff0084b2910: ldr x0, [x20, #136]
fffffff0084b2914: ldr w1, [x10]
fffffff0084b2918: ldr x16, [x0]
fffffff0084b291c: mov x17, x0
fffffff0084b2920: movk x17, #0xcda1, lsl #48
fffffff0084b2924: autda x16, x17
fffffff0084b2928: mov x17, #0x568
fffffff0084b292c: add x16, x16, x17
fffffff0084b2930: ldr x8, [x16]
fffffff0084b2934: mov x3, x16
fffffff0084b2938: mov x16, x8
fffffff0084b293c: mov x2, x19
fffffff0084b2940: ldp x29, x30, [sp, #32]
fffffff0084b2944: ldp x20, x19, [sp, #16]
fffffff0084b2948: ldp x22, x21, [sp], #48
fffffff0084b294c: autibsp
fffffff0084b2950: eor x17, x30, x30, lsl #1
fffffff0084b2954: tbz x17, #62, 0xfffffff0084b295c
fffffff0084b2958: brk #0xc471
fffffff0084b295c: mov x17, x3
fffffff0084b2960: movk x17, #0x61db, lsl #48
fffffff0084b2964: braa x16, x17
fffffff0084b2968: mov w0, #0x2c7
fffffff0084b296c: movk w0, #0xe000, lsl #16
fffffff0084b2970: ret
fffffff0084b2974: bti c
fffffff0084b2978: ldr w8, [x0, #176]
fffffff0084b297c: cmp w3, w8
fffffff0084b2980: b.cs 0xfffffff0084b2a84                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x488
fffffff0084b2984: pacibsp
fffffff0084b2988: stp x22, x21, [sp, #-48]!
fffffff0084b298c: stp x20, x19, [sp, #16]
fffffff0084b2990: stp x29, x30, [sp, #32]
fffffff0084b2994: add x29, sp, #0x20
fffffff0084b2998: mov x21, x3
fffffff0084b299c: mov x19, x2
fffffff0084b29a0: mov x20, x1
fffffff0084b29a4: mov x22, x0
fffffff0084b29a8: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b29ac: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b29b0: ldrb w8, [x8, #1]
fffffff0084b29b4: tbz w8, #2, 0xfffffff0084b2a0c
fffffff0084b29b8: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b29bc: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b29c0: ldr w8, [x8]
fffffff0084b29c4: tst w8, #0xfffffff7
fffffff0084b29c8: b.eq 0xfffffff0084b2a0c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x410
fffffff0084b29cc: mov w4, w20
fffffff0084b29d0: ldr x8, [x22, #184]
fffffff0084b29d4: mov w2, w21
fffffff0084b29d8: mov x9, x21
fffffff0084b29dc: ubfiz x9, x9, #2, #32
fffffff0084b29e0: cmp x9, w9, sxtw
fffffff0084b29e4: add x10, x8, w9, sxtw
fffffff0084b29e8: add x16, x8, x9
fffffff0084b29ec: movk x16, #0x2bad, lsl #48
fffffff0084b29f0: csel x10, x10, x16, eq
fffffff0084b29f4: ldr w3, [x10]
fffffff0084b29f8: mov w0, #0x4
fffffff0084b29fc: movk w0, #0x507, lsl #16
fffffff0084b2a00: mov x1, x22
fffffff0084b2a04: mov x5, #0x0
fffffff0084b2a08: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b2a0c: ldr x8, [x22, #184]
fffffff0084b2a10: ubfiz x9, x21, #2, #32
fffffff0084b2a14: cmp x9, w9, sxtw
fffffff0084b2a18: add x10, x8, w9, sxtw
fffffff0084b2a1c: add x16, x8, x9
fffffff0084b2a20: movk x16, #0x2bad, lsl #48
fffffff0084b2a24: csel x10, x10, x16, eq
fffffff0084b2a28: ldr x0, [x22, #136]
fffffff0084b2a2c: ldr w1, [x10]
fffffff0084b2a30: ldr x16, [x0]
fffffff0084b2a34: mov x17, x0
fffffff0084b2a38: movk x17, #0xcda1, lsl #48
fffffff0084b2a3c: autda x16, x17
fffffff0084b2a40: mov x17, #0x570
fffffff0084b2a44: add x16, x16, x17
fffffff0084b2a48: ldr x8, [x16]
fffffff0084b2a4c: mov x4, x16
fffffff0084b2a50: mov x16, x8
fffffff0084b2a54: mov x2, x20
fffffff0084b2a58: mov x3, x19
fffffff0084b2a5c: ldp x29, x30, [sp, #32]
fffffff0084b2a60: ldp x20, x19, [sp, #16]
fffffff0084b2a64: ldp x22, x21, [sp], #48
fffffff0084b2a68: autibsp
fffffff0084b2a6c: eor x17, x30, x30, lsl #1
fffffff0084b2a70: tbz x17, #62, 0xfffffff0084b2a78
fffffff0084b2a74: brk #0xc471
fffffff0084b2a78: mov x17, x4
fffffff0084b2a7c: movk x17, #0x17da, lsl #48
fffffff0084b2a80: braa x16, x17
fffffff0084b2a84: mov w0, #0x2c7
fffffff0084b2a88: movk w0, #0xe000, lsl #16
fffffff0084b2a8c: ret
fffffff0084b2a90: bti c
fffffff0084b2a94: ldr w8, [x0, #192]
fffffff0084b2a98: cmp w2, w8
fffffff0084b2a9c: b.cs 0xfffffff0084b2af8                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x4fc
fffffff0084b2aa0: pacibsp
fffffff0084b2aa4: stp x22, x21, [sp, #-48]!
fffffff0084b2aa8: stp x20, x19, [sp, #16]
fffffff0084b2aac: stp x29, x30, [sp, #32]
fffffff0084b2ab0: add x29, sp, #0x20
fffffff0084b2ab4: mov x19, x1
fffffff0084b2ab8: mov x20, x0
fffffff0084b2abc: ldr x8, [x0, #200]
fffffff0084b2ac0: add x8, x8, #0x4
fffffff0084b2ac4: cbz w2, 0xfffffff0084b2b04             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x508
fffffff0084b2ac8: ldr w9, [x8]
fffffff0084b2acc: add w9, w9, #0x1
fffffff0084b2ad0: ubfiz x9, x9, #2, #32
fffffff0084b2ad4: cmp x9, w9, sxtw
fffffff0084b2ad8: add x21, x8, w9, sxtw
fffffff0084b2adc: add x16, x8, x9
fffffff0084b2ae0: movk x16, #0x2bad, lsl #48
fffffff0084b2ae4: csel x21, x21, x16, eq
fffffff0084b2ae8: mov x8, x21
fffffff0084b2aec: sub w2, w2, #0x1
fffffff0084b2af0: cbnz w2, 0xfffffff0084b2ac8            ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x4cc
fffffff0084b2af4: b 0xfffffff0084b2b08                   ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x50c
fffffff0084b2af8: mov w0, #0x2c7
fffffff0084b2afc: movk w0, #0xe000, lsl #16
fffffff0084b2b00: ret
fffffff0084b2b04: mov x21, x8
fffffff0084b2b08: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2b0c: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b2b10: ldrb w8, [x8, #1]
fffffff0084b2b14: tbz w8, #2, 0xfffffff0084b2b4c
fffffff0084b2b18: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2b1c: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b2b20: ldr w8, [x8]
fffffff0084b2b24: tst w8, #0xfffffff7
fffffff0084b2b28: b.eq 0xfffffff0084b2b4c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x550
fffffff0084b2b2c: mov w4, w19
fffffff0084b2b30: mov w0, #0x8
fffffff0084b2b34: movk w0, #0x507, lsl #16
fffffff0084b2b38: mov x1, x20
fffffff0084b2b3c: mov w2, #0xffffffff
fffffff0084b2b40: mov x3, #0x0
fffffff0084b2b44: mov x5, #0x0
fffffff0084b2b48: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b2b4c: ldr x0, [x20, #136]
fffffff0084b2b50: ldr x16, [x0]
fffffff0084b2b54: mov x17, x0
fffffff0084b2b58: movk x17, #0xcda1, lsl #48
fffffff0084b2b5c: autda x16, x17
fffffff0084b2b60: mov x17, #0x578
fffffff0084b2b64: add x16, x16, x17
fffffff0084b2b68: ldr x8, [x16]
fffffff0084b2b6c: mov x3, x16
fffffff0084b2b70: mov x16, x8
fffffff0084b2b74: mov x1, x21
fffffff0084b2b78: mov x2, x19
fffffff0084b2b7c: ldp x29, x30, [sp, #32]
fffffff0084b2b80: ldp x20, x19, [sp, #16]
fffffff0084b2b84: ldp x22, x21, [sp], #48
fffffff0084b2b88: autibsp
fffffff0084b2b8c: eor x17, x30, x30, lsl #1
fffffff0084b2b90: tbz x17, #62, 0xfffffff0084b2b98
fffffff0084b2b94: brk #0xc471
fffffff0084b2b98: mov x17, x3
fffffff0084b2b9c: movk x17, #0x1565, lsl #48
fffffff0084b2ba0: braa x16, x17
fffffff0084b2ba4: bti c
fffffff0084b2ba8: pacibsp
fffffff0084b2bac: stp x22, x21, [sp, #-48]!
fffffff0084b2bb0: stp x20, x19, [sp, #16]
fffffff0084b2bb4: stp x29, x30, [sp, #32]
fffffff0084b2bb8: add x29, sp, #0x20
fffffff0084b2bbc: mov x19, x2
fffffff0084b2bc0: mov x20, x1
fffffff0084b2bc4: mov x21, x0
fffffff0084b2bc8: bl 0xfffffff0084fc27c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x320
fffffff0084b2bcc: tbz w0, #0, 0xfffffff0084b2be4
fffffff0084b2bd0: mov w0, #0x1
fffffff0084b2bd4: ldp x29, x30, [sp, #32]
fffffff0084b2bd8: ldp x20, x19, [sp, #16]
fffffff0084b2bdc: ldp x22, x21, [sp], #48
fffffff0084b2be0: retab
fffffff0084b2be4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2be8: ldr x8, [x8, #2064]                    ; MEM @0xfffffff007e13810 = 0x10000000d546c0
fffffff0084b2bec: add x3, x8, #0x210
fffffff0084b2bf0: ldr x16, [x8, #528]
fffffff0084b2bf4: mov x0, x21
fffffff0084b2bf8: mov x1, x20
fffffff0084b2bfc: mov x2, x19
fffffff0084b2c00: ldp x29, x30, [sp, #32]
fffffff0084b2c04: ldp x20, x19, [sp, #16]
fffffff0084b2c08: ldp x22, x21, [sp], #48
fffffff0084b2c0c: autibsp
fffffff0084b2c10: eor x17, x30, x30, lsl #1
fffffff0084b2c14: tbz x17, #62, 0xfffffff0084b2c1c
fffffff0084b2c18: brk #0xc471
fffffff0084b2c1c: mov x17, x3
fffffff0084b2c20: movk x17, #0x617d, lsl #48
fffffff0084b2c24: braa x16, x17
fffffff0084b2c28: bti c
fffffff0084b2c2c: ret
fffffff0084b2c30: bti c
fffffff0084b2c34: pacibsp
fffffff0084b2c38: stp x22, x21, [sp, #-48]!
fffffff0084b2c3c: stp x20, x19, [sp, #16]
fffffff0084b2c40: stp x29, x30, [sp, #32]
fffffff0084b2c44: add x29, sp, #0x20
fffffff0084b2c48: mov x19, x0
fffffff0084b2c4c: ldr x16, [x0]
fffffff0084b2c50: mov x17, x0
fffffff0084b2c54: movk x17, #0xcda1, lsl #48
fffffff0084b2c58: autda x16, x17
fffffff0084b2c5c: mov x17, #0x3d8
fffffff0084b2c60: add x16, x16, x17
fffffff0084b2c64: ldr x8, [x16]
fffffff0084b2c68: movk x16, #0xe213, lsl #48
fffffff0084b2c6c: blraa x8, x16
fffffff0084b2c70: cbnz x0, 0xfffffff0084b2cfc            ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x700
fffffff0084b2c74: adrp x21, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2c78: add x21, x21, #0xc88                   ; ADDR @0xfffffff00b3fbc88
fffffff0084b2c7c: mov x20, x19
fffffff0084b2c80: ldr x16, [x20]
fffffff0084b2c84: mov x17, x20
fffffff0084b2c88: movk x17, #0xcda1, lsl #48
fffffff0084b2c8c: autda x16, x17
fffffff0084b2c90: mov x17, #0x370
fffffff0084b2c94: add x16, x16, x17
fffffff0084b2c98: ldr x8, [x16]
fffffff0084b2c9c: mov x0, x20
fffffff0084b2ca0: movk x16, #0x93b7, lsl #48
fffffff0084b2ca4: blraa x8, x16
fffffff0084b2ca8: cbz x0, 0xfffffff0084b2d10             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x714
fffffff0084b2cac: mov x20, x0
fffffff0084b2cb0: mov x1, x21
fffffff0084b2cb4: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2cb8: cbz x0, 0xfffffff0084b2c80             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x684
fffffff0084b2cbc: ldr x16, [x20]
fffffff0084b2cc0: mov x17, x20
fffffff0084b2cc4: movk x17, #0xcda1, lsl #48
fffffff0084b2cc8: autda x16, x17
fffffff0084b2ccc: mov x17, #0x3c8
fffffff0084b2cd0: add x16, x16, x17
fffffff0084b2cd4: ldr x8, [x16]
fffffff0084b2cd8: mov x0, x20
fffffff0084b2cdc: mov w1, #0x0
fffffff0084b2ce0: movk x16, #0x6c99, lsl #48
fffffff0084b2ce4: blraa x8, x16
fffffff0084b2ce8: mov x2, x0
fffffff0084b2cec: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084b2cf0: add x1, x1, #0x2ae                     ; STR "reg" @0xfffffff0071622ae
fffffff0084b2cf4: mov x0, x19
fffffff0084b2cf8: bl 0xfffffff0084fc29c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x340
fffffff0084b2cfc: mov w0, #0x0
fffffff0084b2d00: ldp x29, x30, [sp, #32]
fffffff0084b2d04: ldp x20, x19, [sp, #16]
fffffff0084b2d08: ldp x22, x21, [sp], #48
fffffff0084b2d0c: retab
fffffff0084b2d10: mov w0, #0x2bc
fffffff0084b2d14: movk w0, #0xe000, lsl #16
fffffff0084b2d18: b 0xfffffff0084b2d00                   ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x704
