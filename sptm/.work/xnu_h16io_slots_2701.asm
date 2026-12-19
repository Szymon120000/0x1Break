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
