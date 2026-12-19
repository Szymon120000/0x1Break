fffffff00921b680: mov x17, x4
fffffff00921b684: movk x17, #0xb58c, lsl #48
fffffff00921b688: braa x16, x17
fffffff00921b68c: bti c
fffffff00921b690: ret
fffffff00921b694: bti c
fffffff00921b698: pacibsp
fffffff00921b69c: stp x20, x19, [sp, #-32]!
fffffff00921b6a0: stp x29, x30, [sp, #16]
fffffff00921b6a4: add x29, sp, #0x10
fffffff00921b6a8: mov x19, x1
fffffff00921b6ac: mov w1, #0x0
fffffff00921b6b0: bl 0xfffffff00921872c                  ; __ZNK11ApplePMGRv220getChildPMGRInstanceEj
fffffff00921b6b4: ldr x16, [x0]
fffffff00921b6b8: mov x17, x0
fffffff00921b6bc: movk x17, #0xcda1, lsl #48
fffffff00921b6c0: autda x16, x17
fffffff00921b6c4: mov x17, #0x6d0
fffffff00921b6c8: add x16, x16, x17
fffffff00921b6cc: ldr x8, [x16]
fffffff00921b6d0: mov x2, x16
fffffff00921b6d4: mov x16, x8
fffffff00921b6d8: mov x1, x19
fffffff00921b6dc: ldp x29, x30, [sp, #16]
fffffff00921b6e0: ldp x20, x19, [sp], #32
fffffff00921b6e4: autibsp
fffffff00921b6e8: eor x17, x30, x30, lsl #1
fffffff00921b6ec: tbz x17, #62, 0xfffffff00921b6f4
fffffff00921b6f0: brk #0xc471
fffffff00921b6f4: mov x17, x2
fffffff00921b6f8: movk x17, #0xe3ca, lsl #48
fffffff00921b6fc: braa x16, x17
fffffff00921b700: bti c
fffffff00921b704: pacibsp
fffffff00921b708: stp x20, x19, [sp, #-32]!
fffffff00921b70c: stp x29, x30, [sp, #16]
fffffff00921b710: add x29, sp, #0x10
fffffff00921b714: mov x19, x1
fffffff00921b718: mov w1, #0x0
fffffff00921b71c: bl 0xfffffff00921872c                  ; __ZNK11ApplePMGRv220getChildPMGRInstanceEj
fffffff00921b720: ldr x16, [x0]
fffffff00921b724: mov x17, x0
fffffff00921b728: movk x17, #0xcda1, lsl #48
fffffff00921b72c: autda x16, x17
fffffff00921b730: mov x17, #0x568
fffffff00921b734: add x16, x16, x17
fffffff00921b738: ldr x8, [x16]
fffffff00921b73c: mov x2, x16
fffffff00921b740: mov x16, x8
fffffff00921b744: mov x1, x19
fffffff00921b748: ldp x29, x30, [sp, #16]
fffffff00921b74c: ldp x20, x19, [sp], #32
fffffff00921b750: autibsp
fffffff00921b754: eor x17, x30, x30, lsl #1
fffffff00921b758: tbz x17, #62, 0xfffffff00921b760
fffffff00921b75c: brk #0xc471
fffffff00921b760: mov x17, x2
fffffff00921b764: movk x17, #0x7642, lsl #48
fffffff00921b768: braa x16, x17
fffffff00921b76c: bti c
fffffff00921b770: pacibsp
fffffff00921b774: stp x26, x25, [sp, #-80]!
fffffff00921b778: stp x24, x23, [sp, #16]
fffffff00921b77c: stp x22, x21, [sp, #32]
fffffff00921b780: stp x20, x19, [sp, #48]
fffffff00921b784: stp x29, x30, [sp, #64]
fffffff00921b788: add x29, sp, #0x40
fffffff00921b78c: mov x20, x1
fffffff00921b790: mov x19, x0
fffffff00921b794: mov w23, #0x1001
fffffff00921b798: movk w23, #0x2700, lsl #16
fffffff00921b79c: ldr x16, [x0]
fffffff00921b7a0: mov x24, x0
fffffff00921b7a4: movk x24, #0xcda1, lsl #48
fffffff00921b7a8: mov x17, x0
fffffff00921b7ac: movk x17, #0xcda1, lsl #48
fffffff00921b7b0: autda x16, x17
fffffff00921b7b4: mov x17, #0x6c8
fffffff00921b7b8: add x16, x16, x17
fffffff00921b7bc: ldr x8, [x16]
fffffff00921b7c0: movk x16, #0xf90, lsl #48
fffffff00921b7c4: blraa x8, x16
fffffff00921b7c8: mov x1, x0
fffffff00921b7cc: mov x0, x19
fffffff00921b7d0: bl 0xfffffff009219418                  ; _OUTLINED_FUNCTION_0_0+0x5cc
fffffff00921b7d4: mov x21, x0
fffffff00921b7d8: mov x17, x19
fffffff00921b7dc: ldr x16, [x19]
fffffff00921b7e0: movk x17, #0xcda1, lsl #48
fffffff00921b7e4: autda x16, x17
fffffff00921b7e8: mov x17, x16
fffffff00921b7ec: xpacd x17
fffffff00921b7f0: cmp x16, x17
fffffff00921b7f4: b.eq 0xfffffff00921b7fc                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x12a8
fffffff00921b7f8: brk #0xc472
fffffff00921b7fc: add x8, x16, #0x6c8
fffffff00921b800: ldr x9, [x16, #1736]
fffffff00921b804: mov x0, x19
fffffff00921b808: mov x17, x8
fffffff00921b80c: movk x17, #0xf90, lsl #48
fffffff00921b810: blraa x9, x17
fffffff00921b814: mov x22, x0
fffffff00921b818: mov x17, x19
fffffff00921b81c: ldr x16, [x19]
fffffff00921b820: movk x17, #0xcda1, lsl #48
fffffff00921b824: autda x16, x17
fffffff00921b828: mov x17, x16
fffffff00921b82c: xpacd x17
fffffff00921b830: cmp x16, x17
fffffff00921b834: b.eq 0xfffffff00921b83c                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x12e8
fffffff00921b838: brk #0xc472
fffffff00921b83c: add x8, x16, #0x960
fffffff00921b840: ldr x9, [x16, #2400]
fffffff00921b844: mov x0, x19
fffffff00921b848: mov x17, x8
fffffff00921b84c: movk x17, #0xd131, lsl #48
fffffff00921b850: blraa x9, x17
fffffff00921b854: adrp x25, 0xfffffff007ffb000           ; page @0xfffffff007ffb000
fffffff00921b858: ldr x25, [x25, #2680]                  ; MEM @0xfffffff007ffba78 = 0x10000004364a20
fffffff00921b85c: ldr w8, [x25]
fffffff00921b860: tst w8, #0xfffffff7
fffffff00921b864: b.eq 0xfffffff00921b888                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x1334
fffffff00921b868: mov w1, w22
fffffff00921b86c: mov w0, #0x1001
fffffff00921b870: movk w0, #0x2700, lsl #16
fffffff00921b874: mov w2, #0x1
fffffff00921b878: mov w3, #0xffffffff
fffffff00921b87c: mov w4, #0xffffffff
fffffff00921b880: mov x5, #0x0
fffffff00921b884: bl 0xfffffff00923956c                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x638
fffffff00921b888: mov x0, x19
fffffff00921b88c: mov x1, x21
fffffff00921b890: bl 0xfffffff00921872c                  ; __ZNK11ApplePMGRv220getChildPMGRInstanceEj
fffffff00921b894: ldr x16, [x0]
fffffff00921b898: mov x17, x0
fffffff00921b89c: movk x17, #0xcda1, lsl #48
fffffff00921b8a0: autda x16, x17
fffffff00921b8a4: mov x17, #0x570
fffffff00921b8a8: add x16, x16, x17
fffffff00921b8ac: ldr x8, [x16]
fffffff00921b8b0: mov x1, x20
fffffff00921b8b4: movk x16, #0x7475, lsl #48
fffffff00921b8b8: blraa x8, x16
fffffff00921b8bc: mov x17, x24
fffffff00921b8c0: ldr x16, [x19]
fffffff00921b8c4: autda x16, x17
fffffff00921b8c8: mov x17, x16
fffffff00921b8cc: xpacd x17
fffffff00921b8d0: cmp x16, x17
fffffff00921b8d4: b.eq 0xfffffff00921b8dc                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x1388
fffffff00921b8d8: brk #0xc472
fffffff00921b8dc: add x8, x16, #0x6c8
fffffff00921b8e0: ldr x9, [x16, #1736]
fffffff00921b8e4: mov x0, x19
fffffff00921b8e8: mov x17, x8
fffffff00921b8ec: movk x17, #0xf90, lsl #48
fffffff00921b8f0: blraa x9, x17
fffffff00921b8f4: mov x20, x0
fffffff00921b8f8: mov x17, x24
fffffff00921b8fc: ldr x16, [x19]
fffffff00921b900: autda x16, x17
fffffff00921b904: mov x17, x16
fffffff00921b908: xpacd x17
fffffff00921b90c: cmp x16, x17
fffffff00921b910: b.eq 0xfffffff00921b918                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x13c4
fffffff00921b914: brk #0xc472
fffffff00921b918: add x8, x16, #0x960
fffffff00921b91c: ldr x9, [x16, #2400]
fffffff00921b920: mov x0, x19
fffffff00921b924: mov x17, x8
fffffff00921b928: movk x17, #0xd131, lsl #48
fffffff00921b92c: blraa x9, x17
fffffff00921b930: ldr w8, [x25]
fffffff00921b934: tst w8, #0xfffffff7
fffffff00921b938: b.eq 0xfffffff00921b97c                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x1428
fffffff00921b93c: mov w1, w20
fffffff00921b940: add w0, w23, #0x1
fffffff00921b944: mov w2, #0x1
fffffff00921b948: mov w3, #0xffffffff
fffffff00921b94c: mov w4, #0xffffffff
fffffff00921b950: mov x5, #0x0
fffffff00921b954: ldp x29, x30, [sp, #64]
fffffff00921b958: ldp x20, x19, [sp, #48]
fffffff00921b95c: ldp x22, x21, [sp, #32]
fffffff00921b960: ldp x24, x23, [sp, #16]
fffffff00921b964: ldp x26, x25, [sp], #80
fffffff00921b968: autibsp
fffffff00921b96c: eor x16, x30, x30, lsl #1
fffffff00921b970: tbz x16, #62, 0xfffffff00921b978
fffffff00921b974: brk #0xc471
fffffff00921b978: b 0xfffffff00923956c                   ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x638
fffffff00921b97c: ldp x29, x30, [sp, #64]
fffffff00921b980: ldp x20, x19, [sp, #48]
fffffff00921b984: ldp x22, x21, [sp, #32]
fffffff00921b988: ldp x24, x23, [sp, #16]
fffffff00921b98c: ldp x26, x25, [sp], #80
fffffff00921b990: retab
fffffff00921b994: bti c
fffffff00921b998: pacibsp
fffffff00921b99c: stp x26, x25, [sp, #-80]!
fffffff00921b9a0: stp x24, x23, [sp, #16]
fffffff00921b9a4: stp x22, x21, [sp, #32]
fffffff00921b9a8: stp x20, x19, [sp, #48]
fffffff00921b9ac: stp x29, x30, [sp, #64]
fffffff00921b9b0: add x29, sp, #0x40
fffffff00921b9b4: mov x20, x1
fffffff00921b9b8: mov x19, x0
fffffff00921b9bc: mov w23, #0x1001
fffffff00921b9c0: movk w23, #0x2700, lsl #16
fffffff00921b9c4: ldr x16, [x0]
fffffff00921b9c8: mov x24, x0
fffffff00921b9cc: movk x24, #0xcda1, lsl #48
fffffff00921b9d0: mov x17, x0
fffffff00921b9d4: movk x17, #0xcda1, lsl #48
fffffff00921b9d8: autda x16, x17
fffffff00921b9dc: mov x17, #0x6c8
fffffff00921b9e0: add x16, x16, x17
fffffff00921b9e4: ldr x8, [x16]
fffffff00921b9e8: movk x16, #0xf90, lsl #48
fffffff00921b9ec: blraa x8, x16
fffffff00921b9f0: mov x1, x0
fffffff00921b9f4: mov x0, x19
fffffff00921b9f8: bl 0xfffffff009219418                  ; _OUTLINED_FUNCTION_0_0+0x5cc
fffffff00921b9fc: mov x21, x0
fffffff00921ba00: mov x17, x19
fffffff00921ba04: ldr x16, [x19]
fffffff00921ba08: movk x17, #0xcda1, lsl #48
fffffff00921ba0c: autda x16, x17
fffffff00921ba10: mov x17, x16
fffffff00921ba14: xpacd x17
fffffff00921ba18: cmp x16, x17
fffffff00921ba1c: b.eq 0xfffffff00921ba24                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x14d0
fffffff00921ba20: brk #0xc472
fffffff00921ba24: add x8, x16, #0x6c8
fffffff00921ba28: ldr x9, [x16, #1736]
fffffff00921ba2c: mov x0, x19
fffffff00921ba30: mov x17, x8
fffffff00921ba34: movk x17, #0xf90, lsl #48
fffffff00921ba38: blraa x9, x17
fffffff00921ba3c: mov x22, x0
fffffff00921ba40: mov x17, x19
fffffff00921ba44: ldr x16, [x19]
fffffff00921ba48: movk x17, #0xcda1, lsl #48
fffffff00921ba4c: autda x16, x17
fffffff00921ba50: mov x17, x16
fffffff00921ba54: xpacd x17
fffffff00921ba58: cmp x16, x17
fffffff00921ba5c: b.eq 0xfffffff00921ba64                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x1510
fffffff00921ba60: brk #0xc472
fffffff00921ba64: add x8, x16, #0x960
fffffff00921ba68: ldr x9, [x16, #2400]
fffffff00921ba6c: mov x0, x19
fffffff00921ba70: mov x17, x8
fffffff00921ba74: movk x17, #0xd131, lsl #48
fffffff00921ba78: blraa x9, x17
fffffff00921ba7c: adrp x25, 0xfffffff007ffb000           ; page @0xfffffff007ffb000
fffffff00921ba80: ldr x25, [x25, #2680]                  ; MEM @0xfffffff007ffba78 = 0x10000004364a20
fffffff00921ba84: ldr w8, [x25]
fffffff00921ba88: tst w8, #0xfffffff7
fffffff00921ba8c: b.eq 0xfffffff00921bab0                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x155c
fffffff00921ba90: mov w1, w22
fffffff00921ba94: mov w0, #0x1001
fffffff00921ba98: movk w0, #0x2700, lsl #16
fffffff00921ba9c: mov x2, #0x0
fffffff00921baa0: mov w3, #0xffffffff
fffffff00921baa4: mov w4, #0xffffffff
fffffff00921baa8: mov x5, #0x0
fffffff00921baac: bl 0xfffffff00923956c                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x638
fffffff00921bab0: mov x0, x19
fffffff00921bab4: mov x1, x21
fffffff00921bab8: bl 0xfffffff00921872c                  ; __ZNK11ApplePMGRv220getChildPMGRInstanceEj
fffffff00921babc: ldr x16, [x0]
fffffff00921bac0: mov x17, x0
fffffff00921bac4: movk x17, #0xcda1, lsl #48
fffffff00921bac8: autda x16, x17
fffffff00921bacc: mov x17, #0x578
fffffff00921bad0: add x16, x16, x17
fffffff00921bad4: ldr x8, [x16]
fffffff00921bad8: mov x1, x20
fffffff00921badc: movk x16, #0xec90, lsl #48
fffffff00921bae0: blraa x8, x16
fffffff00921bae4: mov x17, x24
fffffff00921bae8: ldr x16, [x19]
fffffff00921baec: autda x16, x17
fffffff00921baf0: mov x17, x16
fffffff00921baf4: xpacd x17
fffffff00921baf8: cmp x16, x17
fffffff00921bafc: b.eq 0xfffffff00921bb04                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x15b0
fffffff00921bb00: brk #0xc472
fffffff00921bb04: add x8, x16, #0x6c8
fffffff00921bb08: ldr x9, [x16, #1736]
fffffff00921bb0c: mov x0, x19
fffffff00921bb10: mov x17, x8
fffffff00921bb14: movk x17, #0xf90, lsl #48
fffffff00921bb18: blraa x9, x17
fffffff00921bb1c: mov x20, x0
fffffff00921bb20: mov x17, x24
fffffff00921bb24: ldr x16, [x19]
fffffff00921bb28: autda x16, x17
fffffff00921bb2c: mov x17, x16
fffffff00921bb30: xpacd x17
fffffff00921bb34: cmp x16, x17
fffffff00921bb38: b.eq 0xfffffff00921bb40                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x15ec
fffffff00921bb3c: brk #0xc472
fffffff00921bb40: add x8, x16, #0x960
fffffff00921bb44: ldr x9, [x16, #2400]
fffffff00921bb48: mov x0, x19
fffffff00921bb4c: mov x17, x8
fffffff00921bb50: movk x17, #0xd131, lsl #48
fffffff00921bb54: blraa x9, x17
fffffff00921bb58: ldr w8, [x25]
fffffff00921bb5c: tst w8, #0xfffffff7
fffffff00921bb60: b.eq 0xfffffff00921bba4                ; __ZN11ApplePMGRv217_enablePSDServiceEmmmmPc+0x1650
fffffff00921bb64: mov w1, w20
fffffff00921bb68: add w0, w23, #0x1
fffffff00921bb6c: mov x2, #0x0
fffffff00921bb70: mov w3, #0xffffffff
fffffff00921bb74: mov w4, #0xffffffff
fffffff00921bb78: mov x5, #0x0
fffffff00921bb7c: ldp x29, x30, [sp, #64]
fffffff00921bb80: ldp x20, x19, [sp, #48]
fffffff00921bb84: ldp x22, x21, [sp, #32]
fffffff00921bb88: ldp x24, x23, [sp, #16]
fffffff00921bb8c: ldp x26, x25, [sp], #80
fffffff00921bb90: autibsp
fffffff00921bb94: eor x16, x30, x30, lsl #1
fffffff00921bb98: tbz x16, #62, 0xfffffff00921bba0
fffffff00921bb9c: brk #0xc471
fffffff00921bba0: b 0xfffffff00923956c                   ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x638
fffffff00921bba4: ldp x29, x30, [sp, #64]
fffffff00921bba8: ldp x20, x19, [sp, #48]
fffffff00921bbac: ldp x22, x21, [sp, #32]
fffffff00921bbb0: ldp x24, x23, [sp, #16]
fffffff00921bbb4: ldp x26, x25, [sp], #80
fffffff00921bbb8: retab
fffffff00921bbbc: bti c
fffffff00921bbc0: pacibsp
fffffff00921bbc4: stp x20, x19, [sp, #-32]!
fffffff00921bbc8: stp x29, x30, [sp, #16]
fffffff00921bbcc: add x29, sp, #0x10
fffffff00921bbd0: mov x19, x1
fffffff00921bbd4: mov w1, #0x0
fffffff00921bbd8: bl 0xfffffff00921872c                  ; __ZNK11ApplePMGRv220getChildPMGRInstanceEj
fffffff00921bbdc: ldr x16, [x0]
fffffff00921bbe0: mov x17, x0
fffffff00921bbe4: movk x17, #0xcda1, lsl #48
fffffff00921bbe8: autda x16, x17
fffffff00921bbec: mov x17, #0x580
fffffff00921bbf0: add x16, x16, x17
fffffff00921bbf4: ldr x8, [x16]
fffffff00921bbf8: mov x2, x16
fffffff00921bbfc: mov x16, x8
fffffff00921bc00: mov x1, x19
fffffff00921bc04: ldp x29, x30, [sp, #16]
fffffff00921bc08: ldp x20, x19, [sp], #32
fffffff00921bc0c: autibsp
fffffff00921bc10: eor x17, x30, x30, lsl #1
fffffff00921bc14: tbz x17, #62, 0xfffffff00921bc1c
fffffff00921bc18: brk #0xc471
fffffff00921bc1c: mov x17, x2
fffffff00921bc20: movk x17, #0xe0fd, lsl #48
fffffff00921bc24: braa x16, x17
fffffff00921bc28: bti c
fffffff00921bc2c: pacibsp
fffffff00921bc30: sub sp, sp, #0x60
fffffff00921bc34: stp x26, x25, [sp, #16]
fffffff00921bc38: stp x24, x23, [sp, #32]
fffffff00921bc3c: stp x22, x21, [sp, #48]
