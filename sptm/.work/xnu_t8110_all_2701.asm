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
fffffff009693848: adrp x8, 0xfffffff008099000
fffffff00969384c: ldr x8, [x8, #1560]
fffffff009693850: ldr x8, [x8]
fffffff009693854: stur x8, [x29, #-88]
fffffff009693858: add x0, sp, #0x20
fffffff00969385c: mov w1, #0x990
fffffff009693860: bl 0xfffffff0096a3730
fffffff009693864: stp xzr, xzr, [x29, #-104]
fffffff009693868: stp xzr, xzr, [x29, #-120]
fffffff00969386c: stp xzr, xzr, [x29, #-136]
fffffff009693870: stur xzr, [x29, #-144]
fffffff009693874: mov x8, #0xc48
fffffff009693878: movk x8, #0x2101, lsl #32
fffffff00969387c: movk x8, #0xda00, lsl #48
fffffff009693880: str x8, [x19, #152]
fffffff009693884: adrp x8, 0xfffffff0077b2000
fffffff009693888: ldr d0, [x8, #3056]
fffffff00969388c: str d0, [x19, #160]
fffffff009693890: adrp x8, 0xfffffff008099000
fffffff009693894: ldr x8, [x8, #1552]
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
fffffff0096938e8: b.ne 0xfffffff009693940
fffffff0096938ec: bl 0xfffffff0096a3760
fffffff0096938f0: ldr x8, [x19, #3120]
fffffff0096938f4: adrp x10, 0xfffffff0077b3000
fffffff0096938f8: add x10, x10, #0x1e
fffffff0096938fc: adrp x9, 0xfffffff0077b2000
fffffff009693900: add x9, x9, #0xc50
fffffff009693904: cbz w0, 0xfffffff009693920
fffffff009693908: stp x9, x10, [sp, #8]
fffffff00969390c: str x8, [sp]
fffffff009693910: adrp x0, 0xfffffff0077b2000
fffffff009693914: add x0, x0, #0xfd0
fffffff009693918: bl 0xfffffff0096a3570
fffffff00969391c: b 0xfffffff009693934
fffffff009693920: stp x9, x10, [sp, #8]
fffffff009693924: str x8, [sp]
fffffff009693928: adrp x0, 0xfffffff0077b2000
fffffff00969392c: add x0, x0, #0xfd0
fffffff009693930: bl 0xfffffff0096a3740
fffffff009693934: ldr w8, [x19, #160]
fffffff009693938: and w8, w8, #0xbfffffff
fffffff00969393c: str w8, [x19, #160]
fffffff009693940: bl 0xfffffff0096a35a0
fffffff009693944: str x0, [x19, #3112]
fffffff009693948: cbz x0, 0xfffffff00969420c
fffffff00969394c: mov x0, x19
fffffff009693950: bl 0xfffffff0096a36b0
fffffff009693954: ldr x0, [x19, #168]
fffffff009693958: ldr x16, [x0]
fffffff00969395c: mov x17, x0
fffffff009693960: movk x17, #0xcda1, lsl #48
fffffff009693964: autda x16, x17
fffffff009693968: mov x17, #0x118
fffffff00969396c: add x16, x16, x17
fffffff009693970: ldr x8, [x16]
fffffff009693974: adrp x1, 0xfffffff0077b3000
fffffff009693978: add x1, x1, #0x24
fffffff00969397c: movk x16, #0x37a5, lsl #48
fffffff009693980: blraa x8, x16
fffffff009693984: adrp x8, 0xfffffff008099000
fffffff009693988: ldr x8, [x8, #1544]
fffffff00969398c: ldr x22, [x8]
fffffff009693990: mov x1, x22
fffffff009693994: bl 0xfffffff0096a3640
fffffff009693998: cbz x0, 0xfffffff009694218
fffffff00969399c: mov x21, x0
fffffff0096939a0: ldr x16, [x0]
fffffff0096939a4: mov x17, x0
fffffff0096939a8: movk x17, #0xcda1, lsl #48
fffffff0096939ac: autda x16, x17
fffffff0096939b0: ldr x8, [x16, #160]!
fffffff0096939b4: movk x16, #0xbb9b, lsl #48
fffffff0096939b8: blraa x8, x16
fffffff0096939bc: cmp w0, #0x4
fffffff0096939c0: b.ne 0xfffffff009694224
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
fffffff009693a0c: b.eq 0xfffffff009693a14
fffffff009693a10: brk #0xc472
fffffff009693a14: add x8, x16, #0x118
fffffff009693a18: ldr x9, [x16, #280]
fffffff009693a1c: adrp x1, 0xfffffff0077b3000
fffffff009693a20: add x1, x1, #0x2c
fffffff009693a24: mov x17, x8
fffffff009693a28: movk x17, #0x37a5, lsl #48
fffffff009693a2c: blraa x9, x17
fffffff009693a30: mov x1, x22
fffffff009693a34: bl 0xfffffff0096a3640
fffffff009693a38: cbz x0, 0xfffffff009694230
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
fffffff009693a6c: b.ne 0xfffffff00969423c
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
fffffff009693af0: b.gt 0xfffffff009693b3c
fffffff009693af4: cmp w16, w10
fffffff009693af8: b.eq 0xfffffff009693bcc
fffffff009693afc: cmp w16, w12
fffffff009693b00: b.eq 0xfffffff009693b84
fffffff009693b04: cmp w16, w14
fffffff009693b08: b.ne 0xfffffff0096941c0
fffffff009693b0c: ldr w16, [x19, #6064]
fffffff009693b10: cmp w16, #0x2
fffffff009693b14: b.cs 0xfffffff0096941a8
fffffff009693b18: add w3, w16, #0x1
fffffff009693b1c: str w3, [x19, #6064]
fffffff009693b20: lsl x16, x16, #2
fffffff009693b24: cmp x16, w16, sxtw
fffffff009693b28: add x3, x15, w16, sxtw
fffffff009693b2c: add x16, x15, x16
fffffff009693b30: movk x16, #0x2bad, lsl #48
fffffff009693b34: csel x3, x3, x16, eq
fffffff009693b38: b 0xfffffff009693bf8
fffffff009693b3c: cmp w16, w17
fffffff009693b40: b.eq 0xfffffff009693c0c
fffffff009693b44: cmp w16, w0
fffffff009693b48: b.eq 0xfffffff009693bb4
fffffff009693b4c: cmp w16, w1
fffffff009693b50: b.ne 0xfffffff0096941c0
fffffff009693b54: ldr w16, [x19, #5796]
fffffff009693b58: cmp w16, #0x4
fffffff009693b5c: b.cs 0xfffffff009694190
fffffff009693b60: add w3, w16, #0x1
fffffff009693b64: str w3, [x19, #5796]
fffffff009693b68: lsl x16, x16, #2
fffffff009693b6c: cmp x16, w16, sxtw
fffffff009693b70: add x3, x2, w16, sxtw
fffffff009693b74: add x16, x2, x16
fffffff009693b78: movk x16, #0x2bad, lsl #48
fffffff009693b7c: csel x3, x3, x16, eq
fffffff009693b80: b 0xfffffff009693bf8
fffffff009693b84: ldr w16, [x19, #5336]
fffffff009693b88: cmp w16, #0x4
fffffff009693b8c: b.cs 0xfffffff0096941b0
fffffff009693b90: add w3, w16, #0x1
fffffff009693b94: str w3, [x19, #5336]
fffffff009693b98: lsl x16, x16, #2
fffffff009693b9c: cmp x16, w16, sxtw
fffffff009693ba0: add x3, x13, w16, sxtw
fffffff009693ba4: add x16, x13, x16
fffffff009693ba8: movk x16, #0x2bad, lsl #48
fffffff009693bac: csel x3, x3, x16, eq
fffffff009693bb0: b 0xfffffff009693bf8
fffffff009693bb4: ldr w16, [x19, #6072]
fffffff009693bb8: cmp w16, #0x2
fffffff009693bbc: b.cs 0xfffffff009694198
fffffff009693bc0: add w16, w16, #0x1
fffffff009693bc4: str w16, [x19, #6072]
fffffff009693bc8: b 0xfffffff009693bfc
fffffff009693bcc: ldr w16, [x19, #5928]
fffffff009693bd0: cmp w16, #0x4
fffffff009693bd4: b.cs 0xfffffff0096941b8
fffffff009693bd8: add w3, w16, #0x1
fffffff009693bdc: str w3, [x19, #5928]
fffffff009693be0: lsl x16, x16, #2
fffffff009693be4: cmp x16, w16, sxtw
fffffff009693be8: add x3, x11, w16, sxtw
fffffff009693bec: add x16, x11, x16
fffffff009693bf0: movk x16, #0x2bad, lsl #48
fffffff009693bf4: csel x3, x3, x16, eq
fffffff009693bf8: str w8, [x3]
fffffff009693bfc: add x8, x8, #0x1
fffffff009693c00: cmp x23, x8
fffffff009693c04: b.ne 0xfffffff009693ae4
fffffff009693c08: b 0xfffffff009693c24
fffffff009693c0c: ldr w16, [x19, #6068]
fffffff009693c10: cmp w16, #0x2
fffffff009693c14: b.cs 0xfffffff0096941a0
fffffff009693c18: add w16, w16, #0x1
fffffff009693c1c: str w16, [x19, #6068]
fffffff009693c20: b 0xfffffff009693bfc
fffffff009693c24: ldr w8, [x19, #5336]
fffffff009693c28: cbz w8, 0xfffffff0096941e8
fffffff009693c2c: ldr w9, [x19, #5796]
fffffff009693c30: cmp w9, w8
fffffff009693c34: b.hi 0xfffffff0096941e8
fffffff009693c38: ldr w9, [x19, #5928]
fffffff009693c3c: cmp w9, w8
fffffff009693c40: b.hi 0xfffffff0096941e8
fffffff009693c44: ldr w8, [x19, #6064]
fffffff009693c48: cmp w8, #0x3
fffffff009693c4c: b.cs 0xfffffff0096941e8
fffffff009693c50: str xzr, [x19, #3192]
fffffff009693c54: ldr x0, [x19, #168]
fffffff009693c58: ldr x16, [x0]
fffffff009693c5c: mov x17, x0
fffffff009693c60: movk x17, #0xcda1, lsl #48
fffffff009693c64: autda x16, x17
fffffff009693c68: mov x17, #0x118
fffffff009693c6c: add x16, x16, x17
fffffff009693c70: ldr x8, [x16]
fffffff009693c74: adrp x1, 0xfffffff0077b3000
fffffff009693c78: add x1, x1, #0xbc
fffffff009693c7c: movk x16, #0x37a5, lsl #48
fffffff009693c80: blraa x8, x16
fffffff009693c84: mov x1, x22
fffffff009693c88: bl 0xfffffff0096a3640
fffffff009693c8c: cbz x0, 0xfffffff009693d70
fffffff009693c90: mov x22, x0
fffffff009693c94: ldr x16, [x0]
fffffff009693c98: mov x17, x0
fffffff009693c9c: movk x17, #0xcda1, lsl #48
fffffff009693ca0: autda x16, x17
fffffff009693ca4: ldr x8, [x16, #160]!
fffffff009693ca8: movk x16, #0xbb9b, lsl #48
fffffff009693cac: blraa x8, x16
fffffff009693cb0: cmp w0, #0x38
fffffff009693cb4: b.ne 0xfffffff00969424c
fffffff009693cb8: ldrb w8, [x19, #2456]
fffffff009693cbc: tbz w8, #0, 0xfffffff009693cf4
fffffff009693cc0: ldr x0, [x19, #168]
fffffff009693cc4: ldr x16, [x0]
fffffff009693cc8: mov x17, x0
fffffff009693ccc: movk x17, #0xcda1, lsl #48
fffffff009693cd0: autda x16, x17
fffffff009693cd4: mov x17, #0x118
fffffff009693cd8: add x16, x16, x17
fffffff009693cdc: ldr x8, [x16]
fffffff009693ce0: adrp x1, 0xfffffff0077b3000
fffffff009693ce4: add x1, x1, #0xbf
fffffff009693ce8: movk x16, #0x37a5, lsl #48
fffffff009693cec: blraa x8, x16
fffffff009693cf0: cbnz x0, 0xfffffff009693d70
fffffff009693cf4: mov x8, x22
fffffff009693cf8: movk x8, #0xcda1, lsl #48
fffffff009693cfc: ldr x16, [x22]
fffffff009693d00: autda x16, x8
fffffff009693d04: ldr x8, [x16, #216]!
fffffff009693d08: mov x0, x22
fffffff009693d0c: movk x16, #0xd240, lsl #48
fffffff009693d10: blraa x8, x16
fffffff009693d14: str x0, [x19, #3192]
fffffff009693d18: ldr x8, [x0, #48]
fffffff009693d1c: str x8, [x19, #3032]
fffffff009693d20: ldr x0, [x19, #168]
fffffff009693d24: ldr x16, [x0]
fffffff009693d28: mov x17, x0
fffffff009693d2c: movk x17, #0xcda1, lsl #48
fffffff009693d30: autda x16, x17
fffffff009693d34: mov x17, x16
fffffff009693d38: xpacd x17
fffffff009693d3c: cmp x16, x17
fffffff009693d40: b.eq 0xfffffff009693d48
fffffff009693d44: brk #0xc472
fffffff009693d48: add x8, x16, #0x118
fffffff009693d4c: ldr x9, [x16, #280]
fffffff009693d50: adrp x1, 0xfffffff0077b3000
fffffff009693d54: add x1, x1, #0xcb
fffffff009693d58: mov x17, x8
fffffff009693d5c: movk x17, #0x37a5, lsl #48
fffffff009693d60: blraa x9, x17
fffffff009693d64: cmp x0, #0x0
fffffff009693d68: cset w8, ne
fffffff009693d6c: strb w8, [x19, #3182]
fffffff009693d70: add x1, sp, #0x20
fffffff009693d74: mov x0, x19
fffffff009693d78: bl 0xfffffff009694270
fffffff009693d7c: add x1, sp, #0x20
fffffff009693d80: mov x0, x19
fffffff009693d84: bl 0xfffffff009695388
fffffff009693d88: ldr w8, [x19, #5336]
fffffff009693d8c: cbz w8, 0xfffffff009693dd4
fffffff009693d90: mov x22, #0x0
fffffff009693d94: sub x23, x29, #0x68
fffffff009693d98: ldr w2, [x23, x22, lsl #2]
fffffff009693d9c: lsl x8, x2, #4
fffffff009693da0: cmp x8, w8, sxtw
fffffff009693da4: add x3, x21, w8, sxtw
fffffff009693da8: add x16, x21, x8
fffffff009693dac: movk x16, #0x2bad, lsl #48
fffffff009693db0: csel x3, x3, x16, eq
fffffff009693db4: add x4, sp, #0x20
fffffff009693db8: mov x0, x19
fffffff009693dbc: mov x1, x22
fffffff009693dc0: bl 0xfffffff009696a4c
fffffff009693dc4: add x22, x22, #0x1
fffffff009693dc8: ldr w8, [x19, #5336]
fffffff009693dcc: cmp x22, x8
fffffff009693dd0: b.cc 0xfffffff009693d98
fffffff009693dd4: add x1, sp, #0x20
fffffff009693dd8: mov x0, x19
fffffff009693ddc: bl 0xfffffff009696cd4
fffffff009693de0: ldr w8, [x19, #5796]
fffffff009693de4: cbz w8, 0xfffffff009693e2c
fffffff009693de8: mov x22, #0x0
fffffff009693dec: sub x23, x29, #0x78
fffffff009693df0: ldr w2, [x23, x22, lsl #2]
fffffff009693df4: lsl x8, x2, #4
fffffff009693df8: cmp x8, w8, sxtw
fffffff009693dfc: add x3, x21, w8, sxtw
fffffff009693e00: add x16, x21, x8
fffffff009693e04: movk x16, #0x2bad, lsl #48
fffffff009693e08: csel x3, x3, x16, eq
fffffff009693e0c: add x4, sp, #0x20
fffffff009693e10: mov x0, x19
fffffff009693e14: mov x1, x22
fffffff009693e18: bl 0xfffffff009696d48
fffffff009693e1c: add x22, x22, #0x1
fffffff009693e20: ldr w8, [x19, #5796]
fffffff009693e24: cmp x22, x8
fffffff009693e28: b.cc 0xfffffff009693df0
fffffff009693e2c: ldr w8, [x19, #5928]
fffffff009693e30: cbz w8, 0xfffffff009693e78
fffffff009693e34: mov x22, #0x0
fffffff009693e38: sub x23, x29, #0x88
fffffff009693e3c: ldr w2, [x23, x22, lsl #2]
fffffff009693e40: lsl x8, x2, #4
fffffff009693e44: cmp x8, w8, sxtw
fffffff009693e48: add x3, x21, w8, sxtw
fffffff009693e4c: add x16, x21, x8
fffffff009693e50: movk x16, #0x2bad, lsl #48
fffffff009693e54: csel x3, x3, x16, eq
fffffff009693e58: add x4, sp, #0x20
fffffff009693e5c: mov x0, x19
fffffff009693e60: mov x1, x22
fffffff009693e64: bl 0xfffffff009696ed8
fffffff009693e68: add x22, x22, #0x1
fffffff009693e6c: ldr w8, [x19, #5928]
fffffff009693e70: cmp x22, x8
fffffff009693e74: b.cc 0xfffffff009693e3c
fffffff009693e78: mov x0, x19
fffffff009693e7c: bl 0xfffffff0096978bc
fffffff009693e80: ldr w8, [x19, #6064]
fffffff009693e84: cbz w8, 0xfffffff009693ec8
fffffff009693e88: mov x22, #0x0
fffffff009693e8c: sub x23, x29, #0x90
fffffff009693e90: ldr w2, [x23, x22, lsl #2]
fffffff009693e94: lsl x8, x2, #4
fffffff009693e98: cmp x8, w8, sxtw
fffffff009693e9c: add x3, x21, w8, sxtw
fffffff009693ea0: add x16, x21, x8
fffffff009693ea4: movk x16, #0x2bad, lsl #48
fffffff009693ea8: csel x3, x3, x16, eq
fffffff009693eac: mov x0, x19
fffffff009693eb0: mov x1, x22
fffffff009693eb4: bl 0xfffffff009697acc
fffffff009693eb8: add x22, x22, #0x1
fffffff009693ebc: ldr w8, [x19, #6064]
fffffff009693ec0: cmp x22, x8
fffffff009693ec4: b.cc 0xfffffff009693e90
fffffff009693ec8: mov x17, x19
fffffff009693ecc: adrp x8, 0xfffffff0077b2000
fffffff009693ed0: add x8, x8, #0xc20
fffffff009693ed4: str x8, [x19, #3040]
fffffff009693ed8: adrp x8, 0xfffffff0077b2000
fffffff009693edc: add x8, x8, #0xc40
fffffff009693ee0: str x8, [x19, #3048]
fffffff009693ee4: mov w8, #0x4
fffffff009693ee8: str w8, [x19, #3056]
fffffff009693eec: ldr x16, [x19]
fffffff009693ef0: movk x17, #0xcda1, lsl #48
fffffff009693ef4: autda x16, x17
fffffff009693ef8: mov x17, x16
fffffff009693efc: xpacd x17
fffffff009693f00: cmp x16, x17
fffffff009693f04: b.eq 0xfffffff009693f0c
fffffff009693f08: brk #0xc472
fffffff009693f0c: add x8, x16, #0x670
fffffff009693f10: ldr x9, [x16, #1648]
fffffff009693f14: mov x0, x19
fffffff009693f18: mov x17, x8
fffffff009693f1c: movk x17, #0xb8b9, lsl #48
fffffff009693f20: blraa x9, x17
fffffff009693f24: mov x21, x0
fffffff009693f28: cbz w0, 0xfffffff009693f98
fffffff009693f2c: ldr w8, [x19, #2460]
fffffff009693f30: cbz w8, 0xfffffff009693f98
fffffff009693f34: mov x9, #0x0
fffffff009693f38: add x10, x19, #0x9d8
fffffff009693f3c: add x11, x19, #0x8e0
fffffff009693f40: add x12, sp, #0x20
fffffff009693f44: add x12, x12, #0xc8
fffffff009693f48: ldr x13, [x10, x9, lsl #3]
fffffff009693f4c: cbz x13, 0xfffffff009693f8c
fffffff009693f50: lsr x14, x9, #3
fffffff009693f54: and x14, x14, #0x1ffffffffffffff8
fffffff009693f58: ldr x14, [x11, x14]
fffffff009693f5c: lsr x14, x14, x9
fffffff009693f60: tbnz w14, #0, 0xfffffff009693f8c
fffffff009693f64: cmp x9, #0x40
fffffff009693f68: b.cs 0xfffffff0096941f4
fffffff009693f6c: ldr x14, [x12, x9, lsl #3]
fffffff009693f70: ldr x15, [x13]
fffffff009693f74: ldp x15, x16, [x15]
fffffff009693f78: sub x16, x16, x15
fffffff009693f7c: ldp x17, x13, [x13, #16]
fffffff009693f80: stp x17, x16, [x14]
fffffff009693f84: sub x13, x13, x15
fffffff009693f88: str x13, [x14, #16]
fffffff009693f8c: add x9, x9, #0x1
fffffff009693f90: cmp x8, x9
fffffff009693f94: b.ne 0xfffffff009693f48
fffffff009693f98: mov x24, x19
fffffff009693f9c: movk x24, #0xcda1, lsl #48
fffffff009693fa0: bl 0xfffffff0096a37f0
fffffff009693fa4: ldr x1, [x19, #3120]
fffffff009693fa8: add x23, sp, #0x20
fffffff009693fac: add x2, sp, #0x20
fffffff009693fb0: add x4, x19, #0xc50
fffffff009693fb4: mov w3, #0x990
fffffff009693fb8: bl 0xfffffff0096a3780
fffffff009693fbc: mov x22, x0
fffffff009693fc0: cbz w21, 0xfffffff00969400c
fffffff009693fc4: mov w8, #0x1
fffffff009693fc8: strb w8, [x19, #3108]
fffffff009693fcc: ldr w8, [x19, #3240]
fffffff009693fd0: cbz w8, 0xfffffff00969400c
fffffff009693fd4: mov x25, #0x0
fffffff009693fd8: add x26, x19, #0xcb0
fffffff009693fdc: ldr x0, [x26, x25, lsl #3]
fffffff009693fe0: ldr x16, [x0]
fffffff009693fe4: mov x17, x0
fffffff009693fe8: movk x17, #0xcda1, lsl #48
fffffff009693fec: autda x16, x17
fffffff009693ff0: ldr x8, [x16, #176]!
fffffff009693ff4: movk x16, #0x9b16, lsl #48
fffffff009693ff8: blraa x8, x16
fffffff009693ffc: add x25, x25, #0x1
fffffff009694000: ldr w8, [x19, #3240]
fffffff009694004: cmp x25, x8
fffffff009694008: b.cc 0xfffffff009693fdc
fffffff00969400c: strb wzr, [x19, #3168]
fffffff009694010: mov x0, x19
fffffff009694014: bl 0xfffffff0096a3670
fffffff009694018: mov x25, #0x0
fffffff00969401c: add x26, x23, #0xc8
fffffff009694020: mov w27, #0x100
fffffff009694024: adrp x23, 0xfffffff008098000
fffffff009694028: add x23, x23, #0xdd8
fffffff00969402c: ldr x1, [x26, x25, lsl #3]
fffffff009694030: cbz x1, 0xfffffff009694044
fffffff009694034: str xzr, [x26, x25, lsl #3]
fffffff009694038: mov x0, x23
fffffff00969403c: bl 0xfffffff0096a3520
fffffff009694040: str xzr, [x26, x25, lsl #3]
fffffff009694044: add x25, x25, #0x1
fffffff009694048: subs x27, x27, #0x1
fffffff00969404c: b.ne 0xfffffff00969402c
fffffff009694050: ldr w8, [x19, #5336]
fffffff009694054: cbz w8, 0xfffffff0096940b0
fffffff009694058: mov x25, #0x0
fffffff00969405c: add x9, sp, #0x20
fffffff009694060: add x26, x9, #0x8
fffffff009694064: adrp x23, 0xfffffff008099000
fffffff009694068: add x23, x23, #0x58
fffffff00969406c: add x10, x25, x25, lsl #1
fffffff009694070: add x9, x26, x10, lsl #4
fffffff009694074: eor x16, x26, x9
fffffff009694078: tst x16, #0xffc0000000000000
fffffff00969407c: b.eq 0xfffffff009694084
fffffff009694080: movk x9, #0xc8a2, lsl #48
fffffff009694084: ldr x1, [x9, #32]
fffffff009694088: cbz x1, 0xfffffff0096940a4
fffffff00969408c: ldr w8, [x9, #44]
fffffff009694090: lsl x9, x8, #6
fffffff009694094: sub x2, x9, x8, lsl #3
fffffff009694098: mov x0, x23
fffffff00969409c: bl 0xfffffff0096a3530
fffffff0096940a0: ldr w8, [x19, #5336]
fffffff0096940a4: add x25, x25, #0x1
fffffff0096940a8: cmp x25, x8
fffffff0096940ac: b.cc 0xfffffff00969406c
fffffff0096940b0: cbnz w22, 0xfffffff009694150
fffffff0096940b4: cbz w21, 0xfffffff0096940d8
fffffff0096940b8: ldr x16, [x19]
fffffff0096940bc: autda x16, x24
fffffff0096940c0: mov x17, #0x698
fffffff0096940c4: add x16, x16, x17
fffffff0096940c8: ldr x8, [x16]
fffffff0096940cc: mov x0, x19
fffffff0096940d0: movk x16, #0x6d7f, lsl #48
fffffff0096940d4: blraa x8, x16
fffffff0096940d8: ldr w8, [x19, #2484]
fffffff0096940dc: lsr w8, w8, #26
fffffff0096940e0: cmp w8, #0x0
fffffff0096940e4: mov w8, #0x40
fffffff0096940e8: csel w8, w8, wzr, ne
fffffff0096940ec: mov w9, #0x400000
fffffff0096940f0: mov w10, #0x10000000
fffffff0096940f4: csel w9, w10, w9, ne
fffffff0096940f8: str w8, [x19, #3228]
fffffff0096940fc: ldr w8, [x19, #2480]
fffffff009694100: udiv w8, w9, w8
fffffff009694104: str w8, [x19, #3224]
fffffff009694108: mov x0, x20
fffffff00969410c: mov x1, x19
fffffff009694110: bl 0xfffffff0096a3650
fffffff009694114: mov x17, x24
fffffff009694118: ldr x16, [x19]
fffffff00969411c: autda x16, x17
fffffff009694120: mov x17, x16
fffffff009694124: xpacd x17
fffffff009694128: cmp x16, x17
fffffff00969412c: b.eq 0xfffffff009694134
fffffff009694130: brk #0xc472
fffffff009694134: add x8, x16, #0x2a0
fffffff009694138: ldr x9, [x16, #672]
fffffff00969413c: mov x0, x19
fffffff009694140: mov w1, #0x0
fffffff009694144: mov x17, x8
fffffff009694148: movk x17, #0x7d59, lsl #48
fffffff00969414c: blraa x9, x17
fffffff009694150: cmp w22, #0x0
fffffff009694154: cset w0, eq
fffffff009694158: ldur x8, [x29, #-88]
fffffff00969415c: adrp x9, 0xfffffff008099000
fffffff009694160: ldr x9, [x9, #1560]
fffffff009694164: ldr x9, [x9]
fffffff009694168: cmp x9, x8
fffffff00969416c: b.ne 0xfffffff009694248
fffffff009694170: add sp, sp, #0x9f0
fffffff009694174: ldp x29, x30, [sp, #80]
fffffff009694178: ldp x20, x19, [sp, #64]
fffffff00969417c: ldp x22, x21, [sp, #48]
fffffff009694180: ldp x24, x23, [sp, #32]
fffffff009694184: ldp x26, x25, [sp, #16]
fffffff009694188: ldp x28, x27, [sp], #96
fffffff00969418c: retab
fffffff009694190: mov x0, x19
fffffff009694194: bl 0xfffffff0096a2f90
fffffff009694198: mov x0, x19
fffffff00969419c: bl 0xfffffff0096a2ed0
fffffff0096941a0: mov x0, x19
fffffff0096941a4: bl 0xfffffff0096a2f00
fffffff0096941a8: mov x0, x19
fffffff0096941ac: bl 0xfffffff0096a2f30
fffffff0096941b0: mov x0, x19
fffffff0096941b4: bl 0xfffffff0096a2fc0
fffffff0096941b8: mov x0, x19
fffffff0096941bc: bl 0xfffffff0096a2f60
fffffff0096941c0: ldr x8, [x19, #3120]
fffffff0096941c4: ldr w9, [x21]
fffffff0096941c8: mov w10, #0xb5
fffffff0096941cc: adrp x11, 0xfffffff0077b3000
fffffff0096941d0: add x11, x11, #0x61
fffffff0096941d4: stp x11, x10, [sp, #16]
fffffff0096941d8: stp x8, x9, [sp]
fffffff0096941dc: adrp x0, 0xfffffff0077b3000
fffffff0096941e0: add x0, x0, #0x91
fffffff0096941e4: bl 0xfffffff0096a3770
fffffff0096941e8: ldr x8, [x19, #3120]
fffffff0096941ec: mov w9, #0xc2
fffffff0096941f0: b 0xfffffff009694254
fffffff0096941f4: ldr x8, [x19, #3120]
fffffff0096941f8: mov w9, #0x110
fffffff0096941fc: b 0xfffffff009694254
fffffff009694200: ldr x8, [x19, #3120]
fffffff009694204: mov w9, #0x6d
fffffff009694208: b 0xfffffff009694254
fffffff00969420c: ldr x8, [x19, #3120]
fffffff009694210: mov w9, #0x7d
fffffff009694214: b 0xfffffff009694254
fffffff009694218: ldr x8, [x19, #3120]
fffffff00969421c: mov w9, #0x81
fffffff009694220: b 0xfffffff009694254
fffffff009694224: ldr x8, [x19, #3120]
fffffff009694228: mov w9, #0x82
fffffff00969422c: b 0xfffffff009694254
fffffff009694230: ldr x8, [x19, #3120]
fffffff009694234: mov w9, #0x87
fffffff009694238: b 0xfffffff009694254
fffffff00969423c: ldr x8, [x19, #3120]
fffffff009694240: mov w9, #0x8c
fffffff009694244: b 0xfffffff009694254
fffffff009694248: bl 0xfffffff0096a3720
fffffff00969424c: ldr x8, [x19, #3120]
fffffff009694250: mov w9, #0xc6
fffffff009694254: adrp x10, 0xfffffff0077b2000
fffffff009694258: add x10, x10, #0xfbc
fffffff00969425c: stp x10, x9, [sp, #8]
fffffff009694260: str x8, [sp]
fffffff009694264: adrp x0, 0xfffffff0077b2000
fffffff009694268: add x0, x0, #0xfa1
fffffff00969426c: bl 0xfffffff0096a3770
fffffff009694270: bti c
fffffff009694274: pacibsp
fffffff009694278: sub sp, sp, #0x60
fffffff00969427c: stp x24, x23, [sp, #32]
fffffff009694280: stp x22, x21, [sp, #48]
fffffff009694284: stp x20, x19, [sp, #64]
fffffff009694288: stp x29, x30, [sp, #80]
fffffff00969428c: add x29, sp, #0x50
fffffff009694290: mov x20, x1
fffffff009694294: mov x19, x0
fffffff009694298: ldr x0, [x0, #168]
fffffff00969429c: ldr x16, [x0]
fffffff0096942a0: mov x17, x0
fffffff0096942a4: movk x17, #0xcda1, lsl #48
fffffff0096942a8: autda x16, x17
fffffff0096942ac: mov x17, #0x118
fffffff0096942b0: add x16, x16, x17
fffffff0096942b4: ldr x8, [x16]
fffffff0096942b8: adrp x1, 0xfffffff0077b3000
fffffff0096942bc: add x1, x1, #0x3a0
fffffff0096942c0: movk x16, #0x37a5, lsl #48
fffffff0096942c4: blraa x8, x16
fffffff0096942c8: cbnz x0, 0xfffffff0096952a0
fffffff0096942cc: ldr x0, [x19, #168]
fffffff0096942d0: ldr x16, [x0]
fffffff0096942d4: mov x17, x0
fffffff0096942d8: movk x17, #0xcda1, lsl #48
fffffff0096942dc: autda x16, x17
fffffff0096942e0: mov x17, #0x118
fffffff0096942e4: add x16, x16, x17
fffffff0096942e8: ldr x8, [x16]
fffffff0096942ec: adrp x1, 0xfffffff0077b3000
fffffff0096942f0: add x1, x1, #0x3a5
fffffff0096942f4: movk x16, #0x37a5, lsl #48
fffffff0096942f8: blraa x8, x16
fffffff0096942fc: cbnz x0, 0xfffffff0096952a0
fffffff009694300: ldr x0, [x19, #168]
fffffff009694304: ldr x16, [x0]
fffffff009694308: mov x17, x0
fffffff00969430c: movk x17, #0xcda1, lsl #48
fffffff009694310: autda x16, x17
fffffff009694314: mov x17, #0x118
fffffff009694318: add x16, x16, x17
fffffff00969431c: ldr x8, [x16]
fffffff009694320: adrp x1, 0xfffffff0077b3000
fffffff009694324: add x1, x1, #0x3ac
fffffff009694328: movk x16, #0x37a5, lsl #48
fffffff00969432c: blraa x8, x16
fffffff009694330: cbnz x0, 0xfffffff0096952a0
fffffff009694334: ldrb w8, [x19, #2440]
fffffff009694338: tbnz w8, #3, 0xfffffff009695298
fffffff00969433c: ldr x0, [x19, #168]
fffffff009694340: ldr x16, [x0]
fffffff009694344: mov x17, x0
fffffff009694348: movk x17, #0xcda1, lsl #48
fffffff00969434c: autda x16, x17
fffffff009694350: mov x17, #0x118
fffffff009694354: add x16, x16, x17
fffffff009694358: ldr x8, [x16]
fffffff00969435c: adrp x1, 0xfffffff0077b3000
fffffff009694360: add x1, x1, #0x40e
fffffff009694364: movk x16, #0x37a5, lsl #48
fffffff009694368: blraa x8, x16
fffffff00969436c: cbnz x0, 0xfffffff009695298
fffffff009694370: ldr x0, [x19, #168]
fffffff009694374: ldr x16, [x0]
fffffff009694378: mov x17, x0
fffffff00969437c: movk x17, #0xcda1, lsl #48
fffffff009694380: autda x16, x17
fffffff009694384: mov x17, #0x118
fffffff009694388: add x16, x16, x17
fffffff00969438c: ldr x8, [x16]
fffffff009694390: adrp x1, 0xfffffff0077b3000
fffffff009694394: add x1, x1, #0x41e
fffffff009694398: movk x16, #0x37a5, lsl #48
fffffff00969439c: blraa x8, x16
fffffff0096943a0: cbnz x0, 0xfffffff009695298
fffffff0096943a4: ldr x0, [x19, #168]
fffffff0096943a8: ldr x16, [x0]
fffffff0096943ac: mov x17, x0
fffffff0096943b0: movk x17, #0xcda1, lsl #48
fffffff0096943b4: autda x16, x17
fffffff0096943b8: mov x17, #0x118
fffffff0096943bc: add x16, x16, x17
fffffff0096943c0: ldr x8, [x16]
fffffff0096943c4: adrp x1, 0xfffffff0077b3000
fffffff0096943c8: add x1, x1, #0x42a
fffffff0096943cc: movk x16, #0x37a5, lsl #48
fffffff0096943d0: blraa x8, x16
fffffff0096943d4: cbnz x0, 0xfffffff009695298
fffffff0096943d8: adrp x0, 0xfffffff0077b3000
fffffff0096943dc: add x0, x0, #0x476
fffffff0096943e0: mov x1, #0x0
fffffff0096943e4: mov x2, #0x0
fffffff0096943e8: mov x3, #0x0
fffffff0096943ec: mov x4, #0x0
fffffff0096943f0: bl 0xfffffff0096a3630
fffffff0096943f4: cbz x0, 0xfffffff0096952d8
fffffff0096943f8: mov x22, x0
fffffff0096943fc: ldr x16, [x0]
fffffff009694400: mov x17, x0
fffffff009694404: movk x17, #0xcda1, lsl #48
fffffff009694408: autda x16, x17
fffffff00969440c: mov x17, #0x118
fffffff009694410: add x16, x16, x17
fffffff009694414: ldr x8, [x16]
fffffff009694418: adrp x1, 0xfffffff0077b3000
fffffff00969441c: add x1, x1, #0x48b
fffffff009694420: movk x16, #0x37a5, lsl #48
fffffff009694424: blraa x8, x16
fffffff009694428: adrp x8, 0xfffffff008099000
fffffff00969442c: ldr x8, [x8, #1544]
fffffff009694430: ldr x21, [x8]
fffffff009694434: mov x1, x21
fffffff009694438: bl 0xfffffff0096a3640
fffffff00969443c: cbz x0, 0xfffffff0096952a8
fffffff009694440: mov x23, x0
fffffff009694444: ldr x16, [x0]
fffffff009694448: mov x17, x0
fffffff00969444c: movk x17, #0xcda1, lsl #48
fffffff009694450: autda x16, x17
fffffff009694454: ldr x8, [x16, #160]!
fffffff009694458: movk x16, #0xbb9b, lsl #48
fffffff00969445c: blraa x8, x16
fffffff009694460: cmp w0, #0x8
fffffff009694464: b.ne 0xfffffff0096952a8
fffffff009694468: mov x24, x22
fffffff00969446c: movk x24, #0xcda1, lsl #48
fffffff009694470: mov x8, x23
fffffff009694474: movk x8, #0xcda1, lsl #48
fffffff009694478: ldr x16, [x23]
fffffff00969447c: autda x16, x8
fffffff009694480: ldr x8, [x16, #216]!
fffffff009694484: mov x0, x23
fffffff009694488: movk x16, #0xd240, lsl #48
fffffff00969448c: blraa x8, x16
fffffff009694490: mov x17, x24
fffffff009694494: ldr x8, [x0]
fffffff009694498: str x8, [x19, #3160]
fffffff00969449c: ldr x16, [x22]
fffffff0096944a0: autda x16, x17
fffffff0096944a4: mov x17, x16
fffffff0096944a8: xpacd x17
fffffff0096944ac: cmp x16, x17
fffffff0096944b0: b.eq 0xfffffff0096944b8
fffffff0096944b4: brk #0xc472
fffffff0096944b8: add x8, x16, #0x118
fffffff0096944bc: ldr x9, [x16, #280]
fffffff0096944c0: adrp x1, 0xfffffff0077b3000
fffffff0096944c4: add x1, x1, #0x495
fffffff0096944c8: mov x0, x22
fffffff0096944cc: mov x17, x8
fffffff0096944d0: movk x17, #0x37a5, lsl #48
fffffff0096944d4: blraa x9, x17
fffffff0096944d8: mov x17, x24
fffffff0096944dc: cmp x0, #0x0
fffffff0096944e0: cset w8, ne
fffffff0096944e4: strb w8, [x19, #3180]
fffffff0096944e8: ldr x16, [x22]
fffffff0096944ec: autda x16, x17
fffffff0096944f0: mov x17, x16
fffffff0096944f4: xpacd x17
fffffff0096944f8: cmp x16, x17
fffffff0096944fc: b.eq 0xfffffff009694504
fffffff009694500: brk #0xc472
fffffff009694504: add x8, x16, #0x118
fffffff009694508: ldr x9, [x16, #280]
fffffff00969450c: adrp x1, 0xfffffff0077b3000
fffffff009694510: add x1, x1, #0x4ab
fffffff009694514: mov x0, x22
fffffff009694518: mov x17, x8
fffffff00969451c: movk x17, #0x37a5, lsl #48
fffffff009694520: blraa x9, x17
fffffff009694524: cmp x0, #0x0
fffffff009694528: cset w8, ne
fffffff00969452c: strb w8, [x19, #3181]
fffffff009694530: cbz x0, 0xfffffff00969454c
fffffff009694534: adrp x23, 0xfffffff00b466000
fffffff009694538: ldr x8, [x23, #1008]
fffffff00969453c: cbnz x8, 0xfffffff00969454c
fffffff009694540: bl 0xfffffff0096a3540
fffffff009694544: str x0, [x23, #1008]
fffffff009694548: cbz x0, 0xfffffff00969535c
fffffff00969454c: ldr x16, [x22]
fffffff009694550: autda x16, x24
fffffff009694554: ldr x8, [x16, #40]!
fffffff009694558: mov x0, x22
fffffff00969455c: movk x16, #0x3a87, lsl #48
fffffff009694560: blraa x8, x16
fffffff009694564: ldr w8, [x19, #160]
fffffff009694568: tbz w8, #31, 0xfffffff009694574
fffffff00969456c: mov w8, #0x2
fffffff009694570: str w8, [x20, #2416]
fffffff009694574: ldrb w8, [x19, #2440]
fffffff009694578: ubfx w8, w8, #4, #1
fffffff00969457c: strb w8, [x20, #2427]
fffffff009694580: ldr x0, [x19, #168]
fffffff009694584: ldr x16, [x0]
fffffff009694588: mov x17, x0
fffffff00969458c: movk x17, #0xcda1, lsl #48
fffffff009694590: autda x16, x17
fffffff009694594: mov x17, #0x118
fffffff009694598: add x16, x16, x17
fffffff00969459c: ldr x8, [x16]
fffffff0096945a0: adrp x1, 0xfffffff0077b3000
fffffff0096945a4: add x1, x1, #0x4c2
fffffff0096945a8: movk x16, #0x37a5, lsl #48
fffffff0096945ac: blraa x8, x16
fffffff0096945b0: cmp x0, #0x0
fffffff0096945b4: cset w8, ne
fffffff0096945b8: strb w8, [x20, #2425]
fffffff0096945bc: ldr x0, [x19, #168]
fffffff0096945c0: ldr x16, [x0]
fffffff0096945c4: mov x17, x0
fffffff0096945c8: movk x17, #0xcda1, lsl #48
fffffff0096945cc: autda x16, x17
fffffff0096945d0: mov x17, x16
fffffff0096945d4: xpacd x17
fffffff0096945d8: cmp x16, x17
fffffff0096945dc: b.eq 0xfffffff0096945e4
fffffff0096945e0: brk #0xc472
fffffff0096945e4: add x8, x16, #0x118
fffffff0096945e8: ldr x9, [x16, #280]
fffffff0096945ec: adrp x1, 0xfffffff0077b3000
fffffff0096945f0: add x1, x1, #0x4cc
fffffff0096945f4: mov x17, x8
fffffff0096945f8: movk x17, #0x37a5, lsl #48
fffffff0096945fc: blraa x9, x17
fffffff009694600: cmp x0, #0x0
fffffff009694604: cset w8, ne
fffffff009694608: strb w8, [x19, #3173]
fffffff00969460c: ldr x0, [x19, #168]
fffffff009694610: ldr x16, [x0]
fffffff009694614: mov x17, x0
fffffff009694618: movk x17, #0xcda1, lsl #48
fffffff00969461c: autda x16, x17
fffffff009694620: mov x17, x16
fffffff009694624: xpacd x17
fffffff009694628: cmp x16, x17
fffffff00969462c: b.eq 0xfffffff009694634
fffffff009694630: brk #0xc472
fffffff009694634: add x8, x16, #0x118
fffffff009694638: ldr x9, [x16, #280]
fffffff00969463c: adrp x1, 0xfffffff0077b3000
fffffff009694640: add x1, x1, #0x4e4
fffffff009694644: mov x17, x8
fffffff009694648: movk x17, #0x37a5, lsl #48
fffffff00969464c: blraa x9, x17
fffffff009694650: cmp x0, #0x0
fffffff009694654: cset w8, ne
fffffff009694658: strb w8, [x19, #3175]
fffffff00969465c: ldr x0, [x19, #168]
fffffff009694660: ldr x16, [x0]
fffffff009694664: mov x17, x0
fffffff009694668: movk x17, #0xcda1, lsl #48
fffffff00969466c: autda x16, x17
fffffff009694670: mov x17, x16
fffffff009694674: xpacd x17
fffffff009694678: cmp x16, x17
fffffff00969467c: b.eq 0xfffffff009694684
fffffff009694680: brk #0xc472
fffffff009694684: add x8, x16, #0x118
fffffff009694688: ldr x9, [x16, #280]
fffffff00969468c: adrp x1, 0xfffffff0077b3000
fffffff009694690: add x1, x1, #0x4ee
fffffff009694694: mov x17, x8
fffffff009694698: movk x17, #0x37a5, lsl #48
fffffff00969469c: blraa x9, x17
fffffff0096946a0: cmp x0, #0x0
fffffff0096946a4: cset w8, ne
fffffff0096946a8: strb w8, [x19, #3176]
fffffff0096946ac: ldr x0, [x19, #168]
fffffff0096946b0: ldr x16, [x0]
fffffff0096946b4: mov x17, x0
fffffff0096946b8: movk x17, #0xcda1, lsl #48
fffffff0096946bc: autda x16, x17
fffffff0096946c0: mov x17, x16
fffffff0096946c4: xpacd x17
fffffff0096946c8: cmp x16, x17
fffffff0096946cc: b.eq 0xfffffff0096946d4
fffffff0096946d0: brk #0xc472
fffffff0096946d4: add x8, x16, #0x118
fffffff0096946d8: ldr x9, [x16, #280]
fffffff0096946dc: adrp x1, 0xfffffff0077b3000
fffffff0096946e0: add x1, x1, #0x4f7
fffffff0096946e4: mov x17, x8
fffffff0096946e8: movk x17, #0x37a5, lsl #48
fffffff0096946ec: blraa x9, x17
fffffff0096946f0: cmp x0, #0x0
fffffff0096946f4: cset w8, ne
fffffff0096946f8: strb w8, [x19, #3177]
fffffff0096946fc: cbz x0, 0xfffffff009694714
fffffff009694700: ldrb w8, [x20, #2425]
fffffff009694704: tbz w8, #0, 0xfffffff009694710
fffffff009694708: ldrb w8, [x19, #3173]
fffffff00969470c: tbz w8, #0, 0xfffffff009694730
fffffff009694710: bl 0xfffffff0096a30e0
fffffff009694714: ldrb w8, [x19, #3173]
fffffff009694718: tbz w8, #0, 0xfffffff009694724
fffffff00969471c: ldrb w9, [x20, #2425]
fffffff009694720: tbz w9, #0, 0xfffffff009695380
fffffff009694724: tbz w8, #0, 0xfffffff009694730
fffffff009694728: ldrb w8, [x19, #3175]
fffffff00969472c: tbnz w8, #0, 0xfffffff009695384
fffffff009694730: ldrb w8, [x19, #3176]
fffffff009694734: tbz w8, #0, 0xfffffff009694744
fffffff009694738: mov w8, #0x1
fffffff00969473c: strb w8, [x20, #2425]
fffffff009694740: strb w8, [x19, #3173]
fffffff009694744: ldr x0, [x19, #168]
fffffff009694748: ldr x16, [x0]
fffffff00969474c: mov x17, x0
fffffff009694750: movk x17, #0xcda1, lsl #48
fffffff009694754: autda x16, x17
fffffff009694758: mov x17, #0x118
fffffff00969475c: add x16, x16, x17
fffffff009694760: ldr x8, [x16]
fffffff009694764: adrp x1, 0xfffffff0077b3000
fffffff009694768: add x1, x1, #0x585
fffffff00969476c: movk x16, #0x37a5, lsl #48
fffffff009694770: blraa x8, x16
fffffff009694774: cmp x0, #0x0
fffffff009694778: cset w8, ne
fffffff00969477c: strb w8, [x20, #2429]
fffffff009694780: ldr x0, [x19, #168]
fffffff009694784: ldr x16, [x0]
fffffff009694788: mov x17, x0
fffffff00969478c: movk x17, #0xcda1, lsl #48
fffffff009694790: autda x16, x17
fffffff009694794: mov x17, x16
fffffff009694798: xpacd x17
fffffff00969479c: cmp x16, x17
fffffff0096947a0: b.eq 0xfffffff0096947a8
fffffff0096947a4: brk #0xc472
fffffff0096947a8: add x8, x16, #0x118
fffffff0096947ac: ldr x9, [x16, #280]
fffffff0096947b0: adrp x1, 0xfffffff0077b3000
fffffff0096947b4: add x1, x1, #0x59d
fffffff0096947b8: mov x17, x8
fffffff0096947bc: movk x17, #0x37a5, lsl #48
fffffff0096947c0: blraa x9, x17
fffffff0096947c4: cmp x0, #0x0
fffffff0096947c8: cset w8, ne
fffffff0096947cc: strb w8, [x20, #2432]
fffffff0096947d0: ldrb w8, [x19, #2456]
fffffff0096947d4: tbz w8, #0, 0xfffffff00969481c
fffffff0096947d8: ldr x0, [x19, #168]
fffffff0096947dc: ldr x16, [x0]
fffffff0096947e0: mov x17, x0
fffffff0096947e4: movk x17, #0xcda1, lsl #48
fffffff0096947e8: autda x16, x17
fffffff0096947ec: mov x17, #0x118
fffffff0096947f0: add x16, x16, x17
fffffff0096947f4: ldr x8, [x16]
fffffff0096947f8: adrp x1, 0xfffffff0077b3000
fffffff0096947fc: add x1, x1, #0x5b8
fffffff009694800: movk x16, #0x37a5, lsl #48
fffffff009694804: blraa x8, x16
fffffff009694808: mov x1, x21
fffffff00969480c: bl 0xfffffff0096a3640
fffffff009694810: cmp x0, #0x0
fffffff009694814: cset w8, ne
fffffff009694818: b 0xfffffff009694820
fffffff00969481c: mov w8, #0x0
fffffff009694820: strb w8, [x20, #2426]
fffffff009694824: ldr x0, [x19, #168]
fffffff009694828: ldr x16, [x0]
fffffff00969482c: mov x17, x0
fffffff009694830: movk x17, #0xcda1, lsl #48
fffffff009694834: autda x16, x17
fffffff009694838: mov x17, #0x118
fffffff00969483c: add x16, x16, x17
fffffff009694840: ldr x8, [x16]
fffffff009694844: adrp x1, 0xfffffff0077b3000
fffffff009694848: add x1, x1, #0x5cd
fffffff00969484c: movk x16, #0x37a5, lsl #48
fffffff009694850: blraa x8, x16
fffffff009694854: mov x1, x21
fffffff009694858: bl 0xfffffff0096a3640
fffffff00969485c: cbz x0, 0xfffffff0096948c0
fffffff009694860: mov x22, x0
fffffff009694864: ldr x16, [x0]
fffffff009694868: mov x17, x0
fffffff00969486c: movk x17, #0xcda1, lsl #48
fffffff009694870: autda x16, x17
fffffff009694874: ldr x8, [x16, #160]!
fffffff009694878: movk x16, #0xbb9b, lsl #48
fffffff00969487c: blraa x8, x16
fffffff009694880: cmp w0, #0x4
fffffff009694884: b.ne 0xfffffff009695308
fffffff009694888: mov x8, x22
fffffff00969488c: movk x8, #0xcda1, lsl #48
fffffff009694890: mov w9, #0x1
fffffff009694894: strb w9, [x20, #2430]
fffffff009694898: ldr x16, [x22]
fffffff00969489c: autda x16, x8
fffffff0096948a0: ldr x8, [x16, #216]!
fffffff0096948a4: mov x0, x22
fffffff0096948a8: movk x16, #0xd240, lsl #48
fffffff0096948ac: blraa x8, x16
fffffff0096948b0: ldr w8, [x0]
fffffff0096948b4: cmp w8, #0x0
fffffff0096948b8: cset w8, ne
fffffff0096948bc: strb w8, [x20, #2431]
fffffff0096948c0: ldr x0, [x19, #168]
fffffff0096948c4: ldr x16, [x0]
fffffff0096948c8: mov x17, x0
fffffff0096948cc: movk x17, #0xcda1, lsl #48
fffffff0096948d0: autda x16, x17
fffffff0096948d4: mov x17, #0x118
fffffff0096948d8: add x16, x16, x17
fffffff0096948dc: ldr x8, [x16]
fffffff0096948e0: adrp x1, 0xfffffff0077b3000
fffffff0096948e4: add x1, x1, #0x5da
fffffff0096948e8: movk x16, #0x37a5, lsl #48
fffffff0096948ec: blraa x8, x16
fffffff0096948f0: mov x1, x21
fffffff0096948f4: bl 0xfffffff0096a3640
fffffff0096948f8: cbz x0, 0xfffffff00969494c
fffffff0096948fc: mov x22, x0
fffffff009694900: ldr x16, [x0]
fffffff009694904: mov x17, x0
fffffff009694908: movk x17, #0xcda1, lsl #48
fffffff00969490c: autda x16, x17
fffffff009694910: ldr x8, [x16, #160]!
fffffff009694914: movk x16, #0xbb9b, lsl #48
fffffff009694918: blraa x8, x16
fffffff00969491c: cmp w0, #0x4
fffffff009694920: b.ne 0xfffffff009695314
fffffff009694924: mov x8, x22
fffffff009694928: movk x8, #0xcda1, lsl #48
fffffff00969492c: ldr x16, [x22]
fffffff009694930: autda x16, x8
fffffff009694934: ldr x8, [x16, #216]!
fffffff009694938: mov x0, x22
fffffff00969493c: movk x16, #0xd240, lsl #48
fffffff009694940: blraa x8, x16
fffffff009694944: ldr w8, [x0]
fffffff009694948: str w8, [x19, #3208]
fffffff00969494c: ldr x0, [x19, #168]
fffffff009694950: ldr x16, [x0]
fffffff009694954: mov x17, x0
fffffff009694958: movk x17, #0xcda1, lsl #48
fffffff00969495c: autda x16, x17
fffffff009694960: mov x17, #0x118
fffffff009694964: add x16, x16, x17
fffffff009694968: ldr x8, [x16]
fffffff00969496c: adrp x1, 0xfffffff0077b3000
fffffff009694970: add x1, x1, #0x5ed
fffffff009694974: movk x16, #0x37a5, lsl #48
fffffff009694978: blraa x8, x16
fffffff00969497c: cmp x0, #0x0
fffffff009694980: cset w8, ne
fffffff009694984: strb w8, [x20, #2433]
fffffff009694988: ldr x0, [x19, #168]
fffffff00969498c: ldr x16, [x0]
fffffff009694990: mov x17, x0
fffffff009694994: movk x17, #0xcda1, lsl #48
fffffff009694998: autda x16, x17
fffffff00969499c: mov x17, x16
fffffff0096949a0: xpacd x17
fffffff0096949a4: cmp x16, x17
fffffff0096949a8: b.eq 0xfffffff0096949b0
fffffff0096949ac: brk #0xc472
fffffff0096949b0: add x8, x16, #0x118
fffffff0096949b4: ldr x9, [x16, #280]
fffffff0096949b8: adrp x1, 0xfffffff0077b3000
fffffff0096949bc: add x1, x1, #0x5fb
fffffff0096949c0: mov x17, x8
fffffff0096949c4: movk x17, #0x37a5, lsl #48
fffffff0096949c8: blraa x9, x17
fffffff0096949cc: cmp x0, #0x0
fffffff0096949d0: cset w8, ne
fffffff0096949d4: strb w8, [x20, #2434]
fffffff0096949d8: cbz x0, 0xfffffff0096949e4
fffffff0096949dc: ldr w8, [x19, #5796]
fffffff0096949e0: cbz w8, 0xfffffff009695320
fffffff0096949e4: ldr x0, [x19, #168]
fffffff0096949e8: ldr x16, [x0]
fffffff0096949ec: mov x17, x0
fffffff0096949f0: movk x17, #0xcda1, lsl #48
fffffff0096949f4: autda x16, x17
fffffff0096949f8: mov x17, #0x118
fffffff0096949fc: add x16, x16, x17
fffffff009694a00: ldr x8, [x16]
fffffff009694a04: adrp x1, 0xfffffff0077b3000
fffffff009694a08: add x1, x1, #0x60b
fffffff009694a0c: movk x16, #0x37a5, lsl #48
fffffff009694a10: blraa x8, x16
fffffff009694a14: cmp x0, #0x0
fffffff009694a18: cset w8, ne
fffffff009694a1c: strb w8, [x20, #2435]
fffffff009694a20: ldr x0, [x19, #168]
fffffff009694a24: ldr x16, [x0]
fffffff009694a28: mov x17, x0
fffffff009694a2c: movk x17, #0xcda1, lsl #48
fffffff009694a30: autda x16, x17
fffffff009694a34: mov x17, x16
fffffff009694a38: xpacd x17
fffffff009694a3c: cmp x16, x17
fffffff009694a40: b.eq 0xfffffff009694a48
fffffff009694a44: brk #0xc472
fffffff009694a48: add x8, x16, #0x118
fffffff009694a4c: ldr x9, [x16, #280]
fffffff009694a50: adrp x1, 0xfffffff0077b3000
fffffff009694a54: add x1, x1, #0x61f
fffffff009694a58: mov x17, x8
fffffff009694a5c: movk x17, #0x37a5, lsl #48
fffffff009694a60: blraa x9, x17
fffffff009694a64: mov x1, x21
fffffff009694a68: bl 0xfffffff0096a3640
fffffff009694a6c: cbz x0, 0xfffffff0096952e4
fffffff009694a70: mov x23, x0
fffffff009694a74: ldr x16, [x0]
fffffff009694a78: mov x17, x0
fffffff009694a7c: movk x17, #0xcda1, lsl #48
fffffff009694a80: autda x16, x17
fffffff009694a84: ldr x8, [x16, #160]!
fffffff009694a88: movk x16, #0xbb9b, lsl #48
fffffff009694a8c: blraa x8, x16
fffffff009694a90: mov x22, x0
fffffff009694a94: and w24, w0, #0xfffffff0
fffffff009694a98: ldr x16, [x23]
fffffff009694a9c: mov x17, x23
fffffff009694aa0: movk x17, #0xcda1, lsl #48
fffffff009694aa4: autda x16, x17
fffffff009694aa8: ldr x8, [x16, #160]!
fffffff009694aac: mov x0, x23
fffffff009694ab0: movk x16, #0xbb9b, lsl #48
fffffff009694ab4: blraa x8, x16
fffffff009694ab8: cmp w24, w0
fffffff009694abc: b.ne 0xfffffff0096952b4
fffffff009694ac0: ldr w8, [x19, #5336]
fffffff009694ac4: ldr w9, [x19, #5796]
fffffff009694ac8: add w8, w9, w8
fffffff009694acc: ldr w9, [x19, #5928]
fffffff009694ad0: ldr w10, [x19, #6064]
fffffff009694ad4: add w9, w9, w10
fffffff009694ad8: add w8, w8, w9
fffffff009694adc: ldr w9, [x19, #6068]
fffffff009694ae0: ldr w10, [x19, #6072]
fffffff009694ae4: add w9, w9, w10
fffffff009694ae8: add w8, w8, w9
fffffff009694aec: cmp w8, w22, lsr #4
fffffff009694af0: b.ne 0xfffffff0096952b4
fffffff009694af4: ldr x0, [x19, #168]
fffffff009694af8: ldr x16, [x0]
fffffff009694afc: mov x17, x0
fffffff009694b00: movk x17, #0xcda1, lsl #48
fffffff009694b04: autda x16, x17
fffffff009694b08: mov x17, #0x118
fffffff009694b0c: add x16, x16, x17
fffffff009694b10: ldr x8, [x16]
fffffff009694b14: adrp x1, 0xfffffff0077b3000
fffffff009694b18: add x1, x1, #0x623
fffffff009694b1c: movk x16, #0x37a5, lsl #48
fffffff009694b20: blraa x8, x16
fffffff009694b24: mov x1, x21
fffffff009694b28: bl 0xfffffff0096a3640
fffffff009694b2c: cbz x0, 0xfffffff0096952f0
fffffff009694b30: mov x22, x0
fffffff009694b34: ldr x16, [x0]
fffffff009694b38: mov x17, x0
fffffff009694b3c: movk x17, #0xcda1, lsl #48
fffffff009694b40: autda x16, x17
fffffff009694b44: ldr x8, [x16, #160]!
fffffff009694b48: movk x16, #0xbb9b, lsl #48
fffffff009694b4c: blraa x8, x16
fffffff009694b50: lsr w8, w0, #2
fffffff009694b54: str w8, [x19, #3240]
fffffff009694b58: and w23, w0, #0xfffffffc
fffffff009694b5c: ldr x16, [x22]
fffffff009694b60: mov x17, x22
fffffff009694b64: movk x17, #0xcda1, lsl #48
fffffff009694b68: autda x16, x17
fffffff009694b6c: ldr x8, [x16, #160]!
fffffff009694b70: mov x0, x22
fffffff009694b74: movk x16, #0xbb9b, lsl #48
fffffff009694b78: blraa x8, x16
fffffff009694b7c: cmp w23, w0
fffffff009694b80: b.ne 0xfffffff0096952c0
fffffff009694b84: ldr w8, [x19, #3240]
fffffff009694b88: cmp w8, #0x1
fffffff009694b8c: b.ne 0xfffffff0096952c0
fffffff009694b90: ldr x16, [x19]
fffffff009694b94: mov x17, x19
fffffff009694b98: movk x17, #0xcda1, lsl #48
fffffff009694b9c: autda x16, x17
fffffff009694ba0: mov x17, #0x378
fffffff009694ba4: add x16, x16, x17
fffffff009694ba8: ldr x8, [x16]
fffffff009694bac: mov x0, x19
fffffff009694bb0: movk x16, #0x638e, lsl #48
fffffff009694bb4: blraa x8, x16
fffffff009694bb8: mov x22, x0
fffffff009694bbc: ldr w8, [x19, #3240]
fffffff009694bc0: cbz w8, 0xfffffff009694c44
fffffff009694bc4: mov x23, #0x0
fffffff009694bc8: add x24, x19, #0xcb0
fffffff009694bcc: ldr x3, [x19, #168]
fffffff009694bd0: adrp x16, 0xfffffff00969a000
fffffff009694bd4: add x16, x16, #0x23c
fffffff009694bd8: mov x17, #0x12f7
fffffff009694bdc: pacia x16, x17
fffffff009694be0: mov x1, x16
fffffff009694be4: adrp x16, 0xfffffff00969a000
fffffff009694be8: add x16, x16, #0x650
fffffff009694bec: mov x17, #0xe4fe
fffffff009694bf0: pacia x16, x17
fffffff009694bf4: mov x2, x16
fffffff009694bf8: mov x0, x19
fffffff009694bfc: mov x4, x23
fffffff009694c00: bl 0xfffffff0096a3660
fffffff009694c04: str x0, [x24, x23, lsl #3]
fffffff009694c08: cbz x0, 0xfffffff009695274
fffffff009694c0c: mov x1, x0
fffffff009694c10: ldr x16, [x22]
fffffff009694c14: mov x17, x22
fffffff009694c18: movk x17, #0xcda1, lsl #48
fffffff009694c1c: autda x16, x17
fffffff009694c20: ldr x8, [x16, #160]!
fffffff009694c24: mov x0, x22
fffffff009694c28: movk x16, #0x11e8, lsl #48
fffffff009694c2c: blraa x8, x16
fffffff009694c30: cbnz w0, 0xfffffff009695274
fffffff009694c34: add x23, x23, #0x1
fffffff009694c38: ldr w8, [x19, #3240]
fffffff009694c3c: cmp x23, x8
fffffff009694c40: b.cc 0xfffffff009694bcc
fffffff009694c44: mov x0, x19
fffffff009694c48: mov x1, #0x0
fffffff009694c4c: bl 0xfffffff0096a3610
fffffff009694c50: str x0, [x19, #3272]
fffffff009694c54: cbz x0, 0xfffffff0096952cc
fffffff009694c58: mov x1, x0
fffffff009694c5c: ldr x16, [x22]
fffffff009694c60: mov x17, x22
fffffff009694c64: movk x17, #0xcda1, lsl #48
fffffff009694c68: autda x16, x17
fffffff009694c6c: ldr x8, [x16, #160]!
fffffff009694c70: mov x0, x22
fffffff009694c74: movk x16, #0x11e8, lsl #48
fffffff009694c78: blraa x8, x16
fffffff009694c7c: cbnz w0, 0xfffffff0096952cc
fffffff009694c80: ldr x0, [x19, #168]
fffffff009694c84: ldr x16, [x0]
fffffff009694c88: mov x17, x0
fffffff009694c8c: movk x17, #0xcda1, lsl #48
fffffff009694c90: autda x16, x17
fffffff009694c94: mov x17, #0x118
fffffff009694c98: add x16, x16, x17
fffffff009694c9c: ldr x8, [x16]
fffffff009694ca0: adrp x1, 0xfffffff0077b3000
fffffff009694ca4: add x1, x1, #0x62e
fffffff009694ca8: movk x16, #0x37a5, lsl #48
fffffff009694cac: blraa x8, x16
fffffff009694cb0: mov x1, x21
fffffff009694cb4: bl 0xfffffff0096a3640
fffffff009694cb8: cmp x0, #0x0
fffffff009694cbc: cset w8, ne
fffffff009694cc0: strb w8, [x20, #2428]
fffffff009694cc4: ldr x0, [x19, #168]
fffffff009694cc8: ldr x16, [x0]
fffffff009694ccc: mov x17, x0
fffffff009694cd0: movk x17, #0xcda1, lsl #48
fffffff009694cd4: autda x16, x17
fffffff009694cd8: mov x17, x16
fffffff009694cdc: xpacd x17
fffffff009694ce0: cmp x16, x17
fffffff009694ce4: b.eq 0xfffffff009694cec
fffffff009694ce8: brk #0xc472
fffffff009694cec: add x8, x16, #0x118
fffffff009694cf0: ldr x9, [x16, #280]
fffffff009694cf4: adrp x1, 0xfffffff0077b3000
fffffff009694cf8: add x1, x1, #0x638
fffffff009694cfc: mov x17, x8
fffffff009694d00: movk x17, #0x37a5, lsl #48
fffffff009694d04: blraa x9, x17
fffffff009694d08: mov x1, x21
fffffff009694d0c: bl 0xfffffff0096a3640
fffffff009694d10: cbz x0, 0xfffffff009694dd4
fffffff009694d14: mov x22, x0
fffffff009694d18: ldr x16, [x0]
fffffff009694d1c: mov x17, x0
fffffff009694d20: movk x17, #0xcda1, lsl #48
fffffff009694d24: autda x16, x17
fffffff009694d28: ldr x8, [x16, #160]!
fffffff009694d2c: movk x16, #0xbb9b, lsl #48
fffffff009694d30: blraa x8, x16
fffffff009694d34: and w23, w0, #0xfffffff0
fffffff009694d38: ldr x16, [x22]
fffffff009694d3c: mov x17, x22
fffffff009694d40: movk x17, #0xcda1, lsl #48
fffffff009694d44: autda x16, x17
fffffff009694d48: ldr x8, [x16, #160]!
fffffff009694d4c: mov x0, x22
fffffff009694d50: movk x16, #0xbb9b, lsl #48
fffffff009694d54: blraa x8, x16
fffffff009694d58: cmp w23, w0
fffffff009694d5c: b.ne 0xfffffff00969532c
fffffff009694d60: mov x8, x22
fffffff009694d64: movk x8, #0xcda1, lsl #48
fffffff009694d68: ldr x16, [x22]
fffffff009694d6c: autda x16, x8
fffffff009694d70: ldr x8, [x16, #216]!
fffffff009694d74: mov x0, x22
fffffff009694d78: movk x16, #0xd240, lsl #48
fffffff009694d7c: blraa x8, x16
fffffff009694d80: ldp x8, x1, [x0]
fffffff009694d84: mov x0, x8
fffffff009694d88: bl 0xfffffff0096a3620
fffffff009694d8c: cbz x0, 0xfffffff009695338
fffffff009694d90: ldr x16, [x0]
fffffff009694d94: mov x17, x0
fffffff009694d98: movk x17, #0xcda1, lsl #48
fffffff009694d9c: autda x16, x17
fffffff009694da0: ldr x8, [x16, #232]!
fffffff009694da4: mov w1, #0x0
fffffff009694da8: movk x16, #0x3ed6, lsl #48
fffffff009694dac: blraa x8, x16
fffffff009694db0: cbz x0, 0xfffffff009695350
fffffff009694db4: ldr x16, [x0]
fffffff009694db8: mov x17, x0
fffffff009694dbc: movk x17, #0xcda1, lsl #48
fffffff009694dc0: autda x16, x17
fffffff009694dc4: ldr x8, [x16, #120]!
fffffff009694dc8: movk x16, #0x34f6, lsl #48
fffffff009694dcc: blraa x8, x16
fffffff009694dd0: str x0, [x20, #2280]
fffffff009694dd4: ldr x0, [x19, #168]
fffffff009694dd8: ldr x16, [x0]
fffffff009694ddc: mov x17, x0
fffffff009694de0: movk x17, #0xcda1, lsl #48
fffffff009694de4: autda x16, x17
fffffff009694de8: mov x17, #0x118
fffffff009694dec: add x16, x16, x17
fffffff009694df0: ldr x8, [x16]
fffffff009694df4: adrp x1, 0xfffffff0077b3000
fffffff009694df8: add x1, x1, #0x643
fffffff009694dfc: movk x16, #0x37a5, lsl #48
fffffff009694e00: blraa x8, x16
fffffff009694e04: cmp x0, #0x0
fffffff009694e08: cset w8, ne
fffffff009694e0c: strb w8, [x19, #3280]
fffffff009694e10: strb w8, [x20, #2436]
fffffff009694e14: ldr x0, [x19, #168]
fffffff009694e18: ldr x16, [x0]
fffffff009694e1c: mov x17, x0
fffffff009694e20: movk x17, #0xcda1, lsl #48
fffffff009694e24: autda x16, x17
fffffff009694e28: mov x17, x16
fffffff009694e2c: xpacd x17
fffffff009694e30: cmp x16, x17
fffffff009694e34: b.eq 0xfffffff009694e3c
fffffff009694e38: brk #0xc472
fffffff009694e3c: add x8, x16, #0x118
fffffff009694e40: ldr x9, [x16, #280]
fffffff009694e44: adrp x1, 0xfffffff0077b3000
fffffff009694e48: add x1, x1, #0x654
fffffff009694e4c: mov x17, x8
fffffff009694e50: movk x17, #0x37a5, lsl #48
fffffff009694e54: blraa x9, x17
fffffff009694e58: cmp x0, #0x0
fffffff009694e5c: cset w8, ne
fffffff009694e60: strb w8, [x19, #3281]
fffffff009694e64: strb w8, [x20, #2438]
fffffff009694e68: ldr x0, [x19, #168]
fffffff009694e6c: ldr x16, [x0]
fffffff009694e70: mov x17, x0
fffffff009694e74: movk x17, #0xcda1, lsl #48
fffffff009694e78: autda x16, x17
fffffff009694e7c: mov x17, x16
fffffff009694e80: xpacd x17
fffffff009694e84: cmp x16, x17
fffffff009694e88: b.eq 0xfffffff009694e90
fffffff009694e8c: brk #0xc472
fffffff009694e90: add x8, x16, #0x118
fffffff009694e94: ldr x9, [x16, #280]
fffffff009694e98: adrp x1, 0xfffffff0077b3000
fffffff009694e9c: add x1, x1, #0x66e
fffffff009694ea0: mov x17, x8
fffffff009694ea4: movk x17, #0x37a5, lsl #48
fffffff009694ea8: blraa x9, x17
fffffff009694eac: mov x1, x21
fffffff009694eb0: bl 0xfffffff0096a3640
fffffff009694eb4: cbz x0, 0xfffffff009694f0c
fffffff009694eb8: mov x21, x0
fffffff009694ebc: ldr x16, [x0]
fffffff009694ec0: mov x17, x0
fffffff009694ec4: movk x17, #0xcda1, lsl #48
fffffff009694ec8: autda x16, x17
fffffff009694ecc: ldr x8, [x16, #160]!
fffffff009694ed0: movk x16, #0xbb9b, lsl #48
fffffff009694ed4: blraa x8, x16
fffffff009694ed8: cmp w0, #0x4
fffffff009694edc: b.ne 0xfffffff009695344
fffffff009694ee0: mov x8, x21
fffffff009694ee4: movk x8, #0xcda1, lsl #48
fffffff009694ee8: ldr x16, [x21]
fffffff009694eec: autda x16, x8
fffffff009694ef0: ldr x8, [x16, #216]!
fffffff009694ef4: mov x0, x21
fffffff009694ef8: movk x16, #0xd240, lsl #48
fffffff009694efc: blraa x8, x16
fffffff009694f00: ldr w8, [x0]
fffffff009694f04: str w8, [x19, #3284]
fffffff009694f08: b 0xfffffff009694f10
fffffff009694f0c: mov w8, #0x0
fffffff009694f10: str w8, [x20, #2420]
fffffff009694f14: ldr w8, [x19, #3080]
fffffff009694f18: mov w9, #0x7fff
fffffff009694f1c: movk w9, #0x201c, lsl #16
fffffff009694f20: orr w8, w8, w9
fffffff009694f24: str w8, [x19, #3080]
fffffff009694f28: adrp x0, 0xfffffff0077b3000
fffffff009694f2c: add x0, x0, #0x683
fffffff009694f30: bl 0xfffffff0096a36f0
fffffff009694f34: str x0, [x19, #6128]
fffffff009694f38: cbz x0, 0xfffffff009695280
fffffff009694f3c: adrp x0, 0xfffffff0077b3000
fffffff009694f40: add x0, x0, #0x693
fffffff009694f44: bl 0xfffffff0096a36f0
fffffff009694f48: str x0, [x19, #6136]
fffffff009694f4c: cbz x0, 0xfffffff009695280
fffffff009694f50: adrp x0, 0xfffffff0077b3000
fffffff009694f54: add x0, x0, #0x6a3
fffffff009694f58: bl 0xfffffff0096a36f0
fffffff009694f5c: str x0, [x19, #6144]
fffffff009694f60: cbz x0, 0xfffffff009695280
fffffff009694f64: adrp x0, 0xfffffff0077b3000
fffffff009694f68: add x0, x0, #0x6aa
fffffff009694f6c: bl 0xfffffff0096a36f0
fffffff009694f70: str x0, [x19, #6152]
fffffff009694f74: cbz x0, 0xfffffff009695280
fffffff009694f78: adrp x0, 0xfffffff0077b3000
fffffff009694f7c: add x0, x0, #0x6b1
fffffff009694f80: bl 0xfffffff0096a36f0
fffffff009694f84: str x0, [x19, #6160]
fffffff009694f88: cbz x0, 0xfffffff009695280
fffffff009694f8c: adrp x0, 0xfffffff0077b3000
fffffff009694f90: add x0, x0, #0x6b9
fffffff009694f94: bl 0xfffffff0096a36f0
fffffff009694f98: str x0, [x19, #6168]
fffffff009694f9c: cbz x0, 0xfffffff009695280
fffffff009694fa0: adrp x0, 0xfffffff0077b3000
fffffff009694fa4: add x0, x0, #0x6c5
fffffff009694fa8: bl 0xfffffff0096a36f0
fffffff009694fac: str x0, [x19, #6176]
fffffff009694fb0: cbz x0, 0xfffffff009695280
fffffff009694fb4: adrp x0, 0xfffffff0077b3000
fffffff009694fb8: add x0, x0, #0x6d0
fffffff009694fbc: bl 0xfffffff0096a36f0
fffffff009694fc0: str x0, [x19, #6184]
fffffff009694fc4: cbz x0, 0xfffffff009695280
fffffff009694fc8: adrp x0, 0xfffffff0077b3000
fffffff009694fcc: add x0, x0, #0x6db
fffffff009694fd0: bl 0xfffffff0096a36f0
fffffff009694fd4: str x0, [x19, #6192]
fffffff009694fd8: cbz x0, 0xfffffff009695280
fffffff009694fdc: adrp x0, 0xfffffff0077b3000
fffffff009694fe0: add x0, x0, #0x6e6
fffffff009694fe4: bl 0xfffffff0096a36f0
fffffff009694fe8: str x0, [x19, #6200]
fffffff009694fec: cbz x0, 0xfffffff009695280
fffffff009694ff0: adrp x0, 0xfffffff0077b3000
fffffff009694ff4: add x0, x0, #0x6f3
fffffff009694ff8: bl 0xfffffff0096a36f0
fffffff009694ffc: str x0, [x19, #6208]
fffffff009695000: cbz x0, 0xfffffff009695280
fffffff009695004: adrp x0, 0xfffffff0077b3000
fffffff009695008: add x0, x0, #0x6ff
fffffff00969500c: bl 0xfffffff0096a36f0
fffffff009695010: str x0, [x19, #6216]
fffffff009695014: cbz x0, 0xfffffff009695280
fffffff009695018: adrp x0, 0xfffffff0077b3000
fffffff00969501c: add x0, x0, #0x70d
fffffff009695020: bl 0xfffffff0096a36f0
fffffff009695024: str x0, [x19, #6224]
fffffff009695028: cbz x0, 0xfffffff009695280
fffffff00969502c: adrp x0, 0xfffffff0077b3000
fffffff009695030: add x0, x0, #0x717
fffffff009695034: bl 0xfffffff0096a36f0
fffffff009695038: str x0, [x19, #6232]
fffffff00969503c: cbz x0, 0xfffffff009695280
fffffff009695040: adrp x0, 0xfffffff0077b3000
fffffff009695044: add x0, x0, #0x720
fffffff009695048: bl 0xfffffff0096a36f0
fffffff00969504c: str x0, [x19, #6240]
fffffff009695050: cbz x0, 0xfffffff009695280
fffffff009695054: adrp x0, 0xfffffff0077b3000
fffffff009695058: add x0, x0, #0x72c
fffffff00969505c: bl 0xfffffff0096a36f0
fffffff009695060: str x0, [x19, #6248]
fffffff009695064: cbz x0, 0xfffffff009695280
fffffff009695068: adrp x0, 0xfffffff0077b3000
fffffff00969506c: add x0, x0, #0x738
fffffff009695070: bl 0xfffffff0096a36f0
fffffff009695074: str x0, [x19, #6256]
fffffff009695078: cbz x0, 0xfffffff009695280
fffffff00969507c: adrp x0, 0xfffffff0077b3000
fffffff009695080: add x0, x0, #0x742
fffffff009695084: bl 0xfffffff0096a36f0
fffffff009695088: str x0, [x19, #6264]
fffffff00969508c: cbz x0, 0xfffffff009695280
fffffff009695090: adrp x0, 0xfffffff0077b3000
fffffff009695094: add x0, x0, #0x74e
fffffff009695098: bl 0xfffffff0096a36f0
fffffff00969509c: str x0, [x19, #6272]
fffffff0096950a0: cbz x0, 0xfffffff009695280
fffffff0096950a4: adrp x0, 0xfffffff0077b3000
fffffff0096950a8: add x0, x0, #0x75d
fffffff0096950ac: bl 0xfffffff0096a36f0
fffffff0096950b0: str x0, [x19, #6280]
fffffff0096950b4: cbz x0, 0xfffffff009695280
fffffff0096950b8: adrp x0, 0xfffffff0077b3000
fffffff0096950bc: add x0, x0, #0x76f
fffffff0096950c0: bl 0xfffffff0096a36f0
fffffff0096950c4: str x0, [x19, #6288]
fffffff0096950c8: cbz x0, 0xfffffff009695280
fffffff0096950cc: adrp x0, 0xfffffff0077b3000
fffffff0096950d0: add x0, x0, #0x779
fffffff0096950d4: bl 0xfffffff0096a36f0
fffffff0096950d8: str x0, [x19, #6296]
fffffff0096950dc: cbz x0, 0xfffffff009695280
fffffff0096950e0: adrp x0, 0xfffffff0077b3000
fffffff0096950e4: add x0, x0, #0x789
fffffff0096950e8: bl 0xfffffff0096a36f0
fffffff0096950ec: str x0, [x19, #6304]
fffffff0096950f0: cbz x0, 0xfffffff009695280
fffffff0096950f4: adrp x0, 0xfffffff0077b3000
fffffff0096950f8: add x0, x0, #0x798
fffffff0096950fc: bl 0xfffffff0096a36f0
fffffff009695100: str x0, [x19, #6312]
fffffff009695104: cbz x0, 0xfffffff009695280
fffffff009695108: adrp x0, 0xfffffff0077b3000
fffffff00969510c: add x0, x0, #0x7a3
fffffff009695110: bl 0xfffffff0096a36f0
fffffff009695114: str x0, [x19, #6320]
fffffff009695118: cbz x0, 0xfffffff009695280
fffffff00969511c: mov x0, #0x0
fffffff009695120: mov w1, #0x20
fffffff009695124: bl 0xfffffff0096a36e0
fffffff009695128: str x0, [x19, #6328]
fffffff00969512c: cbz x0, 0xfffffff00969528c
fffffff009695130: mov x0, #0x0
fffffff009695134: mov w1, #0x20
fffffff009695138: bl 0xfffffff0096a36e0
fffffff00969513c: str x0, [x19, #6336]
fffffff009695140: cbz x0, 0xfffffff00969528c
fffffff009695144: mov x0, #0x0
fffffff009695148: mov w1, #0x20
fffffff00969514c: bl 0xfffffff0096a36e0
fffffff009695150: str x0, [x19, #6344]
fffffff009695154: cbz x0, 0xfffffff00969528c
fffffff009695158: mov x0, #0x0
fffffff00969515c: mov w1, #0x20
fffffff009695160: bl 0xfffffff0096a36e0
fffffff009695164: str x0, [x19, #6352]
fffffff009695168: cbz x0, 0xfffffff00969528c
fffffff00969516c: mov x0, #0x0
fffffff009695170: mov w1, #0x20
fffffff009695174: bl 0xfffffff0096a36e0
fffffff009695178: str x0, [x19, #6360]
fffffff00969517c: cbz x0, 0xfffffff00969528c
fffffff009695180: mov x0, #0x0
fffffff009695184: mov w1, #0x20
fffffff009695188: bl 0xfffffff0096a36e0
fffffff00969518c: str x0, [x19, #6368]
fffffff009695190: cbz x0, 0xfffffff00969528c
fffffff009695194: mov x0, #0x0
fffffff009695198: mov w1, #0x20
fffffff00969519c: bl 0xfffffff0096a36e0
fffffff0096951a0: str x0, [x19, #6376]
fffffff0096951a4: cbz x0, 0xfffffff00969528c
fffffff0096951a8: mov x21, #0x0
fffffff0096951ac: mov w8, #0x18f8
fffffff0096951b0: add x20, x19, x8
fffffff0096951b4: mov w8, #0x1
fffffff0096951b8: mov x22, x8
fffffff0096951bc: mov x0, #0x0
fffffff0096951c0: mov w1, #0x20
fffffff0096951c4: bl 0xfffffff0096a36e0
fffffff0096951c8: str x0, [x20, x21, lsl #3]
fffffff0096951cc: cbz x0, 0xfffffff009695268
fffffff0096951d0: mov w8, #0x0
fffffff0096951d4: mov w21, #0x1
fffffff0096951d8: tbnz w22, #0, 0xfffffff0096951b8
fffffff0096951dc: mov x20, #0x0
fffffff0096951e0: mov w8, #0x1908
fffffff0096951e4: add x21, x19, x8
fffffff0096951e8: mov w22, #0x4
fffffff0096951ec: mov x0, #0x0
fffffff0096951f0: mov w1, #0x20
fffffff0096951f4: bl 0xfffffff0096a36e0
fffffff0096951f8: str x0, [x21, x20, lsl #3]
fffffff0096951fc: cbz x0, 0xfffffff009695268
fffffff009695200: add x20, x20, #0x1
fffffff009695204: subs x22, x22, #0x1
fffffff009695208: b.ne 0xfffffff0096951ec
fffffff00969520c: mov x20, #0x0
fffffff009695210: mov w8, #0x1928
fffffff009695214: add x21, x19, x8
fffffff009695218: mov w22, #0x8
fffffff00969521c: mov x0, #0x0
fffffff009695220: mov w1, #0x20
fffffff009695224: bl 0xfffffff0096a36e0
fffffff009695228: str x0, [x21, x20, lsl #3]
fffffff00969522c: cbz x0, 0xfffffff009695268
fffffff009695230: add x20, x20, #0x1
fffffff009695234: subs x22, x22, #0x1
fffffff009695238: b.ne 0xfffffff00969521c
fffffff00969523c: mov x0, #0x0
fffffff009695240: mov w1, #0x40
fffffff009695244: bl 0xfffffff0096a36e0
fffffff009695248: str x0, [x19, #6384]
fffffff00969524c: cbz x0, 0xfffffff0096952fc
fffffff009695250: ldp x29, x30, [sp, #80]
fffffff009695254: ldp x20, x19, [sp, #64]
fffffff009695258: ldp x22, x21, [sp, #48]
fffffff00969525c: ldp x24, x23, [sp, #32]
fffffff009695260: add sp, sp, #0x60
fffffff009695264: retab
fffffff009695268: ldr x8, [x19, #3120]
fffffff00969526c: mov w9, #0x5df
fffffff009695270: b 0xfffffff009695364
fffffff009695274: ldr x8, [x19, #3120]
fffffff009695278: mov w9, #0x582
fffffff00969527c: b 0xfffffff009695364
fffffff009695280: ldr x8, [x19, #3120]
fffffff009695284: mov w9, #0x5c9
fffffff009695288: b 0xfffffff009695364
fffffff00969528c: ldr x8, [x19, #3120]
fffffff009695290: mov w9, #0x5d3
fffffff009695294: b 0xfffffff009695364
fffffff009695298: mov x0, x19
fffffff00969529c: bl 0xfffffff0096a3024
fffffff0096952a0: mov x0, x19
fffffff0096952a4: bl 0xfffffff0096a2ff0
fffffff0096952a8: ldr x8, [x19, #3120]
fffffff0096952ac: mov w9, #0x4f9
fffffff0096952b0: b 0xfffffff009695364
fffffff0096952b4: ldr x8, [x19, #3120]
fffffff0096952b8: mov w9, #0x569
fffffff0096952bc: b 0xfffffff009695364
fffffff0096952c0: ldr x8, [x19, #3120]
fffffff0096952c4: mov w9, #0x570
fffffff0096952c8: b 0xfffffff009695364
fffffff0096952cc: ldr x8, [x19, #3120]
fffffff0096952d0: mov w9, #0x587
fffffff0096952d4: b 0xfffffff009695364
fffffff0096952d8: ldr x8, [x19, #3120]
fffffff0096952dc: mov w9, #0x4f5
fffffff0096952e0: b 0xfffffff009695364
fffffff0096952e4: ldr x8, [x19, #3120]
fffffff0096952e8: mov w9, #0x566
fffffff0096952ec: b 0xfffffff009695364
fffffff0096952f0: ldr x8, [x19, #3120]
fffffff0096952f4: mov w9, #0x56c
fffffff0096952f8: b 0xfffffff009695364
fffffff0096952fc: ldr x8, [x19, #3120]
fffffff009695300: mov w9, #0x5e4
fffffff009695304: b 0xfffffff009695364
fffffff009695308: ldr x8, [x19, #3120]
fffffff00969530c: mov w9, #0x548
fffffff009695310: b 0xfffffff009695364
fffffff009695314: ldr x8, [x19, #3120]
fffffff009695318: mov w9, #0x551
fffffff00969531c: b 0xfffffff009695364
fffffff009695320: ldr x8, [x19, #3120]
fffffff009695324: mov w9, #0x55f
fffffff009695328: b 0xfffffff009695364
fffffff00969532c: ldr x8, [x19, #3120]
fffffff009695330: mov w9, #0x58f
fffffff009695334: b 0xfffffff009695364
fffffff009695338: ldr x8, [x19, #3120]
fffffff00969533c: mov w9, #0x592
fffffff009695340: b 0xfffffff009695364
fffffff009695344: ldr x8, [x19, #3120]
fffffff009695348: mov w9, #0x5a7
fffffff00969534c: b 0xfffffff009695364
fffffff009695350: ldr x8, [x19, #3120]
fffffff009695354: mov w9, #0x594
fffffff009695358: b 0xfffffff009695364
fffffff00969535c: ldr x8, [x19, #3120]
fffffff009695360: mov w9, #0x504
fffffff009695364: adrp x10, 0xfffffff0077b2000
fffffff009695368: add x10, x10, #0xfbc
fffffff00969536c: stp x10, x9, [sp, #8]
fffffff009695370: str x8, [sp]
fffffff009695374: adrp x0, 0xfffffff0077b2000
fffffff009695378: add x0, x0, #0xfa1
fffffff00969537c: bl 0xfffffff0096a3770
fffffff009695380: bl 0xfffffff0096a3058
fffffff009695384: bl 0xfffffff0096a309c
fffffff009695388: bti c
fffffff00969538c: pacibsp
fffffff009695390: sub sp, sp, #0x150
fffffff009695394: stp x28, x27, [sp, #240]
fffffff009695398: stp x26, x25, [sp, #256]
fffffff00969539c: stp x24, x23, [sp, #272]
fffffff0096953a0: stp x22, x21, [sp, #288]
fffffff0096953a4: stp x20, x19, [sp, #304]
fffffff0096953a8: stp x29, x30, [sp, #320]
fffffff0096953ac: add x29, sp, #0x140
fffffff0096953b0: mov x19, x0
fffffff0096953b4: adrp x8, 0xfffffff008099000
fffffff0096953b8: ldr x8, [x8, #1560]
fffffff0096953bc: ldr x8, [x8]
fffffff0096953c0: stur x8, [x29, #-96]
fffffff0096953c4: stur xzr, [x29, #-152]
fffffff0096953c8: movi v0.2d, #0x0
fffffff0096953cc: str q0, [x0, #5344]
fffffff0096953d0: str q0, [x0, #5360]
fffffff0096953d4: str q0, [x0, #5376]
fffffff0096953d8: str q0, [x0, #5392]
fffffff0096953dc: str q0, [x0, #5408]
fffffff0096953e0: str q0, [x0, #5424]
fffffff0096953e4: str q0, [x0, #5440]
fffffff0096953e8: str q0, [x0, #5456]
fffffff0096953ec: str q0, [x0, #5472]
fffffff0096953f0: str q0, [x0, #5488]
fffffff0096953f4: str q0, [x0, #5504]
fffffff0096953f8: str q0, [x0, #5520]
fffffff0096953fc: str q0, [x0, #5536]
fffffff009695400: str q0, [x0, #5552]
fffffff009695404: str q0, [x0, #5568]
fffffff009695408: str q0, [x0, #5584]
fffffff00969540c: str q0, [x0, #5600]
fffffff009695410: str q0, [x0, #5616]
fffffff009695414: str q0, [x0, #5632]
fffffff009695418: str q0, [x0, #5648]
fffffff00969541c: str q0, [x0, #5664]
fffffff009695420: str q0, [x0, #5680]
fffffff009695424: str q0, [x0, #5696]
fffffff009695428: str q0, [x0, #5712]
fffffff00969542c: str q0, [x0, #5728]
fffffff009695430: str q0, [x0, #5744]
fffffff009695434: str q0, [x0, #5760]
fffffff009695438: str q0, [x0, #5776]
fffffff00969543c: mov w8, #0xe
fffffff009695440: str w8, [x0, #2472]
fffffff009695444: adrp x8, 0xfffffff008099000
fffffff009695448: ldr x8, [x8, #1528]
fffffff00969544c: ldr w8, [x8]
fffffff009695450: mov w9, #0x1
fffffff009695454: lsl w8, w9, w8
fffffff009695458: lsr w8, w8, #14
fffffff00969545c: str w8, [x0, #2476]
fffffff009695460: adrp x9, 0xfffffff0077b2000
fffffff009695464: ldr d0, [x9, #3064]
fffffff009695468: str d0, [x0, #2464]
fffffff00969546c: mov w9, #0x800
fffffff009695470: str w9, [x0, #2480]
fffffff009695474: movi v0.2s, #0x4
fffffff009695478: str d0, [x0, #3200]
fffffff00969547c: cmp w8, #0x1
fffffff009695480: b.ne 0xfffffff009696910
fffffff009695484: mov x24, x1
fffffff009695488: ldr x0, [x19, #168]
fffffff00969548c: ldr x16, [x0]
fffffff009695490: mov x17, x0
fffffff009695494: movk x17, #0xcda1, lsl #48
fffffff009695498: autda x16, x17
fffffff00969549c: mov x17, #0x118
fffffff0096954a0: add x16, x16, x17
fffffff0096954a4: ldr x8, [x16]
fffffff0096954a8: adrp x1, 0xfffffff0077b4000
fffffff0096954ac: add x1, x1, #0x34f
fffffff0096954b0: movk x16, #0x37a5, lsl #48
fffffff0096954b4: blraa x8, x16
fffffff0096954b8: adrp x8, 0xfffffff008099000
fffffff0096954bc: ldr x8, [x8, #1544]
fffffff0096954c0: ldr x28, [x8]
fffffff0096954c4: mov x1, x28
fffffff0096954c8: bl 0xfffffff0096a3640
fffffff0096954cc: cbz x0, 0xfffffff009695520
fffffff0096954d0: ldr x16, [x0]
fffffff0096954d4: mov x17, x0
fffffff0096954d8: movk x17, #0xcda1, lsl #48
fffffff0096954dc: autda x16, x17
fffffff0096954e0: ldr x8, [x16, #216]!
fffffff0096954e4: movk x16, #0xd240, lsl #48
fffffff0096954e8: blraa x8, x16
fffffff0096954ec: ldr w8, [x0]
fffffff0096954f0: sub w9, w8, #0x1
fffffff0096954f4: tst w8, w9
fffffff0096954f8: b.ne 0xfffffff009696960
fffffff0096954fc: ldr w9, [x19, #3204]
fffffff009695500: udiv w10, w8, w9
fffffff009695504: msub w9, w10, w9, w8
fffffff009695508: cbnz w9, 0xfffffff00969696c
fffffff00969550c: ldr w9, [x19, #3200]
fffffff009695510: cmp w8, w9
fffffff009695514: csel w8, w8, w9, hi
fffffff009695518: str w8, [x19, #3200]
fffffff00969551c: b 0xfffffff009695524
fffffff009695520: ldr w8, [x19, #3200]
fffffff009695524: cmp w8, #0x4
fffffff009695528: b.cc 0xfffffff0096968d4
fffffff00969552c: sub w9, w8, #0x1
fffffff009695530: and w9, w8, w9
fffffff009695534: cbnz w9, 0xfffffff0096968d4
fffffff009695538: ldr w9, [x19, #2468]
fffffff00969553c: cmp w8, w9
fffffff009695540: b.hi 0xfffffff0096968d4
fffffff009695544: ldr x0, [x19, #168]
fffffff009695548: ldr x16, [x0]
fffffff00969554c: mov x17, x0
fffffff009695550: movk x17, #0xcda1, lsl #48
fffffff009695554: autda x16, x17
fffffff009695558: mov x17, #0x118
fffffff00969555c: add x16, x16, x17
fffffff009695560: ldr x8, [x16]
fffffff009695564: adrp x1, 0xfffffff0077b4000
fffffff009695568: add x1, x1, #0x366
fffffff00969556c: movk x16, #0x37a5, lsl #48
fffffff009695570: blraa x8, x16
fffffff009695574: mov x1, x28
fffffff009695578: bl 0xfffffff0096a3640
fffffff00969557c: cbz x0, 0xfffffff00969691c
fffffff009695580: mov x20, x0
fffffff009695584: ldr x16, [x0]
fffffff009695588: mov x17, x0
fffffff00969558c: movk x17, #0xcda1, lsl #48
fffffff009695590: autda x16, x17
fffffff009695594: ldr x8, [x16, #160]!
fffffff009695598: movk x16, #0xbb9b, lsl #48
fffffff00969559c: blraa x8, x16
fffffff0096955a0: cmp w0, #0x8
fffffff0096955a4: b.ne 0xfffffff009696924
fffffff0096955a8: mov x8, x20
fffffff0096955ac: movk x8, #0xcda1, lsl #48
fffffff0096955b0: ldr x16, [x20]
fffffff0096955b4: autda x16, x8
fffffff0096955b8: ldr x8, [x16, #216]!
fffffff0096955bc: mov x0, x20
fffffff0096955c0: movk x16, #0xd240, lsl #48
fffffff0096955c4: blraa x8, x16
fffffff0096955c8: ldr x8, [x0]
fffffff0096955cc: str x8, [sp, #152]
fffffff0096955d0: lsr x8, x8, #20
fffffff0096955d4: cbz x8, 0xfffffff009696930
fffffff0096955d8: ldr x0, [x19, #168]
fffffff0096955dc: ldr x16, [x0]
fffffff0096955e0: mov x17, x0
fffffff0096955e4: movk x17, #0xcda1, lsl #48
fffffff0096955e8: autda x16, x17
fffffff0096955ec: mov x17, #0x118
fffffff0096955f0: add x16, x16, x17
fffffff0096955f4: ldr x8, [x16]
fffffff0096955f8: adrp x1, 0xfffffff0077b4000
fffffff0096955fc: add x1, x1, #0x391
fffffff009695600: movk x16, #0x37a5, lsl #48
fffffff009695604: blraa x8, x16
fffffff009695608: mov x1, x28
fffffff00969560c: bl 0xfffffff0096a3640
fffffff009695610: cbz x0, 0xfffffff00969693c
fffffff009695614: mov x20, x0
fffffff009695618: ldr x16, [x0]
fffffff00969561c: mov x17, x0
fffffff009695620: movk x17, #0xcda1, lsl #48
fffffff009695624: autda x16, x17
fffffff009695628: ldr x8, [x16, #160]!
fffffff00969562c: movk x16, #0xbb9b, lsl #48
fffffff009695630: blraa x8, x16
fffffff009695634: cmp w0, #0x8
fffffff009695638: b.ne 0xfffffff009696944
fffffff00969563c: mov x8, x20
fffffff009695640: movk x8, #0xcda1, lsl #48
fffffff009695644: mov x21, #0x1
fffffff009695648: movk x21, #0xfff0, lsl #16
fffffff00969564c: movk x21, #0x2ff, lsl #32
fffffff009695650: ldr x16, [x20]
fffffff009695654: autda x16, x8
fffffff009695658: ldr x8, [x16, #216]!
fffffff00969565c: mov x0, x20
fffffff009695660: movk x16, #0xd240, lsl #48
fffffff009695664: blraa x8, x16
fffffff009695668: ldr x8, [x0]
fffffff00969566c: ldr x12, [sp, #152]
fffffff009695670: add x9, x8, x12
fffffff009695674: lsr x10, x8, #40
fffffff009695678: cbz x10, 0xfffffff0096956b0
fffffff00969567c: mov w10, #0x1
fffffff009695680: strb w10, [x19, #3179]
fffffff009695684: add x10, x21, #0x100, lsl #12
fffffff009695688: cmp x12, x10
fffffff00969568c: lsr x10, x8, #42
fffffff009695690: ccmp x10, #0x0, #0x0, cc
fffffff009695694: mov x10, #0x1
fffffff009695698: movk x10, #0x400, lsl #32
fffffff00969569c: ccmp x9, x10, #0x2, eq
fffffff0096956a0: b.cc 0xfffffff0096956d0
fffffff0096956a4: ldr x8, [x19, #3120]
fffffff0096956a8: mov w9, #0xe3d
fffffff0096956ac: b 0xfffffff009696a28
fffffff0096956b0: strb wzr, [x19, #3179]
fffffff0096956b4: mov x10, #0x1
fffffff0096956b8: movk x10, #0x10, lsl #32
fffffff0096956bc: cmp x12, x10
fffffff0096956c0: lsr x11, x8, #36
fffffff0096956c4: ccmp x11, #0x0, #0x0, cc
fffffff0096956c8: ccmp x9, x10, #0x2, eq
fffffff0096956cc: b.cs 0xfffffff009696a08
fffffff0096956d0: lsr x8, x8, #14
fffffff0096956d4: str w8, [x19, #2484]
fffffff0096956d8: lsr x8, x12, #14
fffffff0096956dc: str w8, [x19, #2488]
fffffff0096956e0: ldr x0, [x19, #168]
fffffff0096956e4: ldr x16, [x0]
fffffff0096956e8: mov x17, x0
fffffff0096956ec: movk x17, #0xcda1, lsl #48
fffffff0096956f0: autda x16, x17
fffffff0096956f4: mov x17, #0x118
fffffff0096956f8: add x16, x16, x17
fffffff0096956fc: ldr x8, [x16]
fffffff009695700: adrp x1, 0xfffffff0077b4000
fffffff009695704: add x1, x1, #0x399
fffffff009695708: movk x16, #0x37a5, lsl #48
fffffff00969570c: blraa x8, x16
fffffff009695710: mov x1, x28
fffffff009695714: bl 0xfffffff0096a3640
fffffff009695718: cbz x0, 0xfffffff0096957c4
fffffff00969571c: mov x22, x0
fffffff009695720: ldr x16, [x0]
fffffff009695724: mov x17, x0
fffffff009695728: movk x17, #0xcda1, lsl #48
fffffff00969572c: autda x16, x17
fffffff009695730: ldr x8, [x16, #160]!
fffffff009695734: movk x16, #0xbb9b, lsl #48
fffffff009695738: blraa x8, x16
fffffff00969573c: mov x23, x0
fffffff009695740: ldr x16, [x22]
fffffff009695744: mov x17, x22
fffffff009695748: movk x17, #0xcda1, lsl #48
fffffff00969574c: autda x16, x17
fffffff009695750: ldr x8, [x16, #216]!
fffffff009695754: mov x0, x22
fffffff009695758: movk x16, #0xd240, lsl #48
fffffff00969575c: blraa x8, x16
fffffff009695760: sub w8, w23, #0x4
fffffff009695764: cmp w8, #0xb
fffffff009695768: b.hi 0xfffffff0096968e0
fffffff00969576c: mov x20, x0
fffffff009695770: mov x8, x22
fffffff009695774: movk x8, #0xcda1, lsl #48
fffffff009695778: and w21, w23, #0xc
fffffff00969577c: ldr x16, [x22]
fffffff009695780: autda x16, x8
fffffff009695784: ldr x8, [x16, #160]!
fffffff009695788: mov x0, x22
fffffff00969578c: movk x16, #0xbb9b, lsl #48
fffffff009695790: blraa x8, x16
fffffff009695794: cmp w21, w0
fffffff009695798: b.ne 0xfffffff0096968e0
fffffff00969579c: lsr w8, w23, #2
fffffff0096957a0: ldr w10, [x20]
fffffff0096957a4: str w10, [x19, #2500]
fffffff0096957a8: cmp w8, #0x2
fffffff0096957ac: b.eq 0xfffffff0096957d8
fffffff0096957b0: cmp w8, #0x1
fffffff0096957b4: b.ne 0xfffffff0096957e8
fffffff0096957b8: mov w9, #0x1
fffffff0096957bc: str w9, [x19, #2508]
fffffff0096957c0: b 0xfffffff0096957f4
fffffff0096957c4: mov w8, #0x1
fffffff0096957c8: str w8, [x19, #2500]
fffffff0096957cc: movi v0.2s, #0x1
fffffff0096957d0: str d0, [x19, #2504]
fffffff0096957d4: b 0xfffffff009695830
fffffff0096957d8: mov w8, #0x1
fffffff0096957dc: str w8, [x19, #2508]
fffffff0096957e0: ldr w9, [x20, #4]
fffffff0096957e4: b 0xfffffff0096957f4
fffffff0096957e8: ldr w8, [x20, #4]
fffffff0096957ec: str w8, [x19, #2508]
fffffff0096957f0: ldr w9, [x20, #8]
fffffff0096957f4: str w9, [x19, #2504]
fffffff0096957f8: sub w11, w10, #0x1
fffffff0096957fc: cmp w11, #0x3f
fffffff009695800: b.hi 0xfffffff009696978
fffffff009695804: and w10, w10, w11
fffffff009695808: cbnz w10, 0xfffffff009696978
fffffff00969580c: cmp w9, #0x81
fffffff009695810: b.cc 0xfffffff00969581c
fffffff009695814: mov w9, #0x80
fffffff009695818: str w9, [x19, #2504]
fffffff00969581c: cbnz w8, 0xfffffff009695828
fffffff009695820: mov w8, #0x1
fffffff009695824: str w8, [x19, #2508]
fffffff009695828: cmp w8, w9
fffffff00969582c: b.hi 0xfffffff009696984
fffffff009695830: add x8, x19, #0x9bc
fffffff009695834: movi v0.2d, #0x0
fffffff009695838: str x8, [sp, #136]
fffffff00969583c: str d0, [x8]
fffffff009695840: ldr x0, [x19, #168]
fffffff009695844: ldr x16, [x0]
fffffff009695848: mov x17, x0
fffffff00969584c: movk x17, #0xcda1, lsl #48
fffffff009695850: autda x16, x17
fffffff009695854: mov x17, #0x118
fffffff009695858: add x16, x16, x17
fffffff00969585c: ldr x8, [x16]
fffffff009695860: adrp x1, 0xfffffff0077b4000
fffffff009695864: add x1, x1, #0x3a6
fffffff009695868: movk x16, #0x37a5, lsl #48
fffffff00969586c: blraa x8, x16
fffffff009695870: mov x1, x28
fffffff009695874: bl 0xfffffff0096a3640
fffffff009695878: cbz x0, 0xfffffff009695920
fffffff00969587c: mov x20, x0
fffffff009695880: ldr x16, [x0]
fffffff009695884: mov x17, x0
fffffff009695888: movk x17, #0xcda1, lsl #48
fffffff00969588c: autda x16, x17
fffffff009695890: ldr x8, [x16, #160]!
fffffff009695894: movk x16, #0xbb9b, lsl #48
fffffff009695898: blraa x8, x16
fffffff00969589c: mov x22, x0
fffffff0096958a0: cmp w0, #0x8
fffffff0096958a4: b.eq 0xfffffff0096958b0
fffffff0096958a8: cmp w22, #0x10
fffffff0096958ac: b.ne 0xfffffff009696a14
fffffff0096958b0: mov x8, x20
fffffff0096958b4: movk x8, #0xcda1, lsl #48
fffffff0096958b8: ldr x16, [x20]
fffffff0096958bc: autda x16, x8
fffffff0096958c0: ldr x8, [x16, #216]!
fffffff0096958c4: mov x0, x20
fffffff0096958c8: movk x16, #0xd240, lsl #48
fffffff0096958cc: blraa x8, x16
fffffff0096958d0: ldr x8, [x0]
fffffff0096958d4: lsr x8, x8, #14
fffffff0096958d8: ldr x9, [sp, #136]
fffffff0096958dc: str w8, [x9]
fffffff0096958e0: cmp w22, #0x10
fffffff0096958e4: b.ne 0xfffffff009695920
fffffff0096958e8: ldr x8, [x0, #8]
fffffff0096958ec: cbz x8, 0xfffffff009695920
fffffff0096958f0: stur wzr, [x29, #-144]
fffffff0096958f4: sub x9, x8, #0x1
fffffff0096958f8: tst x8, x9
fffffff0096958fc: b.ne 0xfffffff009696a20
fffffff009695900: sub w20, w8, #0x1
fffffff009695904: sub x0, x29, #0x90
fffffff009695908: mov w1, #0x4
fffffff00969590c: bl 0xfffffff0096a37d0
fffffff009695910: ldur w8, [x29, #-144]
fffffff009695914: and x8, x20, x8
fffffff009695918: lsr x8, x8, #14
fffffff00969591c: str w8, [x19, #2496]
fffffff009695920: ldr w9, [x19, #2500]
fffffff009695924: ldr w8, [x19, #2484]
fffffff009695928: cmp w9, #0x2
fffffff00969592c: b.cc 0xfffffff009695980
fffffff009695930: neg w10, w9
fffffff009695934: udiv w11, w8, w9
fffffff009695938: msub w21, w11, w9, w8
fffffff00969593c: cbz w21, 0xfffffff00969595c
fffffff009695940: add w8, w8, w9
fffffff009695944: sub w8, w8, w21
fffffff009695948: str w8, [x19, #2484]
fffffff00969594c: sub w11, w21, w9
fffffff009695950: ldr w12, [x19, #2488]
fffffff009695954: add w11, w11, w12
fffffff009695958: str w11, [x19, #2488]
fffffff00969595c: sub w9, w9, #0x1
fffffff009695960: dup v0.2s, w9
fffffff009695964: ldr x9, [sp, #136]
fffffff009695968: ldr d1, [x9]
fffffff00969596c: add v0.2s, v1.2s, v0.2s
fffffff009695970: dup v1.2s, w10
fffffff009695974: and v0.8b, v0.8b, v1.8b
fffffff009695978: str d0, [x9]
fffffff00969597c: b 0xfffffff009695984
fffffff009695980: mov x21, #0x0
fffffff009695984: str w8, [x24, #2396]
fffffff009695988: ldr w9, [x19, #2488]
fffffff00969598c: add w8, w9, w8
fffffff009695990: str w8, [x24, #2392]
fffffff009695994: ldr x0, [x19, #168]
fffffff009695998: ldr x16, [x0]
fffffff00969599c: mov x17, x0
fffffff0096959a0: movk x17, #0xcda1, lsl #48
fffffff0096959a4: autda x16, x17
fffffff0096959a8: mov x17, #0x118
fffffff0096959ac: add x16, x16, x17
fffffff0096959b0: ldr x8, [x16]
fffffff0096959b4: adrp x1, 0xfffffff0077b4000
fffffff0096959b8: add x1, x1, #0x3b0
fffffff0096959bc: movk x16, #0x37a5, lsl #48
fffffff0096959c0: blraa x8, x16
fffffff0096959c4: mov x1, x28
fffffff0096959c8: bl 0xfffffff0096a3640
fffffff0096959cc: cbz x0, 0xfffffff009695a34
fffffff0096959d0: mov x20, x0
fffffff0096959d4: ldr x16, [x0]
fffffff0096959d8: mov x17, x0
fffffff0096959dc: movk x17, #0xcda1, lsl #48
fffffff0096959e0: autda x16, x17
fffffff0096959e4: ldr x8, [x16, #160]!
fffffff0096959e8: movk x16, #0xbb9b, lsl #48
fffffff0096959ec: blraa x8, x16
fffffff0096959f0: cmp w0, #0x3
fffffff0096959f4: b.ls 0xfffffff009696990
fffffff0096959f8: mov x8, x20
fffffff0096959fc: movk x8, #0xcda1, lsl #48
fffffff009695a00: ldr x16, [x20]
fffffff009695a04: autda x16, x8
fffffff009695a08: ldr x8, [x16, #216]!
fffffff009695a0c: mov x0, x20
fffffff009695a10: movk x16, #0xd240, lsl #48
fffffff009695a14: blraa x8, x16
fffffff009695a18: ldr w8, [x0]
fffffff009695a1c: str w8, [x19, #2460]
fffffff009695a20: cmp w8, #0x101
fffffff009695a24: b.cc 0xfffffff009695a3c
fffffff009695a28: ldr x8, [x19, #3120]
fffffff009695a2c: mov w9, #0xeb8
fffffff009695a30: b 0xfffffff009696a28
fffffff009695a34: mov w8, #0x10
fffffff009695a38: str w8, [x19, #2460]
fffffff009695a3c: str w8, [x24, #2400]
fffffff009695a40: add w9, w8, #0x1f
fffffff009695a44: lsr w9, w9, #5
fffffff009695a48: str w9, [x19, #3144]
fffffff009695a4c: lsl w1, w8, #5
fffffff009695a50: adrp x0, 0xfffffff008099000
fffffff009695a54: add x0, x0, #0x1e8
fffffff009695a58: bl 0xfffffff0096a3590
fffffff009695a5c: str x0, [x19, #3232]
fffffff009695a60: cbz x0, 0xfffffff009696950
fffffff009695a64: str x21, [sp, #96]
fffffff009695a68: str x24, [sp, #160]
fffffff009695a6c: ldrb w8, [x24, #2427]
fffffff009695a70: tbz w8, #0, 0xfffffff009695ab0
fffffff009695a74: ldr w8, [x19, #2460]
fffffff009695a78: cmp w8, #0x2
fffffff009695a7c: b.cc 0xfffffff009695ab0
fffffff009695a80: add x9, x19, #0x8c0
fffffff009695a84: mov w10, #0x1
fffffff009695a88: mov w11, #0x1
fffffff009695a8c: lsr x12, x11, #3
fffffff009695a90: and x12, x12, #0x1ffffffffffffff8
fffffff009695a94: ldr x13, [x9, x12]
fffffff009695a98: lsl x14, x10, x11
fffffff009695a9c: orr x13, x13, x14
fffffff009695aa0: str x13, [x9, x12]
fffffff009695aa4: add x11, x11, #0x1
fffffff009695aa8: cmp x8, x11
fffffff009695aac: b.ne 0xfffffff009695a8c
fffffff009695ab0: ldr x0, [x19, #168]
fffffff009695ab4: ldr x16, [x0]
fffffff009695ab8: mov x17, x0
fffffff009695abc: movk x17, #0xcda1, lsl #48
fffffff009695ac0: autda x16, x17
fffffff009695ac4: mov x17, #0x118
fffffff009695ac8: add x16, x16, x17
fffffff009695acc: ldr x8, [x16]
fffffff009695ad0: adrp x1, 0xfffffff0077b4000
fffffff009695ad4: add x1, x1, #0x3d1
fffffff009695ad8: movk x16, #0x37a5, lsl #48
fffffff009695adc: blraa x8, x16
fffffff009695ae0: mov x1, x28
fffffff009695ae4: bl 0xfffffff0096a3640
fffffff009695ae8: cbz x0, 0xfffffff009695be8
fffffff009695aec: ldr x8, [sp, #160]
fffffff009695af0: ldrb w8, [x8, #2427]
fffffff009695af4: tbnz w8, #0, 0xfffffff00969699c
fffffff009695af8: mov x20, x0
fffffff009695afc: ldr x16, [x0]
fffffff009695b00: mov x17, x0
fffffff009695b04: movk x17, #0xcda1, lsl #48
fffffff009695b08: autda x16, x17
fffffff009695b0c: ldr x8, [x16, #160]!
fffffff009695b10: movk x16, #0xbb9b, lsl #48
fffffff009695b14: blraa x8, x16
fffffff009695b18: mov w8, w0
fffffff009695b1c: stur x8, [x29, #-152]
fffffff009695b20: tst x8, #0x3
fffffff009695b24: b.ne 0xfffffff0096969a8
fffffff009695b28: mov x22, x0
fffffff009695b2c: mov x8, x20
fffffff009695b30: movk x8, #0xcda1, lsl #48
fffffff009695b34: ldr x16, [x20]
fffffff009695b38: autda x16, x8
fffffff009695b3c: ldr x8, [x16, #216]!
fffffff009695b40: mov x0, x20
fffffff009695b44: movk x16, #0xd240, lsl #48
fffffff009695b48: blraa x8, x16
fffffff009695b4c: cbz w22, 0xfffffff009695be8
fffffff009695b50: mov x20, x0
fffffff009695b54: mov w23, #0x0
fffffff009695b58: lsr w24, w22, #1
fffffff009695b5c: ldr x8, [sp, #160]
fffffff009695b60: add x21, x8, #0xc8
fffffff009695b64: mov w26, #0x1
fffffff009695b68: adrp x22, 0xfffffff008098000
fffffff009695b6c: add x22, x22, #0xe58
fffffff009695b70: ldrb w25, [x20]
fffffff009695b74: ldrb w8, [x20, #1]
fffffff009695b78: orr w9, w25, w8
fffffff009695b7c: tst w9, #0xff
fffffff009695b80: b.eq 0xfffffff009695bd8
fffffff009695b84: and w27, w8, #0xff
fffffff009695b88: ldr w9, [x19, #2460]
fffffff009695b8c: cmp w9, w25
fffffff009695b90: ccmp w9, w27, #0x0, hi
fffffff009695b94: b.hi 0xfffffff009695bb0
fffffff009695b98: ldrb w9, [x19, #3281]
fffffff009695b9c: tbz w9, #0, 0xfffffff009696848
fffffff009695ba0: ldr w9, [x19, #3284]
fffffff009695ba4: cmp w9, w25
fffffff009695ba8: ccmp w9, w27, #0x0, hi
fffffff009695bac: b.ls 0xfffffff009696848
fffffff009695bb0: ldr x9, [x21, w25, uxtw #3]
fffffff009695bb4: cbnz x9, 0xfffffff009696854
fffffff009695bb8: and x8, x8, #0xff
fffffff009695bbc: ldr x9, [x21, x8, lsl #3]
fffffff009695bc0: cbnz x9, 0xfffffff009696884
fffffff009695bc4: mov x0, x22
fffffff009695bc8: bl 0xfffffff0096a3580
fffffff009695bcc: strb w26, [x0, #42]
fffffff009695bd0: strb w27, [x0, #43]
fffffff009695bd4: str x0, [x21, w25, uxtw #3]
fffffff009695bd8: add x20, x20, #0x2
fffffff009695bdc: add w23, w23, #0x1
fffffff009695be0: cmp w24, w23
fffffff009695be4: b.hi 0xfffffff009695b70
fffffff009695be8: ldr x0, [x19, #168]
fffffff009695bec: ldr x16, [x0]
fffffff009695bf0: mov x17, x0
fffffff009695bf4: movk x17, #0xcda1, lsl #48
fffffff009695bf8: autda x16, x17
fffffff009695bfc: mov x17, #0x118
fffffff009695c00: add x16, x16, x17
fffffff009695c04: ldr x8, [x16]
fffffff009695c08: adrp x1, 0xfffffff0077b4000
fffffff009695c0c: add x1, x1, #0x41e
fffffff009695c10: movk x16, #0x37a5, lsl #48
fffffff009695c14: blraa x8, x16
fffffff009695c18: cmp x0, #0x0
fffffff009695c1c: cset w8, ne
fffffff009695c20: ldr x26, [sp, #160]
fffffff009695c24: strb w8, [x26, #2440]
fffffff009695c28: ldr x0, [x19, #168]
fffffff009695c2c: mov x17, x0
fffffff009695c30: ldr x16, [x0]
fffffff009695c34: movk x17, #0xcda1, lsl #48
fffffff009695c38: autda x16, x17
fffffff009695c3c: mov x17, x16
fffffff009695c40: xpacd x17
fffffff009695c44: cmp x16, x17
fffffff009695c48: b.eq 0xfffffff009695c50
fffffff009695c4c: brk #0xc472
fffffff009695c50: add x8, x16, #0x118
fffffff009695c54: ldr x9, [x16, #280]
fffffff009695c58: adrp x1, 0xfffffff0077b4000
fffffff009695c5c: add x1, x1, #0x430
fffffff009695c60: mov x17, x8
fffffff009695c64: movk x17, #0x37a5, lsl #48
fffffff009695c68: blraa x9, x17
fffffff009695c6c: mov x1, x28
fffffff009695c70: bl 0xfffffff0096a3640
fffffff009695c74: mov x20, x0
fffffff009695c78: cbz x0, 0xfffffff009695d34
fffffff009695c7c: ldr x16, [x20]
fffffff009695c80: mov x17, x20
fffffff009695c84: movk x17, #0xcda1, lsl #48
fffffff009695c88: autda x16, x17
fffffff009695c8c: ldr x8, [x16, #160]!
fffffff009695c90: mov x0, x20
fffffff009695c94: movk x16, #0xbb9b, lsl #48
fffffff009695c98: blraa x8, x16
fffffff009695c9c: mov w8, w0
fffffff009695ca0: stur x8, [x29, #-152]
fffffff009695ca4: cmp w0, #0x404
fffffff009695ca8: b.cs 0xfffffff0096969b4
fffffff009695cac: and w8, w0, #0x3
fffffff009695cb0: cmp w0, #0x4
fffffff009695cb4: ccmp w8, #0x0, #0x0, cs
fffffff009695cb8: b.ne 0xfffffff0096968ec
fffffff009695cbc: lsr w21, w0, #2
fffffff009695cc0: ldr w8, [x19, #2460]
fffffff009695cc4: cmp w21, w8
fffffff009695cc8: b.hi 0xfffffff0096968ec
fffffff009695ccc: mov x8, x20
fffffff009695cd0: movk x8, #0xcda1, lsl #48
fffffff009695cd4: ldr x16, [x20]
fffffff009695cd8: autda x16, x8
fffffff009695cdc: ldr x8, [x16, #216]!
fffffff009695ce0: mov x0, x20
fffffff009695ce4: movk x16, #0xd240, lsl #48
fffffff009695ce8: blraa x8, x16
fffffff009695cec: mov x8, #0x0
fffffff009695cf0: add x9, x19, #0x8e0
fffffff009695cf4: mov w10, #0x1
fffffff009695cf8: ldr w11, [x0, x8, lsl #2]
fffffff009695cfc: cmp w11, #0xff
fffffff009695d00: b.hi 0xfffffff009696764
fffffff009695d04: ldr w12, [x19, #2460]
fffffff009695d08: cmp w11, w12
fffffff009695d0c: b.cs 0xfffffff009696764
fffffff009695d10: lsr x12, x11, #3
fffffff009695d14: and x12, x12, #0x1ffffff8
fffffff009695d18: ldr x13, [x9, x12]
fffffff009695d1c: lsl x11, x10, x11
fffffff009695d20: orr x11, x13, x11
fffffff009695d24: str x11, [x9, x12]
fffffff009695d28: add x8, x8, #0x1
fffffff009695d2c: subs x21, x21, #0x1
fffffff009695d30: b.ne 0xfffffff009695cf8
fffffff009695d34: add x8, x26, #0x8c8
fffffff009695d38: ldr q0, [x19, #2272]
fffffff009695d3c: ldr q1, [x19, #2288]
fffffff009695d40: stp q0, q1, [x8]
fffffff009695d44: ldr x0, [x19, #168]
fffffff009695d48: ldr x16, [x0]
fffffff009695d4c: mov x17, x0
fffffff009695d50: movk x17, #0xcda1, lsl #48
fffffff009695d54: autda x16, x17
fffffff009695d58: mov x17, x16
fffffff009695d5c: xpacd x17
fffffff009695d60: cmp x16, x17
fffffff009695d64: b.eq 0xfffffff009695d6c
fffffff009695d68: brk #0xc472
fffffff009695d6c: add x8, x16, #0x118
fffffff009695d70: ldr x9, [x16, #280]
fffffff009695d74: adrp x1, 0xfffffff0077b4000
fffffff009695d78: add x1, x1, #0x43c
fffffff009695d7c: mov x17, x8
fffffff009695d80: movk x17, #0x37a5, lsl #48
fffffff009695d84: blraa x9, x17
fffffff009695d88: mov x1, x28
fffffff009695d8c: bl 0xfffffff0096a3640
fffffff009695d90: cbz x0, 0xfffffff009695e20
fffffff009695d94: mov x22, x0
fffffff009695d98: ldr x16, [x0]
fffffff009695d9c: mov x17, x0
fffffff009695da0: movk x17, #0xcda1, lsl #48
fffffff009695da4: autda x16, x17
fffffff009695da8: ldr x8, [x16, #160]!
fffffff009695dac: movk x16, #0xbb9b, lsl #48
fffffff009695db0: blraa x8, x16
fffffff009695db4: mov w8, w0
fffffff009695db8: stur x8, [x29, #-152]
fffffff009695dbc: cmp w0, #0x404
fffffff009695dc0: b.cs 0xfffffff0096969c0
fffffff009695dc4: cmp w0, #0x3
fffffff009695dc8: cset w8, hi
fffffff009695dcc: tst w0, #0x3
fffffff009695dd0: b.ne 0xfffffff0096968f8
fffffff009695dd4: ldrb w9, [x26, #2427]
fffffff009695dd8: orr w8, w8, w9
fffffff009695ddc: tbz w8, #0, 0xfffffff0096968f8
fffffff009695de0: lsr w21, w0, #2
fffffff009695de4: ldr w8, [x19, #2460]
fffffff009695de8: cmp w21, w8
fffffff009695dec: b.hi 0xfffffff0096968f8
fffffff009695df0: cmp w0, #0x4
fffffff009695df4: b.cc 0xfffffff009695e40
fffffff009695df8: mov x8, x22
fffffff009695dfc: movk x8, #0xcda1, lsl #48
fffffff009695e00: ldr x16, [x22]
fffffff009695e04: autda x16, x8
fffffff009695e08: ldr x8, [x16, #216]!
fffffff009695e0c: mov x0, x22
fffffff009695e10: movk x16, #0xd240, lsl #48
fffffff009695e14: blraa x8, x16
fffffff009695e18: str x0, [sp, #128]
fffffff009695e1c: b 0xfffffff009695e48
fffffff009695e20: ldrb w8, [x26, #2440]
fffffff009695e24: tbz w8, #0, 0xfffffff009695e38
fffffff009695e28: cbnz x20, 0xfffffff009695e40
fffffff009695e2c: ldr x8, [x19, #3120]
fffffff009695e30: mov w9, #0xf1d
fffffff009695e34: b 0xfffffff009696a28
fffffff009695e38: ldrb w8, [x26, #2427]
fffffff009695e3c: tbz w8, #0, 0xfffffff009696a44
fffffff009695e40: mov w21, #0x0
fffffff009695e44: str xzr, [sp, #128]
fffffff009695e48: ldr x0, [x19, #168]
fffffff009695e4c: ldr x16, [x0]
fffffff009695e50: mov x17, x0
fffffff009695e54: movk x17, #0xcda1, lsl #48
fffffff009695e58: autda x16, x17
fffffff009695e5c: mov x17, #0x118
fffffff009695e60: add x16, x16, x17
fffffff009695e64: ldr x8, [x16]
fffffff009695e68: adrp x1, 0xfffffff0077b4000
fffffff009695e6c: add x1, x1, #0x463
fffffff009695e70: movk x16, #0x37a5, lsl #48
fffffff009695e74: blraa x8, x16
fffffff009695e78: mov x1, x28
fffffff009695e7c: bl 0xfffffff0096a3640
fffffff009695e80: cbz x0, 0xfffffff009695ee8
fffffff009695e84: mov x20, x0
fffffff009695e88: ldr x16, [x0]
fffffff009695e8c: mov x17, x0
fffffff009695e90: movk x17, #0xcda1, lsl #48
fffffff009695e94: autda x16, x17
fffffff009695e98: ldr x8, [x16, #160]!
fffffff009695e9c: movk x16, #0xbb9b, lsl #48
fffffff009695ea0: blraa x8, x16
fffffff009695ea4: cmp w0, #0x3
fffffff009695ea8: b.ls 0xfffffff0096969cc
fffffff009695eac: mov x8, x20
fffffff009695eb0: movk x8, #0xcda1, lsl #48
fffffff009695eb4: ldr x16, [x20]
fffffff009695eb8: autda x16, x8
fffffff009695ebc: ldr x8, [x16, #216]!
fffffff009695ec0: mov x0, x20
fffffff009695ec4: movk x16, #0xd240, lsl #48
fffffff009695ec8: blraa x8, x16
fffffff009695ecc: ldr w8, [x0]
fffffff009695ed0: str w8, [x26, #2404]
fffffff009695ed4: cmp w8, #0x100
fffffff009695ed8: b.cc 0xfffffff009695ef4
fffffff009695edc: ldr x8, [x19, #3120]
fffffff009695ee0: mov w9, #0xf26
fffffff009695ee4: b 0xfffffff009696a28
fffffff009695ee8: ldr w8, [x26, #2400]
fffffff009695eec: add w8, w8, #0x1
fffffff009695ef0: str w8, [x26, #2404]
fffffff009695ef4: ldr x0, [x19, #168]
fffffff009695ef8: ldr x16, [x0]
fffffff009695efc: mov x17, x0
fffffff009695f00: movk x17, #0xcda1, lsl #48
fffffff009695f04: autda x16, x17
fffffff009695f08: mov x17, #0x118
fffffff009695f0c: add x16, x16, x17
fffffff009695f10: ldr x8, [x16]
fffffff009695f14: adrp x1, 0xfffffff0077b4000
fffffff009695f18: add x1, x1, #0x46d
fffffff009695f1c: movk x16, #0x37a5, lsl #48
fffffff009695f20: blraa x8, x16
fffffff009695f24: mov x1, x28
fffffff009695f28: bl 0xfffffff0096a3640
fffffff009695f2c: cbz x0, 0xfffffff009695f94
fffffff009695f30: mov x20, x0
fffffff009695f34: ldr x16, [x0]
fffffff009695f38: mov x17, x0
fffffff009695f3c: movk x17, #0xcda1, lsl #48
fffffff009695f40: autda x16, x17
fffffff009695f44: ldr x8, [x16, #160]!
fffffff009695f48: movk x16, #0xbb9b, lsl #48
fffffff009695f4c: blraa x8, x16
fffffff009695f50: cmp w0, #0x3
fffffff009695f54: b.ls 0xfffffff0096969d8
fffffff009695f58: mov x8, x20
fffffff009695f5c: movk x8, #0xcda1, lsl #48
fffffff009695f60: ldr x16, [x20]
fffffff009695f64: autda x16, x8
fffffff009695f68: ldr x8, [x16, #216]!
fffffff009695f6c: mov x0, x20
fffffff009695f70: movk x16, #0xd240, lsl #48
fffffff009695f74: blraa x8, x16
fffffff009695f78: ldr w8, [x0]
fffffff009695f7c: str w8, [x26, #2408]
fffffff009695f80: cmp w8, #0x100
fffffff009695f84: b.cc 0xfffffff009695fa0
fffffff009695f88: ldr x8, [x19, #3120]
fffffff009695f8c: mov w9, #0xf2d
fffffff009695f90: b 0xfffffff009696a28
fffffff009695f94: ldr w8, [x26, #2400]
fffffff009695f98: add w8, w8, #0x1
fffffff009695f9c: str w8, [x26, #2408]
fffffff009695fa0: ldr x0, [x19, #168]
fffffff009695fa4: ldr x16, [x0]
fffffff009695fa8: mov x17, x0
fffffff009695fac: movk x17, #0xcda1, lsl #48
fffffff009695fb0: autda x16, x17
fffffff009695fb4: mov x17, #0x118
fffffff009695fb8: add x16, x16, x17
fffffff009695fbc: ldr x8, [x16]
fffffff009695fc0: adrp x1, 0xfffffff0077b4000
fffffff009695fc4: add x1, x1, #0x475
fffffff009695fc8: movk x16, #0x37a5, lsl #48
fffffff009695fcc: blraa x8, x16
fffffff009695fd0: mov x1, x28
fffffff009695fd4: bl 0xfffffff0096a3640
fffffff009695fd8: str x28, [sp, #80]
fffffff009695fdc: cbz x0, 0xfffffff009696040
fffffff009695fe0: mov x20, x0
fffffff009695fe4: ldr x16, [x0]
fffffff009695fe8: mov x17, x0
fffffff009695fec: movk x17, #0xcda1, lsl #48
fffffff009695ff0: autda x16, x17
fffffff009695ff4: ldr x8, [x16, #160]!
fffffff009695ff8: movk x16, #0xbb9b, lsl #48
fffffff009695ffc: blraa x8, x16
fffffff009696000: cmp w0, #0x3
fffffff009696004: b.ls 0xfffffff0096969e4
fffffff009696008: mov x8, x20
fffffff00969600c: movk x8, #0xcda1, lsl #48
fffffff009696010: ldr x16, [x20]
fffffff009696014: autda x16, x8
fffffff009696018: ldr x8, [x16, #216]!
fffffff00969601c: mov x0, x20
fffffff009696020: movk x16, #0xd240, lsl #48
fffffff009696024: blraa x8, x16
fffffff009696028: ldr w8, [x0]
fffffff00969602c: str w8, [x26, #2412]
fffffff009696030: cmp w8, #0x100
fffffff009696034: b.cs 0xfffffff0096969f0
fffffff009696038: cbnz w21, 0xfffffff009696050
fffffff00969603c: b 0xfffffff0096963e8
fffffff009696040: ldr w8, [x26, #2400]
fffffff009696044: add w8, w8, #0x1
fffffff009696048: str w8, [x26, #2412]
fffffff00969604c: cbz w21, 0xfffffff0096963e8
fffffff009696050: mov x27, #0x0
fffffff009696054: add x9, x26, #0xc8
fffffff009696058: add x8, x19, #0x8c0
fffffff00969605c: str x8, [sp, #88]
fffffff009696060: add x8, x19, #0x940
fffffff009696064: stp x8, x9, [sp, #112]
fffffff009696068: add x8, x19, #0x900
fffffff00969606c: str x8, [sp, #144]
fffffff009696070: add x8, x19, #0xcd8
fffffff009696074: str x8, [sp, #104]
fffffff009696078: mov w28, w21
fffffff00969607c: ldr x8, [sp, #128]
fffffff009696080: ldr w24, [x8, x27, lsl #2]
fffffff009696084: cmp w24, #0xff
fffffff009696088: b.hi 0xfffffff009696770
fffffff00969608c: ldr w8, [x19, #2460]
fffffff009696090: cmp w24, w8
fffffff009696094: b.cs 0xfffffff009696770
fffffff009696098: lsl x21, x24, #3
fffffff00969609c: ldr x8, [sp, #120]
fffffff0096960a0: cmp x21, w21, sxtw
fffffff0096960a4: add x25, x8, w21, sxtw
fffffff0096960a8: add x16, x8, x21
fffffff0096960ac: movk x16, #0x2bad, lsl #48
fffffff0096960b0: csel x25, x25, x16, eq
fffffff0096960b4: ldr x8, [x25]
fffffff0096960b8: cbnz x8, 0xfffffff0096967a0
fffffff0096960bc: ldrb w8, [x26, #2427]
fffffff0096960c0: tbz w8, #0, 0xfffffff0096960d8
fffffff0096960c4: cbz w24, 0xfffffff009696810
fffffff0096960c8: mov w8, #0x1
fffffff0096960cc: lsl x20, x8, x24
fffffff0096960d0: lsr x22, x24, #6
fffffff0096960d4: b 0xfffffff0096960f4
fffffff0096960d8: mov w8, #0x1
fffffff0096960dc: lsl x20, x8, x24
fffffff0096960e0: lsr x22, x24, #6
fffffff0096960e4: ldr x9, [sp, #88]
fffffff0096960e8: ldr x8, [x9, x22, lsl #3]
fffffff0096960ec: orr x8, x8, x20
fffffff0096960f0: str x8, [x9, x22, lsl #3]
fffffff0096960f4: ldr x9, [sp, #112]
fffffff0096960f8: ldr x8, [x9, x22, lsl #3]
fffffff0096960fc: orr x8, x8, x20
fffffff009696100: str x8, [x9, x22, lsl #3]
fffffff009696104: adrp x0, 0xfffffff008098000
fffffff009696108: add x0, x0, #0xe98
fffffff00969610c: bl 0xfffffff0096a3580
fffffff009696110: mov x23, x0
fffffff009696114: str x0, [x25]
fffffff009696118: mov x0, x19
fffffff00969611c: adrp x1, 0xfffffff0077b4000
fffffff009696120: add x1, x1, #0x4c8
fffffff009696124: mov x2, x24
fffffff009696128: mov x3, #0x0
fffffff00969612c: bl 0xfffffff00969a0fc
fffffff009696130: cbz x0, 0xfffffff009696144
fffffff009696134: ldrb w8, [x26, #2427]
fffffff009696138: tbnz w8, #0, 0xfffffff0096967f8
fffffff00969613c: mov w8, #0x1
fffffff009696140: strb w8, [x23, #41]
fffffff009696144: mov w8, #0x8
fffffff009696148: stur x8, [x29, #-152]
fffffff00969614c: sub x3, x29, #0x98
fffffff009696150: mov x0, x19
fffffff009696154: adrp x1, 0xfffffff0077b3000
fffffff009696158: add x1, x1, #0x3a5
fffffff00969615c: mov x2, x24
fffffff009696160: bl 0xfffffff00969a0fc
fffffff009696164: cbz x0, 0xfffffff0096961c8
fffffff009696168: cmp w24, #0x20
fffffff00969616c: b.cc 0xfffffff009696180
fffffff009696170: ldrb w8, [x26, #2427]
fffffff009696174: tbz w8, #0, 0xfffffff009696180
fffffff009696178: ldrb w8, [x19, #3179]
fffffff00969617c: tbz w8, #0, 0xfffffff0096968bc
fffffff009696180: mov w8, #0x1
fffffff009696184: strb w8, [x23, #40]
fffffff009696188: ldr x9, [sp, #144]
fffffff00969618c: ldr x8, [x9, x22, lsl #3]
fffffff009696190: orr x8, x8, x20
fffffff009696194: str x8, [x9, x22, lsl #3]
fffffff009696198: ldur x8, [x29, #-152]
fffffff00969619c: cmp x8, #0x8
fffffff0096961a0: b.ne 0xfffffff0096961c8
fffffff0096961a4: ldr x16, [x0]
fffffff0096961a8: mov x17, x0
fffffff0096961ac: movk x17, #0xcda1, lsl #48
fffffff0096961b0: autda x16, x17
fffffff0096961b4: ldr x8, [x16, #216]!
fffffff0096961b8: movk x16, #0xd240, lsl #48
fffffff0096961bc: blraa x8, x16
fffffff0096961c0: ldr x8, [x0]
fffffff0096961c4: str x8, [x23, #24]
fffffff0096961c8: mov x0, x19
fffffff0096961cc: adrp x1, 0xfffffff0077b3000
fffffff0096961d0: add x1, x1, #0x62e
fffffff0096961d4: mov x2, x24
fffffff0096961d8: mov x3, #0x0
fffffff0096961dc: bl 0xfffffff00969a0fc
fffffff0096961e0: cbz x0, 0xfffffff0096961f4
fffffff0096961e4: ldrb w8, [x26, #2428]
fffffff0096961e8: tbnz w8, #0, 0xfffffff009696804
fffffff0096961ec: mov w8, #0x1
fffffff0096961f0: strb w8, [x23, #44]
fffffff0096961f4: ldr w25, [x19, #2484]
fffffff0096961f8: str w25, [x23, #36]
fffffff0096961fc: ldr w26, [x19, #2488]
fffffff009696200: add w8, w26, w25
fffffff009696204: str w8, [x23, #32]
fffffff009696208: mov w8, #0x8
fffffff00969620c: stur x8, [x29, #-152]
fffffff009696210: sub x3, x29, #0x98
fffffff009696214: mov x0, x19
fffffff009696218: adrp x1, 0xfffffff0077b4000
fffffff00969621c: add x1, x1, #0x391
fffffff009696220: mov x2, x24
fffffff009696224: bl 0xfffffff00969a0fc
fffffff009696228: cbz x0, 0xfffffff00969625c
fffffff00969622c: ldur x8, [x29, #-152]
fffffff009696230: cmp x8, #0x8
fffffff009696234: b.ne 0xfffffff0096967ec
fffffff009696238: ldr x16, [x0]
fffffff00969623c: mov x17, x0
fffffff009696240: movk x17, #0xcda1, lsl #48
fffffff009696244: autda x16, x17
fffffff009696248: ldr x8, [x16, #216]!
fffffff00969624c: movk x16, #0xd240, lsl #48
fffffff009696250: blraa x8, x16
fffffff009696254: ldr x8, [x0]
fffffff009696258: lsr x25, x8, #14
fffffff00969625c: mov w8, #0x8
fffffff009696260: stur x8, [x29, #-152]
fffffff009696264: sub x3, x29, #0x98
fffffff009696268: mov x0, x19
fffffff00969626c: adrp x1, 0xfffffff0077b4000
fffffff009696270: add x1, x1, #0x366
fffffff009696274: mov x2, x24
fffffff009696278: bl 0xfffffff00969a0fc
fffffff00969627c: cbz x0, 0xfffffff0096962b4
fffffff009696280: ldur x8, [x29, #-152]
fffffff009696284: cmp x8, #0x8
fffffff009696288: b.ne 0xfffffff0096967e0
fffffff00969628c: ldr x16, [x0]
fffffff009696290: mov x17, x0
fffffff009696294: movk x17, #0xcda1, lsl #48
fffffff009696298: autda x16, x17
fffffff00969629c: ldr x8, [x16, #216]!
fffffff0096962a0: movk x16, #0xd240, lsl #48
fffffff0096962a4: blraa x8, x16
fffffff0096962a8: ldr x11, [x0]
fffffff0096962ac: lsr x26, x11, #14
fffffff0096962b0: b 0xfffffff0096962b8
fffffff0096962b4: ldr x11, [sp, #152]
fffffff0096962b8: ldr w8, [x19, #2484]
fffffff0096962bc: cmp w25, w8
fffffff0096962c0: b.ne 0xfffffff0096962d8
fffffff0096962c4: ldr w9, [x19, #2488]
fffffff0096962c8: cmp w26, w9
fffffff0096962cc: b.ne 0xfffffff0096962d8
fffffff0096962d0: ldr w9, [x23, #32]
fffffff0096962d4: b 0xfffffff009696370
fffffff0096962d8: ldrb w9, [x19, #3179]
fffffff0096962dc: tbz w9, #0, 0xfffffff0096967d8
fffffff0096962e0: ldr x9, [sp, #160]
fffffff0096962e4: ldrb w9, [x9, #2427]
fffffff0096962e8: tbnz w9, #0, 0xfffffff009696758
fffffff0096962ec: ldr x9, [sp, #144]
fffffff0096962f0: ldr x9, [x9, x22, lsl #3]
fffffff0096962f4: tst x9, x20
fffffff0096962f8: b.ne 0xfffffff009696758
fffffff0096962fc: ldrb w9, [x23, #42]
fffffff009696300: cbnz w9, 0xfffffff009696758
fffffff009696304: cmp w25, w8
fffffff009696308: b.cc 0xfffffff009696750
fffffff00969630c: ldr w9, [x19, #2488]
fffffff009696310: cmp w26, w9
fffffff009696314: b.hi 0xfffffff009696750
fffffff009696318: add w10, w26, w25
fffffff00969631c: add w9, w9, w8
fffffff009696320: cmp w10, w9
fffffff009696324: b.hi 0xfffffff009696750
fffffff009696328: sub x9, x11, #0x100, lsl #12
fffffff00969632c: mov x10, #0x1
fffffff009696330: movk x10, #0xfff0, lsl #16
fffffff009696334: movk x10, #0x2ff, lsl #32
fffffff009696338: cmp x9, x10
fffffff00969633c: b.cs 0xfffffff0096967cc
fffffff009696340: ldr w9, [x19, #2500]
fffffff009696344: ldr x12, [sp, #96]
fffffff009696348: sub w10, w12, w9
fffffff00969634c: cmp w9, #0x1
fffffff009696350: ccmp x12, #0x0, #0x4, hi
fffffff009696354: csel w9, w10, wzr, ne
fffffff009696358: add w26, w9, w26
fffffff00969635c: add w9, w26, w25
fffffff009696360: stp w9, w25, [x23, #32]
fffffff009696364: ldr w10, [x19, #2440]
fffffff009696368: orr w10, w10, #0x40000000
fffffff00969636c: str w10, [x19, #2440]
fffffff009696370: str x11, [sp, #152]
fffffff009696374: lsr w8, w8, #26
fffffff009696378: cmp w8, #0x0
fffffff00969637c: mov w8, #0x400000
fffffff009696380: mov w10, #0x10000000
fffffff009696384: csel w8, w10, w8, ne
fffffff009696388: cmp w9, w8
fffffff00969638c: b.hi 0xfffffff009696744
fffffff009696390: ldr x9, [sp, #136]
fffffff009696394: ldr w9, [x9]
fffffff009696398: add w9, w9, w26
fffffff00969639c: cmp w9, w8
fffffff0096963a0: b.hi 0xfffffff009696744
fffffff0096963a4: ldr w8, [x19, #2496]
fffffff0096963a8: cmp w26, w8, lsl #1
fffffff0096963ac: b.cc 0xfffffff009696744
fffffff0096963b0: adrp x0, 0xfffffff008098000
fffffff0096963b4: add x0, x0, #0xed8
fffffff0096963b8: bl 0xfffffff0096a3580
fffffff0096963bc: ldr x9, [sp, #104]
fffffff0096963c0: cmp x21, w21, sxtw
fffffff0096963c4: add x8, x9, w21, sxtw
fffffff0096963c8: add x16, x9, x21
fffffff0096963cc: movk x16, #0x2bad, lsl #48
fffffff0096963d0: csel x8, x8, x16, eq
fffffff0096963d4: str x0, [x8]
fffffff0096963d8: add x27, x27, #0x1
fffffff0096963dc: subs x28, x28, #0x1
fffffff0096963e0: ldr x26, [sp, #160]
fffffff0096963e4: b.ne 0xfffffff00969607c
fffffff0096963e8: ldr x9, [x19, #3192]
fffffff0096963ec: ldr x20, [sp, #80]
fffffff0096963f0: cbz x9, 0xfffffff009696530
fffffff0096963f4: ldr w8, [x19, #2484]
fffffff0096963f8: ldr w13, [x19, #2488]
fffffff0096963fc: movi v0.2d, #0x0
fffffff009696400: stp q0, q0, [x29, #-128]
fffffff009696404: stur q0, [x29, #-144]
fffffff009696408: ldp q0, q1, [x9]
fffffff00969640c: ldr q2, [x9, #32]
fffffff009696410: ldr x9, [x9, #48]
fffffff009696414: str x9, [x26, #2336]
fffffff009696418: str q2, [x26, #2320]
fffffff00969641c: str q1, [x26, #2304]
fffffff009696420: str q0, [x26, #2288]
fffffff009696424: ldrb w9, [x19, #3182]
fffffff009696428: and w10, w9, #0x1
fffffff00969642c: strb w10, [x26, #2437]
fffffff009696430: ldr w11, [x26, #2288]
fffffff009696434: cmp w11, #0x1
fffffff009696438: b.hi 0xfffffff009696904
fffffff00969643c: ldr w11, [x26, #2292]
fffffff009696440: cmp w11, #0x7
fffffff009696444: b.hi 0xfffffff009696904
fffffff009696448: mov x12, #0x0
fffffff00969644c: mov x2, #0x0
fffffff009696450: add x13, x13, x8
fffffff009696454: lsl x13, x13, #14
fffffff009696458: add x14, x26, #0x8f8
fffffff00969645c: ldr x15, [x26, #2336]
fffffff009696460: sub x17, x29, #0x90
fffffff009696464: mov w0, #0x1ffffff
fffffff009696468: add x16, x12, x12, lsl #1
fffffff00969646c: add x1, x14, x16, lsl #2
fffffff009696470: ldr w16, [x1]
fffffff009696474: lsr w3, w11, w12
fffffff009696478: tbz w3, #0, 0xfffffff0096964e8
fffffff00969647c: cbz w16, 0xfffffff00969677c
fffffff009696480: ldr w3, [x1, #4]
fffffff009696484: cbz w3, 0xfffffff00969677c
fffffff009696488: ldr w1, [x1, #8]
fffffff00969648c: add w4, w3, w10
fffffff009696490: cmp w1, #0x0
fffffff009696494: ccmp w16, w4, #0x2, eq
fffffff009696498: b.cs 0xfffffff00969677c
fffffff00969649c: ubfx x1, x16, #2, #28
fffffff0096964a0: lsl x16, x1, #14
fffffff0096964a4: cmp w1, w8
fffffff0096964a8: ccmp x16, x13, #0x2, cs
fffffff0096964ac: b.cs 0xfffffff009696514
fffffff0096964b0: lsl x1, x3, #12
fffffff0096964b4: and x1, x1, #0x3ffffffc000
fffffff0096964b8: tbz w9, #0, 0xfffffff0096964cc
fffffff0096964bc: cmp x16, x1
fffffff0096964c0: ccmp x1, x13, #0x2, ls
fffffff0096964c4: b.cs 0xfffffff0096968c8
fffffff0096964c8: add x1, x1, #0x4, lsl #12
fffffff0096964cc: cbz x15, 0xfffffff009696500
fffffff0096964d0: and x16, x16, #0x3fffe000000
fffffff0096964d4: lsl x3, x2, #4
fffffff0096964d8: str x16, [x17, x3]
fffffff0096964dc: add x16, x1, x0
fffffff0096964e0: and x1, x16, #0xffffe000000
fffffff0096964e4: b 0xfffffff009696508
fffffff0096964e8: cbnz w16, 0xfffffff009696794
fffffff0096964ec: ldr w16, [x1, #4]
fffffff0096964f0: cbnz w16, 0xfffffff009696794
fffffff0096964f4: ldr w16, [x1, #8]
fffffff0096964f8: cbz w16, 0xfffffff009696514
fffffff0096964fc: b 0xfffffff009696794
fffffff009696500: lsl x3, x2, #4
fffffff009696504: str x16, [x17, x3]
fffffff009696508: add x3, x17, x2, lsl #4
fffffff00969650c: str x1, [x3, #8]
fffffff009696510: add x2, x2, #0x1
fffffff009696514: add x12, x12, #0x1
fffffff009696518: cmp x12, #0x3
fffffff00969651c: b.ne 0xfffffff009696468
fffffff009696520: cbz x2, 0xfffffff009696530
fffffff009696524: sub x1, x29, #0x90
fffffff009696528: mov x0, x19
fffffff00969652c: bl 0xfffffff0096a36a0
fffffff009696530: ldr x0, [x19, #168]
fffffff009696534: ldr x16, [x0]
fffffff009696538: mov x17, x0
fffffff00969653c: movk x17, #0xcda1, lsl #48
fffffff009696540: autda x16, x17
fffffff009696544: mov x17, #0x118
fffffff009696548: add x16, x16, x17
fffffff00969654c: ldr x8, [x16]
fffffff009696550: adrp x1, 0xfffffff0077b4000
fffffff009696554: add x1, x1, #0x593
fffffff009696558: movk x16, #0x37a5, lsl #48
fffffff00969655c: blraa x8, x16
fffffff009696560: mov x1, x20
fffffff009696564: bl 0xfffffff0096a3640
fffffff009696568: cbz x0, 0xfffffff0096966d4
fffffff00969656c: mov x21, x0
fffffff009696570: stp xzr, xzr, [x29, #-144]
fffffff009696574: ldr x16, [x0]
fffffff009696578: mov x17, x0
fffffff00969657c: movk x17, #0xcda1, lsl #48
fffffff009696580: autda x16, x17
fffffff009696584: ldr x8, [x16, #160]!
fffffff009696588: movk x16, #0xbb9b, lsl #48
fffffff00969658c: blraa x8, x16
fffffff009696590: mov x22, x0
fffffff009696594: ldr x16, [x21]
fffffff009696598: mov x17, x21
fffffff00969659c: movk x17, #0xcda1, lsl #48
fffffff0096965a0: autda x16, x17
fffffff0096965a4: ldr x8, [x16, #216]!
fffffff0096965a8: mov x0, x21
fffffff0096965ac: movk x16, #0xd240, lsl #48
fffffff0096965b0: blraa x8, x16
fffffff0096965b4: mov x20, x0
fffffff0096965b8: and w23, w22, #0xfffffff0
fffffff0096965bc: ldr x16, [x21]
fffffff0096965c0: mov x17, x21
fffffff0096965c4: movk x17, #0xcda1, lsl #48
fffffff0096965c8: autda x16, x17
fffffff0096965cc: ldr x8, [x16, #160]!
fffffff0096965d0: mov x0, x21
fffffff0096965d4: movk x16, #0xbb9b, lsl #48
fffffff0096965d8: blraa x8, x16
fffffff0096965dc: cmp w23, w0
fffffff0096965e0: b.ne 0xfffffff0096969fc
fffffff0096965e4: cmp w22, #0x10
fffffff0096965e8: b.cc 0xfffffff009696698
fffffff0096965ec: mov x21, #0x0
fffffff0096965f0: lsr w22, w22, #4
fffffff0096965f4: mov w23, #0x3fff
fffffff0096965f8: add x8, x20, x21, lsl #4
fffffff0096965fc: ldr x9, [x8]
fffffff009696600: and x10, x9, #0xffffffffffffc000
fffffff009696604: stur x10, [x29, #-144]
fffffff009696608: ldr x10, [x8, #8]
fffffff00969660c: add x10, x10, x23
fffffff009696610: and x11, x10, #0xffffffffffffc000
fffffff009696614: stur x11, [x29, #-136]
fffffff009696618: lsr x9, x9, #14
fffffff00969661c: lsr x10, x10, #14
fffffff009696620: cmp w10, w9
fffffff009696624: b.cc 0xfffffff009696788
fffffff009696628: ldr w11, [x19, #2484]
fffffff00969662c: cmp w11, w9
fffffff009696630: b.hi 0xfffffff009696788
fffffff009696634: ldr w12, [x19, #2488]
fffffff009696638: add w11, w12, w11
fffffff00969663c: cmp w11, w10
fffffff009696640: b.cc 0xfffffff009696788
fffffff009696644: cbz x21, 0xfffffff00969667c
fffffff009696648: mov x11, #0x0
fffffff00969664c: add x12, x20, x11, lsl #4
fffffff009696650: ldr x13, [x12, #8]
fffffff009696654: lsr x13, x13, #14
fffffff009696658: cmp w9, w13
fffffff00969665c: b.hi 0xfffffff009696670
fffffff009696660: ldr x13, [x12]
fffffff009696664: lsr x13, x13, #14
fffffff009696668: cmp w10, w13
fffffff00969666c: b.cs 0xfffffff00969670c
fffffff009696670: add x11, x11, #0x1
fffffff009696674: cmp x21, x11
fffffff009696678: b.ne 0xfffffff00969664c
fffffff00969667c: sub x1, x29, #0x90
fffffff009696680: mov x0, x19
fffffff009696684: mov w2, #0x1
fffffff009696688: bl 0xfffffff0096a36a0
fffffff00969668c: add x21, x21, #0x1
fffffff009696690: cmp x21, x22
fffffff009696694: b.ne 0xfffffff0096965f8
fffffff009696698: ldr x0, [x19, #168]
fffffff00969669c: ldr x16, [x0]
fffffff0096966a0: mov x17, x0
fffffff0096966a4: movk x17, #0xcda1, lsl #48
fffffff0096966a8: autda x16, x17
fffffff0096966ac: mov x17, #0x118
fffffff0096966b0: add x16, x16, x17
fffffff0096966b4: ldr x8, [x16]
fffffff0096966b8: adrp x1, 0xfffffff0077b4000
fffffff0096966bc: add x1, x1, #0x606
fffffff0096966c0: movk x16, #0x37a5, lsl #48
fffffff0096966c4: blraa x8, x16
fffffff0096966c8: cmp x0, #0x0
fffffff0096966cc: cset w8, ne
fffffff0096966d0: strb w8, [x19, #3184]
fffffff0096966d4: ldur x8, [x29, #-96]
fffffff0096966d8: adrp x9, 0xfffffff008099000
fffffff0096966dc: ldr x9, [x9, #1560]
fffffff0096966e0: ldr x9, [x9]
fffffff0096966e4: cmp x9, x8
fffffff0096966e8: b.ne 0xfffffff00969695c
fffffff0096966ec: ldp x29, x30, [sp, #320]
fffffff0096966f0: ldp x20, x19, [sp, #304]
fffffff0096966f4: ldp x22, x21, [sp, #288]
fffffff0096966f8: ldp x24, x23, [sp, #272]
fffffff0096966fc: ldp x26, x25, [sp, #256]
fffffff009696700: ldp x28, x27, [sp, #240]
fffffff009696704: add sp, sp, #0x150
fffffff009696708: retab
fffffff00969670c: ldr x9, [x19, #3120]
fffffff009696710: ldp x10, x8, [x8]
fffffff009696714: ldp x13, x12, [x12]
fffffff009696718: mov w14, #0x103e
fffffff00969671c: adrp x15, 0xfffffff0077b3000
fffffff009696720: add x15, x15, #0x61
fffffff009696724: stp x15, x14, [sp, #56]
fffffff009696728: stp x13, x12, [sp, #40]
fffffff00969672c: stp x8, x11, [sp, #24]
fffffff009696730: stp x21, x10, [sp, #8]
fffffff009696734: adrp x0, 0xfffffff0077b4000
fffffff009696738: add x0, x0, #0x59e
fffffff00969673c: str x9, [sp]
fffffff009696740: bl 0xfffffff0096a3770
fffffff009696744: ldr x8, [x19, #3120]
fffffff009696748: mov w9, #0xfc2
fffffff00969674c: b 0xfffffff009696a28
fffffff009696750: mov x0, x19
fffffff009696754: bl 0xfffffff0096a31a4
fffffff009696758: ldr x8, [x19, #3120]
fffffff00969675c: mov w9, #0xfa3
fffffff009696760: b 0xfffffff009696a28
fffffff009696764: ldr x8, [x19, #3120]
fffffff009696768: mov w9, #0xf0a
fffffff00969676c: b 0xfffffff009696a28
fffffff009696770: ldr x8, [x19, #3120]
fffffff009696774: mov w9, #0xf3f
fffffff009696778: b 0xfffffff009696a28
fffffff00969677c: ldr x8, [x19, #3120]
fffffff009696780: mov w9, #0xfe7
fffffff009696784: b 0xfffffff009696a28
fffffff009696788: ldr x8, [x19, #3120]
fffffff00969678c: mov w9, #0x102f
fffffff009696790: b 0xfffffff009696a28
fffffff009696794: ldr x8, [x19, #3120]
fffffff009696798: mov w9, #0xfde
fffffff00969679c: b 0xfffffff009696a28
fffffff0096967a0: ldrb w9, [x8, #42]
fffffff0096967a4: ldr x8, [x19, #3120]
fffffff0096967a8: cbnz w9, 0xfffffff00969681c
fffffff0096967ac: mov w9, #0xf47
fffffff0096967b0: adrp x10, 0xfffffff0077b3000
fffffff0096967b4: add x10, x10, #0x61
fffffff0096967b8: stp x10, x9, [sp, #16]
fffffff0096967bc: stp x8, x24, [sp]
fffffff0096967c0: adrp x0, 0xfffffff0077b4000
fffffff0096967c4: add x0, x0, #0x4aa
fffffff0096967c8: bl 0xfffffff0096a3770
fffffff0096967cc: ldr x8, [x19, #3120]
fffffff0096967d0: mov w9, #0xfae
fffffff0096967d4: b 0xfffffff009696a28
fffffff0096967d8: mov x0, x19
fffffff0096967dc: bl 0xfffffff0096a3170
fffffff0096967e0: ldr x8, [x19, #3120]
fffffff0096967e4: mov w9, #0xf91
fffffff0096967e8: b 0xfffffff009696a28
fffffff0096967ec: ldr x8, [x19, #3120]
fffffff0096967f0: mov w9, #0xf8a
fffffff0096967f4: b 0xfffffff009696a28
fffffff0096967f8: ldr x8, [x19, #3120]
fffffff0096967fc: mov w9, #0xf5e
fffffff009696800: b 0xfffffff009696a28
fffffff009696804: ldr x8, [x19, #3120]
fffffff009696808: mov w9, #0xf7b
fffffff00969680c: b 0xfffffff009696a28
fffffff009696810: ldr x8, [x19, #3120]
fffffff009696814: mov w9, #0xf4e
fffffff009696818: b 0xfffffff009696a28
fffffff00969681c: ldr x9, [x25]
fffffff009696820: ldrb w9, [x9, #43]
fffffff009696824: mov w10, #0xf44
fffffff009696828: str x10, [sp, #32]
fffffff00969682c: adrp x10, 0xfffffff0077b3000
fffffff009696830: add x10, x10, #0x61
fffffff009696834: stp x9, x10, [sp, #16]
fffffff009696838: stp x8, x24, [sp]
fffffff00969683c: adrp x0, 0xfffffff0077b4000
fffffff009696840: add x0, x0, #0x47e
fffffff009696844: bl 0xfffffff0096a3770
fffffff009696848: ldr x8, [x19, #3120]
fffffff00969684c: mov w9, #0xee2
fffffff009696850: b 0xfffffff009696a28
fffffff009696854: ldr x8, [x19, #3120]
fffffff009696858: ldr x9, [x21, w25, uxtw #3]
fffffff00969685c: ldrb w9, [x9, #43]
fffffff009696860: adrp x10, 0xfffffff0077b3000
fffffff009696864: add x10, x10, #0x61
fffffff009696868: mov w11, #0xee6
fffffff00969686c: stp x10, x11, [sp, #32]
fffffff009696870: adrp x10, 0xfffffff0077b4000
fffffff009696874: add x10, x10, #0x40b
fffffff009696878: stp x25, x9, [sp, #16]
fffffff00969687c: stp x8, x10, [sp]
fffffff009696880: b 0xfffffff0096968b0
fffffff009696884: ldr x9, [x19, #3120]
fffffff009696888: ldr x8, [x21, x8, lsl #3]
fffffff00969688c: ldrb w8, [x8, #43]
fffffff009696890: adrp x10, 0xfffffff0077b3000
fffffff009696894: add x10, x10, #0x61
fffffff009696898: mov w11, #0xeeb
fffffff00969689c: stp x10, x11, [sp, #32]
fffffff0096968a0: adrp x10, 0xfffffff0077b4000
fffffff0096968a4: add x10, x10, #0x412
fffffff0096968a8: stp x27, x8, [sp, #16]
fffffff0096968ac: stp x9, x10, [sp]
fffffff0096968b0: adrp x0, 0xfffffff0077b4000
fffffff0096968b4: add x0, x0, #0x3d7
fffffff0096968b8: bl 0xfffffff0096a3770
fffffff0096968bc: ldr x8, [x19, #3120]
fffffff0096968c0: mov w9, #0xf69
fffffff0096968c4: b 0xfffffff009696a28
fffffff0096968c8: ldr x8, [x19, #3120]
fffffff0096968cc: mov w9, #0xffe
fffffff0096968d0: b 0xfffffff009696a28
fffffff0096968d4: ldr x8, [x19, #3120]
fffffff0096968d8: mov w9, #0xe14
fffffff0096968dc: b 0xfffffff009696a28
fffffff0096968e0: ldr x8, [x19, #3120]
fffffff0096968e4: mov w9, #0xe5a
fffffff0096968e8: b 0xfffffff009696a28
fffffff0096968ec: ldr x8, [x19, #3120]
fffffff0096968f0: mov w9, #0xf00
fffffff0096968f4: b 0xfffffff009696a28
fffffff0096968f8: ldr x8, [x19, #3120]
fffffff0096968fc: mov w9, #0xf18
fffffff009696900: b 0xfffffff009696a28
fffffff009696904: ldr x8, [x19, #3120]
fffffff009696908: mov w9, #0xfd5
fffffff00969690c: b 0xfffffff009696a28
fffffff009696910: ldr x8, [x19, #3120]
fffffff009696914: mov w9, #0xe03
fffffff009696918: b 0xfffffff009696a28
fffffff00969691c: mov x0, x19
fffffff009696920: bl 0xfffffff0096a3208
fffffff009696924: ldr x8, [x19, #3120]
fffffff009696928: mov w9, #0xe27
fffffff00969692c: b 0xfffffff009696a28
fffffff009696930: ldr x8, [x19, #3120]
fffffff009696934: mov w9, #0xe2b
fffffff009696938: b 0xfffffff009696a28
fffffff00969693c: mov x0, x19
fffffff009696940: bl 0xfffffff0096a31d8
fffffff009696944: ldr x8, [x19, #3120]
fffffff009696948: mov w9, #0xe31
fffffff00969694c: b 0xfffffff009696a28
fffffff009696950: ldr x8, [x19, #3120]
fffffff009696954: mov w9, #0xec1
fffffff009696958: b 0xfffffff009696a28
fffffff00969695c: bl 0xfffffff0096a3720
fffffff009696960: ldr x8, [x19, #3120]
fffffff009696964: mov w9, #0xe09
fffffff009696968: b 0xfffffff009696a28
fffffff00969696c: ldr x8, [x19, #3120]
fffffff009696970: mov w9, #0xe0b
fffffff009696974: b 0xfffffff009696a28
fffffff009696978: ldr x8, [x19, #3120]
fffffff00969697c: mov w9, #0xe6d
fffffff009696980: b 0xfffffff009696a28
fffffff009696984: ldr x8, [x19, #3120]
fffffff009696988: mov w9, #0xe76
fffffff00969698c: b 0xfffffff009696a28
fffffff009696990: ldr x8, [x19, #3120]
fffffff009696994: mov w9, #0xeb6
fffffff009696998: b 0xfffffff009696a28
fffffff00969699c: ldr x8, [x19, #3120]
fffffff0096969a0: mov w9, #0xecf
fffffff0096969a4: b 0xfffffff009696a28
fffffff0096969a8: ldr x8, [x19, #3120]
fffffff0096969ac: mov w9, #0xed4
fffffff0096969b0: b 0xfffffff009696a28
fffffff0096969b4: ldr x8, [x19, #3120]
fffffff0096969b8: mov w9, #0xefc
fffffff0096969bc: b 0xfffffff009696a28
fffffff0096969c0: ldr x8, [x19, #3120]
fffffff0096969c4: mov w9, #0xf12
fffffff0096969c8: b 0xfffffff009696a28
fffffff0096969cc: ldr x8, [x19, #3120]
fffffff0096969d0: mov w9, #0xf24
fffffff0096969d4: b 0xfffffff009696a28
fffffff0096969d8: ldr x8, [x19, #3120]
fffffff0096969dc: mov w9, #0xf2b
fffffff0096969e0: b 0xfffffff009696a28
fffffff0096969e4: ldr x8, [x19, #3120]
fffffff0096969e8: mov w9, #0xf32
fffffff0096969ec: b 0xfffffff009696a28
fffffff0096969f0: ldr x8, [x19, #3120]
fffffff0096969f4: mov w9, #0xf34
fffffff0096969f8: b 0xfffffff009696a28
fffffff0096969fc: ldr x8, [x19, #3120]
fffffff009696a00: mov w9, #0x101e
fffffff009696a04: b 0xfffffff009696a28
fffffff009696a08: ldr x8, [x19, #3120]
fffffff009696a0c: mov w9, #0xe47
fffffff009696a10: b 0xfffffff009696a28
fffffff009696a14: ldr x8, [x19, #3120]
fffffff009696a18: mov w9, #0xe82
fffffff009696a1c: b 0xfffffff009696a28
fffffff009696a20: ldr x8, [x19, #3120]
fffffff009696a24: mov w9, #0xe8c
fffffff009696a28: adrp x10, 0xfffffff0077b2000
fffffff009696a2c: add x10, x10, #0xfbc
fffffff009696a30: stp x10, x9, [sp, #8]
fffffff009696a34: str x8, [sp]
fffffff009696a38: adrp x0, 0xfffffff0077b2000
fffffff009696a3c: add x0, x0, #0xfa1
fffffff009696a40: bl 0xfffffff0096a3770
fffffff009696a44: mov x0, x19
fffffff009696a48: bl 0xfffffff0096a3130
fffffff009696a4c: bti c
fffffff009696a50: pacibsp
fffffff009696a54: sub sp, sp, #0x90
fffffff009696a58: stp x24, x23, [sp, #80]
fffffff009696a5c: stp x22, x21, [sp, #96]
fffffff009696a60: stp x20, x19, [sp, #112]
fffffff009696a64: stp x29, x30, [sp, #128]
fffffff009696a68: add x29, sp, #0x80
fffffff009696a6c: mov x19, x0
fffffff009696a70: adrp x8, 0xfffffff008099000
fffffff009696a74: ldr x8, [x8, #1560]
fffffff009696a78: ldr x8, [x8]
fffffff009696a7c: stur x8, [x29, #-56]
fffffff009696a80: movi v0.2d, #0x0
fffffff009696a84: stp q0, q0, [sp, #32]
fffffff009696a88: ldr w8, [x3, #4]
fffffff009696a8c: ldr w9, [x0, #5336]
fffffff009696a90: cmp w8, w2
fffffff009696a94: ccmp w8, w9, #0x2, eq
fffffff009696a98: b.cs 0xfffffff009696c94
fffffff009696a9c: mov x21, x4
fffffff009696aa0: mov x22, x2
fffffff009696aa4: mov x20, x1
fffffff009696aa8: add x0, x3, #0x8
fffffff009696aac: bl 0xfffffff0096a36f0
fffffff009696ab0: mov w8, #0x14e0
fffffff009696ab4: add x8, x19, x8
fffffff009696ab8: ubfiz x9, x20, #7, #32
fffffff009696abc: sub x9, x9, w20, uxtw #4
fffffff009696ac0: cmp x9, w9, sxtw
fffffff009696ac4: add x23, x8, w9, sxtw
fffffff009696ac8: add x16, x8, x9
fffffff009696acc: movk x16, #0x2bad, lsl #48
fffffff009696ad0: csel x23, x23, x16, eq
fffffff009696ad4: str x0, [x23]
fffffff009696ad8: ldr x0, [x19, #168]
fffffff009696adc: ldr x16, [x0]
fffffff009696ae0: mov x17, x0
fffffff009696ae4: movk x17, #0xcda1, lsl #48
fffffff009696ae8: autda x16, x17
fffffff009696aec: mov x17, x16
fffffff009696af0: xpacd x17
fffffff009696af4: cmp x16, x17
fffffff009696af8: b.eq 0xfffffff009696b00
fffffff009696afc: brk #0xc472
fffffff009696b00: add x8, x16, #0x3d0
fffffff009696b04: ldr x9, [x16, #976]
fffffff009696b08: mov x1, x22
fffffff009696b0c: mov w2, #0x0
fffffff009696b10: mov x17, x8
fffffff009696b14: movk x17, #0xd52d, lsl #48
fffffff009696b18: blraa x9, x17
fffffff009696b1c: str x0, [x23, #8]
fffffff009696b20: cbz x0, 0xfffffff009696ca0
fffffff009696b24: mov w22, w20
fffffff009696b28: ldr x16, [x0]
fffffff009696b2c: mov x17, x0
fffffff009696b30: movk x17, #0xcda1, lsl #48
fffffff009696b34: autda x16, x17
fffffff009696b38: ldr x8, [x16, #120]!
fffffff009696b3c: movk x16, #0x34f6, lsl #48
fffffff009696b40: blraa x8, x16
fffffff009696b44: add x8, x21, #0x8
fffffff009696b48: add x9, x22, x22, lsl #1
fffffff009696b4c: lsl x9, x9, #4
fffffff009696b50: cmp x9, w9, sxtw
fffffff009696b54: add x22, x8, w9, sxtw
fffffff009696b58: add x16, x8, x9
fffffff009696b5c: movk x16, #0x2bad, lsl #48
fffffff009696b60: csel x22, x22, x16, eq
fffffff009696b64: str x0, [x22]
fffffff009696b68: str x20, [sp]
fffffff009696b6c: adrp x2, 0xfffffff0077b4000
fffffff009696b70: add x2, x2, #0x61f
fffffff009696b74: add x0, sp, #0x20
fffffff009696b78: mov w1, #0x20
fffffff009696b7c: bl 0xfffffff0096a37e0
fffffff009696b80: ldr x0, [x19, #168]
fffffff009696b84: mov x17, x0
fffffff009696b88: ldr x16, [x0]
fffffff009696b8c: movk x17, #0xcda1, lsl #48
fffffff009696b90: autda x16, x17
fffffff009696b94: mov x17, x16
fffffff009696b98: xpacd x17
fffffff009696b9c: cmp x16, x17
fffffff009696ba0: b.eq 0xfffffff009696ba8
fffffff009696ba4: brk #0xc472
fffffff009696ba8: add x8, x16, #0x118
fffffff009696bac: ldr x9, [x16, #280]
fffffff009696bb0: add x1, sp, #0x20
fffffff009696bb4: mov x17, x8
fffffff009696bb8: movk x17, #0x37a5, lsl #48
fffffff009696bbc: blraa x9, x17
fffffff009696bc0: adrp x8, 0xfffffff008099000
fffffff009696bc4: ldr x8, [x8, #1544]
fffffff009696bc8: ldr x1, [x8]
fffffff009696bcc: bl 0xfffffff0096a3640
fffffff009696bd0: cbz x0, 0xfffffff009696c64
fffffff009696bd4: mov x20, x0
fffffff009696bd8: ldr x16, [x0]
fffffff009696bdc: mov x17, x0
fffffff009696be0: movk x17, #0xcda1, lsl #48
fffffff009696be4: autda x16, x17
fffffff009696be8: ldr x8, [x16, #160]!
fffffff009696bec: movk x16, #0xbb9b, lsl #48
fffffff009696bf0: blraa x8, x16
fffffff009696bf4: mov x21, x0
fffffff009696bf8: ldr x16, [x20]
fffffff009696bfc: mov x17, x20
fffffff009696c00: movk x17, #0xcda1, lsl #48
fffffff009696c04: autda x16, x17
fffffff009696c08: ldr x8, [x16, #160]!
fffffff009696c0c: mov x0, x20
fffffff009696c10: movk x16, #0xbb9b, lsl #48
fffffff009696c14: blraa x8, x16
fffffff009696c18: mov w8, #0xaaab
fffffff009696c1c: movk w8, #0xaaaa, lsl #16
fffffff009696c20: umull x8, w0, w8
fffffff009696c24: lsr x9, x8, #36
fffffff009696c28: str w9, [x22, #40]
fffffff009696c2c: lsl x9, x9, #1
fffffff009696c30: add x8, x9, x8, lsr #36
fffffff009696c34: lsl x8, x8, #3
fffffff009696c38: cmp x8, w21, uxtw
fffffff009696c3c: b.ne 0xfffffff009696cb0
fffffff009696c40: mov x8, x20
fffffff009696c44: movk x8, #0xcda1, lsl #48
fffffff009696c48: ldr x16, [x20]
fffffff009696c4c: autda x16, x8
fffffff009696c50: ldr x8, [x16, #216]!
fffffff009696c54: mov x0, x20
fffffff009696c58: movk x16, #0xd240, lsl #48
fffffff009696c5c: blraa x8, x16
fffffff009696c60: str x0, [x22, #24]
fffffff009696c64: ldur x8, [x29, #-56]
fffffff009696c68: adrp x9, 0xfffffff008099000
fffffff009696c6c: ldr x9, [x9, #1560]
fffffff009696c70: ldr x9, [x9]
fffffff009696c74: cmp x9, x8
fffffff009696c78: b.ne 0xfffffff009696cac
fffffff009696c7c: ldp x29, x30, [sp, #128]
fffffff009696c80: ldp x20, x19, [sp, #112]
fffffff009696c84: ldp x22, x21, [sp, #96]
fffffff009696c88: ldp x24, x23, [sp, #80]
fffffff009696c8c: add sp, sp, #0x90
fffffff009696c90: retab
fffffff009696c94: ldr x8, [x19, #3120]
fffffff009696c98: mov w9, #0x1055
fffffff009696c9c: b 0xfffffff009696cb8
fffffff009696ca0: ldr x8, [x19, #3120]
fffffff009696ca4: mov w9, #0x105b
fffffff009696ca8: b 0xfffffff009696cb8
fffffff009696cac: bl 0xfffffff0096a3720
fffffff009696cb0: ldr x8, [x19, #3120]
fffffff009696cb4: mov w9, #0x1069
fffffff009696cb8: adrp x10, 0xfffffff0077b2000
fffffff009696cbc: add x10, x10, #0xfbc
fffffff009696cc0: stp x10, x9, [sp, #8]
fffffff009696cc4: str x8, [sp]
fffffff009696cc8: adrp x0, 0xfffffff0077b2000
fffffff009696ccc: add x0, x0, #0xfa1
fffffff009696cd0: bl 0xfffffff0096a3770
fffffff009696cd4: bti c
fffffff009696cd8: mov w8, #0x16a8
fffffff009696cdc: add x8, x0, x8
fffffff009696ce0: movi v0.2d, #0x0
fffffff009696ce4: stp q0, q0, [x8, #96]
fffffff009696ce8: stp q0, q0, [x8, #64]
fffffff009696cec: stp q0, q0, [x8, #32]
fffffff009696cf0: stp q0, q0, [x8]
fffffff009696cf4: ldr w8, [x0, #5796]
fffffff009696cf8: cbz w8, 0xfffffff009696d10
fffffff009696cfc: ldrb w8, [x1, #2427]
fffffff009696d00: tbnz w8, #0, 0xfffffff009696d14
fffffff009696d04: ldr w8, [x0, #2444]
fffffff009696d08: orr w8, w8, #0x2
fffffff009696d0c: str w8, [x0, #2444]
fffffff009696d10: ret
fffffff009696d14: pacibsp
fffffff009696d18: sub sp, sp, #0x30
fffffff009696d1c: stp x29, x30, [sp, #32]
fffffff009696d20: add x29, sp, #0x20
fffffff009696d24: ldr x8, [x0, #3120]
fffffff009696d28: mov w9, #0x141f
fffffff009696d2c: adrp x10, 0xfffffff0077b2000
fffffff009696d30: add x10, x10, #0xfbc
fffffff009696d34: stp x10, x9, [sp, #8]
fffffff009696d38: str x8, [sp]
fffffff009696d3c: adrp x0, 0xfffffff0077b2000
fffffff009696d40: add x0, x0, #0xfa1
fffffff009696d44: bl 0xfffffff0096a3770
fffffff009696d48: bti c
fffffff009696d4c: pacibsp
fffffff009696d50: sub sp, sp, #0x60
fffffff009696d54: stp x24, x23, [sp, #32]
fffffff009696d58: stp x22, x21, [sp, #48]
fffffff009696d5c: stp x20, x19, [sp, #64]
fffffff009696d60: stp x29, x30, [sp, #80]
fffffff009696d64: add x29, sp, #0x50
fffffff009696d68: mov x20, x0
fffffff009696d6c: ldr w22, [x3, #4]
fffffff009696d70: ldr w8, [x0, #5336]
fffffff009696d74: cmp w22, w8
fffffff009696d78: b.cs 0xfffffff009696ec0
fffffff009696d7c: mov x19, x4
fffffff009696d80: mov x21, x2
fffffff009696d84: cbz w1, 0xfffffff009696dc0
fffffff009696d88: mov x8, #0x0
fffffff009696d8c: mov w9, #0x16a8
fffffff009696d90: add x9, x20, x9
fffffff009696d94: mov w23, w1
fffffff009696d98: mov w10, #0x18
fffffff009696d9c: mov x11, x23
fffffff009696da0: orr x12, x10, x8, lsl #5
fffffff009696da4: ldr w12, [x9, x12]
fffffff009696da8: cmp w12, w22
fffffff009696dac: b.eq 0xfffffff009696e9c
fffffff009696db0: add x8, x8, #0x1
fffffff009696db4: subs x11, x11, #0x1
fffffff009696db8: b.ne 0xfffffff009696da0
fffffff009696dbc: b 0xfffffff009696dc4
fffffff009696dc0: mov x23, #0x0
fffffff009696dc4: add x0, x3, #0x8
fffffff009696dc8: bl 0xfffffff0096a36f0
fffffff009696dcc: mov w8, #0x16a8
fffffff009696dd0: add x8, x20, x8
fffffff009696dd4: lsl x9, x23, #5
fffffff009696dd8: cmp x9, w9, sxtw
fffffff009696ddc: add x23, x8, w9, sxtw
fffffff009696de0: add x16, x8, x9
fffffff009696de4: movk x16, #0x2bad, lsl #48
fffffff009696de8: csel x23, x23, x16, eq
fffffff009696dec: str x0, [x23]
fffffff009696df0: str w22, [x23, #24]
fffffff009696df4: ldr x0, [x20, #168]
fffffff009696df8: ldr x16, [x0]
fffffff009696dfc: mov x17, x0
fffffff009696e00: movk x17, #0xcda1, lsl #48
fffffff009696e04: autda x16, x17
fffffff009696e08: mov x17, x16
fffffff009696e0c: xpacd x17
fffffff009696e10: cmp x16, x17
fffffff009696e14: b.eq 0xfffffff009696e1c
fffffff009696e18: brk #0xc472
fffffff009696e1c: add x8, x16, #0x3d0
fffffff009696e20: ldr x9, [x16, #976]
fffffff009696e24: mov x1, x21
fffffff009696e28: mov w2, #0x0
fffffff009696e2c: mov x17, x8
fffffff009696e30: movk x17, #0xd52d, lsl #48
fffffff009696e34: blraa x9, x17
fffffff009696e38: str x0, [x23, #8]
fffffff009696e3c: cbz x0, 0xfffffff009696ecc
fffffff009696e40: ldr x16, [x0]
fffffff009696e44: mov x17, x0
fffffff009696e48: movk x17, #0xcda1, lsl #48
fffffff009696e4c: autda x16, x17
fffffff009696e50: ldr x8, [x16, #120]!
fffffff009696e54: movk x16, #0x34f6, lsl #48
fffffff009696e58: blraa x8, x16
fffffff009696e5c: add x8, x19, #0x8
fffffff009696e60: add x9, x22, x22, lsl #1
fffffff009696e64: mov w10, #0x8
fffffff009696e68: orr x9, x10, x9, lsl #4
fffffff009696e6c: cmp x9, w9, sxtw
fffffff009696e70: add x10, x8, w9, sxtw
fffffff009696e74: add x16, x8, x9
fffffff009696e78: movk x16, #0x2bad, lsl #48
fffffff009696e7c: csel x10, x10, x16, eq
fffffff009696e80: str x0, [x10]
fffffff009696e84: ldp x29, x30, [sp, #80]
fffffff009696e88: ldp x20, x19, [sp, #64]
fffffff009696e8c: ldp x22, x21, [sp, #48]
fffffff009696e90: ldp x24, x23, [sp, #32]
fffffff009696e94: add sp, sp, #0x60
fffffff009696e98: retab
fffffff009696e9c: ldr x8, [x20, #3120]
fffffff009696ea0: mov w9, #0x142e
fffffff009696ea4: adrp x10, 0xfffffff0077b2000
fffffff009696ea8: add x10, x10, #0xfbc
fffffff009696eac: stp x10, x9, [sp, #8]
fffffff009696eb0: str x8, [sp]
fffffff009696eb4: adrp x0, 0xfffffff0077b2000
fffffff009696eb8: add x0, x0, #0xfa1
fffffff009696ebc: bl 0xfffffff0096a3770
fffffff009696ec0: ldr x8, [x20, #3120]
fffffff009696ec4: mov w9, #0x142a
fffffff009696ec8: b 0xfffffff009696ea4
fffffff009696ecc: ldr x8, [x20, #3120]
fffffff009696ed0: mov w9, #0x1435
fffffff009696ed4: b 0xfffffff009696ea4
fffffff009696ed8: bti c
fffffff009696edc: pacibsp
fffffff009696ee0: stp x28, x27, [sp, #-96]!
fffffff009696ee4: stp x26, x25, [sp, #16]
fffffff009696ee8: stp x24, x23, [sp, #32]
fffffff009696eec: stp x22, x21, [sp, #48]
fffffff009696ef0: stp x20, x19, [sp, #64]
fffffff009696ef4: stp x29, x30, [sp, #80]
fffffff009696ef8: add x29, sp, #0x50
fffffff009696efc: sub sp, sp, #0x480
fffffff009696f00: mov x20, x4
fffffff009696f04: mov x24, x3
fffffff009696f08: mov x22, x2
fffffff009696f0c: mov x23, x1
fffffff009696f10: mov x19, x0
fffffff009696f14: adrp x8, 0xfffffff008099000
fffffff009696f18: ldr x8, [x8, #1560]
fffffff009696f1c: ldr x8, [x8]
fffffff009696f20: stur x8, [x29, #-96]
fffffff009696f24: movi v0.2d, #0x0
fffffff009696f28: stp q0, q0, [x29, #-128]
fffffff009696f2c: add x0, sp, #0x50
fffffff009696f30: mov w1, #0x400
fffffff009696f34: bl 0xfffffff0096a3730
fffffff009696f38: ldr w28, [x24, #4]
fffffff009696f3c: ldr w8, [x19, #5336]
fffffff009696f40: cmp w28, w8
fffffff009696f44: b.cs 0xfffffff0096977f8
fffffff009696f48: cbz w23, 0xfffffff009696f7c
fffffff009696f4c: mov x8, #0x0
fffffff009696f50: mov w9, #0x1730
fffffff009696f54: add x9, x19, x9
fffffff009696f58: mov w10, w23
fffffff009696f5c: mov w11, #0x18
fffffff009696f60: orr x12, x11, x8, lsl #5
fffffff009696f64: ldr w12, [x9, x12]
fffffff009696f68: cmp w12, w28
fffffff009696f6c: b.eq 0xfffffff009697730
fffffff009696f70: add x8, x8, #0x1
fffffff009696f74: subs x10, x10, #0x1
fffffff009696f78: b.ne 0xfffffff009696f60
fffffff009696f7c: str x28, [sp]
fffffff009696f80: adrp x2, 0xfffffff0077b5000
fffffff009696f84: add x2, x2, #0x28b
fffffff009696f88: sub x0, x29, #0x80
fffffff009696f8c: mov w1, #0x20
fffffff009696f90: bl 0xfffffff0096a37e0
fffffff009696f94: ldr x0, [x19, #168]
fffffff009696f98: mov x17, x0
fffffff009696f9c: ldr x16, [x0]
fffffff009696fa0: movk x17, #0xcda1, lsl #48
fffffff009696fa4: autda x16, x17
fffffff009696fa8: mov x17, x16
fffffff009696fac: xpacd x17
fffffff009696fb0: cmp x16, x17
fffffff009696fb4: b.eq 0xfffffff009696fbc
fffffff009696fb8: brk #0xc472
fffffff009696fbc: add x8, x16, #0x118
fffffff009696fc0: ldr x9, [x16, #280]
fffffff009696fc4: sub x1, x29, #0x80
fffffff009696fc8: mov x17, x8
fffffff009696fcc: movk x17, #0x37a5, lsl #48
fffffff009696fd0: blraa x9, x17
fffffff009696fd4: adrp x8, 0xfffffff008099000
fffffff009696fd8: ldr x8, [x8, #1544]
fffffff009696fdc: ldr x25, [x8]
fffffff009696fe0: mov x1, x25
fffffff009696fe4: bl 0xfffffff0096a3640
fffffff009696fe8: mov x21, x0
fffffff009696fec: ldr w8, [x19, #5928]
fffffff009696ff0: cbz w8, 0xfffffff0096970f8
fffffff009696ff4: ldrb w8, [x20, #2427]
fffffff009696ff8: tbnz w8, #0, 0xfffffff009697830
fffffff009696ffc: cbz x21, 0xfffffff0096970fc
fffffff009697000: ldr w8, [x20, #2376]
fffffff009697004: cbnz w8, 0xfffffff009697848
fffffff009697008: ldr x16, [x21]
fffffff00969700c: mov x17, x21
fffffff009697010: movk x17, #0xcda1, lsl #48
fffffff009697014: autda x16, x17
fffffff009697018: ldr x8, [x16, #160]!
fffffff00969701c: mov x0, x21
fffffff009697020: movk x16, #0xbb9b, lsl #48
fffffff009697024: blraa x8, x16
fffffff009697028: tst w0, #0xf
fffffff00969702c: b.ne 0xfffffff009697854
fffffff009697030: mov x26, x21
fffffff009697034: movk x26, #0xcda1, lsl #48
fffffff009697038: ldr x16, [x21]
fffffff00969703c: autda x16, x26
fffffff009697040: ldr x8, [x16, #160]!
fffffff009697044: mov x0, x21
fffffff009697048: movk x16, #0xbb9b, lsl #48
fffffff00969704c: blraa x8, x16
fffffff009697050: cmp w0, #0x30
fffffff009697054: b.cs 0xfffffff009697860
fffffff009697058: lsr w8, w0, #4
fffffff00969705c: str w8, [x20, #2376]
fffffff009697060: ldr x16, [x21]
fffffff009697064: autda x16, x26
fffffff009697068: ldr x8, [x16, #216]!
fffffff00969706c: mov x0, x21
fffffff009697070: movk x16, #0xd240, lsl #48
fffffff009697074: blraa x8, x16
fffffff009697078: str w28, [x20, #2380]
fffffff00969707c: ldr w9, [x20, #2376]
fffffff009697080: cbz w9, 0xfffffff0096970fc
fffffff009697084: mov x8, #0x0
fffffff009697088: add x10, x20, #0x928
fffffff00969708c: lsl x11, x8, #4
fffffff009697090: cmp x11, w11, sxtw
fffffff009697094: add x13, x0, w11, sxtw
fffffff009697098: add x16, x0, x11
fffffff00969709c: movk x16, #0x2bad, lsl #48
fffffff0096970a0: csel x13, x13, x16, eq
fffffff0096970a4: ldp x12, x13, [x13]
fffffff0096970a8: add x11, x10, x8, lsl #4
fffffff0096970ac: eor x16, x10, x11
fffffff0096970b0: tst x16, #0xffc0000000000000
fffffff0096970b4: b.eq 0xfffffff0096970bc
fffffff0096970b8: movk x11, #0xc8a2, lsl #48
fffffff0096970bc: stp x12, x13, [x11]
fffffff0096970c0: cmp x12, #0x0
fffffff0096970c4: ccmp x13, x12, #0x0, ne
fffffff0096970c8: b.ls 0xfffffff009697754
fffffff0096970cc: ldr x14, [x19, #3160]
fffffff0096970d0: and x15, x12, #0x3fff
fffffff0096970d4: and x13, x13, #0x3fff
fffffff0096970d8: cmp x15, #0x0
fffffff0096970dc: ccmp x12, x14, #0x0, eq
fffffff0096970e0: ccmp x13, #0x0, #0x0, cs
fffffff0096970e4: b.ne 0xfffffff009697754
fffffff0096970e8: add x8, x8, #0x1
fffffff0096970ec: cmp x9, x8
fffffff0096970f0: b.ne 0xfffffff00969708c
fffffff0096970f4: b 0xfffffff0096970fc
fffffff0096970f8: cbnz x21, 0xfffffff00969786c
fffffff0096970fc: str x28, [sp]
fffffff009697100: adrp x2, 0xfffffff0077b5000
fffffff009697104: add x2, x2, #0x323
fffffff009697108: sub x21, x29, #0x80
fffffff00969710c: sub x0, x29, #0x80
fffffff009697110: mov w1, #0x20
fffffff009697114: bl 0xfffffff0096a37e0
fffffff009697118: ldr x0, [x19, #168]
fffffff00969711c: mov x17, x0
fffffff009697120: ldr x16, [x0]
fffffff009697124: movk x17, #0xcda1, lsl #48
fffffff009697128: autda x16, x17
fffffff00969712c: mov x17, x16
fffffff009697130: xpacd x17
fffffff009697134: cmp x16, x17
fffffff009697138: b.eq 0xfffffff009697140
fffffff00969713c: brk #0xc472
fffffff009697140: add x8, x16, #0x118
fffffff009697144: ldr x9, [x16, #280]
fffffff009697148: sub x1, x29, #0x80
fffffff00969714c: mov x17, x8
fffffff009697150: movk x17, #0x37a5, lsl #48
fffffff009697154: blraa x9, x17
fffffff009697158: mov x1, x25
fffffff00969715c: bl 0xfffffff0096a3640
fffffff009697160: cbnz x0, 0xfffffff009697804
fffffff009697164: str x28, [sp]
fffffff009697168: adrp x2, 0xfffffff0077b5000
fffffff00969716c: add x2, x2, #0x37c
fffffff009697170: sub x0, x29, #0x80
fffffff009697174: mov w1, #0x20
fffffff009697178: bl 0xfffffff0096a37e0
fffffff00969717c: ldr x0, [x19, #168]
fffffff009697180: mov x17, x0
fffffff009697184: ldr x16, [x0]
fffffff009697188: movk x17, #0xcda1, lsl #48
fffffff00969718c: autda x16, x17
fffffff009697190: mov x17, x16
fffffff009697194: xpacd x17
fffffff009697198: cmp x16, x17
fffffff00969719c: b.eq 0xfffffff0096971a4
fffffff0096971a0: brk #0xc472
fffffff0096971a4: add x8, x16, #0x118
fffffff0096971a8: ldr x9, [x16, #280]
fffffff0096971ac: sub x1, x29, #0x80
fffffff0096971b0: mov x17, x8
fffffff0096971b4: movk x17, #0x37a5, lsl #48
fffffff0096971b8: blraa x9, x17
fffffff0096971bc: mov x1, x25
fffffff0096971c0: bl 0xfffffff0096a3640
fffffff0096971c4: cbz x0, 0xfffffff0096976f8
fffffff0096971c8: mov x26, x0
fffffff0096971cc: ldr x16, [x0]
fffffff0096971d0: mov x17, x0
fffffff0096971d4: movk x17, #0xcda1, lsl #48
fffffff0096971d8: autda x16, x17
fffffff0096971dc: ldr x8, [x16, #160]!
fffffff0096971e0: movk x16, #0xbb9b, lsl #48
fffffff0096971e4: blraa x8, x16
fffffff0096971e8: mov w8, #0xec4f
fffffff0096971ec: movk w8, #0x4ec4, lsl #16
fffffff0096971f0: umull x8, w0, w8
fffffff0096971f4: lsr x21, x8, #36
fffffff0096971f8: mov w8, #0x34
fffffff0096971fc: umull x8, w21, w8
fffffff009697200: cmp x8, w0, uxtw
fffffff009697204: b.ne 0xfffffff00969783c
fffffff009697208: cmp w0, #0x34
fffffff00969720c: b.cc 0xfffffff0096976f8
fffffff009697210: cmp w0, #0xd34
fffffff009697214: b.cs 0xfffffff009697874
fffffff009697218: add x0, x24, #0x8
fffffff00969721c: bl 0xfffffff0096a36f0
fffffff009697220: mov w8, #0x1730
fffffff009697224: add x8, x19, x8
fffffff009697228: ubfiz x9, x23, #5, #32
fffffff00969722c: cmp x9, w9, sxtw
fffffff009697230: add x23, x8, w9, sxtw
fffffff009697234: add x16, x8, x9
fffffff009697238: movk x16, #0x2bad, lsl #48
fffffff00969723c: csel x23, x23, x16, eq
fffffff009697240: str x0, [x23]
fffffff009697244: str w28, [x23, #24]
fffffff009697248: ldr x0, [x19, #168]
fffffff00969724c: ldr x16, [x0]
fffffff009697250: mov x17, x0
fffffff009697254: movk x17, #0xcda1, lsl #48
fffffff009697258: autda x16, x17
fffffff00969725c: mov x17, x16
fffffff009697260: xpacd x17
fffffff009697264: cmp x16, x17
fffffff009697268: b.eq 0xfffffff009697270
fffffff00969726c: brk #0xc472
fffffff009697270: add x8, x16, #0x3d0
fffffff009697274: ldr x9, [x16, #976]
fffffff009697278: mov x1, x22
fffffff00969727c: mov w2, #0x0
fffffff009697280: mov x17, x8
fffffff009697284: movk x17, #0xd52d, lsl #48
fffffff009697288: blraa x9, x17
fffffff00969728c: str x0, [x23, #8]
fffffff009697290: cbz x0, 0xfffffff009697880
fffffff009697294: ldr x16, [x0]
fffffff009697298: mov x17, x0
fffffff00969729c: movk x17, #0xcda1, lsl #48
fffffff0096972a0: autda x16, x17
fffffff0096972a4: ldr x8, [x16, #120]!
fffffff0096972a8: movk x16, #0x34f6, lsl #48
fffffff0096972ac: blraa x8, x16
fffffff0096972b0: add x8, x20, #0x8
fffffff0096972b4: add x9, x28, x28, lsl #1
fffffff0096972b8: lsl x9, x9, #4
fffffff0096972bc: cmp x9, w9, sxtw
fffffff0096972c0: add x27, x8, w9, sxtw
fffffff0096972c4: add x16, x8, x9
fffffff0096972c8: movk x16, #0x2bad, lsl #48
fffffff0096972cc: csel x27, x27, x16, eq
fffffff0096972d0: str x0, [x27, #16]
fffffff0096972d4: lsl x8, x21, #6
fffffff0096972d8: sub x1, x8, x21, lsl #3
fffffff0096972dc: adrp x0, 0xfffffff008099000
fffffff0096972e0: add x0, x0, #0x2d8
fffffff0096972e4: bl 0xfffffff0096a3590
fffffff0096972e8: cbz x0, 0xfffffff00969788c
fffffff0096972ec: mov x22, x0
fffffff0096972f0: mov x8, x26
fffffff0096972f4: movk x8, #0xcda1, lsl #48
fffffff0096972f8: ldr x16, [x26]
fffffff0096972fc: autda x16, x8
fffffff009697300: ldr x8, [x16, #216]!
fffffff009697304: mov x0, x26
fffffff009697308: movk x16, #0xd240, lsl #48
fffffff00969730c: blraa x8, x16
fffffff009697310: mov x24, x0
fffffff009697314: adrp x0, 0xfffffff008099000
fffffff009697318: add x0, x0, #0x328
fffffff00969731c: mov x1, x21
fffffff009697320: bl 0xfffffff0096a3590
fffffff009697324: cbz x0, 0xfffffff009697898
fffffff009697328: mov x23, x0
fffffff00969732c: str x28, [sp]
fffffff009697330: adrp x2, 0xfffffff0077b5000
fffffff009697334: add x2, x2, #0x397
fffffff009697338: sub x0, x29, #0x80
fffffff00969733c: mov w1, #0x20
fffffff009697340: bl 0xfffffff0096a37e0
fffffff009697344: ldr x0, [x19, #168]
fffffff009697348: mov x17, x0
fffffff00969734c: ldr x16, [x0]
fffffff009697350: movk x17, #0xcda1, lsl #48
fffffff009697354: autda x16, x17
fffffff009697358: mov x17, x16
fffffff00969735c: xpacd x17
fffffff009697360: cmp x16, x17
fffffff009697364: b.eq 0xfffffff00969736c
fffffff009697368: brk #0xc472
fffffff00969736c: add x8, x16, #0x118
fffffff009697370: ldr x9, [x16, #280]
fffffff009697374: sub x1, x29, #0x80
fffffff009697378: mov x17, x8
fffffff00969737c: movk x17, #0x37a5, lsl #48
fffffff009697380: blraa x9, x17
fffffff009697384: mov x1, x25
fffffff009697388: bl 0xfffffff0096a3640
fffffff00969738c: cbz x0, 0xfffffff009697444
fffffff009697390: mov x26, x0
fffffff009697394: str x27, [sp, #64]
fffffff009697398: ldr x16, [x0]
fffffff00969739c: mov x17, x0
fffffff0096973a0: movk x17, #0xcda1, lsl #48
fffffff0096973a4: autda x16, x17
fffffff0096973a8: ldr x8, [x16, #216]!
fffffff0096973ac: movk x16, #0xd240, lsl #48
fffffff0096973b0: blraa x8, x16
fffffff0096973b4: mov x25, x0
fffffff0096973b8: ldr x16, [x26]
fffffff0096973bc: mov x17, x26
fffffff0096973c0: movk x17, #0xcda1, lsl #48
fffffff0096973c4: autda x16, x17
fffffff0096973c8: ldr x8, [x16, #160]!
fffffff0096973cc: mov x0, x26
fffffff0096973d0: movk x16, #0xbb9b, lsl #48
fffffff0096973d4: blraa x8, x16
fffffff0096973d8: mov x27, x0
fffffff0096973dc: and w8, w0, #0xfffffffc
fffffff0096973e0: str w8, [sp, #76]
fffffff0096973e4: ldr x16, [x26]
fffffff0096973e8: mov x17, x26
fffffff0096973ec: movk x17, #0xcda1, lsl #48
fffffff0096973f0: autda x16, x17
fffffff0096973f4: ldr x8, [x16, #160]!
fffffff0096973f8: mov x0, x26
fffffff0096973fc: movk x16, #0xbb9b, lsl #48
fffffff009697400: blraa x8, x16
fffffff009697404: ldr w8, [sp, #76]
fffffff009697408: cmp w8, w0
fffffff00969740c: b.ne 0xfffffff0096978a4
fffffff009697410: cmp w27, #0x4
fffffff009697414: b.cc 0xfffffff0096978b0
fffffff009697418: mov x8, #0x0
fffffff00969741c: lsr w9, w27, #2
fffffff009697420: mov w10, #0x1
fffffff009697424: ldr x27, [sp, #64]
fffffff009697428: ldr w11, [x25, x8, lsl #2]
fffffff00969742c: cmp w11, w21
fffffff009697430: b.cs 0xfffffff0096977b0
fffffff009697434: strb w10, [x23, x11]
fffffff009697438: add x8, x8, #0x1
fffffff00969743c: subs x9, x9, #0x1
fffffff009697440: b.ne 0xfffffff009697428
fffffff009697444: mov x8, #0x0
fffffff009697448: mov x2, #0x0
fffffff00969744c: add x9, x20, #0x928
fffffff009697450: mov w10, #0x3fff
fffffff009697454: add x11, sp, #0x50
fffffff009697458: mov x17, #0x0
fffffff00969745c: lsl x12, x8, #6
fffffff009697460: sub x12, x12, x8, lsl #3
fffffff009697464: cmp x12, w12, sxtw
fffffff009697468: add x13, x22, w12, sxtw
fffffff00969746c: add x16, x22, x12
fffffff009697470: movk x16, #0x2bad, lsl #48
fffffff009697474: csel x13, x13, x16, eq
fffffff009697478: str wzr, [x13]
fffffff00969747c: ldrb w12, [x24, #50]
fffffff009697480: and w14, w12, #0x3
fffffff009697484: str w14, [x13]
fffffff009697488: ldrb w12, [x24, #49]
fffffff00969748c: bfi w14, w12, #4, #1
fffffff009697490: str w14, [x13]
fffffff009697494: ldrb w12, [x24, #49]
fffffff009697498: lsr w12, w12, #1
fffffff00969749c: bfi w14, w12, #5, #1
fffffff0096974a0: str w14, [x13]
fffffff0096974a4: ldrb w12, [x24, #48]
fffffff0096974a8: mov x15, x14
fffffff0096974ac: bfi w15, w12, #8, #2
fffffff0096974b0: str w15, [x13]
fffffff0096974b4: ldp x12, x15, [x24]
fffffff0096974b8: stp x12, x15, [x13, #8]
fffffff0096974bc: add x0, x24, #0x10
fffffff0096974c0: add x1, x13, #0x18
fffffff0096974c4: mov w3, #0x4
fffffff0096974c8: lsl x4, x17, #3
fffffff0096974cc: cmp x4, w4, sxtw
fffffff0096974d0: add x5, x0, w4, sxtw
fffffff0096974d4: add x16, x0, x4
fffffff0096974d8: movk x16, #0x2bad, lsl #48
fffffff0096974dc: csel x5, x5, x16, eq
fffffff0096974e0: cmp x4, w4, sxtw
fffffff0096974e4: add x6, x1, w4, sxtw
fffffff0096974e8: add x16, x1, x4
fffffff0096974ec: movk x16, #0x2bad, lsl #48
fffffff0096974f0: csel x6, x6, x16, eq
fffffff0096974f4: ldr x16, [x5]
fffffff0096974f8: str x16, [x6]
fffffff0096974fc: add x17, x17, #0x1
fffffff009697500: subs x3, x3, #0x1
fffffff009697504: b.ne 0xfffffff0096974c8
fffffff009697508: ldr x16, [x24]
fffffff00969750c: ldr x17, [x19, #3160]
fffffff009697510: cmp x16, x17
fffffff009697514: b.cs 0xfffffff00969754c
fffffff009697518: ldr x0, [x24, #8]
fffffff00969751c: cmp x0, x17
fffffff009697520: b.cs 0xfffffff00969754c
fffffff009697524: cmp x8, w8, sxtw
fffffff009697528: add x17, x23, w8, sxtw
fffffff00969752c: add x16, x23, x8
fffffff009697530: movk x16, #0x2bad, lsl #48
fffffff009697534: csel x17, x17, x16, eq
fffffff009697538: ldrb w16, [x17]
fffffff00969753c: tbz w16, #0, 0xfffffff0096975e0
fffffff009697540: ldrb w16, [x19, #2456]
fffffff009697544: tbz w16, #0, 0xfffffff0096977d4
fffffff009697548: b 0xfffffff0096975e0
fffffff00969754c: ldr w17, [x20, #2376]
fffffff009697550: cbz w17, 0xfffffff0096975a4
fffffff009697554: mov x0, #0x0
fffffff009697558: add x16, x16, x10
fffffff00969755c: and x1, x16, #0xffffffffffffc000
fffffff009697560: add x3, x9, x0, lsl #4
fffffff009697564: eor x16, x9, x3
fffffff009697568: tst x16, #0xffc0000000000000
fffffff00969756c: b.eq 0xfffffff009697574
fffffff009697570: movk x3, #0xc8a2, lsl #48
fffffff009697574: ldr x16, [x3]
fffffff009697578: cmp x16, x1
fffffff00969757c: b.ne 0xfffffff009697598
fffffff009697580: ldr x16, [x3, #8]
fffffff009697584: ldr x3, [x24, #8]
fffffff009697588: add x3, x3, x10
fffffff00969758c: and x3, x3, #0xffffffffffffc000
fffffff009697590: cmp x16, x3
fffffff009697594: b.eq 0xfffffff0096975c4
fffffff009697598: add x0, x0, #0x1
fffffff00969759c: subs x17, x17, #0x1
fffffff0096975a0: b.ne 0xfffffff009697560
fffffff0096975a4: cmp x8, w8, sxtw
fffffff0096975a8: add x17, x23, w8, sxtw
fffffff0096975ac: add x16, x23, x8
fffffff0096975b0: movk x16, #0x2bad, lsl #48
fffffff0096975b4: csel x17, x17, x16, eq
fffffff0096975b8: ldrb w16, [x17]
fffffff0096975bc: tbz w16, #0, 0xfffffff0096977bc
fffffff0096975c0: b 0xfffffff0096975e0
fffffff0096975c4: cmp x8, w8, sxtw
fffffff0096975c8: add x17, x23, w8, sxtw
fffffff0096975cc: add x16, x23, x8
fffffff0096975d0: movk x16, #0x2bad, lsl #48
fffffff0096975d4: csel x17, x17, x16, eq
fffffff0096975d8: ldrb w16, [x17]
fffffff0096975dc: tbnz w16, #0, 0xfffffff0096977c8
fffffff0096975e0: cmp x15, x12
fffffff0096975e4: b.cc 0xfffffff009697780
fffffff0096975e8: and w13, w14, #0x3
fffffff0096975ec: sub w13, w13, #0x1
fffffff0096975f0: cmp w13, #0x1
fffffff0096975f4: b.hi 0xfffffff0096976bc
fffffff0096975f8: add x15, x15, x10
fffffff0096975fc: lsr x13, x12, #14
fffffff009697600: lsr x14, x15, #14
fffffff009697604: ldr w16, [x19, #2484]
fffffff009697608: cmp w16, w13
fffffff00969760c: b.ls 0xfffffff009697618
fffffff009697610: cmp w16, w14
fffffff009697614: b.hi 0xfffffff0096976bc
fffffff009697618: ldr w17, [x19, #2488]
fffffff00969761c: add w17, w17, w16
fffffff009697620: cmp w17, w13
fffffff009697624: b.ls 0xfffffff0096976bc
fffffff009697628: and x12, x12, #0xffffffffffffc000
fffffff00969762c: and x15, x15, #0xffffffffffffc000
fffffff009697630: cmp w16, w14
fffffff009697634: ccmp w16, w13, #0x0, cc
fffffff009697638: lsl w13, w16, #14
fffffff00969763c: csel x13, x13, x12, hi
fffffff009697640: lsl w12, w17, #14
fffffff009697644: cmp w17, w14
fffffff009697648: csel x12, x12, x15, cc
fffffff00969764c: mov x14, #0x0
fffffff009697650: cbz x2, 0xfffffff0096976a8
fffffff009697654: mov w15, #0x1
fffffff009697658: add x17, x11, x14, lsl #4
fffffff00969765c: ldr x16, [x17, #8]
fffffff009697660: cmp x13, x16
fffffff009697664: b.hi 0xfffffff009697674
fffffff009697668: ldr x0, [x17]
fffffff00969766c: cmp x12, x0
fffffff009697670: b.cs 0xfffffff009697688
fffffff009697674: mov w14, w15
fffffff009697678: cmp x2, w15, uxtw
fffffff00969767c: add w15, w15, #0x1
fffffff009697680: b.hi 0xfffffff009697658
fffffff009697684: b 0xfffffff0096976a8
fffffff009697688: cmp x0, x13
fffffff00969768c: csel x15, x0, x13, cc
fffffff009697690: cmp x16, x12
fffffff009697694: csel x12, x16, x12, hi
fffffff009697698: ccmp x0, x13, #0x2, cs
fffffff00969769c: b.ls 0xfffffff0096976a4
fffffff0096976a0: stp x15, x12, [x17]
fffffff0096976a4: mov x13, x15
fffffff0096976a8: cmp x2, x14
fffffff0096976ac: b.ne 0xfffffff0096976bc
fffffff0096976b0: add x14, x11, x2, lsl #4
fffffff0096976b4: stp x13, x12, [x14]
fffffff0096976b8: add x2, x2, #0x1
fffffff0096976bc: add x8, x8, #0x1
fffffff0096976c0: add x24, x24, #0x34
fffffff0096976c4: cmp x8, x21
fffffff0096976c8: b.ne 0xfffffff009697458
fffffff0096976cc: cbz x2, 0xfffffff0096976dc
fffffff0096976d0: add x1, sp, #0x50
fffffff0096976d4: mov x0, x19
fffffff0096976d8: bl 0xfffffff0096a36a0
fffffff0096976dc: str w21, [x27, #44]
fffffff0096976e0: str x22, [x27, #32]
fffffff0096976e4: adrp x0, 0xfffffff008099000
fffffff0096976e8: add x0, x0, #0x378
fffffff0096976ec: mov x1, x23
fffffff0096976f0: mov x2, x21
fffffff0096976f4: bl 0xfffffff0096a3530
fffffff0096976f8: ldur x8, [x29, #-96]
fffffff0096976fc: adrp x9, 0xfffffff008099000
fffffff009697700: ldr x9, [x9, #1560]
fffffff009697704: ldr x9, [x9]
fffffff009697708: cmp x9, x8
fffffff00969770c: b.ne 0xfffffff00969782c
fffffff009697710: add sp, sp, #0x480
fffffff009697714: ldp x29, x30, [sp, #80]
fffffff009697718: ldp x20, x19, [sp, #64]
fffffff00969771c: ldp x22, x21, [sp, #48]
fffffff009697720: ldp x24, x23, [sp, #32]
fffffff009697724: ldp x26, x25, [sp, #16]
fffffff009697728: ldp x28, x27, [sp], #96
fffffff00969772c: retab
fffffff009697730: ldr x8, [x19, #3120]
fffffff009697734: mov w9, #0x12a7
fffffff009697738: adrp x10, 0xfffffff0077b2000
fffffff00969773c: add x10, x10, #0xfbc
fffffff009697740: stp x10, x9, [sp, #8]
fffffff009697744: str x8, [sp]
fffffff009697748: adrp x0, 0xfffffff0077b2000
fffffff00969774c: add x0, x0, #0xfa1
fffffff009697750: bl 0xfffffff0096a3770
fffffff009697754: ldr x9, [x19, #3120]
fffffff009697758: ldp x10, x11, [x11]
fffffff00969775c: mov w12, #0x12d3
fffffff009697760: adrp x13, 0xfffffff0077b3000
fffffff009697764: add x13, x13, #0x61
fffffff009697768: stp x13, x12, [sp, #32]
fffffff00969776c: stp x10, x11, [sp, #16]
fffffff009697770: stp x9, x8, [sp]
fffffff009697774: adrp x0, 0xfffffff0077b5000
fffffff009697778: add x0, x0, #0x2e7
fffffff00969777c: bl 0xfffffff0096a3770
fffffff009697780: ldr x9, [x19, #3120]
fffffff009697784: ldp x11, x10, [x13, #8]
fffffff009697788: mov w12, #0x1358
fffffff00969778c: str x12, [sp, #48]
fffffff009697790: adrp x12, 0xfffffff0077b3000
fffffff009697794: add x12, x12, #0x61
fffffff009697798: stp x28, x12, [sp, #32]
fffffff00969779c: stp x11, x8, [sp, #16]
fffffff0096977a0: adrp x0, 0xfffffff0077b5000
fffffff0096977a4: add x0, x0, #0x3b0
fffffff0096977a8: stp x9, x10, [sp]
fffffff0096977ac: bl 0xfffffff0096a3770
fffffff0096977b0: ldr x8, [x19, #3120]
fffffff0096977b4: mov w9, #0x1319
fffffff0096977b8: b 0xfffffff0096977dc
fffffff0096977bc: ldr x8, [x19, #3120]
fffffff0096977c0: mov w9, #0x134c
fffffff0096977c4: b 0xfffffff0096977dc
fffffff0096977c8: ldr x8, [x19, #3120]
fffffff0096977cc: mov w9, #0x1348
fffffff0096977d0: b 0xfffffff0096977dc
fffffff0096977d4: ldr x8, [x19, #3120]
fffffff0096977d8: mov w9, #0x1353
fffffff0096977dc: adrp x10, 0xfffffff0077b2000
fffffff0096977e0: add x10, x10, #0xfbc
fffffff0096977e4: stp x10, x9, [sp, #8]
fffffff0096977e8: str x8, [sp]
fffffff0096977ec: adrp x0, 0xfffffff0077b3000
fffffff0096977f0: add x0, x0, #0x2c3
fffffff0096977f4: bl 0xfffffff0096a3770
fffffff0096977f8: ldr x8, [x19, #3120]
fffffff0096977fc: mov w9, #0x12a3
fffffff009697800: b 0xfffffff009697738
fffffff009697804: ldr x8, [x19, #3120]
fffffff009697808: mov w9, #0x12dc
fffffff00969780c: str x9, [sp, #32]
fffffff009697810: adrp x9, 0xfffffff0077b3000
fffffff009697814: add x9, x9, #0x61
fffffff009697818: stp x28, x9, [sp, #16]
fffffff00969781c: stp x8, x21, [sp]
fffffff009697820: adrp x0, 0xfffffff0077b5000
fffffff009697824: add x0, x0, #0x33b
fffffff009697828: bl 0xfffffff0096a3770
fffffff00969782c: bl 0xfffffff0096a3720
fffffff009697830: ldr x8, [x19, #3120]
fffffff009697834: mov w9, #0x12b0
fffffff009697838: b 0xfffffff009697738
fffffff00969783c: ldr x8, [x19, #3120]
fffffff009697840: mov w9, #0x12ea
fffffff009697844: b 0xfffffff009697738
fffffff009697848: ldr x8, [x19, #3120]
fffffff00969784c: mov w9, #0x12b7
fffffff009697850: b 0xfffffff009697738
fffffff009697854: ldr x8, [x19, #3120]
fffffff009697858: mov w9, #0x12bb
fffffff00969785c: b 0xfffffff009697738
fffffff009697860: ldr x8, [x19, #3120]
fffffff009697864: mov w9, #0x12bd
fffffff009697868: b 0xfffffff009697738
fffffff00969786c: mov x0, x19
fffffff009697870: bl 0xfffffff0096a3238
fffffff009697874: ldr x8, [x19, #3120]
fffffff009697878: mov w9, #0x12f2
fffffff00969787c: b 0xfffffff009697738
fffffff009697880: ldr x8, [x19, #3120]
fffffff009697884: mov w9, #0x12f9
fffffff009697888: b 0xfffffff009697738
fffffff00969788c: ldr x8, [x19, #3120]
fffffff009697890: mov w9, #0x1302
fffffff009697894: b 0xfffffff009697738
fffffff009697898: ldr x8, [x19, #3120]
fffffff00969789c: mov w9, #0x1306
fffffff0096978a0: b 0xfffffff009697738
fffffff0096978a4: ldr x8, [x19, #3120]
fffffff0096978a8: mov w9, #0x130f
fffffff0096978ac: b 0xfffffff0096977dc
fffffff0096978b0: ldr x8, [x19, #3120]
fffffff0096978b4: mov w9, #0x1313
fffffff0096978b8: b 0xfffffff0096977dc
fffffff0096978bc: bti c
fffffff0096978c0: pacibsp
fffffff0096978c4: sub sp, sp, #0x50
fffffff0096978c8: stp x22, x21, [sp, #32]
fffffff0096978cc: stp x20, x19, [sp, #48]
fffffff0096978d0: stp x29, x30, [sp, #64]
fffffff0096978d4: add x29, sp, #0x40
fffffff0096978d8: movi v0.2d, #0x0
fffffff0096978dc: str q0, [x0, #6112]
fffffff0096978e0: str q0, [x0, #6096]
fffffff0096978e4: str q0, [x0, #6080]
fffffff0096978e8: ldr w8, [x0, #184]
fffffff0096978ec: cmp w8, #0x2
fffffff0096978f0: b.ne 0xfffffff009697a80
fffffff0096978f4: mov x19, x0
fffffff0096978f8: ldr w8, [x0, #6064]
fffffff0096978fc: cbz w8, 0xfffffff009697a80
fffffff009697900: ldr x0, [x19, #168]
fffffff009697904: ldr x16, [x0]
fffffff009697908: mov x17, x0
fffffff00969790c: movk x17, #0xcda1, lsl #48
fffffff009697910: autda x16, x17
fffffff009697914: mov x17, #0x118
fffffff009697918: add x16, x16, x17
fffffff00969791c: ldr x8, [x16]
fffffff009697920: adrp x1, 0xfffffff0077b5000
fffffff009697924: add x1, x1, #0x4c3
fffffff009697928: movk x16, #0x37a5, lsl #48
fffffff00969792c: blraa x8, x16
fffffff009697930: adrp x8, 0xfffffff008099000
fffffff009697934: ldr x8, [x8, #1544]
fffffff009697938: ldr x20, [x8]
fffffff00969793c: mov x1, x20
fffffff009697940: bl 0xfffffff0096a3640
fffffff009697944: cbz x0, 0xfffffff009697ab8
fffffff009697948: mov x21, x0
fffffff00969794c: ldr x16, [x0]
fffffff009697950: mov x17, x0
fffffff009697954: movk x17, #0xcda1, lsl #48
fffffff009697958: autda x16, x17
fffffff00969795c: ldr x8, [x16, #160]!
fffffff009697960: movk x16, #0xbb9b, lsl #48
fffffff009697964: blraa x8, x16
fffffff009697968: mov w8, w0
fffffff00969796c: ldr w9, [x19, #5336]
fffffff009697970: ldr w10, [x19, #6064]
fffffff009697974: umull x9, w9, w10
fffffff009697978: cmp x8, x9, lsl #2
fffffff00969797c: b.ne 0xfffffff009697ac0
fffffff009697980: mov x8, x21
fffffff009697984: movk x8, #0xcda1, lsl #48
fffffff009697988: ldr x16, [x21]
fffffff00969798c: autda x16, x8
fffffff009697990: ldr x8, [x16, #216]!
fffffff009697994: mov x0, x21
fffffff009697998: movk x16, #0xd240, lsl #48
fffffff00969799c: blraa x8, x16
fffffff0096979a0: ldr w14, [x19, #6064]
fffffff0096979a4: cbz w14, 0xfffffff009697a34
fffffff0096979a8: mov w8, #0x0
fffffff0096979ac: mov x9, #0x0
fffffff0096979b0: ldr w10, [x19, #5336]
fffffff0096979b4: mov w11, #0x14e0
fffffff0096979b8: add x11, x19, x11
fffffff0096979bc: mov w12, #0x70
fffffff0096979c0: mov x13, #0x18
fffffff0096979c4: cbz w10, 0xfffffff009697a24
fffffff0096979c8: mov x14, #0x0
fffffff0096979cc: mov x15, x10
fffffff0096979d0: mov x17, x8
fffffff0096979d4: add x1, x11, x9, lsl #2
fffffff0096979d8: eor x16, x11, x1
fffffff0096979dc: tst x16, #0xffc0000000000000
fffffff0096979e0: b.eq 0xfffffff0096979e8
fffffff0096979e4: movk x1, #0xc8a2, lsl #48
fffffff0096979e8: ubfiz x16, x17, #2, #32
fffffff0096979ec: cmp x16, w16, sxtw
fffffff0096979f0: add x2, x0, w16, sxtw
fffffff0096979f4: add x16, x0, x16
fffffff0096979f8: movk x16, #0x2bad, lsl #48
fffffff0096979fc: csel x2, x2, x16, eq
fffffff009697a00: ldr w16, [x2]
fffffff009697a04: cbz w16, 0xfffffff009697a94
fffffff009697a08: madd x2, x14, x12, x13
fffffff009697a0c: str w16, [x1, x2]
fffffff009697a10: add x14, x14, #0x1
fffffff009697a14: add w17, w17, #0x1
fffffff009697a18: subs x15, x15, #0x1
fffffff009697a1c: b.ne 0xfffffff0096979e8
fffffff009697a20: ldr w14, [x19, #6064]
fffffff009697a24: add x9, x9, #0x1
fffffff009697a28: add w8, w8, w10
fffffff009697a2c: cmp x9, x14
fffffff009697a30: b.cc 0xfffffff0096979c4
fffffff009697a34: ldr x0, [x19, #168]
fffffff009697a38: ldr x16, [x0]
fffffff009697a3c: mov x17, x0
fffffff009697a40: movk x17, #0xcda1, lsl #48
fffffff009697a44: autda x16, x17
fffffff009697a48: mov x17, #0x118
fffffff009697a4c: add x16, x16, x17
fffffff009697a50: ldr x8, [x16]
fffffff009697a54: adrp x1, 0xfffffff0077b5000
fffffff009697a58: add x1, x1, #0x4e0
fffffff009697a5c: movk x16, #0x37a5, lsl #48
fffffff009697a60: blraa x8, x16
fffffff009697a64: mov x1, x20
fffffff009697a68: bl 0xfffffff0096a3640
fffffff009697a6c: cbz x0, 0xfffffff009697a80
fffffff009697a70: mov w8, #0x16a0
fffffff009697a74: add x8, x19, x8
fffffff009697a78: mov w9, #0x1
fffffff009697a7c: strb w9, [x8]
fffffff009697a80: ldp x29, x30, [sp, #64]
fffffff009697a84: ldp x20, x19, [sp, #48]
fffffff009697a88: ldp x22, x21, [sp, #32]
fffffff009697a8c: add sp, sp, #0x50
fffffff009697a90: retab
fffffff009697a94: ldr x8, [x19, #3120]
fffffff009697a98: mov w9, #0x14e7
fffffff009697a9c: adrp x10, 0xfffffff0077b2000
fffffff009697aa0: add x10, x10, #0xfbc
fffffff009697aa4: stp x10, x9, [sp, #8]
fffffff009697aa8: str x8, [sp]
fffffff009697aac: adrp x0, 0xfffffff0077b2000
fffffff009697ab0: add x0, x0, #0xfa1
fffffff009697ab4: bl 0xfffffff0096a3770
fffffff009697ab8: mov x0, x19
fffffff009697abc: bl 0xfffffff0096a326c
fffffff009697ac0: ldr x8, [x19, #3120]
fffffff009697ac4: mov w9, #0x14dd
fffffff009697ac8: b 0xfffffff009697a9c
fffffff009697acc: bti c
fffffff009697ad0: pacibsp
fffffff009697ad4: sub sp, sp, #0x50
fffffff009697ad8: stp x22, x21, [sp, #32]
fffffff009697adc: stp x20, x19, [sp, #48]
fffffff009697ae0: stp x29, x30, [sp, #64]
fffffff009697ae4: add x29, sp, #0x40
fffffff009697ae8: ldr w8, [x0, #184]
fffffff009697aec: cmp w8, #0x2
fffffff009697af0: b.ne 0xfffffff009697bb0
fffffff009697af4: mov x21, x1
fffffff009697af8: mov x19, x0
fffffff009697afc: cmp w1, #0x2
fffffff009697b00: b.cs 0xfffffff009697bc4
fffffff009697b04: ldr w8, [x3, #4]
fffffff009697b08: cmp w8, #0x2
fffffff009697b0c: b.cs 0xfffffff009697bd0
fffffff009697b10: mov x20, x2
fffffff009697b14: add x0, x3, #0x8
fffffff009697b18: bl 0xfffffff0096a36f0
fffffff009697b1c: mov w8, #0x17c0
fffffff009697b20: add x8, x19, x8
fffffff009697b24: mov w9, #0x18
fffffff009697b28: umull x9, w21, w9
fffffff009697b2c: cmp x9, w9, sxtw
fffffff009697b30: add x21, x8, w9, sxtw
fffffff009697b34: add x16, x8, x9
fffffff009697b38: movk x16, #0x2bad, lsl #48
fffffff009697b3c: csel x21, x21, x16, eq
fffffff009697b40: str x0, [x21]
fffffff009697b44: ldr x0, [x19, #168]
fffffff009697b48: ldr x16, [x0]
fffffff009697b4c: mov x17, x0
fffffff009697b50: movk x17, #0xcda1, lsl #48
fffffff009697b54: autda x16, x17
fffffff009697b58: mov x17, x16
fffffff009697b5c: xpacd x17
fffffff009697b60: cmp x16, x17
fffffff009697b64: b.eq 0xfffffff009697b6c
fffffff009697b68: brk #0xc472
fffffff009697b6c: add x8, x16, #0x3d0
fffffff009697b70: ldr x9, [x16, #976]
fffffff009697b74: mov x1, x20
fffffff009697b78: mov w2, #0x0
fffffff009697b7c: mov x17, x8
fffffff009697b80: movk x17, #0xd52d, lsl #48
fffffff009697b84: blraa x9, x17
fffffff009697b88: str x0, [x21, #8]
fffffff009697b8c: cbz x0, 0xfffffff009697bdc
fffffff009697b90: ldr x16, [x0]
fffffff009697b94: mov x17, x0
fffffff009697b98: movk x17, #0xcda1, lsl #48
fffffff009697b9c: autda x16, x17
fffffff009697ba0: ldr x8, [x16, #120]!
fffffff009697ba4: movk x16, #0x34f6, lsl #48
fffffff009697ba8: blraa x8, x16
fffffff009697bac: str x0, [x21, #16]
fffffff009697bb0: ldp x29, x30, [sp, #64]
fffffff009697bb4: ldp x20, x19, [sp, #48]
fffffff009697bb8: ldp x22, x21, [sp, #32]
fffffff009697bbc: add sp, sp, #0x50
fffffff009697bc0: retab
fffffff009697bc4: ldr x8, [x19, #3120]
fffffff009697bc8: mov w9, #0x1501
fffffff009697bcc: b 0xfffffff009697be4
fffffff009697bd0: ldr x8, [x19, #3120]
fffffff009697bd4: mov w9, #0x1506
fffffff009697bd8: b 0xfffffff009697be4
fffffff009697bdc: ldr x8, [x19, #3120]
fffffff009697be0: mov w9, #0x150c
fffffff009697be4: adrp x10, 0xfffffff0077b2000
fffffff009697be8: add x10, x10, #0xfbc
fffffff009697bec: stp x10, x9, [sp, #8]
fffffff009697bf0: str x8, [sp]
fffffff009697bf4: adrp x0, 0xfffffff0077b2000
fffffff009697bf8: add x0, x0, #0xfa1
fffffff009697bfc: bl 0xfffffff0096a3770
fffffff009697c00: bti c
fffffff009697c04: mov w8, #0x1
fffffff009697c08: strb w8, [x0, #3108]
fffffff009697c0c: ldr w8, [x0, #3240]
fffffff009697c10: cbz w8, 0xfffffff009697c74
fffffff009697c14: pacibsp
fffffff009697c18: stp x22, x21, [sp, #-48]!
fffffff009697c1c: stp x20, x19, [sp, #16]
fffffff009697c20: stp x29, x30, [sp, #32]
fffffff009697c24: add x29, sp, #0x20
fffffff009697c28: mov x19, x0
fffffff009697c2c: mov x20, #0x0
fffffff009697c30: add x21, x0, #0xcb0
fffffff009697c34: ldr x0, [x21, x20, lsl #3]
fffffff009697c38: ldr x16, [x0]
fffffff009697c3c: mov x17, x0
fffffff009697c40: movk x17, #0xcda1, lsl #48
fffffff009697c44: autda x16, x17
fffffff009697c48: ldr x8, [x16, #176]!
fffffff009697c4c: movk x16, #0x9b16, lsl #48
fffffff009697c50: blraa x8, x16
fffffff009697c54: add x20, x20, #0x1
fffffff009697c58: ldr w8, [x19, #3240]
fffffff009697c5c: cmp x20, x8
fffffff009697c60: b.cc 0xfffffff009697c34
fffffff009697c64: ldp x29, x30, [sp, #32]
fffffff009697c68: ldp x20, x19, [sp, #16]
fffffff009697c6c: ldp x22, x21, [sp], #48
fffffff009697c70: autibsp
fffffff009697c74: ret
fffffff009697c78: bti c
fffffff009697c7c: pacibsp
fffffff009697c80: stp x22, x21, [sp, #-48]!
fffffff009697c84: stp x20, x19, [sp, #16]
fffffff009697c88: stp x29, x30, [sp, #32]
fffffff009697c8c: add x29, sp, #0x20
fffffff009697c90: mov x19, x0
fffffff009697c94: adrp x8, 0xfffffff008099000
fffffff009697c98: ldr x8, [x8, #1568]
fffffff009697c9c: ldr x8, [x8]
fffffff009697ca0: cmp x1, x8
fffffff009697ca4: b.eq 0xfffffff009697ce4
fffffff009697ca8: adrp x8, 0xfffffff008099000
fffffff009697cac: ldr x8, [x8, #1552]
fffffff009697cb0: add x7, x8, #0x3b8
fffffff009697cb4: ldr x16, [x8, #952]
fffffff009697cb8: mov x0, x19
fffffff009697cbc: ldp x29, x30, [sp, #32]
fffffff009697cc0: ldp x20, x19, [sp, #16]
fffffff009697cc4: ldp x22, x21, [sp], #48
fffffff009697cc8: autibsp
fffffff009697ccc: eor x17, x30, x30, lsl #1
fffffff009697cd0: tbz x17, #62, 0xfffffff009697cd8
fffffff009697cd4: brk #0xc471
fffffff009697cd8: mov x17, x7
fffffff009697cdc: movk x17, #0x988, lsl #48
fffffff009697ce0: braa x16, x17
fffffff009697ce4: mov x0, x19
fffffff009697ce8: bl 0xfffffff0096a36b0
fffffff009697cec: ldrb w8, [x19, #3180]
fffffff009697cf0: tbz w8, #0, 0xfffffff009697cfc
fffffff009697cf4: ldrb w8, [x19, #3175]
fffffff009697cf8: tbnz w8, #0, 0xfffffff009697d38
fffffff009697cfc: ldrb w8, [x19, #3174]
fffffff009697d00: tbnz w8, #0, 0xfffffff009697d28
fffffff009697d04: ldrb w8, [x19, #3168]
fffffff009697d08: tbz w8, #0, 0xfffffff009697d20
fffffff009697d0c: mov x0, x19
fffffff009697d10: mov w1, #0x0
fffffff009697d14: mov w2, #0x1
fffffff009697d18: bl 0xfffffff009697da0
fffffff009697d1c: b 0xfffffff009697d28
fffffff009697d20: ldrb w8, [x19, #3169]
fffffff009697d24: tbnz w8, #0, 0xfffffff009697d98
fffffff009697d28: ldrb w8, [x19, #3177]
fffffff009697d2c: tbnz w8, #0, 0xfffffff009697d38
fffffff009697d30: mov w8, #0x1
fffffff009697d34: strb w8, [x19, #3172]
fffffff009697d38: ldr w8, [x19, #3240]
fffffff009697d3c: cbz w8, 0xfffffff009697d78
fffffff009697d40: mov x20, #0x0
fffffff009697d44: add x21, x19, #0xcb0
fffffff009697d48: ldr x0, [x21, x20, lsl #3]
fffffff009697d4c: ldr x16, [x0]
fffffff009697d50: mov x17, x0
fffffff009697d54: movk x17, #0xcda1, lsl #48
fffffff009697d58: autda x16, x17
fffffff009697d5c: ldr x8, [x16, #184]!
fffffff009697d60: movk x16, #0x9a99, lsl #48
fffffff009697d64: blraa x8, x16
fffffff009697d68: add x20, x20, #0x1
fffffff009697d6c: ldr w8, [x19, #3240]
fffffff009697d70: cmp x20, x8
fffffff009697d74: b.cc 0xfffffff009697d48
fffffff009697d78: strb wzr, [x19, #3108]
fffffff009697d7c: mov x0, x19
fffffff009697d80: bl 0xfffffff0096a3670
fffffff009697d84: mov w0, #0x0
fffffff009697d88: ldp x29, x30, [sp, #32]
fffffff009697d8c: ldp x20, x19, [sp, #16]
fffffff009697d90: ldp x22, x21, [sp], #48
fffffff009697d94: retab
fffffff009697d98: mov x0, x19
fffffff009697d9c: bl 0xfffffff0096a329c
fffffff009697da0: bti c
fffffff009697da4: pacibsp
fffffff009697da8: sub sp, sp, #0xb0
fffffff009697dac: stp x28, x27, [sp, #80]
fffffff009697db0: stp x26, x25, [sp, #96]
fffffff009697db4: stp x24, x23, [sp, #112]
fffffff009697db8: stp x22, x21, [sp, #128]
fffffff009697dbc: stp x20, x19, [sp, #144]
fffffff009697dc0: stp x29, x30, [sp, #160]
fffffff009697dc4: add x29, sp, #0xa0
fffffff009697dc8: mov x20, x1
fffffff009697dcc: mov x19, x0
fffffff009697dd0: strb w2, [sp, #79]
fffffff009697dd4: mov w1, #0x1
fffffff009697dd8: bl 0xfffffff0096a3690
fffffff009697ddc: tbz w0, #0, 0xfffffff00969812c
fffffff009697de0: ldrb w8, [x19, #3168]
fffffff009697de4: tbz w8, #0, 0xfffffff009698138
fffffff009697de8: ldrb w8, [x19, #3180]
fffffff009697dec: tbz w8, #0, 0xfffffff009697df8
fffffff009697df0: ldrb w8, [x19, #3175]
fffffff009697df4: tbnz w8, #0, 0xfffffff009698144
fffffff009697df8: cbz w20, 0xfffffff009697e58
fffffff009697dfc: ldr x0, [x19, #3152]
fffffff009697e00: ldrb w8, [x0, #2810]
fffffff009697e04: tbz w8, #0, 0xfffffff009697ff0
fffffff009697e08: mov w1, #0x811c
fffffff009697e0c: mov x2, #0x0
fffffff009697e10: mov x3, #0x0
fffffff009697e14: mov x4, #0x0
fffffff009697e18: mov x5, #0x0
fffffff009697e1c: bl 0xfffffff0096a3790
fffffff009697e20: cbnz w0, 0xfffffff00969818c
fffffff009697e24: bl 0xfffffff0096a3760
fffffff009697e28: ldr x8, [x19, #3120]
fffffff009697e2c: adrp x9, 0xfffffff0077b4000
fffffff009697e30: add x9, x9, #0x226
fffffff009697e34: adrp x10, 0xfffffff0077b2000
fffffff009697e38: add x10, x10, #0xc50
fffffff009697e3c: cbz w0, 0xfffffff009697fdc
fffffff009697e40: stp x10, x9, [sp, #8]
fffffff009697e44: str x8, [sp]
fffffff009697e48: adrp x0, 0xfffffff0077b4000
fffffff009697e4c: add x0, x0, #0x1f0
fffffff009697e50: bl 0xfffffff0096a3570
fffffff009697e54: b 0xfffffff009697ff0
fffffff009697e58: ldr w8, [x19, #3208]
fffffff009697e5c: cbz w8, 0xfffffff009698028
fffffff009697e60: ldr w9, [x19, #5336]
fffffff009697e64: cbz w9, 0xfffffff009697fc4
fffffff009697e68: str w20, [sp, #72]
fffffff009697e6c: mov w21, #0x0
fffffff009697e70: mov w25, #0x230
fffffff009697e74: mov w26, #0x240
fffffff009697e78: mov w27, #0x250
fffffff009697e7c: mov w22, #0x0
fffffff009697e80: ldr x8, [x19, #3152]
fffffff009697e84: add x10, x8, #0x20
fffffff009697e88: ubfiz x11, x22, #7, #32
fffffff009697e8c: sub x11, x11, w22, uxtw #4
fffffff009697e90: ldr x10, [x10, x11]
fffffff009697e94: ldr w28, [x10, #4]
fffffff009697e98: ubfx w10, w28, #16, #3
fffffff009697e9c: ubfx w11, w28, #20, #3
fffffff009697ea0: cmp w10, w11
fffffff009697ea4: csel w23, w10, w11, hi
fffffff009697ea8: cbz w23, 0xfffffff009697f78
fffffff009697eac: mov x24, #0x0
fffffff009697eb0: mov w20, w22
fffffff009697eb4: mov x0, x19
fffffff009697eb8: bl 0xfffffff009698fa4
fffffff009697ebc: cmp w0, #0x203
fffffff009697ec0: b.hi 0xfffffff009697ef0
fffffff009697ec4: cmp x24, #0x4
fffffff009697ec8: b.cs 0xfffffff0096980fc
fffffff009697ecc: ldr x8, [x19, #3152]
fffffff009697ed0: add x9, x8, #0x20
fffffff009697ed4: lsl x10, x20, #7
fffffff009697ed8: sub x10, x10, x20, lsl #4
fffffff009697edc: ldr x9, [x9, x10]
fffffff009697ee0: orr x10, x25, x24, lsl #2
fffffff009697ee4: ldr w9, [x9, x10]
fffffff009697ee8: cbnz w9, 0xfffffff009697f70
fffffff009697eec: b 0xfffffff009697f60
fffffff009697ef0: cmp x24, #0x2
fffffff009697ef4: b.cs 0xfffffff0096980f0
fffffff009697ef8: ldr x8, [x19, #3152]
fffffff009697efc: add x9, x8, #0x20
fffffff009697f00: lsl x10, x20, #7
fffffff009697f04: sub x10, x10, x20, lsl #4
fffffff009697f08: ldr x11, [x9, x10]
fffffff009697f0c: orr x9, x26, x24, lsl #2
fffffff009697f10: ldr w9, [x11, x9]
fffffff009697f14: orr x10, x27, x24, lsl #2
fffffff009697f18: ldr w10, [x11, x10]
fffffff009697f1c: tbnz w28, #5, 0xfffffff009697f30
fffffff009697f20: mov w12, #0x0
fffffff009697f24: tbnz w28, #6, 0xfffffff009697f40
fffffff009697f28: mov w11, #0x0
fffffff009697f2c: b 0xfffffff009697f48
fffffff009697f30: cbnz x24, 0xfffffff009698108
fffffff009697f34: ldr w12, [x11, #608]
fffffff009697f38: ubfx w12, w12, #16, #5
fffffff009697f3c: tbz w28, #6, 0xfffffff009697f28
fffffff009697f40: ldr w11, [x11, #624]
fffffff009697f44: ubfx w11, w11, #16, #5
fffffff009697f48: ubfx w10, w10, #16, #5
fffffff009697f4c: ubfx w9, w9, #16, #5
fffffff009697f50: add w9, w10, w9
fffffff009697f54: add w9, w9, w12
fffffff009697f58: orr w9, w11, w9
fffffff009697f5c: cbnz w9, 0xfffffff009697f70
fffffff009697f60: add x24, x24, #0x1
fffffff009697f64: cmp x23, x24
fffffff009697f68: b.ne 0xfffffff009697eb4
fffffff009697f6c: mov x24, x23
fffffff009697f70: ldr w9, [x19, #5336]
fffffff009697f74: b 0xfffffff009697f7c
fffffff009697f78: mov w24, #0x0
fffffff009697f7c: cmp w24, w23
fffffff009697f80: b.cc 0xfffffff009697f90
fffffff009697f84: add w22, w22, #0x1
fffffff009697f88: cmp w22, w9
fffffff009697f8c: b.cc 0xfffffff009697e84
fffffff009697f90: cmp w22, w9
fffffff009697f94: b.cs 0xfffffff009697fbc
fffffff009697f98: mov w0, #0x1
fffffff009697f9c: bl 0xfffffff0096a3510
fffffff009697fa0: add w21, w21, #0x1
fffffff009697fa4: ldr w8, [x19, #3208]
fffffff009697fa8: cmp w21, w8
fffffff009697fac: b.cs 0xfffffff00969801c
fffffff009697fb0: ldr w9, [x19, #5336]
fffffff009697fb4: cbnz w9, 0xfffffff009697e7c
fffffff009697fb8: mov w22, #0x0
fffffff009697fbc: ldr w20, [sp, #72]
fffffff009697fc0: b 0xfffffff009697fd4
fffffff009697fc4: mov w21, #0x0
fffffff009697fc8: mov w23, #0x0
fffffff009697fcc: mov w24, #0x0
fffffff009697fd0: mov w22, #0x0
fffffff009697fd4: ldr w8, [x19, #3208]
fffffff009697fd8: b 0xfffffff009698020
fffffff009697fdc: stp x10, x9, [sp, #8]
fffffff009697fe0: str x8, [sp]
fffffff009697fe4: adrp x0, 0xfffffff0077b4000
fffffff009697fe8: add x0, x0, #0x1f0
fffffff009697fec: bl 0xfffffff0096a3740
fffffff009697ff0: ldr x0, [x19, #3152]
fffffff009697ff4: mov w1, #0x8110
fffffff009697ff8: mov x2, #0x0
fffffff009697ffc: mov x3, #0x0
fffffff009698000: mov x4, #0x0
fffffff009698004: mov x5, #0x0
fffffff009698008: bl 0xfffffff0096a3790
fffffff00969800c: cbz w0, 0xfffffff009698028
fffffff009698010: ldr x8, [x19, #3120]
fffffff009698014: mov w9, #0xd35
fffffff009698018: b 0xfffffff009698194
fffffff00969801c: ldr w20, [sp, #72]
fffffff009698020: cmp w21, w8
fffffff009698024: b.cs 0xfffffff00969815c
fffffff009698028: ldrb w8, [x19, #3177]
fffffff00969802c: tbnz w8, #0, 0xfffffff0096980bc
fffffff009698030: ldrb w8, [x19, #3181]
fffffff009698034: tbz w8, #0, 0xfffffff009698044
fffffff009698038: adrp x8, 0xfffffff00b466000
fffffff00969803c: ldr x0, [x8, #1008]
fffffff009698040: bl 0xfffffff0096a3550
fffffff009698044: ldr x0, [x19, #3152]
fffffff009698048: add x2, sp, #0x4f
fffffff00969804c: mov w1, #0x8116
fffffff009698050: mov w3, #0x1
fffffff009698054: mov x4, #0x0
fffffff009698058: mov x5, #0x0
fffffff00969805c: bl 0xfffffff0096a3790
fffffff009698060: cbnz w0, 0xfffffff009698150
fffffff009698064: ldrb w8, [x19, #3181]
fffffff009698068: tbz w8, #0, 0xfffffff009698078
fffffff00969806c: adrp x8, 0xfffffff00b466000
fffffff009698070: ldr x0, [x8, #1008]
fffffff009698074: bl 0xfffffff0096a3560
fffffff009698078: ldrb w8, [x19, #3176]
fffffff00969807c: ldrb w9, [sp, #79]
fffffff009698080: and w8, w8, w9
fffffff009698084: and w1, w8, #0x1
fffffff009698088: mov x0, x19
fffffff00969808c: bl 0xfffffff0096a1c1c
fffffff009698090: ldr w8, [x19, #5336]
fffffff009698094: cbz w8, 0xfffffff0096980bc
fffffff009698098: mov w21, #0x0
fffffff00969809c: mov x0, x19
fffffff0096980a0: mov x1, x21
fffffff0096980a4: mov x2, x20
fffffff0096980a8: bl 0xfffffff0096a1ed8
fffffff0096980ac: add w21, w21, #0x1
fffffff0096980b0: ldr w8, [x19, #5336]
fffffff0096980b4: cmp w21, w8
fffffff0096980b8: b.cc 0xfffffff00969809c
fffffff0096980bc: mov w8, #0x1
fffffff0096980c0: strb w8, [x19, #3174]
fffffff0096980c4: ldrb w9, [x19, #3173]
fffffff0096980c8: tbz w9, #0, 0xfffffff0096980d0
fffffff0096980cc: strb w8, [x19, #3172]
fffffff0096980d0: ldp x29, x30, [sp, #160]
fffffff0096980d4: ldp x20, x19, [sp, #144]
fffffff0096980d8: ldp x22, x21, [sp, #128]
fffffff0096980dc: ldp x24, x23, [sp, #112]
fffffff0096980e0: ldp x26, x25, [sp, #96]
fffffff0096980e4: ldp x28, x27, [sp, #80]
fffffff0096980e8: add sp, sp, #0xb0
fffffff0096980ec: retab
fffffff0096980f0: ldr x8, [x19, #3120]
fffffff0096980f4: mov w9, #0x375
fffffff0096980f8: b 0xfffffff009698110
fffffff0096980fc: ldr x8, [x19, #3120]
fffffff009698100: mov w9, #0x36f
fffffff009698104: b 0xfffffff009698110
fffffff009698108: ldr x8, [x19, #3120]
fffffff00969810c: mov w9, #0x37f
fffffff009698110: adrp x10, 0xfffffff0077b5000
fffffff009698114: add x10, x10, #0x59f
fffffff009698118: stp x10, x9, [sp, #8]
fffffff00969811c: str x8, [sp]
fffffff009698120: adrp x0, 0xfffffff0077b2000
fffffff009698124: add x0, x0, #0xfa1
fffffff009698128: bl 0xfffffff0096a3770
fffffff00969812c: ldr x8, [x19, #3120]
fffffff009698130: mov w9, #0xd21
fffffff009698134: b 0xfffffff009698194
fffffff009698138: ldr x8, [x19, #3120]
fffffff00969813c: mov w9, #0xd22
fffffff009698140: b 0xfffffff009698194
fffffff009698144: ldr x8, [x19, #3120]
fffffff009698148: mov w9, #0xd23
fffffff00969814c: b 0xfffffff009698194
fffffff009698150: ldr x8, [x19, #3120]
fffffff009698154: mov w9, #0xd84
fffffff009698158: b 0xfffffff009698194
fffffff00969815c: ldr x8, [x19, #3120]
fffffff009698160: ldr w9, [x19, #5336]
fffffff009698164: mov w10, #0xd79
fffffff009698168: adrp x11, 0xfffffff0077b3000
fffffff00969816c: add x11, x11, #0x61
fffffff009698170: stp x11, x10, [sp, #48]
fffffff009698174: stp x22, x9, [sp, #32]
fffffff009698178: stp x24, x23, [sp, #16]
fffffff00969817c: adrp x0, 0xfffffff0077b4000
fffffff009698180: add x0, x0, #0x23b
fffffff009698184: stp x8, x19, [sp]
fffffff009698188: bl 0xfffffff0096a3770
fffffff00969818c: ldr x8, [x19, #3120]
fffffff009698190: mov w9, #0xd2b
fffffff009698194: adrp x10, 0xfffffff0077b2000
fffffff009698198: add x10, x10, #0xfbc
fffffff00969819c: b 0xfffffff009698118
fffffff0096981a0: bti c
fffffff0096981a4: pacibsp
fffffff0096981a8: stp x22, x21, [sp, #-48]!
fffffff0096981ac: stp x20, x19, [sp, #16]
fffffff0096981b0: stp x29, x30, [sp, #32]
fffffff0096981b4: add x29, sp, #0x20
fffffff0096981b8: mov x19, x0
fffffff0096981bc: ldr w8, [x0, #3240]
fffffff0096981c0: cbz w8, 0xfffffff0096981fc
fffffff0096981c4: mov x20, #0x0
fffffff0096981c8: add x21, x19, #0xcb0
fffffff0096981cc: ldr x0, [x21, x20, lsl #3]
fffffff0096981d0: ldr x16, [x0]
fffffff0096981d4: mov x17, x0
fffffff0096981d8: movk x17, #0xcda1, lsl #48
fffffff0096981dc: autda x16, x17
fffffff0096981e0: ldr x8, [x16, #184]!
fffffff0096981e4: movk x16, #0x9a99, lsl #48
fffffff0096981e8: blraa x8, x16
fffffff0096981ec: add x20, x20, #0x1
fffffff0096981f0: ldr w8, [x19, #3240]
fffffff0096981f4: cmp x20, x8
fffffff0096981f8: b.cc 0xfffffff0096981cc
fffffff0096981fc: strb wzr, [x19, #3108]
fffffff009698200: ldp x29, x30, [sp, #32]
fffffff009698204: ldp x20, x19, [sp, #16]
fffffff009698208: ldp x22, x21, [sp], #48
fffffff00969820c: retab
fffffff009698210: bti c
fffffff009698214: pacibsp
fffffff009698218: stp x20, x19, [sp, #-32]!
fffffff00969821c: stp x29, x30, [sp, #16]
fffffff009698220: add x29, sp, #0x10
fffffff009698224: mov x19, x0
fffffff009698228: adrp x0, 0xfffffff008098000
fffffff00969822c: add x0, x0, #0xe18
fffffff009698230: bl 0xfffffff0096a3580
fffffff009698234: cbz x0, 0xfffffff0096982d8
fffffff009698238: ldr w8, [x19, #2484]
fffffff00969823c: lsr w9, w8, #26
fffffff009698240: cmp w9, #0x0
fffffff009698244: mov w9, #0x1902
fffffff009698248: movk w9, #0x70, lsl #16
fffffff00969824c: str w9, [x0]
fffffff009698250: mov w9, #0x400000
fffffff009698254: mov w10, #0x10000000
fffffff009698258: ldr w11, [x19, #5336]
fffffff00969825c: csel w9, w10, w9, ne
fffffff009698260: ldr w10, [x19, #2440]
fffffff009698264: stp w11, w10, [x0, #4]
fffffff009698268: mov w10, #0x100
fffffff00969826c: ldr w11, [x19, #5796]
fffffff009698270: stp w10, w11, [x0, #12]
fffffff009698274: ldr w11, [x19, #2444]
fffffff009698278: stp w11, w10, [x0, #20]
fffffff00969827c: ldr w10, [x19, #2464]
fffffff009698280: str w10, [x0, #28]
fffffff009698284: mov x10, #0x3ffffffc000
fffffff009698288: str x10, [x0, #32]
fffffff00969828c: mov w10, #0x4
fffffff009698290: str w10, [x0, #40]
fffffff009698294: ldr w10, [x19, #2468]
fffffff009698298: str x10, [x0, #48]
fffffff00969829c: ldr w10, [x19, #2508]
fffffff0096982a0: str w10, [x0, #84]
fffffff0096982a4: ldr w10, [x19, #2488]
fffffff0096982a8: stp w8, w10, [x0, #56]
fffffff0096982ac: str w9, [x0, #64]
fffffff0096982b0: add x8, x19, #0x9bc
fffffff0096982b4: ldr q0, [x8]
fffffff0096982b8: stur q0, [x0, #68]
fffffff0096982bc: str xzr, [x0, #88]
fffffff0096982c0: str wzr, [x0, #96]
fffffff0096982c4: ldr d0, [x19, #3200]
fffffff0096982c8: stur d0, [x0, #100]
fffffff0096982cc: ldrb w8, [x19, #3184]
fffffff0096982d0: and w8, w8, #0x1
fffffff0096982d4: strb w8, [x0, #108]
fffffff0096982d8: ldp x29, x30, [sp, #16]
fffffff0096982dc: ldp x20, x19, [sp], #32
fffffff0096982e0: retab
fffffff0096982e4: bti c
fffffff0096982e8: pacibsp
fffffff0096982ec: sub sp, sp, #0x50
fffffff0096982f0: stp x22, x21, [sp, #32]
fffffff0096982f4: stp x20, x19, [sp, #48]
fffffff0096982f8: stp x29, x30, [sp, #64]
fffffff0096982fc: add x29, sp, #0x40
fffffff009698300: mov x21, x0
fffffff009698304: cbz x1, 0xfffffff00969841c
fffffff009698308: mov x19, x1
fffffff00969830c: ldrh w8, [x1]
fffffff009698310: mov w9, #0x1902
fffffff009698314: cmp w8, w9
fffffff009698318: b.ne 0xfffffff00969841c
fffffff00969831c: ldrh w8, [x19, #2]
fffffff009698320: cmp w8, #0x70
fffffff009698324: b.ne 0xfffffff00969841c
fffffff009698328: ldr w8, [x21, #2440]
fffffff00969832c: and w8, w8, #0x60000000
fffffff009698330: mov w9, #0x40000000
fffffff009698334: cmp w8, w9
fffffff009698338: b.ne 0xfffffff009698404
fffffff00969833c: mov x20, x2
fffffff009698340: ldr x16, [x21]
fffffff009698344: mov x17, x21
fffffff009698348: movk x17, #0xcda1, lsl #48
fffffff00969834c: autda x16, x17
fffffff009698350: mov x17, #0x608
fffffff009698354: add x16, x16, x17
fffffff009698358: ldr x8, [x16]
fffffff00969835c: mov x0, x21
fffffff009698360: mov x1, x2
fffffff009698364: movk x16, #0x6dcb, lsl #48
fffffff009698368: blraa x8, x16
fffffff00969836c: mov x22, x0
fffffff009698370: mov x17, x21
fffffff009698374: ldr x16, [x21]
fffffff009698378: movk x17, #0xcda1, lsl #48
fffffff00969837c: autda x16, x17
fffffff009698380: mov x17, x16
fffffff009698384: xpacd x17
fffffff009698388: cmp x16, x17
fffffff00969838c: b.eq 0xfffffff009698394
fffffff009698390: brk #0xc472
fffffff009698394: add x8, x16, #0x560
fffffff009698398: ldr x9, [x16, #1376]
fffffff00969839c: mov x0, x21
fffffff0096983a0: mov x1, x20
fffffff0096983a4: mov x17, x8
fffffff0096983a8: movk x17, #0x58ff, lsl #48
fffffff0096983ac: blraa x9, x17
fffffff0096983b0: mov x8, x0
fffffff0096983b4: mov x0, #0x0
fffffff0096983b8: cbz w8, 0xfffffff009698408
fffffff0096983bc: tbnz w22, #0, 0xfffffff009698408
fffffff0096983c0: ldr x8, [x21, #3152]
fffffff0096983c4: cbz x8, 0xfffffff009698440
fffffff0096983c8: add x8, x8, #0x1e0
fffffff0096983cc: ubfiz x9, x20, #3, #32
fffffff0096983d0: cmp x9, w9, sxtw
fffffff0096983d4: add x10, x8, w9, sxtw
fffffff0096983d8: add x16, x8, x9
fffffff0096983dc: movk x16, #0x2bad, lsl #48
fffffff0096983e0: csel x10, x10, x16, eq
fffffff0096983e4: ldr x8, [x10]
fffffff0096983e8: ldp w8, w9, [x8, #8]
fffffff0096983ec: mvn w10, w9
fffffff0096983f0: add w8, w8, w10
fffffff0096983f4: stp w9, w8, [x19, #56]
fffffff0096983f8: ldr w8, [x19, #8]
fffffff0096983fc: orr w8, w8, #0x20000000
fffffff009698400: str w8, [x19, #8]
fffffff009698404: mov x0, x19
fffffff009698408: ldp x29, x30, [sp, #64]
fffffff00969840c: ldp x20, x19, [sp, #48]
fffffff009698410: ldp x22, x21, [sp, #32]
fffffff009698414: add sp, sp, #0x50
fffffff009698418: retab
fffffff00969841c: ldr x8, [x21, #3120]
fffffff009698420: mov w9, #0x1d1
fffffff009698424: adrp x10, 0xfffffff0077b2000
fffffff009698428: add x10, x10, #0xfbc
fffffff00969842c: stp x10, x9, [sp, #8]
fffffff009698430: str x8, [sp]
fffffff009698434: adrp x0, 0xfffffff0077b2000
fffffff009698438: add x0, x0, #0xfa1
fffffff00969843c: bl 0xfffffff0096a3770
fffffff009698440: ldr x8, [x21, #3120]
fffffff009698444: mov w9, #0x1e4
fffffff009698448: b 0xfffffff009698424
fffffff00969844c: bti c
fffffff009698450: ldr x8, [x0, #3152]
fffffff009698454: add x8, x8, #0x20
fffffff009698458: mov w9, #0x70
fffffff00969845c: umull x9, w1, w9
fffffff009698460: cmp x9, w9, sxtw
fffffff009698464: add x10, x8, w9, sxtw
fffffff009698468: add x16, x8, x9
fffffff00969846c: movk x16, #0x2bad, lsl #48
fffffff009698470: csel x10, x10, x16, eq
fffffff009698474: ldr x8, [x10]
fffffff009698478: ldr wzr, [x8]
fffffff00969847c: mov w0, #0x1
fffffff009698480: ret
fffffff009698484: bti c
fffffff009698488: ldr x8, [x0, #3152]
fffffff00969848c: add x8, x8, #0x20
fffffff009698490: mov w9, #0x70
fffffff009698494: umull x9, w1, w9
fffffff009698498: cmp x9, w9, sxtw
fffffff00969849c: add x10, x8, w9, sxtw
fffffff0096984a0: add x16, x8, x9
fffffff0096984a4: movk x16, #0x2bad, lsl #48
fffffff0096984a8: csel x10, x10, x16, eq
fffffff0096984ac: ldr x8, [x10]
fffffff0096984b0: ldr w8, [x8]
fffffff0096984b4: and w0, w8, #0xfff
fffffff0096984b8: ret
fffffff0096984bc: bti c
fffffff0096984c0: ldr x8, [x0, #3152]
fffffff0096984c4: add x8, x8, #0x20
fffffff0096984c8: mov w9, #0x70
fffffff0096984cc: umull x9, w1, w9
fffffff0096984d0: cmp x9, w9, sxtw
fffffff0096984d4: add x10, x8, w9, sxtw
fffffff0096984d8: add x16, x8, x9
fffffff0096984dc: movk x16, #0x2bad, lsl #48
fffffff0096984e0: csel x10, x10, x16, eq
fffffff0096984e4: ldr x8, [x10]
fffffff0096984e8: ldr w8, [x8]
fffffff0096984ec: ubfx w8, w8, #20, #3
fffffff0096984f0: mov w9, #0x1
fffffff0096984f4: lsl w0, w9, w8
fffffff0096984f8: ret
fffffff0096984fc: bti c
fffffff009698500: ldr x8, [x0, #3152]
fffffff009698504: add x8, x8, #0x20
fffffff009698508: mov w9, #0x70
fffffff00969850c: umull x9, w1, w9
fffffff009698510: cmp x9, w9, sxtw
fffffff009698514: add x10, x8, w9, sxtw
fffffff009698518: add x16, x8, x9
fffffff00969851c: movk x16, #0x2bad, lsl #48
fffffff009698520: csel x10, x10, x16, eq
fffffff009698524: ldr x8, [x10]
fffffff009698528: ldr w8, [x8, #12]
fffffff00969852c: ubfx w0, w8, #16, #9
fffffff009698530: ret
fffffff009698534: bti c
fffffff009698538: ldr x8, [x0, #3152]
fffffff00969853c: add x8, x8, #0x20
fffffff009698540: mov w9, #0x70
fffffff009698544: umull x9, w1, w9
fffffff009698548: cmp x9, w9, sxtw
fffffff00969854c: add x10, x8, w9, sxtw
fffffff009698550: add x16, x8, x9
fffffff009698554: movk x16, #0x2bad, lsl #48
fffffff009698558: csel x10, x10, x16, eq
fffffff00969855c: ldr x8, [x10]
fffffff009698560: ldr w8, [x8, #12]
fffffff009698564: and w0, w8, #0x1ff
fffffff009698568: ret
fffffff00969856c: bti c
fffffff009698570: ldr x8, [x0, #3152]
fffffff009698574: add x8, x8, #0x20
fffffff009698578: mov w9, #0x70
fffffff00969857c: umull x9, w1, w9
fffffff009698580: cmp x9, w9, sxtw
fffffff009698584: add x10, x8, w9, sxtw
fffffff009698588: add x16, x8, x9
fffffff00969858c: movk x16, #0x2bad, lsl #48
fffffff009698590: csel x10, x10, x16, eq
fffffff009698594: ldr x8, [x10]
fffffff009698598: ldr w8, [x8]
fffffff00969859c: ubfx w0, w8, #29, #1
fffffff0096985a0: ret
fffffff0096985a4: bti c
fffffff0096985a8: cmp w1, #0xff
fffffff0096985ac: b.hi 0xfffffff0096985f8
fffffff0096985b0: ldr x8, [x0, #3152]
fffffff0096985b4: cbz x8, 0xfffffff0096985f8
fffffff0096985b8: ldr w9, [x8, #2744]
fffffff0096985bc: cmp w1, w9
fffffff0096985c0: b.cs 0xfffffff0096985f8
fffffff0096985c4: add x8, x8, #0x1e0
fffffff0096985c8: ubfiz x9, x1, #3, #32
fffffff0096985cc: cmp x9, w9, sxtw
fffffff0096985d0: add x10, x8, w9, sxtw
fffffff0096985d4: add x16, x8, x9
fffffff0096985d8: movk x16, #0x2bad, lsl #48
fffffff0096985dc: csel x10, x10, x16, eq
fffffff0096985e0: ldr x8, [x10]
fffffff0096985e4: cbz x8, 0xfffffff009698600
fffffff0096985e8: ldrb w8, [x8, #20]
fffffff0096985ec: tbnz w8, #7, 0xfffffff009698600
fffffff0096985f0: mov w0, #0x1
fffffff0096985f4: ret
fffffff0096985f8: mov w0, #0x0
fffffff0096985fc: ret
fffffff009698600: mov w8, w1
fffffff009698604: add x9, x0, #0x8e0
fffffff009698608: lsr x10, x8, #3
fffffff00969860c: and x10, x10, #0x1ffffff8
fffffff009698610: ldr x9, [x9, x10]
fffffff009698614: lsr x8, x9, x8
fffffff009698618: and w0, w8, #0x1
fffffff00969861c: ret
fffffff009698620: bti c
fffffff009698624: cmp w1, #0x20
fffffff009698628: b.cc 0xfffffff009698634
fffffff00969862c: ldrb w8, [x0, #3179]
fffffff009698630: tbz w8, #0, 0xfffffff009698654
fffffff009698634: add x8, x0, #0x900
fffffff009698638: mov w9, w1
fffffff00969863c: lsr x10, x9, #3
fffffff009698640: and x10, x10, #0x1ffffff8
fffffff009698644: ldr x8, [x8, x10]
fffffff009698648: lsr x8, x8, x9
fffffff00969864c: and w0, w8, #0x1
fffffff009698650: ret
fffffff009698654: mov w0, #0x0
fffffff009698658: ret
fffffff00969865c: bti c
fffffff009698660: cmp w1, #0xff
fffffff009698664: b.hi 0xfffffff009698688
fffffff009698668: add x8, x0, #0x8e0
fffffff00969866c: mov w9, w1
fffffff009698670: lsr x10, x9, #3
fffffff009698674: and x10, x10, #0x1ffffff8
fffffff009698678: ldr x8, [x8, x10]
fffffff00969867c: lsr x8, x8, x9
fffffff009698680: and w0, w8, #0x1
fffffff009698684: ret
fffffff009698688: mov w0, #0x0
fffffff00969868c: ret
fffffff009698690: bti c
fffffff009698694: pacibsp
fffffff009698698: sub sp, sp, #0x60
fffffff00969869c: stp x24, x23, [sp, #32]
fffffff0096986a0: stp x22, x21, [sp, #48]
fffffff0096986a4: stp x20, x19, [sp, #64]
fffffff0096986a8: stp x29, x30, [sp, #80]
fffffff0096986ac: add x29, sp, #0x50
fffffff0096986b0: mov x20, x4
fffffff0096986b4: mov x22, x3
fffffff0096986b8: mov x21, x2
fffffff0096986bc: mov x23, x1
fffffff0096986c0: mov x19, x0
fffffff0096986c4: ldr x16, [x0]
fffffff0096986c8: mov x17, x0
fffffff0096986cc: movk x17, #0xcda1, lsl #48
fffffff0096986d0: autda x16, x17
fffffff0096986d4: mov x17, #0x560
fffffff0096986d8: add x16, x16, x17
fffffff0096986dc: ldr x8, [x16]
fffffff0096986e0: movk x16, #0x58ff, lsl #48
fffffff0096986e4: blraa x8, x16
fffffff0096986e8: tbz w0, #0, 0xfffffff009698770
fffffff0096986ec: cbz w22, 0xfffffff0096986f8
fffffff0096986f0: ldr w8, [x19, #2440]
fffffff0096986f4: tbz w8, #31, 0xfffffff009698788
fffffff0096986f8: cbz w21, 0xfffffff009698700
fffffff0096986fc: cbnz w20, 0xfffffff00969877c
fffffff009698700: tbnz w21, #0, 0xfffffff009698714
fffffff009698704: ldrb w8, [x19, #3180]
fffffff009698708: tbz w8, #0, 0xfffffff009698714
fffffff00969870c: ldrb w8, [x19, #3175]
fffffff009698710: tbnz w8, #0, 0xfffffff009698794
fffffff009698714: mov x0, x19
fffffff009698718: bl 0xfffffff0096a36b0
fffffff00969871c: mov x0, x19
fffffff009698720: mov x1, x23
fffffff009698724: mov x2, x21
fffffff009698728: mov x3, x20
fffffff00969872c: bl 0xfffffff0096987b8
fffffff009698730: mov x23, x0
fffffff009698734: cbz w0, 0xfffffff00969874c
fffffff009698738: cbz w22, 0xfffffff009698740
fffffff00969873c: strb w21, [x19, #2458]
fffffff009698740: mov x0, x19
fffffff009698744: mov x1, x20
fffffff009698748: bl 0xfffffff009698a58
fffffff00969874c: mov x0, x19
fffffff009698750: bl 0xfffffff0096a3670
fffffff009698754: mov x0, x23
fffffff009698758: ldp x29, x30, [sp, #80]
fffffff00969875c: ldp x20, x19, [sp, #64]
fffffff009698760: ldp x22, x21, [sp, #48]
fffffff009698764: ldp x24, x23, [sp, #32]
fffffff009698768: add sp, sp, #0x60
fffffff00969876c: retab
fffffff009698770: ldr x8, [x19, #3120]
fffffff009698774: mov w9, #0x23f
fffffff009698778: b 0xfffffff00969879c
fffffff00969877c: ldr x8, [x19, #3120]
fffffff009698780: mov w9, #0x241
fffffff009698784: b 0xfffffff00969879c
fffffff009698788: ldr x8, [x19, #3120]
fffffff00969878c: mov w9, #0x240
fffffff009698790: b 0xfffffff00969879c
fffffff009698794: ldr x8, [x19, #3120]
fffffff009698798: mov w9, #0x242
fffffff00969879c: adrp x10, 0xfffffff0077b2000
fffffff0096987a0: add x10, x10, #0xfbc
fffffff0096987a4: stp x10, x9, [sp, #8]
fffffff0096987a8: str x8, [sp]
fffffff0096987ac: adrp x0, 0xfffffff0077b2000
fffffff0096987b0: add x0, x0, #0xfa1
fffffff0096987b4: bl 0xfffffff0096a3770
fffffff0096987b8: bti c
fffffff0096987bc: pacibsp
fffffff0096987c0: sub sp, sp, #0x60
fffffff0096987c4: stp x24, x23, [sp, #32]
fffffff0096987c8: stp x22, x21, [sp, #48]
fffffff0096987cc: stp x20, x19, [sp, #64]
fffffff0096987d0: stp x29, x30, [sp, #80]
fffffff0096987d4: add x29, sp, #0x50
fffffff0096987d8: mov x19, x2
fffffff0096987dc: mov x21, x1
fffffff0096987e0: mov x20, x0
fffffff0096987e4: ldr x8, [x0, #3232]
fffffff0096987e8: ubfiz x9, x21, #5, #32
fffffff0096987ec: cmp x9, w9, sxtw
fffffff0096987f0: add x23, x8, w9, sxtw
fffffff0096987f4: add x16, x8, x9
fffffff0096987f8: movk x16, #0x2bad, lsl #48
fffffff0096987fc: csel x23, x23, x16, eq
fffffff009698800: cbz w2, 0xfffffff009698888
fffffff009698804: ldr x16, [x20]
fffffff009698808: mov x17, x20
fffffff00969880c: movk x17, #0xcda1, lsl #48
fffffff009698810: autda x16, x17
fffffff009698814: mov x17, #0x608
fffffff009698818: add x16, x16, x17
fffffff00969881c: ldr x8, [x16]
fffffff009698820: mov x0, x20
fffffff009698824: mov x1, x21
fffffff009698828: movk x16, #0x6dcb, lsl #48
fffffff00969882c: blraa x8, x16
fffffff009698830: tbnz w0, #0, 0xfffffff0096989fc
fffffff009698834: ldr x8, [x23, #8]
fffffff009698838: cbnz x8, 0xfffffff0096989fc
fffffff00969883c: mov w8, w21
fffffff009698840: ldr x9, [x20, #3152]
fffffff009698844: add x9, x9, #0x1e0
fffffff009698848: lsl x21, x8, #3
fffffff00969884c: cmp x21, w21, sxtw
fffffff009698850: add x10, x9, w21, sxtw
fffffff009698854: add x16, x9, x21
fffffff009698858: movk x16, #0x2bad, lsl #48
fffffff00969885c: csel x10, x10, x16, eq
fffffff009698860: ldr w8, [x20, #3224]
fffffff009698864: ldr x9, [x10]
fffffff009698868: ldr w9, [x9, #12]
fffffff00969886c: lsr w9, w9, #26
fffffff009698870: cbz w9, 0xfffffff009698998
fffffff009698874: ldr w9, [x20, #2480]
fffffff009698878: mov w10, #0x4000000
fffffff00969887c: udiv w22, w10, w9
fffffff009698880: sub w8, w8, w22
fffffff009698884: b 0xfffffff00969899c
fffffff009698888: ldrb w8, [x23, #24]
fffffff00969888c: tbz w8, #0, 0xfffffff0096989fc
fffffff009698890: mov x22, x3
fffffff009698894: mov x0, x20
fffffff009698898: bl 0xfffffff009698fa4
fffffff00969889c: cbz w22, 0xfffffff009698964
fffffff0096988a0: cmp w0, #0x202
fffffff0096988a4: b.cc 0xfffffff009698964
fffffff0096988a8: ldrb w8, [x20, #3171]
fffffff0096988ac: tbnz w8, #0, 0xfffffff0096989fc
fffffff0096988b0: ldr x0, [x20, #3152]
fffffff0096988b4: mov w1, #0x811e
fffffff0096988b8: mov x2, #0x0
fffffff0096988bc: mov x3, #0x0
fffffff0096988c0: mov x4, #0x0
fffffff0096988c4: mov x5, #0x0
fffffff0096988c8: bl 0xfffffff0096a3790
fffffff0096988cc: cbnz w0, 0xfffffff009698a28
fffffff0096988d0: ldr w8, [x20, #3240]
fffffff0096988d4: cbz w8, 0xfffffff009698910
fffffff0096988d8: mov x21, #0x0
fffffff0096988dc: add x22, x20, #0xcb0
fffffff0096988e0: ldr x0, [x22, x21, lsl #3]
fffffff0096988e4: ldr x16, [x0]
fffffff0096988e8: mov x17, x0
fffffff0096988ec: movk x17, #0xcda1, lsl #48
fffffff0096988f0: autda x16, x17
fffffff0096988f4: ldr x8, [x16, #184]!
fffffff0096988f8: movk x16, #0x9a99, lsl #48
fffffff0096988fc: blraa x8, x16
fffffff009698900: add x21, x21, #0x1
fffffff009698904: ldr w8, [x20, #3240]
fffffff009698908: cmp x21, x8
fffffff00969890c: b.cc 0xfffffff0096988e0
fffffff009698910: strb wzr, [x20, #3108]
fffffff009698914: ldr x0, [x20, #3272]
fffffff009698918: ldr x16, [x0]
fffffff00969891c: mov x17, x0
fffffff009698920: movk x17, #0xcda1, lsl #48
fffffff009698924: autda x16, x17
fffffff009698928: ldr x9, [x16, #232]!
fffffff00969892c: mov x8, x16
fffffff009698930: adrp x16, 0xfffffff009699000
fffffff009698934: add x16, x16, #0x50
fffffff009698938: mov x17, #0xbd41
fffffff00969893c: pacia x16, x17
fffffff009698940: mov x1, x16
fffffff009698944: mov x2, #0x0
fffffff009698948: mov x3, #0x0
fffffff00969894c: mov x4, #0x0
fffffff009698950: mov x5, #0x0
fffffff009698954: mov x17, x8
fffffff009698958: movk x17, #0xf9ff, lsl #48
fffffff00969895c: blraa x9, x17
fffffff009698960: b 0xfffffff0096989fc
fffffff009698964: ldr x16, [x20]
fffffff009698968: mov x17, x20
fffffff00969896c: movk x17, #0xcda1, lsl #48
fffffff009698970: autda x16, x17
fffffff009698974: mov x17, #0x5a0
fffffff009698978: add x16, x16, x17
fffffff00969897c: ldr x8, [x16]
fffffff009698980: mov x0, x20
fffffff009698984: movk x16, #0x9422, lsl #48
fffffff009698988: blraa x8, x16
fffffff00969898c: tbz w0, #0, 0xfffffff0096989fc
fffffff009698990: mov w0, #0x0
fffffff009698994: b 0xfffffff009698a04
fffffff009698998: mov w22, #0x0
fffffff00969899c: ubfiz x1, x8, #3, #32
fffffff0096989a0: adrp x0, 0xfffffff008099000
fffffff0096989a4: add x0, x0, #0x148
fffffff0096989a8: bl 0xfffffff0096a3590
fffffff0096989ac: str x0, [x23, #8]
fffffff0096989b0: cbz x0, 0xfffffff009698a1c
fffffff0096989b4: str w22, [x23]
fffffff0096989b8: ldr x8, [x20, #3152]
fffffff0096989bc: add x8, x8, #0x1e0
fffffff0096989c0: cmp x21, w21, sxtw
fffffff0096989c4: add x9, x8, w21, sxtw
fffffff0096989c8: add x16, x8, x21
fffffff0096989cc: movk x16, #0x2bad, lsl #48
fffffff0096989d0: csel x9, x9, x16, eq
fffffff0096989d4: ldr x8, [x9]
fffffff0096989d8: ldrb w8, [x8, #20]
fffffff0096989dc: tbz w8, #3, 0xfffffff0096989fc
fffffff0096989e0: ldr w8, [x20, #3228]
fffffff0096989e4: lsl x1, x8, #3
fffffff0096989e8: adrp x0, 0xfffffff008099000
fffffff0096989ec: add x0, x0, #0x198
fffffff0096989f0: bl 0xfffffff0096a3590
fffffff0096989f4: str x0, [x23, #16]
fffffff0096989f8: cbz x0, 0xfffffff009698a34
fffffff0096989fc: strb w19, [x23, #24]
fffffff009698a00: mov w0, #0x1
fffffff009698a04: ldp x29, x30, [sp, #80]
fffffff009698a08: ldp x20, x19, [sp, #64]
fffffff009698a0c: ldp x22, x21, [sp, #48]
fffffff009698a10: ldp x24, x23, [sp, #32]
fffffff009698a14: add sp, sp, #0x60
fffffff009698a18: retab
fffffff009698a1c: ldr x8, [x20, #3120]
fffffff009698a20: mov w9, #0x2d0
fffffff009698a24: b 0xfffffff009698a3c
fffffff009698a28: ldr x8, [x20, #3120]
fffffff009698a2c: mov w9, #0x2e6
fffffff009698a30: b 0xfffffff009698a3c
fffffff009698a34: ldr x8, [x20, #3120]
fffffff009698a38: mov w9, #0x2d7
fffffff009698a3c: adrp x10, 0xfffffff0077b2000
fffffff009698a40: add x10, x10, #0xfbc
fffffff009698a44: stp x10, x9, [sp, #8]
fffffff009698a48: str x8, [sp]
fffffff009698a4c: adrp x0, 0xfffffff0077b2000
fffffff009698a50: add x0, x0, #0xfa1
fffffff009698a54: bl 0xfffffff0096a3770
fffffff009698a58: bti c
fffffff009698a5c: pacibsp
fffffff009698a60: sub sp, sp, #0x50
fffffff009698a64: stp x22, x21, [sp, #32]
fffffff009698a68: stp x20, x19, [sp, #48]
fffffff009698a6c: stp x29, x30, [sp, #64]
fffffff009698a70: add x29, sp, #0x40
fffffff009698a74: mov x20, x1
fffffff009698a78: mov x19, x0
fffffff009698a7c: mov w1, #0x1
fffffff009698a80: bl 0xfffffff0096a3690
fffffff009698a84: tbz w0, #0, 0xfffffff009698b90
fffffff009698a88: ldr w8, [x19, #2440]
fffffff009698a8c: tbnz w8, #31, 0xfffffff009698b08
fffffff009698a90: ldr w8, [x19, #2460]
fffffff009698a94: cbz w8, 0xfffffff009698b28
fffffff009698a98: mov w21, #0x0
fffffff009698a9c: mov x22, x19
fffffff009698aa0: movk x22, #0xcda1, lsl #48
fffffff009698aa4: ldr x16, [x19]
fffffff009698aa8: autda x16, x22
fffffff009698aac: mov x17, #0x560
fffffff009698ab0: add x16, x16, x17
fffffff009698ab4: ldr x8, [x16]
fffffff009698ab8: mov x0, x19
fffffff009698abc: mov x1, x21
fffffff009698ac0: movk x16, #0x58ff, lsl #48
fffffff009698ac4: blraa x8, x16
fffffff009698ac8: cbz w0, 0xfffffff009698af4
fffffff009698acc: ldr x16, [x19]
fffffff009698ad0: autda x16, x22
fffffff009698ad4: mov x17, #0x590
fffffff009698ad8: add x16, x16, x17
fffffff009698adc: ldr x8, [x16]
fffffff009698ae0: mov x0, x19
fffffff009698ae4: mov x1, x21
fffffff009698ae8: movk x16, #0xddd, lsl #48
fffffff009698aec: blraa x8, x16
fffffff009698af0: tbnz w0, #0, 0xfffffff009698b10
fffffff009698af4: add w21, w21, #0x1
fffffff009698af8: ldr w8, [x19, #2460]
fffffff009698afc: cmp w21, w8
fffffff009698b00: b.cc 0xfffffff009698aa4
fffffff009698b04: b 0xfffffff009698b28
fffffff009698b08: ldrb w8, [x19, #2458]
fffffff009698b0c: tbz w8, #0, 0xfffffff009698b20
fffffff009698b10: ldrb w8, [x19, #3168]
fffffff009698b14: tbz w8, #0, 0xfffffff009698b70
fffffff009698b18: mov w8, #0x1
fffffff009698b1c: b 0xfffffff009698b54
fffffff009698b20: ldrb w8, [x19, #3183]
fffffff009698b24: tbz w8, #0, 0xfffffff009698a90
fffffff009698b28: ldrb w8, [x19, #3180]
fffffff009698b2c: tbz w8, #0, 0xfffffff009698b38
fffffff009698b30: ldrb w8, [x19, #3175]
fffffff009698b34: tbnz w8, #0, 0xfffffff009698b9c
fffffff009698b38: ldrb w8, [x19, #3168]
fffffff009698b3c: tbz w8, #0, 0xfffffff009698b50
fffffff009698b40: mov x0, x19
fffffff009698b44: mov x1, x20
fffffff009698b48: bl 0xfffffff0096993e8
fffffff009698b4c: b 0xfffffff009698b78
fffffff009698b50: mov w8, #0x0
fffffff009698b54: ldr x9, [x19, #3152]
fffffff009698b58: ldrb w9, [x9, #2800]
fffffff009698b5c: tbz w9, #0, 0xfffffff009698b78
fffffff009698b60: ldrb w9, [x19, #3172]
fffffff009698b64: and w8, w8, w9
fffffff009698b68: cmp w8, #0x1
fffffff009698b6c: b.ne 0xfffffff009698b78
fffffff009698b70: mov x0, x19
fffffff009698b74: bl 0xfffffff00969916c
fffffff009698b78: mov w0, #0x1
fffffff009698b7c: ldp x29, x30, [sp, #64]
fffffff009698b80: ldp x20, x19, [sp, #48]
fffffff009698b84: ldp x22, x21, [sp, #32]
fffffff009698b88: add sp, sp, #0x50
fffffff009698b8c: retab
fffffff009698b90: ldr x8, [x19, #3120]
fffffff009698b94: mov w9, #0x325
fffffff009698b98: b 0xfffffff009698ba4
fffffff009698b9c: ldr x8, [x19, #3120]
fffffff009698ba0: mov w9, #0x359
fffffff009698ba4: adrp x10, 0xfffffff0077b2000
fffffff009698ba8: add x10, x10, #0xfbc
fffffff009698bac: stp x10, x9, [sp, #8]
fffffff009698bb0: str x8, [sp]
fffffff009698bb4: adrp x0, 0xfffffff0077b2000
fffffff009698bb8: add x0, x0, #0xfa1
fffffff009698bbc: bl 0xfffffff0096a3770
fffffff009698bc0: bti c
fffffff009698bc4: pacibsp
fffffff009698bc8: sub sp, sp, #0x60
fffffff009698bcc: stp x22, x21, [sp, #48]
fffffff009698bd0: stp x20, x19, [sp, #64]
fffffff009698bd4: stp x29, x30, [sp, #80]
fffffff009698bd8: add x29, sp, #0x50
fffffff009698bdc: mov x20, x2
fffffff009698be0: mov x21, x1
fffffff009698be4: mov x19, x0
fffffff009698be8: ldr x8, [x0, #3152]
fffffff009698bec: ldrb w8, [x8, #2802]
fffffff009698bf0: tbz w8, #0, 0xfffffff009698c5c
fffffff009698bf4: ldr x16, [x19]
fffffff009698bf8: mov x22, x19
fffffff009698bfc: movk x22, #0xcda1, lsl #48
fffffff009698c00: mov x17, x19
fffffff009698c04: movk x17, #0xcda1, lsl #48
fffffff009698c08: autda x16, x17
fffffff009698c0c: mov x17, #0x560
fffffff009698c10: add x16, x16, x17
fffffff009698c14: ldr x8, [x16]
fffffff009698c18: mov x0, x19
fffffff009698c1c: mov x1, x20
fffffff009698c20: movk x16, #0x58ff, lsl #48
fffffff009698c24: blraa x8, x16
fffffff009698c28: tbnz w0, #0, 0xfffffff009698c64
fffffff009698c2c: ldr x0, [x19, #3152]
fffffff009698c30: mov w3, w20
fffffff009698c34: mov x1, #0x0
fffffff009698c38: mov x2, #0x0
fffffff009698c3c: mov x4, #0x0
fffffff009698c40: bl 0xfffffff0096a37a0
fffffff009698c44: cbz w0, 0xfffffff009698c64
fffffff009698c48: cmp w0, #0x6
fffffff009698c4c: b.ne 0xfffffff009698d4c
fffffff009698c50: mov w0, #0x2be
fffffff009698c54: movk w0, #0xe000, lsl #16
fffffff009698c58: b 0xfffffff009698cf0
fffffff009698c5c: mov x22, x19
fffffff009698c60: movk x22, #0xcda1, lsl #48
fffffff009698c64: ldr x16, [x19]
fffffff009698c68: autda x16, x22
fffffff009698c6c: mov x17, #0x560
fffffff009698c70: add x16, x16, x17
fffffff009698c74: ldr x8, [x16]
fffffff009698c78: mov x0, x19
fffffff009698c7c: mov x1, x20
fffffff009698c80: movk x16, #0x58ff, lsl #48
fffffff009698c84: blraa x8, x16
fffffff009698c88: tbz w0, #0, 0xfffffff009698d04
fffffff009698c8c: adrp x8, 0xfffffff008099000
fffffff009698c90: ldr x8, [x8, #1552]
fffffff009698c94: add x9, x8, #0x550
fffffff009698c98: ldr x8, [x8, #1360]
fffffff009698c9c: mov x0, x19
fffffff009698ca0: mov x1, x21
fffffff009698ca4: mov x2, x20
fffffff009698ca8: mov x17, x9
fffffff009698cac: movk x17, #0x420e, lsl #48
fffffff009698cb0: blraa x8, x17
fffffff009698cb4: cbnz w0, 0xfffffff009698cf0
fffffff009698cb8: ldr x9, [x19, #3232]
fffffff009698cbc: ubfiz x10, x20, #5, #32
fffffff009698cc0: cmp x10, w10, sxtw
fffffff009698cc4: add x8, x9, w10, sxtw
fffffff009698cc8: add x16, x9, x10
fffffff009698ccc: movk x16, #0x2bad, lsl #48
fffffff009698cd0: csel x8, x8, x16, eq
fffffff009698cd4: ldr x9, [x8, #8]
fffffff009698cd8: cbnz x9, 0xfffffff009698d10
fffffff009698cdc: ldr x9, [x8, #16]
fffffff009698ce0: cbnz x9, 0xfffffff009698d1c
fffffff009698ce4: ldrb w8, [x8, #24]
fffffff009698ce8: tbnz w8, #0, 0xfffffff009698d28
fffffff009698cec: mov w0, #0x0
fffffff009698cf0: ldp x29, x30, [sp, #80]
fffffff009698cf4: ldp x20, x19, [sp, #64]
fffffff009698cf8: ldp x22, x21, [sp, #48]
fffffff009698cfc: add sp, sp, #0x60
fffffff009698d00: retab
fffffff009698d04: ldr x8, [x19, #3120]
fffffff009698d08: mov w9, #0x270
fffffff009698d0c: b 0xfffffff009698d30
fffffff009698d10: ldr x8, [x19, #3120]
fffffff009698d14: mov w9, #0x279
fffffff009698d18: b 0xfffffff009698d30
fffffff009698d1c: ldr x8, [x19, #3120]
fffffff009698d20: mov w9, #0x27a
fffffff009698d24: b 0xfffffff009698d30
fffffff009698d28: ldr x8, [x19, #3120]
fffffff009698d2c: mov w9, #0x27b
fffffff009698d30: adrp x10, 0xfffffff0077b2000
fffffff009698d34: add x10, x10, #0xfbc
fffffff009698d38: stp x10, x9, [sp, #8]
fffffff009698d3c: str x8, [sp]
fffffff009698d40: adrp x0, 0xfffffff0077b2000
fffffff009698d44: add x0, x0, #0xfa1
fffffff009698d48: bl 0xfffffff0096a3770
fffffff009698d4c: ldr x8, [x19, #3120]
fffffff009698d50: mov w9, #0x26c
fffffff009698d54: adrp x10, 0xfffffff0077b3000
fffffff009698d58: add x10, x10, #0x61
fffffff009698d5c: stp x10, x9, [sp, #32]
fffffff009698d60: stp x21, x0, [sp, #16]
fffffff009698d64: stp x8, x20, [sp]
fffffff009698d68: adrp x0, 0xfffffff0077b3000
fffffff009698d6c: add x0, x0, #0x176
fffffff009698d70: bl 0xfffffff0096a3770
fffffff009698d74: bti c
fffffff009698d78: pacibsp
fffffff009698d7c: sub sp, sp, #0x60
fffffff009698d80: stp x22, x21, [sp, #48]
fffffff009698d84: stp x20, x19, [sp, #64]
fffffff009698d88: stp x29, x30, [sp, #80]
fffffff009698d8c: add x29, sp, #0x50
fffffff009698d90: mov x20, x2
fffffff009698d94: mov x21, x1
fffffff009698d98: mov x19, x0
fffffff009698d9c: ldr x16, [x0]
fffffff009698da0: mov x17, x0
fffffff009698da4: movk x17, #0xcda1, lsl #48
fffffff009698da8: autda x16, x17
fffffff009698dac: mov x17, #0x560
fffffff009698db0: add x16, x16, x17
fffffff009698db4: ldr x8, [x16]
fffffff009698db8: mov x1, x2
fffffff009698dbc: movk x16, #0x58ff, lsl #48
fffffff009698dc0: blraa x8, x16
fffffff009698dc4: tbz w0, #0, 0xfffffff009698f4c
fffffff009698dc8: mov x8, x19
fffffff009698dcc: movk x8, #0xcda1, lsl #48
fffffff009698dd0: ldr x16, [x19]
fffffff009698dd4: autda x16, x8
fffffff009698dd8: mov x17, #0x608
fffffff009698ddc: add x16, x16, x17
fffffff009698de0: ldr x8, [x16]
fffffff009698de4: mov x0, x19
fffffff009698de8: mov x1, x20
fffffff009698dec: movk x16, #0x6dcb, lsl #48
fffffff009698df0: blraa x8, x16
fffffff009698df4: cbz w0, 0xfffffff009698e08
fffffff009698df8: ldrb w8, [x19, #2456]
fffffff009698dfc: tbnz w8, #0, 0xfffffff009698f70
fffffff009698e00: mov w0, #0x0
fffffff009698e04: b 0xfffffff009698f38
fffffff009698e08: adrp x8, 0xfffffff008099000
fffffff009698e0c: ldr x8, [x8, #1552]
fffffff009698e10: add x9, x8, #0x558
fffffff009698e14: ldr x8, [x8, #1368]
fffffff009698e18: mov x0, x19
fffffff009698e1c: mov x1, x21
fffffff009698e20: mov x2, x20
fffffff009698e24: mov x17, x9
fffffff009698e28: movk x17, #0x4c27, lsl #48
fffffff009698e2c: blraa x8, x17
fffffff009698e30: cbz w0, 0xfffffff009698e64
fffffff009698e34: ldrb w8, [x19, #2456]
fffffff009698e38: tbz w8, #0, 0xfffffff009698f38
fffffff009698e3c: ldr x8, [x19, #3120]
fffffff009698e40: mov w9, #0x29b
fffffff009698e44: adrp x10, 0xfffffff0077b3000
fffffff009698e48: add x10, x10, #0x61
fffffff009698e4c: stp x10, x9, [sp, #32]
fffffff009698e50: stp x20, x0, [sp, #16]
fffffff009698e54: stp x8, x21, [sp]
fffffff009698e58: adrp x0, 0xfffffff0077b3000
fffffff009698e5c: add x0, x0, #0x1f9
fffffff009698e60: bl 0xfffffff0096a3770
fffffff009698e64: ldr x0, [x19, #3152]
fffffff009698e68: add x8, x0, #0x1e0
fffffff009698e6c: mov w21, w20
fffffff009698e70: ubfiz x20, x20, #3, #32
fffffff009698e74: cmp x20, w20, sxtw
fffffff009698e78: add x9, x8, w20, sxtw
fffffff009698e7c: add x16, x8, x20
fffffff009698e80: movk x16, #0x2bad, lsl #48
fffffff009698e84: csel x9, x9, x16, eq
fffffff009698e88: ldr x8, [x9]
fffffff009698e8c: ldp w8, w9, [x8, #8]
fffffff009698e90: lsl x1, x9, #14
fffffff009698e94: sub x8, x8, x9
fffffff009698e98: lsl x2, x8, #14
fffffff009698e9c: mov x3, x21
fffffff009698ea0: mov x4, #0x0
fffffff009698ea4: bl 0xfffffff0096a37b0
fffffff009698ea8: ldr x8, [x19, #3152]
fffffff009698eac: add x8, x8, #0x1e0
fffffff009698eb0: cmp x20, w20, sxtw
fffffff009698eb4: add x9, x8, w20, sxtw
fffffff009698eb8: add x16, x8, x20
fffffff009698ebc: movk x16, #0x2bad, lsl #48
fffffff009698ec0: csel x9, x9, x16, eq
fffffff009698ec4: ldr x8, [x9]
fffffff009698ec8: ldr w8, [x8, #16]
fffffff009698ecc: cbnz w8, 0xfffffff009698f98
fffffff009698ed0: ldr x8, [x19, #3232]
fffffff009698ed4: lsl x9, x21, #5
fffffff009698ed8: cmp x9, w9, sxtw
fffffff009698edc: add x20, x8, w9, sxtw
fffffff009698ee0: add x16, x8, x9
fffffff009698ee4: movk x16, #0x2bad, lsl #48
fffffff009698ee8: csel x20, x20, x16, eq
fffffff009698eec: ldr w8, [x19, #3224]
fffffff009698ef0: ldr w9, [x20]
fffffff009698ef4: sub w8, w8, w9
fffffff009698ef8: ubfiz x2, x8, #3, #32
fffffff009698efc: ldr x1, [x20, #8]
fffffff009698f00: str xzr, [x20, #8]
fffffff009698f04: adrp x0, 0xfffffff008099000
fffffff009698f08: add x0, x0, #0xa8
fffffff009698f0c: bl 0xfffffff0096a3530
fffffff009698f10: ldr w8, [x19, #3228]
fffffff009698f14: lsl x2, x8, #3
fffffff009698f18: ldr x1, [x20, #16]
fffffff009698f1c: stp xzr, xzr, [x20, #8]
fffffff009698f20: adrp x0, 0xfffffff008099000
fffffff009698f24: add x0, x0, #0xf8
fffffff009698f28: bl 0xfffffff0096a3530
fffffff009698f2c: mov w0, #0x0
fffffff009698f30: str xzr, [x20, #16]
fffffff009698f34: str wzr, [x20, #4]
fffffff009698f38: ldp x29, x30, [sp, #80]
fffffff009698f3c: ldp x20, x19, [sp, #64]
fffffff009698f40: ldp x22, x21, [sp, #48]
fffffff009698f44: add sp, sp, #0x60
fffffff009698f48: retab
fffffff009698f4c: ldr x8, [x19, #3120]
fffffff009698f50: mov w9, #0x289
fffffff009698f54: adrp x10, 0xfffffff0077b2000
fffffff009698f58: add x10, x10, #0xfbc
fffffff009698f5c: stp x10, x9, [sp, #8]
fffffff009698f60: str x8, [sp]
fffffff009698f64: adrp x0, 0xfffffff0077b2000
fffffff009698f68: add x0, x0, #0xfa1
fffffff009698f6c: bl 0xfffffff0096a3770
fffffff009698f70: ldr x8, [x19, #3120]
fffffff009698f74: mov w9, #0x28f
fffffff009698f78: str x9, [sp, #32]
fffffff009698f7c: adrp x9, 0xfffffff0077b3000
fffffff009698f80: add x9, x9, #0x61
fffffff009698f84: stp x20, x9, [sp, #16]
fffffff009698f88: stp x8, x21, [sp]
fffffff009698f8c: adrp x0, 0xfffffff0077b3000
fffffff009698f90: add x0, x0, #0x1b7
fffffff009698f94: bl 0xfffffff0096a3770
fffffff009698f98: ldr x8, [x19, #3120]
fffffff009698f9c: mov w9, #0x2a8
fffffff009698fa0: b 0xfffffff009698f54
fffffff009698fa4: bti c
fffffff009698fa8: pacibsp
fffffff009698fac: sub sp, sp, #0x30
fffffff009698fb0: stp x29, x30, [sp, #32]
fffffff009698fb4: add x29, sp, #0x20
fffffff009698fb8: ldr x9, [x0, #3152]
fffffff009698fbc: ldrh w8, [x9, #2796]
fffffff009698fc0: cbnz w8, 0xfffffff009698fd8
fffffff009698fc4: ldr w8, [x0, #5336]
fffffff009698fc8: cbz w8, 0xfffffff009699008
fffffff009698fcc: ldr x8, [x9, #32]
fffffff009698fd0: ldr w8, [x8, #8]
fffffff009698fd4: and w8, w8, #0xffff
fffffff009698fd8: sub w9, w8, #0x200
fffffff009698fdc: cmp w9, #0x5
fffffff009698fe0: b.cc 0xfffffff009698ff8
fffffff009698fe4: sub w9, w8, #0x100
fffffff009698fe8: cmp w9, #0x2
fffffff009698fec: b.cc 0xfffffff009698ff8
fffffff009698ff0: cmp w8, #0x300
fffffff009698ff4: b.ne 0xfffffff00969902c
fffffff009698ff8: mov x0, x8
fffffff009698ffc: ldp x29, x30, [sp, #32]
fffffff009699000: add sp, sp, #0x30
fffffff009699004: retab
fffffff009699008: ldr x8, [x0, #3120]
fffffff00969900c: mov w9, #0x10a8
fffffff009699010: adrp x10, 0xfffffff0077b2000
fffffff009699014: add x10, x10, #0xfbc
fffffff009699018: stp x10, x9, [sp, #8]
fffffff00969901c: str x8, [sp]
fffffff009699020: adrp x0, 0xfffffff0077b2000
fffffff009699024: add x0, x0, #0xfa1
fffffff009699028: bl 0xfffffff0096a3770
fffffff00969902c: ldr x9, [x0, #3120]
fffffff009699030: mov w10, #0x10c9
fffffff009699034: adrp x11, 0xfffffff0077b3000
fffffff009699038: add x11, x11, #0x61
fffffff00969903c: stp x11, x10, [sp, #16]
fffffff009699040: stp x9, x8, [sp]
fffffff009699044: adrp x0, 0xfffffff0077b4000
fffffff009699048: add x0, x0, #0x75a
fffffff00969904c: bl 0xfffffff0096a3770
fffffff009699050: bti c
fffffff009699054: mov w8, #0x1
fffffff009699058: strb w8, [x0, #3171]
fffffff00969905c: mov w0, #0x0
fffffff009699060: ret
fffffff009699064: bti c
fffffff009699068: pacibsp
fffffff00969906c: stp x20, x19, [sp, #-32]!
fffffff009699070: stp x29, x30, [sp, #16]
fffffff009699074: add x29, sp, #0x10
fffffff009699078: mov x19, x1
fffffff00969907c: mov x20, x0
fffffff009699080: ldr x16, [x0]
fffffff009699084: mov x17, x0
fffffff009699088: movk x17, #0xcda1, lsl #48
fffffff00969908c: autda x16, x17
fffffff009699090: mov x17, #0x560
fffffff009699094: add x16, x16, x17
fffffff009699098: ldr x8, [x16]
fffffff00969909c: movk x16, #0x58ff, lsl #48
fffffff0096990a0: blraa x8, x16
fffffff0096990a4: cbz w0, 0xfffffff0096990e0
fffffff0096990a8: ldr x8, [x20, #3232]
fffffff0096990ac: cbz x8, 0xfffffff0096990e0
fffffff0096990b0: mov w9, w19
fffffff0096990b4: mov w10, #0x18
fffffff0096990b8: orr x9, x10, x9, lsl #5
fffffff0096990bc: cmp x9, w9, sxtw
fffffff0096990c0: add x10, x8, w9, sxtw
fffffff0096990c4: add x16, x8, x9
fffffff0096990c8: movk x16, #0x2bad, lsl #48
fffffff0096990cc: csel x10, x10, x16, eq
fffffff0096990d0: ldrb w8, [x10]
fffffff0096990d4: tbz w8, #0, 0xfffffff0096990e0
fffffff0096990d8: mov w0, #0x1
fffffff0096990dc: b 0xfffffff0096990e4
fffffff0096990e0: mov w0, #0x0
fffffff0096990e4: ldp x29, x30, [sp, #16]
fffffff0096990e8: ldp x20, x19, [sp], #32
fffffff0096990ec: retab
fffffff0096990f0: bti c
fffffff0096990f4: pacibsp
fffffff0096990f8: sub sp, sp, #0x40
fffffff0096990fc: stp x20, x19, [sp, #32]
fffffff009699100: stp x29, x30, [sp, #48]
fffffff009699104: add x29, sp, #0x30
fffffff009699108: mov x19, x0
fffffff00969910c: stur w1, [x29, #-20]
fffffff009699110: ldr x0, [x0, #3152]
fffffff009699114: cmp w2, #0x0
fffffff009699118: mov w8, #0x8114
fffffff00969911c: cinc x1, x8, ne
fffffff009699120: sub x2, x29, #0x14
fffffff009699124: mov w3, #0x4
fffffff009699128: mov x4, #0x0
fffffff00969912c: mov x5, #0x0
fffffff009699130: bl 0xfffffff0096a3790
fffffff009699134: cbnz w0, 0xfffffff009699148
fffffff009699138: ldp x29, x30, [sp, #48]
fffffff00969913c: ldp x20, x19, [sp, #32]
fffffff009699140: add sp, sp, #0x40
fffffff009699144: retab
fffffff009699148: ldr x8, [x19, #3120]
fffffff00969914c: mov w9, #0x31a
fffffff009699150: adrp x10, 0xfffffff0077b2000
fffffff009699154: add x10, x10, #0xfbc
fffffff009699158: stp x10, x9, [sp, #8]
fffffff00969915c: str x8, [sp]
fffffff009699160: adrp x0, 0xfffffff0077b2000
fffffff009699164: add x0, x0, #0xfa1
fffffff009699168: bl 0xfffffff0096a3770
fffffff00969916c: bti c
fffffff009699170: pacibsp
fffffff009699174: sub sp, sp, #0x50
fffffff009699178: stp x22, x21, [sp, #32]
fffffff00969917c: stp x20, x19, [sp, #48]
fffffff009699180: stp x29, x30, [sp, #64]
fffffff009699184: add x29, sp, #0x40
fffffff009699188: mov x19, x0
fffffff00969918c: ldr x0, [x0, #176]
fffffff009699190: ldr x16, [x0]
fffffff009699194: mov x17, x0
fffffff009699198: movk x17, #0xcda1, lsl #48
fffffff00969919c: autda x16, x17
fffffff0096991a0: mov x17, #0x568
fffffff0096991a4: add x16, x16, x17
fffffff0096991a8: ldr x8, [x16]
fffffff0096991ac: mov w21, #0x1
fffffff0096991b0: mov w1, #0x1
fffffff0096991b4: mov w2, #0x0
fffffff0096991b8: movk x16, #0xd07d, lsl #48
fffffff0096991bc: blraa x8, x16
fffffff0096991c0: ldr x0, [x19, #176]
fffffff0096991c4: mov x17, x0
fffffff0096991c8: ldr x16, [x0]
fffffff0096991cc: movk x17, #0xcda1, lsl #48
fffffff0096991d0: autda x16, x17
fffffff0096991d4: mov x17, x16
fffffff0096991d8: xpacd x17
fffffff0096991dc: cmp x16, x17
fffffff0096991e0: b.eq 0xfffffff0096991e8
fffffff0096991e4: brk #0xc472
fffffff0096991e8: add x8, x16, #0x570
fffffff0096991ec: ldr x9, [x16, #1392]
fffffff0096991f0: mov w1, #0x1
fffffff0096991f4: mov x2, #0x0
fffffff0096991f8: mov w3, #0x0
fffffff0096991fc: mov x17, x8
fffffff009699200: movk x17, #0xa515, lsl #48
fffffff009699204: blraa x9, x17
fffffff009699208: strb w21, [x19, #3168]
fffffff00969920c: strb wzr, [x19, #3183]
fffffff009699210: ldrb w8, [x19, #3169]
fffffff009699214: tbnz w8, #0, 0xfffffff009699354
fffffff009699218: ldr w8, [x19, #5336]
fffffff00969921c: cbz w8, 0xfffffff009699240
fffffff009699220: mov w20, #0x0
fffffff009699224: mov x0, x19
fffffff009699228: mov x1, x20
fffffff00969922c: bl 0xfffffff0096a1610
fffffff009699230: add w20, w20, #0x1
fffffff009699234: ldr w8, [x19, #5336]
fffffff009699238: cmp w20, w8
fffffff00969923c: b.cc 0xfffffff009699224
fffffff009699240: ldr x0, [x19, #3152]
fffffff009699244: mov w1, #0x8118
fffffff009699248: mov x2, #0x0
fffffff00969924c: mov x3, #0x0
fffffff009699250: mov x4, #0x0
fffffff009699254: mov x5, #0x0
fffffff009699258: bl 0xfffffff0096a3790
fffffff00969925c: cbnz w0, 0xfffffff0096993dc
fffffff009699260: ldr w8, [x19, #5336]
fffffff009699264: cbz w8, 0xfffffff009699288
fffffff009699268: mov w20, #0x0
fffffff00969926c: mov x0, x19
fffffff009699270: mov x1, x20
fffffff009699274: bl 0xfffffff0096a17a4
fffffff009699278: add w20, w20, #0x1
fffffff00969927c: ldr w8, [x19, #5336]
fffffff009699280: cmp w20, w8
fffffff009699284: b.cc 0xfffffff00969926c
fffffff009699288: ldr w8, [x19, #5796]
fffffff00969928c: cbz w8, 0xfffffff0096992b0
fffffff009699290: mov w20, #0x0
fffffff009699294: mov x0, x19
fffffff009699298: mov x1, x20
fffffff00969929c: bl 0xfffffff0096a1964
fffffff0096992a0: add w20, w20, #0x1
fffffff0096992a4: ldr w8, [x19, #5796]
fffffff0096992a8: cmp w20, w8
fffffff0096992ac: b.cc 0xfffffff009699294
fffffff0096992b0: ldr w8, [x19, #5928]
fffffff0096992b4: cbz w8, 0xfffffff0096992d8
fffffff0096992b8: mov w20, #0x0
fffffff0096992bc: mov x0, x19
fffffff0096992c0: mov x1, x20
fffffff0096992c4: bl 0xfffffff0096a1b54
fffffff0096992c8: add w20, w20, #0x1
fffffff0096992cc: ldr w8, [x19, #5928]
fffffff0096992d0: cmp w20, w8
fffffff0096992d4: b.cc 0xfffffff0096992bc
fffffff0096992d8: ldr w9, [x19, #5336]
fffffff0096992dc: cbz w9, 0xfffffff009699330
fffffff0096992e0: mov x10, #0x0
fffffff0096992e4: mov w8, #0x0
fffffff0096992e8: ldr x11, [x19, #3152]
fffffff0096992ec: add x11, x11, #0x20
fffffff0096992f0: lsl x12, x10, #7
fffffff0096992f4: sub x12, x12, x10, lsl #4
fffffff0096992f8: ldr x12, [x11, x12]
fffffff0096992fc: ldr w12, [x12, #12]
fffffff009699300: and w12, w12, #0x1ff
fffffff009699304: cbz w8, 0xfffffff00969931c
fffffff009699308: cmp w8, w12
fffffff00969930c: b.eq 0xfffffff009699320
fffffff009699310: ldrb w12, [x19, #3281]
fffffff009699314: tbz w12, #0, 0xfffffff0096993b8
fffffff009699318: b 0xfffffff009699320
fffffff00969931c: mov x8, x12
fffffff009699320: add x10, x10, #0x1
fffffff009699324: subs x9, x9, #0x1
fffffff009699328: b.eq 0xfffffff009699334
fffffff00969932c: b 0xfffffff0096992f0
fffffff009699330: mov w8, #0x0
fffffff009699334: ldr w9, [x19, #2460]
fffffff009699338: cmp w9, w8
fffffff00969933c: b.ls 0xfffffff009699344
fffffff009699340: str w8, [x19, #2460]
fffffff009699344: mov w8, #0x1
fffffff009699348: strb w8, [x19, #3172]
fffffff00969934c: strb w8, [x19, #3174]
fffffff009699350: strb w8, [x19, #3169]
fffffff009699354: mov x0, x19
fffffff009699358: mov w1, #0x1
fffffff00969935c: bl 0xfffffff00969a7b4
fffffff009699360: strb w21, [x19, #3108]
fffffff009699364: ldr w8, [x19, #3240]
fffffff009699368: cbz w8, 0xfffffff0096993a4
fffffff00969936c: mov x20, #0x0
fffffff009699370: add x21, x19, #0xcb0
fffffff009699374: ldr x0, [x21, x20, lsl #3]
fffffff009699378: ldr x16, [x0]
fffffff00969937c: mov x17, x0
fffffff009699380: movk x17, #0xcda1, lsl #48
fffffff009699384: autda x16, x17
fffffff009699388: ldr x8, [x16, #176]!
fffffff00969938c: movk x16, #0x9b16, lsl #48
fffffff009699390: blraa x8, x16
fffffff009699394: add x20, x20, #0x1
fffffff009699398: ldr w8, [x19, #3240]
fffffff00969939c: cmp x20, x8
fffffff0096993a0: b.cc 0xfffffff009699374
fffffff0096993a4: ldp x29, x30, [sp, #64]
fffffff0096993a8: ldp x20, x19, [sp, #48]
fffffff0096993ac: ldp x22, x21, [sp, #32]
fffffff0096993b0: add sp, sp, #0x50
fffffff0096993b4: retab
fffffff0096993b8: ldr x8, [x19, #3120]
fffffff0096993bc: mov w9, #0xcaf
fffffff0096993c0: adrp x10, 0xfffffff0077b2000
fffffff0096993c4: add x10, x10, #0xfbc
fffffff0096993c8: stp x10, x9, [sp, #8]
fffffff0096993cc: str x8, [sp]
fffffff0096993d0: adrp x0, 0xfffffff0077b2000
fffffff0096993d4: add x0, x0, #0xfa1
fffffff0096993d8: bl 0xfffffff0096a3770
fffffff0096993dc: ldr x8, [x19, #3120]
fffffff0096993e0: mov w9, #0xc98
fffffff0096993e4: b 0xfffffff0096993c0
fffffff0096993e8: bti c
fffffff0096993ec: pacibsp
fffffff0096993f0: stp x22, x21, [sp, #-48]!
fffffff0096993f4: stp x20, x19, [sp, #16]
fffffff0096993f8: stp x29, x30, [sp, #32]
fffffff0096993fc: add x29, sp, #0x20
fffffff009699400: mov x20, x1
fffffff009699404: mov x19, x0
fffffff009699408: strb w1, [x0, #3170]
fffffff00969940c: cbz w1, 0xfffffff009699454
fffffff009699410: ldr w8, [x19, #3240]
fffffff009699414: cbz w8, 0xfffffff009699450
fffffff009699418: mov x21, #0x0
fffffff00969941c: add x22, x19, #0xcb0
fffffff009699420: ldr x0, [x22, x21, lsl #3]
fffffff009699424: ldr x16, [x0]
fffffff009699428: mov x17, x0
fffffff00969942c: movk x17, #0xcda1, lsl #48
fffffff009699430: autda x16, x17
fffffff009699434: ldr x8, [x16, #184]!
fffffff009699438: movk x16, #0x9a99, lsl #48
fffffff00969943c: blraa x8, x16
fffffff009699440: add x21, x21, #0x1
fffffff009699444: ldr w8, [x19, #3240]
fffffff009699448: cmp x21, x8
fffffff00969944c: b.cc 0xfffffff009699420
fffffff009699450: strb wzr, [x19, #3108]
fffffff009699454: mov x0, x19
fffffff009699458: mov x1, x20
fffffff00969945c: mov w2, #0x0
fffffff009699460: bl 0xfffffff009697da0
fffffff009699464: strb wzr, [x19, #3171]
fffffff009699468: ldr x8, [x19, #3152]
fffffff00969946c: ldrb w8, [x8, #2800]
fffffff009699470: tbz w8, #0, 0xfffffff009699484
fffffff009699474: ldp x29, x30, [sp, #32]
fffffff009699478: ldp x20, x19, [sp, #16]
fffffff00969947c: ldp x22, x21, [sp], #48
fffffff009699480: retab
fffffff009699484: strb wzr, [x19, #3168]
fffffff009699488: ldr x0, [x19, #176]
fffffff00969948c: ldr x16, [x0]
fffffff009699490: mov x17, x0
fffffff009699494: movk x17, #0xcda1, lsl #48
fffffff009699498: autda x16, x17
fffffff00969949c: mov x17, #0x568
fffffff0096994a0: add x16, x16, x17
fffffff0096994a4: ldr x8, [x16]
fffffff0096994a8: mov w1, #0x0
fffffff0096994ac: mov w2, #0x0
fffffff0096994b0: movk x16, #0xd07d, lsl #48
fffffff0096994b4: blraa x8, x16
fffffff0096994b8: ldr x0, [x19, #176]
fffffff0096994bc: mov x17, x0
fffffff0096994c0: ldr x16, [x0]
fffffff0096994c4: movk x17, #0xcda1, lsl #48
fffffff0096994c8: autda x16, x17
fffffff0096994cc: mov x17, x16
fffffff0096994d0: xpacd x17
fffffff0096994d4: cmp x16, x17
fffffff0096994d8: b.eq 0xfffffff0096994e0
fffffff0096994dc: brk #0xc472
fffffff0096994e0: add x4, x16, #0x570
fffffff0096994e4: ldr x16, [x16, #1392]
fffffff0096994e8: mov w1, #0x0
fffffff0096994ec: mov x2, #0x0
fffffff0096994f0: mov w3, #0x0
fffffff0096994f4: ldp x29, x30, [sp, #32]
fffffff0096994f8: ldp x20, x19, [sp, #16]
fffffff0096994fc: ldp x22, x21, [sp], #48
fffffff009699500: autibsp
fffffff009699504: eor x17, x30, x30, lsl #1
fffffff009699508: tbz x17, #62, 0xfffffff009699510
fffffff00969950c: brk #0xc471
fffffff009699510: mov x17, x4
fffffff009699514: movk x17, #0xa515, lsl #48
fffffff009699518: braa x16, x17
fffffff00969951c: bti c
fffffff009699520: pacibsp
fffffff009699524: sub sp, sp, #0x40
fffffff009699528: stp x20, x19, [sp, #32]
fffffff00969952c: stp x29, x30, [sp, #48]
fffffff009699530: add x29, sp, #0x30
fffffff009699534: mov x19, x0
fffffff009699538: ldr w8, [x0, #2440]
fffffff00969953c: tbz w8, #31, 0xfffffff00969959c
fffffff009699540: mov x20, x1
fffffff009699544: tbnz w1, #0, 0xfffffff009699558
fffffff009699548: ldrb w8, [x19, #3180]
fffffff00969954c: tbz w8, #0, 0xfffffff009699558
fffffff009699550: ldrb w8, [x19, #3175]
fffffff009699554: tbnz w8, #0, 0xfffffff0096995a4
fffffff009699558: mov x0, x19
fffffff00969955c: bl 0xfffffff0096a36b0
fffffff009699560: strb w20, [x19, #2458]
fffffff009699564: eor w8, w20, #0x1
fffffff009699568: strb w8, [x19, #3183]
fffffff00969956c: mov x0, x19
fffffff009699570: mov w1, #0x0
fffffff009699574: bl 0xfffffff009698a58
fffffff009699578: mov x0, x19
fffffff00969957c: ldp x29, x30, [sp, #48]
fffffff009699580: ldp x20, x19, [sp, #32]
fffffff009699584: add sp, sp, #0x40
fffffff009699588: autibsp
fffffff00969958c: eor x16, x30, x30, lsl #1
fffffff009699590: tbz x16, #62, 0xfffffff009699598
fffffff009699594: brk #0xc471
fffffff009699598: b 0xfffffff0096a3670
fffffff00969959c: mov x0, x19
fffffff0096995a0: bl 0xfffffff0096a32d0
fffffff0096995a4: ldr x8, [x19, #3120]
fffffff0096995a8: mov w9, #0x375
fffffff0096995ac: adrp x10, 0xfffffff0077b2000
fffffff0096995b0: add x10, x10, #0xfbc
fffffff0096995b4: stp x10, x9, [sp, #8]
fffffff0096995b8: str x8, [sp]
fffffff0096995bc: adrp x0, 0xfffffff0077b2000
fffffff0096995c0: add x0, x0, #0xfa1
fffffff0096995c4: bl 0xfffffff0096a3770
fffffff0096995c8: bti c
fffffff0096995cc: pacibsp
fffffff0096995d0: sub sp, sp, #0x90
fffffff0096995d4: stp x26, x25, [sp, #64]
fffffff0096995d8: stp x24, x23, [sp, #80]
fffffff0096995dc: stp x22, x21, [sp, #96]
fffffff0096995e0: stp x20, x19, [sp, #112]
fffffff0096995e4: stp x29, x30, [sp, #128]
fffffff0096995e8: add x29, sp, #0x80
fffffff0096995ec: mov x19, x0
fffffff0096995f0: tbnz w6, #2, 0xfffffff00969978c
fffffff0096995f4: mov x24, x7
fffffff0096995f8: mov x20, x6
fffffff0096995fc: mov x25, x5
fffffff009699600: mov x21, x4
fffffff009699604: mov x23, x2
fffffff009699608: ldr x16, [x19]
fffffff00969960c: mov x22, x19
fffffff009699610: movk x22, #0xcda1, lsl #48
fffffff009699614: mov x17, x19
fffffff009699618: movk x17, #0xcda1, lsl #48
fffffff00969961c: autda x16, x17
fffffff009699620: mov x17, #0x570
fffffff009699624: add x16, x16, x17
fffffff009699628: ldr x8, [x16]
fffffff00969962c: mov x0, x19
fffffff009699630: mov x1, x2
fffffff009699634: movk x16, #0x15fd, lsl #48
fffffff009699638: blraa x8, x16
fffffff00969963c: tbnz w0, #0, 0xfffffff009699668
fffffff009699640: ldr x16, [x19]
fffffff009699644: autda x16, x22
fffffff009699648: mov x17, #0x608
fffffff00969964c: add x16, x16, x17
fffffff009699650: ldr x8, [x16]
fffffff009699654: mov x0, x19
fffffff009699658: mov x1, x23
fffffff00969965c: movk x16, #0x6dcb, lsl #48
fffffff009699660: blraa x8, x16
fffffff009699664: cbz w0, 0xfffffff00969967c
fffffff009699668: ldrb w8, [x19, #2456]
fffffff00969966c: tbnz w8, #0, 0xfffffff009699798
fffffff009699670: mov w0, #0x2e2
fffffff009699674: movk w0, #0xe000, lsl #16
fffffff009699678: b 0xfffffff009699770
fffffff00969967c: ubfiz x8, x21, #14, #32
fffffff009699680: ubfiz x9, x25, #14, #32
fffffff009699684: stp x8, x9, [sp, #24]
fffffff009699688: ldr w8, [x19, #2468]
fffffff00969968c: str x8, [sp, #40]
fffffff009699690: mov x0, x19
fffffff009699694: mov x1, x24
fffffff009699698: bl 0xfffffff0096a3680
fffffff00969969c: stp xzr, xzr, [sp, #48]
fffffff0096996a0: str w0, [sp, #48]
fffffff0096996a4: mov w24, w23
fffffff0096996a8: and w8, w20, #0x2
fffffff0096996ac: lsr x8, x8, #1
fffffff0096996b0: mov x23, x24
fffffff0096996b4: bfi x23, x8, #63, #1
fffffff0096996b8: tbz w20, #5, 0xfffffff0096996e4
fffffff0096996bc: ldr x16, [x19]
fffffff0096996c0: autda x16, x22
fffffff0096996c4: mov x17, #0x600
fffffff0096996c8: add x16, x16, x17
fffffff0096996cc: ldr x8, [x16]
fffffff0096996d0: mov x0, x19
fffffff0096996d4: movk x16, #0x8b87, lsl #48
fffffff0096996d8: blraa x8, x16
fffffff0096996dc: tbz w0, #0, 0xfffffff0096997f0
fffffff0096996e0: orr x23, x23, #0x800000000000000
fffffff0096996e4: tbz w20, #3, 0xfffffff009699710
fffffff0096996e8: ldr x16, [x19]
fffffff0096996ec: autda x16, x22
fffffff0096996f0: mov x17, #0x600
fffffff0096996f4: add x16, x16, x17
fffffff0096996f8: ldr x8, [x16]
fffffff0096996fc: mov x0, x19
fffffff009699700: movk x16, #0x8b87, lsl #48
fffffff009699704: blraa x8, x16
fffffff009699708: tbz w0, #0, 0xfffffff0096997fc
fffffff00969970c: orr x23, x23, #0x2000000000000000
fffffff009699710: adds w8, w21, #0x1
fffffff009699714: b.cs 0xfffffff0096997a8
fffffff009699718: ldr x0, [x19, #3152]
fffffff00969971c: add x9, x0, #0x1e0
fffffff009699720: lsl x10, x24, #3
fffffff009699724: cmp x10, w10, sxtw
fffffff009699728: add x11, x9, w10, sxtw
fffffff00969972c: add x16, x9, x10
fffffff009699730: movk x16, #0x2bad, lsl #48
fffffff009699734: csel x11, x11, x16, eq
fffffff009699738: ldr x9, [x11]
fffffff00969973c: ldr w10, [x9, #12]
fffffff009699740: cmp w21, w10
fffffff009699744: b.cc 0xfffffff0096997a8
fffffff009699748: ldr w9, [x9, #8]
fffffff00969974c: cmp w8, w9
fffffff009699750: b.cs 0xfffffff0096997a8
fffffff009699754: and w8, w20, #0x10
fffffff009699758: orr x3, x23, x8, lsl #56
fffffff00969975c: add x1, sp, #0x18
fffffff009699760: mov w2, #0x1
fffffff009699764: mov x4, #0x0
fffffff009699768: bl 0xfffffff0096a37c0
fffffff00969976c: cbnz w0, 0xfffffff0096997cc
fffffff009699770: ldp x29, x30, [sp, #128]
fffffff009699774: ldp x20, x19, [sp, #112]
fffffff009699778: ldp x22, x21, [sp, #96]
fffffff00969977c: ldp x24, x23, [sp, #80]
fffffff009699780: ldp x26, x25, [sp, #64]
fffffff009699784: add sp, sp, #0x90
fffffff009699788: retab
fffffff00969978c: ldr x8, [x19, #3120]
fffffff009699790: mov w9, #0x391
fffffff009699794: b 0xfffffff0096997b0
fffffff009699798: mov x0, x19
fffffff00969979c: mov x1, x22
fffffff0096997a0: mov x2, x23
fffffff0096997a4: bl 0xfffffff0096a3308
fffffff0096997a8: ldr x8, [x19, #3120]
fffffff0096997ac: mov w9, #0x3b6
fffffff0096997b0: adrp x10, 0xfffffff0077b2000
fffffff0096997b4: add x10, x10, #0xfbc
fffffff0096997b8: stp x10, x9, [sp, #8]
fffffff0096997bc: str x8, [sp]
fffffff0096997c0: adrp x0, 0xfffffff0077b2000
fffffff0096997c4: add x0, x0, #0xfa1
fffffff0096997c8: bl 0xfffffff0096a3770
fffffff0096997cc: ldr x8, [x19, #3120]
fffffff0096997d0: mov w9, #0x3bb
fffffff0096997d4: adrp x10, 0xfffffff0077b2000
fffffff0096997d8: add x10, x10, #0xfbc
fffffff0096997dc: stp x10, x9, [sp, #8]
fffffff0096997e0: str x8, [sp]
fffffff0096997e4: adrp x0, 0xfffffff0077b3000
fffffff0096997e8: add x0, x0, #0x2c3
fffffff0096997ec: bl 0xfffffff0096a3770
fffffff0096997f0: ldr x8, [x19, #3120]
fffffff0096997f4: mov w9, #0x3ab
fffffff0096997f8: b 0xfffffff0096997b0
fffffff0096997fc: ldr x8, [x19, #3120]
fffffff009699800: mov w9, #0x3af
fffffff009699804: b 0xfffffff0096997b0
fffffff009699808: bti c
fffffff00969980c: mov x8, x0
fffffff009699810: mov w0, #0x0
fffffff009699814: adds w9, w2, w3
fffffff009699818: b.cs 0xfffffff009699868
fffffff00969981c: tbz w4, #0, 0xfffffff009699868
fffffff009699820: ldr x8, [x8, #3152]
fffffff009699824: add x8, x8, #0x1e0
fffffff009699828: ubfiz x10, x1, #3, #32
fffffff00969982c: cmp x10, w10, sxtw
fffffff009699830: add x11, x8, w10, sxtw
fffffff009699834: add x16, x8, x10
fffffff009699838: movk x16, #0x2bad, lsl #48
fffffff00969983c: csel x11, x11, x16, eq
fffffff009699840: ldr x8, [x11]
fffffff009699844: tbnz w4, #3, 0xfffffff00969985c
fffffff009699848: ldr w10, [x8, #12]
fffffff00969984c: cmp w2, w10
fffffff009699850: b.cs 0xfffffff00969985c
fffffff009699854: mov w0, #0x0
fffffff009699858: ret
fffffff00969985c: ldr w8, [x8, #8]
fffffff009699860: cmp w9, w8
fffffff009699864: cset w0, cc
fffffff009699868: ret
fffffff00969986c: bti c
fffffff009699870: pacibsp
fffffff009699874: sub sp, sp, #0xa0
fffffff009699878: stp x28, x27, [sp, #64]
fffffff00969987c: stp x26, x25, [sp, #80]
fffffff009699880: stp x24, x23, [sp, #96]
fffffff009699884: stp x22, x21, [sp, #112]
fffffff009699888: stp x20, x19, [sp, #128]
fffffff00969988c: stp x29, x30, [sp, #144]
fffffff009699890: add x29, sp, #0x90
fffffff009699894: mov x19, x0
fffffff009699898: tbnz w6, #2, 0xfffffff009699a9c
fffffff00969989c: ldrb w8, [x19, #2440]
fffffff0096998a0: tbz w8, #1, 0xfffffff009699aa8
fffffff0096998a4: ldr w26, [x29, #16]
fffffff0096998a8: ldr w9, [x19, #3204]
fffffff0096998ac: udiv w8, w26, w9
fffffff0096998b0: msub w8, w8, w9, w26
fffffff0096998b4: cbnz w8, 0xfffffff009699a90
fffffff0096998b8: ldr w8, [x29, #20]
fffffff0096998bc: udiv w10, w8, w9
fffffff0096998c0: msub w10, w10, w9, w8
fffffff0096998c4: sub w9, w9, #0x1
fffffff0096998c8: cmp w10, w9
fffffff0096998cc: b.ne 0xfffffff009699a90
fffffff0096998d0: subs w27, w8, w26
fffffff0096998d4: b.cc 0xfffffff009699ab4
fffffff0096998d8: ldr w9, [x19, #2468]
fffffff0096998dc: cmp w26, w9
fffffff0096998e0: b.cs 0xfffffff009699ab4
fffffff0096998e4: cmp w8, w9
fffffff0096998e8: b.cs 0xfffffff009699ab4
fffffff0096998ec: mov x24, x7
fffffff0096998f0: mov x20, x6
fffffff0096998f4: mov x25, x5
fffffff0096998f8: mov x21, x4
fffffff0096998fc: mov x22, x2
fffffff009699900: ldr x16, [x19]
fffffff009699904: mov x23, x19
fffffff009699908: movk x23, #0xcda1, lsl #48
fffffff00969990c: mov x17, x19
fffffff009699910: movk x17, #0xcda1, lsl #48
fffffff009699914: autda x16, x17
fffffff009699918: mov x17, #0x570
fffffff00969991c: add x16, x16, x17
fffffff009699920: ldr x8, [x16]
fffffff009699924: mov x0, x19
fffffff009699928: mov x1, x2
fffffff00969992c: movk x16, #0x15fd, lsl #48
fffffff009699930: blraa x8, x16
fffffff009699934: tbnz w0, #0, 0xfffffff009699960
fffffff009699938: ldr x16, [x19]
fffffff00969993c: autda x16, x23
fffffff009699940: mov x17, #0x608
fffffff009699944: add x16, x16, x17
fffffff009699948: ldr x8, [x16]
fffffff00969994c: mov x0, x19
fffffff009699950: mov x1, x22
fffffff009699954: movk x16, #0x6dcb, lsl #48
fffffff009699958: blraa x8, x16
fffffff00969995c: cbz w0, 0xfffffff009699974
fffffff009699960: ldrb w8, [x19, #2456]
fffffff009699964: tbnz w8, #0, 0xfffffff009699ac0
fffffff009699968: mov w0, #0x2e2
fffffff00969996c: movk w0, #0xe000, lsl #16
fffffff009699970: b 0xfffffff009699a70
fffffff009699974: ubfiz x8, x21, #14, #32
fffffff009699978: add x8, x8, w26, uxtw
fffffff00969997c: ubfiz x9, x25, #14, #32
fffffff009699980: add x9, x9, w26, uxtw
fffffff009699984: stp x8, x9, [sp, #24]
fffffff009699988: add w8, w27, #0x1
fffffff00969998c: str x8, [sp, #40]
fffffff009699990: mov x0, x19
fffffff009699994: mov x1, x24
fffffff009699998: bl 0xfffffff0096a3680
fffffff00969999c: stp xzr, xzr, [sp, #48]
fffffff0096999a0: str w0, [sp, #48]
fffffff0096999a4: mov w24, w22
fffffff0096999a8: and w8, w20, #0x2
fffffff0096999ac: lsr x8, x8, #1
fffffff0096999b0: mov x22, x24
fffffff0096999b4: bfi x22, x8, #63, #1
fffffff0096999b8: tbz w20, #5, 0xfffffff0096999e4
fffffff0096999bc: ldr x16, [x19]
fffffff0096999c0: autda x16, x23
fffffff0096999c4: mov x17, #0x600
fffffff0096999c8: add x16, x16, x17
fffffff0096999cc: ldr x8, [x16]
fffffff0096999d0: mov x0, x19
fffffff0096999d4: movk x16, #0x8b87, lsl #48
fffffff0096999d8: blraa x8, x16
fffffff0096999dc: tbz w0, #0, 0xfffffff009699b18
fffffff0096999e0: orr x22, x22, #0x800000000000000
fffffff0096999e4: tbz w20, #3, 0xfffffff009699a10
fffffff0096999e8: ldr x16, [x19]
fffffff0096999ec: autda x16, x23
fffffff0096999f0: mov x17, #0x600
fffffff0096999f4: add x16, x16, x17
fffffff0096999f8: ldr x8, [x16]
fffffff0096999fc: mov x0, x19
fffffff009699a00: movk x16, #0x8b87, lsl #48
fffffff009699a04: blraa x8, x16
fffffff009699a08: tbz w0, #0, 0xfffffff009699b24
fffffff009699a0c: orr x22, x22, #0x2000000000000000
fffffff009699a10: adds w8, w21, #0x1
fffffff009699a14: b.cs 0xfffffff009699ad0
fffffff009699a18: ldr x0, [x19, #3152]
fffffff009699a1c: add x9, x0, #0x1e0
fffffff009699a20: lsl x10, x24, #3
fffffff009699a24: cmp x10, w10, sxtw
fffffff009699a28: add x11, x9, w10, sxtw
fffffff009699a2c: add x16, x9, x10
fffffff009699a30: movk x16, #0x2bad, lsl #48
fffffff009699a34: csel x11, x11, x16, eq
fffffff009699a38: ldr x9, [x11]
fffffff009699a3c: ldr w10, [x9, #12]
fffffff009699a40: cmp w21, w10
fffffff009699a44: b.cc 0xfffffff009699ad0
fffffff009699a48: ldr w9, [x9, #8]
fffffff009699a4c: cmp w8, w9
fffffff009699a50: b.cs 0xfffffff009699ad0
fffffff009699a54: and w8, w20, #0x10
fffffff009699a58: orr x3, x22, x8, lsl #56
fffffff009699a5c: add x1, sp, #0x18
fffffff009699a60: mov w2, #0x1
fffffff009699a64: mov x4, #0x0
fffffff009699a68: bl 0xfffffff0096a37c0
fffffff009699a6c: cbnz w0, 0xfffffff009699af4
fffffff009699a70: ldp x29, x30, [sp, #144]
fffffff009699a74: ldp x20, x19, [sp, #128]
fffffff009699a78: ldp x22, x21, [sp, #112]
fffffff009699a7c: ldp x24, x23, [sp, #96]
fffffff009699a80: ldp x26, x25, [sp, #80]
fffffff009699a84: ldp x28, x27, [sp, #64]
fffffff009699a88: add sp, sp, #0xa0
fffffff009699a8c: retab
fffffff009699a90: ldr x8, [x19, #3120]
fffffff009699a94: mov w9, #0x3d1
fffffff009699a98: b 0xfffffff009699ad8
fffffff009699a9c: ldr x8, [x19, #3120]
fffffff009699aa0: mov w9, #0x3cc
fffffff009699aa4: b 0xfffffff009699ad8
fffffff009699aa8: ldr x8, [x19, #3120]
fffffff009699aac: mov w9, #0x3d0
fffffff009699ab0: b 0xfffffff009699ad8
fffffff009699ab4: ldr x8, [x19, #3120]
fffffff009699ab8: mov w9, #0x3d5
fffffff009699abc: b 0xfffffff009699ad8
fffffff009699ac0: mov x0, x19
fffffff009699ac4: mov x1, x23
fffffff009699ac8: mov x2, x22
fffffff009699acc: bl 0xfffffff0096a335c
fffffff009699ad0: ldr x8, [x19, #3120]
fffffff009699ad4: mov w9, #0x3fa
fffffff009699ad8: adrp x10, 0xfffffff0077b2000
fffffff009699adc: add x10, x10, #0xfbc
fffffff009699ae0: stp x10, x9, [sp, #8]
fffffff009699ae4: str x8, [sp]
fffffff009699ae8: adrp x0, 0xfffffff0077b2000
fffffff009699aec: add x0, x0, #0xfa1
fffffff009699af0: bl 0xfffffff0096a3770
fffffff009699af4: ldr x8, [x19, #3120]
fffffff009699af8: mov w9, #0x3ff
fffffff009699afc: adrp x10, 0xfffffff0077b2000
fffffff009699b00: add x10, x10, #0xfbc
fffffff009699b04: stp x10, x9, [sp, #8]
fffffff009699b08: str x8, [sp]
fffffff009699b0c: adrp x0, 0xfffffff0077b3000
fffffff009699b10: add x0, x0, #0x2c3
fffffff009699b14: bl 0xfffffff0096a3770
fffffff009699b18: ldr x8, [x19, #3120]
fffffff009699b1c: mov w9, #0x3ef
fffffff009699b20: b 0xfffffff009699ad8
fffffff009699b24: ldr x8, [x19, #3120]
fffffff009699b28: mov w9, #0x3f3
fffffff009699b2c: b 0xfffffff009699ad8
fffffff009699b30: bti c
fffffff009699b34: pacibsp
fffffff009699b38: sub sp, sp, #0xd0
fffffff009699b3c: stp x26, x25, [sp, #128]
fffffff009699b40: stp x24, x23, [sp, #144]
fffffff009699b44: stp x22, x21, [sp, #160]
fffffff009699b48: stp x20, x19, [sp, #176]
fffffff009699b4c: stp x29, x30, [sp, #192]
fffffff009699b50: add x29, sp, #0xc0
fffffff009699b54: mov x19, x0
fffffff009699b58: tbnz w4, #2, 0xfffffff009699d2c
fffffff009699b5c: mov x22, x4
fffffff009699b60: mov x24, x3
fffffff009699b64: mov x20, x2
fffffff009699b68: mov x21, x1
fffffff009699b6c: ldr x16, [x19]
fffffff009699b70: mov x26, x19
fffffff009699b74: movk x26, #0xcda1, lsl #48
fffffff009699b78: mov x17, x19
fffffff009699b7c: movk x17, #0xcda1, lsl #48
fffffff009699b80: autda x16, x17
fffffff009699b84: mov x17, #0x570
fffffff009699b88: add x16, x16, x17
fffffff009699b8c: ldr x8, [x16]
fffffff009699b90: mov x0, x19
fffffff009699b94: movk x16, #0x15fd, lsl #48
fffffff009699b98: blraa x8, x16
fffffff009699b9c: tbnz w0, #0, 0xfffffff009699bc8
fffffff009699ba0: ldr x16, [x19]
fffffff009699ba4: autda x16, x26
fffffff009699ba8: mov x17, #0x608
fffffff009699bac: add x16, x16, x17
fffffff009699bb0: ldr x8, [x16]
fffffff009699bb4: mov x0, x19
fffffff009699bb8: mov x1, x21
fffffff009699bbc: movk x16, #0x6dcb, lsl #48
fffffff009699bc0: blraa x8, x16
fffffff009699bc4: cbz w0, 0xfffffff009699bdc
fffffff009699bc8: ldrb w8, [x19, #2456]
fffffff009699bcc: tbnz w8, #0, 0xfffffff009699d50
fffffff009699bd0: mov w0, #0x2e2
fffffff009699bd4: movk w0, #0xe000, lsl #16
fffffff009699bd8: b 0xfffffff009699d10
fffffff009699bdc: mov w23, w21
fffffff009699be0: ldr w8, [x19, #2484]
fffffff009699be4: mov x25, x23
fffffff009699be8: cmp w20, w8
fffffff009699bec: b.cs 0xfffffff009699c00
fffffff009699bf0: ldr x8, [x19, #3152]
fffffff009699bf4: ldrb w8, [x8, #2808]
fffffff009699bf8: tbz w8, #0, 0xfffffff009699dac
fffffff009699bfc: orr x25, x23, #0x4000000000000000
fffffff009699c00: tbnz w22, #1, 0xfffffff009699c10
fffffff009699c04: mov x8, x20
fffffff009699c08: ubfiz x26, x8, #14, #32
fffffff009699c0c: b 0xfffffff009699ca0
fffffff009699c10: mov x0, x19
fffffff009699c14: bl 0xfffffff0096a36b0
fffffff009699c18: ldr x16, [x19]
fffffff009699c1c: autda x16, x26
fffffff009699c20: mov x17, #0x560
fffffff009699c24: add x16, x16, x17
fffffff009699c28: ldr x8, [x16]
fffffff009699c2c: mov x0, x19
fffffff009699c30: mov x1, x21
fffffff009699c34: movk x16, #0x58ff, lsl #48
fffffff009699c38: blraa x8, x16
fffffff009699c3c: tbz w0, #0, 0xfffffff009699de0
fffffff009699c40: adds w8, w20, #0x1
fffffff009699c44: b.cs 0xfffffff009699d60
fffffff009699c48: ldr x0, [x19, #3152]
fffffff009699c4c: add x9, x0, #0x1e0
fffffff009699c50: lsl x10, x23, #3
fffffff009699c54: cmp x10, w10, sxtw
fffffff009699c58: add x11, x9, w10, sxtw
fffffff009699c5c: add x16, x9, x10
fffffff009699c60: movk x16, #0x2bad, lsl #48
fffffff009699c64: csel x11, x11, x16, eq
fffffff009699c68: ldr x9, [x11]
fffffff009699c6c: ldr w9, [x9, #8]
fffffff009699c70: cmp w8, w9
fffffff009699c74: b.cs 0xfffffff009699d60
fffffff009699c78: orr x25, x25, #0x8000000000000000
fffffff009699c7c: ubfiz x26, x20, #14, #32
fffffff009699c80: mov x1, x26
fffffff009699c84: mov w2, #0x4000
fffffff009699c88: mov x3, x25
fffffff009699c8c: mov x4, #0x0
fffffff009699c90: bl 0xfffffff0096a37a0
fffffff009699c94: cbnz w0, 0xfffffff009699dec
fffffff009699c98: mov x0, x19
fffffff009699c9c: bl 0xfffffff0096a3670
fffffff009699ca0: ubfiz x8, x24, #14, #32
fffffff009699ca4: stp x26, x8, [sp, #88]
fffffff009699ca8: ldr w8, [x19, #2468]
fffffff009699cac: stp x8, xzr, [sp, #104]
fffffff009699cb0: str xzr, [sp, #120]
fffffff009699cb4: mov w8, #0x3
fffffff009699cb8: str w8, [sp, #112]
fffffff009699cbc: ldr x0, [x19, #3152]
fffffff009699cc0: add x1, sp, #0x58
fffffff009699cc4: mov w2, #0x1
fffffff009699cc8: mov x3, x25
fffffff009699ccc: mov x4, #0x0
fffffff009699cd0: bl 0xfffffff0096a37c0
fffffff009699cd4: mov x21, x0
fffffff009699cd8: tbz w22, #0, 0xfffffff009699d08
fffffff009699cdc: ldr x0, [x19, #3152]
fffffff009699ce0: ldrb w8, [x0, #2808]
fffffff009699ce4: tbz w8, #0, 0xfffffff009699d08
fffffff009699ce8: ldr w8, [x19, #2484]
fffffff009699cec: cmp w20, w8
fffffff009699cf0: b.cs 0xfffffff009699d08
fffffff009699cf4: ldr w2, [x19, #2468]
fffffff009699cf8: mov x1, x26
fffffff009699cfc: mov x3, x23
fffffff009699d00: mov x4, #0x0
fffffff009699d04: bl 0xfffffff0096a37b0
fffffff009699d08: cbnz w21, 0xfffffff009699d88
fffffff009699d0c: mov w0, #0x0
fffffff009699d10: ldp x29, x30, [sp, #192]
fffffff009699d14: ldp x20, x19, [sp, #176]
fffffff009699d18: ldp x22, x21, [sp, #160]
fffffff009699d1c: ldp x24, x23, [sp, #144]
fffffff009699d20: ldp x26, x25, [sp, #128]
fffffff009699d24: add sp, sp, #0xd0
fffffff009699d28: retab
fffffff009699d2c: ldr x8, [x19, #3120]
fffffff009699d30: mov w9, #0x40e
fffffff009699d34: adrp x10, 0xfffffff0077b2000
fffffff009699d38: add x10, x10, #0xfbc
fffffff009699d3c: stp x10, x9, [sp, #8]
fffffff009699d40: str x8, [sp]
fffffff009699d44: adrp x0, 0xfffffff0077b2000
fffffff009699d48: add x0, x0, #0xfa1
fffffff009699d4c: bl 0xfffffff0096a3770
fffffff009699d50: mov x0, x19
fffffff009699d54: mov x1, x26
fffffff009699d58: mov x2, x21
fffffff009699d5c: bl 0xfffffff0096a33b0
fffffff009699d60: ldr x8, [x19, #3120]
fffffff009699d64: mov w9, #0x439
fffffff009699d68: str x9, [sp, #64]
fffffff009699d6c: adrp x9, 0xfffffff0077b3000
fffffff009699d70: add x9, x9, #0x61
fffffff009699d74: mov w10, #0x9
fffffff009699d78: stp x10, x9, [sp, #48]
fffffff009699d7c: mov w9, #0x1
fffffff009699d80: stp x9, xzr, [sp, #32]
fffffff009699d84: b 0xfffffff009699dd0
fffffff009699d88: ldr x8, [x19, #3120]
fffffff009699d8c: mov w9, #0x45d
fffffff009699d90: adrp x10, 0xfffffff0077b2000
fffffff009699d94: add x10, x10, #0xfbc
fffffff009699d98: stp x10, x9, [sp, #8]
fffffff009699d9c: str x8, [sp]
fffffff009699da0: adrp x0, 0xfffffff0077b3000
fffffff009699da4: add x0, x0, #0x2c3
fffffff009699da8: bl 0xfffffff0096a3770
fffffff009699dac: ldr x8, [x19, #3120]
fffffff009699db0: mov w9, #0x424
fffffff009699db4: str x9, [sp, #64]
fffffff009699db8: adrp x9, 0xfffffff0077b3000
fffffff009699dbc: add x9, x9, #0x61
fffffff009699dc0: mov w10, #0x9
fffffff009699dc4: stp x10, x9, [sp, #48]
fffffff009699dc8: mov w9, #0x1
fffffff009699dcc: stp x9, xzr, [sp, #32]
fffffff009699dd0: stp x21, x20, [sp, #16]
fffffff009699dd4: adrp x0, 0xfffffff0077b3000
fffffff009699dd8: add x0, x0, #0x2dd
fffffff009699ddc: b 0xfffffff009699e1c
fffffff009699de0: ldr x8, [x19, #3120]
fffffff009699de4: mov w9, #0x434
fffffff009699de8: b 0xfffffff009699d34
fffffff009699dec: ldr x8, [x19, #3120]
fffffff009699df0: adrp x9, 0xfffffff0077b3000
fffffff009699df4: add x9, x9, #0x61
fffffff009699df8: mov w10, #0x445
fffffff009699dfc: stp x9, x10, [sp, #64]
fffffff009699e00: mov w9, #0x9
fffffff009699e04: stp xzr, x9, [sp, #48]
fffffff009699e08: mov w9, #0x1
fffffff009699e0c: stp x20, x9, [sp, #32]
fffffff009699e10: stp x0, x21, [sp, #16]
fffffff009699e14: adrp x0, 0xfffffff0077b3000
fffffff009699e18: add x0, x0, #0x332
fffffff009699e1c: stp x8, x19, [sp]
fffffff009699e20: bl 0xfffffff0096a3770
fffffff009699e24: bti c
fffffff009699e28: pacibsp
fffffff009699e2c: sub sp, sp, #0x60
fffffff009699e30: stp x24, x23, [sp, #32]
fffffff009699e34: stp x22, x21, [sp, #48]
fffffff009699e38: stp x20, x19, [sp, #64]
fffffff009699e3c: stp x29, x30, [sp, #80]
fffffff009699e40: add x29, sp, #0x50
fffffff009699e44: mov x19, x0
fffffff009699e48: tbnz w4, #2, 0xfffffff009699f6c
fffffff009699e4c: mov x22, x4
fffffff009699e50: mov x20, x3
fffffff009699e54: mov x21, x2
fffffff009699e58: mov x24, x1
fffffff009699e5c: ldr x16, [x19]
fffffff009699e60: mov x23, x19
fffffff009699e64: movk x23, #0xcda1, lsl #48
fffffff009699e68: mov x17, x19
fffffff009699e6c: movk x17, #0xcda1, lsl #48
fffffff009699e70: autda x16, x17
fffffff009699e74: mov x17, #0x570
fffffff009699e78: add x16, x16, x17
fffffff009699e7c: ldr x8, [x16]
fffffff009699e80: mov x0, x19
fffffff009699e84: movk x16, #0x15fd, lsl #48
fffffff009699e88: blraa x8, x16
fffffff009699e8c: tbnz w0, #0, 0xfffffff009699eb8
fffffff009699e90: ldr x16, [x19]
fffffff009699e94: autda x16, x23
fffffff009699e98: mov x17, #0x608
fffffff009699e9c: add x16, x16, x17
fffffff009699ea0: ldr x8, [x16]
fffffff009699ea4: mov x0, x19
fffffff009699ea8: mov x1, x24
fffffff009699eac: movk x16, #0x6dcb, lsl #48
fffffff009699eb0: blraa x8, x16
fffffff009699eb4: cbz w0, 0xfffffff009699ecc
fffffff009699eb8: ldrb w8, [x19, #2456]
fffffff009699ebc: tbnz w8, #0, 0xfffffff009699f90
fffffff009699ec0: mov w0, #0x2e2
fffffff009699ec4: movk w0, #0xe000, lsl #16
fffffff009699ec8: b 0xfffffff009699f54
fffffff009699ecc: mov w24, w24
fffffff009699ed0: and w8, w22, #0x2
fffffff009699ed4: lsr x8, x8, #1
fffffff009699ed8: bfi x24, x8, #63, #1
fffffff009699edc: tbz w22, #5, 0xfffffff009699f08
fffffff009699ee0: ldr x16, [x19]
fffffff009699ee4: autda x16, x23
fffffff009699ee8: mov x17, #0x600
fffffff009699eec: add x16, x16, x17
fffffff009699ef0: ldr x8, [x16]
fffffff009699ef4: mov x0, x19
fffffff009699ef8: movk x16, #0x8b87, lsl #48
fffffff009699efc: blraa x8, x16
fffffff009699f00: tbz w0, #0, 0xfffffff009699fc4
fffffff009699f04: orr x24, x24, #0x800000000000000
fffffff009699f08: tbz w22, #3, 0xfffffff009699f34
fffffff009699f0c: ldr x16, [x19]
fffffff009699f10: autda x16, x23
fffffff009699f14: mov x17, #0x600
fffffff009699f18: add x16, x16, x17
fffffff009699f1c: ldr x8, [x16]
fffffff009699f20: mov x0, x19
fffffff009699f24: movk x16, #0x8b87, lsl #48
fffffff009699f28: blraa x8, x16
fffffff009699f2c: tbz w0, #0, 0xfffffff009699fd0
fffffff009699f30: orr x24, x24, #0x2000000000000000
fffffff009699f34: and w8, w22, #0x10
fffffff009699f38: orr x3, x24, x8, lsl #56
fffffff009699f3c: ldr x0, [x19, #3152]
fffffff009699f40: mov x1, x21
fffffff009699f44: mov x2, x20
fffffff009699f48: mov x4, #0x0
fffffff009699f4c: bl 0xfffffff0096a37c0
fffffff009699f50: cbnz w0, 0xfffffff009699fa0
fffffff009699f54: ldp x29, x30, [sp, #80]
fffffff009699f58: ldp x20, x19, [sp, #64]
fffffff009699f5c: ldp x22, x21, [sp, #48]
fffffff009699f60: ldp x24, x23, [sp, #32]
fffffff009699f64: add sp, sp, #0x60
fffffff009699f68: retab
fffffff009699f6c: ldr x8, [x19, #3120]
fffffff009699f70: mov w9, #0x469
fffffff009699f74: adrp x10, 0xfffffff0077b2000
fffffff009699f78: add x10, x10, #0xfbc
fffffff009699f7c: stp x10, x9, [sp, #8]
fffffff009699f80: str x8, [sp]
fffffff009699f84: adrp x0, 0xfffffff0077b2000
fffffff009699f88: add x0, x0, #0xfa1
fffffff009699f8c: bl 0xfffffff0096a3770
fffffff009699f90: mov x0, x19
fffffff009699f94: mov x1, x23
fffffff009699f98: mov x2, x24
fffffff009699f9c: bl 0xfffffff0096a3404
fffffff009699fa0: ldr x8, [x19, #3120]
fffffff009699fa4: mov w9, #0x489
fffffff009699fa8: adrp x10, 0xfffffff0077b2000
fffffff009699fac: add x10, x10, #0xfbc
fffffff009699fb0: stp x10, x9, [sp, #8]
fffffff009699fb4: str x8, [sp]
fffffff009699fb8: adrp x0, 0xfffffff0077b3000
fffffff009699fbc: add x0, x0, #0x2c3
fffffff009699fc0: bl 0xfffffff0096a3770
fffffff009699fc4: ldr x8, [x19, #3120]
fffffff009699fc8: mov w9, #0x47b
fffffff009699fcc: b 0xfffffff009699f74
fffffff009699fd0: ldr x8, [x19, #3120]
fffffff009699fd4: mov w9, #0x47f
fffffff009699fd8: b 0xfffffff009699f74
fffffff009699fdc: bti c
fffffff009699fe0: pacibsp
fffffff009699fe4: stp x24, x23, [sp, #-64]!
fffffff009699fe8: stp x22, x21, [sp, #16]
fffffff009699fec: stp x20, x19, [sp, #32]
fffffff009699ff0: stp x29, x30, [sp, #48]
fffffff009699ff4: add x29, sp, #0x30
fffffff009699ff8: mov x19, x6
fffffff009699ffc: mov x20, x5
fffffff00969a000: mov x22, x4
fffffff00969a004: mov x21, x2
fffffff00969a008: mov x23, x0
fffffff00969a00c: ldr x16, [x0]
fffffff00969a010: mov x24, x0
fffffff00969a014: movk x24, #0xcda1, lsl #48
fffffff00969a018: mov x17, x0
fffffff00969a01c: movk x17, #0xcda1, lsl #48
fffffff00969a020: autda x16, x17
fffffff00969a024: mov x17, #0x570
fffffff00969a028: add x16, x16, x17
fffffff00969a02c: ldr x8, [x16]
fffffff00969a030: mov x1, x2
fffffff00969a034: movk x16, #0x15fd, lsl #48
fffffff00969a038: blraa x8, x16
fffffff00969a03c: tbnz w0, #0, 0xfffffff00969a068
fffffff00969a040: ldr x16, [x23]
fffffff00969a044: autda x16, x24
fffffff00969a048: mov x17, #0x608
fffffff00969a04c: add x16, x16, x17
fffffff00969a050: ldr x8, [x16]
fffffff00969a054: mov x0, x23
fffffff00969a058: mov x1, x21
fffffff00969a05c: movk x16, #0x6dcb, lsl #48
fffffff00969a060: blraa x8, x16
fffffff00969a064: cbz w0, 0xfffffff00969a088
fffffff00969a068: ldrb w8, [x23, #2456]
fffffff00969a06c: tbnz w8, #0, 0xfffffff00969a0d0
fffffff00969a070: mov w0, #0x0
fffffff00969a074: ldp x29, x30, [sp, #48]
fffffff00969a078: ldp x20, x19, [sp, #32]
fffffff00969a07c: ldp x22, x21, [sp, #16]
fffffff00969a080: ldp x24, x23, [sp], #64
fffffff00969a084: retab
fffffff00969a088: ldr x0, [x23, #3152]
fffffff00969a08c: mov x1, x21
fffffff00969a090: mov x2, x22
fffffff00969a094: mov w3, #0x3
fffffff00969a098: mov w4, #0x0
fffffff00969a09c: bl 0xfffffff0096a3820
fffffff00969a0a0: cbz x0, 0xfffffff00969a074
fffffff00969a0a4: ldr x8, [x0]
fffffff00969a0a8: ubfx x8, x8, #10, #28
fffffff00969a0ac: cbz w8, 0xfffffff00969a070
fffffff00969a0b0: cbz x20, 0xfffffff00969a0b8
fffffff00969a0b4: str w8, [x20]
fffffff00969a0b8: cbz x19, 0xfffffff00969a0c8
fffffff00969a0bc: ldrb w8, [x0]
fffffff00969a0c0: and w8, w8, #0x1
fffffff00969a0c4: strb w8, [x19]
fffffff00969a0c8: mov w0, #0x1
fffffff00969a0cc: b 0xfffffff00969a074
fffffff00969a0d0: mov x0, x23
fffffff00969a0d4: mov x1, x24
fffffff00969a0d8: mov x2, x21
fffffff00969a0dc: bl 0xfffffff0096a3458
fffffff00969a0e0: bti c
fffffff00969a0e4: ret
fffffff00969a0e8: bti c
fffffff00969a0ec: ldr x8, [x0, #3152]
fffffff00969a0f0: ldrb w8, [x8, #2811]
fffffff00969a0f4: and w0, w8, #0x1
fffffff00969a0f8: ret
fffffff00969a0fc: bti c
fffffff00969a100: pacibsp
fffffff00969a104: sub sp, sp, #0x80
fffffff00969a108: stp x22, x21, [sp, #80]
fffffff00969a10c: stp x20, x19, [sp, #96]
fffffff00969a110: stp x29, x30, [sp, #112]
fffffff00969a114: add x29, sp, #0x70
fffffff00969a118: mov x19, x3
fffffff00969a11c: mov x20, x0
fffffff00969a120: adrp x8, 0xfffffff008099000
fffffff00969a124: ldr x8, [x8, #1560]
fffffff00969a128: ldr x8, [x8]
fffffff00969a12c: stur x8, [x29, #-40]
fffffff00969a130: movi v0.2d, #0x0
fffffff00969a134: stp q0, q0, [sp, #32]
fffffff00969a138: stp x1, x2, [sp]
fffffff00969a13c: adrp x2, 0xfffffff0077b3000
fffffff00969a140: add x2, x2, #0x39a
fffffff00969a144: add x0, sp, #0x20
fffffff00969a148: mov w1, #0x20
fffffff00969a14c: bl 0xfffffff0096a37e0
fffffff00969a150: ldr x0, [x20, #168]
fffffff00969a154: mov x17, x0
fffffff00969a158: ldr x16, [x0]
fffffff00969a15c: movk x17, #0xcda1, lsl #48
fffffff00969a160: autda x16, x17
fffffff00969a164: mov x17, x16
fffffff00969a168: xpacd x17
fffffff00969a16c: cmp x16, x17
fffffff00969a170: b.eq 0xfffffff00969a178
fffffff00969a174: brk #0xc472
fffffff00969a178: add x8, x16, #0x118
fffffff00969a17c: ldr x9, [x16, #280]
fffffff00969a180: add x1, sp, #0x20
fffffff00969a184: mov x17, x8
fffffff00969a188: movk x17, #0x37a5, lsl #48
fffffff00969a18c: blraa x9, x17
fffffff00969a190: adrp x8, 0xfffffff008099000
fffffff00969a194: ldr x8, [x8, #1544]
fffffff00969a198: ldr x1, [x8]
fffffff00969a19c: bl 0xfffffff0096a3640
fffffff00969a1a0: mov x21, x0
fffffff00969a1a4: cbz x19, 0xfffffff00969a1e4
fffffff00969a1a8: cbz x21, 0xfffffff00969a1e4
fffffff00969a1ac: ldr x16, [x21]
fffffff00969a1b0: mov x17, x21
fffffff00969a1b4: movk x17, #0xcda1, lsl #48
fffffff00969a1b8: autda x16, x17
fffffff00969a1bc: ldr x8, [x16, #160]!
fffffff00969a1c0: mov x0, x21
fffffff00969a1c4: movk x16, #0xbb9b, lsl #48
fffffff00969a1c8: blraa x8, x16
fffffff00969a1cc: mov w8, w0
fffffff00969a1d0: cbz w0, 0xfffffff00969a1e0
fffffff00969a1d4: ldr x9, [x19]
fffffff00969a1d8: cmp x9, x8
fffffff00969a1dc: b.ne 0xfffffff00969a218
fffffff00969a1e0: str x8, [x19]
fffffff00969a1e4: ldur x8, [x29, #-40]
fffffff00969a1e8: adrp x9, 0xfffffff008099000
fffffff00969a1ec: ldr x9, [x9, #1560]
fffffff00969a1f0: ldr x9, [x9]
fffffff00969a1f4: cmp x9, x8
fffffff00969a1f8: b.ne 0xfffffff00969a214
fffffff00969a1fc: mov x0, x21
fffffff00969a200: ldp x29, x30, [sp, #112]
fffffff00969a204: ldp x20, x19, [sp, #96]
fffffff00969a208: ldp x22, x21, [sp, #80]
fffffff00969a20c: add sp, sp, #0x80
fffffff00969a210: retab
fffffff00969a214: bl 0xfffffff0096a3720
fffffff00969a218: ldr x8, [x20, #3120]
fffffff00969a21c: mov w9, #0x4d2
fffffff00969a220: adrp x10, 0xfffffff0077b2000
fffffff00969a224: add x10, x10, #0xfbc
fffffff00969a228: stp x10, x9, [sp, #8]
fffffff00969a22c: str x8, [sp]
fffffff00969a230: adrp x0, 0xfffffff0077b2000
fffffff00969a234: add x0, x0, #0xfa1
fffffff00969a238: bl 0xfffffff0096a3770
fffffff00969a23c: bti c
fffffff00969a240: pacibsp
fffffff00969a244: sub sp, sp, #0xa0
fffffff00969a248: stp x28, x27, [sp, #64]
fffffff00969a24c: stp x26, x25, [sp, #80]
fffffff00969a250: stp x24, x23, [sp, #96]
fffffff00969a254: stp x22, x21, [sp, #112]
fffffff00969a258: stp x20, x19, [sp, #128]
fffffff00969a25c: stp x29, x30, [sp, #144]
fffffff00969a260: add x29, sp, #0x90
fffffff00969a264: mov x19, x0
fffffff00969a268: stp xzr, xzr, [sp, #48]
fffffff00969a26c: ldrb w8, [x0, #3171]
fffffff00969a270: tbz w8, #0, 0xfffffff00969a2a8
fffffff00969a274: bl 0xfffffff0096a3760
fffffff00969a278: ldr x8, [x19, #3120]
fffffff00969a27c: adrp x9, 0xfffffff0077b4000
fffffff00969a280: add x9, x9, #0x15d
fffffff00969a284: adrp x10, 0xfffffff0077b2000
fffffff00969a288: add x10, x10, #0xc50
fffffff00969a28c: cbz w0, 0xfffffff00969a474
fffffff00969a290: stp x10, x9, [sp, #8]
fffffff00969a294: str x8, [sp]
fffffff00969a298: adrp x0, 0xfffffff0077b4000
fffffff00969a29c: add x0, x0, #0x11c
fffffff00969a2a0: bl 0xfffffff0096a3570
fffffff00969a2a4: b 0xfffffff00969a5f4
fffffff00969a2a8: mov x23, x1
fffffff00969a2ac: mov x0, x19
fffffff00969a2b0: bl 0xfffffff00969de84
fffffff00969a2b4: ldr x8, [x19, #3152]
fffffff00969a2b8: ldrb w8, [x8, #2801]
fffffff00969a2bc: tbz w8, #0, 0xfffffff00969a46c
fffffff00969a2c0: ldr w8, [x19, #5336]
fffffff00969a2c4: cbz w8, 0xfffffff00969a46c
fffffff00969a2c8: str x23, [sp, #40]
fffffff00969a2cc: mov x21, #0x0
fffffff00969a2d0: mov w27, #0x0
fffffff00969a2d4: mov w8, #0x14e0
fffffff00969a2d8: add x22, x19, x8
fffffff00969a2dc: mov w23, #0x704
fffffff00969a2e0: mov w24, #0x4204
fffffff00969a2e4: add x25, sp, #0x30
fffffff00969a2e8: mov w26, #0x70
fffffff00969a2ec: mov x28, #0x2c
fffffff00969a2f0: mov x20, #0x28
fffffff00969a2f4: mov x0, x19
fffffff00969a2f8: bl 0xfffffff009698fa4
fffffff00969a2fc: mov x8, x0
fffffff00969a300: ldr x0, [x19, #3152]
fffffff00969a304: add x9, x0, #0x20
fffffff00969a308: lsl x10, x21, #7
fffffff00969a30c: sub x10, x10, x21, lsl #4
fffffff00969a310: ldr x9, [x9, x10]
fffffff00969a314: cmp w8, #0x203
fffffff00969a318: csel x8, x24, x23, hi
fffffff00969a31c: ldr w8, [x9, x8]
fffffff00969a320: tbnz w8, #0, 0xfffffff00969a390
fffffff00969a324: tbnz w8, #2, 0xfffffff00969a3a8
fffffff00969a328: tbnz w8, #1, 0xfffffff00969a3c0
fffffff00969a32c: tbnz w8, #4, 0xfffffff00969a3dc
fffffff00969a330: tbnz w8, #6, 0xfffffff00969a3f8
fffffff00969a334: tbnz w8, #5, 0xfffffff00969a414
fffffff00969a338: tbnz w8, #8, 0xfffffff00969a430
fffffff00969a33c: tbnz w8, #10, 0xfffffff00969a44c
fffffff00969a340: tbz w8, #9, 0xfffffff00969a35c
fffffff00969a344: mov x9, #0x48
fffffff00969a348: madd x9, x21, x26, x9
fffffff00969a34c: ldr w10, [x22, x9]
fffffff00969a350: add w10, w10, #0x1
fffffff00969a354: str w10, [x22, x9]
fffffff00969a358: mov w27, #0x1
fffffff00969a35c: str w8, [x25, x21, lsl #2]
fffffff00969a360: add x2, sp, #0x30
fffffff00969a364: mov w1, #0x8113
fffffff00969a368: mov w3, #0x10
fffffff00969a36c: mov x4, #0x0
fffffff00969a370: mov x5, #0x0
fffffff00969a374: bl 0xfffffff0096a3790
fffffff00969a378: cbnz w0, 0xfffffff00969a614
fffffff00969a37c: add x21, x21, #0x1
fffffff00969a380: ldr w8, [x19, #5336]
fffffff00969a384: cmp x21, x8
fffffff00969a388: b.cc 0xfffffff00969a2f4
fffffff00969a38c: b 0xfffffff00969a48c
fffffff00969a390: madd x9, x21, x26, x20
fffffff00969a394: ldr w10, [x22, x9]
fffffff00969a398: add w10, w10, #0x1
fffffff00969a39c: str w10, [x22, x9]
fffffff00969a3a0: mov w27, #0x1
fffffff00969a3a4: tbz w8, #2, 0xfffffff00969a328
fffffff00969a3a8: madd x9, x21, x26, x28
fffffff00969a3ac: ldr w10, [x22, x9]
fffffff00969a3b0: add w10, w10, #0x1
fffffff00969a3b4: str w10, [x22, x9]
fffffff00969a3b8: mov w27, #0x1
fffffff00969a3bc: tbz w8, #1, 0xfffffff00969a32c
fffffff00969a3c0: mov x9, #0x30
fffffff00969a3c4: madd x9, x21, x26, x9
fffffff00969a3c8: ldr w10, [x22, x9]
fffffff00969a3cc: add w10, w10, #0x1
fffffff00969a3d0: str w10, [x22, x9]
fffffff00969a3d4: mov w27, #0x1
fffffff00969a3d8: tbz w8, #4, 0xfffffff00969a330
fffffff00969a3dc: mov x9, #0x34
fffffff00969a3e0: madd x9, x21, x26, x9
fffffff00969a3e4: ldr w10, [x22, x9]
fffffff00969a3e8: add w10, w10, #0x1
fffffff00969a3ec: str w10, [x22, x9]
fffffff00969a3f0: mov w27, #0x1
fffffff00969a3f4: tbz w8, #6, 0xfffffff00969a334
fffffff00969a3f8: mov x9, #0x38
fffffff00969a3fc: madd x9, x21, x26, x9
fffffff00969a400: ldr w10, [x22, x9]
fffffff00969a404: add w10, w10, #0x1
fffffff00969a408: str w10, [x22, x9]
fffffff00969a40c: mov w27, #0x1
fffffff00969a410: tbz w8, #5, 0xfffffff00969a338
fffffff00969a414: mov x9, #0x3c
fffffff00969a418: madd x9, x21, x26, x9
fffffff00969a41c: ldr w10, [x22, x9]
fffffff00969a420: add w10, w10, #0x1
fffffff00969a424: str w10, [x22, x9]
fffffff00969a428: mov w27, #0x1
fffffff00969a42c: tbz w8, #8, 0xfffffff00969a33c
fffffff00969a430: mov x9, #0x40
fffffff00969a434: madd x9, x21, x26, x9
fffffff00969a438: ldr w10, [x22, x9]
fffffff00969a43c: add w10, w10, #0x1
fffffff00969a440: str w10, [x22, x9]
fffffff00969a444: mov w27, #0x1
fffffff00969a448: tbz w8, #10, 0xfffffff00969a340
fffffff00969a44c: mov x9, #0x44
fffffff00969a450: madd x9, x21, x26, x9
fffffff00969a454: ldr w10, [x22, x9]
fffffff00969a458: add w10, w10, #0x1
fffffff00969a45c: str w10, [x22, x9]
fffffff00969a460: mov w27, #0x1
fffffff00969a464: tbnz w8, #9, 0xfffffff00969a344
fffffff00969a468: b 0xfffffff00969a35c
fffffff00969a46c: mov w20, #0x1
fffffff00969a470: b 0xfffffff00969a494
fffffff00969a474: stp x10, x9, [sp, #8]
fffffff00969a478: str x8, [sp]
fffffff00969a47c: adrp x0, 0xfffffff0077b4000
fffffff00969a480: add x0, x0, #0x11c
fffffff00969a484: bl 0xfffffff0096a3740
fffffff00969a488: b 0xfffffff00969a5f4
fffffff00969a48c: eor w20, w27, #0x1
fffffff00969a490: ldr x23, [sp, #40]
fffffff00969a494: mov x0, x19
fffffff00969a498: bl 0xfffffff009698fa4
fffffff00969a49c: cmp w0, #0x201
fffffff00969a4a0: b.ls 0xfffffff00969a4c0
fffffff00969a4a4: mov x0, x19
fffffff00969a4a8: bl 0xfffffff00969df40
fffffff00969a4ac: eor w8, w0, #0x1
fffffff00969a4b0: and w8, w8, w20
fffffff00969a4b4: tbnz w8, #0, 0xfffffff00969a528
fffffff00969a4b8: str wzr, [x19, #3264]
fffffff00969a4bc: b 0xfffffff00969a5f4
fffffff00969a4c0: ldr w8, [x19, #2460]
fffffff00969a4c4: cbz w8, 0xfffffff00969a524
fffffff00969a4c8: mov w21, #0x0
fffffff00969a4cc: mov x22, x19
fffffff00969a4d0: movk x22, #0xcda1, lsl #48
fffffff00969a4d4: ldr x16, [x19]
fffffff00969a4d8: autda x16, x22
fffffff00969a4dc: mov x17, #0x560
fffffff00969a4e0: add x16, x16, x17
fffffff00969a4e4: ldr x8, [x16]
fffffff00969a4e8: mov x0, x19
fffffff00969a4ec: mov x1, x21
fffffff00969a4f0: movk x16, #0x58ff, lsl #48
fffffff00969a4f4: blraa x8, x16
fffffff00969a4f8: cbz w0, 0xfffffff00969a514
fffffff00969a4fc: mov x0, x19
fffffff00969a500: mov x1, x21
fffffff00969a504: mov w2, #0x0
fffffff00969a508: bl 0xfffffff00969b2dc
fffffff00969a50c: eor w8, w0, #0x1
fffffff00969a510: and w20, w8, w20
fffffff00969a514: add w21, w21, #0x1
fffffff00969a518: ldr w8, [x19, #2460]
fffffff00969a51c: cmp w21, w8
fffffff00969a520: b.cc 0xfffffff00969a4d4
fffffff00969a524: tbz w20, #0, 0xfffffff00969a4b8
fffffff00969a528: add x8, x19, #0xcbc
fffffff00969a52c: ldr d0, [x8]
fffffff00969a530: movi v1.2s, #0x1
fffffff00969a534: add v0.2s, v0.2s, v1.2s
fffffff00969a538: str d0, [x8]
fffffff00969a53c: mov x0, x19
fffffff00969a540: bl 0xfffffff00969dcf0
fffffff00969a544: mov x0, x19
fffffff00969a548: bl 0xfffffff00969de84
fffffff00969a54c: ldr w8, [x19, #3264]
fffffff00969a550: cmp w8, #0xb
fffffff00969a554: b.cs 0xfffffff00969a638
fffffff00969a558: bl 0xfffffff0096a3760
fffffff00969a55c: mov x21, x0
fffffff00969a560: ldr x20, [x19, #3120]
fffffff00969a564: ldr x16, [x23]
fffffff00969a568: mov x17, x23
fffffff00969a56c: movk x17, #0xcda1, lsl #48
fffffff00969a570: autda x16, x17
fffffff00969a574: ldr x8, [x16, #232]!
fffffff00969a578: mov x0, x23
fffffff00969a57c: movk x16, #0x529a, lsl #48
fffffff00969a580: blraa x8, x16
fffffff00969a584: cbz w21, 0xfffffff00969a5b0
fffffff00969a588: adrp x8, 0xfffffff0077b4000
fffffff00969a58c: add x8, x8, #0x15d
fffffff00969a590: adrp x9, 0xfffffff0077b2000
fffffff00969a594: add x9, x9, #0xc50
fffffff00969a598: stp x8, x0, [sp, #16]
fffffff00969a59c: stp x20, x9, [sp]
fffffff00969a5a0: adrp x0, 0xfffffff0077b4000
fffffff00969a5a4: add x0, x0, #0x1b1
fffffff00969a5a8: bl 0xfffffff0096a3570
fffffff00969a5ac: b 0xfffffff00969a5d4
fffffff00969a5b0: adrp x8, 0xfffffff0077b4000
fffffff00969a5b4: add x8, x8, #0x15d
fffffff00969a5b8: adrp x9, 0xfffffff0077b2000
fffffff00969a5bc: add x9, x9, #0xc50
fffffff00969a5c0: stp x8, x0, [sp, #16]
fffffff00969a5c4: stp x20, x9, [sp]
fffffff00969a5c8: adrp x0, 0xfffffff0077b4000
fffffff00969a5cc: add x0, x0, #0x1b1
fffffff00969a5d0: bl 0xfffffff0096a3740
fffffff00969a5d4: ldr x0, [x19, #3152]
fffffff00969a5d8: mov w1, #0x8110
fffffff00969a5dc: mov x2, #0x0
fffffff00969a5e0: mov x3, #0x0
fffffff00969a5e4: mov x4, #0x0
fffffff00969a5e8: mov x5, #0x0
fffffff00969a5ec: bl 0xfffffff0096a3790
fffffff00969a5f0: cbnz w0, 0xfffffff00969a644
fffffff00969a5f4: ldp x29, x30, [sp, #144]
fffffff00969a5f8: ldp x20, x19, [sp, #128]
fffffff00969a5fc: ldp x22, x21, [sp, #112]
fffffff00969a600: ldp x24, x23, [sp, #96]
fffffff00969a604: ldp x26, x25, [sp, #80]
fffffff00969a608: ldp x28, x27, [sp, #64]
fffffff00969a60c: add sp, sp, #0xa0
fffffff00969a610: retab
fffffff00969a614: ldr x8, [x19, #3120]
fffffff00969a618: mov w9, #0xc00
fffffff00969a61c: adrp x10, 0xfffffff0077b2000
fffffff00969a620: add x10, x10, #0xfbc
fffffff00969a624: stp x10, x9, [sp, #8]
fffffff00969a628: str x8, [sp]
fffffff00969a62c: adrp x0, 0xfffffff0077b2000
fffffff00969a630: add x0, x0, #0xfa1
fffffff00969a634: bl 0xfffffff0096a3770
fffffff00969a638: mov x0, x19
fffffff00969a63c: mov x1, x23
fffffff00969a640: bl 0xfffffff0096a34ac
fffffff00969a644: ldr x8, [x19, #3120]
fffffff00969a648: mov w9, #0xc29
fffffff00969a64c: b 0xfffffff00969a61c
fffffff00969a650: bti c
fffffff00969a654: pacibsp
fffffff00969a658: stp x20, x19, [sp, #-32]!
fffffff00969a65c: stp x29, x30, [sp, #16]
fffffff00969a660: add x29, sp, #0x10
fffffff00969a664: mov x19, x0
fffffff00969a668: bl 0xfffffff009698fa4
fffffff00969a66c: cmp w0, #0x201
fffffff00969a670: b.hi 0xfffffff00969a694
fffffff00969a674: mov x0, x19
fffffff00969a678: ldp x29, x30, [sp, #16]
fffffff00969a67c: ldp x20, x19, [sp], #32
fffffff00969a680: autibsp
fffffff00969a684: eor x16, x30, x30, lsl #1
fffffff00969a688: tbz x16, #62, 0xfffffff00969a690
fffffff00969a68c: brk #0xc471
fffffff00969a690: b 0xfffffff00969d83c
fffffff00969a694: mov x0, x19
fffffff00969a698: ldp x29, x30, [sp, #16]
fffffff00969a69c: ldp x20, x19, [sp], #32
fffffff00969a6a0: autibsp
fffffff00969a6a4: eor x16, x30, x30, lsl #1
fffffff00969a6a8: tbz x16, #62, 0xfffffff00969a6b0
fffffff00969a6ac: brk #0xc471
fffffff00969a6b0: b 0xfffffff00969da10
fffffff00969a6b4: bti c
fffffff00969a6b8: pacibsp
fffffff00969a6bc: stp x22, x21, [sp, #-48]!
fffffff00969a6c0: stp x20, x19, [sp, #16]
fffffff00969a6c4: stp x29, x30, [sp, #32]
fffffff00969a6c8: add x29, sp, #0x20
fffffff00969a6cc: mov x19, x0
fffffff00969a6d0: ldrb w8, [x0, #3168]
fffffff00969a6d4: tbz w8, #0, 0xfffffff00969a748
fffffff00969a6d8: ldr x8, [x19, #3152]
fffffff00969a6dc: ldrb w8, [x8, #2800]
fffffff00969a6e0: tbnz w8, #0, 0xfffffff00969a748
fffffff00969a6e4: ldrb w8, [x19, #3180]
fffffff00969a6e8: tbz w8, #0, 0xfffffff00969a6f4
fffffff00969a6ec: ldrb w8, [x19, #3175]
fffffff00969a6f0: tbnz w8, #0, 0xfffffff00969a700
fffffff00969a6f4: mov x0, x19
fffffff00969a6f8: mov w1, #0x0
fffffff00969a6fc: bl 0xfffffff00969a7b4
fffffff00969a700: mov w8, #0x1
fffffff00969a704: strb w8, [x19, #3108]
fffffff00969a708: ldr w8, [x19, #3240]
fffffff00969a70c: cbz w8, 0xfffffff00969a748
fffffff00969a710: mov x20, #0x0
fffffff00969a714: add x21, x19, #0xcb0
fffffff00969a718: ldr x0, [x21, x20, lsl #3]
fffffff00969a71c: ldr x16, [x0]
fffffff00969a720: mov x17, x0
fffffff00969a724: movk x17, #0xcda1, lsl #48
fffffff00969a728: autda x16, x17
fffffff00969a72c: ldr x8, [x16, #176]!
fffffff00969a730: movk x16, #0x9b16, lsl #48
fffffff00969a734: blraa x8, x16
fffffff00969a738: add x20, x20, #0x1
fffffff00969a73c: ldr w8, [x19, #3240]
fffffff00969a740: cmp x20, x8
fffffff00969a744: b.cc 0xfffffff00969a718
fffffff00969a748: ldrb w8, [x19, #3168]
fffffff00969a74c: tbz w8, #0, 0xfffffff00969a7a0
fffffff00969a750: ldrb w8, [x19, #3177]
fffffff00969a754: tbz w8, #0, 0xfffffff00969a7a0
fffffff00969a758: mov w8, #0x1
fffffff00969a75c: strb w8, [x19, #3108]
fffffff00969a760: ldr w8, [x19, #3240]
fffffff00969a764: cbz w8, 0xfffffff00969a7a0
fffffff00969a768: mov x20, #0x0
fffffff00969a76c: add x21, x19, #0xcb0
fffffff00969a770: ldr x0, [x21, x20, lsl #3]
fffffff00969a774: ldr x16, [x0]
fffffff00969a778: mov x17, x0
fffffff00969a77c: movk x17, #0xcda1, lsl #48
fffffff00969a780: autda x16, x17
fffffff00969a784: ldr x8, [x16, #176]!
fffffff00969a788: movk x16, #0x9b16, lsl #48
fffffff00969a78c: blraa x8, x16
fffffff00969a790: add x20, x20, #0x1
fffffff00969a794: ldr w8, [x19, #3240]
fffffff00969a798: cmp x20, x8
fffffff00969a79c: b.cc 0xfffffff00969a770
fffffff00969a7a0: mov w0, #0x0
fffffff00969a7a4: ldp x29, x30, [sp, #32]
fffffff00969a7a8: ldp x20, x19, [sp, #16]
fffffff00969a7ac: ldp x22, x21, [sp], #48
fffffff00969a7b0: retab
fffffff00969a7b4: bti c
fffffff00969a7b8: pacibsp
fffffff00969a7bc: sub sp, sp, #0x60
fffffff00969a7c0: stp x24, x23, [sp, #32]
fffffff00969a7c4: stp x22, x21, [sp, #48]
fffffff00969a7c8: stp x20, x19, [sp, #64]
fffffff00969a7cc: stp x29, x30, [sp, #80]
fffffff00969a7d0: add x29, sp, #0x50
fffffff00969a7d4: mov x19, x0
fffffff00969a7d8: ldrb w8, [x0, #3168]
fffffff00969a7dc: tbz w8, #0, 0xfffffff00969a960
fffffff00969a7e0: mov x0, x19
fffffff00969a7e4: bl 0xfffffff0096a3690
fffffff00969a7e8: tbz w0, #0, 0xfffffff00969a96c
fffffff00969a7ec: ldrb w8, [x19, #3174]
fffffff00969a7f0: tbz w8, #0, 0xfffffff00969a978
fffffff00969a7f4: ldr x0, [x19, #3152]
fffffff00969a7f8: ldrb w8, [x0, #2800]
fffffff00969a7fc: tbz w8, #0, 0xfffffff00969a808
fffffff00969a800: ldrb w8, [x19, #3172]
fffffff00969a804: tbz w8, #0, 0xfffffff00969a91c
fffffff00969a808: ldrb w8, [x19, #3181]
fffffff00969a80c: tbz w8, #0, 0xfffffff00969a820
fffffff00969a810: adrp x8, 0xfffffff00b466000
fffffff00969a814: ldr x0, [x8, #1008]
fffffff00969a818: bl 0xfffffff0096a3550
fffffff00969a81c: ldr x0, [x19, #3152]
fffffff00969a820: mov w1, #0x8117
fffffff00969a824: mov x2, #0x0
fffffff00969a828: mov x3, #0x0
fffffff00969a82c: mov x4, #0x0
fffffff00969a830: mov x5, #0x0
fffffff00969a834: bl 0xfffffff0096a3790
fffffff00969a838: cbnz w0, 0xfffffff00969a984
fffffff00969a83c: ldrb w8, [x19, #3181]
fffffff00969a840: tbz w8, #0, 0xfffffff00969a850
fffffff00969a844: adrp x8, 0xfffffff00b466000
fffffff00969a848: ldr x0, [x8, #1008]
fffffff00969a84c: bl 0xfffffff0096a3560
fffffff00969a850: mov x0, x19
fffffff00969a854: mov w1, #0x1
fffffff00969a858: bl 0xfffffff0096a1c1c
fffffff00969a85c: ldr w8, [x19, #5336]
fffffff00969a860: cmp w8, #0x2
fffffff00969a864: b.cc 0xfffffff00969a91c
fffffff00969a868: ldr w9, [x19, #2460]
fffffff00969a86c: mov w20, #0x1
fffffff00969a870: mov x23, x19
fffffff00969a874: movk x23, #0xcda1, lsl #48
fffffff00969a878: cbz w9, 0xfffffff00969a910
fffffff00969a87c: mov w21, #0x0
fffffff00969a880: ldr x16, [x19]
fffffff00969a884: autda x16, x23
fffffff00969a888: mov x17, #0x560
fffffff00969a88c: add x16, x16, x17
fffffff00969a890: ldr x8, [x16]
fffffff00969a894: mov x0, x19
fffffff00969a898: mov x1, x21
fffffff00969a89c: movk x16, #0x58ff, lsl #48
fffffff00969a8a0: blraa x8, x16
fffffff00969a8a4: cbz w0, 0xfffffff00969a8fc
fffffff00969a8a8: ldr x16, [x19]
fffffff00969a8ac: autda x16, x23
fffffff00969a8b0: mov x17, #0x608
fffffff00969a8b4: add x16, x16, x17
fffffff00969a8b8: ldr x8, [x16]
fffffff00969a8bc: mov x0, x19
fffffff00969a8c0: mov x1, x21
fffffff00969a8c4: movk x16, #0x6dcb, lsl #48
fffffff00969a8c8: blraa x8, x16
fffffff00969a8cc: tbnz w0, #0, 0xfffffff00969a8fc
fffffff00969a8d0: mov x0, x19
fffffff00969a8d4: mov w1, #0x0
fffffff00969a8d8: mov x2, x21
fffffff00969a8dc: bl 0xfffffff0096a1e5c
fffffff00969a8e0: mov x22, x0
fffffff00969a8e4: mov x0, x19
fffffff00969a8e8: mov x1, x20
fffffff00969a8ec: mov x2, x21
fffffff00969a8f0: bl 0xfffffff0096a1e5c
fffffff00969a8f4: cmp w22, w0
fffffff00969a8f8: b.ne 0xfffffff00969a93c
fffffff00969a8fc: add w21, w21, #0x1
fffffff00969a900: ldr w9, [x19, #2460]
fffffff00969a904: cmp w21, w9
fffffff00969a908: b.cc 0xfffffff00969a880
fffffff00969a90c: ldr w8, [x19, #5336]
fffffff00969a910: add w20, w20, #0x1
fffffff00969a914: cmp w20, w8
fffffff00969a918: b.cc 0xfffffff00969a878
fffffff00969a91c: strb wzr, [x19, #3172]
fffffff00969a920: strb wzr, [x19, #3174]
fffffff00969a924: ldp x29, x30, [sp, #80]
fffffff00969a928: ldp x20, x19, [sp, #64]
fffffff00969a92c: ldp x22, x21, [sp, #48]
fffffff00969a930: ldp x24, x23, [sp, #32]
fffffff00969a934: add sp, sp, #0x60
fffffff00969a938: retab
fffffff00969a93c: ldr x8, [x19, #3120]
fffffff00969a940: mov w9, #0xce6
fffffff00969a944: adrp x10, 0xfffffff0077b2000
fffffff00969a948: add x10, x10, #0xfbc
fffffff00969a94c: stp x10, x9, [sp, #8]
fffffff00969a950: str x8, [sp]
fffffff00969a954: adrp x0, 0xfffffff0077b3000
fffffff00969a958: add x0, x0, #0x2c3
fffffff00969a95c: bl 0xfffffff0096a3770
fffffff00969a960: ldr x8, [x19, #3120]
fffffff00969a964: mov w9, #0xcc7
fffffff00969a968: b 0xfffffff00969a98c
fffffff00969a96c: ldr x8, [x19, #3120]
fffffff00969a970: mov w9, #0xcc8
fffffff00969a974: b 0xfffffff00969a98c
fffffff00969a978: ldr x8, [x19, #3120]
fffffff00969a97c: mov w9, #0xcc9
fffffff00969a980: b 0xfffffff00969a98c
fffffff00969a984: ldr x8, [x19, #3120]
fffffff00969a988: mov w9, #0xcd6
fffffff00969a98c: adrp x10, 0xfffffff0077b2000
fffffff00969a990: add x10, x10, #0xfbc
fffffff00969a994: stp x10, x9, [sp, #8]
fffffff00969a998: str x8, [sp]
fffffff00969a99c: adrp x0, 0xfffffff0077b2000
fffffff00969a9a0: add x0, x0, #0xfa1
fffffff00969a9a4: bl 0xfffffff0096a3770
fffffff00969a9a8: bti c
fffffff00969a9ac: pacibsp
fffffff00969a9b0: sub sp, sp, #0xc0
fffffff00969a9b4: stp x28, x27, [sp, #96]
fffffff00969a9b8: stp x26, x25, [sp, #112]
fffffff00969a9bc: stp x24, x23, [sp, #128]
fffffff00969a9c0: stp x22, x21, [sp, #144]
fffffff00969a9c4: stp x20, x19, [sp, #160]
fffffff00969a9c8: stp x29, x30, [sp, #176]
fffffff00969a9cc: add x29, sp, #0xb0
fffffff00969a9d0: mov x24, x5
fffffff00969a9d4: mov x20, x4
fffffff00969a9d8: mov x23, x3
fffffff00969a9dc: mov x21, x2
fffffff00969a9e0: mov x22, x1
fffffff00969a9e4: mov x19, x0
fffffff00969a9e8: bl 0xfffffff0096a36b0
fffffff00969a9ec: ldr x16, [x19]
fffffff00969a9f0: mov x17, x19
fffffff00969a9f4: movk x17, #0xcda1, lsl #48
fffffff00969a9f8: autda x16, x17
fffffff00969a9fc: mov x17, #0x560
fffffff00969aa00: add x16, x16, x17
fffffff00969aa04: ldr x8, [x16]
fffffff00969aa08: mov x0, x19
fffffff00969aa0c: mov x1, x22
fffffff00969aa10: movk x16, #0x58ff, lsl #48
fffffff00969aa14: blraa x8, x16
fffffff00969aa18: cbz w0, 0xfffffff00969ac34
fffffff00969aa1c: mov x8, x19
fffffff00969aa20: movk x8, #0xcda1, lsl #48
fffffff00969aa24: ldr x16, [x19]
fffffff00969aa28: autda x16, x8
fffffff00969aa2c: mov x17, #0x608
fffffff00969aa30: add x16, x16, x17
fffffff00969aa34: ldr x8, [x16]
fffffff00969aa38: mov x0, x19
fffffff00969aa3c: mov x1, x22
fffffff00969aa40: movk x16, #0x6dcb, lsl #48
fffffff00969aa44: blraa x8, x16
fffffff00969aa48: cbnz w0, 0xfffffff00969ac34
fffffff00969aa4c: cbz w23, 0xfffffff00969ac4c
fffffff00969aa50: ldr x27, [x19, #3232]
fffffff00969aa54: cbz x27, 0xfffffff00969ac4c
fffffff00969aa58: mov x25, #0x0
fffffff00969aa5c: adds w26, w21, w23
fffffff00969aa60: b.cs 0xfffffff00969aac4
fffffff00969aa64: tbz w24, #0, 0xfffffff00969aac4
fffffff00969aa68: mov w3, w22
fffffff00969aa6c: ldr x0, [x19, #3152]
fffffff00969aa70: add x8, x0, #0x1e0
fffffff00969aa74: lsl x9, x3, #3
fffffff00969aa78: cmp x9, w9, sxtw
fffffff00969aa7c: add x10, x8, w9, sxtw
fffffff00969aa80: add x16, x8, x9
fffffff00969aa84: movk x16, #0x2bad, lsl #48
fffffff00969aa88: csel x10, x10, x16, eq
fffffff00969aa8c: ldr x8, [x10]
fffffff00969aa90: tbnz w24, #3, 0xfffffff00969aaa0
fffffff00969aa94: ldr w9, [x8, #12]
fffffff00969aa98: cmp w21, w9
fffffff00969aa9c: b.cc 0xfffffff00969aac0
fffffff00969aaa0: ldr w8, [x8, #8]
fffffff00969aaa4: cmp w26, w8
fffffff00969aaa8: b.cs 0xfffffff00969aac0
fffffff00969aaac: ubfiz x1, x21, #14, #32
fffffff00969aab0: ubfiz x2, x23, #14, #32
fffffff00969aab4: mov x4, #0x0
fffffff00969aab8: bl 0xfffffff0096a37a0
fffffff00969aabc: cbz w0, 0xfffffff00969aaf0
fffffff00969aac0: mov x25, #0x0
fffffff00969aac4: mov x0, x19
fffffff00969aac8: bl 0xfffffff0096a3670
fffffff00969aacc: mov x0, x25
fffffff00969aad0: ldp x29, x30, [sp, #176]
fffffff00969aad4: ldp x20, x19, [sp, #160]
fffffff00969aad8: ldp x22, x21, [sp, #144]
fffffff00969aadc: ldp x24, x23, [sp, #128]
fffffff00969aae0: ldp x26, x25, [sp, #112]
fffffff00969aae4: ldp x28, x27, [sp, #96]
fffffff00969aae8: add sp, sp, #0xc0
fffffff00969aaec: retab
fffffff00969aaf0: ubfiz x8, x22, #5, #32
fffffff00969aaf4: cmp x8, w8, sxtw
fffffff00969aaf8: add x24, x27, w8, sxtw
fffffff00969aafc: add x16, x27, x8
fffffff00969ab00: movk x16, #0x2bad, lsl #48
fffffff00969ab04: csel x24, x24, x16, eq
fffffff00969ab08: ldr x8, [x24, #16]
fffffff00969ab0c: cbz x8, 0xfffffff00969ab64
fffffff00969ab10: and w23, w21, #0xffc00000
fffffff00969ab14: cmp w23, w26
fffffff00969ab18: b.cs 0xfffffff00969ab64
fffffff00969ab1c: ldr x0, [x19, #3152]
fffffff00969ab20: mov x1, x22
fffffff00969ab24: mov x2, x23
fffffff00969ab28: mov w3, #0x2
fffffff00969ab2c: mov w4, #0x0
fffffff00969ab30: bl 0xfffffff0096a3820
fffffff00969ab34: lsr w8, w23, #22
fffffff00969ab38: ldr w9, [x19, #3228]
fffffff00969ab3c: cmp w8, w9
fffffff00969ab40: b.cs 0xfffffff00969aca8
fffffff00969ab44: ldr x9, [x24, #16]
fffffff00969ab48: ldr x10, [x9, w8, uxtw #3]
fffffff00969ab4c: cmp x10, #0x0
fffffff00969ab50: ccmp x10, x0, #0x4, ne
fffffff00969ab54: b.ne 0xfffffff00969accc
fffffff00969ab58: str x0, [x9, x8, lsl #3]
fffffff00969ab5c: add w23, w23, #0x400, lsl #12
fffffff00969ab60: b 0xfffffff00969ab14
fffffff00969ab64: sub w8, w26, #0x1
fffffff00969ab68: lsr w8, w8, #11
fffffff00969ab6c: sub w8, w8, w21, lsr #11
fffffff00969ab70: add w25, w8, #0x1
fffffff00969ab74: and w23, w21, #0xfffff800
fffffff00969ab78: cmp w23, w26
fffffff00969ab7c: b.cs 0xfffffff00969ac00
fffffff00969ab80: ldr x0, [x19, #3152]
fffffff00969ab84: mov x1, x22
fffffff00969ab88: mov x2, x23
fffffff00969ab8c: mov w3, #0x3
fffffff00969ab90: mov w4, #0x0
fffffff00969ab94: bl 0xfffffff0096a3820
fffffff00969ab98: lsr w8, w23, #11
fffffff00969ab9c: ldr w9, [x24]
fffffff00969aba0: cmp w8, w9
fffffff00969aba4: b.cc 0xfffffff00969ac40
fffffff00969aba8: ldr w10, [x19, #3224]
fffffff00969abac: cmp w8, w10
fffffff00969abb0: b.cs 0xfffffff00969ac40
fffffff00969abb4: ldr w10, [x24, #4]
fffffff00969abb8: cmp w8, w10
fffffff00969abbc: b.ls 0xfffffff00969abc4
fffffff00969abc0: str w8, [x24, #4]
fffffff00969abc4: sub x8, x8, x9
fffffff00969abc8: ldr x11, [x24, #8]
fffffff00969abcc: lsl x9, x8, #3
fffffff00969abd0: cmp x9, w9, sxtw
fffffff00969abd4: add x10, x11, w9, sxtw
fffffff00969abd8: add x16, x11, x9
fffffff00969abdc: movk x16, #0x2bad, lsl #48
fffffff00969abe0: csel x10, x10, x16, eq
fffffff00969abe4: ldr x11, [x10]
fffffff00969abe8: cmp x11, #0x0
fffffff00969abec: ccmp x11, x0, #0x4, ne
fffffff00969abf0: b.ne 0xfffffff00969ac58
fffffff00969abf4: str x0, [x10]
fffffff00969abf8: add w23, w23, #0x800
fffffff00969abfc: b 0xfffffff00969ab78
fffffff00969ac00: lsr w8, w21, #11
fffffff00969ac04: cbz x20, 0xfffffff00969ac0c
fffffff00969ac08: str w25, [x20]
fffffff00969ac0c: ldr w9, [x24]
fffffff00969ac10: sub x8, x8, x9
fffffff00969ac14: lsl x8, x8, #3
fffffff00969ac18: ldr x9, [x24, #8]
fffffff00969ac1c: cmp x8, w8, sxtw
fffffff00969ac20: add x25, x9, w8, sxtw
fffffff00969ac24: add x16, x9, x8
fffffff00969ac28: movk x16, #0x2bad, lsl #48
fffffff00969ac2c: csel x25, x25, x16, eq
fffffff00969ac30: b 0xfffffff00969aac4
fffffff00969ac34: ldr x8, [x19, #3120]
fffffff00969ac38: mov w9, #0x62d
fffffff00969ac3c: b 0xfffffff00969acb0
fffffff00969ac40: ldr x8, [x19, #3120]
fffffff00969ac44: mov w9, #0x667
fffffff00969ac48: b 0xfffffff00969acb0
fffffff00969ac4c: ldr x8, [x19, #3120]
fffffff00969ac50: mov w9, #0x62f
fffffff00969ac54: b 0xfffffff00969acb0
fffffff00969ac58: ldr x10, [x19, #3120]
fffffff00969ac5c: ldr x11, [x24, #8]
fffffff00969ac60: cmp x9, w9, sxtw
fffffff00969ac64: add x12, x11, w9, sxtw
fffffff00969ac68: add x16, x11, x9
fffffff00969ac6c: movk x16, #0x2bad, lsl #48
fffffff00969ac70: csel x12, x12, x16, eq
fffffff00969ac74: ldr x9, [x12]
fffffff00969ac78: mov w11, #0x673
fffffff00969ac7c: str x11, [sp, #80]
fffffff00969ac80: adrp x11, 0xfffffff0077b3000
fffffff00969ac84: add x11, x11, #0x61
fffffff00969ac88: stp x0, x11, [sp, #64]
fffffff00969ac8c: stp x25, x9, [sp, #48]
fffffff00969ac90: stp x8, x12, [sp, #32]
fffffff00969ac94: stp x24, x23, [sp, #16]
fffffff00969ac98: adrp x0, 0xfffffff0077b3000
fffffff00969ac9c: add x0, x0, #0x81a
fffffff00969aca0: stp x10, x19, [sp]
fffffff00969aca4: bl 0xfffffff0096a3770
fffffff00969aca8: ldr x8, [x19, #3120]
fffffff00969acac: mov w9, #0x655
fffffff00969acb0: adrp x10, 0xfffffff0077b2000
fffffff00969acb4: add x10, x10, #0xfbc
fffffff00969acb8: stp x10, x9, [sp, #8]
fffffff00969acbc: str x8, [sp]
fffffff00969acc0: adrp x0, 0xfffffff0077b2000
fffffff00969acc4: add x0, x0, #0xfa1
fffffff00969acc8: bl 0xfffffff0096a3770
fffffff00969accc: ldr x9, [x19, #3120]
fffffff00969acd0: ldr x10, [x24, #16]
fffffff00969acd4: add x11, x10, x8, lsl #3
fffffff00969acd8: ldr x10, [x11]
fffffff00969acdc: mov w12, #0x65b
fffffff00969ace0: adrp x13, 0xfffffff0077b3000
fffffff00969ace4: add x13, x13, #0x61
fffffff00969ace8: stp x13, x12, [sp, #64]
fffffff00969acec: stp x10, x0, [sp, #48]
fffffff00969acf0: stp x8, x11, [sp, #32]
fffffff00969acf4: stp x24, x23, [sp, #16]
fffffff00969acf8: adrp x0, 0xfffffff0077b3000
fffffff00969acfc: add x0, x0, #0x7b1
fffffff00969ad00: stp x9, x19, [sp]
fffffff00969ad04: bl 0xfffffff0096a3770
fffffff00969ad08: bti c
fffffff00969ad0c: ret
fffffff00969ad10: bti c
fffffff00969ad14: pacibsp
fffffff00969ad18: sub sp, sp, #0x50
fffffff00969ad1c: stp x22, x21, [sp, #32]
fffffff00969ad20: stp x20, x19, [sp, #48]
fffffff00969ad24: stp x29, x30, [sp, #64]
fffffff00969ad28: add x29, sp, #0x40
fffffff00969ad2c: ldrb w8, [x0, #3168]
fffffff00969ad30: tbz w8, #0, 0xfffffff00969ae10
fffffff00969ad34: mov x19, x0
fffffff00969ad38: ldrb w8, [x0, #3108]
fffffff00969ad3c: tbz w8, #0, 0xfffffff00969ae10
fffffff00969ad40: ldr w8, [x19, #5336]
fffffff00969ad44: cbz w8, 0xfffffff00969ae10
fffffff00969ad48: mov x20, #0x0
fffffff00969ad4c: mov w21, #0x777
fffffff00969ad50: mov x0, x19
fffffff00969ad54: bl 0xfffffff009698fa4
fffffff00969ad58: cmp w0, #0x201
fffffff00969ad5c: b.hi 0xfffffff00969ad80
fffffff00969ad60: ldr x8, [x19, #3152]
fffffff00969ad64: add x9, x8, #0x20
fffffff00969ad68: lsl x10, x20, #7
fffffff00969ad6c: sub x10, x10, x20, lsl #4
fffffff00969ad70: ldr x9, [x9, x10]
fffffff00969ad74: ldr w9, [x9, #256]
fffffff00969ad78: tbnz w9, #31, 0xfffffff00969ae28
fffffff00969ad7c: b 0xfffffff00969adc8
fffffff00969ad80: mov x0, x19
fffffff00969ad84: bl 0xfffffff009698fa4
fffffff00969ad88: cmp w0, #0x202
fffffff00969ad8c: b.cc 0xfffffff00969ae30
fffffff00969ad90: ldr x8, [x19, #3152]
fffffff00969ad94: ldr w9, [x8, #2788]
fffffff00969ad98: cbz w9, 0xfffffff00969adc8
fffffff00969ad9c: add x10, x8, #0x20
fffffff00969ada0: lsl x11, x20, #7
fffffff00969ada4: sub x11, x11, x20, lsl #4
fffffff00969ada8: ldr x10, [x10, x11]
fffffff00969adac: mov w11, #0x1000
fffffff00969adb0: and w12, w11, #0x3fffffff
fffffff00969adb4: ldr w12, [x10, w12, uxtw #2]
fffffff00969adb8: cbnz w12, 0xfffffff00969ae28
fffffff00969adbc: add w11, w11, #0x1
fffffff00969adc0: subs w9, w9, #0x1
fffffff00969adc4: b.ne 0xfffffff00969adb0
fffffff00969adc8: ldrb w8, [x8, #2801]
fffffff00969adcc: tbz w8, #0, 0xfffffff00969ae00
fffffff00969add0: mov x0, x19
fffffff00969add4: bl 0xfffffff009698fa4
fffffff00969add8: cmp w0, #0x203
fffffff00969addc: b.hi 0xfffffff00969ae00
fffffff00969ade0: ldr x8, [x19, #3152]
fffffff00969ade4: add x8, x8, #0x20
fffffff00969ade8: lsl x9, x20, #7
fffffff00969adec: sub x9, x9, x20, lsl #4
fffffff00969adf0: ldr x8, [x8, x9]
fffffff00969adf4: ldr w8, [x8, #1796]
fffffff00969adf8: tst w8, w21
fffffff00969adfc: b.ne 0xfffffff00969ae28
fffffff00969ae00: add x20, x20, #0x1
fffffff00969ae04: ldr w8, [x19, #5336]
fffffff00969ae08: cmp x20, x8
fffffff00969ae0c: b.cc 0xfffffff00969ad50
fffffff00969ae10: mov w0, #0x0
fffffff00969ae14: ldp x29, x30, [sp, #64]
fffffff00969ae18: ldp x20, x19, [sp, #48]
fffffff00969ae1c: ldp x22, x21, [sp, #32]
fffffff00969ae20: add sp, sp, #0x50
fffffff00969ae24: retab
fffffff00969ae28: mov w0, #0x1
fffffff00969ae2c: b 0xfffffff00969ae14
fffffff00969ae30: ldr x8, [x19, #3120]
fffffff00969ae34: mov w9, #0x3bb
fffffff00969ae38: adrp x10, 0xfffffff0077b5000
fffffff00969ae3c: add x10, x10, #0x59f
fffffff00969ae40: stp x10, x9, [sp, #8]
fffffff00969ae44: str x8, [sp]
fffffff00969ae48: adrp x0, 0xfffffff0077b2000
fffffff00969ae4c: add x0, x0, #0xfa1
fffffff00969ae50: bl 0xfffffff0096a3770
fffffff00969ae54: bti c
fffffff00969ae58: pacibsp
fffffff00969ae5c: sub sp, sp, #0xd0
fffffff00969ae60: stp x28, x27, [sp, #112]
fffffff00969ae64: stp x26, x25, [sp, #128]
fffffff00969ae68: stp x24, x23, [sp, #144]
fffffff00969ae6c: stp x22, x21, [sp, #160]
fffffff00969ae70: stp x20, x19, [sp, #176]
fffffff00969ae74: stp x29, x30, [sp, #192]
fffffff00969ae78: add x29, sp, #0xc0
fffffff00969ae7c: mov x23, x3
fffffff00969ae80: stur w2, [x29, #-92]
fffffff00969ae84: mov x22, x1
fffffff00969ae88: mov x19, x0
fffffff00969ae8c: ldr w26, [x1, #16]
fffffff00969ae90: ubfx x8, x26, #20, #8
fffffff00969ae94: stur x8, [x29, #-88]
fffffff00969ae98: bl 0xfffffff0096a3760
fffffff00969ae9c: mov x24, x0
fffffff00969aea0: ldr x20, [x19, #3120]
fffffff00969aea4: ldrb w8, [x22, #116]
fffffff00969aea8: adrp x28, 0xfffffff0077b3000
fffffff00969aeac: add x28, x28, #0x74
fffffff00969aeb0: adrp x21, 0xfffffff0077b3000
fffffff00969aeb4: add x21, x21, #0x5c
fffffff00969aeb8: tst w8, #0x1
fffffff00969aebc: csel x25, x21, x28, ne
fffffff00969aec0: ldr x0, [x22, #104]
fffffff00969aec4: ldr x16, [x0]
fffffff00969aec8: mov x17, x0
fffffff00969aecc: movk x17, #0xcda1, lsl #48
fffffff00969aed0: autda x16, x17
fffffff00969aed4: ldr x8, [x16, #168]!
fffffff00969aed8: movk x16, #0x2987, lsl #48
fffffff00969aedc: blraa x8, x16
fffffff00969aee0: adrp x9, 0xfffffff0077b3000
fffffff00969aee4: add x9, x9, #0x11b
fffffff00969aee8: adrp x8, 0xfffffff0077b3000
fffffff00969aeec: add x8, x8, #0x903
fffffff00969aef0: cmp w23, #0x0
fffffff00969aef4: csel x27, x8, x9, ne
fffffff00969aef8: ldr w10, [x22, #16]
fffffff00969aefc: ldr x11, [x22, #8]
fffffff00969af00: adrp x9, 0xfffffff0077b3000
fffffff00969af04: add x9, x9, #0x8ea
fffffff00969af08: adrp x8, 0xfffffff0077b2000
fffffff00969af0c: add x8, x8, #0xc50
fffffff00969af10: cbz w24, 0xfffffff00969af38
fffffff00969af14: stp x10, x11, [sp, #64]
fffffff00969af18: stp x0, x27, [sp, #48]
fffffff00969af1c: stp x19, x25, [sp, #32]
fffffff00969af20: stp x9, x20, [sp, #16]
fffffff00969af24: adrp x0, 0xfffffff0077b3000
fffffff00969af28: add x0, x0, #0x895
fffffff00969af2c: stp x20, x8, [sp]
fffffff00969af30: bl 0xfffffff0096a3570
fffffff00969af34: b 0xfffffff00969af58
fffffff00969af38: stp x10, x11, [sp, #64]
fffffff00969af3c: stp x0, x27, [sp, #48]
fffffff00969af40: stp x19, x25, [sp, #32]
fffffff00969af44: stp x9, x20, [sp, #16]
fffffff00969af48: adrp x0, 0xfffffff0077b3000
fffffff00969af4c: add x0, x0, #0x895
fffffff00969af50: stp x20, x8, [sp]
fffffff00969af54: bl 0xfffffff0096a3740
fffffff00969af58: add x8, x19, #0xcd8
fffffff00969af5c: ldur x25, [x29, #-88]
fffffff00969af60: ldr x24, [x8, x25, lsl #3]
fffffff00969af64: cbz x24, 0xfffffff00969b1e4
fffffff00969af68: ldrb w8, [x24, #136]
fffffff00969af6c: tbz w8, #0, 0xfffffff00969af78
fffffff00969af70: mov w0, #0x1
fffffff00969af74: b 0xfffffff00969b024
fffffff00969af78: ldp q0, q1, [x22]
fffffff00969af7c: ldp q2, q3, [x22, #32]
fffffff00969af80: stp q2, q3, [x24, #32]
fffffff00969af84: stp q0, q1, [x24]
fffffff00969af88: ldp q0, q1, [x22, #64]
fffffff00969af8c: ldr q2, [x22, #96]
fffffff00969af90: ldr x8, [x22, #112]
fffffff00969af94: str x8, [x24, #112]
fffffff00969af98: stp q1, q2, [x24, #80]
fffffff00969af9c: str q0, [x24, #64]
fffffff00969afa0: strb w23, [x24, #138]
fffffff00969afa4: ldrb w8, [x19, #3168]
fffffff00969afa8: and w8, w8, #0x1
fffffff00969afac: strb w8, [x24, #137]
fffffff00969afb0: mov x8, #0xffffffffffffffff
fffffff00969afb4: str x8, [x24, #128]
fffffff00969afb8: tbnz w26, #14, 0xfffffff00969afd8
fffffff00969afbc: ldrb w8, [x22, #116]
fffffff00969afc0: tbz w8, #0, 0xfffffff00969b044
fffffff00969afc4: tbz w26, #0, 0xfffffff00969b044
fffffff00969afc8: mov w8, #0x1
fffffff00969afcc: adrp x9, 0xfffffff0077b3000
fffffff00969afd0: add x9, x9, #0x98b
fffffff00969afd4: b 0xfffffff00969afe4
fffffff00969afd8: mov w8, #0x4000
fffffff00969afdc: adrp x9, 0xfffffff0077b3000
fffffff00969afe0: add x9, x9, #0x980
fffffff00969afe4: str x9, [x24, #120]
fffffff00969afe8: ldr w9, [x24, #112]
fffffff00969afec: orr w8, w9, w8
fffffff00969aff0: str w8, [x24, #112]
fffffff00969aff4: dmb ish
fffffff00969aff8: ldrb w8, [x19, #163]
fffffff00969affc: tbnz w8, #6, 0xfffffff00969b01c
fffffff00969b000: mov x0, x19
fffffff00969b004: mov x1, x25
fffffff00969b008: ldur w2, [x29, #-92]
fffffff00969b00c: bl 0xfffffff00969b2dc
fffffff00969b010: tbz w0, #0, 0xfffffff00969b01c
fffffff00969b014: mov w0, #0x0
fffffff00969b018: b 0xfffffff00969b024
fffffff00969b01c: mov w0, #0x1
fffffff00969b020: strb w0, [x24, #136]
fffffff00969b024: ldp x29, x30, [sp, #192]
fffffff00969b028: ldp x20, x19, [sp, #176]
fffffff00969b02c: ldp x22, x21, [sp, #160]
fffffff00969b030: ldp x24, x23, [sp, #144]
fffffff00969b034: ldp x26, x25, [sp, #128]
fffffff00969b038: ldp x28, x27, [sp, #112]
fffffff00969b03c: add sp, sp, #0xd0
fffffff00969b040: retab
fffffff00969b044: tbz w8, #0, 0xfffffff00969b05c
fffffff00969b048: tbz w26, #1, 0xfffffff00969b05c
fffffff00969b04c: mov w8, #0x2
fffffff00969b050: adrp x9, 0xfffffff0077b3000
fffffff00969b054: add x9, x9, #0x998
fffffff00969b058: b 0xfffffff00969afe4
fffffff00969b05c: tbz w8, #0, 0xfffffff00969b074
fffffff00969b060: tbz w26, #2, 0xfffffff00969b074
fffffff00969b064: mov w8, #0x4
fffffff00969b068: adrp x9, 0xfffffff0077b3000
fffffff00969b06c: add x9, x9, #0x9a4
fffffff00969b070: b 0xfffffff00969afe4
fffffff00969b074: tbnz w26, #3, 0xfffffff00969b0a8
fffffff00969b078: tbnz w26, #4, 0xfffffff00969b0b8
fffffff00969b07c: tbnz w26, #5, 0xfffffff00969b0c8
fffffff00969b080: tbnz w26, #29, 0xfffffff00969b0d8
fffffff00969b084: ubfx w8, w26, #6, #2
fffffff00969b088: cmp w8, #0x2
fffffff00969b08c: b.eq 0xfffffff00969b12c
fffffff00969b090: cmp w8, #0x3
fffffff00969b094: b.ne 0xfffffff00969b13c
fffffff00969b098: mov w8, #0xc0
fffffff00969b09c: adrp x9, 0xfffffff0077b3000
fffffff00969b0a0: add x9, x9, #0x9f0
fffffff00969b0a4: b 0xfffffff00969afe4
fffffff00969b0a8: mov w8, #0x8
fffffff00969b0ac: adrp x9, 0xfffffff0077b3000
fffffff00969b0b0: add x9, x9, #0x9b0
fffffff00969b0b4: b 0xfffffff00969b0f0
fffffff00969b0b8: mov w8, #0x10
fffffff00969b0bc: adrp x9, 0xfffffff0077b3000
fffffff00969b0c0: add x9, x9, #0x9bc
fffffff00969b0c4: b 0xfffffff00969b0f0
fffffff00969b0c8: mov w8, #0x20
fffffff00969b0cc: adrp x9, 0xfffffff0077b3000
fffffff00969b0d0: add x9, x9, #0x9ca
fffffff00969b0d4: b 0xfffffff00969b0f0
fffffff00969b0d8: tbz w8, #0, 0xfffffff00969b254
fffffff00969b0dc: ldrb w8, [x19, #2440]
fffffff00969b0e0: tbz w8, #1, 0xfffffff00969b254
fffffff00969b0e4: mov w8, #0x20000000
fffffff00969b0e8: adrp x9, 0xfffffff0077b3000
fffffff00969b0ec: add x9, x9, #0x9d7
fffffff00969b0f0: str x9, [x24, #120]
fffffff00969b0f4: ldr w9, [x24, #112]
fffffff00969b0f8: orr w8, w9, w8
fffffff00969b0fc: str w8, [x24, #112]
fffffff00969b100: ldr x8, [x22, #8]
fffffff00969b104: lsr x2, x8, #14
fffffff00969b108: ldr x0, [x19, #3152]
fffffff00969b10c: mov x1, x25
fffffff00969b110: mov w3, #0x3
fffffff00969b114: mov w4, #0x1
fffffff00969b118: bl 0xfffffff0096a3820
fffffff00969b11c: cbz x0, 0xfffffff00969aff4
fffffff00969b120: ldr x8, [x0]
fffffff00969b124: str x8, [x24, #128]
fffffff00969b128: b 0xfffffff00969aff4
fffffff00969b12c: mov w8, #0x80
fffffff00969b130: adrp x9, 0xfffffff0077b3000
fffffff00969b134: add x9, x9, #0x9e6
fffffff00969b138: b 0xfffffff00969afe4
fffffff00969b13c: tbnz w26, #8, 0xfffffff00969b16c
fffffff00969b140: tbnz w26, #9, 0xfffffff00969b17c
fffffff00969b144: tbnz w26, #10, 0xfffffff00969b18c
fffffff00969b148: tbnz w26, #11, 0xfffffff00969b19c
fffffff00969b14c: tbnz w26, #12, 0xfffffff00969b1ac
fffffff00969b150: tbnz w26, #13, 0xfffffff00969b1bc
fffffff00969b154: tbnz w26, #18, 0xfffffff00969b1d0
fffffff00969b158: tbz w26, #19, 0xfffffff00969b278
fffffff00969b15c: mov w8, #0x80000
fffffff00969b160: adrp x9, 0xfffffff0077b3000
fffffff00969b164: add x9, x9, #0xa52
fffffff00969b168: b 0xfffffff00969b1dc
fffffff00969b16c: mov w8, #0x100
fffffff00969b170: adrp x9, 0xfffffff0077b3000
fffffff00969b174: add x9, x9, #0x9fb
fffffff00969b178: b 0xfffffff00969b0f0
fffffff00969b17c: mov w8, #0x200
fffffff00969b180: adrp x9, 0xfffffff0077b3000
fffffff00969b184: add x9, x9, #0xa0e
fffffff00969b188: b 0xfffffff00969b0f0
fffffff00969b18c: mov w8, #0x400
fffffff00969b190: adrp x9, 0xfffffff0077b3000
fffffff00969b194: add x9, x9, #0xa1b
fffffff00969b198: b 0xfffffff00969afe4
fffffff00969b19c: mov w8, #0x800
fffffff00969b1a0: adrp x9, 0xfffffff0077b3000
fffffff00969b1a4: add x9, x9, #0xa26
fffffff00969b1a8: b 0xfffffff00969b1c8
fffffff00969b1ac: mov w8, #0x1000
fffffff00969b1b0: adrp x9, 0xfffffff0077b3000
fffffff00969b1b4: add x9, x9, #0xa33
fffffff00969b1b8: b 0xfffffff00969b1c8
fffffff00969b1bc: mov w8, #0x2000
fffffff00969b1c0: adrp x9, 0xfffffff0077b3000
fffffff00969b1c4: add x9, x9, #0xa3d
fffffff00969b1c8: ldur x25, [x29, #-88]
fffffff00969b1cc: b 0xfffffff00969b0f0
fffffff00969b1d0: mov w8, #0x40000
fffffff00969b1d4: adrp x9, 0xfffffff0077b3000
fffffff00969b1d8: add x9, x9, #0xa46
fffffff00969b1dc: ldur x25, [x29, #-88]
fffffff00969b1e0: b 0xfffffff00969afe4
fffffff00969b1e4: ldr x20, [x19, #3120]
fffffff00969b1e8: ldrb w8, [x22, #116]
fffffff00969b1ec: tst w8, #0x1
fffffff00969b1f0: csel x21, x21, x28, ne
fffffff00969b1f4: ldr x0, [x22, #104]
fffffff00969b1f8: ldr x16, [x0]
fffffff00969b1fc: mov x17, x0
fffffff00969b200: movk x17, #0xcda1, lsl #48
fffffff00969b204: autda x16, x17
fffffff00969b208: ldr x8, [x16, #168]!
fffffff00969b20c: movk x16, #0x2987, lsl #48
fffffff00969b210: blraa x8, x16
fffffff00969b214: ldr x8, [x22, #8]
fffffff00969b218: ldr w9, [x22, #16]
fffffff00969b21c: mov w10, #0x6f6
fffffff00969b220: str x10, [sp, #80]
fffffff00969b224: adrp x10, 0xfffffff0077b3000
fffffff00969b228: add x10, x10, #0x61
fffffff00969b22c: adrp x11, 0xfffffff0077b3000
fffffff00969b230: add x11, x11, #0x96c
fffffff00969b234: stp x11, x10, [sp, #64]
fffffff00969b238: stp x9, x8, [sp, #48]
fffffff00969b23c: stp x27, x25, [sp, #32]
fffffff00969b240: stp x21, x0, [sp, #16]
fffffff00969b244: adrp x0, 0xfffffff0077b3000
fffffff00969b248: add x0, x0, #0x913
fffffff00969b24c: stp x20, x19, [sp]
fffffff00969b250: bl 0xfffffff0096a3770
fffffff00969b254: ldr x8, [x19, #3120]
fffffff00969b258: mov w9, #0x71e
fffffff00969b25c: adrp x10, 0xfffffff0077b2000
fffffff00969b260: add x10, x10, #0xfbc
fffffff00969b264: stp x10, x9, [sp, #8]
fffffff00969b268: str x8, [sp]
fffffff00969b26c: adrp x0, 0xfffffff0077b2000
fffffff00969b270: add x0, x0, #0xfa1
fffffff00969b274: bl 0xfffffff0096a3770
fffffff00969b278: ldr x20, [x19, #3120]
fffffff00969b27c: ldr x0, [x22, #104]
fffffff00969b280: ldr x16, [x0]
fffffff00969b284: mov x17, x0
fffffff00969b288: movk x17, #0xcda1, lsl #48
fffffff00969b28c: autda x16, x17
fffffff00969b290: ldr x8, [x16, #168]!
fffffff00969b294: movk x16, #0x2987, lsl #48
fffffff00969b298: blraa x8, x16
fffffff00969b29c: ldr x8, [x22, #8]
fffffff00969b2a0: ldr w9, [x22, #16]
fffffff00969b2a4: mov w10, #0x750
fffffff00969b2a8: str x10, [sp, #80]
fffffff00969b2ac: adrp x10, 0xfffffff0077b3000
fffffff00969b2b0: add x11, x10, #0x61
fffffff00969b2b4: adrp x10, 0xfffffff0077b3000
fffffff00969b2b8: add x10, x10, #0x11b
fffffff00969b2bc: stp x10, x11, [sp, #64]
fffffff00969b2c0: stp x9, x8, [sp, #48]
fffffff00969b2c4: ldur x8, [x29, #-88]
fffffff00969b2c8: stp x10, x8, [sp, #32]
fffffff00969b2cc: adrp x8, 0xfffffff0077b3000
fffffff00969b2d0: add x8, x8, #0xa5c
fffffff00969b2d4: stp x0, x8, [sp, #16]
fffffff00969b2d8: b 0xfffffff00969b244
fffffff00969b2dc: bti c
fffffff00969b2e0: pacibsp
fffffff00969b2e4: stp x28, x27, [sp, #-96]!
fffffff00969b2e8: stp x26, x25, [sp, #16]
fffffff00969b2ec: stp x24, x23, [sp, #32]
fffffff00969b2f0: stp x22, x21, [sp, #48]
fffffff00969b2f4: stp x20, x19, [sp, #64]
fffffff00969b2f8: stp x29, x30, [sp, #80]
fffffff00969b2fc: add x29, sp, #0x50
fffffff00969b300: sub sp, sp, #0x200
fffffff00969b304: mov x19, x0
fffffff00969b308: adrp x8, 0xfffffff008099000
fffffff00969b30c: ldr x8, [x8, #1560]
fffffff00969b310: ldr x8, [x8]
fffffff00969b314: stur x8, [x29, #-96]
fffffff00969b318: add x8, sp, #0xc0
fffffff00969b31c: add x8, x8, #0x11c
fffffff00969b320: movi v0.2d, #0x0
fffffff00969b324: str q0, [x8]
fffffff00969b328: stp q0, q0, [sp, #448]
fffffff00969b32c: stp q0, q0, [sp, #416]
fffffff00969b330: stp q0, q0, [sp, #384]
fffffff00969b334: stp q0, q0, [sp, #352]
fffffff00969b338: stp q0, q0, [sp, #320]
fffffff00969b33c: stp q0, q0, [sp, #288]
fffffff00969b340: stp q0, q0, [sp, #256]
fffffff00969b344: stp q0, q0, [sp, #224]
fffffff00969b348: stp q0, q0, [sp, #192]
fffffff00969b34c: dmb ish
fffffff00969b350: add x8, x0, #0xcd8
fffffff00969b354: mov x9, x1
fffffff00969b358: ubfiz x9, x9, #3, #32
fffffff00969b35c: cmp x9, w9, sxtw
fffffff00969b360: add x10, x8, w9, sxtw
fffffff00969b364: add x16, x8, x9
fffffff00969b368: movk x16, #0x2bad, lsl #48
fffffff00969b36c: csel x10, x10, x16, eq
fffffff00969b370: ldr x20, [x10]
fffffff00969b374: cbz x20, 0xfffffff00969b774
fffffff00969b378: mov x23, x2
fffffff00969b37c: mov x22, x1
fffffff00969b380: tbnz w2, #0, 0xfffffff00969b38c
fffffff00969b384: ldrb w8, [x20, #136]
fffffff00969b388: tbz w8, #0, 0xfffffff00969b640
fffffff00969b38c: adrp x8, 0xfffffff0077b3000
fffffff00969b390: add x8, x8, #0xc08
fffffff00969b394: ldr w24, [x20, #112]
fffffff00969b398: adrp x9, 0xfffffff0077b3000
fffffff00969b39c: add x9, x9, #0xc0e
fffffff00969b3a0: tst w24, #0x10000000
fffffff00969b3a4: csel x26, x9, x8, eq
fffffff00969b3a8: ldrb w8, [x20, #138]
fffffff00969b3ac: tbz w8, #0, 0xfffffff00969b3bc
fffffff00969b3b0: adrp x27, 0xfffffff0077b3000
fffffff00969b3b4: add x27, x27, #0x903
fffffff00969b3b8: b 0xfffffff00969b3d8
fffffff00969b3bc: ldrb w8, [x20, #137]
fffffff00969b3c0: adrp x9, 0xfffffff0077b3000
fffffff00969b3c4: add x9, x9, #0xc13
fffffff00969b3c8: adrp x10, 0xfffffff0077b3000
fffffff00969b3cc: add x10, x10, #0x11b
fffffff00969b3d0: tst w8, #0x1
fffffff00969b3d4: csel x27, x10, x9, ne
fffffff00969b3d8: ldr x25, [x20, #8]
fffffff00969b3dc: adrp x8, 0xfffffff0077b3000
fffffff00969b3e0: add x8, x8, #0x74
fffffff00969b3e4: ldrb w9, [x20, #116]
fffffff00969b3e8: adrp x10, 0xfffffff0077b3000
fffffff00969b3ec: add x10, x10, #0x5c
fffffff00969b3f0: tst w9, #0x1
fffffff00969b3f4: csel x8, x10, x8, ne
fffffff00969b3f8: str x8, [sp, #152]
fffffff00969b3fc: ldr x0, [x20, #104]
fffffff00969b400: cbz x0, 0xfffffff00969b428
fffffff00969b404: ldr x16, [x0]
fffffff00969b408: mov x17, x0
fffffff00969b40c: movk x17, #0xcda1, lsl #48
fffffff00969b410: autda x16, x17
fffffff00969b414: ldr x8, [x16, #168]!
fffffff00969b418: movk x16, #0x2987, lsl #48
fffffff00969b41c: blraa x8, x16
fffffff00969b420: mov x21, x0
fffffff00969b424: b 0xfffffff00969b430
fffffff00969b428: adrp x21, 0xfffffff0077b3000
fffffff00969b42c: add x21, x21, #0xc25
fffffff00969b430: ldrb w8, [x20, #137]
fffffff00969b434: tbz w8, #0, 0xfffffff00969b488
fffffff00969b438: ldr x16, [x19]
fffffff00969b43c: mov x17, x19
fffffff00969b440: movk x17, #0xcda1, lsl #48
fffffff00969b444: autda x16, x17
fffffff00969b448: mov x17, #0x6c0
fffffff00969b44c: add x16, x16, x17
fffffff00969b450: ldr x8, [x16]
fffffff00969b454: mov x0, x19
fffffff00969b458: mov x1, x20
fffffff00969b45c: mov x2, x23
fffffff00969b460: movk x16, #0xb39b, lsl #48
fffffff00969b464: blraa x8, x16
fffffff00969b468: mov w8, #0x2df
fffffff00969b46c: movk w8, #0xe000, lsl #16
fffffff00969b470: cmp w0, w8
fffffff00969b474: csel w8, wzr, w23, ne
fffffff00969b478: cbz w0, 0xfffffff00969b608
fffffff00969b47c: mov w28, #0x1
fffffff00969b480: tbz w8, #0, 0xfffffff00969b48c
fffffff00969b484: b 0xfffffff00969b640
fffffff00969b488: mov w28, #0x1
fffffff00969b48c: mov w8, #0x4400
fffffff00969b490: tst w24, w8
fffffff00969b494: b.eq 0xfffffff00969b4c8
fffffff00969b498: ldr x8, [x19, #3120]
fffffff00969b49c: ldr x9, [x20, #120]
fffffff00969b4a0: ldr x10, [x20, #8]
fffffff00969b4a4: stp x26, x10, [sp, #56]
fffffff00969b4a8: stp x9, x27, [sp, #40]
fffffff00969b4ac: stp x21, x22, [sp, #24]
fffffff00969b4b0: adrp x2, 0xfffffff0077b3000
fffffff00969b4b4: add x2, x2, #0xc2f
fffffff00969b4b8: ldr x9, [sp, #152]
fffffff00969b4bc: stp x19, x9, [sp, #8]
fffffff00969b4c0: add x0, sp, #0xc0
fffffff00969b4c4: b 0xfffffff00969b5a8
fffffff00969b4c8: tbnz w24, #19, 0xfffffff00969b67c
fffffff00969b4cc: lsr x23, x25, #14
fffffff00969b4d0: movi v0.2d, #0x0
fffffff00969b4d4: stp q0, q0, [sp, #160]
fffffff00969b4d8: ldr x0, [x19, #3152]
fffffff00969b4dc: mov x1, x22
fffffff00969b4e0: bl 0xfffffff0096a3800
fffffff00969b4e4: cmp w0, #0x4
fffffff00969b4e8: b.cc 0xfffffff00969b51c
fffffff00969b4ec: ldr x0, [x19, #3152]
fffffff00969b4f0: mov x1, x22
fffffff00969b4f4: mov x2, x23
fffffff00969b4f8: mov w3, #0x1
fffffff00969b4fc: mov w4, #0x1
fffffff00969b500: bl 0xfffffff0096a3810
fffffff00969b504: str x0, [sp]
fffffff00969b508: adrp x2, 0xfffffff0077b3000
fffffff00969b50c: add x2, x2, #0xc73
fffffff00969b510: add x0, sp, #0xa0
fffffff00969b514: mov w1, #0x20
fffffff00969b518: bl 0xfffffff0096a37e0
fffffff00969b51c: ldr x9, [x19, #3120]
fffffff00969b520: ldr x8, [x20, #120]
fffffff00969b524: stp x8, x9, [sp, #136]
fffffff00969b528: ldr x25, [x20, #8]
fffffff00969b52c: ldr x0, [x19, #3152]
fffffff00969b530: mov x1, x22
fffffff00969b534: mov x2, x23
fffffff00969b538: mov w3, #0x2
fffffff00969b53c: mov w4, #0x1
fffffff00969b540: bl 0xfffffff0096a3810
fffffff00969b544: mov x24, x0
fffffff00969b548: ldr x0, [x19, #3152]
fffffff00969b54c: mov x1, x22
fffffff00969b550: mov x2, x23
fffffff00969b554: mov w3, #0x3
fffffff00969b558: mov w4, #0x1
fffffff00969b55c: bl 0xfffffff0096a3810
fffffff00969b560: ldr x8, [x20]
fffffff00969b564: ldr x9, [x20, #128]
fffffff00969b568: ldr w10, [x20, #16]
fffffff00969b56c: ldr w11, [x20, #32]
fffffff00969b570: stp x9, x11, [sp, #112]
fffffff00969b574: stp x10, x8, [sp, #96]
fffffff00969b578: stp x24, x0, [sp, #80]
fffffff00969b57c: add x8, sp, #0xa0
fffffff00969b580: stp x25, x8, [sp, #64]
fffffff00969b584: stp x27, x26, [sp, #48]
fffffff00969b588: ldr x8, [sp, #136]
fffffff00969b58c: stp x22, x8, [sp, #32]
fffffff00969b590: adrp x2, 0xfffffff0077b3000
fffffff00969b594: add x2, x2, #0xc7c
fffffff00969b598: ldp x8, x9, [sp, #144]
fffffff00969b59c: stp x9, x21, [sp, #16]
fffffff00969b5a0: add x0, sp, #0xc0
fffffff00969b5a4: str x19, [sp, #8]
fffffff00969b5a8: str x8, [sp]
fffffff00969b5ac: mov w1, #0x12c
fffffff00969b5b0: bl 0xfffffff0096a37e0
fffffff00969b5b4: cbnz w28, 0xfffffff00969b7a8
fffffff00969b5b8: ldr d0, [x20, #16]
fffffff00969b5bc: rev64 v0.2s, v0.2s
fffffff00969b5c0: str d0, [sp, #160]
fffffff00969b5c4: ldr x0, [x19, #3152]
fffffff00969b5c8: add x2, sp, #0xa0
fffffff00969b5cc: mov w1, #0x8111
fffffff00969b5d0: mov w3, #0x8
fffffff00969b5d4: mov x4, #0x0
fffffff00969b5d8: mov x5, #0x0
fffffff00969b5dc: bl 0xfffffff0096a3790
fffffff00969b5e0: cbnz w0, 0xfffffff00969b784
fffffff00969b5e4: add x8, sp, #0xc0
fffffff00969b5e8: str x8, [sp]
fffffff00969b5ec: adrp x0, 0xfffffff0077b3000
fffffff00969b5f0: add x0, x0, #0xe30
fffffff00969b5f4: bl 0xfffffff0096a3740
fffffff00969b5f8: dmb ish
fffffff00969b5fc: strb wzr, [x20, #136]
fffffff00969b600: mov w0, #0x1
fffffff00969b604: b 0xfffffff00969b644
fffffff00969b608: ldr w9, [x20, #20]
fffffff00969b60c: ldr x10, [x19, #3152]
fffffff00969b610: add x10, x10, #0x20
fffffff00969b614: lsl x11, x9, #7
fffffff00969b618: sub x9, x11, x9, lsl #4
fffffff00969b61c: cmp x9, w9, sxtw
fffffff00969b620: add x11, x10, w9, sxtw
fffffff00969b624: add x16, x10, x9
fffffff00969b628: movk x16, #0x2bad, lsl #48
fffffff00969b62c: csel x11, x11, x16, eq
fffffff00969b630: ldr x9, [x11]
fffffff00969b634: ldr w9, [x9, #528]
fffffff00969b638: ubfx w28, w9, #1, #1
fffffff00969b63c: tbz w8, #0, 0xfffffff00969b48c
fffffff00969b640: mov w0, #0x0
fffffff00969b644: ldur x8, [x29, #-96]
fffffff00969b648: adrp x9, 0xfffffff008099000
fffffff00969b64c: ldr x9, [x9, #1560]
fffffff00969b650: ldr x9, [x9]
fffffff00969b654: cmp x9, x8
fffffff00969b658: b.ne 0xfffffff00969b780
fffffff00969b65c: add sp, sp, #0x200
fffffff00969b660: ldp x29, x30, [sp, #80]
fffffff00969b664: ldp x20, x19, [sp, #64]
fffffff00969b668: ldp x22, x21, [sp, #48]
fffffff00969b66c: ldp x24, x23, [sp, #32]
fffffff00969b670: ldp x26, x25, [sp, #16]
fffffff00969b674: ldp x28, x27, [sp], #96
fffffff00969b678: retab
fffffff00969b67c: movi v0.2d, #0x0
fffffff00969b680: stp q0, q0, [sp, #160]
fffffff00969b684: ldr w8, [x19, #2460]
fffffff00969b688: add w8, w8, #0x1f
fffffff00969b68c: cmp w8, #0x20
fffffff00969b690: b.cc 0xfffffff00969b6c8
fffffff00969b694: mov x22, #0x0
fffffff00969b698: add x23, sp, #0xa0
fffffff00969b69c: ldr w1, [x20, #20]
fffffff00969b6a0: mov x0, x19
fffffff00969b6a4: mov x2, x22
fffffff00969b6a8: bl 0xfffffff00969c2ac
fffffff00969b6ac: str w0, [x23, x22, lsl #2]
fffffff00969b6b0: add x22, x22, #0x1
fffffff00969b6b4: ldr w8, [x19, #2460]
fffffff00969b6b8: add w8, w8, #0x1f
fffffff00969b6bc: lsr w8, w8, #5
fffffff00969b6c0: cmp x22, x8
fffffff00969b6c4: b.cc 0xfffffff00969b69c
fffffff00969b6c8: ldrb w8, [x19, #3280]
fffffff00969b6cc: tbz w8, #0, 0xfffffff00969b7cc
fffffff00969b6d0: bl 0xfffffff0096a3760
fffffff00969b6d4: ldr x8, [x19, #3120]
fffffff00969b6d8: ldp w9, w10, [sp, #160]
fffffff00969b6dc: ldp w11, w12, [sp, #168]
fffffff00969b6e0: ldp w13, w14, [sp, #176]
fffffff00969b6e4: ldp w15, w16, [sp, #184]
fffffff00969b6e8: cbz w0, 0xfffffff00969b730
fffffff00969b6ec: stp x15, x16, [sp, #112]
fffffff00969b6f0: stp x13, x14, [sp, #96]
fffffff00969b6f4: stp x11, x12, [sp, #80]
fffffff00969b6f8: stp x9, x10, [sp, #64]
fffffff00969b6fc: stp x21, x24, [sp, #48]
fffffff00969b700: ldr x9, [sp, #152]
fffffff00969b704: stp x19, x9, [sp, #32]
fffffff00969b708: adrp x9, 0xfffffff0077b3000
fffffff00969b70c: add x9, x9, #0xd87
fffffff00969b710: adrp x10, 0xfffffff0077b2000
fffffff00969b714: add x10, x10, #0xc50
fffffff00969b718: stp x9, x8, [sp, #16]
fffffff00969b71c: adrp x0, 0xfffffff0077b3000
fffffff00969b720: add x0, x0, #0xd04
fffffff00969b724: stp x8, x10, [sp]
fffffff00969b728: bl 0xfffffff0096a3570
fffffff00969b72c: b 0xfffffff00969b5b8
fffffff00969b730: stp x15, x16, [sp, #112]
fffffff00969b734: stp x13, x14, [sp, #96]
fffffff00969b738: stp x11, x12, [sp, #80]
fffffff00969b73c: stp x9, x10, [sp, #64]
fffffff00969b740: stp x21, x24, [sp, #48]
fffffff00969b744: ldr x9, [sp, #152]
fffffff00969b748: stp x19, x9, [sp, #32]
fffffff00969b74c: adrp x9, 0xfffffff0077b3000
fffffff00969b750: add x9, x9, #0xd87
fffffff00969b754: adrp x10, 0xfffffff0077b2000
fffffff00969b758: add x10, x10, #0xc50
fffffff00969b75c: stp x9, x8, [sp, #16]
fffffff00969b760: adrp x0, 0xfffffff0077b3000
fffffff00969b764: add x0, x0, #0xd04
fffffff00969b768: stp x8, x10, [sp]
fffffff00969b76c: bl 0xfffffff0096a3740
fffffff00969b770: b 0xfffffff00969b5b8
fffffff00969b774: ldr x8, [x19, #3120]
fffffff00969b778: mov w9, #0x860
fffffff00969b77c: b 0xfffffff00969b78c
fffffff00969b780: bl 0xfffffff0096a3720
fffffff00969b784: ldr x8, [x19, #3120]
fffffff00969b788: mov w9, #0x8df
fffffff00969b78c: adrp x10, 0xfffffff0077b2000
fffffff00969b790: add x10, x10, #0xfbc
fffffff00969b794: stp x10, x9, [sp, #8]
fffffff00969b798: str x8, [sp]
fffffff00969b79c: adrp x0, 0xfffffff0077b2000
fffffff00969b7a0: add x0, x0, #0xfa1
fffffff00969b7a4: bl 0xfffffff0096a3770
fffffff00969b7a8: mov w8, #0x8d9
fffffff00969b7ac: str x8, [sp, #16]
fffffff00969b7b0: adrp x8, 0xfffffff0077b3000
fffffff00969b7b4: add x8, x8, #0x61
fffffff00969b7b8: add x9, sp, #0xc0
fffffff00969b7bc: stp x9, x8, [sp]
fffffff00969b7c0: adrp x0, 0xfffffff0077b3000
fffffff00969b7c4: add x0, x0, #0xe24
fffffff00969b7c8: bl 0xfffffff0096a3770
fffffff00969b7cc: ldr x8, [x19, #3120]
fffffff00969b7d0: ldp w9, w10, [sp, #160]
fffffff00969b7d4: ldp w11, w12, [sp, #168]
fffffff00969b7d8: ldp w13, w14, [sp, #176]
fffffff00969b7dc: ldp w15, w16, [sp, #184]
fffffff00969b7e0: mov w17, #0x8d4
fffffff00969b7e4: adrp x0, 0xfffffff0077b3000
fffffff00969b7e8: add x0, x0, #0x61
fffffff00969b7ec: stp x0, x17, [sp, #104]
fffffff00969b7f0: stp x15, x16, [sp, #88]
fffffff00969b7f4: stp x13, x14, [sp, #72]
fffffff00969b7f8: stp x11, x12, [sp, #56]
fffffff00969b7fc: stp x9, x10, [sp, #40]
fffffff00969b800: stp x21, x24, [sp, #24]
fffffff00969b804: ldr x9, [sp, #152]
fffffff00969b808: stp x19, x9, [sp, #8]
fffffff00969b80c: adrp x0, 0xfffffff0077b3000
fffffff00969b810: add x0, x0, #0xda6
fffffff00969b814: str x8, [sp]
fffffff00969b818: bl 0xfffffff0096a3770
fffffff00969b81c: bti c
fffffff00969b820: pacibsp
fffffff00969b824: sub sp, sp, #0xc0
fffffff00969b828: stp x28, x27, [sp, #96]
fffffff00969b82c: stp x26, x25, [sp, #112]
fffffff00969b830: stp x24, x23, [sp, #128]
fffffff00969b834: stp x22, x21, [sp, #144]
fffffff00969b838: stp x20, x19, [sp, #160]
fffffff00969b83c: stp x29, x30, [sp, #176]
fffffff00969b840: add x29, sp, #0xb0
fffffff00969b844: mov x23, x4
fffffff00969b848: stur w3, [x29, #-84]
fffffff00969b84c: mov x21, x2
fffffff00969b850: mov x28, x1
fffffff00969b854: mov x19, x0
fffffff00969b858: ldr w22, [x2, #16]
fffffff00969b85c: bl 0xfffffff0096a3760
fffffff00969b860: mov x24, x0
fffffff00969b864: ldr x26, [x19, #3120]
fffffff00969b868: ldrb w8, [x21, #116]
fffffff00969b86c: adrp x9, 0xfffffff0077b3000
fffffff00969b870: add x9, x9, #0x74
fffffff00969b874: adrp x20, 0xfffffff0077b3000
fffffff00969b878: add x20, x20, #0x5c
fffffff00969b87c: tst w8, #0x1
fffffff00969b880: csel x25, x20, x9, ne
fffffff00969b884: ldr x0, [x21, #104]
fffffff00969b888: ldr x16, [x0]
fffffff00969b88c: mov x17, x0
fffffff00969b890: movk x17, #0xcda1, lsl #48
fffffff00969b894: autda x16, x17
fffffff00969b898: ldr x8, [x16, #168]!
fffffff00969b89c: movk x16, #0x2987, lsl #48
fffffff00969b8a0: blraa x8, x16
fffffff00969b8a4: adrp x9, 0xfffffff0077b3000
fffffff00969b8a8: add x9, x9, #0x11b
fffffff00969b8ac: adrp x8, 0xfffffff0077b3000
fffffff00969b8b0: add x8, x8, #0x903
fffffff00969b8b4: cmp w23, #0x0
fffffff00969b8b8: csel x27, x8, x9, ne
fffffff00969b8bc: ldr w10, [x21, #16]
fffffff00969b8c0: ldr x11, [x21, #8]
fffffff00969b8c4: adrp x9, 0xfffffff0077b3000
fffffff00969b8c8: add x9, x9, #0xac2
fffffff00969b8cc: adrp x8, 0xfffffff0077b2000
fffffff00969b8d0: add x8, x8, #0xc50
fffffff00969b8d4: cbz w24, 0xfffffff00969b8fc
fffffff00969b8d8: stp x10, x11, [sp, #64]
fffffff00969b8dc: stp x0, x27, [sp, #48]
fffffff00969b8e0: stp x19, x25, [sp, #32]
fffffff00969b8e4: stp x9, x26, [sp, #16]
fffffff00969b8e8: adrp x0, 0xfffffff0077b3000
fffffff00969b8ec: add x0, x0, #0xa64
fffffff00969b8f0: stp x26, x8, [sp]
fffffff00969b8f4: bl 0xfffffff0096a3570
fffffff00969b8f8: b 0xfffffff00969b91c
fffffff00969b8fc: stp x10, x11, [sp, #64]
fffffff00969b900: stp x0, x27, [sp, #48]
fffffff00969b904: stp x19, x25, [sp, #32]
fffffff00969b908: stp x9, x26, [sp, #16]
fffffff00969b90c: adrp x0, 0xfffffff0077b3000
fffffff00969b910: add x0, x0, #0xa64
fffffff00969b914: stp x26, x8, [sp]
fffffff00969b918: bl 0xfffffff0096a3740
fffffff00969b91c: ldr x16, [x19]
fffffff00969b920: mov x17, x19
fffffff00969b924: movk x17, #0xcda1, lsl #48
fffffff00969b928: autda x16, x17
fffffff00969b92c: mov x17, #0x608
fffffff00969b930: add x16, x16, x17
fffffff00969b934: ldr x8, [x16]
fffffff00969b938: mov x0, x19
fffffff00969b93c: mov x1, x28
fffffff00969b940: movk x16, #0x6dcb, lsl #48
fffffff00969b944: blraa x8, x16
fffffff00969b948: cbnz w0, 0xfffffff00969bcd8
fffffff00969b94c: add x8, x19, #0xcd8
fffffff00969b950: ubfiz x9, x28, #3, #32
fffffff00969b954: cmp x9, w9, sxtw
fffffff00969b958: add x10, x8, w9, sxtw
fffffff00969b95c: add x16, x8, x9
fffffff00969b960: movk x16, #0x2bad, lsl #48
fffffff00969b964: csel x10, x10, x16, eq
fffffff00969b968: ldr x24, [x10]
fffffff00969b96c: cbz x24, 0xfffffff00969bd50
fffffff00969b970: ldrb w8, [x24, #136]
fffffff00969b974: tbnz w8, #0, 0xfffffff00969bb24
fffffff00969b978: ldp q0, q1, [x21]
fffffff00969b97c: ldp q2, q3, [x21, #32]
fffffff00969b980: stp q2, q3, [x24, #32]
fffffff00969b984: stp q0, q1, [x24]
fffffff00969b988: ldp q0, q1, [x21, #64]
fffffff00969b98c: ldr q2, [x21, #96]
fffffff00969b990: ldr x8, [x21, #112]
fffffff00969b994: str x8, [x24, #112]
fffffff00969b998: stp q1, q2, [x24, #80]
fffffff00969b99c: str q0, [x24, #64]
fffffff00969b9a0: strb w23, [x24, #138]
fffffff00969b9a4: ldrb w8, [x19, #3168]
fffffff00969b9a8: and w8, w8, #0x1
fffffff00969b9ac: strb w8, [x24, #137]
fffffff00969b9b0: mov x8, #0xffffffffffffffff
fffffff00969b9b4: str x8, [x24, #128]
fffffff00969b9b8: and w8, w22, #0xf
fffffff00969b9bc: cmp w8, #0xa
fffffff00969b9c0: b.ne 0xfffffff00969b9dc
fffffff00969b9c4: mov w8, #0x0
fffffff00969b9c8: mov w9, #0x4000
fffffff00969b9cc: mov w10, #0x1890
fffffff00969b9d0: adrp x11, 0xfffffff0077b3000
fffffff00969b9d4: add x11, x11, #0x980
fffffff00969b9d8: b 0xfffffff00969ba7c
fffffff00969b9dc: ubfx w9, w22, #12, #2
fffffff00969b9e0: ldrb w12, [x21, #116]
fffffff00969b9e4: cmp w8, #0x0
fffffff00969b9e8: cset w10, eq
fffffff00969b9ec: and w10, w10, w12
fffffff00969b9f0: cmp w10, #0x1
fffffff00969b9f4: b.ne 0xfffffff00969ba14
fffffff00969b9f8: cbnz w9, 0xfffffff00969ba14
fffffff00969b9fc: mov w8, #0x0
fffffff00969ba00: mov w9, #0x1
fffffff00969ba04: mov w10, #0x1818
fffffff00969ba08: adrp x11, 0xfffffff0077b3000
fffffff00969ba0c: add x11, x11, #0x98b
fffffff00969ba10: b 0xfffffff00969ba7c
fffffff00969ba14: cmp w9, #0x1
fffffff00969ba18: csel w11, wzr, w10, ne
fffffff00969ba1c: tbz w11, #0, 0xfffffff00969ba38
fffffff00969ba20: mov w8, #0x0
fffffff00969ba24: mov w9, #0x2
fffffff00969ba28: mov w10, #0x1820
fffffff00969ba2c: adrp x11, 0xfffffff0077b3000
fffffff00969ba30: add x11, x11, #0x998
fffffff00969ba34: b 0xfffffff00969ba7c
fffffff00969ba38: cmp w9, #0x2
fffffff00969ba3c: csel w10, wzr, w10, ne
fffffff00969ba40: tbz w10, #0, 0xfffffff00969ba5c
fffffff00969ba44: mov w8, #0x0
fffffff00969ba48: mov w9, #0x4
fffffff00969ba4c: mov w10, #0x1828
fffffff00969ba50: adrp x11, 0xfffffff0077b3000
fffffff00969ba54: add x11, x11, #0x9a4
fffffff00969ba58: b 0xfffffff00969ba7c
fffffff00969ba5c: cbnz w8, 0xfffffff00969bb44
fffffff00969ba60: cmp w9, #0x3
fffffff00969ba64: b.ne 0xfffffff00969bb44
fffffff00969ba68: mov w9, #0x8
fffffff00969ba6c: mov w8, #0x1
fffffff00969ba70: mov w10, #0x1830
fffffff00969ba74: adrp x11, 0xfffffff0077b3000
fffffff00969ba78: add x11, x11, #0x9b0
fffffff00969ba7c: bti j
fffffff00969ba80: str x11, [x24, #120]
fffffff00969ba84: ldr x10, [x19, x10]
fffffff00969ba88: ldr x11, [x19, #3088]
fffffff00969ba8c: str x10, [x11, #16]
fffffff00969ba90: ldr w10, [x24, #112]
fffffff00969ba94: orr w9, w10, w9
fffffff00969ba98: str w9, [x24, #112]
fffffff00969ba9c: mov w9, #0x500
fffffff00969baa0: and w9, w22, w9
fffffff00969baa4: and w10, w22, #0x700
fffffff00969baa8: cmp w10, #0x400
fffffff00969baac: ccmp w9, #0x0, #0x4, ne
fffffff00969bab0: adrp x9, 0xfffffff008099000
fffffff00969bab4: ldr x9, [x9, #1576]
fffffff00969bab8: adrp x10, 0xfffffff008099000
fffffff00969babc: ldr x10, [x10, #1584]
fffffff00969bac0: csel x9, x9, x10, eq
fffffff00969bac4: ldr x9, [x9]
fffffff00969bac8: ldr x9, [x9]
fffffff00969bacc: str x9, [x11, #32]
fffffff00969bad0: cbz w8, 0xfffffff00969bafc
fffffff00969bad4: ldr x8, [x21, #8]
fffffff00969bad8: lsr x2, x8, #14
fffffff00969badc: ldr x0, [x19, #3152]
fffffff00969bae0: mov x1, x28
fffffff00969bae4: mov w3, #0x3
fffffff00969bae8: mov w4, #0x1
fffffff00969baec: bl 0xfffffff0096a3820
fffffff00969baf0: cbz x0, 0xfffffff00969bafc
fffffff00969baf4: ldr x8, [x0]
fffffff00969baf8: str x8, [x24, #128]
fffffff00969bafc: dmb ish
fffffff00969bb00: ldrb w8, [x19, #163]
fffffff00969bb04: tbnz w8, #6, 0xfffffff00969bb1c
fffffff00969bb08: mov x0, x19
fffffff00969bb0c: mov x1, x28
fffffff00969bb10: ldur w2, [x29, #-84]
fffffff00969bb14: bl 0xfffffff00969be9c
fffffff00969bb18: tbnz w0, #0, 0xfffffff00969bb24
fffffff00969bb1c: mov w8, #0x1
fffffff00969bb20: strb w8, [x24, #136]
fffffff00969bb24: ldp x29, x30, [sp, #176]
fffffff00969bb28: ldp x20, x19, [sp, #160]
fffffff00969bb2c: ldp x22, x21, [sp, #144]
fffffff00969bb30: ldp x24, x23, [sp, #128]
fffffff00969bb34: ldp x26, x25, [sp, #112]
fffffff00969bb38: ldp x28, x27, [sp, #96]
fffffff00969bb3c: add sp, sp, #0xc0
fffffff00969bb40: retab
fffffff00969bb44: sub w16, w8, #0x1
fffffff00969bb48: cmp w16, #0xd
fffffff00969bb4c: b.hi 0xfffffff00969bdf0
fffffff00969bb50: mov w9, #0x10
fffffff00969bb54: mov w8, #0x1
fffffff00969bb58: mov w10, #0x1838
fffffff00969bb5c: adrp x11, 0xfffffff0077b3000
fffffff00969bb60: add x11, x11, #0x9bc
fffffff00969bb64: cmp x16, #0xd
fffffff00969bb68: csneg x16, x16, xzr, ls
fffffff00969bb6c: adrp x17, 0xfffffff00969b000
fffffff00969bb70: add x17, x17, #0xe64
fffffff00969bb74: ldrsw x16, [x17, x16, lsl #2]
fffffff00969bb78: adr x17, 0xfffffff00969bb78
fffffff00969bb7c: add x16, x17, x16
fffffff00969bb80: br x16
fffffff00969bb84: bti j
fffffff00969bb88: mov w9, #0x20
fffffff00969bb8c: mov w10, #0x1840
fffffff00969bb90: adrp x11, 0xfffffff0077b3000
fffffff00969bb94: add x11, x11, #0x9ca
fffffff00969bb98: b 0xfffffff00969ba7c
fffffff00969bb9c: bti j
fffffff00969bba0: mov w9, #0x2000
fffffff00969bba4: mov w10, #0x1888
fffffff00969bba8: adrp x11, 0xfffffff0077b3000
fffffff00969bbac: add x11, x11, #0xa3d
fffffff00969bbb0: b 0xfffffff00969ba7c
fffffff00969bbb4: bti j
fffffff00969bbb8: mov w9, #0x800
fffffff00969bbbc: mov w10, #0x1878
fffffff00969bbc0: adrp x11, 0xfffffff0077b3000
fffffff00969bbc4: add x11, x11, #0xa26
fffffff00969bbc8: b 0xfffffff00969ba7c
fffffff00969bbcc: bti j
fffffff00969bbd0: mov x0, x19
fffffff00969bbd4: bl 0xfffffff009698fa4
fffffff00969bbd8: cmp w0, #0x203
fffffff00969bbdc: b.ls 0xfffffff00969bdf0
fffffff00969bbe0: mov w8, #0x0
fffffff00969bbe4: mov w9, #0x100000
fffffff00969bbe8: mov w10, #0x18a8
fffffff00969bbec: adrp x11, 0xfffffff0077b3000
fffffff00969bbf0: add x11, x11, #0xb9e
fffffff00969bbf4: b 0xfffffff00969ba7c
fffffff00969bbf8: bti j
fffffff00969bbfc: mov w9, #0x1000
fffffff00969bc00: mov w10, #0x1880
fffffff00969bc04: adrp x11, 0xfffffff0077b3000
fffffff00969bc08: add x11, x11, #0xa33
fffffff00969bc0c: b 0xfffffff00969ba7c
fffffff00969bc10: bti j
fffffff00969bc14: mov w8, #0x0
fffffff00969bc18: mov w9, #0x400
fffffff00969bc1c: mov w10, #0x1870
fffffff00969bc20: adrp x11, 0xfffffff0077b3000
fffffff00969bc24: add x11, x11, #0xa1b
fffffff00969bc28: b 0xfffffff00969ba7c
fffffff00969bc2c: bti j
fffffff00969bc30: mov w8, #0x0
fffffff00969bc34: mov w9, #0x80
fffffff00969bc38: mov w10, #0x1858
fffffff00969bc3c: adrp x11, 0xfffffff0077b3000
fffffff00969bc40: add x11, x11, #0x9e6
fffffff00969bc44: b 0xfffffff00969ba7c
fffffff00969bc48: bti j
fffffff00969bc4c: mov w8, #0x0
fffffff00969bc50: mov w9, #0x40000
fffffff00969bc54: mov w10, #0x1898
fffffff00969bc58: adrp x11, 0xfffffff0077b3000
fffffff00969bc5c: add x11, x11, #0xa46
fffffff00969bc60: b 0xfffffff00969ba7c
fffffff00969bc64: bti j
fffffff00969bc68: mov w9, #0x200
fffffff00969bc6c: mov w10, #0x1868
fffffff00969bc70: adrp x11, 0xfffffff0077b3000
fffffff00969bc74: add x11, x11, #0xa0e
fffffff00969bc78: b 0xfffffff00969ba7c
fffffff00969bc7c: bti j
fffffff00969bc80: mov w9, #0x100
fffffff00969bc84: mov w10, #0x1860
fffffff00969bc88: adrp x11, 0xfffffff0077b3000
fffffff00969bc8c: add x11, x11, #0x9fb
fffffff00969bc90: b 0xfffffff00969ba7c
fffffff00969bc94: bti j
fffffff00969bc98: mov w8, #0x0
fffffff00969bc9c: mov w9, #0x40
fffffff00969bca0: mov w10, #0x1850
fffffff00969bca4: adrp x11, 0xfffffff0077b3000
fffffff00969bca8: add x11, x11, #0x9f0
fffffff00969bcac: b 0xfffffff00969ba7c
fffffff00969bcb0: bti j
fffffff00969bcb4: tbz w12, #0, 0xfffffff00969bdcc
fffffff00969bcb8: ldrb w8, [x19, #2440]
fffffff00969bcbc: tbz w8, #1, 0xfffffff00969bdcc
fffffff00969bcc0: mov w9, #0x20000000
fffffff00969bcc4: mov w8, #0x1
fffffff00969bcc8: mov w10, #0x1848
fffffff00969bccc: adrp x11, 0xfffffff0077b3000
fffffff00969bcd0: add x11, x11, #0x9d7
fffffff00969bcd4: b 0xfffffff00969ba7c
fffffff00969bcd8: ldr x23, [x19, #3120]
fffffff00969bcdc: ldrb w8, [x21, #116]
fffffff00969bce0: tst w8, #0x1
fffffff00969bce4: adrp x8, 0xfffffff0077b3000
fffffff00969bce8: add x8, x8, #0x74
fffffff00969bcec: csel x22, x20, x8, ne
fffffff00969bcf0: ldr x0, [x21, #104]
fffffff00969bcf4: ldr x16, [x0]
fffffff00969bcf8: mov x17, x0
fffffff00969bcfc: movk x17, #0xcda1, lsl #48
fffffff00969bd00: autda x16, x17
fffffff00969bd04: ldr x8, [x16, #168]!
fffffff00969bd08: movk x16, #0x2987, lsl #48
fffffff00969bd0c: blraa x8, x16
fffffff00969bd10: ldr x8, [x21, #8]
fffffff00969bd14: ldr w9, [x21, #16]
fffffff00969bd18: mov w10, #0x7b0
fffffff00969bd1c: str x10, [sp, #80]
fffffff00969bd20: adrp x10, 0xfffffff0077b3000
fffffff00969bd24: add x10, x10, #0x61
fffffff00969bd28: adrp x11, 0xfffffff0077b3000
fffffff00969bd2c: add x11, x11, #0x96c
fffffff00969bd30: stp x11, x10, [sp, #64]
fffffff00969bd34: stp x9, x8, [sp, #48]
fffffff00969bd38: mov x20, x28
fffffff00969bd3c: stp x27, x20, [sp, #32]
fffffff00969bd40: stp x22, x0, [sp, #16]
fffffff00969bd44: adrp x0, 0xfffffff0077b3000
fffffff00969bd48: add x0, x0, #0xad2
fffffff00969bd4c: b 0xfffffff00969bdc4
fffffff00969bd50: ldr x23, [x19, #3120]
fffffff00969bd54: ldrb w8, [x21, #116]
fffffff00969bd58: tst w8, #0x1
fffffff00969bd5c: adrp x8, 0xfffffff0077b3000
fffffff00969bd60: add x8, x8, #0x74
fffffff00969bd64: csel x22, x20, x8, ne
fffffff00969bd68: ldr x0, [x21, #104]
fffffff00969bd6c: ldr x16, [x0]
fffffff00969bd70: mov x17, x0
fffffff00969bd74: movk x17, #0xcda1, lsl #48
fffffff00969bd78: autda x16, x17
fffffff00969bd7c: ldr x8, [x16, #168]!
fffffff00969bd80: movk x16, #0x2987, lsl #48
fffffff00969bd84: blraa x8, x16
fffffff00969bd88: ldr x8, [x21, #8]
fffffff00969bd8c: ldr w9, [x21, #16]
fffffff00969bd90: mov w10, #0x7c1
fffffff00969bd94: str x10, [sp, #80]
fffffff00969bd98: adrp x10, 0xfffffff0077b3000
fffffff00969bd9c: add x10, x10, #0x61
fffffff00969bda0: adrp x11, 0xfffffff0077b3000
fffffff00969bda4: add x11, x11, #0x96c
fffffff00969bda8: stp x11, x10, [sp, #64]
fffffff00969bdac: stp x9, x8, [sp, #48]
fffffff00969bdb0: mov x20, x28
fffffff00969bdb4: stp x27, x20, [sp, #32]
fffffff00969bdb8: stp x22, x0, [sp, #16]
fffffff00969bdbc: adrp x0, 0xfffffff0077b3000
fffffff00969bdc0: add x0, x0, #0xb3c
fffffff00969bdc4: stp x23, x19, [sp]
fffffff00969bdc8: bl 0xfffffff0096a3770
fffffff00969bdcc: ldr x8, [x19, #3120]
fffffff00969bdd0: mov w9, #0x7f5
fffffff00969bdd4: adrp x10, 0xfffffff0077b2000
fffffff00969bdd8: add x10, x10, #0xfbc
fffffff00969bddc: stp x10, x9, [sp, #8]
fffffff00969bde0: str x8, [sp]
fffffff00969bde4: adrp x0, 0xfffffff0077b2000
fffffff00969bde8: add x0, x0, #0xfa1
fffffff00969bdec: bl 0xfffffff0096a3770
fffffff00969bdf0: bti j
fffffff00969bdf4: ldr x22, [x19, #3120]
fffffff00969bdf8: ldr x0, [x21, #104]
fffffff00969bdfc: ldr x16, [x0]
fffffff00969be00: mov x17, x0
fffffff00969be04: movk x17, #0xcda1, lsl #48
fffffff00969be08: autda x16, x17
fffffff00969be0c: ldr x8, [x16, #168]!
fffffff00969be10: movk x16, #0x2987, lsl #48
fffffff00969be14: blraa x8, x16
fffffff00969be18: ldr x8, [x21, #8]
fffffff00969be1c: ldr w9, [x21, #16]
fffffff00969be20: mov w10, #0x831
fffffff00969be24: str x10, [sp, #80]
fffffff00969be28: adrp x10, 0xfffffff0077b3000
fffffff00969be2c: add x11, x10, #0x61
fffffff00969be30: adrp x10, 0xfffffff0077b3000
fffffff00969be34: add x10, x10, #0x11b
fffffff00969be38: stp x10, x11, [sp, #64]
fffffff00969be3c: stp x9, x8, [sp, #48]
fffffff00969be40: mov x20, x28
fffffff00969be44: stp x10, x20, [sp, #32]
fffffff00969be48: adrp x8, 0xfffffff0077b3000
fffffff00969be4c: add x8, x8, #0xa5c
fffffff00969be50: stp x0, x8, [sp, #16]
fffffff00969be54: adrp x0, 0xfffffff0077b3000
fffffff00969be58: add x0, x0, #0xbaa
fffffff00969be5c: stp x22, x19, [sp]
fffffff00969be60: bl 0xfffffff0096a3770
fffffff00969be64: .inst 0xffffff04 ; undefined
fffffff00969be68: udf #12
fffffff00969be6c: udf #236
fffffff00969be70: udf #284
fffffff00969be74: udf #180
fffffff00969be78: udf #208
fffffff00969be7c: udf #312
fffffff00969be80: udf #260
fffffff00969be84: udf #152
fffffff00969be88: udf #632
fffffff00969be8c: udf #60
fffffff00969be90: udf #128
fffffff00969be94: udf #36
fffffff00969be98: udf #84
fffffff00969be9c: bti c
fffffff00969bea0: pacibsp
fffffff00969bea4: stp x28, x27, [sp, #-96]!
fffffff00969bea8: stp x26, x25, [sp, #16]
fffffff00969beac: stp x24, x23, [sp, #32]
fffffff00969beb0: stp x22, x21, [sp, #48]
fffffff00969beb4: stp x20, x19, [sp, #64]
fffffff00969beb8: stp x29, x30, [sp, #80]
fffffff00969bebc: add x29, sp, #0x50
fffffff00969bec0: sub sp, sp, #0x200
fffffff00969bec4: mov x19, x0
fffffff00969bec8: adrp x8, 0xfffffff008099000
fffffff00969becc: ldr x8, [x8, #1560]
fffffff00969bed0: ldr x8, [x8]
fffffff00969bed4: stur x8, [x29, #-96]
fffffff00969bed8: add x8, sp, #0xc0
fffffff00969bedc: add x8, x8, #0x11c
fffffff00969bee0: movi v0.2d, #0x0
fffffff00969bee4: str q0, [x8]
fffffff00969bee8: stp q0, q0, [sp, #448]
fffffff00969beec: stp q0, q0, [sp, #416]
fffffff00969bef0: stp q0, q0, [sp, #384]
fffffff00969bef4: stp q0, q0, [sp, #352]
fffffff00969bef8: stp q0, q0, [sp, #320]
fffffff00969befc: stp q0, q0, [sp, #288]
fffffff00969bf00: stp q0, q0, [sp, #256]
fffffff00969bf04: stp q0, q0, [sp, #224]
fffffff00969bf08: stp q0, q0, [sp, #192]
fffffff00969bf0c: dmb ish
fffffff00969bf10: add x8, x0, #0xcd8
fffffff00969bf14: mov x9, x1
fffffff00969bf18: ubfiz x9, x9, #3, #32
fffffff00969bf1c: cmp x9, w9, sxtw
fffffff00969bf20: add x10, x8, w9, sxtw
fffffff00969bf24: add x16, x8, x9
fffffff00969bf28: movk x16, #0x2bad, lsl #48
fffffff00969bf2c: csel x10, x10, x16, eq
fffffff00969bf30: ldr x20, [x10]
fffffff00969bf34: cbz x20, 0xfffffff00969c238
fffffff00969bf38: mov x23, x2
fffffff00969bf3c: mov x21, x1
fffffff00969bf40: tbnz w2, #0, 0xfffffff00969bf4c
fffffff00969bf44: ldrb w8, [x20, #136]
fffffff00969bf48: tbz w8, #0, 0xfffffff00969c1fc
fffffff00969bf4c: ldr x24, [x20, #8]
fffffff00969bf50: ldr w25, [x20, #16]
fffffff00969bf54: ldr x8, [x19, #3088]
fffffff00969bf58: ldr x0, [x8, #32]
fffffff00969bf5c: ldr x16, [x0]
fffffff00969bf60: mov x17, x0
fffffff00969bf64: movk x17, #0xcda1, lsl #48
fffffff00969bf68: autda x16, x17
fffffff00969bf6c: ldr x8, [x16, #120]!
fffffff00969bf70: movk x16, #0xd7c8, lsl #48
fffffff00969bf74: blraa x8, x16
fffffff00969bf78: adrp x8, 0xfffffff0077b3000
fffffff00969bf7c: add x8, x8, #0xc0e
fffffff00969bf80: adrp x9, 0xfffffff0077b3000
fffffff00969bf84: add x9, x9, #0xc08
fffffff00969bf88: cmp w0, #0x0
fffffff00969bf8c: csel x26, x9, x8, ne
fffffff00969bf90: ldrb w8, [x20, #138]
fffffff00969bf94: tbz w8, #0, 0xfffffff00969bfa4
fffffff00969bf98: adrp x8, 0xfffffff0077b3000
fffffff00969bf9c: add x8, x8, #0x903
fffffff00969bfa0: b 0xfffffff00969bfc0
fffffff00969bfa4: ldrb w8, [x20, #137]
fffffff00969bfa8: adrp x9, 0xfffffff0077b3000
fffffff00969bfac: add x9, x9, #0xc13
fffffff00969bfb0: adrp x10, 0xfffffff0077b3000
fffffff00969bfb4: add x10, x10, #0x11b
fffffff00969bfb8: tst w8, #0x1
fffffff00969bfbc: csel x8, x10, x9, ne
fffffff00969bfc0: str x8, [sp, #152]
fffffff00969bfc4: adrp x8, 0xfffffff0077b3000
fffffff00969bfc8: add x8, x8, #0x74
fffffff00969bfcc: ldrb w9, [x20, #116]
fffffff00969bfd0: adrp x10, 0xfffffff0077b3000
fffffff00969bfd4: add x10, x10, #0x5c
fffffff00969bfd8: tst w9, #0x1
fffffff00969bfdc: csel x27, x10, x8, ne
fffffff00969bfe0: ldr x0, [x20, #104]
fffffff00969bfe4: cbz x0, 0xfffffff00969c00c
fffffff00969bfe8: ldr x16, [x0]
fffffff00969bfec: mov x17, x0
fffffff00969bff0: movk x17, #0xcda1, lsl #48
fffffff00969bff4: autda x16, x17
fffffff00969bff8: ldr x8, [x16, #168]!
fffffff00969bffc: movk x16, #0x2987, lsl #48
fffffff00969c000: blraa x8, x16
fffffff00969c004: mov x22, x0
fffffff00969c008: b 0xfffffff00969c014
fffffff00969c00c: adrp x22, 0xfffffff0077b3000
fffffff00969c010: add x22, x22, #0xc25
fffffff00969c014: ldrb w8, [x20, #137]
fffffff00969c018: tbz w8, #0, 0xfffffff00969c070
fffffff00969c01c: ldr x16, [x19]
fffffff00969c020: mov x17, x19
fffffff00969c024: movk x17, #0xcda1, lsl #48
fffffff00969c028: autda x16, x17
fffffff00969c02c: mov x17, #0x6c8
fffffff00969c030: add x16, x16, x17
fffffff00969c034: ldr x8, [x16]
fffffff00969c038: mov x0, x19
fffffff00969c03c: mov x1, x21
fffffff00969c040: mov x2, x20
fffffff00969c044: mov x3, x23
fffffff00969c048: movk x16, #0xcaa0, lsl #48
fffffff00969c04c: blraa x8, x16
fffffff00969c050: mov w8, #0x2df
fffffff00969c054: movk w8, #0xe000, lsl #16
fffffff00969c058: cmp w0, w8
fffffff00969c05c: csel w8, wzr, w23, ne
fffffff00969c060: cbz w0, 0xfffffff00969c1c4
fffffff00969c064: mov w28, #0x1
fffffff00969c068: tbz w8, #0, 0xfffffff00969c074
fffffff00969c06c: b 0xfffffff00969c1fc
fffffff00969c070: mov w28, #0x1
fffffff00969c074: and w8, w25, #0xf
fffffff00969c078: sub w8, w8, #0x9
fffffff00969c07c: cmp w8, #0x1
fffffff00969c080: b.hi 0xfffffff00969c0b8
fffffff00969c084: ldr x8, [x19, #3120]
fffffff00969c088: ldr x9, [x20, #120]
fffffff00969c08c: ldr x10, [x20, #8]
fffffff00969c090: stp x26, x10, [sp, #56]
fffffff00969c094: ldr x10, [sp, #152]
fffffff00969c098: stp x9, x10, [sp, #40]
fffffff00969c09c: stp x22, x21, [sp, #24]
fffffff00969c0a0: adrp x2, 0xfffffff0077b3000
fffffff00969c0a4: add x2, x2, #0xc2f
fffffff00969c0a8: stp x19, x27, [sp, #8]
fffffff00969c0ac: add x0, sp, #0xc0
fffffff00969c0b0: str x8, [sp]
fffffff00969c0b4: b 0xfffffff00969c194
fffffff00969c0b8: stp x27, x26, [sp, #136]
fffffff00969c0bc: lsr x23, x24, #14
fffffff00969c0c0: movi v0.2d, #0x0
fffffff00969c0c4: stp q0, q0, [sp, #160]
fffffff00969c0c8: ldr x0, [x19, #3152]
fffffff00969c0cc: mov x1, x21
fffffff00969c0d0: bl 0xfffffff0096a3800
fffffff00969c0d4: cmp w0, #0x4
fffffff00969c0d8: b.cc 0xfffffff00969c10c
fffffff00969c0dc: ldr x0, [x19, #3152]
fffffff00969c0e0: mov x1, x21
fffffff00969c0e4: mov x2, x23
fffffff00969c0e8: mov w3, #0x1
fffffff00969c0ec: mov w4, #0x1
fffffff00969c0f0: bl 0xfffffff0096a3810
fffffff00969c0f4: str x0, [sp]
fffffff00969c0f8: adrp x2, 0xfffffff0077b3000
fffffff00969c0fc: add x2, x2, #0xc73
fffffff00969c100: add x0, sp, #0xa0
fffffff00969c104: mov w1, #0x20
fffffff00969c108: bl 0xfffffff0096a37e0
fffffff00969c10c: ldr x25, [x19, #3120]
fffffff00969c110: ldr x26, [x20, #120]
fffffff00969c114: ldr x27, [x20, #8]
fffffff00969c118: ldr x0, [x19, #3152]
fffffff00969c11c: mov x1, x21
fffffff00969c120: mov x2, x23
fffffff00969c124: mov w3, #0x2
fffffff00969c128: mov w4, #0x1
fffffff00969c12c: bl 0xfffffff0096a3810
fffffff00969c130: mov x24, x0
fffffff00969c134: ldr x0, [x19, #3152]
fffffff00969c138: mov x1, x21
fffffff00969c13c: mov x2, x23
fffffff00969c140: mov w3, #0x3
fffffff00969c144: mov w4, #0x1
fffffff00969c148: bl 0xfffffff0096a3810
fffffff00969c14c: ldr x8, [x20]
fffffff00969c150: ldr x9, [x20, #128]
fffffff00969c154: ldr w10, [x20, #16]
fffffff00969c158: ldr w11, [x20, #32]
fffffff00969c15c: stp x9, x11, [sp, #112]
fffffff00969c160: stp x10, x8, [sp, #96]
fffffff00969c164: stp x24, x0, [sp, #80]
fffffff00969c168: add x8, sp, #0xa0
fffffff00969c16c: stp x27, x8, [sp, #64]
fffffff00969c170: ldp x9, x8, [sp, #144]
fffffff00969c174: stp x8, x9, [sp, #48]
fffffff00969c178: stp x21, x26, [sp, #32]
fffffff00969c17c: adrp x2, 0xfffffff0077b3000
fffffff00969c180: add x2, x2, #0xe3c
fffffff00969c184: ldr x8, [sp, #136]
fffffff00969c188: stp x8, x22, [sp, #16]
fffffff00969c18c: add x0, sp, #0xc0
fffffff00969c190: stp x25, x19, [sp]
fffffff00969c194: mov w1, #0x12c
fffffff00969c198: bl 0xfffffff0096a37e0
fffffff00969c19c: cbnz w28, 0xfffffff00969c260
fffffff00969c1a0: add x8, sp, #0xc0
fffffff00969c1a4: str x8, [sp]
fffffff00969c1a8: adrp x0, 0xfffffff0077b3000
fffffff00969c1ac: add x0, x0, #0xe30
fffffff00969c1b0: bl 0xfffffff0096a3740
fffffff00969c1b4: dmb ish
fffffff00969c1b8: strb wzr, [x20, #136]
fffffff00969c1bc: mov w0, #0x1
fffffff00969c1c0: b 0xfffffff00969c200
fffffff00969c1c4: ldr w9, [x20, #20]
fffffff00969c1c8: ldr x10, [x19, #3152]
fffffff00969c1cc: add x10, x10, #0x20
fffffff00969c1d0: lsl x11, x9, #7
fffffff00969c1d4: sub x9, x11, x9, lsl #4
fffffff00969c1d8: cmp x9, w9, sxtw
fffffff00969c1dc: add x11, x10, w9, sxtw
fffffff00969c1e0: add x16, x10, x9
fffffff00969c1e4: movk x16, #0x2bad, lsl #48
fffffff00969c1e8: csel x11, x11, x16, eq
fffffff00969c1ec: ldr x9, [x11]
fffffff00969c1f0: ldr w9, [x9, #528]
fffffff00969c1f4: ubfx w28, w9, #1, #1
fffffff00969c1f8: tbz w8, #0, 0xfffffff00969c074
fffffff00969c1fc: mov w0, #0x0
fffffff00969c200: ldur x8, [x29, #-96]
fffffff00969c204: adrp x9, 0xfffffff008099000
fffffff00969c208: ldr x9, [x9, #1560]
fffffff00969c20c: ldr x9, [x9]
fffffff00969c210: cmp x9, x8
fffffff00969c214: b.ne 0xfffffff00969c25c
fffffff00969c218: add sp, sp, #0x200
fffffff00969c21c: ldp x29, x30, [sp, #80]
fffffff00969c220: ldp x20, x19, [sp, #64]
fffffff00969c224: ldp x22, x21, [sp, #48]
fffffff00969c228: ldp x24, x23, [sp, #32]
fffffff00969c22c: ldp x26, x25, [sp, #16]
fffffff00969c230: ldp x28, x27, [sp], #96
fffffff00969c234: retab
fffffff00969c238: ldr x8, [x19, #3120]
fffffff00969c23c: mov w9, #0x8f8
fffffff00969c240: adrp x10, 0xfffffff0077b2000
fffffff00969c244: add x10, x10, #0xfbc
fffffff00969c248: stp x10, x9, [sp, #8]
fffffff00969c24c: str x8, [sp]
fffffff00969c250: adrp x0, 0xfffffff0077b2000
fffffff00969c254: add x0, x0, #0xfa1
fffffff00969c258: bl 0xfffffff0096a3770
fffffff00969c25c: bl 0xfffffff0096a3720
fffffff00969c260: mov w8, #0x952
fffffff00969c264: str x8, [sp, #16]
fffffff00969c268: adrp x8, 0xfffffff0077b3000
fffffff00969c26c: add x8, x8, #0x61
fffffff00969c270: add x9, sp, #0xc0
fffffff00969c274: stp x9, x8, [sp]
fffffff00969c278: adrp x0, 0xfffffff0077b3000
fffffff00969c27c: add x0, x0, #0xe24
fffffff00969c280: bl 0xfffffff0096a3770
fffffff00969c284: bti c
fffffff00969c288: ldr x0, [x0, #3152]
fffffff00969c28c: mov w3, #0x2
fffffff00969c290: mov w4, #0x1
fffffff00969c294: b 0xfffffff0096a3810
fffffff00969c298: bti c
fffffff00969c29c: ldr x0, [x0, #3152]
fffffff00969c2a0: mov w3, #0x3
fffffff00969c2a4: mov w4, #0x1
fffffff00969c2a8: b 0xfffffff0096a3810
fffffff00969c2ac: bti c
fffffff00969c2b0: ldr w8, [x0, #3144]
fffffff00969c2b4: cmp w2, w8
fffffff00969c2b8: b.cs 0xfffffff00969c308
fffffff00969c2bc: ldr x8, [x0, #3152]
fffffff00969c2c0: ldrh w9, [x8, #2796]
fffffff00969c2c4: cmp w9, #0x200
fffffff00969c2c8: b.cc 0xfffffff00969c300
fffffff00969c2cc: add x8, x8, #0x20
fffffff00969c2d0: mov w9, #0x70
fffffff00969c2d4: umull x9, w1, w9
fffffff00969c2d8: cmp x9, w9, sxtw
fffffff00969c2dc: add x10, x8, w9, sxtw
fffffff00969c2e0: add x16, x8, x9
fffffff00969c2e4: movk x16, #0x2bad, lsl #48
fffffff00969c2e8: csel x10, x10, x16, eq
fffffff00969c2ec: ldr x8, [x10]
fffffff00969c2f0: add w9, w2, #0x70
fffffff00969c2f4: and w9, w9, #0x3fffffff
fffffff00969c2f8: ldr w0, [x8, w9, uxtw #2]
fffffff00969c2fc: ret
fffffff00969c300: mov w0, #0x0
fffffff00969c304: ret
fffffff00969c308: pacibsp
fffffff00969c30c: sub sp, sp, #0x30
fffffff00969c310: stp x29, x30, [sp, #32]
fffffff00969c314: add x29, sp, #0x20
fffffff00969c318: ldr x8, [x0, #3120]
fffffff00969c31c: mov w9, #0x367
fffffff00969c320: adrp x10, 0xfffffff0077b5000
fffffff00969c324: add x10, x10, #0x59f
fffffff00969c328: stp x10, x9, [sp, #8]
fffffff00969c32c: str x8, [sp]
fffffff00969c330: adrp x0, 0xfffffff0077b2000
fffffff00969c334: add x0, x0, #0xfa1
fffffff00969c338: bl 0xfffffff0096a3770
fffffff00969c33c: bti c
fffffff00969c340: mov x3, x2
fffffff00969c344: mov x2, x1
fffffff00969c348: ldr w8, [x1, #112]
fffffff00969c34c: ubfx w1, w8, #20, #8
fffffff00969c350: ldr x16, [x0]
fffffff00969c354: mov x17, x0
fffffff00969c358: movk x17, #0xcda1, lsl #48
fffffff00969c35c: autda x16, x17
fffffff00969c360: mov x17, #0x6c8
fffffff00969c364: add x16, x16, x17
fffffff00969c368: ldr x8, [x16]
fffffff00969c36c: mov x4, x16
fffffff00969c370: mov x16, x8
fffffff00969c374: mov x17, x4
fffffff00969c378: movk x17, #0xcaa0, lsl #48
fffffff00969c37c: braa x16, x17
fffffff00969c380: bti c
fffffff00969c384: pacibsp
fffffff00969c388: sub sp, sp, #0x160
fffffff00969c38c: stp x28, x27, [sp, #256]
fffffff00969c390: stp x26, x25, [sp, #272]
fffffff00969c394: stp x24, x23, [sp, #288]
fffffff00969c398: stp x22, x21, [sp, #304]
fffffff00969c39c: stp x20, x19, [sp, #320]
fffffff00969c3a0: stp x29, x30, [sp, #336]
fffffff00969c3a4: add x29, sp, #0x150
fffffff00969c3a8: stur w3, [x29, #-104]
fffffff00969c3ac: mov w27, #0x2bc
fffffff00969c3b0: movk w27, #0xe000, lsl #16
fffffff00969c3b4: ldr x8, [x0, #3064]
fffffff00969c3b8: cbz x8, 0xfffffff00969ca78
fffffff00969c3bc: mov x21, x2
fffffff00969c3c0: mov x20, x1
fffffff00969c3c4: mov x19, x0
fffffff00969c3c8: ldr w8, [x2, #20]
fffffff00969c3cc: stur x8, [x29, #-112]
fffffff00969c3d0: add x0, x0, #0xc20
fffffff00969c3d4: bl 0xfffffff0096a35c0
fffffff00969c3d8: tbnz w0, #31, 0xfffffff00969ca9c
fffffff00969c3dc: mov x0, x19
fffffff00969c3e0: bl 0xfffffff009698fa4
fffffff00969c3e4: cmp w0, #0x201
fffffff00969c3e8: b.hi 0xfffffff00969c3f8
fffffff00969c3ec: ldr w8, [x21, #112]
fffffff00969c3f0: stur w8, [x29, #-164]
fffffff00969c3f4: b 0xfffffff00969c3fc
fffffff00969c3f8: stur wzr, [x29, #-164]
fffffff00969c3fc: ldr x25, [x19, #3064]
fffffff00969c400: cbz x25, 0xfffffff00969ca50
fffffff00969c404: add x8, x19, #0x1, lsl #12
fffffff00969c408: ldr x9, [x21, #8]
fffffff00969c40c: lsr x13, x9, #14
fffffff00969c410: add x10, x8, #0x8e8
fffffff00969c414: mov w9, w20
fffffff00969c418: stp x9, x10, [x29, #-144]
fffffff00969c41c: add x9, x8, #0x8c8
fffffff00969c420: add x8, x8, #0x8d8
fffffff00969c424: stp x8, x9, [x29, #-160]
fffffff00969c428: mov w8, #0x1908
fffffff00969c42c: add x24, x19, x8
fffffff00969c430: add x23, x21, #0x20
fffffff00969c434: mov w8, #0x1928
fffffff00969c438: add x22, x19, x8
fffffff00969c43c: add x28, x21, #0x30
fffffff00969c440: mov w8, #0x1890
fffffff00969c444: add x8, x19, x8
fffffff00969c448: mov w9, #0x1848
fffffff00969c44c: add x9, x19, x9
fffffff00969c450: str x9, [sp, #136]
fffffff00969c454: ldur w12, [x29, #-164]
fffffff00969c458: ubfx w9, w12, #6, #2
fffffff00969c45c: str w9, [sp, #148]
fffffff00969c460: mov w9, #0x1850
fffffff00969c464: add x9, x19, x9
fffffff00969c468: str x9, [sp, #120]
fffffff00969c46c: mov w9, #0x1858
fffffff00969c470: add x9, x19, x9
fffffff00969c474: str x9, [sp, #128]
fffffff00969c478: mov w9, #0x1810
fffffff00969c47c: adrp x10, 0xfffffff008099000
fffffff00969c480: ldr x10, [x10, #1576]
fffffff00969c484: adrp x11, 0xfffffff008099000
fffffff00969c488: ldr x11, [x11, #1584]
fffffff00969c48c: add x9, x19, x9
fffffff00969c490: str x9, [sp, #96]
fffffff00969c494: tst w12, #0x10000000
fffffff00969c498: csel x9, x10, x11, eq
fffffff00969c49c: ldr x9, [x9]
fffffff00969c4a0: str x9, [sp, #152]
fffffff00969c4a4: tst w12, #0x8
fffffff00969c4a8: mov w9, #0x1830
fffffff00969c4ac: mov w10, #0x1828
fffffff00969c4b0: csel x9, x10, x9, eq
fffffff00969c4b4: tst w12, #0xc
fffffff00969c4b8: mov w10, #0x1820
fffffff00969c4bc: csel x9, x10, x9, eq
fffffff00969c4c0: tst w12, #0xe
fffffff00969c4c4: mov w10, #0x1818
fffffff00969c4c8: csel x9, x10, x9, eq
fffffff00969c4cc: tst w12, #0xf
fffffff00969c4d0: mov w10, #0x1838
fffffff00969c4d4: csel x9, x10, x9, eq
fffffff00969c4d8: mov w10, #0x403f
fffffff00969c4dc: and w10, w12, w10
fffffff00969c4e0: str w10, [sp, #168]
fffffff00969c4e4: tst w12, #0x1f
fffffff00969c4e8: mov w10, #0x1840
fffffff00969c4ec: csel x9, x10, x9, eq
fffffff00969c4f0: add x10, x19, x9
fffffff00969c4f4: tst w12, #0x4000
fffffff00969c4f8: csel x8, x10, x8, eq
fffffff00969c4fc: str x8, [sp, #160]
fffffff00969c500: tst w12, #0x100
fffffff00969c504: mov w8, #0x1860
fffffff00969c508: mov w9, #0x1868
fffffff00969c50c: csel x8, x9, x8, eq
fffffff00969c510: tst w12, #0x300
fffffff00969c514: mov w9, #0x1870
fffffff00969c518: csel x8, x9, x8, eq
fffffff00969c51c: tst w12, #0x700
fffffff00969c520: mov w9, #0x1878
fffffff00969c524: csel x8, x9, x8, eq
fffffff00969c528: tst w12, #0xf00
fffffff00969c52c: mov w9, #0x1880
fffffff00969c530: csel x8, x9, x8, eq
fffffff00969c534: tst w12, #0x1f00
fffffff00969c538: mov w9, #0x1888
fffffff00969c53c: csel x8, x9, x8, eq
fffffff00969c540: tst w12, #0x3f00
fffffff00969c544: mov w9, #0x1898
fffffff00969c548: csel x8, x9, x8, eq
fffffff00969c54c: mov w9, #0x3f00
fffffff00969c550: movk w9, #0x4, lsl #16
fffffff00969c554: orr w10, w9, #0x80000
fffffff00969c558: tst w12, w9
fffffff00969c55c: mov w9, #0x18a0
fffffff00969c560: csel x8, x9, x8, eq
fffffff00969c564: cmp x8, w8, sxtw
fffffff00969c568: add x9, x19, w8, sxtw
fffffff00969c56c: add x16, x19, x8
fffffff00969c570: movk x16, #0x2bad, lsl #48
fffffff00969c574: csel x9, x9, x16, eq
fffffff00969c578: str x9, [sp, #112]
fffffff00969c57c: and w8, w12, w10
fffffff00969c580: str w8, [sp, #108]
fffffff00969c584: mov w8, #0x2bc
fffffff00969c588: movk w8, #0xe000, lsl #16
fffffff00969c58c: stur w8, [x29, #-100]
fffffff00969c590: stp x13, x20, [x29, #-128]
fffffff00969c594: mov x26, x25
fffffff00969c598: ldr x25, [x25]
fffffff00969c59c: ldr w8, [x26, #24]
fffffff00969c5a0: ldr w9, [x21, #112]
fffffff00969c5a4: tst w9, w8
fffffff00969c5a8: b.eq 0xfffffff00969ca48
fffffff00969c5ac: ldr x8, [x26, #40]
fffffff00969c5b0: tbz w8, #1, 0xfffffff00969c5c0
fffffff00969c5b4: lsr x9, x8, #56
fffffff00969c5b8: cmp w20, w9
fffffff00969c5bc: b.ne 0xfffffff00969ca48
fffffff00969c5c0: ldur w9, [x29, #-104]
fffffff00969c5c4: cbz w9, 0xfffffff00969c5cc
fffffff00969c5c8: tbz w8, #0, 0xfffffff00969ca5c
fffffff00969c5cc: stur x25, [x29, #-96]
fffffff00969c5d0: mov x0, x19
fffffff00969c5d4: bl 0xfffffff009698fa4
fffffff00969c5d8: and w9, w0, #0x3fe
fffffff00969c5dc: ldr x8, [x19, #3088]
fffffff00969c5e0: cmp w9, #0x100
fffffff00969c5e4: b.ne 0xfffffff00969c61c
fffffff00969c5e8: ldr x9, [x19, #6144]
fffffff00969c5ec: str x9, [x8, #8]
fffffff00969c5f0: ldr x0, [x19, #6352]
fffffff00969c5f4: ldr x16, [x0]
fffffff00969c5f8: mov x17, x0
fffffff00969c5fc: movk x17, #0xcda1, lsl #48
fffffff00969c600: autda x16, x17
fffffff00969c604: ldr x8, [x16, #192]!
fffffff00969c608: mov x1, #0x0
fffffff00969c60c: movk x16, #0x1a4d, lsl #48
fffffff00969c610: blraa x8, x16
fffffff00969c614: ldur x25, [x29, #-128]
fffffff00969c618: b 0xfffffff00969c668
fffffff00969c61c: ldr x9, [x19, #6152]
fffffff00969c620: str x9, [x8, #8]
fffffff00969c624: ldr x27, [x19, #6352]
fffffff00969c628: ldr x0, [x19, #3152]
fffffff00969c62c: mov x1, x20
fffffff00969c630: ldur x25, [x29, #-128]
fffffff00969c634: mov x2, x25
fffffff00969c638: mov w3, #0x1
fffffff00969c63c: mov w4, #0x1
fffffff00969c640: bl 0xfffffff0096a3810
fffffff00969c644: mov w1, w0
fffffff00969c648: ldr x16, [x27]
fffffff00969c64c: mov x17, x27
fffffff00969c650: movk x17, #0xcda1, lsl #48
fffffff00969c654: autda x16, x17
fffffff00969c658: ldr x8, [x16, #192]!
fffffff00969c65c: mov x0, x27
fffffff00969c660: movk x16, #0x1a4d, lsl #48
fffffff00969c664: blraa x8, x16
fffffff00969c668: ldr x0, [x19, #6328]
fffffff00969c66c: ldr w1, [x21, #16]
fffffff00969c670: ldr x16, [x0]
fffffff00969c674: mov x17, x0
fffffff00969c678: movk x17, #0xcda1, lsl #48
fffffff00969c67c: autda x16, x17
fffffff00969c680: ldr x8, [x16, #192]!
fffffff00969c684: movk x16, #0x1a4d, lsl #48
fffffff00969c688: blraa x8, x16
fffffff00969c68c: ldr x0, [x19, #6384]
fffffff00969c690: ldr x1, [x21, #8]
fffffff00969c694: ldr x16, [x0]
fffffff00969c698: mov x17, x0
fffffff00969c69c: movk x17, #0xcda1, lsl #48
fffffff00969c6a0: autda x16, x17
fffffff00969c6a4: ldr x8, [x16, #192]!
fffffff00969c6a8: movk x16, #0x1a4d, lsl #48
fffffff00969c6ac: blraa x8, x16
fffffff00969c6b0: ldr x0, [x19, #6376]
fffffff00969c6b4: ldr x16, [x0]
fffffff00969c6b8: mov x17, x0
fffffff00969c6bc: movk x17, #0xcda1, lsl #48
fffffff00969c6c0: autda x16, x17
fffffff00969c6c4: ldr x8, [x16, #192]!
fffffff00969c6c8: ldur x1, [x29, #-144]
fffffff00969c6cc: movk x16, #0x1a4d, lsl #48
fffffff00969c6d0: blraa x8, x16
fffffff00969c6d4: ldr x27, [x19, #6344]
fffffff00969c6d8: ldr x0, [x19, #3152]
fffffff00969c6dc: mov x1, x20
fffffff00969c6e0: mov x2, x25
fffffff00969c6e4: mov w3, #0x0
fffffff00969c6e8: mov w4, #0x1
fffffff00969c6ec: bl 0xfffffff0096a3810
fffffff00969c6f0: mov w1, w0
fffffff00969c6f4: ldr x16, [x27]
fffffff00969c6f8: mov x17, x27
fffffff00969c6fc: movk x17, #0xcda1, lsl #48
fffffff00969c700: autda x16, x17
fffffff00969c704: ldr x8, [x16, #192]!
fffffff00969c708: mov x0, x27
fffffff00969c70c: movk x16, #0x1a4d, lsl #48
fffffff00969c710: blraa x8, x16
fffffff00969c714: ldr x27, [x19, #6360]
fffffff00969c718: ldr x0, [x19, #3152]
fffffff00969c71c: mov x1, x20
fffffff00969c720: mov x2, x25
fffffff00969c724: mov w3, #0x2
fffffff00969c728: mov w4, #0x1
fffffff00969c72c: bl 0xfffffff0096a3810
fffffff00969c730: mov w1, w0
fffffff00969c734: ldr x16, [x27]
fffffff00969c738: mov x17, x27
fffffff00969c73c: movk x17, #0xcda1, lsl #48
fffffff00969c740: autda x16, x17
fffffff00969c744: ldr x8, [x16, #192]!
fffffff00969c748: mov x0, x27
fffffff00969c74c: movk x16, #0x1a4d, lsl #48
fffffff00969c750: blraa x8, x16
fffffff00969c754: ldr x27, [x19, #6368]
fffffff00969c758: ldr x0, [x19, #3152]
fffffff00969c75c: mov x1, x20
fffffff00969c760: mov x2, x25
fffffff00969c764: mov w3, #0x3
fffffff00969c768: mov w4, #0x1
fffffff00969c76c: bl 0xfffffff0096a3810
fffffff00969c770: mov w1, w0
fffffff00969c774: ldr x16, [x27]
fffffff00969c778: mov x17, x27
fffffff00969c77c: movk x17, #0xcda1, lsl #48
fffffff00969c780: autda x16, x17
fffffff00969c784: ldr x8, [x16, #192]!
fffffff00969c788: mov x0, x27
fffffff00969c78c: movk x16, #0x1a4d, lsl #48
fffffff00969c790: blraa x8, x16
fffffff00969c794: ldr x0, [x19, #6336]
fffffff00969c798: ldr x16, [x0]
fffffff00969c79c: mov x17, x0
fffffff00969c7a0: movk x17, #0xcda1, lsl #48
fffffff00969c7a4: autda x16, x17
fffffff00969c7a8: ldr x8, [x16, #192]!
fffffff00969c7ac: ldur x1, [x29, #-112]
fffffff00969c7b0: movk x16, #0x1a4d, lsl #48
fffffff00969c7b4: blraa x8, x16
fffffff00969c7b8: ldr x0, [x19, #6392]
fffffff00969c7bc: ldr w1, [x21, #24]
fffffff00969c7c0: ldr x16, [x0]
fffffff00969c7c4: mov x17, x0
fffffff00969c7c8: movk x17, #0xcda1, lsl #48
fffffff00969c7cc: autda x16, x17
fffffff00969c7d0: ldr x8, [x16, #192]!
fffffff00969c7d4: movk x16, #0x1a4d, lsl #48
fffffff00969c7d8: blraa x8, x16
fffffff00969c7dc: ldr x0, [x19, #6400]
fffffff00969c7e0: ldr w1, [x21, #28]
fffffff00969c7e4: ldr x16, [x0]
fffffff00969c7e8: mov x17, x0
fffffff00969c7ec: movk x17, #0xcda1, lsl #48
fffffff00969c7f0: autda x16, x17
fffffff00969c7f4: ldr x8, [x16, #192]!
fffffff00969c7f8: movk x16, #0x1a4d, lsl #48
fffffff00969c7fc: blraa x8, x16
fffffff00969c800: mov x0, x19
fffffff00969c804: bl 0xfffffff009698fa4
fffffff00969c808: mov x27, #0x0
fffffff00969c80c: cmp w0, #0x201
fffffff00969c810: mov w8, #0x2
fffffff00969c814: mov w9, #0x4
fffffff00969c818: csel x20, x8, x9, hi
fffffff00969c81c: ldr x0, [x24, x27, lsl #3]
fffffff00969c820: ldr w1, [x23, x27, lsl #2]
fffffff00969c824: ldr x16, [x0]
fffffff00969c828: mov x17, x0
fffffff00969c82c: movk x17, #0xcda1, lsl #48
fffffff00969c830: autda x16, x17
fffffff00969c834: ldr x8, [x16, #192]!
fffffff00969c838: movk x16, #0x1a4d, lsl #48
fffffff00969c83c: blraa x8, x16
fffffff00969c840: add x27, x27, #0x1
fffffff00969c844: subs x20, x20, #0x1
fffffff00969c848: b.ne 0xfffffff00969c81c
fffffff00969c84c: mov x0, x19
fffffff00969c850: bl 0xfffffff009698fa4
fffffff00969c854: mov w27, #0x8
fffffff00969c858: ldur x25, [x29, #-96]
fffffff00969c85c: ldr x0, [x22, x20, lsl #3]
fffffff00969c860: ldr w1, [x28, x20, lsl #2]
fffffff00969c864: ldr x16, [x0]
fffffff00969c868: mov x17, x0
fffffff00969c86c: movk x17, #0xcda1, lsl #48
fffffff00969c870: autda x16, x17
fffffff00969c874: ldr x8, [x16, #192]!
fffffff00969c878: movk x16, #0x1a4d, lsl #48
fffffff00969c87c: blraa x8, x16
fffffff00969c880: add x20, x20, #0x1
fffffff00969c884: subs x27, x27, #0x1
fffffff00969c888: b.ne 0xfffffff00969c85c
fffffff00969c88c: mov x9, #0x0
fffffff00969c890: ldr x10, [x19, #6328]
fffffff00969c894: ldr x8, [x19, #3088]
fffffff00969c898: str x10, [x8, #24]
fffffff00969c89c: ldr x10, [x19, #6336]
fffffff00969c8a0: str x10, [x8, #104]
fffffff00969c8a4: ldp x10, x11, [x29, #-160]
fffffff00969c8a8: ldr q0, [x11]
fffffff00969c8ac: str q0, [x8, #64]
fffffff00969c8b0: ldr q0, [x10]
fffffff00969c8b4: str q0, [x8, #80]
fffffff00969c8b8: ldur x10, [x29, #-136]
fffffff00969c8bc: ldr q0, [x10]
fffffff00969c8c0: stur q0, [x8, #40]
fffffff00969c8c4: ldr x10, [x19, #6392]
fffffff00969c8c8: str x10, [x8, #112]
fffffff00969c8cc: ldr x10, [x19, #6400]
fffffff00969c8d0: str x10, [x8, #120]
fffffff00969c8d4: add x10, x8, #0x90
fffffff00969c8d8: mov w11, #0x4
fffffff00969c8dc: ldr x12, [x24, x9, lsl #3]
fffffff00969c8e0: str x12, [x10, x9, lsl #3]
fffffff00969c8e4: add x9, x9, #0x1
fffffff00969c8e8: subs x11, x11, #0x1
fffffff00969c8ec: b.ne 0xfffffff00969c8dc
fffffff00969c8f0: mov x9, #0x0
fffffff00969c8f4: add x8, x8, #0xb0
fffffff00969c8f8: mov w10, #0x8
fffffff00969c8fc: ldur x20, [x29, #-120]
fffffff00969c900: mov w27, #0x2bc
fffffff00969c904: movk w27, #0xe000, lsl #16
fffffff00969c908: ldr x11, [x22, x9, lsl #3]
fffffff00969c90c: str x11, [x8, x9, lsl #3]
fffffff00969c910: add x9, x9, #0x1
fffffff00969c914: subs x10, x10, #0x1
fffffff00969c918: b.ne 0xfffffff00969c908
fffffff00969c91c: mov x0, x19
fffffff00969c920: bl 0xfffffff009698fa4
fffffff00969c924: cmp w0, #0x202
fffffff00969c928: b.cs 0xfffffff00969c994
fffffff00969c92c: ldr x8, [sp, #160]
fffffff00969c930: ldr w9, [sp, #168]
fffffff00969c934: cbnz w9, 0xfffffff00969c988
fffffff00969c938: ldur w8, [x29, #-164]
fffffff00969c93c: tbnz w8, #29, 0xfffffff00969c97c
fffffff00969c940: ldr x8, [sp, #128]
fffffff00969c944: ldr w9, [sp, #148]
fffffff00969c948: cmp w9, #0x2
fffffff00969c94c: b.eq 0xfffffff00969c988
fffffff00969c950: ldr x8, [sp, #120]
fffffff00969c954: ldr w9, [sp, #148]
fffffff00969c958: cmp w9, #0x3
fffffff00969c95c: b.eq 0xfffffff00969c988
fffffff00969c960: ldr x8, [sp, #112]
fffffff00969c964: ldr w9, [sp, #108]
fffffff00969c968: cbnz w9, 0xfffffff00969c988
fffffff00969c96c: ldrb w9, [x19, #2456]
fffffff00969c970: ldr x8, [sp, #96]
fffffff00969c974: tbz w9, #0, 0xfffffff00969c988
fffffff00969c978: b 0xfffffff00969cad8
fffffff00969c97c: ldrb w9, [x19, #2440]
fffffff00969c980: ldr x8, [sp, #136]
fffffff00969c984: tbz w9, #1, 0xfffffff00969cab4
fffffff00969c988: ldr x8, [x8]
fffffff00969c98c: ldr x9, [x19, #3088]
fffffff00969c990: str x8, [x9, #16]
fffffff00969c994: mov x0, x19
fffffff00969c998: bl 0xfffffff009698fa4
fffffff00969c99c: ldr x1, [x19, #3088]
fffffff00969c9a0: cmp w0, #0x201
fffffff00969c9a4: b.hi 0xfffffff00969c9b4
fffffff00969c9a8: ldr x8, [sp, #152]
fffffff00969c9ac: ldr x8, [x8]
fffffff00969c9b0: str x8, [x1, #32]
fffffff00969c9b4: ldr x8, [x21, #104]
fffffff00969c9b8: str x8, [x1, #96]
fffffff00969c9bc: ldrb w8, [x21, #116]
fffffff00969c9c0: tst w8, #0x1
fffffff00969c9c4: mov w8, #0x17f8
fffffff00969c9c8: mov w9, #0x17f0
fffffff00969c9cc: csel x8, x9, x8, ne
fffffff00969c9d0: ldr x8, [x19, x8]
fffffff00969c9d4: str x8, [x1]
fffffff00969c9d8: ldr x8, [x26, #16]
fffffff00969c9dc: ldr x0, [x26, #32]
fffffff00969c9e0: mov x17, #0xe4fe
fffffff00969c9e4: blraa x8, x17
fffffff00969c9e8: ldur w8, [x29, #-100]
fffffff00969c9ec: cmp w8, w27
fffffff00969c9f0: b.ne 0xfffffff00969ca48
fffffff00969c9f4: cbnz w0, 0xfffffff00969ca48
fffffff00969c9f8: mov x0, x19
fffffff00969c9fc: bl 0xfffffff009698fa4
fffffff00969ca00: cmp w0, #0x202
fffffff00969ca04: b.cc 0xfffffff00969ca20
fffffff00969ca08: ldr x8, [x19, #3088]
fffffff00969ca0c: ldr x8, [x8, #16]
fffffff00969ca10: ldr x9, [x19, #6288]
fffffff00969ca14: cmp x8, x9
fffffff00969ca18: csel w8, w27, wzr, eq
fffffff00969ca1c: b 0xfffffff00969ca44
fffffff00969ca20: ldur w9, [x29, #-164]
fffffff00969ca24: tst w9, #0x80000
fffffff00969ca28: cset w8, eq
fffffff00969ca2c: tst w9, #0x4000
fffffff00969ca30: cset w9, eq
fffffff00969ca34: ldrb w10, [x19, #3280]
fffffff00969ca38: orr w8, w10, w8
fffffff00969ca3c: tst w8, w9
fffffff00969ca40: csel w8, wzr, w27, ne
fffffff00969ca44: stur w8, [x29, #-100]
fffffff00969ca48: cbnz x25, 0xfffffff00969c594
fffffff00969ca4c: b 0xfffffff00969ca64
fffffff00969ca50: mov w8, #0x2bc
fffffff00969ca54: movk w8, #0xe000, lsl #16
fffffff00969ca58: b 0xfffffff00969ca60
fffffff00969ca5c: add w8, w27, #0x23
fffffff00969ca60: stur w8, [x29, #-100]
fffffff00969ca64: add x0, x19, #0xc20
fffffff00969ca68: bl 0xfffffff0096a35b0
fffffff00969ca6c: ldur w27, [x29, #-100]
fffffff00969ca70: cmp w0, #0x0
fffffff00969ca74: b.le 0xfffffff00969caa8
fffffff00969ca78: mov x0, x27
fffffff00969ca7c: ldp x29, x30, [sp, #336]
fffffff00969ca80: ldp x20, x19, [sp, #320]
fffffff00969ca84: ldp x22, x21, [sp, #304]
fffffff00969ca88: ldp x24, x23, [sp, #288]
fffffff00969ca8c: ldp x26, x25, [sp, #272]
fffffff00969ca90: ldp x28, x27, [sp, #256]
fffffff00969ca94: add sp, sp, #0x160
fffffff00969ca98: retab
fffffff00969ca9c: ldr x8, [x19, #3120]
fffffff00969caa0: mov w9, #0x97b
fffffff00969caa4: b 0xfffffff00969cabc
fffffff00969caa8: ldr x8, [x19, #3120]
fffffff00969caac: mov w9, #0xa25
fffffff00969cab0: b 0xfffffff00969cabc
fffffff00969cab4: ldr x8, [x19, #3120]
fffffff00969cab8: mov w9, #0x9d8
fffffff00969cabc: adrp x10, 0xfffffff0077b2000
fffffff00969cac0: add x10, x10, #0xfbc
fffffff00969cac4: stp x10, x9, [sp, #8]
fffffff00969cac8: str x8, [sp]
fffffff00969cacc: adrp x0, 0xfffffff0077b2000
fffffff00969cad0: add x0, x0, #0xfa1
fffffff00969cad4: bl 0xfffffff0096a3770
fffffff00969cad8: mov x22, x20
fffffff00969cadc: ldr x20, [x19, #3120]
fffffff00969cae0: ldr x0, [x21, #104]
fffffff00969cae4: ldr x16, [x0]
fffffff00969cae8: mov x17, x0
fffffff00969caec: movk x17, #0xcda1, lsl #48
fffffff00969caf0: autda x16, x17
fffffff00969caf4: ldr x8, [x16, #168]!
fffffff00969caf8: movk x16, #0x2987, lsl #48
fffffff00969cafc: blraa x8, x16
fffffff00969cb00: ldr x8, [x21, #8]
fffffff00969cb04: ldr w9, [x21, #16]
fffffff00969cb08: mov w10, #0x9fa
fffffff00969cb0c: adrp x11, 0xfffffff0077b3000
fffffff00969cb10: add x11, x11, #0x61
fffffff00969cb14: stp x11, x10, [sp, #72]
fffffff00969cb18: adrp x10, 0xfffffff0077b3000
fffffff00969cb1c: add x10, x10, #0x11b
fffffff00969cb20: stp x8, x10, [sp, #56]
fffffff00969cb24: stp x22, x9, [sp, #40]
fffffff00969cb28: adrp x8, 0xfffffff0077b3000
fffffff00969cb2c: add x8, x8, #0xa5c
fffffff00969cb30: stp x8, x10, [sp, #24]
fffffff00969cb34: stp x19, x0, [sp, #8]
fffffff00969cb38: adrp x0, 0xfffffff0077b3000
fffffff00969cb3c: add x0, x0, #0x913
fffffff00969cb40: str x20, [sp]
fffffff00969cb44: bl 0xfffffff0096a3770
fffffff00969cb48: bti c
fffffff00969cb4c: pacibsp
fffffff00969cb50: stp x29, x30, [sp, #-16]!
fffffff00969cb54: mov x29, sp
fffffff00969cb58: bl 0xfffffff009698fa4
fffffff00969cb5c: and w8, w0, #0x3fe
fffffff00969cb60: cmp w8, #0x100
fffffff00969cb64: cset w0, eq
fffffff00969cb68: ldp x29, x30, [sp], #16
fffffff00969cb6c: retab
fffffff00969cb70: bti c
fffffff00969cb74: pacibsp
fffffff00969cb78: stp x24, x23, [sp, #-64]!
fffffff00969cb7c: stp x22, x21, [sp, #16]
fffffff00969cb80: stp x20, x19, [sp, #32]
fffffff00969cb84: stp x29, x30, [sp, #48]
fffffff00969cb88: add x29, sp, #0x30
fffffff00969cb8c: mov x19, x2
fffffff00969cb90: mov x21, x1
fffffff00969cb94: ldr x8, [x0, #3152]
fffffff00969cb98: add x8, x8, #0x20
fffffff00969cb9c: ubfiz x9, x21, #7, #32
fffffff00969cba0: sub x9, x9, w1, uxtw #4
fffffff00969cba4: cmp x9, w9, sxtw
fffffff00969cba8: add x10, x8, w9, sxtw
fffffff00969cbac: add x16, x8, x9
fffffff00969cbb0: movk x16, #0x2bad, lsl #48
fffffff00969cbb4: csel x10, x10, x16, eq
fffffff00969cbb8: ldr x8, [x10]
fffffff00969cbbc: ldr w20, [x8, #256]
fffffff00969cbc0: tbnz w20, #31, 0xfffffff00969cbe4
fffffff00969cbc4: movi v0.2d, #0x0
fffffff00969cbc8: str xzr, [x19, #112]
fffffff00969cbcc: stp q0, q0, [x19, #80]
fffffff00969cbd0: stp q0, q0, [x19, #48]
fffffff00969cbd4: stp q0, q0, [x19, #16]
fffffff00969cbd8: str q0, [x19]
fffffff00969cbdc: str w20, [x19, #16]
fffffff00969cbe0: b 0xfffffff00969cd94
fffffff00969cbe4: mov x22, x0
fffffff00969cbe8: mov w23, w21
fffffff00969cbec: str w20, [x19, #16]
fffffff00969cbf0: mov w9, #0xdff00000
fffffff00969cbf4: and w9, w20, w9
fffffff00969cbf8: str w9, [x19, #112]
fffffff00969cbfc: ldr w9, [x8, #372]
fffffff00969cc00: ldr w10, [x8, #368]
fffffff00969cc04: orr x9, x10, x9, lsl #32
fffffff00969cc08: str x9, [x19, #8]
fffffff00969cc0c: ldr w9, [x8, #352]
fffffff00969cc10: str w9, [x19, #24]
fffffff00969cc14: ldr w9, [x8, #356]
fffffff00969cc18: str w9, [x19, #28]
fffffff00969cc1c: tst w20, #0x40000000
fffffff00969cc20: cset w9, eq
fffffff00969cc24: strb w9, [x19, #116]
fffffff00969cc28: lsl x24, x23, #7
fffffff00969cc2c: tbz w20, #30, 0xfffffff00969cc6c
fffffff00969cc30: mov x0, x22
fffffff00969cc34: bl 0xfffffff009698fa4
fffffff00969cc38: ldr x8, [x22, #3152]
fffffff00969cc3c: add x8, x8, #0x20
fffffff00969cc40: sub x9, x24, x23, lsl #4
fffffff00969cc44: cmp x9, w9, sxtw
fffffff00969cc48: add x10, x8, w9, sxtw
fffffff00969cc4c: add x16, x8, x9
fffffff00969cc50: movk x16, #0x2bad, lsl #48
fffffff00969cc54: csel x10, x10, x16, eq
fffffff00969cc58: ldr x8, [x10]
fffffff00969cc5c: cmp w0, #0x101
fffffff00969cc60: b.cc 0xfffffff00969cc6c
fffffff00969cc64: ldr w10, [x8, #376]
fffffff00969cc68: b 0xfffffff00969cc70
fffffff00969cc6c: mov w10, #0x0
fffffff00969cc70: mov x9, #0x0
fffffff00969cc74: str w10, [x19, #80]
fffffff00969cc78: str w21, [x19, #20]
fffffff00969cc7c: add x10, x19, #0x20
fffffff00969cc80: mov w11, #0x4
fffffff00969cc84: lsl x12, x9, #2
fffffff00969cc88: orr x12, x12, #0x180
fffffff00969cc8c: ldr w12, [x8, x12]
fffffff00969cc90: str w12, [x10, x9, lsl #2]
fffffff00969cc94: add x9, x9, #0x1
fffffff00969cc98: subs x11, x11, #0x1
fffffff00969cc9c: b.ne 0xfffffff00969cc84
fffffff00969cca0: mov x9, #0x0
fffffff00969cca4: add x10, x19, #0x30
fffffff00969cca8: mov w11, #0x8
fffffff00969ccac: mov w12, #0x1a0
fffffff00969ccb0: orr x13, x12, x9, lsl #2
fffffff00969ccb4: ldr w13, [x8, x13]
fffffff00969ccb8: str w13, [x10, x9, lsl #2]
fffffff00969ccbc: add x9, x9, #0x1
fffffff00969ccc0: subs x11, x11, #0x1
fffffff00969ccc4: b.ne 0xfffffff00969ccb0
fffffff00969ccc8: tbnz w20, #30, 0xfffffff00969cd00
fffffff00969cccc: mov w8, #0x1
fffffff00969ccd0: strb w8, [x19, #116]
fffffff00969ccd4: str wzr, [x19, #80]
fffffff00969ccd8: mov w8, #0x14e0
fffffff00969ccdc: add x8, x22, x8
fffffff00969cce0: sub x9, x24, x23, lsl #4
fffffff00969cce4: cmp x9, w9, sxtw
fffffff00969cce8: add x10, x8, w9, sxtw
fffffff00969ccec: add x16, x8, x9
fffffff00969ccf0: movk x16, #0x2bad, lsl #48
fffffff00969ccf4: csel x10, x10, x16, eq
fffffff00969ccf8: ldr x8, [x10]
fffffff00969ccfc: b 0xfffffff00969cd90
fffffff00969cd00: strb wzr, [x19, #116]
fffffff00969cd04: mov x0, x22
fffffff00969cd08: bl 0xfffffff009698fa4
fffffff00969cd0c: mov w8, #0x0
fffffff00969cd10: cmp w0, #0x101
fffffff00969cd14: b.cc 0xfffffff00969cd40
fffffff00969cd18: ldr x8, [x22, #3152]
fffffff00969cd1c: add x8, x8, #0x20
fffffff00969cd20: sub x9, x24, x23, lsl #4
fffffff00969cd24: cmp x9, w9, sxtw
fffffff00969cd28: add x10, x8, w9, sxtw
fffffff00969cd2c: add x16, x8, x9
fffffff00969cd30: movk x16, #0x2bad, lsl #48
fffffff00969cd34: csel x10, x10, x16, eq
fffffff00969cd38: ldr x8, [x10]
fffffff00969cd3c: ldr w8, [x8, #376]
fffffff00969cd40: str w8, [x19, #80]
fffffff00969cd44: str xzr, [x19, #104]
fffffff00969cd48: ldr w8, [x22, #5796]
fffffff00969cd4c: cbz w8, 0xfffffff00969cd94
fffffff00969cd50: mov x9, #0x0
fffffff00969cd54: mov w10, #0x16a8
fffffff00969cd58: add x10, x22, x10
fffffff00969cd5c: add x11, x10, x9, lsl #5
fffffff00969cd60: eor x16, x10, x11
fffffff00969cd64: tst x16, #0xffc0000000000000
fffffff00969cd68: b.eq 0xfffffff00969cd70
fffffff00969cd6c: movk x11, #0xc8a2, lsl #48
fffffff00969cd70: ldr w12, [x11, #24]
fffffff00969cd74: cmp w12, w21
fffffff00969cd78: b.eq 0xfffffff00969cd8c
fffffff00969cd7c: add x9, x9, #0x1
fffffff00969cd80: subs x8, x8, #0x1
fffffff00969cd84: b.eq 0xfffffff00969cd94
fffffff00969cd88: b 0xfffffff00969cd5c
fffffff00969cd8c: ldr x8, [x11]
fffffff00969cd90: str x8, [x19, #104]
fffffff00969cd94: mov x0, x20
fffffff00969cd98: ldp x29, x30, [sp, #48]
fffffff00969cd9c: ldp x20, x19, [sp, #32]
fffffff00969cda0: ldp x22, x21, [sp, #16]
fffffff00969cda4: ldp x24, x23, [sp], #64
fffffff00969cda8: retab
fffffff00969cdac: bti c
fffffff00969cdb0: pacibsp
fffffff00969cdb4: stp x26, x25, [sp, #-80]!
fffffff00969cdb8: stp x24, x23, [sp, #16]
fffffff00969cdbc: stp x22, x21, [sp, #32]
fffffff00969cdc0: stp x20, x19, [sp, #48]
fffffff00969cdc4: stp x29, x30, [sp, #64]
fffffff00969cdc8: add x29, sp, #0x40
fffffff00969cdcc: mov x19, x3
fffffff00969cdd0: mov x23, x2
fffffff00969cdd4: mov x20, x1
fffffff00969cdd8: mov x22, x0
fffffff00969cddc: bl 0xfffffff009698fa4
fffffff00969cde0: cmp w0, #0x202
fffffff00969cde4: b.cc 0xfffffff00969ce20
fffffff00969cde8: ldr x8, [x22, #3152]
fffffff00969cdec: add x8, x8, #0x20
fffffff00969cdf0: mov w9, #0x70
fffffff00969cdf4: umull x9, w20, w9
fffffff00969cdf8: cmp x9, w9, sxtw
fffffff00969cdfc: add x10, x8, w9, sxtw
fffffff00969ce00: add x16, x8, x9
fffffff00969ce04: movk x16, #0x2bad, lsl #48
fffffff00969ce08: csel x10, x10, x16, eq
fffffff00969ce0c: lsl w8, w23, #6
fffffff00969ce10: add w8, w8, #0x8, lsl #12
fffffff00969ce14: ldr x9, [x10]
fffffff00969ce18: ldr w21, [x9, w8, uxtw]
fffffff00969ce1c: b 0xfffffff00969ce24
fffffff00969ce20: mov w21, #0x0
fffffff00969ce24: str w21, [x19, #16]
fffffff00969ce28: str wzr, [x19, #112]
fffffff00969ce2c: mov x0, x22
fffffff00969ce30: bl 0xfffffff009698fa4
fffffff00969ce34: cmp w0, #0x202
fffffff00969ce38: b.cc 0xfffffff00969ce8c
fffffff00969ce3c: ldr x8, [x22, #3152]
fffffff00969ce40: mov w9, #0x800c
fffffff00969ce44: add w9, w9, w23, lsl #6
fffffff00969ce48: add x8, x8, #0x20
fffffff00969ce4c: mov w10, #0x70
fffffff00969ce50: umull x10, w20, w10
fffffff00969ce54: cmp x10, w10, sxtw
fffffff00969ce58: add x11, x8, w10, sxtw
fffffff00969ce5c: add x16, x8, x10
fffffff00969ce60: movk x16, #0x2bad, lsl #48
fffffff00969ce64: csel x11, x11, x16, eq
fffffff00969ce68: ldr x8, [x11]
fffffff00969ce6c: cmp x9, w9, sxtw
fffffff00969ce70: add x10, x8, w9, sxtw
fffffff00969ce74: add x16, x8, x9
fffffff00969ce78: movk x16, #0x2bad, lsl #48
fffffff00969ce7c: csel x10, x10, x16, eq
fffffff00969ce80: ldr w8, [x10]
fffffff00969ce84: lsl x24, x8, #32
fffffff00969ce88: b 0xfffffff00969ce90
fffffff00969ce8c: mov x24, #0x0
fffffff00969ce90: mov x0, x22
fffffff00969ce94: bl 0xfffffff009698fa4
fffffff00969ce98: cmp w0, #0x202
fffffff00969ce9c: b.cc 0xfffffff00969ceec
fffffff00969cea0: ldr x8, [x22, #3152]
fffffff00969cea4: mov w9, #0x8008
fffffff00969cea8: add w9, w9, w23, lsl #6
fffffff00969ceac: add x8, x8, #0x20
fffffff00969ceb0: mov w10, #0x70
fffffff00969ceb4: umull x10, w20, w10
fffffff00969ceb8: cmp x10, w10, sxtw
fffffff00969cebc: add x11, x8, w10, sxtw
fffffff00969cec0: add x16, x8, x10
fffffff00969cec4: movk x16, #0x2bad, lsl #48
fffffff00969cec8: csel x11, x11, x16, eq
fffffff00969cecc: ldr x8, [x11]
fffffff00969ced0: cmp x9, w9, sxtw
fffffff00969ced4: add x10, x8, w9, sxtw
fffffff00969ced8: add x16, x8, x9
fffffff00969cedc: movk x16, #0x2bad, lsl #48
fffffff00969cee0: csel x10, x10, x16, eq
fffffff00969cee4: ldr w8, [x10]
fffffff00969cee8: b 0xfffffff00969cef0
fffffff00969ceec: mov x8, #0x0
fffffff00969cef0: orr x8, x8, x24
fffffff00969cef4: str x8, [x19, #8]
fffffff00969cef8: mov x0, x22
fffffff00969cefc: bl 0xfffffff009698fa4
fffffff00969cf00: cmp w0, #0x202
fffffff00969cf04: b.cc 0xfffffff00969cf54
fffffff00969cf08: ldr x8, [x22, #3152]
fffffff00969cf0c: mov w9, #0x8004
fffffff00969cf10: add w9, w9, w23, lsl #6
fffffff00969cf14: add x8, x8, #0x20
fffffff00969cf18: mov w10, #0x70
fffffff00969cf1c: umull x10, w20, w10
fffffff00969cf20: cmp x10, w10, sxtw
fffffff00969cf24: add x11, x8, w10, sxtw
fffffff00969cf28: add x16, x8, x10
fffffff00969cf2c: movk x16, #0x2bad, lsl #48
fffffff00969cf30: csel x11, x11, x16, eq
fffffff00969cf34: ldr x8, [x11]
fffffff00969cf38: cmp x9, w9, sxtw
fffffff00969cf3c: add x10, x8, w9, sxtw
fffffff00969cf40: add x16, x8, x9
fffffff00969cf44: movk x16, #0x2bad, lsl #48
fffffff00969cf48: csel x10, x10, x16, eq
fffffff00969cf4c: ldr w8, [x10]
fffffff00969cf50: b 0xfffffff00969cf58
fffffff00969cf54: mov w8, #0x0
fffffff00969cf58: stp w8, w8, [x19, #24]
fffffff00969cf5c: ands w25, w21, #0x600
fffffff00969cf60: cset w8, eq
fffffff00969cf64: strb w8, [x19, #116]
fffffff00969cf68: cbz w25, 0xfffffff00969cfc8
fffffff00969cf6c: mov x0, x22
fffffff00969cf70: bl 0xfffffff009698fa4
fffffff00969cf74: cmp w0, #0x202
fffffff00969cf78: b.cc 0xfffffff00969cfc8
fffffff00969cf7c: ldr x8, [x22, #3152]
fffffff00969cf80: mov w9, #0x8010
fffffff00969cf84: add w9, w9, w23, lsl #6
fffffff00969cf88: add x8, x8, #0x20
fffffff00969cf8c: mov w10, #0x70
fffffff00969cf90: umull x10, w20, w10
fffffff00969cf94: cmp x10, w10, sxtw
fffffff00969cf98: add x11, x8, w10, sxtw
fffffff00969cf9c: add x16, x8, x10
fffffff00969cfa0: movk x16, #0x2bad, lsl #48
fffffff00969cfa4: csel x11, x11, x16, eq
fffffff00969cfa8: ldr x8, [x11]
fffffff00969cfac: cmp x9, w9, sxtw
fffffff00969cfb0: add x10, x8, w9, sxtw
fffffff00969cfb4: add x16, x8, x9
fffffff00969cfb8: movk x16, #0x2bad, lsl #48
fffffff00969cfbc: csel x10, x10, x16, eq
fffffff00969cfc0: ldr w8, [x10]
fffffff00969cfc4: b 0xfffffff00969cfcc
fffffff00969cfc8: mov w8, #0x0
fffffff00969cfcc: str w8, [x19, #80]
fffffff00969cfd0: str w20, [x19, #20]
fffffff00969cfd4: mov x0, x22
fffffff00969cfd8: mov x1, x20
fffffff00969cfdc: mov x2, x23
fffffff00969cfe0: mov w3, #0x0
fffffff00969cfe4: bl 0xfffffff00969d13c
fffffff00969cfe8: str w0, [x19, #32]
fffffff00969cfec: mov x0, x22
fffffff00969cff0: mov x1, x20
fffffff00969cff4: mov x2, x23
fffffff00969cff8: mov w3, #0x1
fffffff00969cffc: bl 0xfffffff00969d13c
fffffff00969d000: mov x24, #0x0
fffffff00969d004: str w0, [x19, #36]
fffffff00969d008: add x26, x19, #0x30
fffffff00969d00c: mov x0, x22
fffffff00969d010: mov x1, x20
fffffff00969d014: mov x2, x23
fffffff00969d018: mov x3, x24
fffffff00969d01c: bl 0xfffffff00969d214
fffffff00969d020: str w0, [x26, x24, lsl #2]
fffffff00969d024: add x24, x24, #0x1
fffffff00969d028: cmp x24, #0x8
fffffff00969d02c: b.ne 0xfffffff00969d00c
fffffff00969d030: cbz w25, 0xfffffff00969d0e0
fffffff00969d034: strb wzr, [x19, #116]
fffffff00969d038: mov x0, x22
fffffff00969d03c: bl 0xfffffff009698fa4
fffffff00969d040: mov w8, #0x0
fffffff00969d044: cmp w0, #0x202
fffffff00969d048: b.cc 0xfffffff00969d094
fffffff00969d04c: ldr x8, [x22, #3152]
fffffff00969d050: mov w9, #0x8010
fffffff00969d054: add w9, w9, w23, lsl #6
fffffff00969d058: add x8, x8, #0x20
fffffff00969d05c: mov w10, #0x70
fffffff00969d060: umull x10, w20, w10
fffffff00969d064: cmp x10, w10, sxtw
fffffff00969d068: add x11, x8, w10, sxtw
fffffff00969d06c: add x16, x8, x10
fffffff00969d070: movk x16, #0x2bad, lsl #48
fffffff00969d074: csel x11, x11, x16, eq
fffffff00969d078: ldr x8, [x11]
fffffff00969d07c: cmp x9, w9, sxtw
fffffff00969d080: add x10, x8, w9, sxtw
fffffff00969d084: add x16, x8, x9
fffffff00969d088: movk x16, #0x2bad, lsl #48
fffffff00969d08c: csel x10, x10, x16, eq
fffffff00969d090: ldr w8, [x10]
fffffff00969d094: str w8, [x19, #80]
fffffff00969d098: str xzr, [x19, #104]
fffffff00969d09c: ldr w8, [x22, #5796]
fffffff00969d0a0: cbz w8, 0xfffffff00969d120
fffffff00969d0a4: mov x9, #0x0
fffffff00969d0a8: mov w10, #0x16a8
fffffff00969d0ac: add x10, x22, x10
fffffff00969d0b0: add x11, x10, x9, lsl #5
fffffff00969d0b4: eor x16, x10, x11
fffffff00969d0b8: tst x16, #0xffc0000000000000
fffffff00969d0bc: b.eq 0xfffffff00969d0c4
fffffff00969d0c0: movk x11, #0xc8a2, lsl #48
fffffff00969d0c4: ldr w12, [x11, #24]
fffffff00969d0c8: cmp w12, w20
fffffff00969d0cc: b.eq 0xfffffff00969d118
fffffff00969d0d0: add x9, x9, #0x1
fffffff00969d0d4: subs x8, x8, #0x1
fffffff00969d0d8: b.eq 0xfffffff00969d120
fffffff00969d0dc: b 0xfffffff00969d0b0
fffffff00969d0e0: mov w8, #0x1
fffffff00969d0e4: strb w8, [x19, #116]
fffffff00969d0e8: str wzr, [x19, #80]
fffffff00969d0ec: mov w8, #0x14e0
fffffff00969d0f0: add x8, x22, x8
fffffff00969d0f4: mov w9, #0x70
fffffff00969d0f8: umull x9, w20, w9
fffffff00969d0fc: cmp x9, w9, sxtw
fffffff00969d100: add x10, x8, w9, sxtw
fffffff00969d104: add x16, x8, x9
fffffff00969d108: movk x16, #0x2bad, lsl #48
fffffff00969d10c: csel x10, x10, x16, eq
fffffff00969d110: ldr x8, [x10]
fffffff00969d114: b 0xfffffff00969d11c
fffffff00969d118: ldr x8, [x11]
fffffff00969d11c: str x8, [x19, #104]
fffffff00969d120: mov x0, x21
fffffff00969d124: ldp x29, x30, [sp, #64]
fffffff00969d128: ldp x20, x19, [sp, #48]
fffffff00969d12c: ldp x22, x21, [sp, #32]
fffffff00969d130: ldp x24, x23, [sp, #16]
fffffff00969d134: ldp x26, x25, [sp], #80
fffffff00969d138: retab
fffffff00969d13c: bti c
fffffff00969d140: pacibsp
fffffff00969d144: sub sp, sp, #0x50
fffffff00969d148: stp x22, x21, [sp, #32]
fffffff00969d14c: stp x20, x19, [sp, #48]
fffffff00969d150: stp x29, x30, [sp, #64]
fffffff00969d154: add x29, sp, #0x40
fffffff00969d158: mov x19, x3
fffffff00969d15c: mov x20, x2
fffffff00969d160: mov x21, x1
fffffff00969d164: mov x22, x0
fffffff00969d168: bl 0xfffffff009698fa4
fffffff00969d16c: cmp w0, #0x201
fffffff00969d170: b.ls 0xfffffff00969d1e4
fffffff00969d174: ldr x8, [x22, #3152]
fffffff00969d178: ldr w9, [x8, #2748]
fffffff00969d17c: cmp w20, w9
fffffff00969d180: b.cs 0xfffffff00969d1f0
fffffff00969d184: add x8, x8, #0x20
fffffff00969d188: mov w9, #0x70
fffffff00969d18c: umull x9, w21, w9
fffffff00969d190: cmp x9, w9, sxtw
fffffff00969d194: add x10, x8, w9, sxtw
fffffff00969d198: add x16, x8, x9
fffffff00969d19c: movk x16, #0x2bad, lsl #48
fffffff00969d1a0: csel x10, x10, x16, eq
fffffff00969d1a4: mov w8, #0x8018
fffffff00969d1a8: add w8, w8, w20, lsl #6
fffffff00969d1ac: ldr x9, [x10]
fffffff00969d1b0: orr w8, w19, w8, lsr #2
fffffff00969d1b4: ubfiz x8, x8, #2, #32
fffffff00969d1b8: cmp x8, w8, sxtw
fffffff00969d1bc: add x10, x9, w8, sxtw
fffffff00969d1c0: add x16, x9, x8
fffffff00969d1c4: movk x16, #0x2bad, lsl #48
fffffff00969d1c8: csel x10, x10, x16, eq
fffffff00969d1cc: ldr w0, [x10]
fffffff00969d1d0: ldp x29, x30, [sp, #64]
fffffff00969d1d4: ldp x20, x19, [sp, #48]
fffffff00969d1d8: ldp x22, x21, [sp, #32]
fffffff00969d1dc: add sp, sp, #0x50
fffffff00969d1e0: retab
fffffff00969d1e4: ldr x8, [x22, #3120]
fffffff00969d1e8: mov w9, #0x359
fffffff00969d1ec: b 0xfffffff00969d1f8
fffffff00969d1f0: ldr x8, [x22, #3120]
fffffff00969d1f4: mov w9, #0x35a
fffffff00969d1f8: adrp x10, 0xfffffff0077b5000
fffffff00969d1fc: add x10, x10, #0x59f
fffffff00969d200: stp x10, x9, [sp, #8]
fffffff00969d204: str x8, [sp]
fffffff00969d208: adrp x0, 0xfffffff0077b2000
fffffff00969d20c: add x0, x0, #0xfa1
fffffff00969d210: bl 0xfffffff0096a3770
fffffff00969d214: bti c
fffffff00969d218: pacibsp
fffffff00969d21c: sub sp, sp, #0x50
fffffff00969d220: stp x22, x21, [sp, #32]
fffffff00969d224: stp x20, x19, [sp, #48]
fffffff00969d228: stp x29, x30, [sp, #64]
fffffff00969d22c: add x29, sp, #0x40
fffffff00969d230: mov x19, x3
fffffff00969d234: mov x20, x2
fffffff00969d238: mov x21, x1
fffffff00969d23c: mov x22, x0
fffffff00969d240: bl 0xfffffff009698fa4
fffffff00969d244: cmp w0, #0x201
fffffff00969d248: b.ls 0xfffffff00969d2bc
fffffff00969d24c: ldr x8, [x22, #3152]
fffffff00969d250: ldr w9, [x8, #2748]
fffffff00969d254: cmp w20, w9
fffffff00969d258: b.cs 0xfffffff00969d2c8
fffffff00969d25c: add x8, x8, #0x20
fffffff00969d260: mov w9, #0x70
fffffff00969d264: umull x9, w21, w9
fffffff00969d268: cmp x9, w9, sxtw
fffffff00969d26c: add x10, x8, w9, sxtw
fffffff00969d270: add x16, x8, x9
fffffff00969d274: movk x16, #0x2bad, lsl #48
fffffff00969d278: csel x10, x10, x16, eq
fffffff00969d27c: mov w8, #0x8020
fffffff00969d280: add w8, w8, w20, lsl #6
fffffff00969d284: ldr x9, [x10]
fffffff00969d288: orr w8, w19, w8, lsr #2
fffffff00969d28c: ubfiz x8, x8, #2, #32
fffffff00969d290: cmp x8, w8, sxtw
fffffff00969d294: add x10, x9, w8, sxtw
fffffff00969d298: add x16, x9, x8
fffffff00969d29c: movk x16, #0x2bad, lsl #48
fffffff00969d2a0: csel x10, x10, x16, eq
fffffff00969d2a4: ldr w0, [x10]
fffffff00969d2a8: ldp x29, x30, [sp, #64]
fffffff00969d2ac: ldp x20, x19, [sp, #48]
fffffff00969d2b0: ldp x22, x21, [sp, #32]
fffffff00969d2b4: add sp, sp, #0x50
fffffff00969d2b8: retab
fffffff00969d2bc: ldr x8, [x22, #3120]
fffffff00969d2c0: mov w9, #0x360
fffffff00969d2c4: b 0xfffffff00969d2d0
fffffff00969d2c8: ldr x8, [x22, #3120]
fffffff00969d2cc: mov w9, #0x361
fffffff00969d2d0: adrp x10, 0xfffffff0077b5000
fffffff00969d2d4: add x10, x10, #0x59f
fffffff00969d2d8: stp x10, x9, [sp, #8]
fffffff00969d2dc: str x8, [sp]
fffffff00969d2e0: adrp x0, 0xfffffff0077b2000
fffffff00969d2e4: add x0, x0, #0xfa1
fffffff00969d2e8: bl 0xfffffff0096a3770
fffffff00969d2ec: bti c
fffffff00969d2f0: pacibsp
fffffff00969d2f4: sub sp, sp, #0x150
fffffff00969d2f8: stp x28, x27, [sp, #240]
fffffff00969d2fc: stp x26, x25, [sp, #256]
fffffff00969d300: stp x24, x23, [sp, #272]
fffffff00969d304: stp x22, x21, [sp, #288]
fffffff00969d308: stp x20, x19, [sp, #304]
fffffff00969d30c: stp x29, x30, [sp, #320]
fffffff00969d310: add x29, sp, #0x140
fffffff00969d314: mov x22, x2
fffffff00969d318: mov x20, x1
fffffff00969d31c: mov x19, x0
fffffff00969d320: adrp x8, 0xfffffff008099000
fffffff00969d324: ldr x8, [x8, #1560]
fffffff00969d328: ldr x8, [x8]
fffffff00969d32c: stur x8, [x29, #-96]
fffffff00969d330: movi v0.2d, #0x0
fffffff00969d334: stp q0, q0, [x29, #-128]
fffffff00969d338: stp q0, q0, [sp, #160]
fffffff00969d33c: bl 0xfffffff009698fa4
fffffff00969d340: cmp w0, #0x1ff
fffffff00969d344: b.ls 0xfffffff00969d734
fffffff00969d348: ldr w8, [x19, #5336]
fffffff00969d34c: cmp w20, w8
fffffff00969d350: b.cs 0xfffffff00969d740
fffffff00969d354: cbz x22, 0xfffffff00969d74c
fffffff00969d358: ubfiz x8, x20, #2, #32
fffffff00969d35c: cmp x8, w8, sxtw
fffffff00969d360: add x9, x22, w8, sxtw
fffffff00969d364: add x16, x22, x8
fffffff00969d368: movk x16, #0x2bad, lsl #48
fffffff00969d36c: csel x9, x9, x16, eq
fffffff00969d370: ldr w9, [x9]
fffffff00969d374: mov w8, #0x80080000
fffffff00969d378: bics wzr, w8, w9
fffffff00969d37c: b.ne 0xfffffff00969d758
fffffff00969d380: ldr w8, [x19, #2460]
fffffff00969d384: add w10, w8, #0x1f
fffffff00969d388: cmp w10, #0x20
fffffff00969d38c: b.cc 0xfffffff00969d3f4
fffffff00969d390: mov w21, #0x0
fffffff00969d394: mov w23, w20
fffffff00969d398: sub x24, x29, #0x80
fffffff00969d39c: mov x0, x19
fffffff00969d3a0: mov x1, x20
fffffff00969d3a4: mov x2, x21
fffffff00969d3a8: bl 0xfffffff00969c2ac
fffffff00969d3ac: mov w8, w0
fffffff00969d3b0: lsr w9, w21, #1
fffffff00969d3b4: tbz w21, #0, 0xfffffff00969d3c0
fffffff00969d3b8: ldr x10, [x24, w9, uxtw #3]
fffffff00969d3bc: orr x8, x10, x8, lsl #32
fffffff00969d3c0: str x8, [x24, w9, uxtw #3]
fffffff00969d3c4: add w21, w21, #0x1
fffffff00969d3c8: ldr w8, [x19, #2460]
fffffff00969d3cc: add w9, w8, #0x1f
fffffff00969d3d0: cmp w21, w9, lsr #5
fffffff00969d3d4: b.cc 0xfffffff00969d39c
fffffff00969d3d8: lsl x9, x23, #2
fffffff00969d3dc: cmp x9, w9, sxtw
fffffff00969d3e0: add x10, x22, w9, sxtw
fffffff00969d3e4: add x16, x22, x9
fffffff00969d3e8: movk x16, #0x2bad, lsl #48
fffffff00969d3ec: csel x10, x10, x16, eq
fffffff00969d3f0: ldr w9, [x10]
fffffff00969d3f4: mov w23, #0x7fff
fffffff00969d3f8: movk w23, #0x6004, lsl #16
fffffff00969d3fc: ubfx w21, w9, #20, #8
fffffff00969d400: tst w9, w23
fffffff00969d404: b.eq 0xfffffff00969d420
fffffff00969d408: lsr x9, x21, #3
fffffff00969d40c: and x9, x9, #0x18
fffffff00969d410: sub x10, x29, #0x80
fffffff00969d414: ldr x9, [x10, x9]
fffffff00969d418: lsr x9, x9, x21
fffffff00969d41c: tbnz w9, #0, 0xfffffff00969d6fc
fffffff00969d420: mov x9, #0x0
fffffff00969d424: mov x10, #0x0
fffffff00969d428: sub x11, x29, #0x80
fffffff00969d42c: ldr x12, [x11, x10, lsl #3]
fffffff00969d430: cbnz x12, 0xfffffff00969d47c
fffffff00969d434: add x10, x10, #0x1
fffffff00969d438: sub x9, x9, #0x40
fffffff00969d43c: cmn x9, #0x100
fffffff00969d440: b.ne 0xfffffff00969d42c
fffffff00969d444: mov w25, #0xffffffff
fffffff00969d448: ldr x8, [x19, #3120]
fffffff00969d44c: mov w9, #0xade
fffffff00969d450: str x9, [sp, #48]
fffffff00969d454: adrp x9, 0xfffffff0077b3000
fffffff00969d458: add x9, x9, #0x61
fffffff00969d45c: stp x25, x9, [sp, #32]
fffffff00969d460: adrp x9, 0xfffffff0077b3000
fffffff00969d464: add x9, x9, #0xf09
fffffff00969d468: stp x20, x9, [sp, #16]
fffffff00969d46c: adrp x0, 0xfffffff0077b3000
fffffff00969d470: add x0, x0, #0xec9
fffffff00969d474: stp x8, x19, [sp]
fffffff00969d478: bl 0xfffffff0096a3770
fffffff00969d47c: neg w10, w9
fffffff00969d480: rbit x11, x12
fffffff00969d484: clz x11, x11
fffffff00969d488: sub x25, x11, x9
fffffff00969d48c: tbnz w10, #31, 0xfffffff00969d448
fffffff00969d490: cmp w25, w8
fffffff00969d494: b.cs 0xfffffff00969d780
fffffff00969d498: bl 0xfffffff0096a3760
fffffff00969d49c: ldr x8, [x19, #3120]
fffffff00969d4a0: adrp x24, 0xfffffff0077b3000
fffffff00969d4a4: add x24, x24, #0x11b
fffffff00969d4a8: adrp x27, 0xfffffff0077b3000
fffffff00969d4ac: add x27, x27, #0xf5b
fffffff00969d4b0: adrp x26, 0xfffffff0077b2000
fffffff00969d4b4: add x26, x26, #0xc50
fffffff00969d4b8: cbz w0, 0xfffffff00969d4e0
fffffff00969d4bc: stp x24, x25, [sp, #48]
fffffff00969d4c0: mov x9, x20
fffffff00969d4c4: stp x19, x9, [sp, #32]
fffffff00969d4c8: stp x27, x8, [sp, #16]
fffffff00969d4cc: adrp x0, 0xfffffff0077b3000
fffffff00969d4d0: add x0, x0, #0xf16
fffffff00969d4d4: stp x8, x26, [sp]
fffffff00969d4d8: bl 0xfffffff0096a3570
fffffff00969d4dc: b 0xfffffff00969d500
fffffff00969d4e0: stp x24, x25, [sp, #48]
fffffff00969d4e4: mov x9, x20
fffffff00969d4e8: stp x19, x9, [sp, #32]
fffffff00969d4ec: stp x27, x8, [sp, #16]
fffffff00969d4f0: adrp x0, 0xfffffff0077b3000
fffffff00969d4f4: add x0, x0, #0xf16
fffffff00969d4f8: stp x8, x26, [sp]
fffffff00969d4fc: bl 0xfffffff0096a3740
fffffff00969d500: ldr w8, [x19, #5336]
fffffff00969d504: cbz w8, 0xfffffff00969d65c
fffffff00969d508: mov x9, #0x0
fffffff00969d50c: mov x28, #0x0
fffffff00969d510: add x10, x19, #0xcd8
fffffff00969d514: ldr w11, [x22, x9, lsl #2]
fffffff00969d518: tbz w11, #31, 0xfffffff00969d544
fffffff00969d51c: and w12, w11, w23
fffffff00969d520: cbz w12, 0xfffffff00969d544
fffffff00969d524: ubfx x11, x11, #20, #8
fffffff00969d528: ldr x12, [x10, x11, lsl #3]
fffffff00969d52c: cbz x12, 0xfffffff00969d544
fffffff00969d530: ldr w13, [x12, #16]
fffffff00969d534: ubfx w13, w13, #20, #4
fffffff00969d538: cmp w13, w11
fffffff00969d53c: csel x28, x12, x28, eq
fffffff00969d540: csel w21, w11, w21, eq
fffffff00969d544: add x9, x9, #0x1
fffffff00969d548: subs x8, x8, #0x1
fffffff00969d54c: b.ne 0xfffffff00969d514
fffffff00969d550: cbz x28, 0xfffffff00969d65c
fffffff00969d554: ldr x8, [x28, #8]
fffffff00969d558: lsr x22, x8, #14
fffffff00969d55c: ldr x0, [x19, #3152]
fffffff00969d560: mov x1, x21
fffffff00969d564: bl 0xfffffff0096a3800
fffffff00969d568: cmp w0, #0x4
fffffff00969d56c: b.cc 0xfffffff00969d5a0
fffffff00969d570: ldr x0, [x19, #3152]
fffffff00969d574: mov x1, x21
fffffff00969d578: mov x2, x22
fffffff00969d57c: mov w3, #0x1
fffffff00969d580: mov w4, #0x1
fffffff00969d584: bl 0xfffffff0096a3810
fffffff00969d588: str x0, [sp]
fffffff00969d58c: adrp x2, 0xfffffff0077b3000
fffffff00969d590: add x2, x2, #0xc73
fffffff00969d594: add x0, sp, #0xa0
fffffff00969d598: mov w1, #0x20
fffffff00969d59c: bl 0xfffffff0096a37e0
fffffff00969d5a0: ldr x8, [x28, #120]
fffffff00969d5a4: cmp x8, #0x0
fffffff00969d5a8: csel x8, x24, x8, eq
fffffff00969d5ac: str x8, [sp, #152]
fffffff00969d5b0: ldrb w8, [x19, #3280]
fffffff00969d5b4: tbz w8, #0, 0xfffffff00969d7c8
fffffff00969d5b8: bl 0xfffffff0096a3760
fffffff00969d5bc: mov x24, x0
fffffff00969d5c0: ldr x27, [x19, #3120]
fffffff00969d5c4: ldr w8, [x28, #20]
fffffff00969d5c8: str x8, [sp, #144]
fffffff00969d5cc: ldr w8, [x28, #16]
fffffff00969d5d0: str x8, [sp, #136]
fffffff00969d5d4: ldr x26, [x28, #8]
fffffff00969d5d8: ldr x0, [x19, #3152]
fffffff00969d5dc: mov x1, x21
fffffff00969d5e0: mov x2, x22
fffffff00969d5e4: mov w3, #0x2
fffffff00969d5e8: mov w4, #0x1
fffffff00969d5ec: bl 0xfffffff0096a3810
fffffff00969d5f0: mov x23, x0
fffffff00969d5f4: ldr x0, [x19, #3152]
fffffff00969d5f8: mov x1, x21
fffffff00969d5fc: mov x2, x22
fffffff00969d600: mov w3, #0x3
fffffff00969d604: mov w4, #0x1
fffffff00969d608: bl 0xfffffff0096a3810
fffffff00969d60c: ldr x8, [x28]
fffffff00969d610: cbz w24, 0xfffffff00969d6b4
fffffff00969d614: stp x0, x8, [sp, #112]
fffffff00969d618: add x8, sp, #0xa0
fffffff00969d61c: stp x8, x23, [sp, #96]
fffffff00969d620: ldr x8, [sp, #136]
fffffff00969d624: stp x8, x26, [sp, #80]
fffffff00969d628: ldp x8, x9, [sp, #144]
fffffff00969d62c: stp x21, x9, [sp, #64]
fffffff00969d630: stp x25, x8, [sp, #48]
fffffff00969d634: stp x19, x20, [sp, #32]
fffffff00969d638: adrp x8, 0xfffffff0077b3000
fffffff00969d63c: add x8, x8, #0xf5b
fffffff00969d640: stp x8, x27, [sp, #16]
fffffff00969d644: adrp x0, 0xfffffff0077b3000
fffffff00969d648: add x0, x0, #0xf83
fffffff00969d64c: adrp x8, 0xfffffff0077b2000
fffffff00969d650: add x8, x8, #0xc50
fffffff00969d654: stp x27, x8, [sp]
fffffff00969d658: b 0xfffffff00969d690
fffffff00969d65c: ldrb w8, [x19, #3280]
fffffff00969d660: tbz w8, #0, 0xfffffff00969d7a4
fffffff00969d664: bl 0xfffffff0096a3760
fffffff00969d668: ldr x8, [x19, #3120]
fffffff00969d66c: adrp x9, 0xfffffff0077b3000
fffffff00969d670: add x9, x9, #0xf6f
fffffff00969d674: cbz w0, 0xfffffff00969d698
fffffff00969d678: stp x9, x25, [sp, #48]
fffffff00969d67c: stp x19, x20, [sp, #32]
fffffff00969d680: stp x27, x8, [sp, #16]
fffffff00969d684: adrp x0, 0xfffffff0077b3000
fffffff00969d688: add x0, x0, #0xf16
fffffff00969d68c: stp x8, x26, [sp]
fffffff00969d690: bl 0xfffffff0096a3570
fffffff00969d694: b 0xfffffff00969d6fc
fffffff00969d698: stp x9, x25, [sp, #48]
fffffff00969d69c: stp x19, x20, [sp, #32]
fffffff00969d6a0: stp x27, x8, [sp, #16]
fffffff00969d6a4: adrp x0, 0xfffffff0077b3000
fffffff00969d6a8: add x0, x0, #0xf16
fffffff00969d6ac: stp x8, x26, [sp]
fffffff00969d6b0: b 0xfffffff00969d6f8
fffffff00969d6b4: stp x0, x8, [sp, #112]
fffffff00969d6b8: add x8, sp, #0xa0
fffffff00969d6bc: stp x8, x23, [sp, #96]
fffffff00969d6c0: ldr x8, [sp, #136]
fffffff00969d6c4: stp x8, x26, [sp, #80]
fffffff00969d6c8: ldp x8, x9, [sp, #144]
fffffff00969d6cc: stp x21, x9, [sp, #64]
fffffff00969d6d0: stp x25, x8, [sp, #48]
fffffff00969d6d4: stp x19, x20, [sp, #32]
fffffff00969d6d8: adrp x8, 0xfffffff0077b3000
fffffff00969d6dc: add x8, x8, #0xf5b
fffffff00969d6e0: stp x8, x27, [sp, #16]
fffffff00969d6e4: adrp x0, 0xfffffff0077b3000
fffffff00969d6e8: add x0, x0, #0xf83
fffffff00969d6ec: adrp x8, 0xfffffff0077b2000
fffffff00969d6f0: add x8, x8, #0xc50
fffffff00969d6f4: stp x27, x8, [sp]
fffffff00969d6f8: bl 0xfffffff0096a3740
fffffff00969d6fc: ldur x8, [x29, #-96]
fffffff00969d700: adrp x9, 0xfffffff008099000
fffffff00969d704: ldr x9, [x9, #1560]
fffffff00969d708: ldr x9, [x9]
fffffff00969d70c: cmp x9, x8
fffffff00969d710: b.ne 0xfffffff00969d77c
fffffff00969d714: ldp x29, x30, [sp, #320]
fffffff00969d718: ldp x20, x19, [sp, #304]
fffffff00969d71c: ldp x22, x21, [sp, #288]
fffffff00969d720: ldp x24, x23, [sp, #272]
fffffff00969d724: ldp x26, x25, [sp, #256]
fffffff00969d728: ldp x28, x27, [sp, #240]
fffffff00969d72c: add sp, sp, #0x150
fffffff00969d730: retab
fffffff00969d734: ldr x8, [x19, #3120]
fffffff00969d738: mov w9, #0xabc
fffffff00969d73c: b 0xfffffff00969d760
fffffff00969d740: ldr x8, [x19, #3120]
fffffff00969d744: mov w9, #0xabd
fffffff00969d748: b 0xfffffff00969d760
fffffff00969d74c: ldr x8, [x19, #3120]
fffffff00969d750: mov w9, #0xabe
fffffff00969d754: b 0xfffffff00969d760
fffffff00969d758: ldr x8, [x19, #3120]
fffffff00969d75c: mov w9, #0xabf
fffffff00969d760: adrp x10, 0xfffffff0077b2000
fffffff00969d764: add x10, x10, #0xfbc
fffffff00969d768: stp x10, x9, [sp, #8]
fffffff00969d76c: str x8, [sp]
fffffff00969d770: adrp x0, 0xfffffff0077b2000
fffffff00969d774: add x0, x0, #0xfa1
fffffff00969d778: bl 0xfffffff0096a3770
fffffff00969d77c: bl 0xfffffff0096a3720
fffffff00969d780: ldr x8, [x19, #3120]
fffffff00969d784: mov w9, #0xae1
fffffff00969d788: str x9, [sp, #48]
fffffff00969d78c: adrp x9, 0xfffffff0077b3000
fffffff00969d790: add x9, x9, #0x61
fffffff00969d794: stp x25, x9, [sp, #32]
fffffff00969d798: adrp x9, 0xfffffff0077b3000
fffffff00969d79c: add x9, x9, #0xf0d
fffffff00969d7a0: b 0xfffffff00969d468
fffffff00969d7a4: ldr x8, [x19, #3120]
fffffff00969d7a8: mov w9, #0xb02
fffffff00969d7ac: str x9, [sp, #48]
fffffff00969d7b0: adrp x9, 0xfffffff0077b3000
fffffff00969d7b4: add x9, x9, #0x61
fffffff00969d7b8: stp x25, x9, [sp, #32]
fffffff00969d7bc: adrp x9, 0xfffffff0077b3000
fffffff00969d7c0: add x9, x9, #0xf6f
fffffff00969d7c4: b 0xfffffff00969d468
fffffff00969d7c8: ldr x8, [x19, #3120]
fffffff00969d7cc: str x8, [sp, #144]
fffffff00969d7d0: ldr x26, [x28, #8]
fffffff00969d7d4: ldp w24, w27, [x28, #16]
fffffff00969d7d8: mov x0, x19
fffffff00969d7dc: mov x1, x21
fffffff00969d7e0: mov x2, x22
fffffff00969d7e4: bl 0xfffffff00969c284
fffffff00969d7e8: mov x23, x0
fffffff00969d7ec: mov x0, x19
fffffff00969d7f0: mov x1, x21
fffffff00969d7f4: mov x2, x22
fffffff00969d7f8: bl 0xfffffff00969c298
fffffff00969d7fc: ldr x8, [x28]
fffffff00969d800: mov w9, #0xb2c
fffffff00969d804: str x9, [sp, #112]
fffffff00969d808: adrp x9, 0xfffffff0077b3000
fffffff00969d80c: add x9, x9, #0x61
fffffff00969d810: stp x8, x9, [sp, #96]
fffffff00969d814: stp x23, x0, [sp, #80]
fffffff00969d818: add x8, sp, #0xa0
fffffff00969d81c: stp x26, x8, [sp, #64]
fffffff00969d820: ldp x8, x9, [sp, #144]
fffffff00969d824: stp x9, x24, [sp, #48]
fffffff00969d828: stp x27, x21, [sp, #32]
fffffff00969d82c: stp x20, x25, [sp, #16]
fffffff00969d830: adrp x0, 0xfffffff0077b4000
fffffff00969d834: add x0, x0, #0x1f
fffffff00969d838: b 0xfffffff00969d474
fffffff00969d83c: bti c
fffffff00969d840: pacibsp
fffffff00969d844: sub sp, sp, #0xe0
fffffff00969d848: stp x22, x21, [sp, #176]
fffffff00969d84c: stp x20, x19, [sp, #192]
fffffff00969d850: stp x29, x30, [sp, #208]
fffffff00969d854: add x29, sp, #0xd0
fffffff00969d858: mov x19, x0
fffffff00969d85c: adrp x8, 0xfffffff008099000
fffffff00969d860: ldr x8, [x8, #1560]
fffffff00969d864: ldr x8, [x8]
fffffff00969d868: stur x8, [x29, #-40]
fffffff00969d86c: stp xzr, xzr, [x29, #-56]
fffffff00969d870: movi v0.2d, #0x0
fffffff00969d874: stur q0, [sp, #136]
fffffff00969d878: stur q0, [sp, #120]
fffffff00969d87c: stur q0, [sp, #104]
fffffff00969d880: stur q0, [sp, #88]
fffffff00969d884: stur q0, [sp, #72]
fffffff00969d888: stur q0, [sp, #56]
fffffff00969d88c: stur q0, [sp, #40]
fffffff00969d890: bl 0xfffffff0096a3710
fffffff00969d894: str x0, [sp, #32]
fffffff00969d898: mov x0, x19
fffffff00969d89c: bl 0xfffffff009698fa4
fffffff00969d8a0: cmp w0, #0x200
fffffff00969d8a4: b.cc 0xfffffff00969d918
fffffff00969d8a8: ldr w8, [x19, #5336]
fffffff00969d8ac: cbz w8, 0xfffffff00969d918
fffffff00969d8b0: mov x10, #0x0
fffffff00969d8b4: mov w9, #0x0
fffffff00969d8b8: mov w1, #0x0
fffffff00969d8bc: mov w11, #0x80080000
fffffff00969d8c0: ldr x12, [x19, #3152]
fffffff00969d8c4: add x12, x12, #0x20
fffffff00969d8c8: sub x13, x29, #0x38
fffffff00969d8cc: lsl x14, x10, #7
fffffff00969d8d0: sub x14, x14, x10, lsl #4
fffffff00969d8d4: ldr x14, [x12, x14]
fffffff00969d8d8: ldr w14, [x14, #256]
fffffff00969d8dc: and w15, w14, w11
fffffff00969d8e0: str w14, [x13, x10, lsl #2]
fffffff00969d8e4: cmp w15, w11
fffffff00969d8e8: cset w14, eq
fffffff00969d8ec: csel w15, w10, w1, eq
fffffff00969d8f0: tst w9, #0x1
fffffff00969d8f4: csel w1, w1, w15, ne
fffffff00969d8f8: orr w9, w9, w14
fffffff00969d8fc: add x10, x10, #0x1
fffffff00969d900: cmp x8, x10
fffffff00969d904: b.ne 0xfffffff00969d8cc
fffffff00969d908: tbz w9, #0, 0xfffffff00969d918
fffffff00969d90c: sub x2, x29, #0x38
fffffff00969d910: mov x0, x19
fffffff00969d914: bl 0xfffffff00969d2ec
fffffff00969d918: mov x0, x19
fffffff00969d91c: bl 0xfffffff00969dcf0
fffffff00969d920: ldrb w8, [x19, #3168]
fffffff00969d924: tbnz w8, #0, 0xfffffff00969d97c
fffffff00969d928: ldr w8, [x19, #3256]
fffffff00969d92c: add w8, w8, #0x1
fffffff00969d930: str w8, [x19, #3256]
fffffff00969d934: bl 0xfffffff0096a3760
fffffff00969d938: ldr x8, [x19, #3120]
fffffff00969d93c: adrp x9, 0xfffffff0077b4000
fffffff00969d940: add x9, x9, #0xf0
fffffff00969d944: adrp x10, 0xfffffff0077b2000
fffffff00969d948: add x10, x10, #0xc50
fffffff00969d94c: cbz w0, 0xfffffff00969d968
fffffff00969d950: stp x10, x9, [sp, #8]
fffffff00969d954: str x8, [sp]
fffffff00969d958: adrp x0, 0xfffffff0077b4000
fffffff00969d95c: add x0, x0, #0xb6
fffffff00969d960: bl 0xfffffff0096a3570
fffffff00969d964: b 0xfffffff00969d97c
fffffff00969d968: stp x10, x9, [sp, #8]
fffffff00969d96c: str x8, [sp]
fffffff00969d970: adrp x0, 0xfffffff0077b4000
fffffff00969d974: add x0, x0, #0xb6
fffffff00969d978: bl 0xfffffff0096a3740
fffffff00969d97c: ldr w8, [x19, #5336]
fffffff00969d980: cbz w8, 0xfffffff00969d9b4
fffffff00969d984: mov x20, #0x0
fffffff00969d988: sub x21, x29, #0x38
fffffff00969d98c: add x2, sp, #0x20
fffffff00969d990: mov x0, x19
fffffff00969d994: mov x1, x20
fffffff00969d998: bl 0xfffffff00969cb70
fffffff00969d99c: str w0, [x21, x20, lsl #2]
fffffff00969d9a0: tbnz w0, #31, 0xfffffff00969d9bc
fffffff00969d9a4: add x20, x20, #0x1
fffffff00969d9a8: ldr w8, [x19, #5336]
fffffff00969d9ac: cmp x20, x8
fffffff00969d9b0: b.cc 0xfffffff00969d98c
fffffff00969d9b4: mov w8, #0x1
fffffff00969d9b8: b 0xfffffff00969d9d8
fffffff00969d9bc: str wzr, [x19, #3264]
fffffff00969d9c0: add x1, sp, #0x20
fffffff00969d9c4: mov x0, x19
fffffff00969d9c8: mov w2, #0x1
fffffff00969d9cc: mov w3, #0x0
fffffff00969d9d0: bl 0xfffffff00969ae54
fffffff00969d9d4: mov w8, #0x0
fffffff00969d9d8: ldur x9, [x29, #-40]
fffffff00969d9dc: adrp x10, 0xfffffff008099000
fffffff00969d9e0: ldr x10, [x10, #1560]
fffffff00969d9e4: ldr x10, [x10]
fffffff00969d9e8: cmp x10, x9
fffffff00969d9ec: b.ne 0xfffffff00969da0c
fffffff00969d9f0: orr w8, w8, w0
fffffff00969d9f4: and w0, w8, #0x1
fffffff00969d9f8: ldp x29, x30, [sp, #208]
fffffff00969d9fc: ldp x20, x19, [sp, #192]
fffffff00969da00: ldp x22, x21, [sp, #176]
fffffff00969da04: add sp, sp, #0xe0
fffffff00969da08: retab
fffffff00969da0c: bl 0xfffffff0096a3720
fffffff00969da10: bti c
fffffff00969da14: pacibsp
fffffff00969da18: sub sp, sp, #0x130
fffffff00969da1c: stp x28, x27, [sp, #208]
fffffff00969da20: stp x26, x25, [sp, #224]
fffffff00969da24: stp x24, x23, [sp, #240]
fffffff00969da28: stp x22, x21, [sp, #256]
fffffff00969da2c: stp x20, x19, [sp, #272]
fffffff00969da30: stp x29, x30, [sp, #288]
fffffff00969da34: add x29, sp, #0x120
fffffff00969da38: mov x19, x0
fffffff00969da3c: adrp x8, 0xfffffff008099000
fffffff00969da40: ldr x8, [x8, #1560]
fffffff00969da44: ldr x8, [x8]
fffffff00969da48: stur x8, [x29, #-96]
fffffff00969da4c: movi v0.2d, #0x0
fffffff00969da50: stp q0, q0, [sp, #128]
fffffff00969da54: stp q0, q0, [sp, #96]
fffffff00969da58: stp q0, q0, [sp, #64]
fffffff00969da5c: stur q0, [sp, #48]
fffffff00969da60: bl 0xfffffff0096a3710
fffffff00969da64: str x0, [sp, #40]
fffffff00969da68: ldrb w8, [x19, #3168]
fffffff00969da6c: str w8, [sp, #36]
fffffff00969da70: tbz w8, #0, 0xfffffff00969dc58
fffffff00969da74: mov x0, x19
fffffff00969da78: bl 0xfffffff00969dcf0
fffffff00969da7c: ldr w8, [x19, #5336]
fffffff00969da80: cbz w8, 0xfffffff00969dcac
fffffff00969da84: mov x20, #0x0
fffffff00969da88: mov w8, #0x14e0
fffffff00969da8c: add x23, x19, x8
fffffff00969da90: ldr x8, [x19, #3152]
fffffff00969da94: sub x24, x29, #0x80
fffffff00969da98: mov w25, #0x70
fffffff00969da9c: mov w27, #0x1
fffffff00969daa0: mov x28, #0xffffffffffffffff
fffffff00969daa4: mov x26, #0x4c
fffffff00969daa8: movi v0.2d, #0x0
fffffff00969daac: stp q0, q0, [x29, #-128]
fffffff00969dab0: ldr w9, [x8, #2788]
fffffff00969dab4: cbz w9, 0xfffffff00969db18
fffffff00969dab8: mov x21, #0x0
fffffff00969dabc: madd x8, x20, x25, x26
fffffff00969dac0: add x22, x23, x8
fffffff00969dac4: eor x16, x23, x22
fffffff00969dac8: tst x16, #0xffc0000000000000
fffffff00969dacc: b.eq 0xfffffff00969dad4
fffffff00969dad0: movk x22, #0xc8a2, lsl #48
fffffff00969dad4: mov x0, x19
fffffff00969dad8: mov x1, x20
fffffff00969dadc: mov x2, x21
fffffff00969dae0: bl 0xfffffff00969ddc8
fffffff00969dae4: mov w8, w0
fffffff00969dae8: lsl x9, x21, #2
fffffff00969daec: tbz w21, #0, 0xfffffff00969dafc
fffffff00969daf0: and x9, x9, #0xfffffffffffffff8
fffffff00969daf4: ldr x10, [x24, x9]
fffffff00969daf8: orr x8, x10, x8, lsl #32
fffffff00969dafc: str x8, [x24, x9]
fffffff00969db00: str w0, [x22, x21, lsl #2]
fffffff00969db04: add x21, x21, #0x1
fffffff00969db08: ldr x8, [x19, #3152]
fffffff00969db0c: ldr w9, [x8, #2788]
fffffff00969db10: cmp x21, x9
fffffff00969db14: b.cc 0xfffffff00969dad4
fffffff00969db18: mov w9, #0x0
fffffff00969db1c: mov x11, #0x0
fffffff00969db20: ldr w10, [x8, #2748]
fffffff00969db24: sub w12, w10, #0x1
fffffff00969db28: lsr w12, w12, #6
fffffff00969db2c: add w12, w12, #0x1
fffffff00969db30: ldr x13, [x24, x11, lsl #3]
fffffff00969db34: cbnz x13, 0xfffffff00969db4c
fffffff00969db38: add x11, x11, #0x1
fffffff00969db3c: sub w9, w9, #0x40
fffffff00969db40: subs x12, x12, #0x1
fffffff00969db44: b.ne 0xfffffff00969db30
fffffff00969db48: b 0xfffffff00969dc44
fffffff00969db4c: rbit x11, x13
fffffff00969db50: clz x11, x11
fffffff00969db54: sub w21, w11, w9
fffffff00969db58: cmp w21, w10
fffffff00969db5c: b.cs 0xfffffff00969dc44
fffffff00969db60: mov x8, #0x6c
fffffff00969db64: madd x22, x20, x25, x8
fffffff00969db68: add x3, sp, #0x28
fffffff00969db6c: mov x0, x19
fffffff00969db70: mov x1, x20
fffffff00969db74: mov x2, x21
fffffff00969db78: bl 0xfffffff00969cdac
fffffff00969db7c: add x2, sp, #0x28
fffffff00969db80: mov x0, x19
fffffff00969db84: mov x1, x21
fffffff00969db88: mov w3, #0x1
fffffff00969db8c: mov w4, #0x0
fffffff00969db90: bl 0xfffffff00969b81c
fffffff00969db94: strb w27, [x23, x22]
fffffff00969db98: ldr x8, [x19, #3152]
fffffff00969db9c: ldr w9, [x8, #2748]
fffffff00969dba0: add w11, w21, #0x1
fffffff00969dba4: cmp w11, w9
fffffff00969dba8: b.cs 0xfffffff00969dc44
fffffff00969dbac: lsr w10, w11, #6
fffffff00969dbb0: ldr x12, [x24, w10, uxtw #3]
fffffff00969dbb4: lsl x13, x28, x11
fffffff00969dbb8: ands x12, x12, x13
fffffff00969dbbc: rbit x12, x12
fffffff00969dbc0: clz x12, x12
fffffff00969dbc4: csinv w12, w12, wzr, ne
fffffff00969dbc8: tbnz w12, #31, 0xfffffff00969dbd8
fffffff00969dbcc: and w10, w11, #0xffffffc0
fffffff00969dbd0: add w21, w12, w10
fffffff00969dbd4: b 0xfffffff00969dc3c
fffffff00969dbd8: sub w11, w9, #0x1
fffffff00969dbdc: lsr w12, w11, #6
fffffff00969dbe0: cmp w12, w10
fffffff00969dbe4: csel w12, w12, w10, hi
fffffff00969dbe8: cmp w10, w11, lsr #6
fffffff00969dbec: b.cs 0xfffffff00969dc44
fffffff00969dbf0: mvn w11, w10
fffffff00969dbf4: lsl w11, w11, #6
fffffff00969dbf8: sub x12, x12, x10
fffffff00969dbfc: add x10, x10, #0x1
fffffff00969dc00: lsl x13, x10, #3
fffffff00969dc04: cmp x13, w13, sxtw
fffffff00969dc08: add x14, x24, w13, sxtw
fffffff00969dc0c: add x16, x24, x13
fffffff00969dc10: movk x16, #0x2bad, lsl #48
fffffff00969dc14: csel x14, x14, x16, eq
fffffff00969dc18: ldr x13, [x14]
fffffff00969dc1c: cbnz x13, 0xfffffff00969dc30
fffffff00969dc20: sub w11, w11, #0x40
fffffff00969dc24: subs x12, x12, #0x1
fffffff00969dc28: b.eq 0xfffffff00969dc44
fffffff00969dc2c: b 0xfffffff00969dbfc
fffffff00969dc30: rbit x10, x13
fffffff00969dc34: clz x10, x10
fffffff00969dc38: sub w21, w10, w11
fffffff00969dc3c: cmp w21, w9
fffffff00969dc40: b.cc 0xfffffff00969db68
fffffff00969dc44: add x20, x20, #0x1
fffffff00969dc48: ldr w9, [x19, #5336]
fffffff00969dc4c: cmp x20, x9
fffffff00969dc50: b.cc 0xfffffff00969daa8
fffffff00969dc54: b 0xfffffff00969dcac
fffffff00969dc58: ldr w8, [x19, #3256]
fffffff00969dc5c: add w8, w8, #0x1
fffffff00969dc60: str w8, [x19, #3256]
fffffff00969dc64: bl 0xfffffff0096a3760
fffffff00969dc68: ldr x8, [x19, #3120]
fffffff00969dc6c: adrp x9, 0xfffffff0077b4000
fffffff00969dc70: add x9, x9, #0x10b
fffffff00969dc74: adrp x10, 0xfffffff0077b2000
fffffff00969dc78: add x10, x10, #0xc50
fffffff00969dc7c: cbz w0, 0xfffffff00969dc98
fffffff00969dc80: stp x10, x9, [sp, #8]
fffffff00969dc84: str x8, [sp]
fffffff00969dc88: adrp x0, 0xfffffff0077b4000
fffffff00969dc8c: add x0, x0, #0xb6
fffffff00969dc90: bl 0xfffffff0096a3570
fffffff00969dc94: b 0xfffffff00969dcac
fffffff00969dc98: stp x10, x9, [sp, #8]
fffffff00969dc9c: str x8, [sp]
fffffff00969dca0: adrp x0, 0xfffffff0077b4000
fffffff00969dca4: add x0, x0, #0xb6
fffffff00969dca8: bl 0xfffffff0096a3740
fffffff00969dcac: ldur x8, [x29, #-96]
fffffff00969dcb0: adrp x9, 0xfffffff008099000
fffffff00969dcb4: ldr x9, [x9, #1560]
fffffff00969dcb8: ldr x9, [x9]
fffffff00969dcbc: cmp x9, x8
fffffff00969dcc0: b.ne 0xfffffff00969dcec
fffffff00969dcc4: ldr w8, [sp, #36]
fffffff00969dcc8: and w0, w8, #0x1
fffffff00969dccc: ldp x29, x30, [sp, #288]
fffffff00969dcd0: ldp x20, x19, [sp, #272]
fffffff00969dcd4: ldp x22, x21, [sp, #256]
fffffff00969dcd8: ldp x24, x23, [sp, #240]
fffffff00969dcdc: ldp x26, x25, [sp, #224]
fffffff00969dce0: ldp x28, x27, [sp, #208]
fffffff00969dce4: add sp, sp, #0x130
fffffff00969dce8: retab
fffffff00969dcec: bl 0xfffffff0096a3720
fffffff00969dcf0: bti c
fffffff00969dcf4: ldrb w8, [x0, #2456]
fffffff00969dcf8: tbz w8, #0, 0xfffffff00969ddc4
fffffff00969dcfc: pacibsp
fffffff00969dd00: stp x22, x21, [sp, #-48]!
fffffff00969dd04: stp x20, x19, [sp, #16]
fffffff00969dd08: stp x29, x30, [sp, #32]
fffffff00969dd0c: add x29, sp, #0x20
fffffff00969dd10: mov x19, x0
fffffff00969dd14: ldr w8, [x0, #5336]
fffffff00969dd18: cbz w8, 0xfffffff00969dd3c
fffffff00969dd1c: mov w20, #0x0
fffffff00969dd20: mov x0, x19
fffffff00969dd24: mov x1, x20
fffffff00969dd28: bl 0xfffffff00969e7d0
fffffff00969dd2c: add w20, w20, #0x1
fffffff00969dd30: ldr w8, [x19, #5336]
fffffff00969dd34: cmp w20, w8
fffffff00969dd38: b.cc 0xfffffff00969dd20
fffffff00969dd3c: ldr w8, [x19, #5796]
fffffff00969dd40: cbz w8, 0xfffffff00969dd8c
fffffff00969dd44: mov x20, #0x0
fffffff00969dd48: mov w9, #0x16a8
fffffff00969dd4c: add x21, x19, x9
fffffff00969dd50: add x9, x21, x20, lsl #5
fffffff00969dd54: eor x16, x21, x9
fffffff00969dd58: tst x16, #0xffc0000000000000
fffffff00969dd5c: b.eq 0xfffffff00969dd64
fffffff00969dd60: movk x9, #0xc8a2, lsl #48
fffffff00969dd64: ldr x22, [x9, #16]
fffffff00969dd68: cbz x22, 0xfffffff00969dd80
fffffff00969dd6c: ldr w1, [x9, #24]
fffffff00969dd70: mov x0, x19
fffffff00969dd74: bl 0xfffffff0096a2c50
fffffff00969dd78: str w0, [x22]
fffffff00969dd7c: ldr w8, [x19, #5796]
fffffff00969dd80: add x20, x20, #0x1
fffffff00969dd84: cmp x20, x8
fffffff00969dd88: b.cc 0xfffffff00969dd50
fffffff00969dd8c: ldr w8, [x19, #5928]
fffffff00969dd90: cbz w8, 0xfffffff00969ddb4
fffffff00969dd94: mov w20, #0x0
fffffff00969dd98: mov x0, x19
fffffff00969dd9c: mov x1, x20
fffffff00969dda0: bl 0xfffffff0096a1278
fffffff00969dda4: add w20, w20, #0x1
fffffff00969dda8: ldr w8, [x19, #5928]
fffffff00969ddac: cmp w20, w8
fffffff00969ddb0: b.cc 0xfffffff00969dd98
fffffff00969ddb4: ldp x29, x30, [sp, #32]
fffffff00969ddb8: ldp x20, x19, [sp, #16]
fffffff00969ddbc: ldp x22, x21, [sp], #48
fffffff00969ddc0: autibsp
fffffff00969ddc4: ret
fffffff00969ddc8: bti c
fffffff00969ddcc: pacibsp
fffffff00969ddd0: sub sp, sp, #0x50
fffffff00969ddd4: stp x22, x21, [sp, #32]
fffffff00969ddd8: stp x20, x19, [sp, #48]
fffffff00969dddc: stp x29, x30, [sp, #64]
fffffff00969dde0: add x29, sp, #0x40
fffffff00969dde4: mov x21, x0
fffffff00969dde8: ldr x8, [x0, #3152]
fffffff00969ddec: ldr w8, [x8, #2788]
fffffff00969ddf0: cmp w2, w8
fffffff00969ddf4: b.cs 0xfffffff00969de60
fffffff00969ddf8: mov x19, x2
fffffff00969ddfc: mov x20, x1
fffffff00969de00: mov x0, x21
fffffff00969de04: bl 0xfffffff009698fa4
fffffff00969de08: cmp w0, #0x202
fffffff00969de0c: b.cc 0xfffffff00969de48
fffffff00969de10: ldr x8, [x21, #3152]
fffffff00969de14: add x8, x8, #0x20
fffffff00969de18: mov w9, #0x70
fffffff00969de1c: umull x9, w20, w9
fffffff00969de20: cmp x9, w9, sxtw
fffffff00969de24: add x10, x8, w9, sxtw
fffffff00969de28: add x16, x8, x9
fffffff00969de2c: movk x16, #0x2bad, lsl #48
fffffff00969de30: csel x10, x10, x16, eq
fffffff00969de34: ldr x8, [x10]
fffffff00969de38: add w9, w19, #0x1, lsl #12
fffffff00969de3c: and w9, w9, #0x3fffffff
fffffff00969de40: ldr w0, [x8, w9, uxtw #2]
fffffff00969de44: b 0xfffffff00969de4c
fffffff00969de48: mov w0, #0x0
fffffff00969de4c: ldp x29, x30, [sp, #64]
fffffff00969de50: ldp x20, x19, [sp, #48]
fffffff00969de54: ldp x22, x21, [sp, #32]
fffffff00969de58: add sp, sp, #0x50
fffffff00969de5c: retab
fffffff00969de60: ldr x8, [x21, #3120]
fffffff00969de64: mov w9, #0x422
fffffff00969de68: adrp x10, 0xfffffff0077b5000
fffffff00969de6c: add x10, x10, #0x59f
fffffff00969de70: stp x10, x9, [sp, #8]
fffffff00969de74: str x8, [sp]
fffffff00969de78: adrp x0, 0xfffffff0077b2000
fffffff00969de7c: add x0, x0, #0xfa1
fffffff00969de80: bl 0xfffffff0096a3770
fffffff00969de84: bti c
fffffff00969de88: pacibsp
fffffff00969de8c: stp x20, x19, [sp, #-32]!
fffffff00969de90: stp x29, x30, [sp, #16]
fffffff00969de94: add x29, sp, #0x10
fffffff00969de98: ldrb w8, [x0, #2456]
fffffff00969de9c: tbz w8, #0, 0xfffffff00969df14
fffffff00969dea0: mov x19, x0
fffffff00969dea4: ldr w8, [x0, #5336]
fffffff00969dea8: cbz w8, 0xfffffff00969decc
fffffff00969deac: mov w20, #0x0
fffffff00969deb0: mov x0, x19
fffffff00969deb4: mov x1, x20
fffffff00969deb8: bl 0xfffffff00969e0e8
fffffff00969debc: add w20, w20, #0x1
fffffff00969dec0: ldr w8, [x19, #5336]
fffffff00969dec4: cmp w20, w8
fffffff00969dec8: b.cc 0xfffffff00969deb0
fffffff00969decc: ldr x8, [x19, #3152]
fffffff00969ded0: ldr w8, [x8, #2776]
fffffff00969ded4: cbz w8, 0xfffffff00969df14
fffffff00969ded8: mov x0, x19
fffffff00969dedc: bl 0xfffffff009698fa4
fffffff00969dee0: and w8, w0, #0x3fe
fffffff00969dee4: cmp w8, #0x100
fffffff00969dee8: b.ne 0xfffffff00969df20
fffffff00969deec: ldr w8, [x19, #5796]
fffffff00969def0: cbz w8, 0xfffffff00969df14
fffffff00969def4: mov w20, #0x0
fffffff00969def8: mov x0, x19
fffffff00969defc: mov x1, x20
fffffff00969df00: bl 0xfffffff00969e364
fffffff00969df04: add w20, w20, #0x1
fffffff00969df08: ldr w8, [x19, #5796]
fffffff00969df0c: cmp w20, w8
fffffff00969df10: b.cc 0xfffffff00969def8
fffffff00969df14: ldp x29, x30, [sp, #16]
fffffff00969df18: ldp x20, x19, [sp], #32
fffffff00969df1c: retab
fffffff00969df20: mov x0, x19
fffffff00969df24: ldp x29, x30, [sp, #16]
fffffff00969df28: ldp x20, x19, [sp], #32
fffffff00969df2c: autibsp
fffffff00969df30: eor x16, x30, x30, lsl #1
fffffff00969df34: tbz x16, #62, 0xfffffff00969df3c
fffffff00969df38: brk #0xc471
fffffff00969df3c: b 0xfffffff00969e508
fffffff00969df40: bti c
fffffff00969df44: pacibsp
fffffff00969df48: sub sp, sp, #0x80
fffffff00969df4c: stp x24, x23, [sp, #64]
fffffff00969df50: stp x22, x21, [sp, #80]
fffffff00969df54: stp x20, x19, [sp, #96]
fffffff00969df58: stp x29, x30, [sp, #112]
fffffff00969df5c: add x29, sp, #0x70
fffffff00969df60: mov x19, x0
fffffff00969df64: ldr w8, [x0, #2460]
fffffff00969df68: cbz w8, 0xfffffff00969dfe8
fffffff00969df6c: mov w20, #0x0
fffffff00969df70: mov x21, x19
fffffff00969df74: movk x21, #0xcda1, lsl #48
fffffff00969df78: ldr x16, [x19]
fffffff00969df7c: autda x16, x21
fffffff00969df80: mov x17, #0x560
fffffff00969df84: add x16, x16, x17
fffffff00969df88: ldr x8, [x16]
fffffff00969df8c: mov x0, x19
fffffff00969df90: mov x1, x20
fffffff00969df94: movk x16, #0x58ff, lsl #48
fffffff00969df98: blraa x8, x16
fffffff00969df9c: cbz w0, 0xfffffff00969dfd8
fffffff00969dfa0: ldr x16, [x19]
fffffff00969dfa4: autda x16, x21
fffffff00969dfa8: mov x17, #0x608
fffffff00969dfac: add x16, x16, x17
fffffff00969dfb0: ldr x8, [x16]
fffffff00969dfb4: mov x0, x19
fffffff00969dfb8: mov x1, x20
fffffff00969dfbc: movk x16, #0x6dcb, lsl #48
fffffff00969dfc0: blraa x8, x16
fffffff00969dfc4: tbnz w0, #0, 0xfffffff00969dfd8
fffffff00969dfc8: mov x0, x19
fffffff00969dfcc: mov x1, x20
fffffff00969dfd0: mov w2, #0x0
fffffff00969dfd4: bl 0xfffffff00969be9c
fffffff00969dfd8: add w20, w20, #0x1
fffffff00969dfdc: ldr w8, [x19, #2460]
fffffff00969dfe0: cmp w20, w8
fffffff00969dfe4: b.cc 0xfffffff00969df78
fffffff00969dfe8: ldr w8, [x19, #5336]
fffffff00969dfec: cbz w8, 0xfffffff00969e094
fffffff00969dff0: mov x21, #0x0
fffffff00969dff4: mov w9, #0x14e0
fffffff00969dff8: add x22, x19, x9
fffffff00969dffc: add x23, sp, #0x1c
fffffff00969e000: mov w9, #0x1
fffffff00969e004: lsl x10, x21, #7
fffffff00969e008: sub x10, x10, x21, lsl #4
fffffff00969e00c: add x24, x22, x10
fffffff00969e010: eor x16, x22, x24
fffffff00969e014: tst x16, #0xffc0000000000000
fffffff00969e018: b.eq 0xfffffff00969e020
fffffff00969e01c: movk x24, #0xc8a2, lsl #48
fffffff00969e020: ldrb w10, [x24, #108]
fffffff00969e024: tbz w10, #0, 0xfffffff00969e084
fffffff00969e028: movi v0.2d, #0x0
fffffff00969e02c: stur q0, [x23, #20]
fffffff00969e030: stur q0, [x23, #4]
fffffff00969e034: str w21, [sp, #28]
fffffff00969e038: ldr x20, [x19, #3152]
fffffff00969e03c: ldr w8, [x20, #2788]
fffffff00969e040: cmp w8, #0x9
fffffff00969e044: b.cs 0xfffffff00969e0b0
fffffff00969e048: lsl x2, x8, #2
fffffff00969e04c: add x0, x23, #0x4
fffffff00969e050: add x1, x24, #0x4c
fffffff00969e054: bl 0xfffffff0096a3750
fffffff00969e058: add x2, sp, #0x1c
fffffff00969e05c: mov x0, x20
fffffff00969e060: mov w1, #0x8112
fffffff00969e064: mov w3, #0x24
fffffff00969e068: mov x4, #0x0
fffffff00969e06c: mov x5, #0x0
fffffff00969e070: bl 0xfffffff0096a3790
fffffff00969e074: cbnz w0, 0xfffffff00969e0b4
fffffff00969e078: mov w9, #0x0
fffffff00969e07c: strb wzr, [x24, #108]
fffffff00969e080: ldr w8, [x19, #5336]
fffffff00969e084: add x21, x21, #0x1
fffffff00969e088: cmp x21, x8
fffffff00969e08c: b.cc 0xfffffff00969e004
fffffff00969e090: eor w8, w9, #0x1
fffffff00969e094: and w0, w8, #0x1
fffffff00969e098: ldp x29, x30, [sp, #112]
fffffff00969e09c: ldp x20, x19, [sp, #96]
fffffff00969e0a0: ldp x22, x21, [sp, #80]
fffffff00969e0a4: ldp x24, x23, [sp, #64]
fffffff00969e0a8: add sp, sp, #0x80
fffffff00969e0ac: retab
fffffff00969e0b0: brk #0xbffe
fffffff00969e0b4: ldr x8, [x19, #3120]
fffffff00969e0b8: mov w9, #0xc47
fffffff00969e0bc: adrp x10, 0xfffffff0077b2000
fffffff00969e0c0: add x10, x10, #0xfbc
fffffff00969e0c4: stp x10, x9, [sp, #8]
fffffff00969e0c8: str x8, [sp]
fffffff00969e0cc: adrp x0, 0xfffffff0077b2000
fffffff00969e0d0: add x0, x0, #0xfa1
fffffff00969e0d4: bl 0xfffffff0096a3770
fffffff00969e0d8: bti c
fffffff00969e0dc: ldrb w8, [x0, #2456]
fffffff00969e0e0: and w0, w8, #0x1
fffffff00969e0e4: ret
fffffff00969e0e8: bti c
fffffff00969e0ec: pacibsp
fffffff00969e0f0: sub sp, sp, #0x90
fffffff00969e0f4: stp x26, x25, [sp, #64]
fffffff00969e0f8: stp x24, x23, [sp, #80]
fffffff00969e0fc: stp x22, x21, [sp, #96]
fffffff00969e100: stp x20, x19, [sp, #112]
fffffff00969e104: stp x29, x30, [sp, #128]
fffffff00969e108: add x29, sp, #0x80
fffffff00969e10c: mov w8, #0x14e0
fffffff00969e110: add x8, x0, x8
fffffff00969e114: mov w9, #0x70
fffffff00969e118: umull x9, w1, w9
fffffff00969e11c: add x9, x9, #0x10
fffffff00969e120: cmp x9, w9, sxtw
fffffff00969e124: add x10, x8, w9, sxtw
fffffff00969e128: add x16, x8, x9
fffffff00969e12c: movk x16, #0x2bad, lsl #48
fffffff00969e130: csel x10, x10, x16, eq
fffffff00969e134: ldr x22, [x10]
fffffff00969e138: cbz x22, 0xfffffff00969e318
fffffff00969e13c: mov x20, x1
fffffff00969e140: mov x19, x0
fffffff00969e144: mov w8, w1
fffffff00969e148: ldr x0, [x0, #3152]
fffffff00969e14c: add x9, x0, #0x20
fffffff00969e150: lsl x10, x8, #7
fffffff00969e154: sub x21, x10, x8, lsl #4
fffffff00969e158: cmp x21, w21, sxtw
fffffff00969e15c: add x8, x9, w21, sxtw
fffffff00969e160: add x16, x9, x21
fffffff00969e164: movk x16, #0x2bad, lsl #48
fffffff00969e168: csel x8, x8, x16, eq
fffffff00969e16c: ldr x23, [x22, #2232]
fffffff00969e170: ldr x8, [x8]
fffffff00969e174: ldr w9, [x8]
fffffff00969e178: tst w9, #0xfff
fffffff00969e17c: b.eq 0xfffffff00969e23c
fffffff00969e180: mov w24, #0x0
fffffff00969e184: mov w25, #0x0
fffffff00969e188: mov w26, #0x0
fffffff00969e18c: ldr wzr, [x8]
fffffff00969e190: str wzr, [sp, #60]
fffffff00969e194: str w20, [sp, #52]
fffffff00969e198: strh w24, [sp, #56]
fffffff00969e19c: strh w25, [sp, #58]
fffffff00969e1a0: and w8, w26, #0xff
fffffff00969e1a4: strh w8, [sp, #60]
fffffff00969e1a8: stp xzr, xzr, [sp, #32]
fffffff00969e1ac: add x2, sp, #0x34
fffffff00969e1b0: add x4, sp, #0x20
fffffff00969e1b4: mov w1, #0x8119
fffffff00969e1b8: mov w3, #0xc
fffffff00969e1bc: mov w5, #0x10
fffffff00969e1c0: bl 0xfffffff0096a3790
fffffff00969e1c4: cbnz w0, 0xfffffff00969e334
fffffff00969e1c8: strh w24, [x23]
fffffff00969e1cc: strb w25, [x23, #2]
fffffff00969e1d0: strb w26, [x23, #3]
fffffff00969e1d4: ldr q0, [sp, #32]
fffffff00969e1d8: stur q0, [x23, #8]
fffffff00969e1dc: add x23, x23, #0x18
fffffff00969e1e0: ldr x0, [x19, #3152]
fffffff00969e1e4: add x8, x0, #0x20
fffffff00969e1e8: cmp x21, w21, sxtw
fffffff00969e1ec: add x9, x8, w21, sxtw
fffffff00969e1f0: add x16, x8, x21
fffffff00969e1f4: movk x16, #0x2bad, lsl #48
fffffff00969e1f8: csel x9, x9, x16, eq
fffffff00969e1fc: add w26, w26, #0x1
fffffff00969e200: and w10, w26, #0xff
fffffff00969e204: ldr x8, [x9]
fffffff00969e208: ldr w9, [x8]
fffffff00969e20c: ubfx w9, w9, #20, #3
fffffff00969e210: lsr w9, w10, w9
fffffff00969e214: cbz w9, 0xfffffff00969e190
fffffff00969e218: and w9, w25, #0xffff
fffffff00969e21c: add w25, w25, #0x1
fffffff00969e220: cmp w9, #0x7
fffffff00969e224: b.cc 0xfffffff00969e188
fffffff00969e228: add w24, w24, #0x1
fffffff00969e22c: ldr w9, [x8]
fffffff00969e230: and w9, w9, #0xfff
fffffff00969e234: cmp w9, w24, uxth
fffffff00969e238: b.hi 0xfffffff00969e184
fffffff00969e23c: ldr x22, [x22, #2240]
fffffff00969e240: ldr w9, [x8]
fffffff00969e244: and w23, w9, #0xfff
fffffff00969e248: ldr w9, [x8]
fffffff00969e24c: and w9, w9, #0xfff
fffffff00969e250: ldr wzr, [x8]
fffffff00969e254: cmp w9, w23
fffffff00969e258: b.cc 0xfffffff00969e318
fffffff00969e25c: mov w24, #0x0
fffffff00969e260: mov w25, #0x0
fffffff00969e264: ldr wzr, [x8]
fffffff00969e268: str wzr, [sp, #60]
fffffff00969e26c: str w20, [sp, #52]
fffffff00969e270: strh w23, [sp, #56]
fffffff00969e274: strh w24, [sp, #58]
fffffff00969e278: and w8, w25, #0xff
fffffff00969e27c: strh w8, [sp, #60]
fffffff00969e280: stp xzr, xzr, [sp, #32]
fffffff00969e284: add x2, sp, #0x34
fffffff00969e288: add x4, sp, #0x20
fffffff00969e28c: mov w1, #0x8119
fffffff00969e290: mov w3, #0xc
fffffff00969e294: mov w5, #0x10
fffffff00969e298: bl 0xfffffff0096a3790
fffffff00969e29c: cbnz w0, 0xfffffff00969e340
fffffff00969e2a0: strh w23, [x22]
fffffff00969e2a4: strb w24, [x22, #2]
fffffff00969e2a8: strb w25, [x22, #3]
fffffff00969e2ac: ldr q0, [sp, #32]
fffffff00969e2b0: stur q0, [x22, #8]
fffffff00969e2b4: add x22, x22, #0x18
fffffff00969e2b8: ldr x0, [x19, #3152]
fffffff00969e2bc: add x8, x0, #0x20
fffffff00969e2c0: cmp x21, w21, sxtw
fffffff00969e2c4: add x9, x8, w21, sxtw
fffffff00969e2c8: add x16, x8, x21
fffffff00969e2cc: movk x16, #0x2bad, lsl #48
fffffff00969e2d0: csel x9, x9, x16, eq
fffffff00969e2d4: add w25, w25, #0x1
fffffff00969e2d8: and w10, w25, #0xff
fffffff00969e2dc: ldr x8, [x9]
fffffff00969e2e0: ldr w9, [x8]
fffffff00969e2e4: ubfx w9, w9, #20, #3
fffffff00969e2e8: lsr w9, w10, w9
fffffff00969e2ec: cbz w9, 0xfffffff00969e268
fffffff00969e2f0: and w9, w24, #0xffff
fffffff00969e2f4: add w24, w24, #0x1
fffffff00969e2f8: cmp w9, #0x7
fffffff00969e2fc: b.cc 0xfffffff00969e260
fffffff00969e300: add w23, w23, #0x1
fffffff00969e304: ldr w9, [x8]
fffffff00969e308: and w9, w9, #0xfff
fffffff00969e30c: ldr wzr, [x8]
fffffff00969e310: cmp w9, w23, uxth
fffffff00969e314: b.cs 0xfffffff00969e25c
fffffff00969e318: ldp x29, x30, [sp, #128]
fffffff00969e31c: ldp x20, x19, [sp, #112]
fffffff00969e320: ldp x22, x21, [sp, #96]
fffffff00969e324: ldp x24, x23, [sp, #80]
fffffff00969e328: ldp x26, x25, [sp, #64]
fffffff00969e32c: add sp, sp, #0x90
fffffff00969e330: retab
fffffff00969e334: ldr x8, [x19, #3120]
fffffff00969e338: mov w9, #0x123e
fffffff00969e33c: b 0xfffffff00969e348
fffffff00969e340: ldr x8, [x19, #3120]
fffffff00969e344: mov w9, #0x125b
fffffff00969e348: adrp x10, 0xfffffff0077b2000
fffffff00969e34c: add x10, x10, #0xfbc
fffffff00969e350: stp x10, x9, [sp, #8]
fffffff00969e354: str x8, [sp]
fffffff00969e358: adrp x0, 0xfffffff0077b2000
fffffff00969e35c: add x0, x0, #0xfa1
fffffff00969e360: bl 0xfffffff0096a3770
fffffff00969e364: bti c
fffffff00969e368: pacibsp
fffffff00969e36c: sub sp, sp, #0x80
fffffff00969e370: stp x28, x27, [sp, #32]
fffffff00969e374: stp x26, x25, [sp, #48]
fffffff00969e378: stp x24, x23, [sp, #64]
fffffff00969e37c: stp x22, x21, [sp, #80]
fffffff00969e380: stp x20, x19, [sp, #96]
fffffff00969e384: stp x29, x30, [sp, #112]
fffffff00969e388: add x29, sp, #0x70
fffffff00969e38c: mov w8, #0x16a8
fffffff00969e390: add x8, x0, x8
fffffff00969e394: ubfiz x9, x1, #5, #32
fffffff00969e398: cmp x9, w9, sxtw
fffffff00969e39c: add x20, x8, w9, sxtw
fffffff00969e3a0: add x16, x8, x9
fffffff00969e3a4: movk x16, #0x2bad, lsl #48
fffffff00969e3a8: csel x20, x20, x16, eq
fffffff00969e3ac: ldr x21, [x20, #16]
fffffff00969e3b0: cbz x21, 0xfffffff00969e4b0
fffffff00969e3b4: ldr w8, [x20, #28]
fffffff00969e3b8: cbz w8, 0xfffffff00969e4b0
fffffff00969e3bc: mov x19, x0
fffffff00969e3c0: mov w22, #0x0
fffffff00969e3c4: mov w24, #0x0
fffffff00969e3c8: ldr w23, [x20, #24]
fffffff00969e3cc: lsl x8, x23, #7
fffffff00969e3d0: sub x8, x8, x23, lsl #4
fffffff00969e3d4: orr x25, x8, #0x8
fffffff00969e3d8: stp w23, w22, [sp, #24]
fffffff00969e3dc: ldr x0, [x19, #3152]
fffffff00969e3e0: add x2, sp, #0x18
fffffff00969e3e4: mov w1, #0x811a
fffffff00969e3e8: mov w3, #0x8
fffffff00969e3ec: mov x4, #0x0
fffffff00969e3f0: mov x5, #0x0
fffffff00969e3f4: bl 0xfffffff0096a3790
fffffff00969e3f8: cbnz w0, 0xfffffff00969e4f4
fffffff00969e3fc: mov x26, #0x0
fffffff00969e400: mov w27, w24
fffffff00969e404: add w24, w24, #0x800
fffffff00969e408: mov w28, #0x2000
fffffff00969e40c: ldr w8, [x20, #28]
fffffff00969e410: cmp x27, x8
fffffff00969e414: b.cs 0xfffffff00969e4a0
fffffff00969e418: mov x0, x19
fffffff00969e41c: bl 0xfffffff009698fa4
fffffff00969e420: cmp w0, #0x100
fffffff00969e424: b.eq 0xfffffff00969e438
fffffff00969e428: mov x0, x19
fffffff00969e42c: bl 0xfffffff009698fa4
fffffff00969e430: cmp w0, #0x101
fffffff00969e434: b.ne 0xfffffff00969e4d0
fffffff00969e438: ldr x8, [x19, #3152]
fffffff00969e43c: add x8, x8, #0x20
fffffff00969e440: cmp x25, w25, sxtw
fffffff00969e444: add x9, x8, w25, sxtw
fffffff00969e448: add x16, x8, x25
fffffff00969e44c: movk x16, #0x2bad, lsl #48
fffffff00969e450: csel x9, x9, x16, eq
fffffff00969e454: lsl x8, x26, #2
fffffff00969e458: ldr x9, [x9]
fffffff00969e45c: orr x8, x8, #0x2000
fffffff00969e460: ldr w8, [x9, x8]
fffffff00969e464: ldr x9, [x21, #8]
fffffff00969e468: lsl x10, x27, #2
fffffff00969e46c: cmp x10, w10, sxtw
fffffff00969e470: add x11, x9, w10, sxtw
fffffff00969e474: add x16, x9, x10
fffffff00969e478: movk x16, #0x2bad, lsl #48
fffffff00969e47c: csel x11, x11, x16, eq
fffffff00969e480: add x27, x27, #0x1
fffffff00969e484: str w8, [x11]
fffffff00969e488: add x28, x28, #0x4
fffffff00969e48c: add x26, x26, #0x1
fffffff00969e490: cmp x28, #0x4, lsl #12
fffffff00969e494: b.ne 0xfffffff00969e40c
fffffff00969e498: ldr w8, [x20, #28]
fffffff00969e49c: b 0xfffffff00969e4a4
fffffff00969e4a0: mov x24, x27
fffffff00969e4a4: add w22, w22, #0x1
fffffff00969e4a8: cmp w24, w8
fffffff00969e4ac: b.cc 0xfffffff00969e3d8
fffffff00969e4b0: ldp x29, x30, [sp, #112]
fffffff00969e4b4: ldp x20, x19, [sp, #96]
fffffff00969e4b8: ldp x22, x21, [sp, #80]
fffffff00969e4bc: ldp x24, x23, [sp, #64]
fffffff00969e4c0: ldp x26, x25, [sp, #48]
fffffff00969e4c4: ldp x28, x27, [sp, #32]
fffffff00969e4c8: add sp, sp, #0x80
fffffff00969e4cc: retab
fffffff00969e4d0: ldr x8, [x19, #3120]
fffffff00969e4d4: mov w9, #0x4c8
fffffff00969e4d8: adrp x10, 0xfffffff0077b5000
fffffff00969e4dc: add x10, x10, #0x59f
fffffff00969e4e0: stp x10, x9, [sp, #8]
fffffff00969e4e4: str x8, [sp]
fffffff00969e4e8: adrp x0, 0xfffffff0077b2000
fffffff00969e4ec: add x0, x0, #0xfa1
fffffff00969e4f0: bl 0xfffffff0096a3770
fffffff00969e4f4: ldr x8, [x19, #3120]
fffffff00969e4f8: mov w9, #0x148c
fffffff00969e4fc: adrp x10, 0xfffffff0077b2000
fffffff00969e500: add x10, x10, #0xfbc
fffffff00969e504: b 0xfffffff00969e4e0
fffffff00969e508: bti c
fffffff00969e50c: pacibsp
fffffff00969e510: sub sp, sp, #0xb0
fffffff00969e514: stp x28, x27, [sp, #80]
fffffff00969e518: stp x26, x25, [sp, #96]
fffffff00969e51c: stp x24, x23, [sp, #112]
fffffff00969e520: stp x22, x21, [sp, #128]
fffffff00969e524: stp x20, x19, [sp, #144]
fffffff00969e528: stp x29, x30, [sp, #160]
fffffff00969e52c: add x29, sp, #0xa0
fffffff00969e530: mov x19, x0
fffffff00969e534: adrp x8, 0xfffffff008099000
fffffff00969e538: ldr x8, [x8, #1560]
fffffff00969e53c: ldr x8, [x8]
fffffff00969e540: str x8, [sp, #72]
fffffff00969e544: movi v0.2d, #0x0
fffffff00969e548: stp q0, q0, [sp, #32]
fffffff00969e54c: ldr w8, [x0, #5796]
fffffff00969e550: cbz w8, 0xfffffff00969e59c
fffffff00969e554: mov x9, #0x0
fffffff00969e558: mov w10, #0x16a8
fffffff00969e55c: add x10, x19, x10
fffffff00969e560: add x11, sp, #0x20
fffffff00969e564: add x13, x10, x9, lsl #5
fffffff00969e568: eor x16, x10, x13
fffffff00969e56c: tst x16, #0xffc0000000000000
fffffff00969e570: b.eq 0xfffffff00969e578
fffffff00969e574: movk x13, #0xc8a2, lsl #48
fffffff00969e578: ldr x12, [x13, #16]
fffffff00969e57c: cbz x12, 0xfffffff00969e590
fffffff00969e580: ldr w13, [x13, #28]
fffffff00969e584: cbz w13, 0xfffffff00969e590
fffffff00969e588: ldr x12, [x12, #8]
fffffff00969e58c: str x12, [x11, x9, lsl #3]
fffffff00969e590: add x9, x9, #0x1
fffffff00969e594: subs x8, x8, #0x1
fffffff00969e598: b.ne 0xfffffff00969e564
fffffff00969e59c: ldr x0, [x19, #3152]
fffffff00969e5a0: ldr w8, [x0, #2776]
fffffff00969e5a4: cbz w8, 0xfffffff00969e738
fffffff00969e5a8: mov x20, #0x0
fffffff00969e5ac: mov w8, #0x16a8
fffffff00969e5b0: add x21, x19, x8
fffffff00969e5b4: add x22, sp, #0x20
fffffff00969e5b8: str w20, [sp, #28]
fffffff00969e5bc: add x2, sp, #0x1c
fffffff00969e5c0: mov w1, #0x811b
fffffff00969e5c4: mov w3, #0x4
fffffff00969e5c8: mov x4, #0x0
fffffff00969e5cc: mov x5, #0x0
fffffff00969e5d0: bl 0xfffffff0096a3790
fffffff00969e5d4: cbnz w0, 0xfffffff00969e7b8
fffffff00969e5d8: ldr w8, [x19, #5796]
fffffff00969e5dc: cbz w8, 0xfffffff00969e724
fffffff00969e5e0: mov x23, #0x0
fffffff00969e5e4: lsl x24, x20, #4
fffffff00969e5e8: ldr x25, [x22, x23, lsl #3]
fffffff00969e5ec: cbz x25, 0xfffffff00969e718
fffffff00969e5f0: add x9, x21, x23, lsl #5
fffffff00969e5f4: eor x16, x21, x9
fffffff00969e5f8: tst x16, #0xffc0000000000000
fffffff00969e5fc: b.eq 0xfffffff00969e604
fffffff00969e600: movk x9, #0xc8a2, lsl #48
fffffff00969e604: ldr w10, [x9, #28]
fffffff00969e608: cmp x20, x10
fffffff00969e60c: b.cs 0xfffffff00969e718
fffffff00969e610: ldr w26, [x9, #24]
fffffff00969e614: mov x0, x19
fffffff00969e618: bl 0xfffffff009698fa4
fffffff00969e61c: cmp w0, #0x1ff
fffffff00969e620: b.ls 0xfffffff00969e788
fffffff00969e624: ldr x8, [x19, #3152]
fffffff00969e628: add x8, x8, #0x20
fffffff00969e62c: lsl x9, x26, #7
fffffff00969e630: sub x9, x9, x26, lsl #4
fffffff00969e634: orr x26, x9, #0x8
fffffff00969e638: cmp x26, w26, sxtw
fffffff00969e63c: add x9, x8, w26, sxtw
fffffff00969e640: add x16, x8, x26
fffffff00969e644: movk x16, #0x2bad, lsl #48
fffffff00969e648: csel x9, x9, x16, eq
fffffff00969e64c: ldr x8, [x9]
fffffff00969e650: ldr w27, [x8, #140]
fffffff00969e654: mov x0, x19
fffffff00969e658: bl 0xfffffff009698fa4
fffffff00969e65c: cmp w0, #0x1ff
fffffff00969e660: b.ls 0xfffffff00969e794
fffffff00969e664: ldr x8, [x19, #3152]
fffffff00969e668: add x8, x8, #0x20
fffffff00969e66c: cmp x26, w26, sxtw
fffffff00969e670: add x9, x8, w26, sxtw
fffffff00969e674: add x16, x8, x26
fffffff00969e678: movk x16, #0x2bad, lsl #48
fffffff00969e67c: csel x9, x9, x16, eq
fffffff00969e680: ldr x8, [x9]
fffffff00969e684: ldr w8, [x8, #136]
fffffff00969e688: orr x8, x8, x27, lsl #32
fffffff00969e68c: str x8, [x25, x24]
fffffff00969e690: mov x0, x19
fffffff00969e694: bl 0xfffffff009698fa4
fffffff00969e698: cmp w0, #0x1ff
fffffff00969e69c: b.ls 0xfffffff00969e770
fffffff00969e6a0: ldr x8, [x19, #3152]
fffffff00969e6a4: add x8, x8, #0x20
fffffff00969e6a8: cmp x26, w26, sxtw
fffffff00969e6ac: add x9, x8, w26, sxtw
fffffff00969e6b0: add x16, x8, x26
fffffff00969e6b4: movk x16, #0x2bad, lsl #48
fffffff00969e6b8: csel x9, x9, x16, eq
fffffff00969e6bc: ldr x8, [x9]
fffffff00969e6c0: ldr w27, [x8, #148]
fffffff00969e6c4: mov x0, x19
fffffff00969e6c8: bl 0xfffffff009698fa4
fffffff00969e6cc: cmp w0, #0x1ff
fffffff00969e6d0: b.ls 0xfffffff00969e77c
fffffff00969e6d4: ldr x8, [x19, #3152]
fffffff00969e6d8: add x8, x8, #0x20
fffffff00969e6dc: cmp x26, w26, sxtw
fffffff00969e6e0: add x9, x8, w26, sxtw
fffffff00969e6e4: add x16, x8, x26
fffffff00969e6e8: movk x16, #0x2bad, lsl #48
fffffff00969e6ec: csel x9, x9, x16, eq
fffffff00969e6f0: ldr x8, [x9]
fffffff00969e6f4: ldr w8, [x8, #144]
fffffff00969e6f8: orr x8, x8, x27, lsl #32
fffffff00969e6fc: add x9, x25, x20, lsl #4
fffffff00969e700: eor x16, x25, x9
fffffff00969e704: tst x16, #0xffc0000000000000
fffffff00969e708: b.eq 0xfffffff00969e710
fffffff00969e70c: movk x9, #0xc8a2, lsl #48
fffffff00969e710: str x8, [x9, #8]
fffffff00969e714: ldr w8, [x19, #5796]
fffffff00969e718: add x23, x23, #0x1
fffffff00969e71c: cmp x23, x8
fffffff00969e720: b.cc 0xfffffff00969e5e8
fffffff00969e724: add x20, x20, #0x1
fffffff00969e728: ldr x0, [x19, #3152]
fffffff00969e72c: ldr w8, [x0, #2776]
fffffff00969e730: cmp x20, x8
fffffff00969e734: b.cc 0xfffffff00969e5b8
fffffff00969e738: ldr x8, [sp, #72]
fffffff00969e73c: adrp x9, 0xfffffff008099000
fffffff00969e740: ldr x9, [x9, #1560]
fffffff00969e744: ldr x9, [x9]
fffffff00969e748: cmp x9, x8
fffffff00969e74c: b.ne 0xfffffff00969e7cc
fffffff00969e750: ldp x29, x30, [sp, #160]
fffffff00969e754: ldp x20, x19, [sp, #144]
fffffff00969e758: ldp x22, x21, [sp, #128]
fffffff00969e75c: ldp x24, x23, [sp, #112]
fffffff00969e760: ldp x26, x25, [sp, #96]
fffffff00969e764: ldp x28, x27, [sp, #80]
fffffff00969e768: add sp, sp, #0xb0
fffffff00969e76c: retab
fffffff00969e770: ldr x8, [x19, #3120]
fffffff00969e774: mov w9, #0x4b9
fffffff00969e778: b 0xfffffff00969e79c
fffffff00969e77c: ldr x8, [x19, #3120]
fffffff00969e780: mov w9, #0x4b8
fffffff00969e784: b 0xfffffff00969e79c
fffffff00969e788: ldr x8, [x19, #3120]
fffffff00969e78c: mov w9, #0x4b7
fffffff00969e790: b 0xfffffff00969e79c
fffffff00969e794: ldr x8, [x19, #3120]
fffffff00969e798: mov w9, #0x4b6
fffffff00969e79c: adrp x10, 0xfffffff0077b5000
fffffff00969e7a0: add x10, x10, #0x59f
fffffff00969e7a4: stp x10, x9, [sp, #8]
fffffff00969e7a8: str x8, [sp]
fffffff00969e7ac: adrp x0, 0xfffffff0077b2000
fffffff00969e7b0: add x0, x0, #0xfa1
fffffff00969e7b4: bl 0xfffffff0096a3770
fffffff00969e7b8: ldr x8, [x19, #3120]
fffffff00969e7bc: mov w9, #0x14a6
fffffff00969e7c0: adrp x10, 0xfffffff0077b2000
fffffff00969e7c4: add x10, x10, #0xfbc
fffffff00969e7c8: b 0xfffffff00969e7a4
fffffff00969e7cc: bl 0xfffffff0096a3720
fffffff00969e7d0: bti c
fffffff00969e7d4: pacibsp
fffffff00969e7d8: sub sp, sp, #0x90
fffffff00969e7dc: stp x28, x27, [sp, #48]
fffffff00969e7e0: stp x26, x25, [sp, #64]
fffffff00969e7e4: stp x24, x23, [sp, #80]
fffffff00969e7e8: stp x22, x21, [sp, #96]
fffffff00969e7ec: stp x20, x19, [sp, #112]
fffffff00969e7f0: stp x29, x30, [sp, #128]
fffffff00969e7f4: add x29, sp, #0x80
fffffff00969e7f8: mov x20, x1
fffffff00969e7fc: mov x19, x0
fffffff00969e800: mov w8, #0x14e0
fffffff00969e804: add x8, x0, x8
fffffff00969e808: mov w9, #0x70
fffffff00969e80c: umull x9, w1, w9
fffffff00969e810: add x9, x9, #0x10
fffffff00969e814: cmp x9, w9, sxtw
fffffff00969e818: add x10, x8, w9, sxtw
fffffff00969e81c: add x16, x8, x9
fffffff00969e820: movk x16, #0x2bad, lsl #48
fffffff00969e824: csel x10, x10, x16, eq
fffffff00969e828: ldr x23, [x10]
fffffff00969e82c: ldr w10, [x0, #5796]
fffffff00969e830: cbz w10, 0xfffffff00969e870
fffffff00969e834: mov x8, #0x0
fffffff00969e838: mov w9, #0x16a8
fffffff00969e83c: add x9, x19, x9
fffffff00969e840: sub x10, x10, #0x1
fffffff00969e844: mov w11, #0x18
fffffff00969e848: orr x12, x11, x8, lsl #5
fffffff00969e84c: ldr w12, [x9, x12]
fffffff00969e850: cmp w12, w20
fffffff00969e854: cset w27, eq
fffffff00969e858: ccmp x10, #0x0, #0x4, ne
fffffff00969e85c: sub x10, x10, #0x1
fffffff00969e860: add x8, x8, #0x1
fffffff00969e864: b.ne 0xfffffff00969e848
fffffff00969e868: cbnz x23, 0xfffffff00969e878
fffffff00969e86c: b 0xfffffff0096a02ec
fffffff00969e870: mov w27, #0x0
fffffff00969e874: cbz x23, 0xfffffff0096a02ec
fffffff00969e878: mov w28, w20
fffffff00969e87c: add x24, x23, #0x4, lsl #12
fffffff00969e880: mov x0, x19
fffffff00969e884: bl 0xfffffff009698fa4
fffffff00969e888: lsl x21, x28, #7
fffffff00969e88c: cmp w0, #0x201
fffffff00969e890: str x21, [sp, #40]
fffffff00969e894: b.hi 0xfffffff00969eb1c
fffffff00969e898: ldr x8, [x19, #3152]
fffffff00969e89c: add x8, x8, #0x20
fffffff00969e8a0: sub x22, x21, x28, lsl #4
fffffff00969e8a4: cmp x22, w22, sxtw
fffffff00969e8a8: add x9, x8, w22, sxtw
fffffff00969e8ac: add x16, x8, x22
fffffff00969e8b0: movk x16, #0x2bad, lsl #48
fffffff00969e8b4: csel x9, x9, x16, eq
fffffff00969e8b8: ldr x8, [x9]
fffffff00969e8bc: ldr w9, [x8, #256]
fffffff00969e8c0: str w9, [x23, #2248]
fffffff00969e8c4: ldr w9, [x8, #260]
fffffff00969e8c8: str w9, [x23, #2252]
fffffff00969e8cc: ldr w9, [x19, #3144]
fffffff00969e8d0: cbz w9, 0xfffffff00969e91c
fffffff00969e8d4: mov x9, #0x0
fffffff00969e8d8: add x10, x23, #0x8d0
fffffff00969e8dc: mov w11, #0x300
fffffff00969e8e0: and x12, x11, #0x3fffffff
fffffff00969e8e4: ldr w12, [x8, x12, lsl #2]
fffffff00969e8e8: lsl x13, x9, #2
fffffff00969e8ec: cmp x13, w13, sxtw
fffffff00969e8f0: add x14, x10, w13, sxtw
fffffff00969e8f4: add x16, x10, x13
fffffff00969e8f8: movk x16, #0x2bad, lsl #48
fffffff00969e8fc: csel x14, x14, x16, eq
fffffff00969e900: str w12, [x14]
fffffff00969e904: add x9, x9, #0x1
fffffff00969e908: ldr w12, [x19, #3144]
fffffff00969e90c: sub x13, x11, #0x2ff
fffffff00969e910: add x11, x11, #0x1
fffffff00969e914: cmp x13, x12
fffffff00969e918: b.cc 0xfffffff00969e8e0
fffffff00969e91c: mov x9, #0x0
fffffff00969e920: ldr w10, [x8, #352]
fffffff00969e924: str w10, [x23, #2288]
fffffff00969e928: ldr w10, [x8, #356]
fffffff00969e92c: str w10, [x23, #2292]
fffffff00969e930: ldr w10, [x8, #368]
fffffff00969e934: str w10, [x23, #2296]
fffffff00969e938: ldr w10, [x8, #372]
fffffff00969e93c: str w10, [x23, #2300]
fffffff00969e940: add x10, x23, #0x900
fffffff00969e944: mov w11, #0x4
fffffff00969e948: lsl x12, x9, #2
fffffff00969e94c: orr x12, x12, #0x180
fffffff00969e950: ldr w12, [x8, x12]
fffffff00969e954: str w12, [x10, x9, lsl #2]
fffffff00969e958: add x9, x9, #0x1
fffffff00969e95c: subs x11, x11, #0x1
fffffff00969e960: b.ne 0xfffffff00969e948
fffffff00969e964: mov x9, #0x0
fffffff00969e968: add x10, x23, #0x910
fffffff00969e96c: mov w11, #0x8
fffffff00969e970: mov w12, #0x1a0
fffffff00969e974: orr x13, x12, x9, lsl #2
fffffff00969e978: ldr w13, [x8, x13]
fffffff00969e97c: str w13, [x10, x9, lsl #2]
fffffff00969e980: add x9, x9, #0x1
fffffff00969e984: subs x11, x11, #0x1
fffffff00969e988: b.ne 0xfffffff00969e974
fffffff00969e98c: ldr w9, [x19, #3144]
fffffff00969e990: cbz w9, 0xfffffff00969e9f8
fffffff00969e994: mov x21, #0x0
fffffff00969e998: add x25, x23, #0x930
fffffff00969e99c: mov x0, x19
fffffff00969e9a0: mov x1, x20
fffffff00969e9a4: mov x2, x21
fffffff00969e9a8: bl 0xfffffff00969c2ac
fffffff00969e9ac: lsl x8, x21, #2
fffffff00969e9b0: cmp x8, w8, sxtw
fffffff00969e9b4: add x9, x25, w8, sxtw
fffffff00969e9b8: add x16, x25, x8
fffffff00969e9bc: movk x16, #0x2bad, lsl #48
fffffff00969e9c0: csel x9, x9, x16, eq
fffffff00969e9c4: str w0, [x9]
fffffff00969e9c8: add x21, x21, #0x1
fffffff00969e9cc: ldr w8, [x19, #3144]
fffffff00969e9d0: cmp x21, x8
fffffff00969e9d4: b.cc 0xfffffff00969e99c
fffffff00969e9d8: ldr x8, [x19, #3152]
fffffff00969e9dc: add x8, x8, #0x20
fffffff00969e9e0: cmp x22, w22, sxtw
fffffff00969e9e4: add x9, x8, w22, sxtw
fffffff00969e9e8: add x16, x8, x22
fffffff00969e9ec: movk x16, #0x2bad, lsl #48
fffffff00969e9f0: csel x9, x9, x16, eq
fffffff00969e9f4: ldr x8, [x9]
fffffff00969e9f8: mov x9, #0x0
fffffff00969e9fc: ldr w10, [x8, #552]
fffffff00969ea00: str w10, [x24, #436]
fffffff00969ea04: ldr w10, [x8, #556]
fffffff00969ea08: str w10, [x24, #440]
fffffff00969ea0c: mov w10, #0x41bc
fffffff00969ea10: add x10, x23, x10
fffffff00969ea14: mov w11, #0x4
fffffff00969ea18: mov w12, #0x230
fffffff00969ea1c: orr x13, x12, x9, lsl #2
fffffff00969ea20: ldr w13, [x8, x13]
fffffff00969ea24: str w13, [x10, x9, lsl #2]
fffffff00969ea28: add x9, x9, #0x1
fffffff00969ea2c: subs x11, x11, #0x1
fffffff00969ea30: b.ne 0xfffffff00969ea1c
fffffff00969ea34: ldr w9, [x8, #1792]
fffffff00969ea38: str w9, [x24, #460]
fffffff00969ea3c: ldr w9, [x8, #1796]
fffffff00969ea40: str w9, [x24, #464]
fffffff00969ea44: ldr w9, [x19, #3144]
fffffff00969ea48: cbz w9, 0xfffffff00969eab4
fffffff00969ea4c: mov x21, #0x0
fffffff00969ea50: mov w8, #0x41d4
fffffff00969ea54: add x25, x23, x8
fffffff00969ea58: mov x0, x19
fffffff00969ea5c: mov x1, x20
fffffff00969ea60: mov x2, x21
fffffff00969ea64: bl 0xfffffff0096a29cc
fffffff00969ea68: lsl x8, x21, #2
fffffff00969ea6c: cmp x8, w8, sxtw
fffffff00969ea70: add x9, x25, w8, sxtw
fffffff00969ea74: add x16, x25, x8
fffffff00969ea78: movk x16, #0x2bad, lsl #48
fffffff00969ea7c: csel x9, x9, x16, eq
fffffff00969ea80: str w0, [x9]
fffffff00969ea84: add x21, x21, #0x1
fffffff00969ea88: ldr w8, [x19, #3144]
fffffff00969ea8c: cmp x21, x8
fffffff00969ea90: b.cc 0xfffffff00969ea58
fffffff00969ea94: ldr x8, [x19, #3152]
fffffff00969ea98: add x8, x8, #0x20
fffffff00969ea9c: cmp x22, w22, sxtw
fffffff00969eaa0: add x9, x8, w22, sxtw
fffffff00969eaa4: add x16, x8, x22
fffffff00969eaa8: movk x16, #0x2bad, lsl #48
fffffff00969eaac: csel x9, x9, x16, eq
fffffff00969eab0: ldr x8, [x9]
fffffff00969eab4: ldr w9, [x8, #1888]
fffffff00969eab8: str w9, [x24, #500]
fffffff00969eabc: ldr w9, [x8, #1892]
fffffff00969eac0: str w9, [x24, #504]
fffffff00969eac4: ldr w9, [x8, #1896]
fffffff00969eac8: str w9, [x24, #508]
fffffff00969eacc: ldr w9, [x8, #1904]
fffffff00969ead0: str w9, [x24, #512]
fffffff00969ead4: ldr w9, [x8, #1908]
fffffff00969ead8: str w9, [x24, #516]
fffffff00969eadc: ldr w8, [x8, #1912]
fffffff00969eae0: str w8, [x24, #520]
fffffff00969eae4: mov x0, x19
fffffff00969eae8: bl 0xfffffff009698fa4
fffffff00969eaec: cmp w0, #0x200
fffffff00969eaf0: b.cc 0xfffffff00969ece4
fffffff00969eaf4: ldr x8, [x19, #3152]
fffffff00969eaf8: add x8, x8, #0x20
fffffff00969eafc: cmp x22, w22, sxtw
fffffff00969eb00: add x9, x8, w22, sxtw
fffffff00969eb04: add x16, x8, x22
fffffff00969eb08: movk x16, #0x2bad, lsl #48
fffffff00969eb0c: csel x9, x9, x16, eq
fffffff00969eb10: ldr x8, [x9]
fffffff00969eb14: ldr w8, [x8, #1920]
fffffff00969eb18: b 0xfffffff00969ece8
fffffff00969eb1c: mov x0, x19
fffffff00969eb20: bl 0xfffffff009698fa4
fffffff00969eb24: cmp w0, #0x202
fffffff00969eb28: b.eq 0xfffffff00969eb3c
fffffff00969eb2c: mov x0, x19
fffffff00969eb30: bl 0xfffffff009698fa4
fffffff00969eb34: cmp w0, #0x203
fffffff00969eb38: b.ne 0xfffffff0096a0038
fffffff00969eb3c: str x28, [sp, #32]
fffffff00969eb40: ldr x8, [x19, #3152]
fffffff00969eb44: ldr w8, [x8, #2788]
fffffff00969eb48: cbz w8, 0xfffffff00969ec9c
fffffff00969eb4c: mov x21, #0x0
fffffff00969eb50: add x22, x23, #0x950
fffffff00969eb54: mov x0, x19
fffffff00969eb58: mov x1, x20
fffffff00969eb5c: mov x2, x21
fffffff00969eb60: bl 0xfffffff00969ddc8
fffffff00969eb64: lsl x8, x21, #2
fffffff00969eb68: cmp x8, w8, sxtw
fffffff00969eb6c: add x9, x22, w8, sxtw
fffffff00969eb70: add x16, x22, x8
fffffff00969eb74: movk x16, #0x2bad, lsl #48
fffffff00969eb78: csel x9, x9, x16, eq
fffffff00969eb7c: str w0, [x9]
fffffff00969eb80: add x21, x21, #0x1
fffffff00969eb84: ldr x8, [x19, #3152]
fffffff00969eb88: ldr w8, [x8, #2788]
fffffff00969eb8c: cmp x21, x8
fffffff00969eb90: b.cc 0xfffffff00969eb54
fffffff00969eb94: cbz w8, 0xfffffff00969ec9c
fffffff00969eb98: mov x22, #0x0
fffffff00969eb9c: add x28, x23, #0x970
fffffff00969eba0: mov w26, #0x1008
fffffff00969eba4: ldp x8, x9, [sp, #32]
fffffff00969eba8: sub x21, x9, x8, lsl #4
fffffff00969ebac: mov x0, x19
fffffff00969ebb0: bl 0xfffffff009698fa4
fffffff00969ebb4: ldr x8, [x19, #3152]
fffffff00969ebb8: cmp w0, #0x202
fffffff00969ebbc: b.cc 0xfffffff00969ebe8
fffffff00969ebc0: add x9, x8, #0x20
fffffff00969ebc4: cmp x21, w21, sxtw
fffffff00969ebc8: add x10, x9, w21, sxtw
fffffff00969ebcc: add x16, x9, x21
fffffff00969ebd0: movk x16, #0x2bad, lsl #48
fffffff00969ebd4: csel x10, x10, x16, eq
fffffff00969ebd8: ldr x9, [x10]
fffffff00969ebdc: and x10, x26, #0x3fffffff
fffffff00969ebe0: ldr w9, [x9, x10, lsl #2]
fffffff00969ebe4: b 0xfffffff00969ebec
fffffff00969ebe8: mov w9, #0x0
fffffff00969ebec: lsl x10, x22, #2
fffffff00969ebf0: cmp x10, w10, sxtw
fffffff00969ebf4: add x11, x28, w10, sxtw
fffffff00969ebf8: add x16, x28, x10
fffffff00969ebfc: movk x16, #0x2bad, lsl #48
fffffff00969ec00: csel x11, x11, x16, eq
fffffff00969ec04: str w9, [x11]
fffffff00969ec08: add x22, x22, #0x1
fffffff00969ec0c: ldr w8, [x8, #2788]
fffffff00969ec10: add x26, x26, #0x1
fffffff00969ec14: cmp x22, x8
fffffff00969ec18: b.cc 0xfffffff00969ebac
fffffff00969ec1c: cbz w8, 0xfffffff00969ec9c
fffffff00969ec20: mov x22, #0x0
fffffff00969ec24: add x28, x23, #0x990
fffffff00969ec28: mov w26, #0x1010
fffffff00969ec2c: mov x0, x19
fffffff00969ec30: bl 0xfffffff009698fa4
fffffff00969ec34: ldr x8, [x19, #3152]
fffffff00969ec38: cmp w0, #0x202
fffffff00969ec3c: b.cc 0xfffffff00969ec68
fffffff00969ec40: add x9, x8, #0x20
fffffff00969ec44: cmp x21, w21, sxtw
fffffff00969ec48: add x10, x9, w21, sxtw
fffffff00969ec4c: add x16, x9, x21
fffffff00969ec50: movk x16, #0x2bad, lsl #48
fffffff00969ec54: csel x10, x10, x16, eq
fffffff00969ec58: ldr x9, [x10]
fffffff00969ec5c: and x10, x26, #0x3fffffff
fffffff00969ec60: ldr w9, [x9, x10, lsl #2]
fffffff00969ec64: b 0xfffffff00969ec6c
fffffff00969ec68: mov w9, #0x0
fffffff00969ec6c: lsl x10, x22, #2
fffffff00969ec70: cmp x10, w10, sxtw
fffffff00969ec74: add x11, x28, w10, sxtw
fffffff00969ec78: add x16, x28, x10
fffffff00969ec7c: movk x16, #0x2bad, lsl #48
fffffff00969ec80: csel x11, x11, x16, eq
fffffff00969ec84: str w9, [x11]
fffffff00969ec88: add x22, x22, #0x1
fffffff00969ec8c: ldr w8, [x8, #2788]
fffffff00969ec90: add x26, x26, #0x1
fffffff00969ec94: cmp x22, x8
fffffff00969ec98: b.cc 0xfffffff00969ec2c
fffffff00969ec9c: mov x0, x19
fffffff00969eca0: bl 0xfffffff009698fa4
fffffff00969eca4: cmp w0, #0x202
fffffff00969eca8: b.cc 0xfffffff00969f3bc
fffffff00969ecac: ldr x8, [x19, #3152]
fffffff00969ecb0: add x8, x8, #0x20
fffffff00969ecb4: ldp x28, x9, [sp, #32]
fffffff00969ecb8: sub x9, x9, x28, lsl #4
fffffff00969ecbc: cmp x9, w9, sxtw
fffffff00969ecc0: add x10, x8, w9, sxtw
fffffff00969ecc4: add x16, x8, x9
fffffff00969ecc8: movk x16, #0x2bad, lsl #48
fffffff00969eccc: csel x10, x10, x16, eq
fffffff00969ecd0: ldr x8, [x10]
fffffff00969ecd4: mov w9, #0x4060
fffffff00969ecd8: add x8, x8, x9
fffffff00969ecdc: ldr w8, [x8]
fffffff00969ece0: b 0xfffffff00969f3c4
fffffff00969ece4: mov w8, #0x0
fffffff00969ece8: str w8, [x24, #524]
fffffff00969ecec: mov x0, x19
fffffff00969ecf0: bl 0xfffffff009698fa4
fffffff00969ecf4: cmp w0, #0x200
fffffff00969ecf8: b.cc 0xfffffff00969ed24
fffffff00969ecfc: ldr x8, [x19, #3152]
fffffff00969ed00: add x8, x8, #0x20
fffffff00969ed04: cmp x22, w22, sxtw
fffffff00969ed08: add x9, x8, w22, sxtw
fffffff00969ed0c: add x16, x8, x22
fffffff00969ed10: movk x16, #0x2bad, lsl #48
fffffff00969ed14: csel x9, x9, x16, eq
fffffff00969ed18: ldr x8, [x9]
fffffff00969ed1c: ldr w8, [x8, #1924]
fffffff00969ed20: b 0xfffffff00969ed28
fffffff00969ed24: mov w8, #0x0
fffffff00969ed28: str w8, [x24, #528]
fffffff00969ed2c: mov x0, x19
fffffff00969ed30: bl 0xfffffff009698fa4
fffffff00969ed34: ldr x8, [x19, #3152]
fffffff00969ed38: add x8, x8, #0x20
fffffff00969ed3c: cmp x22, w22, sxtw
fffffff00969ed40: add x9, x8, w22, sxtw
fffffff00969ed44: add x16, x8, x22
fffffff00969ed48: movk x16, #0x2bad, lsl #48
fffffff00969ed4c: csel x9, x9, x16, eq
fffffff00969ed50: ldr x8, [x9]
fffffff00969ed54: cmp w0, #0x200
fffffff00969ed58: b.cc 0xfffffff00969ed64
fffffff00969ed5c: ldr w9, [x8, #1928]
fffffff00969ed60: b 0xfffffff00969ed68
fffffff00969ed64: mov w9, #0x0
fffffff00969ed68: str w9, [x24, #532]
fffffff00969ed6c: ldr w9, [x8]
fffffff00969ed70: str w9, [x23]
fffffff00969ed74: ldr w9, [x8, #4]
fffffff00969ed78: str w9, [x23, #4]
fffffff00969ed7c: ldr w9, [x8, #8]
fffffff00969ed80: str w9, [x23, #8]
fffffff00969ed84: ldr w9, [x8, #12]
fffffff00969ed88: str w9, [x23, #12]
fffffff00969ed8c: ldr w8, [x8, #16]
fffffff00969ed90: str w8, [x23, #16]
fffffff00969ed94: mov x0, x19
fffffff00969ed98: bl 0xfffffff009698fa4
fffffff00969ed9c: cmp w0, #0x200
fffffff00969eda0: b.cc 0xfffffff00969edcc
fffffff00969eda4: ldr x8, [x19, #3152]
fffffff00969eda8: add x8, x8, #0x20
fffffff00969edac: cmp x22, w22, sxtw
fffffff00969edb0: add x9, x8, w22, sxtw
fffffff00969edb4: add x16, x8, x22
fffffff00969edb8: movk x16, #0x2bad, lsl #48
fffffff00969edbc: csel x9, x9, x16, eq
fffffff00969edc0: ldr x8, [x9]
fffffff00969edc4: ldr w8, [x8, #20]
fffffff00969edc8: b 0xfffffff00969edd0
fffffff00969edcc: mov w8, #0x0
fffffff00969edd0: str w8, [x23, #20]
fffffff00969edd4: mov x0, x19
fffffff00969edd8: bl 0xfffffff009698fa4
fffffff00969eddc: ldr x8, [x19, #3152]
fffffff00969ede0: add x8, x8, #0x20
fffffff00969ede4: cmp x22, w22, sxtw
fffffff00969ede8: add x9, x8, w22, sxtw
fffffff00969edec: add x16, x8, x22
fffffff00969edf0: movk x16, #0x2bad, lsl #48
fffffff00969edf4: csel x9, x9, x16, eq
fffffff00969edf8: ldr x8, [x9]
fffffff00969edfc: cmp w0, #0x201
fffffff00969ee00: b.cc 0xfffffff00969ee0c
fffffff00969ee04: ldr w9, [x8, #24]
fffffff00969ee08: b 0xfffffff00969ee10
fffffff00969ee0c: mov w9, #0x0
fffffff00969ee10: str w9, [x23, #24]
fffffff00969ee14: ldr w9, [x8, #128]
fffffff00969ee18: str w9, [x23, #28]
fffffff00969ee1c: ldr w9, [x8, #132]
fffffff00969ee20: str w9, [x23, #32]
fffffff00969ee24: ldr w8, [x8, #136]
fffffff00969ee28: str w8, [x23, #36]
fffffff00969ee2c: mov x0, x19
fffffff00969ee30: bl 0xfffffff009698fa4
fffffff00969ee34: ldr x8, [x19, #3152]
fffffff00969ee38: add x8, x8, #0x20
fffffff00969ee3c: cmp x22, w22, sxtw
fffffff00969ee40: add x9, x8, w22, sxtw
fffffff00969ee44: add x16, x8, x22
fffffff00969ee48: movk x16, #0x2bad, lsl #48
fffffff00969ee4c: csel x9, x9, x16, eq
fffffff00969ee50: ldr x8, [x9]
fffffff00969ee54: cmp w0, #0x200
fffffff00969ee58: b.cc 0xfffffff00969ee64
fffffff00969ee5c: ldr w9, [x8, #140]
fffffff00969ee60: b 0xfffffff00969ee68
fffffff00969ee64: mov w9, #0x0
fffffff00969ee68: str w9, [x23, #40]
fffffff00969ee6c: ldr w9, [x8, #144]
fffffff00969ee70: str w9, [x23, #44]
fffffff00969ee74: ldr w8, [x8, #148]
fffffff00969ee78: str w8, [x23, #48]
fffffff00969ee7c: mov x0, x19
fffffff00969ee80: bl 0xfffffff009698fa4
fffffff00969ee84: cmp w0, #0x200
fffffff00969ee88: b.cc 0xfffffff00969eeb4
fffffff00969ee8c: ldr x8, [x19, #3152]
fffffff00969ee90: add x8, x8, #0x20
fffffff00969ee94: cmp x22, w22, sxtw
fffffff00969ee98: add x9, x8, w22, sxtw
fffffff00969ee9c: add x16, x8, x22
fffffff00969eea0: movk x16, #0x2bad, lsl #48
fffffff00969eea4: csel x9, x9, x16, eq
fffffff00969eea8: ldr x8, [x9]
fffffff00969eeac: ldr w8, [x8, #152]
fffffff00969eeb0: b 0xfffffff00969eeb8
fffffff00969eeb4: mov w8, #0x0
fffffff00969eeb8: str w8, [x23, #52]
fffffff00969eebc: mov x0, x19
fffffff00969eec0: bl 0xfffffff009698fa4
fffffff00969eec4: ldr x8, [x19, #3152]
fffffff00969eec8: add x8, x8, #0x20
fffffff00969eecc: cmp x22, w22, sxtw
fffffff00969eed0: add x9, x8, w22, sxtw
fffffff00969eed4: add x16, x8, x22
fffffff00969eed8: movk x16, #0x2bad, lsl #48
fffffff00969eedc: csel x9, x9, x16, eq
fffffff00969eee0: ldr x8, [x9]
fffffff00969eee4: cmp w0, #0x200
fffffff00969eee8: b.cc 0xfffffff00969eef4
fffffff00969eeec: ldr w9, [x8, #160]
fffffff00969eef0: b 0xfffffff00969eef8
fffffff00969eef4: mov w9, #0x0
fffffff00969eef8: str w9, [x23, #56]
fffffff00969eefc: ldr w9, [x8, #512]
fffffff00969ef00: str w9, [x23, #60]
fffffff00969ef04: ldr w9, [x8, #520]
fffffff00969ef08: str w9, [x23, #64]
fffffff00969ef0c: ldr w9, [x8, #524]
fffffff00969ef10: str w9, [x23, #68]
fffffff00969ef14: ldr w9, [x8, #528]
fffffff00969ef18: str w9, [x23, #72]
fffffff00969ef1c: ldr w9, [x8, #536]
fffffff00969ef20: str w9, [x23, #76]
fffffff00969ef24: ldr w9, [x8, #544]
fffffff00969ef28: str w9, [x23, #80]
fffffff00969ef2c: ldr w8, [x8, #548]
fffffff00969ef30: str w8, [x23, #84]
fffffff00969ef34: mov x0, x19
fffffff00969ef38: bl 0xfffffff009698fa4
fffffff00969ef3c: cmp w0, #0x200
fffffff00969ef40: b.cc 0xfffffff00969ef6c
fffffff00969ef44: ldr x8, [x19, #3152]
fffffff00969ef48: add x8, x8, #0x20
fffffff00969ef4c: cmp x22, w22, sxtw
fffffff00969ef50: add x9, x8, w22, sxtw
fffffff00969ef54: add x16, x8, x22
fffffff00969ef58: movk x16, #0x2bad, lsl #48
fffffff00969ef5c: csel x9, x9, x16, eq
fffffff00969ef60: ldr x8, [x9]
fffffff00969ef64: ldr w8, [x8, #768]
fffffff00969ef68: b 0xfffffff00969ef70
fffffff00969ef6c: mov w8, #0x0
fffffff00969ef70: str w8, [x23, #88]
fffffff00969ef74: mov x0, x19
fffffff00969ef78: bl 0xfffffff009698fa4
fffffff00969ef7c: cmp w0, #0x200
fffffff00969ef80: b.cc 0xfffffff00969efac
fffffff00969ef84: ldr x8, [x19, #3152]
fffffff00969ef88: add x8, x8, #0x20
fffffff00969ef8c: cmp x22, w22, sxtw
fffffff00969ef90: add x9, x8, w22, sxtw
fffffff00969ef94: add x16, x8, x22
fffffff00969ef98: movk x16, #0x2bad, lsl #48
fffffff00969ef9c: csel x9, x9, x16, eq
fffffff00969efa0: ldr x8, [x9]
fffffff00969efa4: ldr w8, [x8, #776]
fffffff00969efa8: b 0xfffffff00969efb0
fffffff00969efac: mov w8, #0x0
fffffff00969efb0: str w8, [x23, #92]
fffffff00969efb4: mov x0, x19
fffffff00969efb8: bl 0xfffffff009698fa4
fffffff00969efbc: cmp w0, #0x200
fffffff00969efc0: b.cc 0xfffffff00969efec
fffffff00969efc4: ldr x8, [x19, #3152]
fffffff00969efc8: add x8, x8, #0x20
fffffff00969efcc: cmp x22, w22, sxtw
fffffff00969efd0: add x9, x8, w22, sxtw
fffffff00969efd4: add x16, x8, x22
fffffff00969efd8: movk x16, #0x2bad, lsl #48
fffffff00969efdc: csel x9, x9, x16, eq
fffffff00969efe0: ldr x8, [x9]
fffffff00969efe4: ldr w8, [x8, #784]
fffffff00969efe8: b 0xfffffff00969eff0
fffffff00969efec: mov w8, #0x0
fffffff00969eff0: str w8, [x23, #96]
fffffff00969eff4: mov x0, x19
fffffff00969eff8: bl 0xfffffff009698fa4
fffffff00969effc: cmp w0, #0x200
fffffff00969f000: b.cc 0xfffffff00969f02c
fffffff00969f004: ldr x8, [x19, #3152]
fffffff00969f008: add x8, x8, #0x20
fffffff00969f00c: cmp x22, w22, sxtw
fffffff00969f010: add x9, x8, w22, sxtw
fffffff00969f014: add x16, x8, x22
fffffff00969f018: movk x16, #0x2bad, lsl #48
fffffff00969f01c: csel x9, x9, x16, eq
fffffff00969f020: ldr x8, [x9]
fffffff00969f024: ldr w8, [x8, #792]
fffffff00969f028: b 0xfffffff00969f030
fffffff00969f02c: mov w8, #0x0
fffffff00969f030: str w8, [x23, #100]
fffffff00969f034: mov x0, x19
fffffff00969f038: bl 0xfffffff009698fa4
fffffff00969f03c: cmp w0, #0x200
fffffff00969f040: b.cc 0xfffffff00969f06c
fffffff00969f044: ldr x8, [x19, #3152]
fffffff00969f048: add x8, x8, #0x20
fffffff00969f04c: cmp x22, w22, sxtw
fffffff00969f050: add x9, x8, w22, sxtw
fffffff00969f054: add x16, x8, x22
fffffff00969f058: movk x16, #0x2bad, lsl #48
fffffff00969f05c: csel x9, x9, x16, eq
fffffff00969f060: ldr x8, [x9]
fffffff00969f064: ldr w8, [x8, #800]
fffffff00969f068: b 0xfffffff00969f070
fffffff00969f06c: mov w8, #0x0
fffffff00969f070: str w8, [x23, #104]
fffffff00969f074: mov x0, x19
fffffff00969f078: bl 0xfffffff009698fa4
fffffff00969f07c: cmp w0, #0x200
fffffff00969f080: b.cc 0xfffffff00969f0ac
fffffff00969f084: ldr x8, [x19, #3152]
fffffff00969f088: add x8, x8, #0x20
fffffff00969f08c: cmp x22, w22, sxtw
fffffff00969f090: add x9, x8, w22, sxtw
fffffff00969f094: add x16, x8, x22
fffffff00969f098: movk x16, #0x2bad, lsl #48
fffffff00969f09c: csel x9, x9, x16, eq
fffffff00969f0a0: ldr x8, [x9]
fffffff00969f0a4: ldr w8, [x8, #808]
fffffff00969f0a8: b 0xfffffff00969f0b0
fffffff00969f0ac: mov w8, #0x0
fffffff00969f0b0: str w8, [x23, #108]
fffffff00969f0b4: mov x0, x19
fffffff00969f0b8: bl 0xfffffff009698fa4
fffffff00969f0bc: cmp w0, #0x200
fffffff00969f0c0: b.cc 0xfffffff00969f0ec
fffffff00969f0c4: ldr x8, [x19, #3152]
fffffff00969f0c8: add x8, x8, #0x20
fffffff00969f0cc: cmp x22, w22, sxtw
fffffff00969f0d0: add x9, x8, w22, sxtw
fffffff00969f0d4: add x16, x8, x22
fffffff00969f0d8: movk x16, #0x2bad, lsl #48
fffffff00969f0dc: csel x9, x9, x16, eq
fffffff00969f0e0: ldr x8, [x9]
fffffff00969f0e4: ldr w8, [x8, #816]
fffffff00969f0e8: b 0xfffffff00969f0f0
fffffff00969f0ec: mov w8, #0x0
fffffff00969f0f0: str w8, [x23, #112]
fffffff00969f0f4: mov x0, x19
fffffff00969f0f8: bl 0xfffffff009698fa4
fffffff00969f0fc: cmp w0, #0x200
fffffff00969f100: b.cc 0xfffffff00969f12c
fffffff00969f104: ldr x8, [x19, #3152]
fffffff00969f108: add x8, x8, #0x20
fffffff00969f10c: cmp x22, w22, sxtw
fffffff00969f110: add x9, x8, w22, sxtw
fffffff00969f114: add x16, x8, x22
fffffff00969f118: movk x16, #0x2bad, lsl #48
fffffff00969f11c: csel x9, x9, x16, eq
fffffff00969f120: ldr x8, [x9]
fffffff00969f124: ldr w8, [x8, #824]
fffffff00969f128: b 0xfffffff00969f130
fffffff00969f12c: mov w8, #0x0
fffffff00969f130: str w8, [x23, #116]
fffffff00969f134: mov x0, x19
fffffff00969f138: bl 0xfffffff009698fa4
fffffff00969f13c: cmp w0, #0x200
fffffff00969f140: b.cc 0xfffffff00969f16c
fffffff00969f144: ldr x8, [x19, #3152]
fffffff00969f148: add x8, x8, #0x20
fffffff00969f14c: cmp x22, w22, sxtw
fffffff00969f150: add x9, x8, w22, sxtw
fffffff00969f154: add x16, x8, x22
fffffff00969f158: movk x16, #0x2bad, lsl #48
fffffff00969f15c: csel x9, x9, x16, eq
fffffff00969f160: ldr x8, [x9]
fffffff00969f164: ldr w8, [x8, #832]
fffffff00969f168: b 0xfffffff00969f170
fffffff00969f16c: mov w8, #0x0
fffffff00969f170: str w8, [x23, #120]
fffffff00969f174: mov x0, x19
fffffff00969f178: bl 0xfffffff009698fa4
fffffff00969f17c: cmp w0, #0x200
fffffff00969f180: b.cc 0xfffffff00969f1ac
fffffff00969f184: ldr x8, [x19, #3152]
fffffff00969f188: add x8, x8, #0x20
fffffff00969f18c: cmp x22, w22, sxtw
fffffff00969f190: add x9, x8, w22, sxtw
fffffff00969f194: add x16, x8, x22
fffffff00969f198: movk x16, #0x2bad, lsl #48
fffffff00969f19c: csel x9, x9, x16, eq
fffffff00969f1a0: ldr x8, [x9]
fffffff00969f1a4: ldr w8, [x8, #840]
fffffff00969f1a8: b 0xfffffff00969f1b0
fffffff00969f1ac: mov w8, #0x0
fffffff00969f1b0: str w8, [x23, #124]
fffffff00969f1b4: mov x0, x19
fffffff00969f1b8: bl 0xfffffff009698fa4
fffffff00969f1bc: cmp w0, #0x200
fffffff00969f1c0: b.cc 0xfffffff00969f1ec
fffffff00969f1c4: ldr x8, [x19, #3152]
fffffff00969f1c8: add x8, x8, #0x20
fffffff00969f1cc: cmp x22, w22, sxtw
fffffff00969f1d0: add x9, x8, w22, sxtw
fffffff00969f1d4: add x16, x8, x22
fffffff00969f1d8: movk x16, #0x2bad, lsl #48
fffffff00969f1dc: csel x9, x9, x16, eq
fffffff00969f1e0: ldr x8, [x9]
fffffff00969f1e4: ldr w8, [x8, #848]
fffffff00969f1e8: b 0xfffffff00969f1f0
fffffff00969f1ec: mov w8, #0x0
fffffff00969f1f0: str w8, [x23, #128]
fffffff00969f1f4: mov x0, x19
fffffff00969f1f8: bl 0xfffffff009698fa4
fffffff00969f1fc: ldr x8, [x19, #3152]
fffffff00969f200: add x8, x8, #0x20
fffffff00969f204: cmp x22, w22, sxtw
fffffff00969f208: add x9, x8, w22, sxtw
fffffff00969f20c: add x16, x8, x22
fffffff00969f210: movk x16, #0x2bad, lsl #48
fffffff00969f214: csel x9, x9, x16, eq
fffffff00969f218: ldr x8, [x9]
fffffff00969f21c: cmp w0, #0x200
fffffff00969f220: b.cc 0xfffffff00969f22c
fffffff00969f224: ldr w9, [x8, #856]
fffffff00969f228: b 0xfffffff00969f230
fffffff00969f22c: mov w9, #0x0
fffffff00969f230: str w9, [x23, #132]
fffffff00969f234: ldr w9, [x8, #4]
fffffff00969f238: tbnz w9, #4, 0xfffffff00969f244
fffffff00969f23c: mov w9, #0x0
fffffff00969f240: b 0xfffffff00969f248
fffffff00969f244: ldr w9, [x8, #1536]
fffffff00969f248: str w9, [x23, #136]
fffffff00969f24c: ldr w9, [x8, #4]
fffffff00969f250: tbnz w9, #4, 0xfffffff00969f25c
fffffff00969f254: mov w9, #0x0
fffffff00969f258: b 0xfffffff00969f260
fffffff00969f25c: ldr w9, [x8, #1540]
fffffff00969f260: mov x10, #0x0
fffffff00969f264: str w9, [x23, #140]
fffffff00969f268: add x9, x23, #0x90
fffffff00969f26c: mov w13, #0x1
fffffff00969f270: mov w11, #0x608
fffffff00969f274: mov x12, x13
fffffff00969f278: ldr w13, [x8, #4]
fffffff00969f27c: tbnz w13, #4, 0xfffffff00969f288
fffffff00969f280: mov w14, #0x0
fffffff00969f284: b 0xfffffff00969f290
fffffff00969f288: orr x13, x11, x10, lsl #2
fffffff00969f28c: ldr w14, [x8, x13]
fffffff00969f290: mov w13, #0x0
fffffff00969f294: str w14, [x9, x10, lsl #2]
fffffff00969f298: mov w10, #0x1
fffffff00969f29c: tbnz w12, #0, 0xfffffff00969f274
fffffff00969f2a0: ldr w8, [x19, #3144]
fffffff00969f2a4: cbz w8, 0xfffffff00969f2ec
fffffff00969f2a8: mov x21, #0x0
fffffff00969f2ac: add x25, x23, #0x98
fffffff00969f2b0: mov x0, x19
fffffff00969f2b4: mov x1, x20
fffffff00969f2b8: mov x2, x21
fffffff00969f2bc: bl 0xfffffff0096a2a48
fffffff00969f2c0: lsl x8, x21, #2
fffffff00969f2c4: cmp x8, w8, sxtw
fffffff00969f2c8: add x9, x25, w8, sxtw
fffffff00969f2cc: add x16, x25, x8
fffffff00969f2d0: movk x16, #0x2bad, lsl #48
fffffff00969f2d4: csel x9, x9, x16, eq
fffffff00969f2d8: str w0, [x9]
fffffff00969f2dc: add x21, x21, #0x1
fffffff00969f2e0: ldr w8, [x19, #3144]
fffffff00969f2e4: cmp x21, x8
fffffff00969f2e8: b.cc 0xfffffff00969f2b0
fffffff00969f2ec: ldr w8, [x19, #2460]
fffffff00969f2f0: cbz w8, 0xfffffff00969f380
fffffff00969f2f4: mov x21, #0x0
fffffff00969f2f8: add x25, x23, #0xb8
fffffff00969f2fc: mov x0, x19
fffffff00969f300: mov x1, x20
fffffff00969f304: mov x2, x21
fffffff00969f308: bl 0xfffffff0096a2ac4
fffffff00969f30c: lsl x8, x21, #2
fffffff00969f310: cmp x8, w8, sxtw
fffffff00969f314: add x9, x25, w8, sxtw
fffffff00969f318: add x16, x25, x8
fffffff00969f31c: movk x16, #0x2bad, lsl #48
fffffff00969f320: csel x9, x9, x16, eq
fffffff00969f324: str w0, [x9]
fffffff00969f328: add x21, x21, #0x1
fffffff00969f32c: ldr w8, [x19, #2460]
fffffff00969f330: cmp x21, x8
fffffff00969f334: b.cc 0xfffffff00969f2fc
fffffff00969f338: cbz w8, 0xfffffff00969f380
fffffff00969f33c: mov x21, #0x0
fffffff00969f340: add x25, x23, #0x4b8
fffffff00969f344: mov x0, x19
fffffff00969f348: mov x1, x20
fffffff00969f34c: mov x2, x21
fffffff00969f350: bl 0xfffffff0096a1e5c
fffffff00969f354: lsl x8, x21, #2
fffffff00969f358: cmp x8, w8, sxtw
fffffff00969f35c: add x9, x25, w8, sxtw
fffffff00969f360: add x16, x25, x8
fffffff00969f364: movk x16, #0x2bad, lsl #48
fffffff00969f368: csel x9, x9, x16, eq
fffffff00969f36c: str w0, [x9]
fffffff00969f370: add x21, x21, #0x1
fffffff00969f374: ldr w8, [x19, #2460]
fffffff00969f378: cmp x21, x8
fffffff00969f37c: b.cc 0xfffffff00969f344
fffffff00969f380: tbz w27, #0, 0xfffffff0096a0144
fffffff00969f384: mov x0, x19
fffffff00969f388: bl 0xfffffff009698fa4
fffffff00969f38c: cmp w0, #0x101
fffffff00969f390: b.cc 0xfffffff0096a00fc
fffffff00969f394: ldr x8, [x19, #3152]
fffffff00969f398: add x8, x8, #0x20
fffffff00969f39c: cmp x22, w22, sxtw
fffffff00969f3a0: add x9, x8, w22, sxtw
fffffff00969f3a4: add x16, x8, x22
fffffff00969f3a8: movk x16, #0x2bad, lsl #48
fffffff00969f3ac: csel x9, x9, x16, eq
fffffff00969f3b0: ldr x8, [x9]
fffffff00969f3b4: ldr w8, [x8, #376]
fffffff00969f3b8: b 0xfffffff0096a0100
fffffff00969f3bc: mov w8, #0x0
fffffff00969f3c0: ldr x28, [sp, #32]
fffffff00969f3c4: str w8, [x23, #2480]
fffffff00969f3c8: ldr w8, [x19, #2460]
fffffff00969f3cc: cbz w8, 0xfffffff00969f6fc
fffffff00969f3d0: mov x22, #0x0
fffffff00969f3d4: mov x8, x28
fffffff00969f3d8: add x28, x23, #0x9b4
fffffff00969f3dc: mov w26, #0x2000
fffffff00969f3e0: ldr x9, [sp, #40]
fffffff00969f3e4: sub x21, x9, x8, lsl #4
fffffff00969f3e8: mov x0, x19
fffffff00969f3ec: bl 0xfffffff009698fa4
fffffff00969f3f0: cmp w0, #0x202
fffffff00969f3f4: b.cc 0xfffffff00969f424
fffffff00969f3f8: ldr x8, [x19, #3152]
fffffff00969f3fc: add x8, x8, #0x20
fffffff00969f400: cmp x21, w21, sxtw
fffffff00969f404: add x9, x8, w21, sxtw
fffffff00969f408: add x16, x8, x21
fffffff00969f40c: movk x16, #0x2bad, lsl #48
fffffff00969f410: csel x9, x9, x16, eq
fffffff00969f414: ldr x8, [x9]
fffffff00969f418: and x9, x26, #0x3ffffff0
fffffff00969f41c: ldr w8, [x8, x9, lsl #2]
fffffff00969f420: b 0xfffffff00969f428
fffffff00969f424: mov w8, #0x0
fffffff00969f428: lsl x9, x22, #2
fffffff00969f42c: cmp x9, w9, sxtw
fffffff00969f430: add x10, x28, w9, sxtw
fffffff00969f434: add x16, x28, x9
fffffff00969f438: movk x16, #0x2bad, lsl #48
fffffff00969f43c: csel x10, x10, x16, eq
fffffff00969f440: str w8, [x10]
fffffff00969f444: add x22, x22, #0x1
fffffff00969f448: ldr w8, [x19, #2460]
fffffff00969f44c: add x26, x26, #0x10
fffffff00969f450: cmp x22, x8
fffffff00969f454: b.cc 0xfffffff00969f3e8
fffffff00969f458: ldr x28, [sp, #32]
fffffff00969f45c: cbz w8, 0xfffffff00969f6fc
fffffff00969f460: mov x28, #0x0
fffffff00969f464: mov w8, #0xfff4
fffffff00969f468: movk w8, #0x3fff, lsl #16
fffffff00969f46c: add x26, x23, #0xdb4
fffffff00969f470: mov w25, #0x2003
fffffff00969f474: sub x22, x8, #0x1
fffffff00969f478: mov x0, x19
fffffff00969f47c: bl 0xfffffff009698fa4
fffffff00969f480: cmp w0, #0x202
fffffff00969f484: b.cc 0xfffffff00969f4b4
fffffff00969f488: ldr x8, [x19, #3152]
fffffff00969f48c: add x8, x8, #0x20
fffffff00969f490: cmp x21, w21, sxtw
fffffff00969f494: add x9, x8, w21, sxtw
fffffff00969f498: add x16, x8, x21
fffffff00969f49c: movk x16, #0x2bad, lsl #48
fffffff00969f4a0: csel x9, x9, x16, eq
fffffff00969f4a4: ldr x8, [x9]
fffffff00969f4a8: and x9, x25, x22
fffffff00969f4ac: ldr w8, [x8, x9, lsl #2]
fffffff00969f4b0: b 0xfffffff00969f4b8
fffffff00969f4b4: mov w8, #0x0
fffffff00969f4b8: lsl x9, x28, #2
fffffff00969f4bc: cmp x9, w9, sxtw
fffffff00969f4c0: add x10, x26, w9, sxtw
fffffff00969f4c4: add x16, x26, x9
fffffff00969f4c8: movk x16, #0x2bad, lsl #48
fffffff00969f4cc: csel x10, x10, x16, eq
fffffff00969f4d0: str w8, [x10]
fffffff00969f4d4: add x28, x28, #0x1
fffffff00969f4d8: ldr w8, [x19, #2460]
fffffff00969f4dc: add x25, x25, #0x10
fffffff00969f4e0: cmp x28, x8
fffffff00969f4e4: b.cc 0xfffffff00969f478
fffffff00969f4e8: ldr x28, [sp, #32]
fffffff00969f4ec: cbz w8, 0xfffffff00969f6fc
fffffff00969f4f0: mov x28, #0x0
fffffff00969f4f4: mov w8, #0x11b4
fffffff00969f4f8: add x26, x23, x8
fffffff00969f4fc: mov w25, #0x2002
fffffff00969f500: mov w8, #0xfff4
fffffff00969f504: movk w8, #0x3fff, lsl #16
fffffff00969f508: sub x22, x8, #0x2
fffffff00969f50c: mov x0, x19
fffffff00969f510: bl 0xfffffff009698fa4
fffffff00969f514: cmp w0, #0x202
fffffff00969f518: b.cc 0xfffffff00969f548
fffffff00969f51c: ldr x8, [x19, #3152]
fffffff00969f520: add x8, x8, #0x20
fffffff00969f524: cmp x21, w21, sxtw
fffffff00969f528: add x9, x8, w21, sxtw
fffffff00969f52c: add x16, x8, x21
fffffff00969f530: movk x16, #0x2bad, lsl #48
fffffff00969f534: csel x9, x9, x16, eq
fffffff00969f538: ldr x8, [x9]
fffffff00969f53c: and x9, x25, x22
fffffff00969f540: ldr w8, [x8, x9, lsl #2]
fffffff00969f544: b 0xfffffff00969f54c
fffffff00969f548: mov w8, #0x0
fffffff00969f54c: lsl x9, x28, #2
fffffff00969f550: cmp x9, w9, sxtw
fffffff00969f554: add x10, x26, w9, sxtw
fffffff00969f558: add x16, x26, x9
fffffff00969f55c: movk x16, #0x2bad, lsl #48
fffffff00969f560: csel x10, x10, x16, eq
fffffff00969f564: str w8, [x10]
fffffff00969f568: add x28, x28, #0x1
fffffff00969f56c: ldr w8, [x19, #2460]
fffffff00969f570: add x25, x25, #0x10
fffffff00969f574: cmp x28, x8
fffffff00969f578: b.cc 0xfffffff00969f50c
fffffff00969f57c: ldr x28, [sp, #32]
fffffff00969f580: cbz w8, 0xfffffff00969f6fc
fffffff00969f584: mov x28, #0x0
fffffff00969f588: mov w8, #0x15b4
fffffff00969f58c: add x26, x23, x8
fffffff00969f590: mov w25, #0x2001
fffffff00969f594: mov w8, #0xfff4
fffffff00969f598: movk w8, #0x3fff, lsl #16
fffffff00969f59c: sub x22, x8, #0x3
fffffff00969f5a0: mov x0, x19
fffffff00969f5a4: bl 0xfffffff009698fa4
fffffff00969f5a8: cmp w0, #0x202
fffffff00969f5ac: b.cc 0xfffffff00969f5dc
fffffff00969f5b0: ldr x8, [x19, #3152]
fffffff00969f5b4: add x8, x8, #0x20
fffffff00969f5b8: cmp x21, w21, sxtw
fffffff00969f5bc: add x9, x8, w21, sxtw
fffffff00969f5c0: add x16, x8, x21
fffffff00969f5c4: movk x16, #0x2bad, lsl #48
fffffff00969f5c8: csel x9, x9, x16, eq
fffffff00969f5cc: ldr x8, [x9]
fffffff00969f5d0: and x9, x25, x22
fffffff00969f5d4: ldr w8, [x8, x9, lsl #2]
fffffff00969f5d8: b 0xfffffff00969f5e0
fffffff00969f5dc: mov w8, #0x0
fffffff00969f5e0: lsl x9, x28, #2
fffffff00969f5e4: cmp x9, w9, sxtw
fffffff00969f5e8: add x10, x26, w9, sxtw
fffffff00969f5ec: add x16, x26, x9
fffffff00969f5f0: movk x16, #0x2bad, lsl #48
fffffff00969f5f4: csel x10, x10, x16, eq
fffffff00969f5f8: str w8, [x10]
fffffff00969f5fc: add x28, x28, #0x1
fffffff00969f600: ldr w8, [x19, #2460]
fffffff00969f604: add x25, x25, #0x10
fffffff00969f608: cmp x28, x8
fffffff00969f60c: b.cc 0xfffffff00969f5a0
fffffff00969f610: ldr x28, [sp, #32]
fffffff00969f614: cbz w8, 0xfffffff00969f6fc
fffffff00969f618: mov x21, #0x0
fffffff00969f61c: mov w8, #0x19b4
fffffff00969f620: add x22, x23, x8
fffffff00969f624: mov x0, x19
fffffff00969f628: mov x1, x20
fffffff00969f62c: mov x2, x21
fffffff00969f630: mov w3, #0x0
fffffff00969f634: bl 0xfffffff00969d13c
fffffff00969f638: lsl x8, x21, #3
fffffff00969f63c: cmp x8, w8, sxtw
fffffff00969f640: add x9, x22, w8, sxtw
fffffff00969f644: add x16, x22, x8
fffffff00969f648: movk x16, #0x2bad, lsl #48
fffffff00969f64c: csel x9, x9, x16, eq
fffffff00969f650: str w0, [x9]
fffffff00969f654: mov x0, x19
fffffff00969f658: mov x1, x20
fffffff00969f65c: mov x2, x21
fffffff00969f660: mov w3, #0x1
fffffff00969f664: bl 0xfffffff00969d13c
fffffff00969f668: mov w8, #0x4
fffffff00969f66c: bfi x8, x21, #3, #60
fffffff00969f670: add x21, x21, #0x1
fffffff00969f674: cmp x8, w8, sxtw
fffffff00969f678: add x9, x22, w8, sxtw
fffffff00969f67c: add x16, x22, x8
fffffff00969f680: movk x16, #0x2bad, lsl #48
fffffff00969f684: csel x9, x9, x16, eq
fffffff00969f688: str w0, [x9]
fffffff00969f68c: ldr w8, [x19, #2460]
fffffff00969f690: cmp x21, x8
fffffff00969f694: b.cc 0xfffffff00969f624
fffffff00969f698: cbz w8, 0xfffffff00969f6fc
fffffff00969f69c: mov x21, #0x0
fffffff00969f6a0: mov w8, #0x21b4
fffffff00969f6a4: add x25, x23, x8
fffffff00969f6a8: mov x22, #0x0
fffffff00969f6ac: lsl x26, x21, #5
fffffff00969f6b0: mov x0, x19
fffffff00969f6b4: mov x1, x20
fffffff00969f6b8: mov x2, x21
fffffff00969f6bc: mov x3, x22
fffffff00969f6c0: bl 0xfffffff00969d214
fffffff00969f6c4: add x8, x26, x22, lsl #2
fffffff00969f6c8: cmp x8, w8, sxtw
fffffff00969f6cc: add x9, x25, w8, sxtw
fffffff00969f6d0: add x16, x25, x8
fffffff00969f6d4: movk x16, #0x2bad, lsl #48
fffffff00969f6d8: csel x9, x9, x16, eq
fffffff00969f6dc: str w0, [x9]
fffffff00969f6e0: add x22, x22, #0x1
fffffff00969f6e4: cmp x22, #0x8
fffffff00969f6e8: b.ne 0xfffffff00969f6b0
fffffff00969f6ec: add x21, x21, #0x1
fffffff00969f6f0: ldr w8, [x19, #2460]
fffffff00969f6f4: cmp x21, x8
fffffff00969f6f8: b.cc 0xfffffff00969f6a8
fffffff00969f6fc: mov x9, #0x0
fffffff00969f700: ldr x8, [x19, #3152]
fffffff00969f704: add x8, x8, #0x20
fffffff00969f708: ldr x10, [sp, #40]
fffffff00969f70c: sub x22, x10, x28, lsl #4
fffffff00969f710: cmp x22, w22, sxtw
fffffff00969f714: add x10, x8, w22, sxtw
fffffff00969f718: add x16, x8, x22
fffffff00969f71c: movk x16, #0x2bad, lsl #48
fffffff00969f720: csel x10, x10, x16, eq
fffffff00969f724: ldr x8, [x10]
fffffff00969f728: ldr w10, [x8, #552]
fffffff00969f72c: str w10, [x24, #436]
fffffff00969f730: ldr w10, [x8, #556]
fffffff00969f734: str w10, [x24, #440]
fffffff00969f738: mov w10, #0x41bc
fffffff00969f73c: add x10, x23, x10
fffffff00969f740: mov w11, #0x4
fffffff00969f744: mov w12, #0x230
fffffff00969f748: orr x13, x12, x9, lsl #2
fffffff00969f74c: ldr w13, [x8, x13]
fffffff00969f750: str w13, [x10, x9, lsl #2]
fffffff00969f754: add x9, x9, #0x1
fffffff00969f758: subs x11, x11, #0x1
fffffff00969f75c: b.ne 0xfffffff00969f748
fffffff00969f760: ldr w9, [x8, #1792]
fffffff00969f764: str w9, [x24, #460]
fffffff00969f768: ldr w9, [x8, #1796]
fffffff00969f76c: str w9, [x24, #464]
fffffff00969f770: ldr w9, [x19, #3144]
fffffff00969f774: cbz w9, 0xfffffff00969f7e0
fffffff00969f778: mov x21, #0x0
fffffff00969f77c: mov w8, #0x41d4
fffffff00969f780: add x25, x23, x8
fffffff00969f784: mov x0, x19
fffffff00969f788: mov x1, x20
fffffff00969f78c: mov x2, x21
fffffff00969f790: bl 0xfffffff0096a29cc
fffffff00969f794: lsl x8, x21, #2
fffffff00969f798: cmp x8, w8, sxtw
fffffff00969f79c: add x9, x25, w8, sxtw
fffffff00969f7a0: add x16, x25, x8
fffffff00969f7a4: movk x16, #0x2bad, lsl #48
fffffff00969f7a8: csel x9, x9, x16, eq
fffffff00969f7ac: str w0, [x9]
fffffff00969f7b0: add x21, x21, #0x1
fffffff00969f7b4: ldr w8, [x19, #3144]
fffffff00969f7b8: cmp x21, x8
fffffff00969f7bc: b.cc 0xfffffff00969f784
fffffff00969f7c0: ldr x8, [x19, #3152]
fffffff00969f7c4: add x8, x8, #0x20
fffffff00969f7c8: cmp x22, w22, sxtw
fffffff00969f7cc: add x9, x8, w22, sxtw
fffffff00969f7d0: add x16, x8, x22
fffffff00969f7d4: movk x16, #0x2bad, lsl #48
fffffff00969f7d8: csel x9, x9, x16, eq
fffffff00969f7dc: ldr x8, [x9]
fffffff00969f7e0: ldr w9, [x8, #1888]
fffffff00969f7e4: str w9, [x24, #500]
fffffff00969f7e8: ldr w9, [x8, #1892]
fffffff00969f7ec: str w9, [x24, #504]
fffffff00969f7f0: ldr w9, [x8, #1896]
fffffff00969f7f4: str w9, [x24, #508]
fffffff00969f7f8: ldr w9, [x8, #1904]
fffffff00969f7fc: str w9, [x24, #512]
fffffff00969f800: ldr w9, [x8, #1908]
fffffff00969f804: str w9, [x24, #516]
fffffff00969f808: ldr w8, [x8, #1912]
fffffff00969f80c: str w8, [x24, #520]
fffffff00969f810: mov x0, x19
fffffff00969f814: bl 0xfffffff009698fa4
fffffff00969f818: cmp w0, #0x200
fffffff00969f81c: b.cc 0xfffffff00969f848
fffffff00969f820: ldr x8, [x19, #3152]
fffffff00969f824: add x8, x8, #0x20
fffffff00969f828: cmp x22, w22, sxtw
fffffff00969f82c: add x9, x8, w22, sxtw
fffffff00969f830: add x16, x8, x22
fffffff00969f834: movk x16, #0x2bad, lsl #48
fffffff00969f838: csel x9, x9, x16, eq
fffffff00969f83c: ldr x8, [x9]
fffffff00969f840: ldr w8, [x8, #1920]
fffffff00969f844: b 0xfffffff00969f84c
fffffff00969f848: mov w8, #0x0
fffffff00969f84c: str w8, [x24, #524]
fffffff00969f850: mov x0, x19
fffffff00969f854: bl 0xfffffff009698fa4
fffffff00969f858: cmp w0, #0x200
fffffff00969f85c: b.cc 0xfffffff00969f888
fffffff00969f860: ldr x8, [x19, #3152]
fffffff00969f864: add x8, x8, #0x20
fffffff00969f868: cmp x22, w22, sxtw
fffffff00969f86c: add x9, x8, w22, sxtw
fffffff00969f870: add x16, x8, x22
fffffff00969f874: movk x16, #0x2bad, lsl #48
fffffff00969f878: csel x9, x9, x16, eq
fffffff00969f87c: ldr x8, [x9]
fffffff00969f880: ldr w8, [x8, #1924]
fffffff00969f884: b 0xfffffff00969f88c
fffffff00969f888: mov w8, #0x0
fffffff00969f88c: str w8, [x24, #528]
fffffff00969f890: mov x0, x19
fffffff00969f894: bl 0xfffffff009698fa4
fffffff00969f898: ldr x8, [x19, #3152]
fffffff00969f89c: add x8, x8, #0x20
fffffff00969f8a0: cmp x22, w22, sxtw
fffffff00969f8a4: add x9, x8, w22, sxtw
fffffff00969f8a8: add x16, x8, x22
fffffff00969f8ac: movk x16, #0x2bad, lsl #48
fffffff00969f8b0: csel x9, x9, x16, eq
fffffff00969f8b4: ldr x8, [x9]
fffffff00969f8b8: cmp w0, #0x200
fffffff00969f8bc: b.cc 0xfffffff00969f8c8
fffffff00969f8c0: ldr w9, [x8, #1928]
fffffff00969f8c4: b 0xfffffff00969f8cc
fffffff00969f8c8: mov w9, #0x0
fffffff00969f8cc: str w9, [x24, #532]
fffffff00969f8d0: ldr w9, [x8, #1024]
fffffff00969f8d4: str w9, [x24, #540]
fffffff00969f8d8: ldr w9, [x8, #1028]
fffffff00969f8dc: str w9, [x24, #544]
fffffff00969f8e0: ldr w9, [x8, #1032]
fffffff00969f8e4: str w9, [x24, #548]
fffffff00969f8e8: ldr w9, [x8, #1040]
fffffff00969f8ec: str w9, [x24, #552]
fffffff00969f8f0: ldr w9, [x8]
fffffff00969f8f4: str w9, [x23]
fffffff00969f8f8: ldr w9, [x8, #4]
fffffff00969f8fc: str w9, [x23, #4]
fffffff00969f900: ldr w9, [x8, #8]
fffffff00969f904: str w9, [x23, #8]
fffffff00969f908: ldr w9, [x8, #12]
fffffff00969f90c: str w9, [x23, #12]
fffffff00969f910: ldr w8, [x8, #16]
fffffff00969f914: str w8, [x23, #16]
fffffff00969f918: mov x0, x19
fffffff00969f91c: bl 0xfffffff009698fa4
fffffff00969f920: cmp w0, #0x200
fffffff00969f924: b.cc 0xfffffff00969f950
fffffff00969f928: ldr x8, [x19, #3152]
fffffff00969f92c: add x8, x8, #0x20
fffffff00969f930: cmp x22, w22, sxtw
fffffff00969f934: add x9, x8, w22, sxtw
fffffff00969f938: add x16, x8, x22
fffffff00969f93c: movk x16, #0x2bad, lsl #48
fffffff00969f940: csel x9, x9, x16, eq
fffffff00969f944: ldr x8, [x9]
fffffff00969f948: ldr w8, [x8, #20]
fffffff00969f94c: b 0xfffffff00969f954
fffffff00969f950: mov w8, #0x0
fffffff00969f954: str w8, [x23, #20]
fffffff00969f958: mov x0, x19
fffffff00969f95c: bl 0xfffffff009698fa4
fffffff00969f960: ldr x8, [x19, #3152]
fffffff00969f964: add x8, x8, #0x20
fffffff00969f968: cmp x22, w22, sxtw
fffffff00969f96c: add x9, x8, w22, sxtw
fffffff00969f970: add x16, x8, x22
fffffff00969f974: movk x16, #0x2bad, lsl #48
fffffff00969f978: csel x9, x9, x16, eq
fffffff00969f97c: ldr x8, [x9]
fffffff00969f980: cmp w0, #0x201
fffffff00969f984: b.cc 0xfffffff00969f990
fffffff00969f988: ldr w9, [x8, #24]
fffffff00969f98c: b 0xfffffff00969f994
fffffff00969f990: mov w9, #0x0
fffffff00969f994: str w9, [x23, #24]
fffffff00969f998: ldr w9, [x8, #128]
fffffff00969f99c: str w9, [x23, #28]
fffffff00969f9a0: ldr w9, [x8, #132]
fffffff00969f9a4: str w9, [x23, #32]
fffffff00969f9a8: ldr w8, [x8, #136]
fffffff00969f9ac: str w8, [x23, #36]
fffffff00969f9b0: mov x0, x19
fffffff00969f9b4: bl 0xfffffff009698fa4
fffffff00969f9b8: ldr x8, [x19, #3152]
fffffff00969f9bc: add x8, x8, #0x20
fffffff00969f9c0: cmp x22, w22, sxtw
fffffff00969f9c4: add x9, x8, w22, sxtw
fffffff00969f9c8: add x16, x8, x22
fffffff00969f9cc: movk x16, #0x2bad, lsl #48
fffffff00969f9d0: csel x9, x9, x16, eq
fffffff00969f9d4: ldr x8, [x9]
fffffff00969f9d8: cmp w0, #0x200
fffffff00969f9dc: b.cc 0xfffffff00969f9e8
fffffff00969f9e0: ldr w9, [x8, #140]
fffffff00969f9e4: b 0xfffffff00969f9ec
fffffff00969f9e8: mov w9, #0x0
fffffff00969f9ec: str w9, [x23, #40]
fffffff00969f9f0: ldr w9, [x8, #144]
fffffff00969f9f4: str w9, [x23, #44]
fffffff00969f9f8: ldr w8, [x8, #148]
fffffff00969f9fc: str w8, [x23, #48]
fffffff00969fa00: mov x0, x19
fffffff00969fa04: bl 0xfffffff009698fa4
fffffff00969fa08: cmp w0, #0x200
fffffff00969fa0c: b.cc 0xfffffff00969fa38
fffffff00969fa10: ldr x8, [x19, #3152]
fffffff00969fa14: add x8, x8, #0x20
fffffff00969fa18: cmp x22, w22, sxtw
fffffff00969fa1c: add x9, x8, w22, sxtw
fffffff00969fa20: add x16, x8, x22
fffffff00969fa24: movk x16, #0x2bad, lsl #48
fffffff00969fa28: csel x9, x9, x16, eq
fffffff00969fa2c: ldr x8, [x9]
fffffff00969fa30: ldr w8, [x8, #152]
fffffff00969fa34: b 0xfffffff00969fa3c
fffffff00969fa38: mov w8, #0x0
fffffff00969fa3c: str w8, [x23, #52]
fffffff00969fa40: mov x0, x19
fffffff00969fa44: bl 0xfffffff009698fa4
fffffff00969fa48: ldr x8, [x19, #3152]
fffffff00969fa4c: add x8, x8, #0x20
fffffff00969fa50: cmp x22, w22, sxtw
fffffff00969fa54: add x9, x8, w22, sxtw
fffffff00969fa58: add x16, x8, x22
fffffff00969fa5c: movk x16, #0x2bad, lsl #48
fffffff00969fa60: csel x9, x9, x16, eq
fffffff00969fa64: ldr x8, [x9]
fffffff00969fa68: cmp w0, #0x200
fffffff00969fa6c: b.cc 0xfffffff00969fa78
fffffff00969fa70: ldr w9, [x8, #160]
fffffff00969fa74: b 0xfffffff00969fa7c
fffffff00969fa78: mov w9, #0x0
fffffff00969fa7c: str w9, [x23, #56]
fffffff00969fa80: ldr w9, [x8, #512]
fffffff00969fa84: str w9, [x23, #60]
fffffff00969fa88: ldr w9, [x8, #520]
fffffff00969fa8c: str w9, [x23, #64]
fffffff00969fa90: ldr w9, [x8, #524]
fffffff00969fa94: str w9, [x23, #68]
fffffff00969fa98: ldr w9, [x8, #528]
fffffff00969fa9c: str w9, [x23, #72]
fffffff00969faa0: ldr w9, [x8, #536]
fffffff00969faa4: str w9, [x23, #76]
fffffff00969faa8: ldr w9, [x8, #544]
fffffff00969faac: str w9, [x23, #80]
fffffff00969fab0: ldr w8, [x8, #548]
fffffff00969fab4: str w8, [x23, #84]
fffffff00969fab8: mov x0, x19
fffffff00969fabc: bl 0xfffffff009698fa4
fffffff00969fac0: cmp w0, #0x200
fffffff00969fac4: b.cc 0xfffffff00969faf0
fffffff00969fac8: ldr x8, [x19, #3152]
fffffff00969facc: add x8, x8, #0x20
fffffff00969fad0: cmp x22, w22, sxtw
fffffff00969fad4: add x9, x8, w22, sxtw
fffffff00969fad8: add x16, x8, x22
fffffff00969fadc: movk x16, #0x2bad, lsl #48
fffffff00969fae0: csel x9, x9, x16, eq
fffffff00969fae4: ldr x8, [x9]
fffffff00969fae8: ldr w8, [x8, #768]
fffffff00969faec: b 0xfffffff00969faf4
fffffff00969faf0: mov w8, #0x0
fffffff00969faf4: str w8, [x23, #88]
fffffff00969faf8: mov x0, x19
fffffff00969fafc: bl 0xfffffff009698fa4
fffffff00969fb00: cmp w0, #0x200
fffffff00969fb04: b.cc 0xfffffff00969fb30
fffffff00969fb08: ldr x8, [x19, #3152]
fffffff00969fb0c: add x8, x8, #0x20
fffffff00969fb10: cmp x22, w22, sxtw
fffffff00969fb14: add x9, x8, w22, sxtw
fffffff00969fb18: add x16, x8, x22
fffffff00969fb1c: movk x16, #0x2bad, lsl #48
fffffff00969fb20: csel x9, x9, x16, eq
fffffff00969fb24: ldr x8, [x9]
fffffff00969fb28: ldr w8, [x8, #776]
fffffff00969fb2c: b 0xfffffff00969fb34
fffffff00969fb30: mov w8, #0x0
fffffff00969fb34: str w8, [x23, #92]
fffffff00969fb38: mov x0, x19
fffffff00969fb3c: bl 0xfffffff009698fa4
fffffff00969fb40: cmp w0, #0x200
fffffff00969fb44: b.cc 0xfffffff00969fb70
fffffff00969fb48: ldr x8, [x19, #3152]
fffffff00969fb4c: add x8, x8, #0x20
fffffff00969fb50: cmp x22, w22, sxtw
fffffff00969fb54: add x9, x8, w22, sxtw
fffffff00969fb58: add x16, x8, x22
fffffff00969fb5c: movk x16, #0x2bad, lsl #48
fffffff00969fb60: csel x9, x9, x16, eq
fffffff00969fb64: ldr x8, [x9]
fffffff00969fb68: ldr w8, [x8, #784]
fffffff00969fb6c: b 0xfffffff00969fb74
fffffff00969fb70: mov w8, #0x0
fffffff00969fb74: str w8, [x23, #96]
fffffff00969fb78: mov x0, x19
fffffff00969fb7c: bl 0xfffffff009698fa4
fffffff00969fb80: cmp w0, #0x200
fffffff00969fb84: b.cc 0xfffffff00969fbb0
fffffff00969fb88: ldr x8, [x19, #3152]
fffffff00969fb8c: add x8, x8, #0x20
fffffff00969fb90: cmp x22, w22, sxtw
fffffff00969fb94: add x9, x8, w22, sxtw
fffffff00969fb98: add x16, x8, x22
fffffff00969fb9c: movk x16, #0x2bad, lsl #48
fffffff00969fba0: csel x9, x9, x16, eq
fffffff00969fba4: ldr x8, [x9]
fffffff00969fba8: ldr w8, [x8, #792]
fffffff00969fbac: b 0xfffffff00969fbb4
fffffff00969fbb0: mov w8, #0x0
fffffff00969fbb4: str w8, [x23, #100]
fffffff00969fbb8: mov x0, x19
fffffff00969fbbc: bl 0xfffffff009698fa4
fffffff00969fbc0: cmp w0, #0x200
fffffff00969fbc4: b.cc 0xfffffff00969fbf0
fffffff00969fbc8: ldr x8, [x19, #3152]
fffffff00969fbcc: add x8, x8, #0x20
fffffff00969fbd0: cmp x22, w22, sxtw
fffffff00969fbd4: add x9, x8, w22, sxtw
fffffff00969fbd8: add x16, x8, x22
fffffff00969fbdc: movk x16, #0x2bad, lsl #48
fffffff00969fbe0: csel x9, x9, x16, eq
fffffff00969fbe4: ldr x8, [x9]
fffffff00969fbe8: ldr w8, [x8, #800]
fffffff00969fbec: b 0xfffffff00969fbf4
fffffff00969fbf0: mov w8, #0x0
fffffff00969fbf4: str w8, [x23, #104]
fffffff00969fbf8: mov x0, x19
fffffff00969fbfc: bl 0xfffffff009698fa4
fffffff00969fc00: cmp w0, #0x200
fffffff00969fc04: b.cc 0xfffffff00969fc30
fffffff00969fc08: ldr x8, [x19, #3152]
fffffff00969fc0c: add x8, x8, #0x20
fffffff00969fc10: cmp x22, w22, sxtw
fffffff00969fc14: add x9, x8, w22, sxtw
fffffff00969fc18: add x16, x8, x22
fffffff00969fc1c: movk x16, #0x2bad, lsl #48
fffffff00969fc20: csel x9, x9, x16, eq
fffffff00969fc24: ldr x8, [x9]
fffffff00969fc28: ldr w8, [x8, #808]
fffffff00969fc2c: b 0xfffffff00969fc34
fffffff00969fc30: mov w8, #0x0
fffffff00969fc34: str w8, [x23, #108]
fffffff00969fc38: mov x0, x19
fffffff00969fc3c: bl 0xfffffff009698fa4
fffffff00969fc40: cmp w0, #0x200
fffffff00969fc44: b.cc 0xfffffff00969fc70
fffffff00969fc48: ldr x8, [x19, #3152]
fffffff00969fc4c: add x8, x8, #0x20
fffffff00969fc50: cmp x22, w22, sxtw
fffffff00969fc54: add x9, x8, w22, sxtw
fffffff00969fc58: add x16, x8, x22
fffffff00969fc5c: movk x16, #0x2bad, lsl #48
fffffff00969fc60: csel x9, x9, x16, eq
fffffff00969fc64: ldr x8, [x9]
fffffff00969fc68: ldr w8, [x8, #816]
fffffff00969fc6c: b 0xfffffff00969fc74
fffffff00969fc70: mov w8, #0x0
fffffff00969fc74: str w8, [x23, #112]
fffffff00969fc78: mov x0, x19
fffffff00969fc7c: bl 0xfffffff009698fa4
fffffff00969fc80: cmp w0, #0x200
fffffff00969fc84: b.cc 0xfffffff00969fcb0
fffffff00969fc88: ldr x8, [x19, #3152]
fffffff00969fc8c: add x8, x8, #0x20
fffffff00969fc90: cmp x22, w22, sxtw
fffffff00969fc94: add x9, x8, w22, sxtw
fffffff00969fc98: add x16, x8, x22
fffffff00969fc9c: movk x16, #0x2bad, lsl #48
fffffff00969fca0: csel x9, x9, x16, eq
fffffff00969fca4: ldr x8, [x9]
fffffff00969fca8: ldr w8, [x8, #824]
fffffff00969fcac: b 0xfffffff00969fcb4
fffffff00969fcb0: mov w8, #0x0
fffffff00969fcb4: str w8, [x23, #116]
fffffff00969fcb8: mov x0, x19
fffffff00969fcbc: bl 0xfffffff009698fa4
fffffff00969fcc0: cmp w0, #0x200
fffffff00969fcc4: b.cc 0xfffffff00969fcf0
fffffff00969fcc8: ldr x8, [x19, #3152]
fffffff00969fccc: add x8, x8, #0x20
fffffff00969fcd0: cmp x22, w22, sxtw
fffffff00969fcd4: add x9, x8, w22, sxtw
fffffff00969fcd8: add x16, x8, x22
fffffff00969fcdc: movk x16, #0x2bad, lsl #48
fffffff00969fce0: csel x9, x9, x16, eq
fffffff00969fce4: ldr x8, [x9]
fffffff00969fce8: ldr w8, [x8, #832]
fffffff00969fcec: b 0xfffffff00969fcf4
fffffff00969fcf0: mov w8, #0x0
fffffff00969fcf4: str w8, [x23, #120]
fffffff00969fcf8: mov x0, x19
fffffff00969fcfc: bl 0xfffffff009698fa4
fffffff00969fd00: cmp w0, #0x200
fffffff00969fd04: b.cc 0xfffffff00969fd30
fffffff00969fd08: ldr x8, [x19, #3152]
fffffff00969fd0c: add x8, x8, #0x20
fffffff00969fd10: cmp x22, w22, sxtw
fffffff00969fd14: add x9, x8, w22, sxtw
fffffff00969fd18: add x16, x8, x22
fffffff00969fd1c: movk x16, #0x2bad, lsl #48
fffffff00969fd20: csel x9, x9, x16, eq
fffffff00969fd24: ldr x8, [x9]
fffffff00969fd28: ldr w8, [x8, #840]
fffffff00969fd2c: b 0xfffffff00969fd34
fffffff00969fd30: mov w8, #0x0
fffffff00969fd34: str w8, [x23, #124]
fffffff00969fd38: mov x0, x19
fffffff00969fd3c: bl 0xfffffff009698fa4
fffffff00969fd40: cmp w0, #0x200
fffffff00969fd44: b.cc 0xfffffff00969fd70
fffffff00969fd48: ldr x8, [x19, #3152]
fffffff00969fd4c: add x8, x8, #0x20
fffffff00969fd50: cmp x22, w22, sxtw
fffffff00969fd54: add x9, x8, w22, sxtw
fffffff00969fd58: add x16, x8, x22
fffffff00969fd5c: movk x16, #0x2bad, lsl #48
fffffff00969fd60: csel x9, x9, x16, eq
fffffff00969fd64: ldr x8, [x9]
fffffff00969fd68: ldr w8, [x8, #848]
fffffff00969fd6c: b 0xfffffff00969fd74
fffffff00969fd70: mov w8, #0x0
fffffff00969fd74: str w8, [x23, #128]
fffffff00969fd78: mov x0, x19
fffffff00969fd7c: bl 0xfffffff009698fa4
fffffff00969fd80: ldr x8, [x19, #3152]
fffffff00969fd84: add x8, x8, #0x20
fffffff00969fd88: cmp x22, w22, sxtw
fffffff00969fd8c: add x9, x8, w22, sxtw
fffffff00969fd90: add x16, x8, x22
fffffff00969fd94: movk x16, #0x2bad, lsl #48
fffffff00969fd98: csel x9, x9, x16, eq
fffffff00969fd9c: ldr x8, [x9]
fffffff00969fda0: cmp w0, #0x200
fffffff00969fda4: b.cc 0xfffffff00969fdb0
fffffff00969fda8: ldr w9, [x8, #856]
fffffff00969fdac: b 0xfffffff00969fdb4
fffffff00969fdb0: mov w9, #0x0
fffffff00969fdb4: str w9, [x23, #132]
fffffff00969fdb8: ldr w9, [x8, #4]
fffffff00969fdbc: tbnz w9, #4, 0xfffffff00969fdc8
fffffff00969fdc0: mov w9, #0x0
fffffff00969fdc4: b 0xfffffff00969fdcc
fffffff00969fdc8: ldr w9, [x8, #1536]
fffffff00969fdcc: str w9, [x23, #136]
fffffff00969fdd0: ldr w9, [x8, #4]
fffffff00969fdd4: tbnz w9, #4, 0xfffffff00969fde0
fffffff00969fdd8: mov w9, #0x0
fffffff00969fddc: b 0xfffffff00969fde4
fffffff00969fde0: ldr w9, [x8, #1540]
fffffff00969fde4: mov x10, #0x0
fffffff00969fde8: str w9, [x23, #140]
fffffff00969fdec: add x9, x23, #0x90
fffffff00969fdf0: mov w13, #0x1
fffffff00969fdf4: mov w11, #0x608
fffffff00969fdf8: mov x12, x13
fffffff00969fdfc: ldr w13, [x8, #4]
fffffff00969fe00: tbnz w13, #4, 0xfffffff00969fe0c
fffffff00969fe04: mov w14, #0x0
fffffff00969fe08: b 0xfffffff00969fe14
fffffff00969fe0c: orr x13, x11, x10, lsl #2
fffffff00969fe10: ldr w14, [x8, x13]
fffffff00969fe14: mov w13, #0x0
fffffff00969fe18: str w14, [x9, x10, lsl #2]
fffffff00969fe1c: mov w10, #0x1
fffffff00969fe20: tbnz w12, #0, 0xfffffff00969fdf8
fffffff00969fe24: ldr w8, [x19, #3144]
fffffff00969fe28: cbz w8, 0xfffffff00969fe70
fffffff00969fe2c: mov x21, #0x0
fffffff00969fe30: add x25, x23, #0x98
fffffff00969fe34: mov x0, x19
fffffff00969fe38: mov x1, x20
fffffff00969fe3c: mov x2, x21
fffffff00969fe40: bl 0xfffffff0096a2a48
fffffff00969fe44: lsl x8, x21, #2
fffffff00969fe48: cmp x8, w8, sxtw
fffffff00969fe4c: add x9, x25, w8, sxtw
fffffff00969fe50: add x16, x25, x8
fffffff00969fe54: movk x16, #0x2bad, lsl #48
fffffff00969fe58: csel x9, x9, x16, eq
fffffff00969fe5c: str w0, [x9]
fffffff00969fe60: add x21, x21, #0x1
fffffff00969fe64: ldr w8, [x19, #3144]
fffffff00969fe68: cmp x21, x8
fffffff00969fe6c: b.cc 0xfffffff00969fe34
fffffff00969fe70: ldr w8, [x19, #2460]
fffffff00969fe74: cbz w8, 0xfffffff00969ff14
fffffff00969fe78: mov x21, #0x0
fffffff00969fe7c: add x25, x23, #0xb8
fffffff00969fe80: mov x0, x19
fffffff00969fe84: mov x1, x20
fffffff00969fe88: mov x2, x21
fffffff00969fe8c: bl 0xfffffff0096a2ac4
fffffff00969fe90: lsl x8, x21, #2
fffffff00969fe94: cmp x8, w8, sxtw
fffffff00969fe98: add x9, x25, w8, sxtw
fffffff00969fe9c: add x16, x25, x8
fffffff00969fea0: movk x16, #0x2bad, lsl #48
fffffff00969fea4: csel x9, x9, x16, eq
fffffff00969fea8: str w0, [x9]
fffffff00969feac: add x21, x21, #0x1
fffffff00969feb0: ldr w8, [x19, #2460]
fffffff00969feb4: cmp x21, x8
fffffff00969feb8: b.cc 0xfffffff00969fe80
fffffff00969febc: cbz w8, 0xfffffff00969ff14
fffffff00969fec0: mov x21, #0x0
fffffff00969fec4: add x25, x23, #0x4b8
fffffff00969fec8: mov x0, x19
fffffff00969fecc: mov x1, x20
fffffff00969fed0: mov x2, x21
fffffff00969fed4: bl 0xfffffff0096a1e5c
fffffff00969fed8: lsl x8, x21, #2
fffffff00969fedc: cmp x8, w8, sxtw
fffffff00969fee0: add x9, x25, w8, sxtw
fffffff00969fee4: add x16, x25, x8
fffffff00969fee8: movk x16, #0x2bad, lsl #48
fffffff00969feec: csel x9, x9, x16, eq
fffffff00969fef0: str w0, [x9]
fffffff00969fef4: add x21, x21, #0x1
fffffff00969fef8: ldr w8, [x19, #2460]
fffffff00969fefc: cmp x21, x8
fffffff00969ff00: b.cc 0xfffffff00969fec8
fffffff00969ff04: cmp w8, #0x0
fffffff00969ff08: cset w8, eq
fffffff00969ff0c: tbz w8, #0, 0xfffffff00969ff1c
fffffff00969ff10: b 0xfffffff0096a0144
fffffff00969ff14: mov w8, #0x1
fffffff00969ff18: tbnz w8, #0, 0xfffffff0096a0144
fffffff00969ff1c: eor w8, w27, #0x1
fffffff00969ff20: tbnz w8, #0, 0xfffffff0096a0144
fffffff00969ff24: mov x21, #0x0
fffffff00969ff28: mov w20, #0xfff4
fffffff00969ff2c: movk w20, #0x3fff, lsl #16
fffffff00969ff30: mov w8, #0x4294
fffffff00969ff34: add x26, x23, x8
fffffff00969ff38: mov w25, #0x2004
fffffff00969ff3c: mov x0, x19
fffffff00969ff40: bl 0xfffffff009698fa4
fffffff00969ff44: cmp w0, #0x202
fffffff00969ff48: b.cc 0xfffffff00969ff78
fffffff00969ff4c: ldr x8, [x19, #3152]
fffffff00969ff50: add x8, x8, #0x20
fffffff00969ff54: cmp x22, w22, sxtw
fffffff00969ff58: add x9, x8, w22, sxtw
fffffff00969ff5c: add x16, x8, x22
fffffff00969ff60: movk x16, #0x2bad, lsl #48
fffffff00969ff64: csel x9, x9, x16, eq
fffffff00969ff68: ldr x8, [x9]
fffffff00969ff6c: and x9, x25, x20
fffffff00969ff70: ldr w8, [x8, x9, lsl #2]
fffffff00969ff74: b 0xfffffff00969ff7c
fffffff00969ff78: mov w8, #0x0
fffffff00969ff7c: lsl x9, x21, #2
fffffff00969ff80: cmp x9, w9, sxtw
fffffff00969ff84: add x10, x26, w9, sxtw
fffffff00969ff88: add x16, x26, x9
fffffff00969ff8c: movk x16, #0x2bad, lsl #48
fffffff00969ff90: csel x10, x10, x16, eq
fffffff00969ff94: str w8, [x10]
fffffff00969ff98: add x21, x21, #0x1
fffffff00969ff9c: ldr w8, [x19, #2460]
fffffff00969ffa0: add x25, x25, #0x10
fffffff00969ffa4: cmp x21, x8
fffffff00969ffa8: b.cc 0xfffffff00969ff3c
fffffff00969ffac: cbz w8, 0xfffffff0096a0144
fffffff00969ffb0: mov x21, #0x0
fffffff00969ffb4: mov w8, #0x4694
fffffff00969ffb8: add x26, x23, x8
fffffff00969ffbc: mov w25, #0x2005
fffffff00969ffc0: mov x0, x19
fffffff00969ffc4: bl 0xfffffff009698fa4
fffffff00969ffc8: cmp w0, #0x202
fffffff00969ffcc: b.cc 0xfffffff0096a0000
fffffff00969ffd0: ldr x8, [x19, #3152]
fffffff00969ffd4: add x8, x8, #0x20
fffffff00969ffd8: cmp x22, w22, sxtw
fffffff00969ffdc: add x9, x8, w22, sxtw
fffffff00969ffe0: add x16, x8, x22
fffffff00969ffe4: movk x16, #0x2bad, lsl #48
fffffff00969ffe8: csel x9, x9, x16, eq
fffffff00969ffec: ldr x8, [x9]
fffffff00969fff0: add x9, x20, #0x1
fffffff00969fff4: and x9, x25, x9
fffffff00969fff8: ldr w8, [x8, x9, lsl #2]
fffffff00969fffc: b 0xfffffff0096a0004
fffffff0096a0000: mov w8, #0x0
fffffff0096a0004: lsl x9, x21, #2
fffffff0096a0008: cmp x9, w9, sxtw
fffffff0096a000c: add x10, x26, w9, sxtw
fffffff0096a0010: add x16, x26, x9
fffffff0096a0014: movk x16, #0x2bad, lsl #48
fffffff0096a0018: csel x10, x10, x16, eq
fffffff0096a001c: str w8, [x10]
fffffff0096a0020: add x21, x21, #0x1
fffffff0096a0024: ldr w8, [x19, #2460]
fffffff0096a0028: add x25, x25, #0x10
fffffff0096a002c: cmp x21, x8
fffffff0096a0030: b.cc 0xfffffff00969ffc0
fffffff0096a0034: b 0xfffffff0096a0144
fffffff0096a0038: mov x0, x19
fffffff0096a003c: bl 0xfffffff009698fa4
fffffff0096a0040: ldr x8, [x19, #3152]
fffffff0096a0044: add x8, x8, #0x20
fffffff0096a0048: sub x22, x21, x28, lsl #4
fffffff0096a004c: cmp x22, w22, sxtw
fffffff0096a0050: add x9, x8, w22, sxtw
fffffff0096a0054: add x16, x8, x22
fffffff0096a0058: movk x16, #0x2bad, lsl #48
fffffff0096a005c: csel x9, x9, x16, eq
fffffff0096a0060: ldr x8, [x9]
fffffff0096a0064: cmp w0, #0x204
fffffff0096a0068: b.ne 0xfffffff0096a030c
fffffff0096a006c: mov w9, #0x4204
fffffff0096a0070: add x9, x8, x9
fffffff0096a0074: ldr w9, [x9]
fffffff0096a0078: str w9, [x24, #536]
fffffff0096a007c: ldr w9, [x8, #1024]
fffffff0096a0080: str w9, [x24, #540]
fffffff0096a0084: ldr w9, [x8, #1028]
fffffff0096a0088: str w9, [x24, #544]
fffffff0096a008c: ldr w9, [x8, #1032]
fffffff0096a0090: str w9, [x24, #548]
fffffff0096a0094: ldr w9, [x8, #1040]
fffffff0096a0098: str w9, [x24, #552]
fffffff0096a009c: ldr w9, [x8]
fffffff0096a00a0: str w9, [x23]
fffffff0096a00a4: ldr w9, [x8, #4]
fffffff0096a00a8: str w9, [x23, #4]
fffffff0096a00ac: ldr w9, [x8, #8]
fffffff0096a00b0: str w9, [x23, #8]
fffffff0096a00b4: ldr w9, [x8, #12]
fffffff0096a00b8: str w9, [x23, #12]
fffffff0096a00bc: ldr w8, [x8, #16]
fffffff0096a00c0: str w8, [x23, #16]
fffffff0096a00c4: mov x0, x19
fffffff0096a00c8: bl 0xfffffff009698fa4
fffffff0096a00cc: cmp w0, #0x200
fffffff0096a00d0: b.cc 0xfffffff0096a0420
fffffff0096a00d4: ldr x8, [x19, #3152]
fffffff0096a00d8: add x8, x8, #0x20
fffffff0096a00dc: cmp x22, w22, sxtw
fffffff0096a00e0: add x9, x8, w22, sxtw
fffffff0096a00e4: add x16, x8, x22
fffffff0096a00e8: movk x16, #0x2bad, lsl #48
fffffff0096a00ec: csel x9, x9, x16, eq
fffffff0096a00f0: ldr x8, [x9]
fffffff0096a00f4: ldr w8, [x8, #20]
fffffff0096a00f8: b 0xfffffff0096a0424
fffffff0096a00fc: mov w8, #0x0
fffffff0096a0100: str w8, [x24, #652]
fffffff0096a0104: mov x0, x19
fffffff0096a0108: bl 0xfffffff009698fa4
fffffff0096a010c: cmp w0, #0x200
fffffff0096a0110: b.cc 0xfffffff0096a013c
fffffff0096a0114: ldr x8, [x19, #3152]
fffffff0096a0118: add x8, x8, #0x20
fffffff0096a011c: cmp x22, w22, sxtw
fffffff0096a0120: add x9, x8, w22, sxtw
fffffff0096a0124: add x16, x8, x22
fffffff0096a0128: movk x16, #0x2bad, lsl #48
fffffff0096a012c: csel x9, x9, x16, eq
fffffff0096a0130: ldr x8, [x9]
fffffff0096a0134: ldr w8, [x8, #380]
fffffff0096a0138: b 0xfffffff0096a0140
fffffff0096a013c: mov w8, #0x0
fffffff0096a0140: str w8, [x24, #656]
fffffff0096a0144: ldr x9, [x19, #3192]
fffffff0096a0148: ldr x8, [x19, #3152]
fffffff0096a014c: add x8, x8, #0x20
fffffff0096a0150: ldr x10, [sp, #40]
fffffff0096a0154: sub x20, x10, x28, lsl #4
fffffff0096a0158: cmp x20, w20, sxtw
fffffff0096a015c: add x10, x8, w20, sxtw
fffffff0096a0160: add x16, x8, x20
fffffff0096a0164: movk x16, #0x2bad, lsl #48
fffffff0096a0168: csel x10, x10, x16, eq
fffffff0096a016c: ldr x8, [x10]
fffffff0096a0170: cbz x9, 0xfffffff0096a01cc
fffffff0096a0174: ldr w9, [x8, #1280]
fffffff0096a0178: str w9, [x24, #2708]
fffffff0096a017c: ldr w9, [x8, #1284]
fffffff0096a0180: str w9, [x24, #2712]
fffffff0096a0184: ldr w9, [x8, #1288]
fffffff0096a0188: str w9, [x24, #2716]
fffffff0096a018c: ldr w9, [x8, #1296]
fffffff0096a0190: str w9, [x24, #2720]
fffffff0096a0194: ldr w9, [x8, #1304]
fffffff0096a0198: str w9, [x24, #2724]
fffffff0096a019c: ldr w9, [x8, #1312]
fffffff0096a01a0: str w9, [x24, #2728]
fffffff0096a01a4: ldr w9, [x8, #1320]
fffffff0096a01a8: str w9, [x24, #2732]
fffffff0096a01ac: ldr w9, [x8, #1328]
fffffff0096a01b0: str w9, [x24, #2736]
fffffff0096a01b4: ldr w9, [x8, #1336]
fffffff0096a01b8: str w9, [x24, #2740]
fffffff0096a01bc: ldr w9, [x8, #1344]
fffffff0096a01c0: str w9, [x24, #2744]
fffffff0096a01c4: ldr w9, [x8, #1352]
fffffff0096a01c8: str w9, [x24, #2748]
fffffff0096a01cc: ldr w9, [x8]
fffffff0096a01d0: tbz w9, #29, 0xfffffff0096a02ec
fffffff0096a01d4: ldr w9, [x8, #12]
fffffff0096a01d8: tst w9, #0x1ff0000
fffffff0096a01dc: b.eq 0xfffffff0096a0220
fffffff0096a01e0: mov x9, #0x0
fffffff0096a01e4: mov w10, #0x4b00
fffffff0096a01e8: add x10, x23, x10
fffffff0096a01ec: ldr w11, [x8, #12]
fffffff0096a01f0: ubfx x11, x11, #16, #9
fffffff0096a01f4: cmp x9, x11
fffffff0096a01f8: b.cs 0xfffffff0096a11e8
fffffff0096a01fc: lsl x11, x9, #2
fffffff0096a0200: orr x11, x11, #0x800
fffffff0096a0204: ldr w11, [x8, x11]
fffffff0096a0208: str w11, [x10, x9, lsl #2]
fffffff0096a020c: add x9, x9, #0x1
fffffff0096a0210: ldr w11, [x8, #12]
fffffff0096a0214: ubfx x11, x11, #16, #9
fffffff0096a0218: cmp x9, x11
fffffff0096a021c: b.cc 0xfffffff0096a01ec
fffffff0096a0220: mov x0, x19
fffffff0096a0224: bl 0xfffffff009698fa4
fffffff0096a0228: ldr x8, [x19, #3152]
fffffff0096a022c: add x8, x8, #0x20
fffffff0096a0230: cmp x20, w20, sxtw
fffffff0096a0234: add x9, x8, w20, sxtw
fffffff0096a0238: add x16, x8, x20
fffffff0096a023c: movk x16, #0x2bad, lsl #48
fffffff0096a0240: csel x9, x9, x16, eq
fffffff0096a0244: ldr x8, [x9]
fffffff0096a0248: ldr w9, [x8, #12]
fffffff0096a024c: and w9, w9, #0x1ff0000
fffffff0096a0250: cmp w0, #0x203
fffffff0096a0254: b.ls 0xfffffff0096a02a4
fffffff0096a0258: cbz w9, 0xfffffff0096a02ec
fffffff0096a025c: mov x9, #0x0
fffffff0096a0260: mov w10, #0x4ae0
fffffff0096a0264: add x10, x23, x10
fffffff0096a0268: mov w11, #0x4240
fffffff0096a026c: ldr w12, [x8, #12]
fffffff0096a0270: ubfx x12, x12, #16, #9
fffffff0096a0274: cmp x9, x12
fffffff0096a0278: b.cs 0xfffffff0096a11f4
fffffff0096a027c: orr x12, x11, x9, lsl #2
fffffff0096a0280: ldr w12, [x8, x12]
fffffff0096a0284: str w12, [x10, x9, lsl #2]
fffffff0096a0288: add x9, x9, #0x1
fffffff0096a028c: ldr w12, [x8, #12]
fffffff0096a0290: ubfx x12, x12, #16, #9
fffffff0096a0294: add x12, x12, #0x1f
fffffff0096a0298: cmp x9, x12, lsr #5
fffffff0096a029c: b.cc 0xfffffff0096a026c
fffffff0096a02a0: b 0xfffffff0096a02ec
fffffff0096a02a4: cbz w9, 0xfffffff0096a02ec
fffffff0096a02a8: mov x9, #0x0
fffffff0096a02ac: mov w10, #0x4ac0
fffffff0096a02b0: add x10, x23, x10
fffffff0096a02b4: mov w11, #0x740
fffffff0096a02b8: ldr w12, [x8, #12]
fffffff0096a02bc: ubfx x12, x12, #16, #9
fffffff0096a02c0: cmp x9, x12
fffffff0096a02c4: b.cs 0xfffffff0096a1200
fffffff0096a02c8: orr x12, x11, x9, lsl #2
fffffff0096a02cc: ldr w12, [x8, x12]
fffffff0096a02d0: str w12, [x10, x9, lsl #2]
fffffff0096a02d4: add x9, x9, #0x1
fffffff0096a02d8: ldr w12, [x8, #12]
fffffff0096a02dc: ubfx x12, x12, #16, #9
fffffff0096a02e0: add x12, x12, #0x1f
fffffff0096a02e4: cmp x9, x12, lsr #5
fffffff0096a02e8: b.cc 0xfffffff0096a02b8
fffffff0096a02ec: ldp x29, x30, [sp, #128]
fffffff0096a02f0: ldp x20, x19, [sp, #112]
fffffff0096a02f4: ldp x22, x21, [sp, #96]
fffffff0096a02f8: ldp x24, x23, [sp, #80]
fffffff0096a02fc: ldp x26, x25, [sp, #64]
fffffff0096a0300: ldp x28, x27, [sp, #48]
fffffff0096a0304: add sp, sp, #0x90
fffffff0096a0308: retab
fffffff0096a030c: mov x9, #0x0
fffffff0096a0310: mov w10, #0x422c
fffffff0096a0314: add x10, x23, x10
fffffff0096a0318: mov w11, #0x4400
fffffff0096a031c: ldr w12, [x8, #12]
fffffff0096a0320: cmp x9, x12, lsr #28
fffffff0096a0324: b.cs 0xfffffff0096a0334
fffffff0096a0328: add x12, x11, x9, lsl #6
fffffff0096a032c: ldr w12, [x8, x12]
fffffff0096a0330: b 0xfffffff0096a0338
fffffff0096a0334: mov w12, #0x0
fffffff0096a0338: str w12, [x10, x9, lsl #2]
fffffff0096a033c: add x9, x9, #0x1
fffffff0096a0340: cmp x9, #0x8
fffffff0096a0344: b.ne 0xfffffff0096a031c
fffffff0096a0348: mov x9, #0x0
fffffff0096a034c: mov w10, #0x424c
fffffff0096a0350: add x10, x23, x10
fffffff0096a0354: mov w11, #0x4408
fffffff0096a0358: ldr w12, [x8, #12]
fffffff0096a035c: cmp x9, x12, lsr #28
fffffff0096a0360: b.cs 0xfffffff0096a0370
fffffff0096a0364: add x12, x11, x9, lsl #6
fffffff0096a0368: ldr w12, [x8, x12]
fffffff0096a036c: b 0xfffffff0096a0374
fffffff0096a0370: mov w12, #0x0
fffffff0096a0374: str w12, [x10, x9, lsl #2]
fffffff0096a0378: add x9, x9, #0x1
fffffff0096a037c: cmp x9, #0x8
fffffff0096a0380: b.ne 0xfffffff0096a0358
fffffff0096a0384: mov x9, #0x0
fffffff0096a0388: mov w10, #0x426c
fffffff0096a038c: add x10, x23, x10
fffffff0096a0390: mov w11, #0x4410
fffffff0096a0394: ldr w12, [x8, #12]
fffffff0096a0398: cmp x9, x12, lsr #28
fffffff0096a039c: b.cs 0xfffffff0096a03ac
fffffff0096a03a0: add x12, x11, x9, lsl #6
fffffff0096a03a4: ldr w12, [x8, x12]
fffffff0096a03a8: b 0xfffffff0096a03b0
fffffff0096a03ac: mov w12, #0x0
fffffff0096a03b0: str w12, [x10, x9, lsl #2]
fffffff0096a03b4: add x9, x9, #0x1
fffffff0096a03b8: cmp x9, #0x8
fffffff0096a03bc: b.ne 0xfffffff0096a0394
fffffff0096a03c0: ldr w9, [x8]
fffffff0096a03c4: str w9, [x23]
fffffff0096a03c8: ldr w9, [x8, #4]
fffffff0096a03cc: str w9, [x23, #4]
fffffff0096a03d0: ldr w9, [x8, #8]
fffffff0096a03d4: str w9, [x23, #8]
fffffff0096a03d8: ldr w9, [x8, #12]
fffffff0096a03dc: str w9, [x23, #12]
fffffff0096a03e0: ldr w8, [x8, #16]
fffffff0096a03e4: str w8, [x23, #16]
fffffff0096a03e8: mov x0, x19
fffffff0096a03ec: bl 0xfffffff009698fa4
fffffff0096a03f0: cmp w0, #0x200
fffffff0096a03f4: b.cc 0xfffffff0096a0460
fffffff0096a03f8: ldr x8, [x19, #3152]
fffffff0096a03fc: add x8, x8, #0x20
fffffff0096a0400: cmp x22, w22, sxtw
fffffff0096a0404: add x9, x8, w22, sxtw
fffffff0096a0408: add x16, x8, x22
fffffff0096a040c: movk x16, #0x2bad, lsl #48
fffffff0096a0410: csel x9, x9, x16, eq
fffffff0096a0414: ldr x8, [x9]
fffffff0096a0418: ldr w8, [x8, #20]
fffffff0096a041c: b 0xfffffff0096a0464
fffffff0096a0420: mov w8, #0x0
fffffff0096a0424: str w8, [x23, #20]
fffffff0096a0428: mov x0, x19
fffffff0096a042c: bl 0xfffffff009698fa4
fffffff0096a0430: ldr x8, [x19, #3152]
fffffff0096a0434: add x8, x8, #0x20
fffffff0096a0438: cmp x22, w22, sxtw
fffffff0096a043c: add x9, x8, w22, sxtw
fffffff0096a0440: add x16, x8, x22
fffffff0096a0444: movk x16, #0x2bad, lsl #48
fffffff0096a0448: csel x9, x9, x16, eq
fffffff0096a044c: ldr x8, [x9]
fffffff0096a0450: cmp w0, #0x201
fffffff0096a0454: b.cc 0xfffffff0096a04a0
fffffff0096a0458: ldr w9, [x8, #24]
fffffff0096a045c: b 0xfffffff0096a04a4
fffffff0096a0460: mov w8, #0x0
fffffff0096a0464: str w8, [x23, #20]
fffffff0096a0468: mov x0, x19
fffffff0096a046c: bl 0xfffffff009698fa4
fffffff0096a0470: ldr x8, [x19, #3152]
fffffff0096a0474: add x8, x8, #0x20
fffffff0096a0478: cmp x22, w22, sxtw
fffffff0096a047c: add x9, x8, w22, sxtw
fffffff0096a0480: add x16, x8, x22
fffffff0096a0484: movk x16, #0x2bad, lsl #48
fffffff0096a0488: csel x9, x9, x16, eq
fffffff0096a048c: ldr x8, [x9]
fffffff0096a0490: cmp w0, #0x201
fffffff0096a0494: b.cc 0xfffffff0096a04f8
fffffff0096a0498: ldr w9, [x8, #24]
fffffff0096a049c: b 0xfffffff0096a04fc
fffffff0096a04a0: mov w9, #0x0
fffffff0096a04a4: str w9, [x23, #24]
fffffff0096a04a8: ldr w9, [x8, #128]
fffffff0096a04ac: str w9, [x23, #28]
fffffff0096a04b0: ldr w9, [x8, #132]
fffffff0096a04b4: str w9, [x23, #32]
fffffff0096a04b8: ldr w8, [x8, #136]
fffffff0096a04bc: str w8, [x23, #36]
fffffff0096a04c0: mov x0, x19
fffffff0096a04c4: bl 0xfffffff009698fa4
fffffff0096a04c8: ldr x8, [x19, #3152]
fffffff0096a04cc: add x8, x8, #0x20
fffffff0096a04d0: cmp x22, w22, sxtw
fffffff0096a04d4: add x9, x8, w22, sxtw
fffffff0096a04d8: add x16, x8, x22
fffffff0096a04dc: movk x16, #0x2bad, lsl #48
fffffff0096a04e0: csel x9, x9, x16, eq
fffffff0096a04e4: ldr x8, [x9]
fffffff0096a04e8: cmp w0, #0x200
fffffff0096a04ec: b.cc 0xfffffff0096a0550
fffffff0096a04f0: ldr w9, [x8, #140]
fffffff0096a04f4: b 0xfffffff0096a0554
fffffff0096a04f8: mov w9, #0x0
fffffff0096a04fc: str w9, [x23, #24]
fffffff0096a0500: ldr w9, [x8, #128]
fffffff0096a0504: str w9, [x23, #28]
fffffff0096a0508: ldr w9, [x8, #132]
fffffff0096a050c: str w9, [x23, #32]
fffffff0096a0510: ldr w8, [x8, #136]
fffffff0096a0514: str w8, [x23, #36]
fffffff0096a0518: mov x0, x19
fffffff0096a051c: bl 0xfffffff009698fa4
fffffff0096a0520: ldr x8, [x19, #3152]
fffffff0096a0524: add x8, x8, #0x20
fffffff0096a0528: cmp x22, w22, sxtw
fffffff0096a052c: add x9, x8, w22, sxtw
fffffff0096a0530: add x16, x8, x22
fffffff0096a0534: movk x16, #0x2bad, lsl #48
fffffff0096a0538: csel x9, x9, x16, eq
fffffff0096a053c: ldr x8, [x9]
fffffff0096a0540: cmp w0, #0x200
fffffff0096a0544: b.cc 0xfffffff0096a05a0
fffffff0096a0548: ldr w9, [x8, #140]
fffffff0096a054c: b 0xfffffff0096a05a4
fffffff0096a0550: mov w9, #0x0
fffffff0096a0554: str w9, [x23, #40]
fffffff0096a0558: ldr w9, [x8, #144]
fffffff0096a055c: str w9, [x23, #44]
fffffff0096a0560: ldr w8, [x8, #148]
fffffff0096a0564: str w8, [x23, #48]
fffffff0096a0568: mov x0, x19
fffffff0096a056c: bl 0xfffffff009698fa4
fffffff0096a0570: cmp w0, #0x200
fffffff0096a0574: b.cc 0xfffffff0096a05f0
fffffff0096a0578: ldr x8, [x19, #3152]
fffffff0096a057c: add x8, x8, #0x20
fffffff0096a0580: cmp x22, w22, sxtw
fffffff0096a0584: add x9, x8, w22, sxtw
fffffff0096a0588: add x16, x8, x22
fffffff0096a058c: movk x16, #0x2bad, lsl #48
fffffff0096a0590: csel x9, x9, x16, eq
fffffff0096a0594: ldr x8, [x9]
fffffff0096a0598: ldr w8, [x8, #152]
fffffff0096a059c: b 0xfffffff0096a05f4
fffffff0096a05a0: mov w9, #0x0
fffffff0096a05a4: str w9, [x23, #40]
fffffff0096a05a8: ldr w9, [x8, #144]
fffffff0096a05ac: str w9, [x23, #44]
fffffff0096a05b0: ldr w8, [x8, #148]
fffffff0096a05b4: str w8, [x23, #48]
fffffff0096a05b8: mov x0, x19
fffffff0096a05bc: bl 0xfffffff009698fa4
fffffff0096a05c0: cmp w0, #0x200
fffffff0096a05c4: b.cc 0xfffffff0096a0630
fffffff0096a05c8: ldr x8, [x19, #3152]
fffffff0096a05cc: add x8, x8, #0x20
fffffff0096a05d0: cmp x22, w22, sxtw
fffffff0096a05d4: add x9, x8, w22, sxtw
fffffff0096a05d8: add x16, x8, x22
fffffff0096a05dc: movk x16, #0x2bad, lsl #48
fffffff0096a05e0: csel x9, x9, x16, eq
fffffff0096a05e4: ldr x8, [x9]
fffffff0096a05e8: ldr w8, [x8, #152]
fffffff0096a05ec: b 0xfffffff0096a0634
fffffff0096a05f0: mov w8, #0x0
fffffff0096a05f4: str w8, [x23, #52]
fffffff0096a05f8: mov x0, x19
fffffff0096a05fc: bl 0xfffffff009698fa4
fffffff0096a0600: ldr x8, [x19, #3152]
fffffff0096a0604: add x8, x8, #0x20
fffffff0096a0608: cmp x22, w22, sxtw
fffffff0096a060c: add x9, x8, w22, sxtw
fffffff0096a0610: add x16, x8, x22
fffffff0096a0614: movk x16, #0x2bad, lsl #48
fffffff0096a0618: csel x9, x9, x16, eq
fffffff0096a061c: ldr x8, [x9]
fffffff0096a0620: cmp w0, #0x200
fffffff0096a0624: b.cc 0xfffffff0096a0670
fffffff0096a0628: ldr w9, [x8, #160]
fffffff0096a062c: b 0xfffffff0096a0674
fffffff0096a0630: mov w8, #0x0
fffffff0096a0634: str w8, [x23, #52]
fffffff0096a0638: mov x0, x19
fffffff0096a063c: bl 0xfffffff009698fa4
fffffff0096a0640: ldr x8, [x19, #3152]
fffffff0096a0644: add x8, x8, #0x20
fffffff0096a0648: cmp x22, w22, sxtw
fffffff0096a064c: add x9, x8, w22, sxtw
fffffff0096a0650: add x16, x8, x22
fffffff0096a0654: movk x16, #0x2bad, lsl #48
fffffff0096a0658: csel x9, x9, x16, eq
fffffff0096a065c: ldr x8, [x9]
fffffff0096a0660: cmp w0, #0x200
fffffff0096a0664: b.cc 0xfffffff0096a06e8
fffffff0096a0668: ldr w9, [x8, #160]
fffffff0096a066c: b 0xfffffff0096a06ec
fffffff0096a0670: mov w9, #0x0
fffffff0096a0674: str w9, [x23, #56]
fffffff0096a0678: ldr w9, [x8, #512]
fffffff0096a067c: str w9, [x23, #60]
fffffff0096a0680: ldr w9, [x8, #520]
fffffff0096a0684: str w9, [x23, #64]
fffffff0096a0688: ldr w9, [x8, #524]
fffffff0096a068c: str w9, [x23, #68]
fffffff0096a0690: ldr w9, [x8, #528]
fffffff0096a0694: str w9, [x23, #72]
fffffff0096a0698: ldr w9, [x8, #536]
fffffff0096a069c: str w9, [x23, #76]
fffffff0096a06a0: ldr w9, [x8, #544]
fffffff0096a06a4: str w9, [x23, #80]
fffffff0096a06a8: ldr w8, [x8, #548]
fffffff0096a06ac: str w8, [x23, #84]
fffffff0096a06b0: mov x0, x19
fffffff0096a06b4: bl 0xfffffff009698fa4
fffffff0096a06b8: cmp w0, #0x200
fffffff0096a06bc: b.cc 0xfffffff0096a0760
fffffff0096a06c0: ldr x8, [x19, #3152]
fffffff0096a06c4: add x8, x8, #0x20
fffffff0096a06c8: cmp x22, w22, sxtw
fffffff0096a06cc: add x9, x8, w22, sxtw
fffffff0096a06d0: add x16, x8, x22
fffffff0096a06d4: movk x16, #0x2bad, lsl #48
fffffff0096a06d8: csel x9, x9, x16, eq
fffffff0096a06dc: ldr x8, [x9]
fffffff0096a06e0: ldr w8, [x8, #768]
fffffff0096a06e4: b 0xfffffff0096a0764
fffffff0096a06e8: mov w9, #0x0
fffffff0096a06ec: str w9, [x23, #56]
fffffff0096a06f0: ldr w9, [x8, #512]
fffffff0096a06f4: str w9, [x23, #60]
fffffff0096a06f8: ldr w9, [x8, #520]
fffffff0096a06fc: str w9, [x23, #64]
fffffff0096a0700: ldr w9, [x8, #524]
fffffff0096a0704: str w9, [x23, #68]
fffffff0096a0708: ldr w9, [x8, #528]
fffffff0096a070c: str w9, [x23, #72]
fffffff0096a0710: ldr w9, [x8, #536]
fffffff0096a0714: str w9, [x23, #76]
fffffff0096a0718: ldr w9, [x8, #544]
fffffff0096a071c: str w9, [x23, #80]
fffffff0096a0720: ldr w8, [x8, #548]
fffffff0096a0724: str w8, [x23, #84]
fffffff0096a0728: mov x0, x19
fffffff0096a072c: bl 0xfffffff009698fa4
fffffff0096a0730: cmp w0, #0x200
fffffff0096a0734: b.cc 0xfffffff0096a07a0
fffffff0096a0738: ldr x8, [x19, #3152]
fffffff0096a073c: add x8, x8, #0x20
fffffff0096a0740: cmp x22, w22, sxtw
fffffff0096a0744: add x9, x8, w22, sxtw
fffffff0096a0748: add x16, x8, x22
fffffff0096a074c: movk x16, #0x2bad, lsl #48
fffffff0096a0750: csel x9, x9, x16, eq
fffffff0096a0754: ldr x8, [x9]
fffffff0096a0758: ldr w8, [x8, #768]
fffffff0096a075c: b 0xfffffff0096a07a4
fffffff0096a0760: mov w8, #0x0
fffffff0096a0764: str w8, [x23, #88]
fffffff0096a0768: mov x0, x19
fffffff0096a076c: bl 0xfffffff009698fa4
fffffff0096a0770: cmp w0, #0x200
fffffff0096a0774: b.cc 0xfffffff0096a07e0
fffffff0096a0778: ldr x8, [x19, #3152]
fffffff0096a077c: add x8, x8, #0x20
fffffff0096a0780: cmp x22, w22, sxtw
fffffff0096a0784: add x9, x8, w22, sxtw
fffffff0096a0788: add x16, x8, x22
fffffff0096a078c: movk x16, #0x2bad, lsl #48
fffffff0096a0790: csel x9, x9, x16, eq
fffffff0096a0794: ldr x8, [x9]
fffffff0096a0798: ldr w8, [x8, #776]
fffffff0096a079c: b 0xfffffff0096a07e4
fffffff0096a07a0: mov w8, #0x0
fffffff0096a07a4: str w8, [x23, #88]
fffffff0096a07a8: mov x0, x19
fffffff0096a07ac: bl 0xfffffff009698fa4
fffffff0096a07b0: cmp w0, #0x200
fffffff0096a07b4: b.cc 0xfffffff0096a0820
fffffff0096a07b8: ldr x8, [x19, #3152]
fffffff0096a07bc: add x8, x8, #0x20
fffffff0096a07c0: cmp x22, w22, sxtw
fffffff0096a07c4: add x9, x8, w22, sxtw
fffffff0096a07c8: add x16, x8, x22
fffffff0096a07cc: movk x16, #0x2bad, lsl #48
fffffff0096a07d0: csel x9, x9, x16, eq
fffffff0096a07d4: ldr x8, [x9]
fffffff0096a07d8: ldr w8, [x8, #776]
fffffff0096a07dc: b 0xfffffff0096a0824
fffffff0096a07e0: mov w8, #0x0
fffffff0096a07e4: str w8, [x23, #92]
fffffff0096a07e8: mov x0, x19
fffffff0096a07ec: bl 0xfffffff009698fa4
fffffff0096a07f0: cmp w0, #0x200
fffffff0096a07f4: b.cc 0xfffffff0096a0860
fffffff0096a07f8: ldr x8, [x19, #3152]
fffffff0096a07fc: add x8, x8, #0x20
fffffff0096a0800: cmp x22, w22, sxtw
fffffff0096a0804: add x9, x8, w22, sxtw
fffffff0096a0808: add x16, x8, x22
fffffff0096a080c: movk x16, #0x2bad, lsl #48
fffffff0096a0810: csel x9, x9, x16, eq
fffffff0096a0814: ldr x8, [x9]
fffffff0096a0818: ldr w8, [x8, #784]
fffffff0096a081c: b 0xfffffff0096a0864
fffffff0096a0820: mov w8, #0x0
fffffff0096a0824: str w8, [x23, #92]
fffffff0096a0828: mov x0, x19
fffffff0096a082c: bl 0xfffffff009698fa4
fffffff0096a0830: cmp w0, #0x200
fffffff0096a0834: b.cc 0xfffffff0096a08a0
fffffff0096a0838: ldr x8, [x19, #3152]
fffffff0096a083c: add x8, x8, #0x20
fffffff0096a0840: cmp x22, w22, sxtw
fffffff0096a0844: add x9, x8, w22, sxtw
fffffff0096a0848: add x16, x8, x22
fffffff0096a084c: movk x16, #0x2bad, lsl #48
fffffff0096a0850: csel x9, x9, x16, eq
fffffff0096a0854: ldr x8, [x9]
fffffff0096a0858: ldr w8, [x8, #784]
fffffff0096a085c: b 0xfffffff0096a08a4
fffffff0096a0860: mov w8, #0x0
fffffff0096a0864: str w8, [x23, #96]
fffffff0096a0868: mov x0, x19
fffffff0096a086c: bl 0xfffffff009698fa4
fffffff0096a0870: cmp w0, #0x200
fffffff0096a0874: b.cc 0xfffffff0096a08e0
fffffff0096a0878: ldr x8, [x19, #3152]
fffffff0096a087c: add x8, x8, #0x20
fffffff0096a0880: cmp x22, w22, sxtw
fffffff0096a0884: add x9, x8, w22, sxtw
fffffff0096a0888: add x16, x8, x22
fffffff0096a088c: movk x16, #0x2bad, lsl #48
fffffff0096a0890: csel x9, x9, x16, eq
fffffff0096a0894: ldr x8, [x9]
fffffff0096a0898: ldr w8, [x8, #792]
fffffff0096a089c: b 0xfffffff0096a08e4
fffffff0096a08a0: mov w8, #0x0
fffffff0096a08a4: str w8, [x23, #96]
fffffff0096a08a8: mov x0, x19
fffffff0096a08ac: bl 0xfffffff009698fa4
fffffff0096a08b0: cmp w0, #0x200
fffffff0096a08b4: b.cc 0xfffffff0096a0920
fffffff0096a08b8: ldr x8, [x19, #3152]
fffffff0096a08bc: add x8, x8, #0x20
fffffff0096a08c0: cmp x22, w22, sxtw
fffffff0096a08c4: add x9, x8, w22, sxtw
fffffff0096a08c8: add x16, x8, x22
fffffff0096a08cc: movk x16, #0x2bad, lsl #48
fffffff0096a08d0: csel x9, x9, x16, eq
fffffff0096a08d4: ldr x8, [x9]
fffffff0096a08d8: ldr w8, [x8, #792]
fffffff0096a08dc: b 0xfffffff0096a0924
fffffff0096a08e0: mov w8, #0x0
fffffff0096a08e4: str w8, [x23, #100]
fffffff0096a08e8: mov x0, x19
fffffff0096a08ec: bl 0xfffffff009698fa4
fffffff0096a08f0: cmp w0, #0x200
fffffff0096a08f4: b.cc 0xfffffff0096a0960
fffffff0096a08f8: ldr x8, [x19, #3152]
fffffff0096a08fc: add x8, x8, #0x20
fffffff0096a0900: cmp x22, w22, sxtw
fffffff0096a0904: add x9, x8, w22, sxtw
fffffff0096a0908: add x16, x8, x22
fffffff0096a090c: movk x16, #0x2bad, lsl #48
fffffff0096a0910: csel x9, x9, x16, eq
fffffff0096a0914: ldr x8, [x9]
fffffff0096a0918: ldr w8, [x8, #800]
fffffff0096a091c: b 0xfffffff0096a0964
fffffff0096a0920: mov w8, #0x0
fffffff0096a0924: str w8, [x23, #100]
fffffff0096a0928: mov x0, x19
fffffff0096a092c: bl 0xfffffff009698fa4
fffffff0096a0930: cmp w0, #0x200
fffffff0096a0934: b.cc 0xfffffff0096a09a0
fffffff0096a0938: ldr x8, [x19, #3152]
fffffff0096a093c: add x8, x8, #0x20
fffffff0096a0940: cmp x22, w22, sxtw
fffffff0096a0944: add x9, x8, w22, sxtw
fffffff0096a0948: add x16, x8, x22
fffffff0096a094c: movk x16, #0x2bad, lsl #48
fffffff0096a0950: csel x9, x9, x16, eq
fffffff0096a0954: ldr x8, [x9]
fffffff0096a0958: ldr w8, [x8, #800]
fffffff0096a095c: b 0xfffffff0096a09a4
fffffff0096a0960: mov w8, #0x0
fffffff0096a0964: str w8, [x23, #104]
fffffff0096a0968: mov x0, x19
fffffff0096a096c: bl 0xfffffff009698fa4
fffffff0096a0970: cmp w0, #0x200
fffffff0096a0974: b.cc 0xfffffff0096a09e0
fffffff0096a0978: ldr x8, [x19, #3152]
fffffff0096a097c: add x8, x8, #0x20
fffffff0096a0980: cmp x22, w22, sxtw
fffffff0096a0984: add x9, x8, w22, sxtw
fffffff0096a0988: add x16, x8, x22
fffffff0096a098c: movk x16, #0x2bad, lsl #48
fffffff0096a0990: csel x9, x9, x16, eq
fffffff0096a0994: ldr x8, [x9]
fffffff0096a0998: ldr w8, [x8, #808]
fffffff0096a099c: b 0xfffffff0096a09e4
fffffff0096a09a0: mov w8, #0x0
fffffff0096a09a4: str w8, [x23, #104]
fffffff0096a09a8: mov x0, x19
fffffff0096a09ac: bl 0xfffffff009698fa4
fffffff0096a09b0: cmp w0, #0x200
fffffff0096a09b4: b.cc 0xfffffff0096a0a20
fffffff0096a09b8: ldr x8, [x19, #3152]
fffffff0096a09bc: add x8, x8, #0x20
fffffff0096a09c0: cmp x22, w22, sxtw
fffffff0096a09c4: add x9, x8, w22, sxtw
fffffff0096a09c8: add x16, x8, x22
fffffff0096a09cc: movk x16, #0x2bad, lsl #48
fffffff0096a09d0: csel x9, x9, x16, eq
fffffff0096a09d4: ldr x8, [x9]
fffffff0096a09d8: ldr w8, [x8, #808]
fffffff0096a09dc: b 0xfffffff0096a0a24
fffffff0096a09e0: mov w8, #0x0
fffffff0096a09e4: str w8, [x23, #108]
fffffff0096a09e8: mov x0, x19
fffffff0096a09ec: bl 0xfffffff009698fa4
fffffff0096a09f0: cmp w0, #0x200
fffffff0096a09f4: b.cc 0xfffffff0096a0a60
fffffff0096a09f8: ldr x8, [x19, #3152]
fffffff0096a09fc: add x8, x8, #0x20
fffffff0096a0a00: cmp x22, w22, sxtw
fffffff0096a0a04: add x9, x8, w22, sxtw
fffffff0096a0a08: add x16, x8, x22
fffffff0096a0a0c: movk x16, #0x2bad, lsl #48
fffffff0096a0a10: csel x9, x9, x16, eq
fffffff0096a0a14: ldr x8, [x9]
fffffff0096a0a18: ldr w8, [x8, #816]
fffffff0096a0a1c: b 0xfffffff0096a0a64
fffffff0096a0a20: mov w8, #0x0
fffffff0096a0a24: str w8, [x23, #108]
fffffff0096a0a28: mov x0, x19
fffffff0096a0a2c: bl 0xfffffff009698fa4
fffffff0096a0a30: cmp w0, #0x200
fffffff0096a0a34: b.cc 0xfffffff0096a0aa0
fffffff0096a0a38: ldr x8, [x19, #3152]
fffffff0096a0a3c: add x8, x8, #0x20
fffffff0096a0a40: cmp x22, w22, sxtw
fffffff0096a0a44: add x9, x8, w22, sxtw
fffffff0096a0a48: add x16, x8, x22
fffffff0096a0a4c: movk x16, #0x2bad, lsl #48
fffffff0096a0a50: csel x9, x9, x16, eq
fffffff0096a0a54: ldr x8, [x9]
fffffff0096a0a58: ldr w8, [x8, #816]
fffffff0096a0a5c: b 0xfffffff0096a0aa4
fffffff0096a0a60: mov w8, #0x0
fffffff0096a0a64: str w8, [x23, #112]
fffffff0096a0a68: mov x0, x19
fffffff0096a0a6c: bl 0xfffffff009698fa4
fffffff0096a0a70: cmp w0, #0x200
fffffff0096a0a74: b.cc 0xfffffff0096a0ae0
fffffff0096a0a78: ldr x8, [x19, #3152]
fffffff0096a0a7c: add x8, x8, #0x20
fffffff0096a0a80: cmp x22, w22, sxtw
fffffff0096a0a84: add x9, x8, w22, sxtw
fffffff0096a0a88: add x16, x8, x22
fffffff0096a0a8c: movk x16, #0x2bad, lsl #48
fffffff0096a0a90: csel x9, x9, x16, eq
fffffff0096a0a94: ldr x8, [x9]
fffffff0096a0a98: ldr w8, [x8, #824]
fffffff0096a0a9c: b 0xfffffff0096a0ae4
fffffff0096a0aa0: mov w8, #0x0
fffffff0096a0aa4: str w8, [x23, #112]
fffffff0096a0aa8: mov x0, x19
fffffff0096a0aac: bl 0xfffffff009698fa4
fffffff0096a0ab0: cmp w0, #0x200
fffffff0096a0ab4: b.cc 0xfffffff0096a0b20
fffffff0096a0ab8: ldr x8, [x19, #3152]
fffffff0096a0abc: add x8, x8, #0x20
fffffff0096a0ac0: cmp x22, w22, sxtw
fffffff0096a0ac4: add x9, x8, w22, sxtw
fffffff0096a0ac8: add x16, x8, x22
fffffff0096a0acc: movk x16, #0x2bad, lsl #48
fffffff0096a0ad0: csel x9, x9, x16, eq
fffffff0096a0ad4: ldr x8, [x9]
fffffff0096a0ad8: ldr w8, [x8, #824]
fffffff0096a0adc: b 0xfffffff0096a0b24
fffffff0096a0ae0: mov w8, #0x0
fffffff0096a0ae4: str w8, [x23, #116]
fffffff0096a0ae8: mov x0, x19
fffffff0096a0aec: bl 0xfffffff009698fa4
fffffff0096a0af0: cmp w0, #0x200
fffffff0096a0af4: b.cc 0xfffffff0096a0b60
fffffff0096a0af8: ldr x8, [x19, #3152]
fffffff0096a0afc: add x8, x8, #0x20
fffffff0096a0b00: cmp x22, w22, sxtw
fffffff0096a0b04: add x9, x8, w22, sxtw
fffffff0096a0b08: add x16, x8, x22
fffffff0096a0b0c: movk x16, #0x2bad, lsl #48
fffffff0096a0b10: csel x9, x9, x16, eq
fffffff0096a0b14: ldr x8, [x9]
fffffff0096a0b18: ldr w8, [x8, #832]
fffffff0096a0b1c: b 0xfffffff0096a0b64
fffffff0096a0b20: mov w8, #0x0
fffffff0096a0b24: str w8, [x23, #116]
fffffff0096a0b28: mov x0, x19
fffffff0096a0b2c: bl 0xfffffff009698fa4
fffffff0096a0b30: cmp w0, #0x200
fffffff0096a0b34: b.cc 0xfffffff0096a0ba0
fffffff0096a0b38: ldr x8, [x19, #3152]
fffffff0096a0b3c: add x8, x8, #0x20
fffffff0096a0b40: cmp x22, w22, sxtw
fffffff0096a0b44: add x9, x8, w22, sxtw
fffffff0096a0b48: add x16, x8, x22
fffffff0096a0b4c: movk x16, #0x2bad, lsl #48
fffffff0096a0b50: csel x9, x9, x16, eq
fffffff0096a0b54: ldr x8, [x9]
fffffff0096a0b58: ldr w8, [x8, #832]
fffffff0096a0b5c: b 0xfffffff0096a0ba4
fffffff0096a0b60: mov w8, #0x0
fffffff0096a0b64: str w8, [x23, #120]
fffffff0096a0b68: mov x0, x19
fffffff0096a0b6c: bl 0xfffffff009698fa4
fffffff0096a0b70: cmp w0, #0x200
fffffff0096a0b74: b.cc 0xfffffff0096a0be0
fffffff0096a0b78: ldr x8, [x19, #3152]
fffffff0096a0b7c: add x8, x8, #0x20
fffffff0096a0b80: cmp x22, w22, sxtw
fffffff0096a0b84: add x9, x8, w22, sxtw
fffffff0096a0b88: add x16, x8, x22
fffffff0096a0b8c: movk x16, #0x2bad, lsl #48
fffffff0096a0b90: csel x9, x9, x16, eq
fffffff0096a0b94: ldr x8, [x9]
fffffff0096a0b98: ldr w8, [x8, #840]
fffffff0096a0b9c: b 0xfffffff0096a0be4
fffffff0096a0ba0: mov w8, #0x0
fffffff0096a0ba4: str w8, [x23, #120]
fffffff0096a0ba8: mov x0, x19
fffffff0096a0bac: bl 0xfffffff009698fa4
fffffff0096a0bb0: cmp w0, #0x200
fffffff0096a0bb4: b.cc 0xfffffff0096a0c20
fffffff0096a0bb8: ldr x8, [x19, #3152]
fffffff0096a0bbc: add x8, x8, #0x20
fffffff0096a0bc0: cmp x22, w22, sxtw
fffffff0096a0bc4: add x9, x8, w22, sxtw
fffffff0096a0bc8: add x16, x8, x22
fffffff0096a0bcc: movk x16, #0x2bad, lsl #48
fffffff0096a0bd0: csel x9, x9, x16, eq
fffffff0096a0bd4: ldr x8, [x9]
fffffff0096a0bd8: ldr w8, [x8, #840]
fffffff0096a0bdc: b 0xfffffff0096a0c24
fffffff0096a0be0: mov w8, #0x0
fffffff0096a0be4: str w8, [x23, #124]
fffffff0096a0be8: mov x0, x19
fffffff0096a0bec: bl 0xfffffff009698fa4
fffffff0096a0bf0: cmp w0, #0x200
fffffff0096a0bf4: b.cc 0xfffffff0096a0c60
fffffff0096a0bf8: ldr x8, [x19, #3152]
fffffff0096a0bfc: add x8, x8, #0x20
fffffff0096a0c00: cmp x22, w22, sxtw
fffffff0096a0c04: add x9, x8, w22, sxtw
fffffff0096a0c08: add x16, x8, x22
fffffff0096a0c0c: movk x16, #0x2bad, lsl #48
fffffff0096a0c10: csel x9, x9, x16, eq
fffffff0096a0c14: ldr x8, [x9]
fffffff0096a0c18: ldr w8, [x8, #848]
fffffff0096a0c1c: b 0xfffffff0096a0c64
fffffff0096a0c20: mov w8, #0x0
fffffff0096a0c24: str w8, [x23, #124]
fffffff0096a0c28: mov x0, x19
fffffff0096a0c2c: bl 0xfffffff009698fa4
fffffff0096a0c30: cmp w0, #0x200
fffffff0096a0c34: b.cc 0xfffffff0096a0ca0
fffffff0096a0c38: ldr x8, [x19, #3152]
fffffff0096a0c3c: add x8, x8, #0x20
fffffff0096a0c40: cmp x22, w22, sxtw
fffffff0096a0c44: add x9, x8, w22, sxtw
fffffff0096a0c48: add x16, x8, x22
fffffff0096a0c4c: movk x16, #0x2bad, lsl #48
fffffff0096a0c50: csel x9, x9, x16, eq
fffffff0096a0c54: ldr x8, [x9]
fffffff0096a0c58: ldr w8, [x8, #848]
fffffff0096a0c5c: b 0xfffffff0096a0ca4
fffffff0096a0c60: mov w8, #0x0
fffffff0096a0c64: str w8, [x23, #128]
fffffff0096a0c68: mov x0, x19
fffffff0096a0c6c: bl 0xfffffff009698fa4
fffffff0096a0c70: ldr x8, [x19, #3152]
fffffff0096a0c74: add x8, x8, #0x20
fffffff0096a0c78: cmp x22, w22, sxtw
fffffff0096a0c7c: add x9, x8, w22, sxtw
fffffff0096a0c80: add x16, x8, x22
fffffff0096a0c84: movk x16, #0x2bad, lsl #48
fffffff0096a0c88: csel x9, x9, x16, eq
fffffff0096a0c8c: ldr x8, [x9]
fffffff0096a0c90: cmp w0, #0x200
fffffff0096a0c94: b.cc 0xfffffff0096a0ce0
fffffff0096a0c98: ldr w9, [x8, #856]
fffffff0096a0c9c: b 0xfffffff0096a0ce4
fffffff0096a0ca0: mov w8, #0x0
fffffff0096a0ca4: str w8, [x23, #128]
fffffff0096a0ca8: mov x0, x19
fffffff0096a0cac: bl 0xfffffff009698fa4
fffffff0096a0cb0: ldr x8, [x19, #3152]
fffffff0096a0cb4: add x8, x8, #0x20
fffffff0096a0cb8: cmp x22, w22, sxtw
fffffff0096a0cbc: add x9, x8, w22, sxtw
fffffff0096a0cc0: add x16, x8, x22
fffffff0096a0cc4: movk x16, #0x2bad, lsl #48
fffffff0096a0cc8: csel x9, x9, x16, eq
fffffff0096a0ccc: ldr x8, [x9]
fffffff0096a0cd0: cmp w0, #0x200
fffffff0096a0cd4: b.cc 0xfffffff0096a0cf8
fffffff0096a0cd8: ldr w9, [x8, #856]
fffffff0096a0cdc: b 0xfffffff0096a0cfc
fffffff0096a0ce0: mov w9, #0x0
fffffff0096a0ce4: str w9, [x23, #132]
fffffff0096a0ce8: ldr w9, [x8, #4]
fffffff0096a0cec: tbnz w9, #4, 0xfffffff0096a0d10
fffffff0096a0cf0: mov w9, #0x0
fffffff0096a0cf4: b 0xfffffff0096a0d14
fffffff0096a0cf8: mov w9, #0x0
fffffff0096a0cfc: str w9, [x23, #132]
fffffff0096a0d00: ldr w9, [x8, #4]
fffffff0096a0d04: tbnz w9, #4, 0xfffffff0096a0d28
fffffff0096a0d08: mov w9, #0x0
fffffff0096a0d0c: b 0xfffffff0096a0d2c
fffffff0096a0d10: ldr w9, [x8, #1536]
fffffff0096a0d14: str w9, [x23, #136]
fffffff0096a0d18: ldr w9, [x8, #4]
fffffff0096a0d1c: tbnz w9, #4, 0xfffffff0096a0d40
fffffff0096a0d20: mov w9, #0x0
fffffff0096a0d24: b 0xfffffff0096a0d44
fffffff0096a0d28: ldr w9, [x8, #1536]
fffffff0096a0d2c: str w9, [x23, #136]
fffffff0096a0d30: ldr w9, [x8, #4]
fffffff0096a0d34: tbnz w9, #4, 0xfffffff0096a0f94
fffffff0096a0d38: mov w9, #0x0
fffffff0096a0d3c: b 0xfffffff0096a0f98
fffffff0096a0d40: ldr w9, [x8, #1540]
fffffff0096a0d44: mov x10, #0x0
fffffff0096a0d48: str w9, [x23, #140]
fffffff0096a0d4c: add x9, x23, #0x90
fffffff0096a0d50: mov w13, #0x1
fffffff0096a0d54: mov w11, #0x608
fffffff0096a0d58: mov x12, x13
fffffff0096a0d5c: ldr w13, [x8, #4]
fffffff0096a0d60: tbnz w13, #4, 0xfffffff0096a0d6c
fffffff0096a0d64: mov w14, #0x0
fffffff0096a0d68: b 0xfffffff0096a0d74
fffffff0096a0d6c: orr x13, x11, x10, lsl #2
fffffff0096a0d70: ldr w14, [x8, x13]
fffffff0096a0d74: mov w13, #0x0
fffffff0096a0d78: str w14, [x9, x10, lsl #2]
fffffff0096a0d7c: mov w10, #0x1
fffffff0096a0d80: tbnz w12, #0, 0xfffffff0096a0d58
fffffff0096a0d84: ldr w8, [x19, #3144]
fffffff0096a0d88: cbz w8, 0xfffffff0096a0dd0
fffffff0096a0d8c: mov x21, #0x0
fffffff0096a0d90: add x25, x23, #0x98
fffffff0096a0d94: mov x0, x19
fffffff0096a0d98: mov x1, x20
fffffff0096a0d9c: mov x2, x21
fffffff0096a0da0: bl 0xfffffff0096a2a48
fffffff0096a0da4: lsl x8, x21, #2
fffffff0096a0da8: cmp x8, w8, sxtw
fffffff0096a0dac: add x9, x25, w8, sxtw
fffffff0096a0db0: add x16, x25, x8
fffffff0096a0db4: movk x16, #0x2bad, lsl #48
fffffff0096a0db8: csel x9, x9, x16, eq
fffffff0096a0dbc: str w0, [x9]
fffffff0096a0dc0: add x21, x21, #0x1
fffffff0096a0dc4: ldr w8, [x19, #3144]
fffffff0096a0dc8: cmp x21, x8
fffffff0096a0dcc: b.cc 0xfffffff0096a0d94
fffffff0096a0dd0: ldr w8, [x19, #2460]
fffffff0096a0dd4: cbz w8, 0xfffffff0096a0e70
fffffff0096a0dd8: mov x21, #0x0
fffffff0096a0ddc: add x25, x23, #0xb8
fffffff0096a0de0: mov x0, x19
fffffff0096a0de4: mov x1, x20
fffffff0096a0de8: mov x2, x21
fffffff0096a0dec: bl 0xfffffff0096a2ac4
fffffff0096a0df0: lsl x8, x21, #2
fffffff0096a0df4: cmp x8, w8, sxtw
fffffff0096a0df8: add x9, x25, w8, sxtw
fffffff0096a0dfc: add x16, x25, x8
fffffff0096a0e00: movk x16, #0x2bad, lsl #48
fffffff0096a0e04: csel x9, x9, x16, eq
fffffff0096a0e08: str w0, [x9]
fffffff0096a0e0c: add x21, x21, #0x1
fffffff0096a0e10: ldr w8, [x19, #2460]
fffffff0096a0e14: cmp x21, x8
fffffff0096a0e18: b.cc 0xfffffff0096a0de0
fffffff0096a0e1c: cbz w8, 0xfffffff0096a0e70
fffffff0096a0e20: mov x21, #0x0
fffffff0096a0e24: add x25, x23, #0x4b8
fffffff0096a0e28: mov x0, x19
fffffff0096a0e2c: mov x1, x20
fffffff0096a0e30: mov x2, x21
fffffff0096a0e34: bl 0xfffffff0096a1e5c
fffffff0096a0e38: lsl x8, x21, #2
fffffff0096a0e3c: cmp x8, w8, sxtw
fffffff0096a0e40: add x9, x25, w8, sxtw
fffffff0096a0e44: add x16, x25, x8
fffffff0096a0e48: movk x16, #0x2bad, lsl #48
fffffff0096a0e4c: csel x9, x9, x16, eq
fffffff0096a0e50: str w0, [x9]
fffffff0096a0e54: add x21, x21, #0x1
fffffff0096a0e58: ldr w8, [x19, #2460]
fffffff0096a0e5c: cmp x21, x8
fffffff0096a0e60: b.cc 0xfffffff0096a0e28
fffffff0096a0e64: cmp w8, #0x0
fffffff0096a0e68: cset w8, eq
fffffff0096a0e6c: b 0xfffffff0096a0e74
fffffff0096a0e70: mov w8, #0x1
fffffff0096a0e74: tbnz w8, #0, 0xfffffff0096a0144
fffffff0096a0e78: eor w8, w27, #0x1
fffffff0096a0e7c: tbnz w8, #0, 0xfffffff0096a0144
fffffff0096a0e80: mov x21, #0x0
fffffff0096a0e84: mov w20, #0xfff4
fffffff0096a0e88: movk w20, #0x3fff, lsl #16
fffffff0096a0e8c: mov w8, #0x4294
fffffff0096a0e90: add x26, x23, x8
fffffff0096a0e94: mov w25, #0x2004
fffffff0096a0e98: mov x0, x19
fffffff0096a0e9c: bl 0xfffffff009698fa4
fffffff0096a0ea0: cmp w0, #0x202
fffffff0096a0ea4: b.cc 0xfffffff0096a0ed4
fffffff0096a0ea8: ldr x8, [x19, #3152]
fffffff0096a0eac: add x8, x8, #0x20
fffffff0096a0eb0: cmp x22, w22, sxtw
fffffff0096a0eb4: add x9, x8, w22, sxtw
fffffff0096a0eb8: add x16, x8, x22
fffffff0096a0ebc: movk x16, #0x2bad, lsl #48
fffffff0096a0ec0: csel x9, x9, x16, eq
fffffff0096a0ec4: ldr x8, [x9]
fffffff0096a0ec8: and x9, x25, x20
fffffff0096a0ecc: ldr w8, [x8, x9, lsl #2]
fffffff0096a0ed0: b 0xfffffff0096a0ed8
fffffff0096a0ed4: mov w8, #0x0
fffffff0096a0ed8: lsl x9, x21, #2
fffffff0096a0edc: cmp x9, w9, sxtw
fffffff0096a0ee0: add x10, x26, w9, sxtw
fffffff0096a0ee4: add x16, x26, x9
fffffff0096a0ee8: movk x16, #0x2bad, lsl #48
fffffff0096a0eec: csel x10, x10, x16, eq
fffffff0096a0ef0: str w8, [x10]
fffffff0096a0ef4: add x21, x21, #0x1
fffffff0096a0ef8: ldr w8, [x19, #2460]
fffffff0096a0efc: add x25, x25, #0x10
fffffff0096a0f00: cmp x21, x8
fffffff0096a0f04: b.cc 0xfffffff0096a0e98
fffffff0096a0f08: cbz w8, 0xfffffff0096a0144
fffffff0096a0f0c: mov x21, #0x0
fffffff0096a0f10: mov w8, #0x4694
fffffff0096a0f14: add x27, x23, x8
fffffff0096a0f18: mov w25, #0x2005
fffffff0096a0f1c: mov x0, x19
fffffff0096a0f20: bl 0xfffffff009698fa4
fffffff0096a0f24: cmp w0, #0x202
fffffff0096a0f28: b.cc 0xfffffff0096a0f5c
fffffff0096a0f2c: ldr x8, [x19, #3152]
fffffff0096a0f30: add x8, x8, #0x20
fffffff0096a0f34: cmp x22, w22, sxtw
fffffff0096a0f38: add x9, x8, w22, sxtw
fffffff0096a0f3c: add x16, x8, x22
fffffff0096a0f40: movk x16, #0x2bad, lsl #48
fffffff0096a0f44: csel x9, x9, x16, eq
fffffff0096a0f48: ldr x8, [x9]
fffffff0096a0f4c: add x9, x20, #0x1
fffffff0096a0f50: and x9, x25, x9
fffffff0096a0f54: ldr w8, [x8, x9, lsl #2]
fffffff0096a0f58: b 0xfffffff0096a0f60
fffffff0096a0f5c: mov w8, #0x0
fffffff0096a0f60: lsl x9, x21, #2
fffffff0096a0f64: cmp x9, w9, sxtw
fffffff0096a0f68: add x10, x27, w9, sxtw
fffffff0096a0f6c: add x16, x27, x9
fffffff0096a0f70: movk x16, #0x2bad, lsl #48
fffffff0096a0f74: csel x10, x10, x16, eq
fffffff0096a0f78: str w8, [x10]
fffffff0096a0f7c: add x21, x21, #0x1
fffffff0096a0f80: ldr w8, [x19, #2460]
fffffff0096a0f84: add x25, x25, #0x10
fffffff0096a0f88: cmp x21, x8
fffffff0096a0f8c: b.cc 0xfffffff0096a0f1c
fffffff0096a0f90: b 0xfffffff0096a0144
fffffff0096a0f94: ldr w9, [x8, #1540]
fffffff0096a0f98: mov x10, #0x0
fffffff0096a0f9c: str w9, [x23, #140]
fffffff0096a0fa0: add x9, x23, #0x90
fffffff0096a0fa4: mov w13, #0x1
fffffff0096a0fa8: mov w11, #0x608
fffffff0096a0fac: mov x12, x13
fffffff0096a0fb0: ldr w13, [x8, #4]
fffffff0096a0fb4: tbnz w13, #4, 0xfffffff0096a0fc0
fffffff0096a0fb8: mov w14, #0x0
fffffff0096a0fbc: b 0xfffffff0096a0fc8
fffffff0096a0fc0: orr x13, x11, x10, lsl #2
fffffff0096a0fc4: ldr w14, [x8, x13]
fffffff0096a0fc8: mov w13, #0x0
fffffff0096a0fcc: str w14, [x9, x10, lsl #2]
fffffff0096a0fd0: mov w10, #0x1
fffffff0096a0fd4: tbnz w12, #0, 0xfffffff0096a0fac
fffffff0096a0fd8: ldr w8, [x19, #3144]
fffffff0096a0fdc: cbz w8, 0xfffffff0096a1024
fffffff0096a0fe0: mov x21, #0x0
fffffff0096a0fe4: add x25, x23, #0x98
fffffff0096a0fe8: mov x0, x19
fffffff0096a0fec: mov x1, x20
fffffff0096a0ff0: mov x2, x21
fffffff0096a0ff4: bl 0xfffffff0096a2a48
fffffff0096a0ff8: lsl x8, x21, #2
fffffff0096a0ffc: cmp x8, w8, sxtw
fffffff0096a1000: add x9, x25, w8, sxtw
fffffff0096a1004: add x16, x25, x8
fffffff0096a1008: movk x16, #0x2bad, lsl #48
fffffff0096a100c: csel x9, x9, x16, eq
fffffff0096a1010: str w0, [x9]
fffffff0096a1014: add x21, x21, #0x1
fffffff0096a1018: ldr w8, [x19, #3144]
fffffff0096a101c: cmp x21, x8
fffffff0096a1020: b.cc 0xfffffff0096a0fe8
fffffff0096a1024: ldr w8, [x19, #2460]
fffffff0096a1028: cbz w8, 0xfffffff0096a10c4
fffffff0096a102c: mov x21, #0x0
fffffff0096a1030: add x25, x23, #0xb8
fffffff0096a1034: mov x0, x19
fffffff0096a1038: mov x1, x20
fffffff0096a103c: mov x2, x21
fffffff0096a1040: bl 0xfffffff0096a2ac4
fffffff0096a1044: lsl x8, x21, #2
fffffff0096a1048: cmp x8, w8, sxtw
fffffff0096a104c: add x9, x25, w8, sxtw
fffffff0096a1050: add x16, x25, x8
fffffff0096a1054: movk x16, #0x2bad, lsl #48
fffffff0096a1058: csel x9, x9, x16, eq
fffffff0096a105c: str w0, [x9]
fffffff0096a1060: add x21, x21, #0x1
fffffff0096a1064: ldr w8, [x19, #2460]
fffffff0096a1068: cmp x21, x8
fffffff0096a106c: b.cc 0xfffffff0096a1034
fffffff0096a1070: cbz w8, 0xfffffff0096a10c4
fffffff0096a1074: mov x21, #0x0
fffffff0096a1078: add x25, x23, #0x4b8
fffffff0096a107c: mov x0, x19
fffffff0096a1080: mov x1, x20
fffffff0096a1084: mov x2, x21
fffffff0096a1088: bl 0xfffffff0096a1e5c
fffffff0096a108c: lsl x8, x21, #2
fffffff0096a1090: cmp x8, w8, sxtw
fffffff0096a1094: add x9, x25, w8, sxtw
fffffff0096a1098: add x16, x25, x8
fffffff0096a109c: movk x16, #0x2bad, lsl #48
fffffff0096a10a0: csel x9, x9, x16, eq
fffffff0096a10a4: str w0, [x9]
fffffff0096a10a8: add x21, x21, #0x1
fffffff0096a10ac: ldr w8, [x19, #2460]
fffffff0096a10b0: cmp x21, x8
fffffff0096a10b4: b.cc 0xfffffff0096a107c
fffffff0096a10b8: cmp w8, #0x0
fffffff0096a10bc: cset w8, eq
fffffff0096a10c0: b 0xfffffff0096a10c8
fffffff0096a10c4: mov w8, #0x1
fffffff0096a10c8: tbnz w8, #0, 0xfffffff0096a0144
fffffff0096a10cc: eor w8, w27, #0x1
fffffff0096a10d0: tbnz w8, #0, 0xfffffff0096a0144
fffffff0096a10d4: mov x21, #0x0
fffffff0096a10d8: mov w20, #0xfff4
fffffff0096a10dc: movk w20, #0x3fff, lsl #16
fffffff0096a10e0: mov w8, #0x4294
fffffff0096a10e4: add x26, x23, x8
fffffff0096a10e8: mov w25, #0x2004
fffffff0096a10ec: mov x0, x19
fffffff0096a10f0: bl 0xfffffff009698fa4
fffffff0096a10f4: cmp w0, #0x202
fffffff0096a10f8: b.cc 0xfffffff0096a1128
fffffff0096a10fc: ldr x8, [x19, #3152]
fffffff0096a1100: add x8, x8, #0x20
fffffff0096a1104: cmp x22, w22, sxtw
fffffff0096a1108: add x9, x8, w22, sxtw
fffffff0096a110c: add x16, x8, x22
fffffff0096a1110: movk x16, #0x2bad, lsl #48
fffffff0096a1114: csel x9, x9, x16, eq
fffffff0096a1118: ldr x8, [x9]
fffffff0096a111c: and x9, x25, x20
fffffff0096a1120: ldr w8, [x8, x9, lsl #2]
fffffff0096a1124: b 0xfffffff0096a112c
fffffff0096a1128: mov w8, #0x0
fffffff0096a112c: lsl x9, x21, #2
fffffff0096a1130: cmp x9, w9, sxtw
fffffff0096a1134: add x10, x26, w9, sxtw
fffffff0096a1138: add x16, x26, x9
fffffff0096a113c: movk x16, #0x2bad, lsl #48
fffffff0096a1140: csel x10, x10, x16, eq
fffffff0096a1144: str w8, [x10]
fffffff0096a1148: add x21, x21, #0x1
fffffff0096a114c: ldr w8, [x19, #2460]
fffffff0096a1150: add x25, x25, #0x10
fffffff0096a1154: cmp x21, x8
fffffff0096a1158: b.cc 0xfffffff0096a10ec
fffffff0096a115c: cbz w8, 0xfffffff0096a0144
fffffff0096a1160: mov x21, #0x0
fffffff0096a1164: mov w8, #0x4694
fffffff0096a1168: add x27, x23, x8
fffffff0096a116c: mov w25, #0x2005
fffffff0096a1170: mov x0, x19
fffffff0096a1174: bl 0xfffffff009698fa4
fffffff0096a1178: cmp w0, #0x202
fffffff0096a117c: b.cc 0xfffffff0096a11b0
fffffff0096a1180: ldr x8, [x19, #3152]
fffffff0096a1184: add x8, x8, #0x20
fffffff0096a1188: cmp x22, w22, sxtw
fffffff0096a118c: add x9, x8, w22, sxtw
fffffff0096a1190: add x16, x8, x22
fffffff0096a1194: movk x16, #0x2bad, lsl #48
fffffff0096a1198: csel x9, x9, x16, eq
fffffff0096a119c: ldr x8, [x9]
fffffff0096a11a0: add x9, x20, #0x1
fffffff0096a11a4: and x9, x25, x9
fffffff0096a11a8: ldr w8, [x8, x9, lsl #2]
fffffff0096a11ac: b 0xfffffff0096a11b4
fffffff0096a11b0: mov w8, #0x0
fffffff0096a11b4: lsl x9, x21, #2
fffffff0096a11b8: cmp x9, w9, sxtw
fffffff0096a11bc: add x10, x27, w9, sxtw
fffffff0096a11c0: add x16, x27, x9
fffffff0096a11c4: movk x16, #0x2bad, lsl #48
fffffff0096a11c8: csel x10, x10, x16, eq
fffffff0096a11cc: str w8, [x10]
fffffff0096a11d0: add x21, x21, #0x1
fffffff0096a11d4: ldr w8, [x19, #2460]
fffffff0096a11d8: add x25, x25, #0x10
fffffff0096a11dc: cmp x21, x8
fffffff0096a11e0: b.cc 0xfffffff0096a1170
fffffff0096a11e4: b 0xfffffff0096a0144
fffffff0096a11e8: ldr x8, [x19, #3120]
fffffff0096a11ec: mov w9, #0x390
fffffff0096a11f0: b 0xfffffff0096a1208
fffffff0096a11f4: ldr x8, [x19, #3120]
fffffff0096a11f8: mov w9, #0x3a2
fffffff0096a11fc: b 0xfffffff0096a1208
fffffff0096a1200: ldr x8, [x19, #3120]
fffffff0096a1204: mov w9, #0x39c
fffffff0096a1208: adrp x10, 0xfffffff0077b5000
fffffff0096a120c: add x10, x10, #0x59f
fffffff0096a1210: stp x10, x9, [sp, #8]
fffffff0096a1214: str x8, [sp]
fffffff0096a1218: adrp x0, 0xfffffff0077b2000
fffffff0096a121c: add x0, x0, #0xfa1
fffffff0096a1220: bl 0xfffffff0096a3770
fffffff0096a1224: bti c
fffffff0096a1228: pacibsp
fffffff0096a122c: stp x20, x19, [sp, #-32]!
fffffff0096a1230: stp x29, x30, [sp, #16]
fffffff0096a1234: add x29, sp, #0x10
fffffff0096a1238: mov w8, #0x16a8
fffffff0096a123c: add x9, x0, x8
fffffff0096a1240: ubfiz x10, x1, #5, #32
fffffff0096a1244: cmp x10, w10, sxtw
fffffff0096a1248: add x8, x9, w10, sxtw
fffffff0096a124c: add x16, x9, x10
fffffff0096a1250: movk x16, #0x2bad, lsl #48
fffffff0096a1254: csel x8, x8, x16, eq
fffffff0096a1258: ldr x19, [x8, #16]
fffffff0096a125c: cbz x19, 0xfffffff0096a126c
fffffff0096a1260: ldr w1, [x8, #24]
fffffff0096a1264: bl 0xfffffff0096a2c50
fffffff0096a1268: str w0, [x19]
fffffff0096a126c: ldp x29, x30, [sp, #16]
fffffff0096a1270: ldp x20, x19, [sp], #32
fffffff0096a1274: retab
fffffff0096a1278: bti c
fffffff0096a127c: pacibsp
fffffff0096a1280: sub sp, sp, #0x30
fffffff0096a1284: stp x29, x30, [sp, #32]
fffffff0096a1288: add x29, sp, #0x20
fffffff0096a128c: mov w8, #0x1730
fffffff0096a1290: add x14, x0, x8
fffffff0096a1294: ubfiz x9, x1, #5, #32
fffffff0096a1298: cmp x9, w9, sxtw
fffffff0096a129c: add x8, x14, w9, sxtw
fffffff0096a12a0: add x16, x14, x9
fffffff0096a12a4: movk x16, #0x2bad, lsl #48
fffffff0096a12a8: csel x8, x8, x16, eq
fffffff0096a12ac: ldr x13, [x8, #16]
fffffff0096a12b0: cbz x13, 0xfffffff0096a1584
fffffff0096a12b4: ldr w9, [x8, #24]
fffffff0096a12b8: ldr x8, [x0, #3152]
fffffff0096a12bc: add x8, x8, #0x20
fffffff0096a12c0: lsl x10, x9, #7
fffffff0096a12c4: sub x9, x10, x9, lsl #4
fffffff0096a12c8: cmp x9, w9, sxtw
fffffff0096a12cc: add x10, x8, w9, sxtw
fffffff0096a12d0: add x16, x8, x9
fffffff0096a12d4: movk x16, #0x2bad, lsl #48
fffffff0096a12d8: csel x10, x10, x16, eq
fffffff0096a12dc: ldr x9, [x10]
fffffff0096a12e0: ldr w9, [x9, #4]
fffffff0096a12e4: ubfx x9, x9, #8, #8
fffffff0096a12e8: cmp w9, #0x41
fffffff0096a12ec: b.cs 0xfffffff0096a15f0
fffffff0096a12f0: ldr w10, [x0, #2460]
fffffff0096a12f4: cmp w10, #0x100
fffffff0096a12f8: b.hi 0xfffffff0096a15fc
fffffff0096a12fc: cbz w9, 0xfffffff0096a1584
fffffff0096a1300: mov x15, #0x0
fffffff0096a1304: mov x17, #0x0
fffffff0096a1308: mov w12, w1
fffffff0096a130c: add x11, x10, #0x1f
fffffff0096a1310: lsr x11, x11, #5
fffffff0096a1314: mov w16, #0x18
fffffff0096a1318: orr x16, x16, x12, lsl #5
fffffff0096a131c: lsl x2, x9, #6
fffffff0096a1320: cmp x16, w16, sxtw
fffffff0096a1324: add x12, x14, w16, sxtw
fffffff0096a1328: add x16, x14, x16
fffffff0096a132c: movk x16, #0x2bad, lsl #48
fffffff0096a1330: csel x12, x12, x16, eq
fffffff0096a1334: mov w14, #0x70
fffffff0096a1338: ldr w16, [x0, #5928]
fffffff0096a133c: cmp w1, w16
fffffff0096a1340: b.cs 0xfffffff0096a15b4
fffffff0096a1344: ldr w16, [x12]
fffffff0096a1348: umull x16, w16, w14
fffffff0096a134c: add x16, x16, #0x10
fffffff0096a1350: cmp x16, w16, sxtw
fffffff0096a1354: add x3, x8, w16, sxtw
fffffff0096a1358: add x16, x8, x16
fffffff0096a135c: movk x16, #0x2bad, lsl #48
fffffff0096a1360: csel x3, x3, x16, eq
fffffff0096a1364: ldr x16, [x3]
fffffff0096a1368: ldr x16, [x16]
fffffff0096a136c: lsl x3, x17, #6
fffffff0096a1370: ldr w16, [x16, x3]
fffffff0096a1374: str w16, [x13, x17, lsl #2]
fffffff0096a1378: add x17, x17, #0x1
fffffff0096a137c: add x15, x15, #0x40
fffffff0096a1380: cmp x2, x15
fffffff0096a1384: b.ne 0xfffffff0096a1338
fffffff0096a1388: mov x14, #0x0
fffffff0096a138c: add x15, x13, #0x100
fffffff0096a1390: mov w17, #0x70
fffffff0096a1394: mov w2, #0x8
fffffff0096a1398: mov x3, x9
fffffff0096a139c: ldr w16, [x0, #5928]
fffffff0096a13a0: cmp w1, w16
fffffff0096a13a4: b.cs 0xfffffff0096a15c0
fffffff0096a13a8: ldr w16, [x12]
fffffff0096a13ac: umull x16, w16, w17
fffffff0096a13b0: add x16, x16, #0x10
fffffff0096a13b4: cmp x16, w16, sxtw
fffffff0096a13b8: add x4, x8, w16, sxtw
fffffff0096a13bc: add x16, x8, x16
fffffff0096a13c0: movk x16, #0x2bad, lsl #48
fffffff0096a13c4: csel x4, x4, x16, eq
fffffff0096a13c8: ldr x16, [x4]
fffffff0096a13cc: ldr x16, [x16]
fffffff0096a13d0: orr x4, x2, x14, lsl #6
fffffff0096a13d4: ldr w16, [x16, x4]
fffffff0096a13d8: str w16, [x15, x14, lsl #2]
fffffff0096a13dc: add x14, x14, #0x1
fffffff0096a13e0: subs x3, x3, #0x1
fffffff0096a13e4: b.ne 0xfffffff0096a139c
fffffff0096a13e8: mov x14, #0x0
fffffff0096a13ec: add x15, x13, #0x200
fffffff0096a13f0: mov w17, #0x70
fffffff0096a13f4: mov w2, #0xc
fffffff0096a13f8: mov x3, x9
fffffff0096a13fc: ldr w16, [x0, #5928]
fffffff0096a1400: cmp w1, w16
fffffff0096a1404: b.cs 0xfffffff0096a15cc
fffffff0096a1408: ldr w16, [x12]
fffffff0096a140c: umull x16, w16, w17
fffffff0096a1410: add x16, x16, #0x10
fffffff0096a1414: cmp x16, w16, sxtw
fffffff0096a1418: add x4, x8, w16, sxtw
fffffff0096a141c: add x16, x8, x16
fffffff0096a1420: movk x16, #0x2bad, lsl #48
fffffff0096a1424: csel x4, x4, x16, eq
fffffff0096a1428: ldr x16, [x4]
fffffff0096a142c: ldr x16, [x16]
fffffff0096a1430: orr x4, x2, x14, lsl #6
fffffff0096a1434: ldr w16, [x16, x4]
fffffff0096a1438: str w16, [x15, x14, lsl #2]
fffffff0096a143c: add x14, x14, #0x1
fffffff0096a1440: subs x3, x3, #0x1
fffffff0096a1444: b.ne 0xfffffff0096a13fc
fffffff0096a1448: mov x14, #0x0
fffffff0096a144c: add x15, x13, #0x300
fffffff0096a1450: mov w17, #0x70
fffffff0096a1454: mov w2, #0x10
fffffff0096a1458: mov x3, x9
fffffff0096a145c: ldr w16, [x0, #5928]
fffffff0096a1460: cmp w1, w16
fffffff0096a1464: b.cs 0xfffffff0096a15d8
fffffff0096a1468: ldr w16, [x12]
fffffff0096a146c: umull x16, w16, w17
fffffff0096a1470: add x16, x16, #0x10
fffffff0096a1474: cmp x16, w16, sxtw
fffffff0096a1478: add x4, x8, w16, sxtw
fffffff0096a147c: add x16, x8, x16
fffffff0096a1480: movk x16, #0x2bad, lsl #48
fffffff0096a1484: csel x4, x4, x16, eq
fffffff0096a1488: ldr x16, [x4]
fffffff0096a148c: ldr x16, [x16]
fffffff0096a1490: orr x4, x2, x14, lsl #6
fffffff0096a1494: ldr w16, [x16, x4]
fffffff0096a1498: str w16, [x15, x14, lsl #2]
fffffff0096a149c: add x14, x14, #0x1
fffffff0096a14a0: subs x3, x3, #0x1
fffffff0096a14a4: b.ne 0xfffffff0096a145c
fffffff0096a14a8: mov x14, #0x0
fffffff0096a14ac: add x15, x13, #0x400
fffffff0096a14b0: mov w17, #0x70
fffffff0096a14b4: mov w2, #0x14
fffffff0096a14b8: mov x3, x9
fffffff0096a14bc: ldr w16, [x0, #5928]
fffffff0096a14c0: cmp w1, w16
fffffff0096a14c4: b.cs 0xfffffff0096a15e4
fffffff0096a14c8: ldr w16, [x12]
fffffff0096a14cc: umull x16, w16, w17
fffffff0096a14d0: add x16, x16, #0x10
fffffff0096a14d4: cmp x16, w16, sxtw
fffffff0096a14d8: add x4, x8, w16, sxtw
fffffff0096a14dc: add x16, x8, x16
fffffff0096a14e0: movk x16, #0x2bad, lsl #48
fffffff0096a14e4: csel x4, x4, x16, eq
fffffff0096a14e8: ldr x16, [x4]
fffffff0096a14ec: ldr x16, [x16]
fffffff0096a14f0: orr x4, x2, x14, lsl #6
fffffff0096a14f4: ldr w16, [x16, x4]
fffffff0096a14f8: str w16, [x15, x14, lsl #2]
fffffff0096a14fc: add x14, x14, #0x1
fffffff0096a1500: subs x3, x3, #0x1
fffffff0096a1504: b.ne 0xfffffff0096a14bc
fffffff0096a1508: mov x14, #0x0
fffffff0096a150c: add x13, x13, #0x500
fffffff0096a1510: mov w15, #0x8
fffffff0096a1514: mov w17, #0x70
fffffff0096a1518: cbz w10, 0xfffffff0096a1578
fffffff0096a151c: mov x2, #0x0
fffffff0096a1520: add x3, x13, x14, lsl #5
fffffff0096a1524: orr x4, x15, x14, lsl #4
fffffff0096a1528: ldr w16, [x0, #5928]
fffffff0096a152c: cmp w1, w16
fffffff0096a1530: ccmp x2, #0x8, #0x2, cc
fffffff0096a1534: b.cs 0xfffffff0096a1590
fffffff0096a1538: ldr w16, [x12]
fffffff0096a153c: orr x5, x2, x4
fffffff0096a1540: umull x16, w16, w17
fffffff0096a1544: add x16, x16, #0x10
fffffff0096a1548: cmp x16, w16, sxtw
fffffff0096a154c: add x6, x8, w16, sxtw
fffffff0096a1550: add x16, x8, x16
fffffff0096a1554: movk x16, #0x2bad, lsl #48
fffffff0096a1558: csel x6, x6, x16, eq
fffffff0096a155c: ldr x16, [x6]
fffffff0096a1560: ldr x16, [x16]
fffffff0096a1564: ldr w16, [x16, x5, lsl #2]
fffffff0096a1568: str w16, [x3], #4
fffffff0096a156c: add x2, x2, #0x1
fffffff0096a1570: cmp x11, x2
fffffff0096a1574: b.ne 0xfffffff0096a1528
fffffff0096a1578: add x14, x14, #0x1
fffffff0096a157c: cmp x14, x9
fffffff0096a1580: b.ne 0xfffffff0096a1518
fffffff0096a1584: ldp x29, x30, [sp, #32]
fffffff0096a1588: add sp, sp, #0x30
fffffff0096a158c: retab
fffffff0096a1590: ldr x8, [x0, #3120]
fffffff0096a1594: mov w9, #0x4f0
fffffff0096a1598: adrp x10, 0xfffffff0077b5000
fffffff0096a159c: add x10, x10, #0x59f
fffffff0096a15a0: stp x10, x9, [sp, #8]
fffffff0096a15a4: str x8, [sp]
fffffff0096a15a8: adrp x0, 0xfffffff0077b2000
fffffff0096a15ac: add x0, x0, #0xfa1
fffffff0096a15b0: bl 0xfffffff0096a3770
fffffff0096a15b4: ldr x8, [x0, #3120]
fffffff0096a15b8: mov w9, #0x4e9
fffffff0096a15bc: b 0xfffffff0096a1598
fffffff0096a15c0: ldr x8, [x0, #3120]
fffffff0096a15c4: mov w9, #0x4ea
fffffff0096a15c8: b 0xfffffff0096a1598
fffffff0096a15cc: ldr x8, [x0, #3120]
fffffff0096a15d0: mov w9, #0x4eb
fffffff0096a15d4: b 0xfffffff0096a1598
fffffff0096a15d8: ldr x8, [x0, #3120]
fffffff0096a15dc: mov w9, #0x4ec
fffffff0096a15e0: b 0xfffffff0096a1598
fffffff0096a15e4: ldr x8, [x0, #3120]
fffffff0096a15e8: mov w9, #0x4ed
fffffff0096a15ec: b 0xfffffff0096a1598
fffffff0096a15f0: ldr x8, [x0, #3120]
fffffff0096a15f4: mov w9, #0x13f2
fffffff0096a15f8: b 0xfffffff0096a1604
fffffff0096a15fc: ldr x8, [x0, #3120]
fffffff0096a1600: mov w9, #0x13f5
fffffff0096a1604: adrp x10, 0xfffffff0077b2000
fffffff0096a1608: add x10, x10, #0xfbc
fffffff0096a160c: b 0xfffffff0096a15a0
fffffff0096a1610: bti c
fffffff0096a1614: pacibsp
fffffff0096a1618: sub sp, sp, #0x60
fffffff0096a161c: stp x22, x21, [sp, #48]
fffffff0096a1620: stp x20, x19, [sp, #64]
fffffff0096a1624: stp x29, x30, [sp, #80]
fffffff0096a1628: add x29, sp, #0x50
fffffff0096a162c: mov x19, x1
fffffff0096a1630: mov x20, x0
fffffff0096a1634: ldr x8, [x0, #3152]
fffffff0096a1638: add x8, x8, #0x20
fffffff0096a163c: mov w9, #0x70
fffffff0096a1640: umull x9, w1, w9
fffffff0096a1644: cmp x9, w9, sxtw
fffffff0096a1648: add x10, x8, w9, sxtw
fffffff0096a164c: add x16, x8, x9
fffffff0096a1650: movk x16, #0x2bad, lsl #48
fffffff0096a1654: csel x10, x10, x16, eq
fffffff0096a1658: ldr x8, [x10]
fffffff0096a165c: ldr w10, [x8]
fffffff0096a1660: ubfx w9, w10, #24, #4
fffffff0096a1664: cmp w9, #0xe
fffffff0096a1668: b.ne 0xfffffff0096a1744
fffffff0096a166c: tbnz w10, #31, 0xfffffff0096a1678
fffffff0096a1670: ldr w9, [x20, #2440]
fffffff0096a1674: tbnz w9, #1, 0xfffffff0096a1778
fffffff0096a1678: ldr w8, [x8, #4]
fffffff0096a167c: tbnz w8, #0, 0xfffffff0096a1708
fffffff0096a1680: ldr w8, [x20, #2460]
fffffff0096a1684: cbz w8, 0xfffffff0096a1708
fffffff0096a1688: mov x21, #0x0
fffffff0096a168c: mov x22, x20
fffffff0096a1690: movk x22, #0xcda1, lsl #48
fffffff0096a1694: ldr x16, [x20]
fffffff0096a1698: autda x16, x22
fffffff0096a169c: mov x17, #0x560
fffffff0096a16a0: add x16, x16, x17
fffffff0096a16a4: ldr x8, [x16]
fffffff0096a16a8: mov x0, x20
fffffff0096a16ac: mov x1, x21
fffffff0096a16b0: movk x16, #0x58ff, lsl #48
fffffff0096a16b4: blraa x8, x16
fffffff0096a16b8: cbz w0, 0xfffffff0096a16f8
fffffff0096a16bc: ldr x16, [x20]
fffffff0096a16c0: autda x16, x22
fffffff0096a16c4: mov x17, #0x570
fffffff0096a16c8: add x16, x16, x17
fffffff0096a16cc: ldr x8, [x16]
fffffff0096a16d0: mov x0, x20
fffffff0096a16d4: mov x1, x21
fffffff0096a16d8: movk x16, #0x15fd, lsl #48
fffffff0096a16dc: blraa x8, x16
fffffff0096a16e0: cbz w0, 0xfffffff0096a16f8
fffffff0096a16e4: ldr x8, [x20, #3152]
fffffff0096a16e8: add x8, x8, #0x1e0
fffffff0096a16ec: ldr x8, [x8, x21, lsl #3]
fffffff0096a16f0: ldr x8, [x8]
fffffff0096a16f4: cbz x8, 0xfffffff0096a171c
fffffff0096a16f8: add x21, x21, #0x1
fffffff0096a16fc: ldr w8, [x20, #2460]
fffffff0096a1700: cmp x21, x8
fffffff0096a1704: b.cc 0xfffffff0096a1694
fffffff0096a1708: ldp x29, x30, [sp, #80]
fffffff0096a170c: ldp x20, x19, [sp, #64]
fffffff0096a1710: ldp x22, x21, [sp, #48]
fffffff0096a1714: add sp, sp, #0x60
fffffff0096a1718: retab
fffffff0096a171c: ldr x8, [x20, #3120]
fffffff0096a1720: mov w9, #0x1091
fffffff0096a1724: str x9, [sp, #32]
fffffff0096a1728: adrp x9, 0xfffffff0077b3000
fffffff0096a172c: add x9, x9, #0x61
fffffff0096a1730: stp x21, x9, [sp, #16]
fffffff0096a1734: stp x8, x19, [sp]
fffffff0096a1738: adrp x0, 0xfffffff0077b4000
fffffff0096a173c: add x0, x0, #0x6f1
fffffff0096a1740: bl 0xfffffff0096a3770
fffffff0096a1744: ldr x8, [x20, #3120]
fffffff0096a1748: mov w10, #0x1
fffffff0096a174c: lsl w9, w10, w9
fffffff0096a1750: ldr w10, [x20, #2468]
fffffff0096a1754: mov w11, #0x107e
fffffff0096a1758: adrp x12, 0xfffffff0077b3000
fffffff0096a175c: add x12, x12, #0x61
fffffff0096a1760: stp x12, x11, [sp, #32]
fffffff0096a1764: stp x10, x9, [sp, #16]
fffffff0096a1768: stp x8, x19, [sp]
fffffff0096a176c: adrp x0, 0xfffffff0077b4000
fffffff0096a1770: add x0, x0, #0x639
fffffff0096a1774: bl 0xfffffff0096a3770
fffffff0096a1778: ldr x8, [x20, #3120]
fffffff0096a177c: adrp x9, 0xfffffff0077b3000
fffffff0096a1780: add x9, x9, #0x61
fffffff0096a1784: mov w10, #0x1086
fffffff0096a1788: stp x9, x10, [sp, #32]
fffffff0096a178c: mov w9, #0x1
fffffff0096a1790: stp x9, xzr, [sp, #16]
fffffff0096a1794: stp x8, x19, [sp]
fffffff0096a1798: adrp x0, 0xfffffff0077b4000
fffffff0096a179c: add x0, x0, #0x685
fffffff0096a17a0: bl 0xfffffff0096a3770
fffffff0096a17a4: bti c
fffffff0096a17a8: pacibsp
fffffff0096a17ac: sub sp, sp, #0x50
fffffff0096a17b0: stp x22, x21, [sp, #32]
fffffff0096a17b4: stp x20, x19, [sp, #48]
fffffff0096a17b8: stp x29, x30, [sp, #64]
fffffff0096a17bc: add x29, sp, #0x40
fffffff0096a17c0: ldrb w8, [x0, #2456]
fffffff0096a17c4: tbz w8, #0, 0xfffffff0096a1914
fffffff0096a17c8: mov x19, x0
fffffff0096a17cc: mov w8, #0x14e0
fffffff0096a17d0: add x8, x0, x8
fffffff0096a17d4: ubfiz x9, x1, #7, #32
fffffff0096a17d8: sub x9, x9, w1, uxtw #4
fffffff0096a17dc: cmp x9, w9, sxtw
fffffff0096a17e0: add x21, x8, w9, sxtw
fffffff0096a17e4: add x16, x8, x9
fffffff0096a17e8: movk x16, #0x2bad, lsl #48
fffffff0096a17ec: csel x21, x21, x16, eq
fffffff0096a17f0: ldr x8, [x21, #16]
fffffff0096a17f4: cbnz x8, 0xfffffff0096a1914
fffffff0096a17f8: ldrb w8, [x19, #3168]
fffffff0096a17fc: tbz w8, #0, 0xfffffff0096a1928
fffffff0096a1800: mov w22, w1
fffffff0096a1804: adrp x0, 0xfffffff008098000
fffffff0096a1808: add x0, x0, #0xf98
fffffff0096a180c: bl 0xfffffff0096a3580
fffffff0096a1810: mov x20, x0
fffffff0096a1814: ldr x8, [x19, #3152]
fffffff0096a1818: add x8, x8, #0x20
fffffff0096a181c: lsl x9, x22, #7
fffffff0096a1820: sub x22, x9, x22, lsl #4
fffffff0096a1824: cmp x22, w22, sxtw
fffffff0096a1828: add x9, x8, w22, sxtw
fffffff0096a182c: add x16, x8, x22
fffffff0096a1830: movk x16, #0x2bad, lsl #48
fffffff0096a1834: csel x9, x9, x16, eq
fffffff0096a1838: ldr x8, [x9]
fffffff0096a183c: ldr w9, [x8]
fffffff0096a1840: and w9, w9, #0xfff
fffffff0096a1844: ldr w8, [x8]
fffffff0096a1848: ubfx w8, w8, #20, #3
fffffff0096a184c: lsl w8, w9, w8
fffffff0096a1850: lsl w9, w8, #3
fffffff0096a1854: str w9, [x21, #32]
fffffff0096a1858: add w8, w8, w8, lsl #1
fffffff0096a185c: lsl w1, w8, #6
fffffff0096a1860: adrp x0, 0xfffffff008099000
fffffff0096a1864: add x0, x0, #0x238
fffffff0096a1868: bl 0xfffffff0096a3590
fffffff0096a186c: str x0, [x20, #2232]
fffffff0096a1870: cbz x0, 0xfffffff0096a1934
fffffff0096a1874: ldr x8, [x19, #3152]
fffffff0096a1878: add x8, x8, #0x20
fffffff0096a187c: cmp x22, w22, sxtw
fffffff0096a1880: add x9, x8, w22, sxtw
fffffff0096a1884: add x16, x8, x22
fffffff0096a1888: movk x16, #0x2bad, lsl #48
fffffff0096a188c: csel x9, x9, x16, eq
fffffff0096a1890: ldr x8, [x9]
fffffff0096a1894: ldr wzr, [x8]
fffffff0096a1898: ldr w8, [x8]
fffffff0096a189c: ubfx x8, x8, #20, #3
fffffff0096a18a0: mov w9, #0x8
fffffff0096a18a4: lsl w9, w9, w8
fffffff0096a18a8: str w9, [x21, #36]
fffffff0096a18ac: mov w9, #0xc0
fffffff0096a18b0: lsl x1, x9, x8
fffffff0096a18b4: adrp x0, 0xfffffff008099000
fffffff0096a18b8: add x0, x0, #0x288
fffffff0096a18bc: bl 0xfffffff0096a3590
fffffff0096a18c0: str x0, [x20, #2240]
fffffff0096a18c4: cbz x0, 0xfffffff0096a1940
fffffff0096a18c8: str x20, [x21, #16]
fffffff0096a18cc: bl 0xfffffff0096a3760
fffffff0096a18d0: ldr x8, [x19, #3120]
fffffff0096a18d4: adrp x9, 0xfffffff0077b5000
fffffff0096a18d8: add x9, x9, #0x26f
fffffff0096a18dc: adrp x10, 0xfffffff0077b2000
fffffff0096a18e0: add x10, x10, #0xc50
fffffff0096a18e4: cbz w0, 0xfffffff0096a1900
fffffff0096a18e8: stp x9, x20, [sp, #16]
fffffff0096a18ec: stp x8, x10, [sp]
fffffff0096a18f0: adrp x0, 0xfffffff0077b5000
fffffff0096a18f4: add x0, x0, #0x24b
fffffff0096a18f8: bl 0xfffffff0096a3570
fffffff0096a18fc: b 0xfffffff0096a1914
fffffff0096a1900: stp x9, x20, [sp, #16]
fffffff0096a1904: stp x8, x10, [sp]
fffffff0096a1908: adrp x0, 0xfffffff0077b5000
fffffff0096a190c: add x0, x0, #0x24b
fffffff0096a1910: bl 0xfffffff0096a3740
fffffff0096a1914: ldp x29, x30, [sp, #64]
fffffff0096a1918: ldp x20, x19, [sp, #48]
fffffff0096a191c: ldp x22, x21, [sp, #32]
fffffff0096a1920: add sp, sp, #0x50
fffffff0096a1924: retab
fffffff0096a1928: ldr x8, [x19, #3120]
fffffff0096a192c: mov w9, #0x119e
fffffff0096a1930: b 0xfffffff0096a1948
fffffff0096a1934: ldr x8, [x19, #3120]
fffffff0096a1938: mov w9, #0x11a6
fffffff0096a193c: b 0xfffffff0096a1948
fffffff0096a1940: ldr x8, [x19, #3120]
fffffff0096a1944: mov w9, #0x11ab
fffffff0096a1948: adrp x10, 0xfffffff0077b2000
fffffff0096a194c: add x10, x10, #0xfbc
fffffff0096a1950: stp x10, x9, [sp, #8]
fffffff0096a1954: str x8, [sp]
fffffff0096a1958: adrp x0, 0xfffffff0077b2000
fffffff0096a195c: add x0, x0, #0xfa1
fffffff0096a1960: bl 0xfffffff0096a3770
fffffff0096a1964: bti c
fffffff0096a1968: pacibsp
fffffff0096a196c: sub sp, sp, #0x50
fffffff0096a1970: stp x22, x21, [sp, #32]
fffffff0096a1974: stp x20, x19, [sp, #48]
fffffff0096a1978: stp x29, x30, [sp, #64]
fffffff0096a197c: add x29, sp, #0x40
fffffff0096a1980: ldrb w8, [x0, #2456]
fffffff0096a1984: tbz w8, #0, 0xfffffff0096a1afc
fffffff0096a1988: mov x19, x0
fffffff0096a198c: mov w8, #0x16a8
fffffff0096a1990: add x8, x0, x8
fffffff0096a1994: ubfiz x9, x1, #5, #32
fffffff0096a1998: cmp x9, w9, sxtw
fffffff0096a199c: add x21, x8, w9, sxtw
fffffff0096a19a0: add x16, x8, x9
fffffff0096a19a4: movk x16, #0x2bad, lsl #48
fffffff0096a19a8: csel x21, x21, x16, eq
fffffff0096a19ac: ldr x8, [x21, #16]
fffffff0096a19b0: cbnz x8, 0xfffffff0096a1afc
fffffff0096a19b4: ldrb w8, [x19, #3168]
fffffff0096a19b8: tbz w8, #0, 0xfffffff0096a1b24
fffffff0096a19bc: adrp x0, 0xfffffff008099000
fffffff0096a19c0: add x0, x0, #0x18
fffffff0096a19c4: bl 0xfffffff0096a3580
fffffff0096a19c8: mov x20, x0
fffffff0096a19cc: mov x0, x19
fffffff0096a19d0: bl 0xfffffff009698fa4
fffffff0096a19d4: cmp w0, #0x201
fffffff0096a19d8: b.eq 0xfffffff0096a1a1c
fffffff0096a19dc: mov x0, x19
fffffff0096a19e0: bl 0xfffffff009698fa4
fffffff0096a19e4: cmp w0, #0x202
fffffff0096a19e8: b.eq 0xfffffff0096a1a1c
fffffff0096a19ec: mov x0, x19
fffffff0096a19f0: bl 0xfffffff009698fa4
fffffff0096a19f4: cmp w0, #0x203
fffffff0096a19f8: b.eq 0xfffffff0096a1a1c
fffffff0096a19fc: mov x0, x19
fffffff0096a1a00: bl 0xfffffff009698fa4
fffffff0096a1a04: cmp w0, #0x204
fffffff0096a1a08: b.eq 0xfffffff0096a1a1c
fffffff0096a1a0c: mov x0, x19
fffffff0096a1a10: bl 0xfffffff009698fa4
fffffff0096a1a14: cmp w0, #0x300
fffffff0096a1a18: b.ne 0xfffffff0096a1b10
fffffff0096a1a1c: ldr w22, [x21, #24]
fffffff0096a1a20: mov x0, x19
fffffff0096a1a24: bl 0xfffffff009698fa4
fffffff0096a1a28: cmp w0, #0x201
fffffff0096a1a2c: b.cc 0xfffffff0096a1a64
fffffff0096a1a30: ldr x8, [x19, #3152]
fffffff0096a1a34: add x8, x8, #0x20
fffffff0096a1a38: lsl x9, x22, #7
fffffff0096a1a3c: sub x9, x9, x22, lsl #4
fffffff0096a1a40: cmp x9, w9, sxtw
fffffff0096a1a44: add x10, x8, w9, sxtw
fffffff0096a1a48: add x16, x8, x9
fffffff0096a1a4c: movk x16, #0x2bad, lsl #48
fffffff0096a1a50: csel x10, x10, x16, eq
fffffff0096a1a54: ldr x8, [x10]
fffffff0096a1a58: ldr w8, [x8, #24]
fffffff0096a1a5c: and w8, w8, #0xffff
fffffff0096a1a60: b 0xfffffff0096a1a68
fffffff0096a1a64: mov w8, #0x0
fffffff0096a1a68: str w8, [x21, #28]
fffffff0096a1a6c: mov x0, x19
fffffff0096a1a70: bl 0xfffffff009698fa4
fffffff0096a1a74: and w8, w0, #0x3fe
fffffff0096a1a78: cmp w8, #0x100
fffffff0096a1a7c: mov w8, #0x4
fffffff0096a1a80: mov w9, #0x2
fffffff0096a1a84: adrp x10, 0xfffffff008099000
fffffff0096a1a88: add x10, x10, #0x418
fffffff0096a1a8c: csel x8, x9, x8, eq
fffffff0096a1a90: adrp x9, 0xfffffff008099000
fffffff0096a1a94: add x9, x9, #0x3c8
fffffff0096a1a98: csel x0, x9, x10, eq
fffffff0096a1a9c: ldr w9, [x21, #28]
fffffff0096a1aa0: lsl x1, x9, x8
fffffff0096a1aa4: bl 0xfffffff0096a3590
fffffff0096a1aa8: str x0, [x20, #8]
fffffff0096a1aac: cbz x0, 0xfffffff0096a1b30
fffffff0096a1ab0: str x20, [x21, #16]
fffffff0096a1ab4: bl 0xfffffff0096a3760
fffffff0096a1ab8: ldr x8, [x19, #3120]
fffffff0096a1abc: adrp x9, 0xfffffff0077b5000
fffffff0096a1ac0: add x9, x9, #0x4a7
fffffff0096a1ac4: adrp x10, 0xfffffff0077b2000
fffffff0096a1ac8: add x10, x10, #0xc50
fffffff0096a1acc: cbz w0, 0xfffffff0096a1ae8
fffffff0096a1ad0: stp x9, x20, [sp, #16]
fffffff0096a1ad4: stp x8, x10, [sp]
fffffff0096a1ad8: adrp x0, 0xfffffff0077b5000
fffffff0096a1adc: add x0, x0, #0x483
fffffff0096a1ae0: bl 0xfffffff0096a3570
fffffff0096a1ae4: b 0xfffffff0096a1afc
fffffff0096a1ae8: stp x9, x20, [sp, #16]
fffffff0096a1aec: stp x8, x10, [sp]
fffffff0096a1af0: adrp x0, 0xfffffff0077b5000
fffffff0096a1af4: add x0, x0, #0x483
fffffff0096a1af8: bl 0xfffffff0096a3740
fffffff0096a1afc: ldp x29, x30, [sp, #64]
fffffff0096a1b00: ldp x20, x19, [sp, #48]
fffffff0096a1b04: ldp x22, x21, [sp, #32]
fffffff0096a1b08: add sp, sp, #0x50
fffffff0096a1b0c: retab
fffffff0096a1b10: ldr w1, [x21, #24]
fffffff0096a1b14: mov x0, x19
fffffff0096a1b18: bl 0xfffffff0096a2c50
fffffff0096a1b1c: and w8, w0, #0x1ffff
fffffff0096a1b20: b 0xfffffff0096a1a68
fffffff0096a1b24: ldr x8, [x19, #3120]
fffffff0096a1b28: mov w9, #0x1443
fffffff0096a1b2c: b 0xfffffff0096a1b38
fffffff0096a1b30: ldr x8, [x19, #3120]
fffffff0096a1b34: mov w9, #0x1463
fffffff0096a1b38: adrp x10, 0xfffffff0077b2000
fffffff0096a1b3c: add x10, x10, #0xfbc
fffffff0096a1b40: stp x10, x9, [sp, #8]
fffffff0096a1b44: str x8, [sp]
fffffff0096a1b48: adrp x0, 0xfffffff0077b2000
fffffff0096a1b4c: add x0, x0, #0xfa1
fffffff0096a1b50: bl 0xfffffff0096a3770
fffffff0096a1b54: bti c
fffffff0096a1b58: pacibsp
fffffff0096a1b5c: sub sp, sp, #0x50
fffffff0096a1b60: stp x22, x21, [sp, #32]
fffffff0096a1b64: stp x20, x19, [sp, #48]
fffffff0096a1b68: stp x29, x30, [sp, #64]
fffffff0096a1b6c: add x29, sp, #0x40
fffffff0096a1b70: ldrb w8, [x0, #2456]
fffffff0096a1b74: tbz w8, #0, 0xfffffff0096a1c08
fffffff0096a1b78: mov x19, x0
fffffff0096a1b7c: mov w8, #0x1730
fffffff0096a1b80: add x8, x0, x8
fffffff0096a1b84: ubfiz x9, x1, #5, #32
fffffff0096a1b88: cmp x9, w9, sxtw
fffffff0096a1b8c: add x21, x8, w9, sxtw
fffffff0096a1b90: add x16, x8, x9
fffffff0096a1b94: movk x16, #0x2bad, lsl #48
fffffff0096a1b98: csel x21, x21, x16, eq
fffffff0096a1b9c: ldr x8, [x21, #8]
fffffff0096a1ba0: cbz x8, 0xfffffff0096a1c08
fffffff0096a1ba4: ldr x8, [x21, #16]
fffffff0096a1ba8: cbnz x8, 0xfffffff0096a1c08
fffffff0096a1bac: adrp x0, 0xfffffff008098000
fffffff0096a1bb0: add x0, x0, #0xfd8
fffffff0096a1bb4: bl 0xfffffff0096a3580
fffffff0096a1bb8: mov x20, x0
fffffff0096a1bbc: str x0, [x21, #16]
fffffff0096a1bc0: bl 0xfffffff0096a3760
fffffff0096a1bc4: ldr x8, [x19, #3120]
fffffff0096a1bc8: adrp x9, 0xfffffff0077b5000
fffffff0096a1bcc: add x9, x9, #0x42b
fffffff0096a1bd0: adrp x10, 0xfffffff0077b2000
fffffff0096a1bd4: add x10, x10, #0xc50
fffffff0096a1bd8: cbz w0, 0xfffffff0096a1bf4
fffffff0096a1bdc: stp x9, x20, [sp, #16]
fffffff0096a1be0: stp x8, x10, [sp]
fffffff0096a1be4: adrp x0, 0xfffffff0077b5000
fffffff0096a1be8: add x0, x0, #0x408
fffffff0096a1bec: bl 0xfffffff0096a3570
fffffff0096a1bf0: b 0xfffffff0096a1c08
fffffff0096a1bf4: stp x9, x20, [sp, #16]
fffffff0096a1bf8: stp x8, x10, [sp]
fffffff0096a1bfc: adrp x0, 0xfffffff0077b5000
fffffff0096a1c00: add x0, x0, #0x408
fffffff0096a1c04: bl 0xfffffff0096a3740
fffffff0096a1c08: ldp x29, x30, [sp, #64]
fffffff0096a1c0c: ldp x20, x19, [sp, #48]
fffffff0096a1c10: ldp x22, x21, [sp, #32]
fffffff0096a1c14: add sp, sp, #0x50
fffffff0096a1c18: retab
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
fffffff0096a1c4c: b.ne 0xfffffff0096a1dc8
fffffff0096a1c50: mov x19, x0
fffffff0096a1c54: ldr w8, [x0, #6064]
fffffff0096a1c58: cbz w8, 0xfffffff0096a1dc8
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
fffffff0096a1c8c: adrp x9, 0xfffffff0077b5000
fffffff0096a1c90: add x9, x9, #0x559
fffffff0096a1c94: adrp x10, 0xfffffff0077b5000
fffffff0096a1c98: add x10, x10, #0x555
fffffff0096a1c9c: csel x9, x10, x9, ne
fffffff0096a1ca0: str x9, [sp, #80]
fffffff0096a1ca4: ldr w9, [x19, #5336]
fffffff0096a1ca8: cbz w9, 0xfffffff0096a1dbc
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
fffffff0096a1cd8: b.eq 0xfffffff0096a1ce0
fffffff0096a1cdc: movk x23, #0xc8a2, lsl #48
fffffff0096a1ce0: ldr x8, [x26, x20]
fffffff0096a1ce4: cbz x8, 0xfffffff0096a1de8
fffffff0096a1ce8: add x9, x23, #0x18
fffffff0096a1cec: ldr w9, [x9, x22, lsl #2]
fffffff0096a1cf0: lsl w9, w9, #6
fffffff0096a1cf4: add w9, w9, #0x100
fffffff0096a1cf8: ldr w8, [x8, w9, uxtw]
fffffff0096a1cfc: cmp w8, w24
fffffff0096a1d00: b.eq 0xfffffff0096a1da8
fffffff0096a1d04: ldr x8, [sp, #88]
fffffff0096a1d08: ldrb w8, [x8]
fffffff0096a1d0c: tbz w8, #0, 0xfffffff0096a1e0c
fffffff0096a1d10: bl 0xfffffff0096a3760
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
fffffff0096a1d3c: cbz w21, 0xfffffff0096a1d74
fffffff0096a1d40: ldp x8, x9, [sp, #72]
fffffff0096a1d44: stp x28, x9, [sp, #48]
fffffff0096a1d48: stp x8, x0, [sp, #32]
fffffff0096a1d4c: adrp x8, 0xfffffff0077b5000
fffffff0096a1d50: add x8, x8, #0x544
fffffff0096a1d54: stp x8, x27, [sp, #16]
fffffff0096a1d58: adrp x8, 0xfffffff0077b2000
fffffff0096a1d5c: add x8, x8, #0xc50
fffffff0096a1d60: stp x27, x8, [sp]
fffffff0096a1d64: adrp x0, 0xfffffff0077b5000
fffffff0096a1d68: add x0, x0, #0x4f6
fffffff0096a1d6c: bl 0xfffffff0096a3570
fffffff0096a1d70: b 0xfffffff0096a1da8
fffffff0096a1d74: ldr x8, [sp, #80]
fffffff0096a1d78: stp x28, x8, [sp, #48]
fffffff0096a1d7c: ldr x8, [sp, #64]
fffffff0096a1d80: stp x8, x0, [sp, #32]
fffffff0096a1d84: adrp x8, 0xfffffff0077b5000
fffffff0096a1d88: add x8, x8, #0x544
fffffff0096a1d8c: stp x8, x27, [sp, #16]
fffffff0096a1d90: adrp x8, 0xfffffff0077b2000
fffffff0096a1d94: add x8, x8, #0xc50
fffffff0096a1d98: stp x27, x8, [sp]
fffffff0096a1d9c: adrp x0, 0xfffffff0077b5000
fffffff0096a1da0: add x0, x0, #0x4f6
fffffff0096a1da4: bl 0xfffffff0096a3740
fffffff0096a1da8: add x28, x28, #0x1
fffffff0096a1dac: ldr w9, [x19, #5336]
fffffff0096a1db0: cmp x28, x9
fffffff0096a1db4: b.cc 0xfffffff0096a1cc4
fffffff0096a1db8: ldr w8, [x19, #6064]
fffffff0096a1dbc: add x22, x22, #0x1
fffffff0096a1dc0: cmp x22, x8
fffffff0096a1dc4: b.cc 0xfffffff0096a1ca8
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
fffffff0096a1df0: adrp x10, 0xfffffff0077b5000
fffffff0096a1df4: add x10, x10, #0x59f
fffffff0096a1df8: stp x10, x9, [sp, #8]
fffffff0096a1dfc: str x8, [sp]
fffffff0096a1e00: adrp x0, 0xfffffff0077b2000
fffffff0096a1e04: add x0, x0, #0xfa1
fffffff0096a1e08: bl 0xfffffff0096a3770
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
fffffff0096a1e38: adrp x8, 0xfffffff0077b3000
fffffff0096a1e3c: add x9, x8, #0x61
fffffff0096a1e40: ldr x8, [sp, #80]
fffffff0096a1e44: stp x8, x9, [sp, #32]
fffffff0096a1e48: stp x0, x28, [sp, #16]
fffffff0096a1e4c: adrp x0, 0xfffffff0077b5000
fffffff0096a1e50: add x0, x0, #0x55f
fffffff0096a1e54: stp x19, x22, [sp]
fffffff0096a1e58: bl 0xfffffff0096a3770
fffffff0096a1e5c: bti c
fffffff0096a1e60: ldr w8, [x0, #2460]
fffffff0096a1e64: cmp w2, w8
fffffff0096a1e68: b.cs 0xfffffff0096a1ea4
fffffff0096a1e6c: ldr x8, [x0, #3152]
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
fffffff0096a1ebc: adrp x10, 0xfffffff0077b5000
fffffff0096a1ec0: add x10, x10, #0x59f
fffffff0096a1ec4: stp x10, x9, [sp, #8]
fffffff0096a1ec8: str x8, [sp]
fffffff0096a1ecc: adrp x0, 0xfffffff0077b2000
fffffff0096a1ed0: add x0, x0, #0xfa1
fffffff0096a1ed4: bl 0xfffffff0096a3770
fffffff0096a1ed8: bti c
fffffff0096a1edc: pacibsp
fffffff0096a1ee0: sub sp, sp, #0x120
fffffff0096a1ee4: stp x24, x23, [sp, #224]
fffffff0096a1ee8: stp x22, x21, [sp, #240]
fffffff0096a1eec: stp x20, x19, [sp, #256]
fffffff0096a1ef0: stp x29, x30, [sp, #272]
fffffff0096a1ef4: add x29, sp, #0x110
fffffff0096a1ef8: adrp x8, 0xfffffff008099000
fffffff0096a1efc: ldr x8, [x8, #1560]
fffffff0096a1f00: ldr x8, [x8]
fffffff0096a1f04: stur x8, [x29, #-56]
fffffff0096a1f08: tbnz w2, #0, 0xfffffff0096a2338
fffffff0096a1f0c: mov x20, x1
fffffff0096a1f10: mov x19, x0
fffffff0096a1f14: str xzr, [sp, #160]
fffffff0096a1f18: movi v0.2d, #0x0
fffffff0096a1f1c: stp q0, q0, [sp, #128]
fffffff0096a1f20: stp q0, q0, [sp, #96]
fffffff0096a1f24: stp q0, q0, [sp, #64]
fffffff0096a1f28: str q0, [sp, #48]
fffffff0096a1f2c: bl 0xfffffff009698fa4
fffffff0096a1f30: cmp w0, #0x202
fffffff0096a1f34: b.cc 0xfffffff0096a2014
fffffff0096a1f38: movi v0.2d, #0x0
fffffff0096a1f3c: stp q0, q0, [x29, #-96]
fffffff0096a1f40: ldr x9, [x19, #3152]
fffffff0096a1f44: ldr w8, [x9, #2788]
fffffff0096a1f48: cbz w8, 0xfffffff0096a1fdc
fffffff0096a1f4c: mov x21, #0x0
fffffff0096a1f50: mov w8, #0x14e0
fffffff0096a1f54: add x8, x19, x8
fffffff0096a1f58: mov w9, #0x70
fffffff0096a1f5c: umull x9, w20, w9
fffffff0096a1f60: add x9, x9, #0x4c
fffffff0096a1f64: cmp x9, w9, sxtw
fffffff0096a1f68: add x22, x8, w9, sxtw
fffffff0096a1f6c: add x16, x8, x9
fffffff0096a1f70: movk x16, #0x2bad, lsl #48
fffffff0096a1f74: csel x22, x22, x16, eq
fffffff0096a1f78: sub x23, x29, #0x60
fffffff0096a1f7c: mov x0, x19
fffffff0096a1f80: mov x1, x20
fffffff0096a1f84: mov x2, x21
fffffff0096a1f88: bl 0xfffffff00969ddc8
fffffff0096a1f8c: mov w9, w0
fffffff0096a1f90: lsl x8, x21, #2
fffffff0096a1f94: tbnz w21, #0, 0xfffffff0096a1fa0
fffffff0096a1f98: str x9, [x23, x8]
fffffff0096a1f9c: b 0xfffffff0096a1fb0
fffffff0096a1fa0: and x10, x8, #0xfffffffffffffff8
fffffff0096a1fa4: ldr x11, [x23, x10]
fffffff0096a1fa8: orr x9, x11, x9, lsl #32
fffffff0096a1fac: str x9, [x23, x10]
fffffff0096a1fb0: cmp x8, w8, sxtw
fffffff0096a1fb4: add x9, x22, w8, sxtw
fffffff0096a1fb8: add x16, x22, x8
fffffff0096a1fbc: movk x16, #0x2bad, lsl #48
fffffff0096a1fc0: csel x9, x9, x16, eq
fffffff0096a1fc4: str w0, [x9]
fffffff0096a1fc8: add x21, x21, #0x1
fffffff0096a1fcc: ldr x9, [x19, #3152]
fffffff0096a1fd0: ldr w8, [x9, #2788]
fffffff0096a1fd4: cmp x21, x8
fffffff0096a1fd8: b.cc 0xfffffff0096a1f7c
fffffff0096a1fdc: mov w8, #0x0
fffffff0096a1fe0: mov x10, #0x0
fffffff0096a1fe4: ldr w9, [x9, #2748]
fffffff0096a1fe8: sub w11, w9, #0x1
fffffff0096a1fec: lsr w11, w11, #6
fffffff0096a1ff0: add w11, w11, #0x1
fffffff0096a1ff4: sub x12, x29, #0x60
fffffff0096a1ff8: ldr x13, [x12, x10, lsl #3]
fffffff0096a1ffc: cbnz x13, 0xfffffff0096a2100
fffffff0096a2000: add x10, x10, #0x1
fffffff0096a2004: sub w8, w8, #0x40
fffffff0096a2008: subs x11, x11, #0x1
fffffff0096a200c: b.ne 0xfffffff0096a1ff8
fffffff0096a2010: b 0xfffffff0096a2230
fffffff0096a2014: ldr x8, [x19, #3152]
fffffff0096a2018: add x8, x8, #0x20
fffffff0096a201c: mov w9, #0x70
fffffff0096a2020: umull x9, w20, w9
fffffff0096a2024: cmp x9, w9, sxtw
fffffff0096a2028: add x10, x8, w9, sxtw
fffffff0096a202c: add x16, x8, x9
fffffff0096a2030: movk x16, #0x2bad, lsl #48
fffffff0096a2034: csel x10, x10, x16, eq
fffffff0096a2038: ldr x8, [x10]
fffffff0096a203c: ldr w8, [x8, #256]
fffffff0096a2040: tbz w8, #31, 0xfffffff0096a2230
fffffff0096a2044: add x2, sp, #0x30
fffffff0096a2048: mov x0, x19
fffffff0096a204c: mov x1, x20
fffffff0096a2050: bl 0xfffffff00969cb70
fffffff0096a2054: mov x21, x0
fffffff0096a2058: add x1, sp, #0x30
fffffff0096a205c: mov x0, x19
fffffff0096a2060: mov w2, #0x0
fffffff0096a2064: mov w3, #0x1
fffffff0096a2068: bl 0xfffffff00969ae54
fffffff0096a206c: ubfx w1, w21, #20, #8
fffffff0096a2070: mov x0, x19
fffffff0096a2074: mov w2, #0x0
fffffff0096a2078: bl 0xfffffff00969b2dc
fffffff0096a207c: bl 0xfffffff0096a3760
fffffff0096a2080: mov x21, x0
fffffff0096a2084: mov w8, #0x14e0
fffffff0096a2088: add x8, x19, x8
fffffff0096a208c: mov w9, #0x70
fffffff0096a2090: umull x9, w20, w9
fffffff0096a2094: cmp x9, w9, sxtw
fffffff0096a2098: add x10, x8, w9, sxtw
fffffff0096a209c: add x16, x8, x9
fffffff0096a20a0: movk x16, #0x2bad, lsl #48
fffffff0096a20a4: csel x10, x10, x16, eq
fffffff0096a20a8: ldr x22, [x19, #3120]
fffffff0096a20ac: ldr x0, [x10]
fffffff0096a20b0: ldr x16, [x0]
fffffff0096a20b4: mov x17, x0
fffffff0096a20b8: movk x17, #0xcda1, lsl #48
fffffff0096a20bc: autda x16, x17
fffffff0096a20c0: ldr x8, [x16, #168]!
fffffff0096a20c4: movk x16, #0x2987, lsl #48
fffffff0096a20c8: blraa x8, x16
fffffff0096a20cc: add x8, sp, #0x30
fffffff0096a20d0: cbz w21, 0xfffffff0096a2208
fffffff0096a20d4: stp x0, x8, [sp, #24]
fffffff0096a20d8: adrp x8, 0xfffffff0077b4000
fffffff0096a20dc: add x8, x8, #0x7de
fffffff0096a20e0: adrp x9, 0xfffffff0077b2000
fffffff0096a20e4: add x9, x9, #0xc50
fffffff0096a20e8: stp x9, x8, [sp, #8]
fffffff0096a20ec: str x22, [sp]
fffffff0096a20f0: adrp x0, 0xfffffff0077b4000
fffffff0096a20f4: add x0, x0, #0x783
fffffff0096a20f8: bl 0xfffffff0096a3570
fffffff0096a20fc: b 0xfffffff0096a2230
fffffff0096a2100: rbit x10, x13
fffffff0096a2104: clz x10, x10
fffffff0096a2108: sub w21, w10, w8
fffffff0096a210c: cmp w21, w9
fffffff0096a2110: b.cs 0xfffffff0096a2230
fffffff0096a2114: sub x22, x29, #0x60
fffffff0096a2118: mov x23, #0xffffffffffffffff
fffffff0096a211c: add x3, sp, #0x30
fffffff0096a2120: mov x0, x19
fffffff0096a2124: mov x1, x20
fffffff0096a2128: mov x2, x21
fffffff0096a212c: bl 0xfffffff00969cdac
fffffff0096a2130: add x2, sp, #0x30
fffffff0096a2134: mov x0, x19
fffffff0096a2138: mov x1, x21
fffffff0096a213c: mov w3, #0x1
fffffff0096a2140: mov w4, #0x0
fffffff0096a2144: bl 0xfffffff00969b81c
fffffff0096a2148: mov x0, x19
fffffff0096a214c: mov x1, x21
fffffff0096a2150: mov w2, #0x0
fffffff0096a2154: bl 0xfffffff00969be9c
fffffff0096a2158: ldr x8, [x19, #3152]
fffffff0096a215c: ldr w8, [x8, #2748]
fffffff0096a2160: add w10, w21, #0x1
fffffff0096a2164: cmp w10, w8
fffffff0096a2168: b.cs 0xfffffff0096a207c
fffffff0096a216c: lsr w9, w10, #6
fffffff0096a2170: ldr x11, [x22, w9, uxtw #3]
fffffff0096a2174: lsl x12, x23, x10
fffffff0096a2178: ands x11, x11, x12
fffffff0096a217c: rbit x11, x11
fffffff0096a2180: clz x11, x11
fffffff0096a2184: csinv w11, w11, wzr, ne
fffffff0096a2188: tbnz w11, #31, 0xfffffff0096a2198
fffffff0096a218c: and w9, w10, #0xffffffc0
fffffff0096a2190: add w21, w11, w9
fffffff0096a2194: b 0xfffffff0096a21fc
fffffff0096a2198: sub w10, w8, #0x1
fffffff0096a219c: lsr w11, w10, #6
fffffff0096a21a0: cmp w11, w9
fffffff0096a21a4: csel w11, w11, w9, hi
fffffff0096a21a8: cmp w9, w10, lsr #6
fffffff0096a21ac: b.cs 0xfffffff0096a207c
fffffff0096a21b0: mvn w10, w9
fffffff0096a21b4: lsl w10, w10, #6
fffffff0096a21b8: sub x11, x11, x9
fffffff0096a21bc: add x9, x9, #0x1
fffffff0096a21c0: lsl x12, x9, #3
fffffff0096a21c4: cmp x12, w12, sxtw
fffffff0096a21c8: add x13, x22, w12, sxtw
fffffff0096a21cc: add x16, x22, x12
fffffff0096a21d0: movk x16, #0x2bad, lsl #48
fffffff0096a21d4: csel x13, x13, x16, eq
fffffff0096a21d8: ldr x12, [x13]
fffffff0096a21dc: cbnz x12, 0xfffffff0096a21f0
fffffff0096a21e0: sub w10, w10, #0x40
fffffff0096a21e4: subs x11, x11, #0x1
fffffff0096a21e8: b.eq 0xfffffff0096a207c
fffffff0096a21ec: b 0xfffffff0096a21bc
fffffff0096a21f0: rbit x9, x12
fffffff0096a21f4: clz x9, x9
fffffff0096a21f8: sub w21, w9, w10
fffffff0096a21fc: cmp w21, w8
fffffff0096a2200: b.cc 0xfffffff0096a211c
fffffff0096a2204: b 0xfffffff0096a207c
fffffff0096a2208: stp x0, x8, [sp, #24]
fffffff0096a220c: adrp x8, 0xfffffff0077b4000
fffffff0096a2210: add x8, x8, #0x7de
fffffff0096a2214: adrp x9, 0xfffffff0077b2000
fffffff0096a2218: add x9, x9, #0xc50
fffffff0096a221c: stp x9, x8, [sp, #8]
fffffff0096a2220: str x22, [sp]
fffffff0096a2224: adrp x0, 0xfffffff0077b4000
fffffff0096a2228: add x0, x0, #0x783
fffffff0096a222c: bl 0xfffffff0096a3740
fffffff0096a2230: ldr x8, [x19, #3152]
fffffff0096a2234: ldrb w8, [x8, #2801]
fffffff0096a2238: tbz w8, #0, 0xfffffff0096a2338
fffffff0096a223c: mov x0, x19
fffffff0096a2240: bl 0xfffffff009698fa4
fffffff0096a2244: ldr x8, [x19, #3152]
fffffff0096a2248: add x8, x8, #0x20
fffffff0096a224c: ubfiz x9, x20, #7, #32
fffffff0096a2250: sub x9, x9, w20, uxtw #4
fffffff0096a2254: cmp x9, w9, sxtw
fffffff0096a2258: add x10, x8, w9, sxtw
fffffff0096a225c: add x16, x8, x9
fffffff0096a2260: movk x16, #0x2bad, lsl #48
fffffff0096a2264: csel x10, x10, x16, eq
fffffff0096a2268: ldr x8, [x10]
fffffff0096a226c: cmp w0, #0x203
fffffff0096a2270: mov w9, #0x704
fffffff0096a2274: mov w10, #0x4204
fffffff0096a2278: csel x9, x10, x9, hi
fffffff0096a227c: ldr w21, [x8, x9]
fffffff0096a2280: mov w8, #0x777
fffffff0096a2284: tst w21, w8
fffffff0096a2288: b.eq 0xfffffff0096a2338
fffffff0096a228c: mov w22, w20
fffffff0096a2290: bl 0xfffffff0096a3760
fffffff0096a2294: mov x20, x0
fffffff0096a2298: mov w8, #0x14e0
fffffff0096a229c: add x8, x19, x8
fffffff0096a22a0: lsl x9, x22, #7
fffffff0096a22a4: sub x9, x9, x22, lsl #4
fffffff0096a22a8: cmp x9, w9, sxtw
fffffff0096a22ac: add x10, x8, w9, sxtw
fffffff0096a22b0: add x16, x8, x9
fffffff0096a22b4: movk x16, #0x2bad, lsl #48
fffffff0096a22b8: csel x10, x10, x16, eq
fffffff0096a22bc: ldr x19, [x19, #3120]
fffffff0096a22c0: ldr x0, [x10]
fffffff0096a22c4: ldr x16, [x0]
fffffff0096a22c8: mov x17, x0
fffffff0096a22cc: movk x17, #0xcda1, lsl #48
fffffff0096a22d0: autda x16, x17
fffffff0096a22d4: ldr x8, [x16, #168]!
fffffff0096a22d8: movk x16, #0x2987, lsl #48
fffffff0096a22dc: blraa x8, x16
fffffff0096a22e0: cbz w20, 0xfffffff0096a2310
fffffff0096a22e4: stp x0, x21, [sp, #24]
fffffff0096a22e8: adrp x8, 0xfffffff0077b4000
fffffff0096a22ec: add x8, x8, #0x7de
fffffff0096a22f0: adrp x9, 0xfffffff0077b2000
fffffff0096a22f4: add x9, x9, #0xc50
fffffff0096a22f8: stp x9, x8, [sp, #8]
fffffff0096a22fc: str x19, [sp]
fffffff0096a2300: adrp x0, 0xfffffff0077b4000
fffffff0096a2304: add x0, x0, #0x7f7
fffffff0096a2308: bl 0xfffffff0096a3570
fffffff0096a230c: b 0xfffffff0096a2338
fffffff0096a2310: stp x0, x21, [sp, #24]
fffffff0096a2314: adrp x8, 0xfffffff0077b4000
fffffff0096a2318: add x8, x8, #0x7de
fffffff0096a231c: adrp x9, 0xfffffff0077b2000
fffffff0096a2320: add x9, x9, #0xc50
fffffff0096a2324: stp x9, x8, [sp, #8]
fffffff0096a2328: str x19, [sp]
fffffff0096a232c: adrp x0, 0xfffffff0077b4000
fffffff0096a2330: add x0, x0, #0x7f7
fffffff0096a2334: bl 0xfffffff0096a3740
fffffff0096a2338: ldur x8, [x29, #-56]
fffffff0096a233c: adrp x9, 0xfffffff008099000
fffffff0096a2340: ldr x9, [x9, #1560]
fffffff0096a2344: ldr x9, [x9]
fffffff0096a2348: cmp x9, x8
fffffff0096a234c: b.ne 0xfffffff0096a2368
fffffff0096a2350: ldp x29, x30, [sp, #272]
fffffff0096a2354: ldp x20, x19, [sp, #256]
fffffff0096a2358: ldp x22, x21, [sp, #240]
fffffff0096a235c: ldp x24, x23, [sp, #224]
fffffff0096a2360: add sp, sp, #0x120
fffffff0096a2364: retab
fffffff0096a2368: bl 0xfffffff0096a3720
fffffff0096a236c: bti c
fffffff0096a2370: pacibsp
fffffff0096a2374: sub sp, sp, #0x90
fffffff0096a2378: stp x24, x23, [sp, #80]
fffffff0096a237c: stp x22, x21, [sp, #96]
fffffff0096a2380: stp x20, x19, [sp, #112]
fffffff0096a2384: stp x29, x30, [sp, #128]
fffffff0096a2388: add x29, sp, #0x80
fffffff0096a238c: mov x19, x0
fffffff0096a2390: ldrb w8, [x0, #2440]
fffffff0096a2394: tbz w8, #6, 0xfffffff0096a24f4
fffffff0096a2398: ldr x8, [x19, #3152]
fffffff0096a239c: cbz x8, 0xfffffff0096a2500
fffffff0096a23a0: ldr w9, [x19, #5336]
fffffff0096a23a4: cbz w9, 0xfffffff0096a2450
fffffff0096a23a8: mov x20, #0x0
fffffff0096a23ac: add x22, x19, #0x9d8
fffffff0096a23b0: ldr w8, [x19, #2460]
fffffff0096a23b4: mov x10, x8
fffffff0096a23b8: cbz x10, 0xfffffff0096a2444
fffffff0096a23bc: mov x21, #0x0
fffffff0096a23c0: lsl x9, x20, #7
fffffff0096a23c4: sub x23, x9, x20, lsl #4
fffffff0096a23c8: ldr x9, [x22, x21, lsl #3]
fffffff0096a23cc: cbz x9, 0xfffffff0096a2430
fffffff0096a23d0: ldr x8, [x19, #3152]
fffffff0096a23d4: add x8, x8, #0x20
fffffff0096a23d8: ldr x8, [x8, x23]
fffffff0096a23dc: ldr w9, [x8, #520]
fffffff0096a23e0: ldr w8, [x8, #512]
fffffff0096a23e4: tbz w9, #0, 0xfffffff0096a23ec
fffffff0096a23e8: tbnz w8, #0, 0xfffffff0096a23fc
fffffff0096a23ec: ldrb w8, [x19, #2456]
fffffff0096a23f0: tbnz w8, #0, 0xfffffff0096a23fc
fffffff0096a23f4: ldrb w8, [x19, #2440]
fffffff0096a23f8: tbz w8, #7, 0xfffffff0096a24cc
fffffff0096a23fc: mov x0, x19
fffffff0096a2400: mov x1, x20
fffffff0096a2404: mov x2, x21
fffffff0096a2408: bl 0xfffffff0096a1e5c
fffffff0096a240c: tbz w0, #0, 0xfffffff0096a2468
fffffff0096a2410: ubfx w8, w0, #2, #28
fffffff0096a2414: ldr w9, [x19, #2472]
fffffff0096a2418: lsl x8, x8, x9
fffffff0096a241c: ldr x9, [x22, x21, lsl #3]
fffffff0096a2420: ldr x9, [x9, #24]
fffffff0096a2424: cmp x8, x9
fffffff0096a2428: b.ne 0xfffffff0096a2494
fffffff0096a242c: ldr w8, [x19, #2460]
fffffff0096a2430: add x21, x21, #0x1
fffffff0096a2434: cmp x21, x8
fffffff0096a2438: b.cc 0xfffffff0096a23c8
fffffff0096a243c: ldr w9, [x19, #5336]
fffffff0096a2440: mov x10, x8
fffffff0096a2444: add x20, x20, #0x1
fffffff0096a2448: cmp x20, x9
fffffff0096a244c: b.cc 0xfffffff0096a23b8
fffffff0096a2450: ldp x29, x30, [sp, #128]
fffffff0096a2454: ldp x20, x19, [sp, #112]
fffffff0096a2458: ldp x22, x21, [sp, #96]
fffffff0096a245c: ldp x24, x23, [sp, #80]
fffffff0096a2460: add sp, sp, #0x90
fffffff0096a2464: retab
fffffff0096a2468: ldr x8, [x19, #3120]
fffffff0096a246c: mov w9, #0xdbe
fffffff0096a2470: str x9, [sp, #48]
fffffff0096a2474: adrp x9, 0xfffffff0077b3000
fffffff0096a2478: add x9, x9, #0x61
fffffff0096a247c: stp x0, x9, [sp, #32]
fffffff0096a2480: stp x20, x21, [sp, #16]
fffffff0096a2484: adrp x0, 0xfffffff0077b4000
fffffff0096a2488: add x0, x0, #0x2b6
fffffff0096a248c: stp x8, x19, [sp]
fffffff0096a2490: bl 0xfffffff0096a3770
fffffff0096a2494: ldr x9, [x19, #3120]
fffffff0096a2498: ldr x10, [x22, x21, lsl #3]
fffffff0096a249c: ldr x10, [x10, #24]
fffffff0096a24a0: mov w11, #0xdc5
fffffff0096a24a4: str x11, [sp, #64]
fffffff0096a24a8: adrp x11, 0xfffffff0077b3000
fffffff0096a24ac: add x11, x11, #0x61
fffffff0096a24b0: stp x10, x11, [sp, #48]
fffffff0096a24b4: stp x0, x8, [sp, #32]
fffffff0096a24b8: stp x20, x21, [sp, #16]
fffffff0096a24bc: adrp x0, 0xfffffff0077b4000
fffffff0096a24c0: add x0, x0, #0x2f6
fffffff0096a24c4: stp x9, x19, [sp]
fffffff0096a24c8: bl 0xfffffff0096a3770
fffffff0096a24cc: ldr x8, [x19, #3120]
fffffff0096a24d0: mov w9, #0xdb5
fffffff0096a24d4: str x9, [sp, #32]
fffffff0096a24d8: adrp x9, 0xfffffff0077b3000
fffffff0096a24dc: add x9, x9, #0x61
fffffff0096a24e0: stp x20, x9, [sp, #16]
fffffff0096a24e4: stp x8, x19, [sp]
fffffff0096a24e8: adrp x0, 0xfffffff0077b4000
fffffff0096a24ec: add x0, x0, #0x28a
fffffff0096a24f0: bl 0xfffffff0096a3770
fffffff0096a24f4: ldr x8, [x19, #3120]
fffffff0096a24f8: mov w9, #0xda3
fffffff0096a24fc: b 0xfffffff0096a2508
fffffff0096a2500: ldr x8, [x19, #3120]
fffffff0096a2504: mov w9, #0xda4
fffffff0096a2508: adrp x10, 0xfffffff0077b2000
fffffff0096a250c: add x10, x10, #0xfbc
fffffff0096a2510: stp x10, x9, [sp, #8]
fffffff0096a2514: str x8, [sp]
fffffff0096a2518: adrp x0, 0xfffffff0077b2000
fffffff0096a251c: add x0, x0, #0xfa1
fffffff0096a2520: bl 0xfffffff0096a3770
fffffff0096a2524: bti c
fffffff0096a2528: pacibsp
fffffff0096a252c: sub sp, sp, #0x30
fffffff0096a2530: stp x29, x30, [sp, #32]
fffffff0096a2534: add x29, sp, #0x20
fffffff0096a2538: ldr x11, [x0, #3192]
fffffff0096a253c: cbz x11, 0xfffffff0096a2624
fffffff0096a2540: mov x8, #0x0
fffffff0096a2544: add x9, x11, #0x8
fffffff0096a2548: mov w13, w3
fffffff0096a254c: mov w10, w2
fffffff0096a2550: ldr w11, [x11, #4]
fffffff0096a2554: adrp x14, 0xfffffff0077b2000
fffffff0096a2558: add x14, x14, #0xc20
fffffff0096a255c: lsl x15, x13, #3
fffffff0096a2560: cmp x15, w15, sxtw
fffffff0096a2564: add x12, x14, w15, sxtw
fffffff0096a2568: add x16, x14, x15
fffffff0096a256c: movk x16, #0x2bad, lsl #48
fffffff0096a2570: csel x12, x12, x16, eq
fffffff0096a2574: lsl x14, x13, #2
fffffff0096a2578: adrp x15, 0xfffffff0077b2000
fffffff0096a257c: add x15, x15, #0xc40
fffffff0096a2580: cmp x14, w14, sxtw
fffffff0096a2584: add x13, x15, w14, sxtw
fffffff0096a2588: add x16, x15, x14
fffffff0096a258c: movk x16, #0x2bad, lsl #48
fffffff0096a2590: csel x13, x13, x16, eq
fffffff0096a2594: lsr w14, w11, w8
fffffff0096a2598: tbz w14, #0, 0xfffffff0096a25e8
fffffff0096a259c: add x14, x8, x8, lsl #1
fffffff0096a25a0: add x15, x9, x14, lsl #2
fffffff0096a25a4: ldr w16, [x15]
fffffff0096a25a8: ldr x14, [x12]
fffffff0096a25ac: and w16, w14, w16, lsr #2
fffffff0096a25b0: and x17, x16, #0x3fffff
fffffff0096a25b4: ldr w16, [x13]
fffffff0096a25b8: lsr x17, x17, x16
fffffff0096a25bc: cmp x17, x10
fffffff0096a25c0: b.hi 0xfffffff0096a25e8
fffffff0096a25c4: ldr w15, [x15, #4]
fffffff0096a25c8: ldrb w17, [x0, #3182]
fffffff0096a25cc: and w17, w17, #0x1
fffffff0096a25d0: add w15, w17, w15, lsr #2
fffffff0096a25d4: and w15, w15, #0x3fffff
fffffff0096a25d8: and x14, x14, x15
fffffff0096a25dc: lsr x14, x14, x16
fffffff0096a25e0: cmp x14, x10
fffffff0096a25e4: b.cs 0xfffffff0096a2618
fffffff0096a25e8: add x8, x8, #0x1
fffffff0096a25ec: cmp x8, #0x3
fffffff0096a25f0: b.ne 0xfffffff0096a2594
fffffff0096a25f4: ldr x8, [x0, #3120]
fffffff0096a25f8: mov w9, #0xddc
fffffff0096a25fc: adrp x10, 0xfffffff0077b2000
fffffff0096a2600: add x10, x10, #0xfbc
fffffff0096a2604: stp x10, x9, [sp, #8]
fffffff0096a2608: str x8, [sp]
fffffff0096a260c: adrp x0, 0xfffffff0077b2000
fffffff0096a2610: add x0, x0, #0xfa1
fffffff0096a2614: bl 0xfffffff0096a3770
fffffff0096a2618: ldp x29, x30, [sp, #32]
fffffff0096a261c: add sp, sp, #0x30
fffffff0096a2620: retab
fffffff0096a2624: ldr x8, [x0, #3120]
fffffff0096a2628: mov w9, #0xdcf
fffffff0096a262c: b 0xfffffff0096a25fc
fffffff0096a2630: bti c
fffffff0096a2634: ldr x8, [x0, #3152]
fffffff0096a2638: add x8, x8, #0x20
fffffff0096a263c: mov w9, #0x70
fffffff0096a2640: umull x9, w1, w9
fffffff0096a2644: cmp x9, w9, sxtw
fffffff0096a2648: add x10, x8, w9, sxtw
fffffff0096a264c: add x16, x8, x9
fffffff0096a2650: movk x16, #0x2bad, lsl #48
fffffff0096a2654: csel x10, x10, x16, eq
fffffff0096a2658: ldr x8, [x10]
fffffff0096a265c: ldr w8, [x8, #4]
fffffff0096a2660: and w0, w8, #0x1
fffffff0096a2664: ret
fffffff0096a2668: bti c
fffffff0096a266c: pacibsp
fffffff0096a2670: sub sp, sp, #0xb0
fffffff0096a2674: stp x28, x27, [sp, #80]
fffffff0096a2678: stp x26, x25, [sp, #96]
fffffff0096a267c: stp x24, x23, [sp, #112]
fffffff0096a2680: stp x22, x21, [sp, #128]
fffffff0096a2684: stp x20, x19, [sp, #144]
fffffff0096a2688: stp x29, x30, [sp, #160]
fffffff0096a268c: add x29, sp, #0xa0
fffffff0096a2690: adrp x8, 0xfffffff008099000
fffffff0096a2694: ldr x8, [x8, #1560]
fffffff0096a2698: ldr x8, [x8]
fffffff0096a269c: str x8, [sp, #72]
fffffff0096a26a0: mov w19, #0x2be
fffffff0096a26a4: movk w19, #0xe000, lsl #16
fffffff0096a26a8: movi v0.2d, #0x0
fffffff0096a26ac: stp q0, q0, [sp, #32]
fffffff0096a26b0: cbz x1, 0xfffffff0096a26c8
fffffff0096a26b4: mov x20, x0
fffffff0096a26b8: ldrb w8, [x0, #2440]
fffffff0096a26bc: tbnz w8, #4, 0xfffffff0096a26d0
fffffff0096a26c0: add w19, w19, #0x9
fffffff0096a26c4: b 0xfffffff0096a27e4
fffffff0096a26c8: add w19, w19, #0x4
fffffff0096a26cc: b 0xfffffff0096a27e4
fffffff0096a26d0: mov x21, x1
fffffff0096a26d4: mov x0, x20
fffffff0096a26d8: bl 0xfffffff0096a36b0
fffffff0096a26dc: mov x8, #0x0
fffffff0096a26e0: add x22, x20, #0x920
fffffff0096a26e4: ldr q0, [x20, #2240]
fffffff0096a26e8: ldr q1, [x20, #2336]
fffffff0096a26ec: bic v0.16b, v0.16b, v1.16b
fffffff0096a26f0: ldr q1, [x20, #2256]
fffffff0096a26f4: ldr q2, [x20, #2352]
fffffff0096a26f8: bic v1.16b, v1.16b, v2.16b
fffffff0096a26fc: stp q0, q1, [sp, #32]
fffffff0096a2700: add x9, x20, #0x940
fffffff0096a2704: mov w10, #0x4
fffffff0096a2708: add x11, sp, #0x20
fffffff0096a270c: lsl x12, x8, #3
fffffff0096a2710: ldr q0, [x11, x12]
fffffff0096a2714: ldr q1, [x9, x12]
fffffff0096a2718: bic v0.16b, v0.16b, v1.16b
fffffff0096a271c: str q0, [x11, x12]
fffffff0096a2720: add x8, x8, #0x2
fffffff0096a2724: subs x10, x10, #0x2
fffffff0096a2728: b.ne 0xfffffff0096a270c
fffffff0096a272c: mov x8, #0x0
fffffff0096a2730: mov x9, #0x0
fffffff0096a2734: add x10, sp, #0x20
fffffff0096a2738: ldr x11, [x10, x9, lsl #3]
fffffff0096a273c: cbnz x11, 0xfffffff0096a2754
fffffff0096a2740: add x9, x9, #0x1
fffffff0096a2744: sub x8, x8, #0x40
fffffff0096a2748: cmn x8, #0x100
fffffff0096a274c: b.ne 0xfffffff0096a2738
fffffff0096a2750: b 0xfffffff0096a27dc
fffffff0096a2754: rbit x9, x11
fffffff0096a2758: clz x9, x9
fffffff0096a275c: sub x23, x9, x8
fffffff0096a2760: ldr w10, [x20, #2460]
fffffff0096a2764: cmp w23, w10
fffffff0096a2768: b.cs 0xfffffff0096a27dc
fffffff0096a276c: ldr x10, [x20, #3152]
fffffff0096a2770: ldr w10, [x10, #2744]
fffffff0096a2774: cmp w9, w8
fffffff0096a2778: ccmp w23, w10, #0x2, ne
fffffff0096a277c: b.cs 0xfffffff0096a282c
fffffff0096a2780: lsr w24, w23, #6
fffffff0096a2784: ldr x8, [x22, x24, lsl #3]
fffffff0096a2788: mov w9, #0x1
fffffff0096a278c: lsl x25, x9, x23
fffffff0096a2790: tst x8, x25
fffffff0096a2794: b.ne 0xfffffff0096a282c
fffffff0096a2798: mov w26, w23
fffffff0096a279c: add x8, x20, #0xc0
fffffff0096a27a0: ldr x8, [x8, x26, lsl #3]
fffffff0096a27a4: cbnz x8, 0xfffffff0096a282c
fffffff0096a27a8: add x27, x20, #0xcd8
fffffff0096a27ac: ldr x8, [x27, x26, lsl #3]
fffffff0096a27b0: cbnz x8, 0xfffffff0096a282c
fffffff0096a27b4: adrp x0, 0xfffffff008098000
fffffff0096a27b8: add x0, x0, #0xf18
fffffff0096a27bc: bl 0xfffffff0096a3580
fffffff0096a27c0: str x0, [x27, x26, lsl #3]
fffffff0096a27c4: cbz x0, 0xfffffff0096a2820
fffffff0096a27c8: mov w19, #0x0
fffffff0096a27cc: ldr x8, [x22, x24, lsl #3]
fffffff0096a27d0: orr x8, x8, x25
fffffff0096a27d4: str x8, [x22, x24, lsl #3]
fffffff0096a27d8: str w23, [x21]
fffffff0096a27dc: mov x0, x20
fffffff0096a27e0: bl 0xfffffff0096a3670
fffffff0096a27e4: ldr x8, [sp, #72]
fffffff0096a27e8: adrp x9, 0xfffffff008099000
fffffff0096a27ec: ldr x9, [x9, #1560]
fffffff0096a27f0: ldr x9, [x9]
fffffff0096a27f4: cmp x9, x8
fffffff0096a27f8: b.ne 0xfffffff0096a2828
fffffff0096a27fc: mov x0, x19
fffffff0096a2800: ldp x29, x30, [sp, #160]
fffffff0096a2804: ldp x20, x19, [sp, #144]
fffffff0096a2808: ldp x22, x21, [sp, #128]
fffffff0096a280c: ldp x24, x23, [sp, #112]
fffffff0096a2810: ldp x26, x25, [sp, #96]
fffffff0096a2814: ldp x28, x27, [sp, #80]
fffffff0096a2818: add sp, sp, #0xb0
fffffff0096a281c: retab
fffffff0096a2820: sub w19, w19, #0x1
fffffff0096a2824: b 0xfffffff0096a27e4
fffffff0096a2828: bl 0xfffffff0096a3720
fffffff0096a282c: ldr x8, [x20, #3120]
fffffff0096a2830: mov w9, #0x114b
fffffff0096a2834: adrp x10, 0xfffffff0077b2000
fffffff0096a2838: add x10, x10, #0xfbc
fffffff0096a283c: stp x10, x9, [sp, #8]
fffffff0096a2840: str x8, [sp]
fffffff0096a2844: adrp x0, 0xfffffff0077b2000
fffffff0096a2848: add x0, x0, #0xfa1
fffffff0096a284c: bl 0xfffffff0096a3770
fffffff0096a2850: bti c
fffffff0096a2854: pacibsp
fffffff0096a2858: stp x22, x21, [sp, #-48]!
fffffff0096a285c: stp x20, x19, [sp, #16]
fffffff0096a2860: stp x29, x30, [sp, #32]
fffffff0096a2864: add x29, sp, #0x20
fffffff0096a2868: mov w20, #0x2d5
fffffff0096a286c: movk w20, #0xe000, lsl #16
fffffff0096a2870: ldrb w8, [x0, #2440]
fffffff0096a2874: tbnz w8, #4, 0xfffffff0096a2880
fffffff0096a2878: sub w20, w20, #0xe
fffffff0096a287c: b 0xfffffff0096a28f4
fffffff0096a2880: mov x21, x1
fffffff0096a2884: cbz w1, 0xfffffff0096a28f0
fffffff0096a2888: mov x19, x0
fffffff0096a288c: bl 0xfffffff0096a36b0
fffffff0096a2890: ldr x16, [x19]
fffffff0096a2894: mov x17, x19
fffffff0096a2898: movk x17, #0xcda1, lsl #48
fffffff0096a289c: autda x16, x17
fffffff0096a28a0: mov x17, #0x590
fffffff0096a28a4: add x16, x16, x17
fffffff0096a28a8: ldr x8, [x16]
fffffff0096a28ac: mov x0, x19
fffffff0096a28b0: mov x1, x21
fffffff0096a28b4: movk x16, #0xddd, lsl #48
fffffff0096a28b8: blraa x8, x16
fffffff0096a28bc: tbnz w0, #0, 0xfffffff0096a28e4
fffffff0096a28c0: add x8, x19, #0xc0
fffffff0096a28c4: ubfiz x9, x21, #3, #32
fffffff0096a28c8: cmp x9, w9, sxtw
fffffff0096a28cc: add x10, x8, w9, sxtw
fffffff0096a28d0: add x16, x8, x9
fffffff0096a28d4: movk x16, #0x2bad, lsl #48
fffffff0096a28d8: csel x10, x10, x16, eq
fffffff0096a28dc: ldr x8, [x10]
fffffff0096a28e0: cbz x8, 0xfffffff0096a2908
fffffff0096a28e4: mov x0, x19
fffffff0096a28e8: bl 0xfffffff0096a3670
fffffff0096a28ec: b 0xfffffff0096a28f4
fffffff0096a28f0: sub w20, w20, #0x13
fffffff0096a28f4: mov x0, x20
fffffff0096a28f8: ldp x29, x30, [sp, #32]
fffffff0096a28fc: ldp x20, x19, [sp, #16]
fffffff0096a2900: ldp x22, x21, [sp], #48
fffffff0096a2904: retab
fffffff0096a2908: mov w8, w21
fffffff0096a290c: add x9, x19, #0x920
fffffff0096a2910: lsr x10, x8, #6
fffffff0096a2914: ldr x11, [x9, x10, lsl #3]
fffffff0096a2918: mov w12, #0x1
fffffff0096a291c: lsl x12, x12, x8
fffffff0096a2920: tst x11, x12
fffffff0096a2924: b.eq 0xfffffff0096a2970
fffffff0096a2928: bic x11, x11, x12
fffffff0096a292c: str x11, [x9, x10, lsl #3]
fffffff0096a2930: add x9, x19, #0xcd8
fffffff0096a2934: lsl x8, x8, #3
fffffff0096a2938: cmp x8, w8, sxtw
fffffff0096a293c: add x21, x9, w8, sxtw
fffffff0096a2940: add x16, x9, x8
fffffff0096a2944: movk x16, #0x2bad, lsl #48
fffffff0096a2948: csel x21, x21, x16, eq
fffffff0096a294c: ldr x1, [x21]
fffffff0096a2950: cbz x1, 0xfffffff0096a2978
fffffff0096a2954: str xzr, [x21]
fffffff0096a2958: adrp x0, 0xfffffff008098000
fffffff0096a295c: add x0, x0, #0xf58
fffffff0096a2960: bl 0xfffffff0096a3520
fffffff0096a2964: mov w20, #0x0
fffffff0096a2968: str xzr, [x21]
fffffff0096a296c: b 0xfffffff0096a28e4
fffffff0096a2970: add w20, w20, #0x1b
fffffff0096a2974: b 0xfffffff0096a28e4
fffffff0096a2978: mov w20, #0x0
fffffff0096a297c: b 0xfffffff0096a28e4
fffffff0096a2980: bti c
fffffff0096a2984: ldr w10, [x0, #5796]
fffffff0096a2988: cbz w10, 0xfffffff0096a29c4
fffffff0096a298c: mov x8, #0x0
fffffff0096a2990: mov w9, #0x16a8
fffffff0096a2994: add x9, x0, x9
fffffff0096a2998: sub x10, x10, #0x1
fffffff0096a299c: mov w11, #0x18
fffffff0096a29a0: orr x12, x11, x8, lsl #5
fffffff0096a29a4: ldr w12, [x9, x12]
fffffff0096a29a8: cmp w12, w1
fffffff0096a29ac: cset w0, eq
fffffff0096a29b0: ccmp x10, #0x0, #0x4, ne
fffffff0096a29b4: sub x10, x10, #0x1
fffffff0096a29b8: add x8, x8, #0x1
fffffff0096a29bc: b.ne 0xfffffff0096a29a0
fffffff0096a29c0: ret
fffffff0096a29c4: mov w0, #0x0
fffffff0096a29c8: ret
fffffff0096a29cc: bti c
fffffff0096a29d0: ldr w8, [x0, #3144]
fffffff0096a29d4: cmp w2, w8
fffffff0096a29d8: b.cs 0xfffffff0096a2a14
fffffff0096a29dc: ldr x8, [x0, #3152]
fffffff0096a29e0: add x8, x8, #0x20
fffffff0096a29e4: mov w9, #0x70
fffffff0096a29e8: umull x9, w1, w9
fffffff0096a29ec: cmp x9, w9, sxtw
fffffff0096a29f0: add x10, x8, w9, sxtw
fffffff0096a29f4: add x16, x8, x9
fffffff0096a29f8: movk x16, #0x2bad, lsl #48
fffffff0096a29fc: csel x10, x10, x16, eq
fffffff0096a2a00: ldr x8, [x10]
fffffff0096a2a04: add w9, w2, #0x1c8
fffffff0096a2a08: and w9, w9, #0x3fffffff
fffffff0096a2a0c: ldr w0, [x8, w9, uxtw #2]
fffffff0096a2a10: ret
fffffff0096a2a14: pacibsp
fffffff0096a2a18: sub sp, sp, #0x30
fffffff0096a2a1c: stp x29, x30, [sp, #32]
fffffff0096a2a20: add x29, sp, #0x20
fffffff0096a2a24: ldr x8, [x0, #3120]
fffffff0096a2a28: mov w9, #0x396
fffffff0096a2a2c: adrp x10, 0xfffffff0077b5000
fffffff0096a2a30: add x10, x10, #0x59f
fffffff0096a2a34: stp x10, x9, [sp, #8]
fffffff0096a2a38: str x8, [sp]
fffffff0096a2a3c: adrp x0, 0xfffffff0077b2000
fffffff0096a2a40: add x0, x0, #0xfa1
fffffff0096a2a44: bl 0xfffffff0096a3770
fffffff0096a2a48: bti c
fffffff0096a2a4c: ldr w8, [x0, #3144]
fffffff0096a2a50: cmp w2, w8
fffffff0096a2a54: b.cs 0xfffffff0096a2a90
fffffff0096a2a58: ldr x8, [x0, #3152]
fffffff0096a2a5c: add x8, x8, #0x20
fffffff0096a2a60: mov w9, #0x70
fffffff0096a2a64: umull x9, w1, w9
fffffff0096a2a68: cmp x9, w9, sxtw
fffffff0096a2a6c: add x10, x8, w9, sxtw
fffffff0096a2a70: add x16, x8, x9
fffffff0096a2a74: movk x16, #0x2bad, lsl #48
fffffff0096a2a78: csel x10, x10, x16, eq
fffffff0096a2a7c: ldr x8, [x10]
fffffff0096a2a80: add w9, w2, #0x300
fffffff0096a2a84: and w9, w9, #0x3fffffff
fffffff0096a2a88: ldr w0, [x8, w9, uxtw #2]
fffffff0096a2a8c: ret
fffffff0096a2a90: pacibsp
fffffff0096a2a94: sub sp, sp, #0x30
fffffff0096a2a98: stp x29, x30, [sp, #32]
fffffff0096a2a9c: add x29, sp, #0x20
fffffff0096a2aa0: ldr x8, [x0, #3120]
fffffff0096a2aa4: mov w9, #0x341
fffffff0096a2aa8: adrp x10, 0xfffffff0077b5000
fffffff0096a2aac: add x10, x10, #0x59f
fffffff0096a2ab0: stp x10, x9, [sp, #8]
fffffff0096a2ab4: str x8, [sp]
fffffff0096a2ab8: adrp x0, 0xfffffff0077b2000
fffffff0096a2abc: add x0, x0, #0xfa1
fffffff0096a2ac0: bl 0xfffffff0096a3770
fffffff0096a2ac4: bti c
fffffff0096a2ac8: ldr w8, [x0, #2460]
fffffff0096a2acc: cmp w2, w8
fffffff0096a2ad0: b.cs 0xfffffff0096a2b0c
fffffff0096a2ad4: ldr x8, [x0, #3152]
fffffff0096a2ad8: add x8, x8, #0x20
fffffff0096a2adc: mov w9, #0x70
fffffff0096a2ae0: umull x9, w1, w9
fffffff0096a2ae4: cmp x9, w9, sxtw
fffffff0096a2ae8: add x10, x8, w9, sxtw
fffffff0096a2aec: add x16, x8, x9
fffffff0096a2af0: movk x16, #0x2bad, lsl #48
fffffff0096a2af4: csel x10, x10, x16, eq
fffffff0096a2af8: ldr x8, [x10]
fffffff0096a2afc: add w9, w2, #0x400
fffffff0096a2b00: and w9, w9, #0x3fffffff
fffffff0096a2b04: ldr w0, [x8, w9, uxtw #2]
fffffff0096a2b08: ret
fffffff0096a2b0c: pacibsp
fffffff0096a2b10: sub sp, sp, #0x30
fffffff0096a2b14: stp x29, x30, [sp, #32]
fffffff0096a2b18: add x29, sp, #0x20
fffffff0096a2b1c: ldr x8, [x0, #3120]
fffffff0096a2b20: mov w9, #0x33b
fffffff0096a2b24: adrp x10, 0xfffffff0077b5000
fffffff0096a2b28: add x10, x10, #0x59f
fffffff0096a2b2c: stp x10, x9, [sp, #8]
fffffff0096a2b30: str x8, [sp]
fffffff0096a2b34: adrp x0, 0xfffffff0077b2000
fffffff0096a2b38: add x0, x0, #0xfa1
fffffff0096a2b3c: bl 0xfffffff0096a3770
fffffff0096a2b40: bti c
fffffff0096a2b44: pacibsp
fffffff0096a2b48: sub sp, sp, #0x90
fffffff0096a2b4c: stp x26, x25, [sp, #64]
fffffff0096a2b50: stp x24, x23, [sp, #80]
fffffff0096a2b54: stp x22, x21, [sp, #96]
fffffff0096a2b58: stp x20, x19, [sp, #112]
fffffff0096a2b5c: stp x29, x30, [sp, #128]
fffffff0096a2b60: add x29, sp, #0x80
fffffff0096a2b64: mov w24, #0x2c7
fffffff0096a2b68: movk w24, #0xe000, lsl #16
fffffff0096a2b6c: ldrb w8, [x0, #2456]
fffffff0096a2b70: tbz w8, #0, 0xfffffff0096a2c28
fffffff0096a2b74: mov x21, x6
fffffff0096a2b78: mov x20, x5
fffffff0096a2b7c: mov x19, x4
fffffff0096a2b80: mov x23, x3
fffffff0096a2b84: mov x26, x2
fffffff0096a2b88: mov x25, x1
fffffff0096a2b8c: mov x22, x0
fffffff0096a2b90: bl 0xfffffff009698fa4
fffffff0096a2b94: cmp w0, #0x202
fffffff0096a2b98: b.cc 0xfffffff0096a2c28
fffffff0096a2b9c: dup v0.2d, x23
fffffff0096a2ba0: lsr w8, w23, #24
fffffff0096a2ba4: adrp x9, 0xfffffff0077b2000
fffffff0096a2ba8: ldr q1, [x9, #3088]
fffffff0096a2bac: ushl v0.2d, v0.2d, v1.2d
fffffff0096a2bb0: stp xzr, x26, [sp, #24]
fffffff0096a2bb4: and w9, w23, #0xff
fffffff0096a2bb8: str w25, [sp, #24]
fffffff0096a2bbc: str w9, [sp, #40]
fffffff0096a2bc0: dup v1.2s, w23
fffffff0096a2bc4: adrp x9, 0xfffffff0077b2000
fffffff0096a2bc8: ldr d2, [x9, #3072]
fffffff0096a2bcc: ushl v1.2s, v1.2s, v2.2s
fffffff0096a2bd0: movi d2, #0xff000000ff
fffffff0096a2bd4: and v1.8b, v1.8b, v2.8b
fffffff0096a2bd8: stur d1, [sp, #44]
fffffff0096a2bdc: str w8, [sp, #52]
fffffff0096a2be0: xtn v0.2s, v0.2d
fffffff0096a2be4: and v0.8b, v0.8b, v2.8b
fffffff0096a2be8: str d0, [sp, #56]
fffffff0096a2bec: stp xzr, xzr, [sp, #8]
fffffff0096a2bf0: ldr x0, [x22, #3152]
fffffff0096a2bf4: add x2, sp, #0x18
fffffff0096a2bf8: add x4, sp, #0x8
fffffff0096a2bfc: mov w1, #0x811d
fffffff0096a2c00: mov w3, #0x28
fffffff0096a2c04: mov w5, #0x10
fffffff0096a2c08: bl 0xfffffff0096a3790
fffffff0096a2c0c: mov x24, x0
fffffff0096a2c10: cbnz w0, 0xfffffff0096a2c28
fffffff0096a2c14: ldr x8, [sp, #16]
fffffff0096a2c18: str x8, [x21]
fffffff0096a2c1c: ldp w9, w8, [sp, #8]
fffffff0096a2c20: str w8, [x20]
fffffff0096a2c24: str w9, [x19]
fffffff0096a2c28: mov x0, x24
fffffff0096a2c2c: ldp x29, x30, [sp, #128]
fffffff0096a2c30: ldp x20, x19, [sp, #112]
fffffff0096a2c34: ldp x22, x21, [sp, #96]
fffffff0096a2c38: ldp x24, x23, [sp, #80]
fffffff0096a2c3c: ldp x26, x25, [sp, #64]
fffffff0096a2c40: add sp, sp, #0x90
fffffff0096a2c44: retab
fffffff0096a2c48: bti c
fffffff0096a2c4c: ret
fffffff0096a2c50: bti c
fffffff0096a2c54: pacibsp
fffffff0096a2c58: stp x20, x19, [sp, #-32]!
fffffff0096a2c5c: stp x29, x30, [sp, #16]
fffffff0096a2c60: add x29, sp, #0x10
fffffff0096a2c64: mov x19, x1
fffffff0096a2c68: mov x20, x0
fffffff0096a2c6c: bl 0xfffffff009698fa4
fffffff0096a2c70: cmp w0, #0x100
fffffff0096a2c74: b.eq 0xfffffff0096a2c98
fffffff0096a2c78: mov x0, x20
fffffff0096a2c7c: bl 0xfffffff009698fa4
fffffff0096a2c80: cmp w0, #0x101
fffffff0096a2c84: b.eq 0xfffffff0096a2c98
fffffff0096a2c88: mov x0, x20
fffffff0096a2c8c: bl 0xfffffff009698fa4
fffffff0096a2c90: cmp w0, #0x200
fffffff0096a2c94: b.ne 0xfffffff0096a2cd4
fffffff0096a2c98: ldr x8, [x20, #3152]
fffffff0096a2c9c: add x8, x8, #0x20
fffffff0096a2ca0: mov w9, #0x70
fffffff0096a2ca4: umull x9, w19, w9
fffffff0096a2ca8: orr x9, x9, #0x8
fffffff0096a2cac: cmp x9, w9, sxtw
fffffff0096a2cb0: add x10, x8, w9, sxtw
fffffff0096a2cb4: add x16, x8, x9
fffffff0096a2cb8: movk x16, #0x2bad, lsl #48
fffffff0096a2cbc: csel x10, x10, x16, eq
fffffff0096a2cc0: ldr x8, [x10]
fffffff0096a2cc4: ldr w0, [x8]
fffffff0096a2cc8: ldp x29, x30, [sp, #16]
fffffff0096a2ccc: ldp x20, x19, [sp], #32
fffffff0096a2cd0: retab
fffffff0096a2cd4: mov w0, #0x0
fffffff0096a2cd8: b 0xfffffff0096a2cc8
fffffff0096a2cdc: bti c
fffffff0096a2ce0: b 0xfffffff0096a3600
fffffff0096a2ce4: bti c
fffffff0096a2ce8: mov w0, #0x0
fffffff0096a2cec: ret
fffffff0096a2cf0: bti c
fffffff0096a2cf4: ldr x0, [x0, #2512]
fffffff0096a2cf8: ret
fffffff0096a2cfc: bti c
fffffff0096a2d00: ldr w8, [x0, #2440]
fffffff0096a2d04: tbnz w8, #31, 0xfffffff0096a2d10
fffffff0096a2d08: mov w8, #0x0
fffffff0096a2d0c: b 0xfffffff0096a2d14
fffffff0096a2d10: ldrb w8, [x0, #2458]
fffffff0096a2d14: and w0, w8, #0x1
fffffff0096a2d18: ret
fffffff0096a2d1c: bti c
fffffff0096a2d20: ret
fffffff0096a2d24: bti c
fffffff0096a2d28: ret
fffffff0096a2d2c: bti c
fffffff0096a2d30: ret
fffffff0096a2d34: bti c
fffffff0096a2d38: ret
fffffff0096a2d3c: bti c
fffffff0096a2d40: ret
fffffff0096a2d44: bti c
fffffff0096a2d48: ret
fffffff0096a2d4c: bti c
fffffff0096a2d50: pacibsp
fffffff0096a2d54: stp x29, x30, [sp, #-16]!
fffffff0096a2d58: mov x29, sp
fffffff0096a2d5c: adrp x0, 0xfffffff00b466000
fffffff0096a2d60: add x0, x0, #0x3c8
fffffff0096a2d64: adrp x1, 0xfffffff0077b2000
fffffff0096a2d68: add x1, x1, #0xc50
fffffff0096a2d6c: adrp x2, 0xfffffff008099000
fffffff0096a2d70: ldr x2, [x2, #1536]
fffffff0096a2d74: mov w3, #0x1968
fffffff0096a2d78: bl 0xfffffff0096a35f0
fffffff0096a2d7c: adrp x16, 0xfffffff008098000
fffffff0096a2d80: add x16, x16, #0xd10
fffffff0096a2d84: add x16, x16, #0x10
fffffff0096a2d88: mov x17, x0
fffffff0096a2d8c: movk x17, #0xcda1, lsl #48
fffffff0096a2d90: pacda x16, x17
fffffff0096a2d94: str x16, [x0]
fffffff0096a2d98: ldp x29, x30, [sp], #16
fffffff0096a2d9c: retab
fffffff0096a2da0: bti c
fffffff0096a2da4: adrp x0, 0xfffffff00b466000
fffffff0096a2da8: add x0, x0, #0x3c8
fffffff0096a2dac: b 0xfffffff0096a3600
fffffff0096a2db0: str x9, [sp, #32]
fffffff0096a2db4: adrp x9, 0xfffffff0077b3000
fffffff0096a2db8: add x9, x9, #0x61
fffffff0096a2dbc: stp x19, x9, [sp, #16]
fffffff0096a2dc0: stp x20, x8, [sp]
fffffff0096a2dc4: adrp x0, 0xfffffff0077b3000
fffffff0096a2dc8: add x0, x0, #0x27b
fffffff0096a2dcc: eor x16, x30, x30, lsl #1
fffffff0096a2dd0: tbz x16, #62, 0xfffffff0096a2dd8
fffffff0096a2dd4: brk #0xc471
fffffff0096a2dd8: b 0xfffffff0096a3770
fffffff0096a2ddc: stp x10, x9, [sp, #16]
fffffff0096a2de0: stp x8, x11, [sp]
fffffff0096a2de4: adrp x0, 0xfffffff0077b3000
fffffff0096a2de8: add x0, x0, #0x35
fffffff0096a2dec: eor x16, x30, x30, lsl #1
fffffff0096a2df0: tbz x16, #62, 0xfffffff0096a2df8
fffffff0096a2df4: brk #0xc471
fffffff0096a2df8: b 0xfffffff0096a3770
fffffff0096a2dfc: stp x10, x9, [sp, #16]
fffffff0096a2e00: stp x8, x11, [sp]
fffffff0096a2e04: adrp x0, 0xfffffff0077b4000
fffffff0096a2e08: add x0, x0, #0x36e
fffffff0096a2e0c: eor x16, x30, x30, lsl #1
fffffff0096a2e10: tbz x16, #62, 0xfffffff0096a2e18
fffffff0096a2e14: brk #0xc471
fffffff0096a2e18: b 0xfffffff0096a3770
fffffff0096a2e1c: adrp x8, 0xfffffff0077b3000
fffffff0096a2e20: add x8, x8, #0x2bb
fffffff0096a2e24: adrp x9, 0xfffffff0077b3000
fffffff0096a2e28: add x9, x9, #0x2b2
fffffff0096a2e2c: cmp w0, #0x0
fffffff0096a2e30: csel x8, x9, x8, ne
fffffff0096a2e34: ret
fffffff0096a2e38: adrp x10, 0xfffffff0077b3000
fffffff0096a2e3c: add x10, x10, #0x61
fffffff0096a2e40: stp x10, x9, [sp, #8]
fffffff0096a2e44: str x8, [sp]
fffffff0096a2e48: ret
fffffff0096a2e4c: bti c
fffffff0096a2e50: adrp x8, 0xfffffff00b466000
fffffff0096a2e54: add x8, x8, #0x3b8
fffffff0096a2e58: ldr x16, [x8]
fffffff0096a2e5c: cbz x16, 0xfffffff0096a2e68
fffffff0096a2e60: mov x17, #0xe4fe
fffffff0096a2e64: braa x16, x17
fffffff0096a2e68: mov w0, #0x0
fffffff0096a2e6c: ret
fffffff0096a2e70: bti c
fffffff0096a2e74: adrp x8, 0xfffffff00b466000
fffffff0096a2e78: add x8, x8, #0x2f0
fffffff0096a2e7c: add x0, x8, #0x10
fffffff0096a2e80: ret
fffffff0096a2e84: bti c
fffffff0096a2e88: adrp x8, 0xfffffff00b466000
fffffff0096a2e8c: add x8, x8, #0x2f0
fffffff0096a2e90: add x0, x8, #0x50
fffffff0096a2e94: ret
fffffff0096a2e98: bti c
fffffff0096a2e9c: adrp x8, 0xfffffff00b466000
fffffff0096a2ea0: add x8, x8, #0x2f0
fffffff0096a2ea4: ldr w0, [x8, #12]
fffffff0096a2ea8: ret
fffffff0096a2eac: bti c
fffffff0096a2eb0: adrp x8, 0xfffffff00b466000
fffffff0096a2eb4: add x8, x8, #0x3c0
fffffff0096a2eb8: ldr x16, [x8]
fffffff0096a2ebc: cbz x16, 0xfffffff0096a2ec8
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
fffffff0096a2eec: adrp x10, 0xfffffff0077b3000
fffffff0096a2ef0: add x10, x10, #0x61
fffffff0096a2ef4: adrp x11, 0xfffffff0077b3000
fffffff0096a2ef8: add x11, x11, #0x89
fffffff0096a2efc: bl 0xfffffff0096a2ddc
fffffff0096a2f00: bti c
fffffff0096a2f04: pacibsp
fffffff0096a2f08: sub sp, sp, #0x30
fffffff0096a2f0c: stp x29, x30, [sp, #32]
fffffff0096a2f10: add x29, sp, #0x20
fffffff0096a2f14: ldr x8, [x0, #3120]
fffffff0096a2f18: mov w9, #0xab
fffffff0096a2f1c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f20: add x10, x10, #0x61
fffffff0096a2f24: adrp x11, 0xfffffff0077b3000
fffffff0096a2f28: add x11, x11, #0x83
fffffff0096a2f2c: bl 0xfffffff0096a2ddc
fffffff0096a2f30: bti c
fffffff0096a2f34: pacibsp
fffffff0096a2f38: sub sp, sp, #0x30
fffffff0096a2f3c: stp x29, x30, [sp, #32]
fffffff0096a2f40: add x29, sp, #0x20
fffffff0096a2f44: ldr x8, [x0, #3120]
fffffff0096a2f48: mov w9, #0xa6
fffffff0096a2f4c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f50: add x10, x10, #0x61
fffffff0096a2f54: adrp x11, 0xfffffff0077b3000
fffffff0096a2f58: add x11, x11, #0x7e
fffffff0096a2f5c: bl 0xfffffff0096a2ddc
fffffff0096a2f60: bti c
fffffff0096a2f64: pacibsp
fffffff0096a2f68: sub sp, sp, #0x30
fffffff0096a2f6c: stp x29, x30, [sp, #32]
fffffff0096a2f70: add x29, sp, #0x20
fffffff0096a2f74: ldr x8, [x0, #3120]
fffffff0096a2f78: mov w9, #0xa1
fffffff0096a2f7c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f80: add x10, x10, #0x61
fffffff0096a2f84: adrp x11, 0xfffffff0077b3000
fffffff0096a2f88: add x11, x11, #0x79
fffffff0096a2f8c: bl 0xfffffff0096a2ddc
fffffff0096a2f90: bti c
fffffff0096a2f94: pacibsp
fffffff0096a2f98: sub sp, sp, #0x30
fffffff0096a2f9c: stp x29, x30, [sp, #32]
fffffff0096a2fa0: add x29, sp, #0x20
fffffff0096a2fa4: ldr x8, [x0, #3120]
fffffff0096a2fa8: mov w9, #0x9c
fffffff0096a2fac: adrp x10, 0xfffffff0077b3000
fffffff0096a2fb0: add x10, x10, #0x61
fffffff0096a2fb4: adrp x11, 0xfffffff0077b3000
fffffff0096a2fb8: add x11, x11, #0x74
fffffff0096a2fbc: bl 0xfffffff0096a2ddc
fffffff0096a2fc0: bti c
fffffff0096a2fc4: pacibsp
fffffff0096a2fc8: sub sp, sp, #0x30
fffffff0096a2fcc: stp x29, x30, [sp, #32]
fffffff0096a2fd0: add x29, sp, #0x20
fffffff0096a2fd4: ldr x8, [x0, #3120]
fffffff0096a2fd8: mov w9, #0x97
fffffff0096a2fdc: adrp x10, 0xfffffff0077b3000
fffffff0096a2fe0: add x10, x10, #0x61
fffffff0096a2fe4: adrp x11, 0xfffffff0077b3000
fffffff0096a2fe8: add x11, x11, #0x5c
fffffff0096a2fec: bl 0xfffffff0096a2ddc
fffffff0096a2ff0: bti c
fffffff0096a2ff4: pacibsp
fffffff0096a2ff8: sub sp, sp, #0x30
fffffff0096a2ffc: stp x29, x30, [sp, #32]
fffffff0096a3000: add x29, sp, #0x20
fffffff0096a3004: ldr x8, [x0, #3120]
fffffff0096a3008: mov w9, #0x4e9
fffffff0096a300c: mov x0, x30
fffffff0096a3010: bl 0xfffffff0096a2e38
fffffff0096a3014: mov x30, x0
fffffff0096a3018: adrp x0, 0xfffffff0077b3000
fffffff0096a301c: add x0, x0, #0x3bb
fffffff0096a3020: bl 0xfffffff0096a3770
fffffff0096a3024: bti c
fffffff0096a3028: pacibsp
fffffff0096a302c: sub sp, sp, #0x30
fffffff0096a3030: stp x29, x30, [sp, #32]
fffffff0096a3034: add x29, sp, #0x20
fffffff0096a3038: ldr x8, [x0, #3120]
fffffff0096a303c: mov w9, #0x4f0
fffffff0096a3040: mov x0, x30
fffffff0096a3044: bl 0xfffffff0096a2e38
fffffff0096a3048: mov x30, x0
fffffff0096a304c: adrp x0, 0xfffffff0077b3000
fffffff0096a3050: add x0, x0, #0x436
fffffff0096a3054: bl 0xfffffff0096a3770
fffffff0096a3058: bti c
fffffff0096a305c: pacibsp
fffffff0096a3060: sub sp, sp, #0x30
fffffff0096a3064: stp x29, x30, [sp, #32]
fffffff0096a3068: add x29, sp, #0x20
fffffff0096a306c: adrp x8, 0xfffffff0077b3000
fffffff0096a3070: add x8, x8, #0x61
fffffff0096a3074: mov w9, #0x529
fffffff0096a3078: adrp x10, 0xfffffff0077b3000
fffffff0096a307c: add x10, x10, #0x4c2
fffffff0096a3080: adrp x11, 0xfffffff0077b3000
fffffff0096a3084: add x11, x11, #0x4cc
fffffff0096a3088: stp x8, x9, [sp, #16]
fffffff0096a308c: stp x11, x10, [sp]
fffffff0096a3090: adrp x0, 0xfffffff0077b3000
fffffff0096a3094: add x0, x0, #0x543
fffffff0096a3098: bl 0xfffffff0096a3770
fffffff0096a309c: bti c
fffffff0096a30a0: pacibsp
fffffff0096a30a4: sub sp, sp, #0x30
fffffff0096a30a8: stp x29, x30, [sp, #32]
fffffff0096a30ac: add x29, sp, #0x20
fffffff0096a30b0: adrp x8, 0xfffffff0077b3000
fffffff0096a30b4: add x8, x8, #0x61
fffffff0096a30b8: mov w9, #0x52d
fffffff0096a30bc: adrp x10, 0xfffffff0077b3000
fffffff0096a30c0: add x10, x10, #0x4e4
fffffff0096a30c4: adrp x11, 0xfffffff0077b3000
fffffff0096a30c8: add x11, x11, #0x4cc
fffffff0096a30cc: stp x8, x9, [sp, #16]
fffffff0096a30d0: stp x11, x10, [sp]
fffffff0096a30d4: adrp x0, 0xfffffff0077b3000
fffffff0096a30d8: add x0, x0, #0x55b
fffffff0096a30dc: bl 0xfffffff0096a3770
fffffff0096a30e0: bti c
fffffff0096a30e4: pacibsp
fffffff0096a30e8: sub sp, sp, #0x40
fffffff0096a30ec: stp x29, x30, [sp, #48]
fffffff0096a30f0: add x29, sp, #0x30
fffffff0096a30f4: mov w8, #0x524
fffffff0096a30f8: adrp x9, 0xfffffff0077b3000
fffffff0096a30fc: add x9, x9, #0x61
fffffff0096a3100: adrp x10, 0xfffffff0077b3000
fffffff0096a3104: add x10, x10, #0x4cc
fffffff0096a3108: stp x9, x8, [sp, #24]
fffffff0096a310c: adrp x8, 0xfffffff0077b3000
fffffff0096a3110: add x8, x8, #0x4c2
fffffff0096a3114: adrp x11, 0xfffffff0077b3000
fffffff0096a3118: add x11, x11, #0x4f7
fffffff0096a311c: stp x8, x10, [sp, #8]
fffffff0096a3120: str x11, [sp]
fffffff0096a3124: adrp x0, 0xfffffff0077b3000
fffffff0096a3128: add x0, x0, #0x509
fffffff0096a312c: bl 0xfffffff0096a3770
fffffff0096a3130: bti c
fffffff0096a3134: pacibsp
fffffff0096a3138: sub sp, sp, #0x30
fffffff0096a313c: stp x29, x30, [sp, #32]
fffffff0096a3140: add x29, sp, #0x20
fffffff0096a3144: ldr x8, [x0, #3120]
fffffff0096a3148: mov w9, #0xf1f
fffffff0096a314c: adrp x10, 0xfffffff0077b3000
fffffff0096a3150: add x10, x10, #0x61
fffffff0096a3154: adrp x11, 0xfffffff0077b4000
fffffff0096a3158: add x11, x11, #0x43c
fffffff0096a315c: stp x10, x9, [sp, #16]
fffffff0096a3160: stp x8, x11, [sp]
fffffff0096a3164: adrp x0, 0xfffffff0077b4000
fffffff0096a3168: add x0, x0, #0x440
fffffff0096a316c: bl 0xfffffff0096a3770
fffffff0096a3170: bti c
fffffff0096a3174: pacibsp
fffffff0096a3178: sub sp, sp, #0x30
fffffff0096a317c: stp x29, x30, [sp, #32]
fffffff0096a3180: add x29, sp, #0x20
fffffff0096a3184: ldr x8, [x0, #3120]
fffffff0096a3188: mov w9, #0xf9a
fffffff0096a318c: mov x0, x30
fffffff0096a3190: bl 0xfffffff0096a2e38
fffffff0096a3194: mov x30, x0
fffffff0096a3198: adrp x0, 0xfffffff0077b4000
fffffff0096a319c: add x0, x0, #0x4d3
fffffff0096a31a0: bl 0xfffffff0096a3770
fffffff0096a31a4: bti c
fffffff0096a31a8: pacibsp
fffffff0096a31ac: sub sp, sp, #0x30
fffffff0096a31b0: stp x29, x30, [sp, #32]
fffffff0096a31b4: add x29, sp, #0x20
fffffff0096a31b8: ldr x8, [x0, #3120]
fffffff0096a31bc: mov w9, #0xfaa
fffffff0096a31c0: mov x0, x30
fffffff0096a31c4: bl 0xfffffff0096a2e38
fffffff0096a31c8: mov x30, x0
fffffff0096a31cc: adrp x0, 0xfffffff0077b4000
fffffff0096a31d0: add x0, x0, #0x526
fffffff0096a31d4: bl 0xfffffff0096a3770
fffffff0096a31d8: bti c
fffffff0096a31dc: pacibsp
fffffff0096a31e0: sub sp, sp, #0x30
fffffff0096a31e4: stp x29, x30, [sp, #32]
fffffff0096a31e8: add x29, sp, #0x20
fffffff0096a31ec: ldr x8, [x0, #3120]
fffffff0096a31f0: mov w9, #0xe4a
fffffff0096a31f4: adrp x10, 0xfffffff0077b3000
fffffff0096a31f8: add x10, x10, #0x61
fffffff0096a31fc: adrp x11, 0xfffffff0077b4000
fffffff0096a3200: add x11, x11, #0x391
fffffff0096a3204: bl 0xfffffff0096a2dfc
fffffff0096a3208: bti c
fffffff0096a320c: pacibsp
fffffff0096a3210: sub sp, sp, #0x30
fffffff0096a3214: stp x29, x30, [sp, #32]
fffffff0096a3218: add x29, sp, #0x20
fffffff0096a321c: ldr x8, [x0, #3120]
fffffff0096a3220: mov w9, #0xe2d
fffffff0096a3224: adrp x10, 0xfffffff0077b3000
fffffff0096a3228: add x10, x10, #0x61
fffffff0096a322c: adrp x11, 0xfffffff0077b4000
fffffff0096a3230: add x11, x11, #0x366
fffffff0096a3234: bl 0xfffffff0096a2dfc
fffffff0096a3238: bti c
fffffff0096a323c: pacibsp
fffffff0096a3240: sub sp, sp, #0x30
fffffff0096a3244: stp x29, x30, [sp, #32]
fffffff0096a3248: add x29, sp, #0x20
fffffff0096a324c: ldr x8, [x0, #3120]
fffffff0096a3250: mov w9, #0x12b2
fffffff0096a3254: mov x0, x30
fffffff0096a3258: bl 0xfffffff0096a2e38
fffffff0096a325c: mov x30, x0
fffffff0096a3260: adrp x0, 0xfffffff0077b5000
fffffff0096a3264: add x0, x0, #0x2a5
fffffff0096a3268: bl 0xfffffff0096a3770
fffffff0096a326c: bti c
fffffff0096a3270: pacibsp
fffffff0096a3274: sub sp, sp, #0x30
fffffff0096a3278: stp x29, x30, [sp, #32]
fffffff0096a327c: add x29, sp, #0x20
fffffff0096a3280: ldr x8, [x0, #3120]
fffffff0096a3284: mov w9, #0x14ec
fffffff0096a3288: adrp x10, 0xfffffff0077b3000
fffffff0096a328c: add x10, x10, #0x61
fffffff0096a3290: adrp x11, 0xfffffff0077b5000
fffffff0096a3294: add x11, x11, #0x4c3
fffffff0096a3298: bl 0xfffffff0096a2dfc
fffffff0096a329c: bti c
fffffff0096a32a0: pacibsp
fffffff0096a32a4: sub sp, sp, #0x30
fffffff0096a32a8: stp x29, x30, [sp, #32]
fffffff0096a32ac: add x29, sp, #0x20
fffffff0096a32b0: ldr x8, [x0, #3120]
fffffff0096a32b4: mov w9, #0x16c
fffffff0096a32b8: mov x0, x30
fffffff0096a32bc: bl 0xfffffff0096a2e38
fffffff0096a32c0: mov x30, x0
fffffff0096a32c4: adrp x0, 0xfffffff0077b3000
fffffff0096a32c8: add x0, x0, #0x11c
fffffff0096a32cc: bl 0xfffffff0096a3770
fffffff0096a32d0: bti c
fffffff0096a32d4: pacibsp
fffffff0096a32d8: sub sp, sp, #0x30
fffffff0096a32dc: stp x29, x30, [sp, #32]
fffffff0096a32e0: add x29, sp, #0x20
fffffff0096a32e4: ldr x8, [x0, #3120]
fffffff0096a32e8: mov w9, #0x373
fffffff0096a32ec: adrp x10, 0xfffffff0077b3000
fffffff0096a32f0: add x10, x10, #0x61
fffffff0096a32f4: stp x10, x9, [sp, #16]
fffffff0096a32f8: stp x8, x0, [sp]
fffffff0096a32fc: adrp x0, 0xfffffff0077b3000
fffffff0096a3300: add x0, x0, #0x24b
fffffff0096a3304: bl 0xfffffff0096a3770
fffffff0096a3308: bti c
fffffff0096a330c: pacibsp
fffffff0096a3310: sub sp, sp, #0x50
fffffff0096a3314: stp x20, x19, [sp, #48]
fffffff0096a3318: stp x29, x30, [sp, #64]
fffffff0096a331c: add x29, sp, #0x40
fffffff0096a3320: mov x19, x2
fffffff0096a3324: ldr x20, [x0, #3120]
fffffff0096a3328: ldr x16, [x0]
fffffff0096a332c: autda x16, x1
fffffff0096a3330: mov x17, #0x570
fffffff0096a3334: add x16, x16, x17
fffffff0096a3338: ldr x8, [x16]
fffffff0096a333c: mov x1, x2
fffffff0096a3340: movk x16, #0x15fd, lsl #48
fffffff0096a3344: blraa x8, x16
fffffff0096a3348: mov x1, x30
fffffff0096a334c: bl 0xfffffff0096a2e1c
fffffff0096a3350: mov x30, x1
fffffff0096a3354: mov w9, #0x397
fffffff0096a3358: bl 0xfffffff0096a2db0
fffffff0096a335c: bti c
fffffff0096a3360: pacibsp
fffffff0096a3364: sub sp, sp, #0x50
fffffff0096a3368: stp x20, x19, [sp, #48]
fffffff0096a336c: stp x29, x30, [sp, #64]
fffffff0096a3370: add x29, sp, #0x40
fffffff0096a3374: mov x19, x2
fffffff0096a3378: ldr x20, [x0, #3120]
fffffff0096a337c: ldr x16, [x0]
fffffff0096a3380: autda x16, x1
fffffff0096a3384: mov x17, #0x570
fffffff0096a3388: add x16, x16, x17
fffffff0096a338c: ldr x8, [x16]
fffffff0096a3390: mov x1, x2
fffffff0096a3394: movk x16, #0x15fd, lsl #48
fffffff0096a3398: blraa x8, x16
fffffff0096a339c: mov x1, x30
fffffff0096a33a0: bl 0xfffffff0096a2e1c
fffffff0096a33a4: mov x30, x1
fffffff0096a33a8: mov w9, #0x3db
fffffff0096a33ac: bl 0xfffffff0096a2db0
fffffff0096a33b0: bti c
fffffff0096a33b4: pacibsp
fffffff0096a33b8: sub sp, sp, #0x50
fffffff0096a33bc: stp x20, x19, [sp, #48]
fffffff0096a33c0: stp x29, x30, [sp, #64]
fffffff0096a33c4: add x29, sp, #0x40
fffffff0096a33c8: mov x19, x2
fffffff0096a33cc: ldr x20, [x0, #3120]
fffffff0096a33d0: ldr x16, [x0]
fffffff0096a33d4: autda x16, x1
fffffff0096a33d8: mov x17, #0x570
fffffff0096a33dc: add x16, x16, x17
fffffff0096a33e0: ldr x8, [x16]
fffffff0096a33e4: mov x1, x2
fffffff0096a33e8: movk x16, #0x15fd, lsl #48
fffffff0096a33ec: blraa x8, x16
fffffff0096a33f0: mov x1, x30
fffffff0096a33f4: bl 0xfffffff0096a2e1c
fffffff0096a33f8: mov x30, x1
fffffff0096a33fc: mov w9, #0x414
fffffff0096a3400: bl 0xfffffff0096a2db0
fffffff0096a3404: bti c
fffffff0096a3408: pacibsp
fffffff0096a340c: sub sp, sp, #0x50
fffffff0096a3410: stp x20, x19, [sp, #48]
fffffff0096a3414: stp x29, x30, [sp, #64]
fffffff0096a3418: add x29, sp, #0x40
fffffff0096a341c: mov x19, x2
fffffff0096a3420: ldr x20, [x0, #3120]
fffffff0096a3424: ldr x16, [x0]
fffffff0096a3428: autda x16, x1
fffffff0096a342c: mov x17, #0x570
fffffff0096a3430: add x16, x16, x17
fffffff0096a3434: ldr x8, [x16]
fffffff0096a3438: mov x1, x2
fffffff0096a343c: movk x16, #0x15fd, lsl #48
fffffff0096a3440: blraa x8, x16
fffffff0096a3444: mov x1, x30
fffffff0096a3448: bl 0xfffffff0096a2e1c
fffffff0096a344c: mov x30, x1
fffffff0096a3450: mov w9, #0x46f
fffffff0096a3454: bl 0xfffffff0096a2db0
fffffff0096a3458: bti c
fffffff0096a345c: pacibsp
fffffff0096a3460: sub sp, sp, #0x50
fffffff0096a3464: stp x20, x19, [sp, #48]
fffffff0096a3468: stp x29, x30, [sp, #64]
fffffff0096a346c: add x29, sp, #0x40
fffffff0096a3470: mov x19, x2
fffffff0096a3474: ldr x20, [x0, #3120]
fffffff0096a3478: ldr x16, [x0]
fffffff0096a347c: autda x16, x1
fffffff0096a3480: mov x17, #0x570
fffffff0096a3484: add x16, x16, x17
fffffff0096a3488: ldr x8, [x16]
fffffff0096a348c: mov x1, x2
fffffff0096a3490: movk x16, #0x15fd, lsl #48
fffffff0096a3494: blraa x8, x16
fffffff0096a3498: mov x1, x30
fffffff0096a349c: bl 0xfffffff0096a2e1c
fffffff0096a34a0: mov x30, x1
fffffff0096a34a4: mov w9, #0x49c
fffffff0096a34a8: bl 0xfffffff0096a2db0
