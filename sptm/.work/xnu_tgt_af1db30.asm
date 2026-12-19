fffffff00af1db00: mov x17, x0
fffffff00af1db04: movk x17, #0xcda1, lsl #48
fffffff00af1db08: pacda x16, x17
fffffff00af1db0c: str x16, [x0]
fffffff00af1db10: adrp x9, 0xfffffff00b366000            ; page @0xfffffff00b366000
fffffff00af1db14: add x9, x9, #0xdc8                     ; ADDR @0xfffffff00b366dc8
fffffff00af1db18: add x10, x9, #0x24                     ; ADDR @0xfffffff00b366dec
fffffff00af1db1c: ldadd w8, w10, [x10]
fffffff00af1db20: cbnz w10, 0xfffffff00af1db2c           ; IOCommandGate::IOCommandGate+0x35c
fffffff00af1db24: ldr x9, [x9, #16]                      ; MEM @0xfffffff00b366dd8 = 0x0
fffffff00af1db28: cbnz x9, 0xfffffff00af1db18            ; IOCommandGate::IOCommandGate+0x348
fffffff00af1db2c: ret
fffffff00af1db30: pacibsp
fffffff00af1db34: stp x22, x21, [sp, #-48]!
fffffff00af1db38: stp x20, x19, [sp, #16]
fffffff00af1db3c: stp x29, x30, [sp, #32]
fffffff00af1db40: add x29, sp, #0x20
fffffff00af1db44: mov x19, x1
fffffff00af1db48: mov x20, x0
fffffff00af1db4c: adrp x0, 0xfffffff00b366000            ; page @0xfffffff00b366000
fffffff00af1db50: add x0, x0, #0xdc8                     ; ADDR @0xfffffff00b366dc8
fffffff00af1db54: ldr x16, [x0]                          ; MEM @0xfffffff00b366dc8 = 0x0
fffffff00af1db58: mov x17, x0
fffffff00af1db5c: movk x17, #0xcda1, lsl #48
fffffff00af1db60: autda x16, x17
fffffff00af1db64: ldr x8, [x16, #104]!
fffffff00af1db68: movk x16, #0x1601, lsl #48
fffffff00af1db6c: blraa x8, x16
fffffff00af1db70: cbz x0, 0xfffffff00af1dbcc             ; IOCommandGate::IOCommandGate+0x3fc
fffffff00af1db74: ldr x16, [x0]                          ; MEM @0xfffffff00b366dc8 = 0x0
fffffff00af1db78: mov x17, x0
fffffff00af1db7c: movk x17, #0xcda1, lsl #48
fffffff00af1db80: autda x16, x17
fffffff00af1db84: ldr x8, [x16, #216]!
fffffff00af1db88: mov x21, x0
fffffff00af1db8c: mov x1, x20
fffffff00af1db90: mov x2, x19
fffffff00af1db94: movk x16, #0x3d45, lsl #48
fffffff00af1db98: blraa x8, x16
fffffff00af1db9c: tbz w0, #0, 0xfffffff00af1dba8
fffffff00af1dba0: mov x0, x21
fffffff00af1dba4: b 0xfffffff00af1dbcc                   ; IOCommandGate::IOCommandGate+0x3fc
fffffff00af1dba8: mov x0, x21
fffffff00af1dbac: mov x8, x21
fffffff00af1dbb0: movk x8, #0xcda1, lsl #48
fffffff00af1dbb4: ldr x16, [x21]                         ; MEM @0xfffffff00b366dc8 = 0x0
fffffff00af1dbb8: autda x16, x8
fffffff00af1dbbc: ldr x8, [x16, #40]!
fffffff00af1dbc0: movk x16, #0x3a87, lsl #48
fffffff00af1dbc4: blraa x8, x16
fffffff00af1dbc8: mov x0, #0x0
fffffff00af1dbcc: ldp x29, x30, [sp, #32]
fffffff00af1dbd0: ldp x20, x19, [sp, #16]
fffffff00af1dbd4: ldp x22, x21, [sp], #48
fffffff00af1dbd8: retab
fffffff00af1dbdc: bti c
fffffff00af1dbe0: mov x2, x1
fffffff00af1dbe4: ldr x16, [x0]
fffffff00af1dbe8: mov x17, x0
fffffff00af1dbec: movk x17, #0xcda1, lsl #48
fffffff00af1dbf0: autda x16, x17
fffffff00af1dbf4: ldr x8, [x16, #232]!
fffffff00af1dbf8: mov x6, x16
fffffff00af1dbfc: adrp x16, 0xfffffff00af1d000           ; page @0xfffffff00af1d000
fffffff00af1dc00: add x16, x16, #0xc2c                   ; ADDR @0xfffffff00af1dc2c
fffffff00af1dc04: mov x17, #0xbd41
fffffff00af1dc08: pacia x16, x17
fffffff00af1dc0c: mov x1, x16
fffffff00af1dc10: mov x16, x8
fffffff00af1dc14: mov x3, #0x0
fffffff00af1dc18: mov x4, #0x0
fffffff00af1dc1c: mov x5, #0x0
fffffff00af1dc20: mov x17, x6
fffffff00af1dc24: movk x17, #0xf9ff, lsl #48
fffffff00af1dc28: braa x16, x17
fffffff00af1dc2c: bti c
fffffff00af1dc30: mov x0, x1
fffffff00af1dc34: ldr x16, [x1, #16]!
fffffff00af1dc38: braa x16, x1
fffffff00af1dc3c: bti c
fffffff00af1dc40: add x8, x0, #0x10
fffffff00af1dc44: stp x8, x8, [x0, #16]
fffffff00af1dc48: mov w0, #0x1
fffffff00af1dc4c: ret
fffffff00af1dc50: bti c
fffffff00af1dc54: adrp x0, 0xfffffff00b366000            ; page @0xfffffff00b366000
fffffff00af1dc58: add x0, x0, #0xee0                     ; ADDR @0xfffffff00b366ee0
fffffff00af1dc5c: ret
fffffff00af1dc60: pacibsp
fffffff00af1dc64: stp x29, x30, [sp, #-16]!
fffffff00af1dc68: mov x29, sp
fffffff00af1dc6c: mov x1, x0
fffffff00af1dc70: mov x8, #0xffffffffffffffff
fffffff00af1dc74: str x8, [x0]                           ; MEM @0xfffffff00b366ee0
fffffff00af1dc78: adrp x8, 0xfffffff007da4000            ; page @0xfffffff007da4000
fffffff00af1dc7c: ldr w8, [x8, #1900]                    ; MEM @0xfffffff007da476c = 0x20
