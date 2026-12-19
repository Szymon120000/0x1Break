fffffff0096a1c1c: bti c
fffffff0096a1c20: pacibsp
fffffff0096a1c24: sub sp, sp, #0xc0
fffffff0096a1c28: stp x28, x27, [sp, #96]
fffffff0096a1c2c: stp x26, x25, [sp, #112]
fffffff0096a1c30: stp x24, x23, [sp, #128]
fffffff0096a1c34: stp x22, x21, [sp, #144]
fffffff0096a1c38: stp x20, x19, [sp, #160]
fffffff0096a1c3c: stp x29, x30, [sp, #176]
fffffff0096a1c40: add x29, sp, #0xb0
fffffff0096a1c44: ldr w8, [x0, #184]
fffffff0096a1c48: cmp w8, #0x2
fffffff0096a1c4c: b.ne 0xfffffff0096a1dc8                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x1ac
fffffff0096a1c50: mov x19, x0
fffffff0096a1c54: ldr w8, [x0, #6064]
fffffff0096a1c58: cbz w8, 0xfffffff0096a1dc8             ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x1ac
fffffff0096a1c5c: mov x22, #0x0
fffffff0096a1c60: cmp w1, #0x0
fffffff0096a1c64: mov w9, #0x2
fffffff0096a1c68: mov w10, #0x12
fffffff0096a1c6c: csel w24, w10, w9, ne
fffffff0096a1c70: mov w9, #0x14e0
fffffff0096a1c74: add x25, x19, x9
fffffff0096a1c78: mov w9, #0x17c0
fffffff0096a1c7c: add x26, x19, x9
fffffff0096a1c80: mov w9, #0x16a0
fffffff0096a1c84: add x9, x19, x9
fffffff0096a1c88: str x9, [sp, #88]
fffffff0096a1c8c: adrp x9, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1c90: add x9, x9, #0x559                     ; STR "still" @0xfffffff0077b5559
fffffff0096a1c94: adrp x10, 0xfffffff0077b5000           ; page @0xfffffff0077b5000
fffffff0096a1c98: add x10, x10, #0x555                   ; STR "not" @0xfffffff0077b5555
fffffff0096a1c9c: csel x9, x10, x9, ne
fffffff0096a1ca0: str x9, [sp, #80]
fffffff0096a1ca4: ldr w9, [x19, #5336]
fffffff0096a1ca8: cbz w9, 0xfffffff0096a1dbc             ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x1a0
fffffff0096a1cac: mov x28, #0x0
fffffff0096a1cb0: mov w8, #0x18
fffffff0096a1cb4: mov x9, #0x10
fffffff0096a1cb8: madd x20, x22, x8, x9
fffffff0096a1cbc: mov x8, x22
fffffff0096a1cc0: stp x8, x8, [sp, #64]
fffffff0096a1cc4: lsl x8, x28, #7
fffffff0096a1cc8: sub x8, x8, x28, lsl #4
fffffff0096a1ccc: add x23, x25, x8
fffffff0096a1cd0: eor x16, x25, x23
fffffff0096a1cd4: tst x16, #0xffc0000000000000
fffffff0096a1cd8: b.eq 0xfffffff0096a1ce0                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0xc4
fffffff0096a1cdc: movk x23, #0xc8a2, lsl #48
fffffff0096a1ce0: ldr x8, [x26, x20]
fffffff0096a1ce4: cbz x8, 0xfffffff0096a1de8             ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x1cc
fffffff0096a1ce8: add x9, x23, #0x18
fffffff0096a1cec: ldr w9, [x9, x22, lsl #2]
fffffff0096a1cf0: lsl w9, w9, #6
fffffff0096a1cf4: add w9, w9, #0x100
fffffff0096a1cf8: ldr w8, [x8, w9, uxtw]
fffffff0096a1cfc: cmp w8, w24
fffffff0096a1d00: b.eq 0xfffffff0096a1da8                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x18c
fffffff0096a1d04: ldr x8, [sp, #88]
fffffff0096a1d08: ldrb w8, [x8]
fffffff0096a1d0c: tbz w8, #0, 0xfffffff0096a1e0c
fffffff0096a1d10: bl 0xfffffff0096a3760                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2b4
fffffff0096a1d14: mov x21, x0
fffffff0096a1d18: ldr x27, [x19, #3120]
fffffff0096a1d1c: ldr x0, [x23]
fffffff0096a1d20: ldr x16, [x0]
fffffff0096a1d24: mov x17, x0
fffffff0096a1d28: movk x17, #0xcda1, lsl #48
fffffff0096a1d2c: autda x16, x17
fffffff0096a1d30: ldr x8, [x16, #168]!
fffffff0096a1d34: movk x16, #0x2987, lsl #48
fffffff0096a1d38: blraa x8, x16
fffffff0096a1d3c: cbz w21, 0xfffffff0096a1d74            ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x158
fffffff0096a1d40: ldp x8, x9, [sp, #72]
fffffff0096a1d44: stp x28, x9, [sp, #48]
fffffff0096a1d48: stp x8, x0, [sp, #32]
fffffff0096a1d4c: adrp x8, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1d50: add x8, x8, #0x544                     ; STR "_gapfAssertState" @0xfffffff0077b5544
fffffff0096a1d54: stp x8, x27, [sp, #16]
fffffff0096a1d58: adrp x8, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff0096a1d5c: add x8, x8, #0xc50                     ; STR "AppleT8110DART" @0xfffffff0077b2c50
fffffff0096a1d60: stp x27, x8, [sp]
fffffff0096a1d64: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1d68: add x0, x0, #0x4f6                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b54f6+0x7a94f6
fffffff0096a1d6c: bl 0xfffffff0096a3570                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc4
fffffff0096a1d70: b 0xfffffff0096a1da8                   ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x18c
fffffff0096a1d74: ldr x8, [sp, #80]
fffffff0096a1d78: stp x28, x8, [sp, #48]
fffffff0096a1d7c: ldr x8, [sp, #64]
fffffff0096a1d80: stp x8, x0, [sp, #32]
fffffff0096a1d84: adrp x8, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1d88: add x8, x8, #0x544                     ; STR "_gapfAssertState" @0xfffffff0077b5544
fffffff0096a1d8c: stp x8, x27, [sp, #16]
fffffff0096a1d90: adrp x8, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff0096a1d94: add x8, x8, #0xc50                     ; STR "AppleT8110DART" @0xfffffff0077b2c50
fffffff0096a1d98: stp x27, x8, [sp]
fffffff0096a1d9c: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1da0: add x0, x0, #0x4f6                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b54f6+0x7a94f6
fffffff0096a1da4: bl 0xfffffff0096a3740                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x294
fffffff0096a1da8: add x28, x28, #0x1
fffffff0096a1dac: ldr w9, [x19, #5336]
fffffff0096a1db0: cmp x28, x9
fffffff0096a1db4: b.cc 0xfffffff0096a1cc4                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0xa8
fffffff0096a1db8: ldr w8, [x19, #6064]
fffffff0096a1dbc: add x22, x22, #0x1
fffffff0096a1dc0: cmp x22, x8
fffffff0096a1dc4: b.cc 0xfffffff0096a1ca8                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x8c
fffffff0096a1dc8: ldp x29, x30, [sp, #176]
fffffff0096a1dcc: ldp x20, x19, [sp, #160]
fffffff0096a1dd0: ldp x22, x21, [sp, #144]
fffffff0096a1dd4: ldp x24, x23, [sp, #128]
fffffff0096a1dd8: ldp x26, x25, [sp, #112]
fffffff0096a1ddc: ldp x28, x27, [sp, #96]
fffffff0096a1de0: add sp, sp, #0xc0
fffffff0096a1de4: retab
fffffff0096a1de8: ldr x8, [x19, #3120]
fffffff0096a1dec: mov w9, #0x50d
fffffff0096a1df0: adrp x10, 0xfffffff0077b5000           ; page @0xfffffff0077b5000
fffffff0096a1df4: add x10, x10, #0x59f                   ; STR "/AppleT8110DART.h" @0xfffffff0077b559f
fffffff0096a1df8: stp x10, x9, [sp, #8]
fffffff0096a1dfc: str x8, [sp]
fffffff0096a1e00: adrp x0, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff0096a1e04: add x0, x0, #0xfa1                     ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff0096a1e08: bl 0xfffffff0096a3770                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a1e0c: ldr x19, [x19, #3120]
fffffff0096a1e10: ldr x0, [x23]
fffffff0096a1e14: ldr x16, [x0]
fffffff0096a1e18: mov x17, x0
fffffff0096a1e1c: movk x17, #0xcda1, lsl #48
fffffff0096a1e20: autda x16, x17
fffffff0096a1e24: ldr x8, [x16, #168]!
fffffff0096a1e28: movk x16, #0x2987, lsl #48
fffffff0096a1e2c: blraa x8, x16
fffffff0096a1e30: mov w8, #0x153c
fffffff0096a1e34: str x8, [sp, #48]
fffffff0096a1e38: adrp x8, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a1e3c: add x9, x8, #0x61                      ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a1e40: ldr x8, [sp, #80]
fffffff0096a1e44: stp x8, x9, [sp, #32]
fffffff0096a1e48: stp x0, x28, [sp, #16]
fffffff0096a1e4c: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a1e50: add x0, x0, #0x55f                     ; STR ""%s gapf %x instance %s[%u] clock protection %s enabled" @%s:%d" @0xfffffff0077b555f
fffffff0096a1e54: stp x19, x22, [sp]
fffffff0096a1e58: bl 0xfffffff0096a3770                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a1e5c: bti c
fffffff0096a1e60: ldr w8, [x0, #2460]                    ; MEM @0xfffffff0077b5efb = 0x675f6b636f6c632d
fffffff0096a1e64: cmp w2, w8
fffffff0096a1e68: b.cs 0xfffffff0096a1ea4                ; __ZN14AppleT8110DART16_gapfAssertStateEb+0x288
fffffff0096a1e6c: ldr x8, [x0, #3152]                    ; MEM @0xfffffff0077b61af = 0x63756220796b6165
fffffff0096a1e70: add x8, x8, #0x20
fffffff0096a1e74: mov w9, #0x70
fffffff0096a1e78: umull x9, w1, w9
fffffff0096a1e7c: cmp x9, w9, sxtw
fffffff0096a1e80: add x10, x8, w9, sxtw
fffffff0096a1e84: add x16, x8, x9
fffffff0096a1e88: movk x16, #0x2bad, lsl #48
fffffff0096a1e8c: csel x10, x10, x16, eq
fffffff0096a1e90: ldr x8, [x10]
fffffff0096a1e94: add w9, w2, #0x500
fffffff0096a1e98: and w9, w9, #0x3fffffff
fffffff0096a1e9c: ldr w0, [x8, w9, uxtw #2]
fffffff0096a1ea0: ret
fffffff0096a1ea4: pacibsp
fffffff0096a1ea8: sub sp, sp, #0x30
fffffff0096a1eac: stp x29, x30, [sp, #32]
fffffff0096a1eb0: add x29, sp, #0x20
fffffff0096a1eb4: ldr x8, [x0, #3120]
fffffff0096a1eb8: mov w9, #0x3ad
fffffff0096a1ebc: adrp x10, 0xfffffff0077b5000           ; page @0xfffffff0077b5000
fffffff0096a1ec0: add x10, x10, #0x59f                   ; STR "/AppleT8110DART.h" @0xfffffff0077b559f
fffffff0096a1ec4: stp x10, x9, [sp, #8]
fffffff0096a1ec8: str x8, [sp]
fffffff0096a1ecc: adrp x0, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff0096a1ed0: add x0, x0, #0xfa1                     ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff0096a1ed4: bl 0xfffffff0096a3770                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
