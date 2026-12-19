fffffff0096a2d50: pacibsp
fffffff0096a2d54: stp x29, x30, [sp, #-16]!
fffffff0096a2d58: mov x29, sp
fffffff0096a2d5c: adrp x0, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2d60: add x0, x0, #0x3c8                     ; ADDR @0xfffffff00b4663c8
fffffff0096a2d64: adrp x1, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff0096a2d68: add x1, x1, #0xc50                     ; STR "AppleT8110DART" @0xfffffff0077b2c50
fffffff0096a2d6c: adrp x2, 0xfffffff008099000            ; page @0xfffffff008099000
fffffff0096a2d70: ldr x2, [x2, #1536]                    ; MEM @0xfffffff008099600 = 0x10000004496fa0
fffffff0096a2d74: mov w3, #0x1968
fffffff0096a2d78: bl 0xfffffff0096a35f0                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x144
fffffff0096a2d7c: adrp x16, 0xfffffff008098000           ; page @0xfffffff008098000
fffffff0096a2d80: add x16, x16, #0xd10                   ; ADDR @0xfffffff008098d10
fffffff0096a2d84: add x16, x16, #0x10                    ; ADDR @0xfffffff008098d20
fffffff0096a2d88: mov x17, x0
fffffff0096a2d8c: movk x17, #0xcda1, lsl #48
fffffff0096a2d90: pacda x16, x17
fffffff0096a2d94: str x16, [x0]                          ; MEM @0xfffffff00b4663c8
fffffff0096a2d98: ldp x29, x30, [sp], #16
fffffff0096a2d9c: retab
fffffff0096a2da0: bti c
fffffff0096a2da4: adrp x0, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2da8: add x0, x0, #0x3c8                     ; ADDR @0xfffffff00b4663c8
fffffff0096a2dac: b 0xfffffff0096a3600                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x154
fffffff0096a2db0: str x9, [sp, #32]
fffffff0096a2db4: adrp x9, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a2db8: add x9, x9, #0x61                      ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a2dbc: stp x19, x9, [sp, #16]
fffffff0096a2dc0: stp x20, x8, [sp]
fffffff0096a2dc4: adrp x0, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a2dc8: add x0, x0, #0x27b                     ; STR ""%s: translation not permitted for %s SID (%d)" @%s:%d" @0xfffffff0077b327b
fffffff0096a2dcc: eor x16, x30, x30, lsl #1
fffffff0096a2dd0: tbz x16, #62, 0xfffffff0096a2dd8
fffffff0096a2dd4: brk #0xc471
fffffff0096a2dd8: b 0xfffffff0096a3770                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a2ddc: stp x10, x9, [sp, #16]
fffffff0096a2de0: stp x8, x11, [sp]
fffffff0096a2de4: adrp x0, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a2de8: add x0, x0, #0x35                      ; STR ""%s: max %s instances exceeded" @%s:%d" @0xfffffff0077b3035
fffffff0096a2dec: eor x16, x30, x30, lsl #1
fffffff0096a2df0: tbz x16, #62, 0xfffffff0096a2df8
fffffff0096a2df4: brk #0xc471
fffffff0096a2df8: b 0xfffffff0096a3770                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a2dfc: stp x10, x9, [sp, #16]
fffffff0096a2e00: stp x8, x11, [sp]
fffffff0096a2e04: adrp x0, 0xfffffff0077b4000            ; page @0xfffffff0077b4000
fffffff0096a2e08: add x0, x0, #0x36e                     ; STR ""%s: Missing '%s' property" @%s:%d" @0xfffffff0077b436e
fffffff0096a2e0c: eor x16, x30, x30, lsl #1
fffffff0096a2e10: tbz x16, #62, 0xfffffff0096a2e18
fffffff0096a2e14: brk #0xc471
fffffff0096a2e18: b 0xfffffff0096a3770                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a2e1c: adrp x8, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a2e20: add x8, x8, #0x2bb                     ; STR "exclave" @0xfffffff0077b32bb
fffffff0096a2e24: adrp x9, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a2e28: add x9, x9, #0x2b2                     ; STR "bypassed" @0xfffffff0077b32b2
fffffff0096a2e2c: cmp w0, #0x0
fffffff0096a2e30: csel x8, x9, x8, ne
fffffff0096a2e34: ret
fffffff0096a2e38: adrp x10, 0xfffffff0077b3000           ; page @0xfffffff0077b3000
fffffff0096a2e3c: add x10, x10, #0x61                    ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a2e40: stp x10, x9, [sp, #8]
fffffff0096a2e44: str x8, [sp]
fffffff0096a2e48: ret
fffffff0096a2e4c: bti c
fffffff0096a2e50: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2e54: add x8, x8, #0x3b8                     ; ADDR @0xfffffff00b4663b8
fffffff0096a2e58: ldr x16, [x8]                          ; MEM @0xfffffff00b4663b8 = 0x0
fffffff0096a2e5c: cbz x16, 0xfffffff0096a2e68            ; _OUTLINED_FUNCTION_2+0x4c
fffffff0096a2e60: mov x17, #0xe4fe
fffffff0096a2e64: braa x16, x17
fffffff0096a2e68: mov w0, #0x0
fffffff0096a2e6c: ret
fffffff0096a2e70: bti c
fffffff0096a2e74: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2e78: add x8, x8, #0x2f0                     ; ADDR @0xfffffff00b4662f0
fffffff0096a2e7c: add x0, x8, #0x10                      ; STR "com.apple.driver.AppleT8110DART" @0xfffffff00b466300
fffffff0096a2e80: ret
fffffff0096a2e84: bti c
fffffff0096a2e88: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2e8c: add x8, x8, #0x2f0                     ; ADDR @0xfffffff00b4662f0
fffffff0096a2e90: add x0, x8, #0x50                      ; STR "1.0.0d1" @0xfffffff00b466340
fffffff0096a2e94: ret
fffffff0096a2e98: bti c
fffffff0096a2e9c: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2ea0: add x8, x8, #0x2f0                     ; ADDR @0xfffffff00b4662f0
fffffff0096a2ea4: ldr w0, [x8, #12]                      ; MEM @0xfffffff00b4662fc = 0x2e6d6f63ffffffff
fffffff0096a2ea8: ret
fffffff0096a2eac: bti c
fffffff0096a2eb0: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a2eb4: add x8, x8, #0x3c0                     ; ADDR @0xfffffff00b4663c0
fffffff0096a2eb8: ldr x16, [x8]                          ; MEM @0xfffffff00b4663c0 = 0x0
fffffff0096a2ebc: cbz x16, 0xfffffff0096a2ec8            ; _OUTLINED_FUNCTION_2+0xac
fffffff0096a2ec0: mov x17, #0xe4fe
fffffff0096a2ec4: braa x16, x17
fffffff0096a2ec8: mov w0, #0x0
fffffff0096a2ecc: ret
fffffff0096a2ed0: bti c
fffffff0096a2ed4: pacibsp
fffffff0096a2ed8: sub sp, sp, #0x30
fffffff0096a2edc: stp x29, x30, [sp, #32]
fffffff0096a2ee0: add x29, sp, #0x20
fffffff0096a2ee4: ldr x8, [x0, #3120]
fffffff0096a2ee8: mov w9, #0xb0
fffffff0096a2eec: adrp x10, 0xfffffff0077b3000           ; page @0xfffffff0077b3000
fffffff0096a2ef0: add x10, x10, #0x61                    ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a2ef4: adrp x11, 0xfffffff0077b3000           ; page @0xfffffff0077b3000
fffffff0096a2ef8: add x11, x11, #0x89                    ; STR "PSWRDIS" @0xfffffff0077b3089
fffffff0096a2efc: bl 0xfffffff0096a2ddc                  ; _OUTLINED_FUNCTION_1
