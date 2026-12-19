fffffff009cd1c40: pacibsp
fffffff009cd1c44: sub sp, sp, #0x20
fffffff009cd1c48: stp x29, x30, [sp, #16]
fffffff009cd1c4c: add x29, sp, #0x10
fffffff009cd1c50: adrp x8, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1c54: add x8, x8, #0xf93                     ; STR "IODART.cpp" @0xfffffff0078b7f93
fffffff009cd1c58: mov w9, #0x161
fffffff009cd1c5c: stp x8, x9, [sp]
fffffff009cd1c60: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cd1c64: add x0, x0, #0x126                     ; STR ""unsupported" @%s:%d" @0xfffffff0078b8126
fffffff009cd1c68: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cd1c6c: bti c
fffffff009cd1c70: pacibsp
fffffff009cd1c74: sub sp, sp, #0x20
fffffff009cd1c78: stp x29, x30, [sp, #16]
fffffff009cd1c7c: add x29, sp, #0x10
fffffff009cd1c80: adrp x8, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1c84: add x8, x8, #0xf93                     ; STR "IODART.cpp" @0xfffffff0078b7f93
fffffff009cd1c88: mov w9, #0x168
fffffff009cd1c8c: stp x8, x9, [sp]
fffffff009cd1c90: adrp x0, 0xfffffff0078b8000            ; page @0xfffffff0078b8000
fffffff009cd1c94: add x0, x0, #0x126                     ; STR ""unsupported" @%s:%d" @0xfffffff0078b8126
fffffff009cd1c98: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cd1c9c: bti c
fffffff009cd1ca0: pacibsp
fffffff009cd1ca4: sub sp, sp, #0x20
fffffff009cd1ca8: stp x29, x30, [sp, #16]
fffffff009cd1cac: add x29, sp, #0x10
fffffff009cd1cb0: adrp x8, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1cb4: add x8, x8, #0xf39                     ; STR "/IODART.cpp" @0xfffffff0078b7f39
fffffff009cd1cb8: mov w9, #0x3d
fffffff009cd1cbc: stp x8, x9, [sp]
fffffff009cd1cc0: adrp x0, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1cc4: add x0, x0, #0xf23                     ; STR "%s:%u: REQUIRE failed" @0xfffffff0078b7f23
fffffff009cd1cc8: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cd1ccc: bti c
fffffff009cd1cd0: pacibsp
fffffff009cd1cd4: sub sp, sp, #0x50
fffffff009cd1cd8: stp x20, x19, [sp, #48]
fffffff009cd1cdc: stp x29, x30, [sp, #64]
fffffff009cd1ce0: add x29, sp, #0x40
fffffff009cd1ce4: mov x19, x1
fffffff009cd1ce8: ldr x16, [x0]                          ; MEM @0xfffffff0078b7f23 = 0x52203a75253a7325
fffffff009cd1cec: mov x17, x0
fffffff009cd1cf0: movk x17, #0xcda1, lsl #48
fffffff009cd1cf4: autda x16, x17
fffffff009cd1cf8: mov x17, #0x1e8
fffffff009cd1cfc: add x16, x16, x17
fffffff009cd1d00: ldr x8, [x16]
fffffff009cd1d04: mov x1, #0x0
fffffff009cd1d08: movk x16, #0xc9c, lsl #48
fffffff009cd1d0c: blraa x8, x16
fffffff009cd1d10: ldr x8, [x19]
fffffff009cd1d14: mov w9, #0x41
fffffff009cd1d18: str x9, [sp, #32]
fffffff009cd1d1c: adrp x9, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1d20: add x9, x9, #0xf93                     ; STR "IODART.cpp" @0xfffffff0078b7f93
fffffff009cd1d24: stp x8, x9, [sp, #16]
fffffff009cd1d28: mov x8, #0xc48
fffffff009cd1d2c: movk x8, #0x2101, lsl #32
fffffff009cd1d30: movk x8, #0xda00, lsl #48
fffffff009cd1d34: stp x0, x8, [sp]
fffffff009cd1d38: adrp x0, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1d3c: add x0, x0, #0xf45                     ; STR ""%s: Incompatible DART interface: expected 0x%016llx actual 0x%016llx" @%s:%d" @0xfffffff0078b7f45
fffffff009cd1d40: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cd1d44: bti c
fffffff009cd1d48: pacibsp
fffffff009cd1d4c: sub sp, sp, #0x20
fffffff009cd1d50: stp x29, x30, [sp, #16]
fffffff009cd1d54: add x29, sp, #0x10
fffffff009cd1d58: adrp x8, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1d5c: add x8, x8, #0xf93                     ; STR "IODART.cpp" @0xfffffff0078b7f93
fffffff009cd1d60: mov w9, #0x6f
fffffff009cd1d64: stp x8, x9, [sp]
fffffff009cd1d68: adrp x0, 0xfffffff0078b7000            ; page @0xfffffff0078b7000
fffffff009cd1d6c: add x0, x0, #0xffe                     ; STR ""%s: failed to create globalMapperProperties" @%s:%d" @0xfffffff0078b7ffe
fffffff009cd1d70: bl 0xfffffff009cd2608                  ; __ZN12IODARTMapper21_iovmInsertDMACommandEP13IODARTVMSpaceP12IODMACommandP18IOMemoryDescriptoryyjPy.cold.2+0x600
fffffff009cd1d74: bti c
fffffff009cd1d78: pacibsp
fffffff009cd1d7c: sub sp, sp, #0x30
fffffff009cd1d80: stp x29, x30, [sp, #32]
fffffff009cd1d84: add x29, sp, #0x20
fffffff009cd1d88: ldr x16, [x0]                          ; MEM @0xfffffff0078b7ffe = 0x696166203a732522
fffffff009cd1d8c: mov x17, x0
fffffff009cd1d90: movk x17, #0xcda1, lsl #48
fffffff009cd1d94: autda x16, x17
fffffff009cd1d98: mov x17, #0x370
fffffff009cd1d9c: add x16, x16, x17
fffffff009cd1da0: ldr x8, [x16]
fffffff009cd1da4: movk x16, #0x93b7, lsl #48
fffffff009cd1da8: blraa x8, x16
fffffff009cd1dac: ldr x16, [x0]                          ; MEM @0xfffffff0078b7ffe = 0x696166203a732522
fffffff009cd1db0: mov x17, x0
fffffff009cd1db4: movk x17, #0xcda1, lsl #48
fffffff009cd1db8: autda x16, x17
fffffff009cd1dbc: mov x17, #0x1e8
fffffff009cd1dc0: add x16, x16, x17
fffffff009cd1dc4: ldr x8, [x16]
fffffff009cd1dc8: mov x1, #0x0
fffffff009cd1dcc: movk x16, #0xc9c, lsl #48
fffffff009cd1dd0: blraa x8, x16
fffffff009cd1dd4: mov w8, #0x701
fffffff009cd1dd8: bl 0xfffffff009cc1680                  ; IODARTMapperNub::IODARTMapperNub+0x68
fffffff009cd1ddc: bti c
fffffff009cd1de0: pacibsp
fffffff009cd1de4: sub sp, sp, #0x30
fffffff009cd1de8: stp x29, x30, [sp, #32]
fffffff009cd1dec: add x29, sp, #0x20
fffffff009cd1df0: ldr x16, [x0]                          ; MEM @0xfffffff0078b7ffe = 0x696166203a732522
fffffff009cd1df4: mov x17, x0
fffffff009cd1df8: movk x17, #0xcda1, lsl #48
fffffff009cd1dfc: autda x16, x17
fffffff009cd1e00: mov x17, #0x370
fffffff009cd1e04: add x16, x16, x17
fffffff009cd1e08: ldr x8, [x16]
fffffff009cd1e0c: movk x16, #0x93b7, lsl #48
fffffff009cd1e10: blraa x8, x16
fffffff009cd1e14: ldr x16, [x0]                          ; MEM @0xfffffff0078b7ffe = 0x696166203a732522
fffffff009cd1e18: mov x17, x0
fffffff009cd1e1c: movk x17, #0xcda1, lsl #48
