fffffff00ae52cd0: mov x16, x1
fffffff00ae52cd4: mov x17, #0xa83d
fffffff00ae52cd8: autia x16, x17
fffffff00ae52cdc: mov x17, #0x4a27
fffffff00ae52ce0: pacia x16, x17
fffffff00ae52ce4: mov x0, x16
fffffff00ae52ce8: ret
fffffff00ae52cec: mov x0, #0x0
fffffff00ae52cf0: ret
fffffff00ae52cf4: bti c
fffffff00ae52cf8: cbz x0, 0xfffffff00ae52d54             ; __ZN11OSMetaClassC2EPKcPKS_j+0x208
fffffff00ae52cfc: pacibsp
fffffff00ae52d00: stp x20, x19, [sp, #-32]!
fffffff00ae52d04: stp x29, x30, [sp, #16]
fffffff00ae52d08: add x29, sp, #0x10
fffffff00ae52d0c: mov x19, x1
fffffff00ae52d10: ldr x16, [x0]
fffffff00ae52d14: mov x17, x0
fffffff00ae52d18: movk x17, #0xcda1, lsl #48
fffffff00ae52d1c: autda x16, x17
fffffff00ae52d20: ldr x8, [x16, #56]!
fffffff00ae52d24: mov x20, x0
fffffff00ae52d28: movk x16, #0xfffc, lsl #48
fffffff00ae52d2c: blraa x8, x16
fffffff00ae52d30: cmp x19, x0
fffffff00ae52d34: b.eq 0xfffffff00ae52d44                ; __ZN11OSMetaClassC2EPKcPKS_j+0x1f8
fffffff00ae52d38: ldr x0, [x0, #16]
fffffff00ae52d3c: cbnz x0, 0xfffffff00ae52d30            ; __ZN11OSMetaClassC2EPKcPKS_j+0x1e4
fffffff00ae52d40: b 0xfffffff00ae52d48                   ; __ZN11OSMetaClassC2EPKcPKS_j+0x1fc
fffffff00ae52d44: mov x0, x20
fffffff00ae52d48: ldp x29, x30, [sp, #16]
fffffff00ae52d4c: ldp x20, x19, [sp], #32
fffffff00ae52d50: autibsp
fffffff00ae52d54: ret
fffffff00ae52d58: pacibsp
fffffff00ae52d5c: stp x20, x19, [sp, #-32]!
fffffff00ae52d60: stp x29, x30, [sp, #16]
fffffff00ae52d64: add x29, sp, #0x10
fffffff00ae52d68: mov x20, x1
fffffff00ae52d6c: mov x19, x0
fffffff00ae52d70: ldr x16, [x0]
fffffff00ae52d74: mov x17, x0
fffffff00ae52d78: movk x17, #0xcda1, lsl #48
fffffff00ae52d7c: autda x16, x17
fffffff00ae52d80: ldr x8, [x16, #56]!
fffffff00ae52d84: movk x16, #0xfffc, lsl #48
fffffff00ae52d88: blraa x8, x16
fffffff00ae52d8c: cmp x20, x0
fffffff00ae52d90: b.eq 0xfffffff00ae52da0                ; __ZN11OSMetaClassC2EPKcPKS_j+0x254
fffffff00ae52d94: ldr x0, [x0, #16]
fffffff00ae52d98: cbnz x0, 0xfffffff00ae52d8c            ; __ZN11OSMetaClassC2EPKcPKS_j+0x240
fffffff00ae52d9c: mov x19, #0x0
fffffff00ae52da0: mov x0, x19
fffffff00ae52da4: ldp x29, x30, [sp, #16]
fffffff00ae52da8: ldp x20, x19, [sp], #32
fffffff00ae52dac: retab
fffffff00ae52db0: pacibsp
fffffff00ae52db4: stp x20, x19, [sp, #-32]!
fffffff00ae52db8: stp x29, x30, [sp, #16]
fffffff00ae52dbc: add x29, sp, #0x10
fffffff00ae52dc0: cbz x0, 0xfffffff00ae52e08             ; __ZN11OSMetaClassC2EPKcPKS_j+0x2bc
fffffff00ae52dc4: mov x19, x1
fffffff00ae52dc8: ldr x16, [x0]
fffffff00ae52dcc: mov x17, x0
fffffff00ae52dd0: movk x17, #0xcda1, lsl #48
fffffff00ae52dd4: autda x16, x17
fffffff00ae52dd8: ldr x8, [x16, #56]!
fffffff00ae52ddc: mov x20, x0
fffffff00ae52de0: movk x16, #0xfffc, lsl #48
fffffff00ae52de4: blraa x8, x16
fffffff00ae52de8: mov x8, x0
fffffff00ae52dec: mov x0, x20
fffffff00ae52df0: cmp x19, x8
fffffff00ae52df4: b.eq 0xfffffff00ae52e08                ; __ZN11OSMetaClassC2EPKcPKS_j+0x2bc
fffffff00ae52df8: ldr x8, [x8, #16]
fffffff00ae52dfc: cbnz x8, 0xfffffff00ae52df0            ; __ZN11OSMetaClassC2EPKcPKS_j+0x2a4
fffffff00ae52e00: mov x1, x19
fffffff00ae52e04: bl 0xfffffff00b01e8b4                  ; __ZL21panic_crash_fail_castPK15OSMetaClassBasePK11OSMetaClass
fffffff00ae52e08: ldp x29, x30, [sp, #16]
fffffff00ae52e0c: ldp x20, x19, [sp], #32
fffffff00ae52e10: retab
fffffff00ae52e14: pacibsp
fffffff00ae52e18: stp x20, x19, [sp, #-32]!
fffffff00ae52e1c: stp x29, x30, [sp, #16]
fffffff00ae52e20: add x29, sp, #0x10
fffffff00ae52e24: mov x20, x0
fffffff00ae52e28: ldr x16, [x1]
fffffff00ae52e2c: mov x17, x1
fffffff00ae52e30: movk x17, #0xcda1, lsl #48
fffffff00ae52e34: autda x16, x17
fffffff00ae52e38: ldr x8, [x16, #56]!
fffffff00ae52e3c: mov x0, x1
fffffff00ae52e40: movk x16, #0xfffc, lsl #48
fffffff00ae52e44: blraa x8, x16
fffffff00ae52e48: cbz x20, 0xfffffff00ae52e84            ; __ZN11OSMetaClassC2EPKcPKS_j+0x338
fffffff00ae52e4c: mov x19, x0
fffffff00ae52e50: ldr x16, [x20]
fffffff00ae52e54: mov x17, x20
fffffff00ae52e58: movk x17, #0xcda1, lsl #48
fffffff00ae52e5c: autda x16, x17
fffffff00ae52e60: ldr x8, [x16, #56]!
fffffff00ae52e64: mov x0, x20
fffffff00ae52e68: movk x16, #0xfffc, lsl #48
fffffff00ae52e6c: blraa x8, x16
fffffff00ae52e70: cmp x19, x0
fffffff00ae52e74: b.eq 0xfffffff00ae52e8c                ; __ZN11OSMetaClassC2EPKcPKS_j+0x340
fffffff00ae52e78: ldr x0, [x0, #16]
fffffff00ae52e7c: cbnz x0, 0xfffffff00ae52e70            ; __ZN11OSMetaClassC2EPKcPKS_j+0x324
