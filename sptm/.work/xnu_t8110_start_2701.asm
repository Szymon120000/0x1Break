fffffff009693818: bti c
fffffff00969381c: pacibsp
fffffff009693820: stp x28, x27, [sp, #-96]!
fffffff009693824: stp x26, x25, [sp, #16]
fffffff009693828: stp x24, x23, [sp, #32]
fffffff00969382c: stp x22, x21, [sp, #48]
fffffff009693830: stp x20, x19, [sp, #64]
fffffff009693834: stp x29, x30, [sp, #80]
fffffff009693838: add x29, sp, #0x50
fffffff00969383c: sub sp, sp, #0x9f0
fffffff009693840: mov x20, x1
fffffff009693844: mov x19, x0
fffffff009693848: adrp x8, 0xfffffff008099000            ; page @0xfffffff008099000
fffffff00969384c: ldr x8, [x8, #1560]                    ; MEM @0xfffffff008099618 = 0x100000042fc000
fffffff009693850: ldr x8, [x8]
fffffff009693854: stur x8, [x29, #-88]
fffffff009693858: add x0, sp, #0x20
fffffff00969385c: mov w1, #0x990
fffffff009693860: bl 0xfffffff0096a3730                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x284
fffffff009693864: stp xzr, xzr, [x29, #-104]
fffffff009693868: stp xzr, xzr, [x29, #-120]
fffffff00969386c: stp xzr, xzr, [x29, #-136]
fffffff009693870: stur xzr, [x29, #-144]
fffffff009693874: mov x8, #0xc48
fffffff009693878: movk x8, #0x2101, lsl #32
fffffff00969387c: movk x8, #0xda00, lsl #48
fffffff009693880: str x8, [x19, #152]
fffffff009693884: adrp x8, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff009693888: ldr d0, [x8, #3056]                    ; MEM @0xfffffff0077b2bf0 = 0xc003000100030000
fffffff00969388c: str d0, [x19, #160]
fffffff009693890: adrp x8, 0xfffffff008099000            ; page @0xfffffff008099000
fffffff009693894: ldr x8, [x8, #1552]                    ; MEM @0xfffffff008099610 = 0x100000011548a0
fffffff009693898: add x9, x8, #0x2c0
fffffff00969389c: ldr x8, [x8, #704]
fffffff0096938a0: mov x0, x19
fffffff0096938a4: mov x1, x20
fffffff0096938a8: mov x17, x9
fffffff0096938ac: movk x17, #0x3c68, lsl #48
fffffff0096938b0: blraa x8, x17
fffffff0096938b4: tbz w0, #0, 0xfffffff009694200
fffffff0096938b8: mov x8, #0x2
fffffff0096938bc: movk x8, #0x22, lsl #16
fffffff0096938c0: movk x8, #0x8110, lsl #48
fffffff0096938c4: mov x9, #0x40000000000
fffffff0096938c8: str x8, [sp, #32]
fffffff0096938cc: str x9, [sp, #2416]
fffffff0096938d0: ldr w8, [x19, #2440]
fffffff0096938d4: orr w8, w8, #0x20
fffffff0096938d8: str w8, [x19, #2440]
fffffff0096938dc: ldr w8, [x19, #160]
fffffff0096938e0: lsr w8, w8, #30
fffffff0096938e4: cmp w8, #0x1
fffffff0096938e8: b.ne 0xfffffff009693940                ; __ZN14AppleT8110DART5startEP9IOService+0x128
fffffff0096938ec: bl 0xfffffff0096a3760                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2b4
fffffff0096938f0: ldr x8, [x19, #3120]
fffffff0096938f4: adrp x10, 0xfffffff0077b3000           ; page @0xfffffff0077b3000
fffffff0096938f8: add x10, x10, #0x1e                    ; STR "start" @0xfffffff0077b301e
fffffff0096938fc: adrp x9, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff009693900: add x9, x9, #0xc50                     ; STR "AppleT8110DART" @0xfffffff0077b2c50
fffffff009693904: cbz w0, 0xfffffff009693920             ; __ZN14AppleT8110DART5startEP9IOService+0x108
fffffff009693908: stp x9, x10, [sp, #8]
fffffff00969390c: str x8, [sp]
fffffff009693910: adrp x0, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff009693914: add x0, x0, #0xfd0                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b2fd0+0x7a6fd0
fffffff009693918: bl 0xfffffff0096a3570                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc4
fffffff00969391c: b 0xfffffff009693934                   ; __ZN14AppleT8110DART5startEP9IOService+0x11c
fffffff009693920: stp x9, x10, [sp, #8]
fffffff009693924: str x8, [sp]
fffffff009693928: adrp x0, 0xfffffff0077b2000            ; page @0xfffffff0077b2000
fffffff00969392c: add x0, x0, #0xfd0                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b2fd0+0x7a6fd0
fffffff009693930: bl 0xfffffff0096a3740                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x294
fffffff009693934: ldr w8, [x19, #160]
fffffff009693938: and w8, w8, #0xbfffffff
fffffff00969393c: str w8, [x19, #160]
fffffff009693940: bl 0xfffffff0096a35a0                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xf4
fffffff009693944: str x0, [x19, #3112]
fffffff009693948: cbz x0, 0xfffffff00969420c             ; __ZN14AppleT8110DART5startEP9IOService+0x9f4
fffffff00969394c: mov x0, x19
fffffff009693950: bl 0xfffffff0096a36b0                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x204
fffffff009693954: ldr x0, [x19, #168]
fffffff009693958: ldr x16, [x0]
fffffff00969395c: mov x17, x0
fffffff009693960: movk x17, #0xcda1, lsl #48
fffffff009693964: autda x16, x17
fffffff009693968: mov x17, #0x118
fffffff00969396c: add x16, x16, x17
fffffff009693970: ldr x8, [x16]
fffffff009693974: adrp x1, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff009693978: add x1, x1, #0x24                      ; STR "dart-id" @0xfffffff0077b3024
fffffff00969397c: movk x16, #0x37a5, lsl #48
fffffff009693980: blraa x8, x16
fffffff009693984: adrp x8, 0xfffffff008099000            ; page @0xfffffff008099000
fffffff009693988: ldr x8, [x8, #1544]                    ; MEM @0xfffffff008099608 = 0x10000000d8d798
fffffff00969398c: ldr x22, [x8]
fffffff009693990: mov x1, x22
fffffff009693994: bl 0xfffffff0096a3640                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x194
fffffff009693998: cbz x0, 0xfffffff009694218             ; __ZN14AppleT8110DART5startEP9IOService+0xa00
fffffff00969399c: mov x21, x0
fffffff0096939a0: ldr x16, [x0]
fffffff0096939a4: mov x17, x0
fffffff0096939a8: movk x17, #0xcda1, lsl #48
fffffff0096939ac: autda x16, x17
fffffff0096939b0: ldr x8, [x16, #160]!
fffffff0096939b4: movk x16, #0xbb9b, lsl #48
fffffff0096939b8: blraa x8, x16
fffffff0096939bc: cmp w0, #0x4
fffffff0096939c0: b.ne 0xfffffff009694224                ; __ZN14AppleT8110DART5startEP9IOService+0xa0c
fffffff0096939c4: mov x8, x21
fffffff0096939c8: movk x8, #0xcda1, lsl #48
fffffff0096939cc: ldr x16, [x21]
fffffff0096939d0: autda x16, x8
fffffff0096939d4: ldr x8, [x16, #216]!
fffffff0096939d8: mov x0, x21
fffffff0096939dc: movk x16, #0xd240, lsl #48
fffffff0096939e0: blraa x8, x16
fffffff0096939e4: ldr w8, [x0]
fffffff0096939e8: strb w8, [sp, #2456]
fffffff0096939ec: ldr x0, [x19, #168]
fffffff0096939f0: ldr x16, [x0]
fffffff0096939f4: mov x17, x0
fffffff0096939f8: movk x17, #0xcda1, lsl #48
fffffff0096939fc: autda x16, x17
fffffff009693a00: mov x17, x16
fffffff009693a04: xpacd x17
fffffff009693a08: cmp x16, x17
fffffff009693a0c: b.eq 0xfffffff009693a14                ; __ZN14AppleT8110DART5startEP9IOService+0x1fc
fffffff009693a10: brk #0xc472
fffffff009693a14: add x8, x16, #0x118
fffffff009693a18: ldr x9, [x16, #280]
fffffff009693a1c: adrp x1, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff009693a20: add x1, x1, #0x2c                      ; STR "instance" @0xfffffff0077b302c
fffffff009693a24: mov x17, x8
fffffff009693a28: movk x17, #0x37a5, lsl #48
fffffff009693a2c: blraa x9, x17
fffffff009693a30: mov x1, x22
fffffff009693a34: bl 0xfffffff0096a3640                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x194
fffffff009693a38: cbz x0, 0xfffffff009694230             ; __ZN14AppleT8110DART5startEP9IOService+0xa18
fffffff009693a3c: mov x21, x0
fffffff009693a40: ldr x16, [x0]
fffffff009693a44: mov x17, x0
fffffff009693a48: movk x17, #0xcda1, lsl #48
fffffff009693a4c: autda x16, x17
fffffff009693a50: ldr x8, [x16, #160]!
fffffff009693a54: movk x16, #0xbb9b, lsl #48
fffffff009693a58: blraa x8, x16
fffffff009693a5c: sub w8, w0, #0x10
fffffff009693a60: and w9, w0, #0xf
fffffff009693a64: cmp w8, #0x11f
fffffff009693a68: ccmp w9, #0x0, #0x0, ls
fffffff009693a6c: b.ne 0xfffffff00969423c                ; __ZN14AppleT8110DART5startEP9IOService+0xa24
fffffff009693a70: mov x8, x21
fffffff009693a74: movk x8, #0xcda1, lsl #48
fffffff009693a78: lsr w23, w0, #4
fffffff009693a7c: ldr x16, [x21]
fffffff009693a80: autda x16, x8
fffffff009693a84: ldr x8, [x16, #216]!
fffffff009693a88: mov x0, x21
fffffff009693a8c: movk x16, #0xd240, lsl #48
fffffff009693a90: blraa x8, x16
fffffff009693a94: mov x21, x0
fffffff009693a98: mov x8, #0x0
fffffff009693a9c: mov w9, #0x571f
fffffff009693aa0: movk w9, #0x5047, lsl #16
fffffff009693aa4: mov w10, #0x5046
fffffff009693aa8: movk w10, #0x4441, lsl #16
fffffff009693aac: sub x11, x29, #0x88
fffffff009693ab0: mov w12, #0x5254
fffffff009693ab4: movk w12, #0x4441, lsl #16
fffffff009693ab8: sub x13, x29, #0x68
fffffff009693abc: mov w14, #0x5046
fffffff009693ac0: movk w14, #0x4741, lsl #16
fffffff009693ac4: sub x15, x29, #0x90
fffffff009693ac8: mov w17, #0x5720
fffffff009693acc: movk w17, #0x5047, lsl #16
fffffff009693ad0: mov w0, #0x5752
fffffff009693ad4: movk w0, #0x5053, lsl #16
fffffff009693ad8: mov w1, #0x4d55
fffffff009693adc: movk w1, #0x534d, lsl #16
fffffff009693ae0: sub x2, x29, #0x78
fffffff009693ae4: lsl x16, x8, #4
fffffff009693ae8: ldr w16, [x21, x16]
fffffff009693aec: cmp w16, w9
fffffff009693af0: b.gt 0xfffffff009693b3c                ; __ZN14AppleT8110DART5startEP9IOService+0x324
fffffff009693af4: cmp w16, w10
fffffff009693af8: b.eq 0xfffffff009693bcc                ; __ZN14AppleT8110DART5startEP9IOService+0x3b4
fffffff009693afc: cmp w16, w12
fffffff009693b00: b.eq 0xfffffff009693b84                ; __ZN14AppleT8110DART5startEP9IOService+0x36c
fffffff009693b04: cmp w16, w14
fffffff009693b08: b.ne 0xfffffff0096941c0                ; __ZN14AppleT8110DART5startEP9IOService+0x9a8
fffffff009693b0c: ldr w16, [x19, #6064]
fffffff009693b10: cmp w16, #0x2
fffffff009693b14: b.cs 0xfffffff0096941a8                ; __ZN14AppleT8110DART5startEP9IOService+0x990
fffffff009693b18: add w3, w16, #0x1
fffffff009693b1c: str w3, [x19, #6064]
