fffffff00920fd80: pacia x16, x17
fffffff00920fd84: stp x8, x16, [x19, #48]
fffffff00920fd88: str x20, [x19, #64]
fffffff00920fd8c: str xzr, [x19, #72]
fffffff00920fd90: str wzr, [x19, #80]
fffffff00920fd94: mov w8, #0x2680
fffffff00920fd98: add x8, x20, x8
fffffff00920fd9c: ldrb w8, [x8]
fffffff00920fda0: tbz w8, #0, 0xfffffff00920fdc0
fffffff00920fda4: ldr w8, [x20, #9860]
fffffff00920fda8: str w8, [x19, #84]
fffffff00920fdac: ldp x29, x30, [sp, #48]
fffffff00920fdb0: ldp x20, x19, [sp, #32]
fffffff00920fdb4: ldp x22, x21, [sp, #16]
fffffff00920fdb8: ldp x24, x23, [sp], #64
fffffff00920fdbc: retab
fffffff00920fdc0: bl 0xfffffff00923653c                  ; __ZN9ApplePMGR12_cpuIdleInitEP17ml_processor_info.cold.1
fffffff00920fdc4: bti c
fffffff00920fdc8: ldr x16, [x0]
fffffff00920fdcc: mov x17, x0
fffffff00920fdd0: movk x17, #0xcda1, lsl #48
fffffff00920fdd4: autda x16, x17
fffffff00920fdd8: mov x17, #0x698
fffffff00920fddc: add x16, x16, x17
fffffff00920fde0: ldr x8, [x16]
fffffff00920fde4: mov x2, x16
fffffff00920fde8: mov x16, x8
fffffff00920fdec: mov x17, x2
fffffff00920fdf0: movk x17, #0x291e, lsl #48
fffffff00920fdf4: braa x16, x17
fffffff00920fdf8: bti c
fffffff00920fdfc: pacibsp
fffffff00920fe00: sub sp, sp, #0x40
fffffff00920fe04: stp x22, x21, [sp, #16]
fffffff00920fe08: stp x20, x19, [sp, #32]
fffffff00920fe0c: stp x29, x30, [sp, #48]
fffffff00920fe10: add x29, sp, #0x30
fffffff00920fe14: mov x21, x1
fffffff00920fe18: mov x20, x0
fffffff00920fe1c: mov w8, #0x1b60
fffffff00920fe20: add x8, x0, x8
fffffff00920fe24: ldrb w8, [x8]
fffffff00920fe28: tbnz w8, #0, 0xfffffff00920fe34
fffffff00920fe2c: mov x19, #0x0
fffffff00920fe30: b 0xfffffff00920fe3c                   ; __ZN9ApplePMGR12_cpuIdleInitEP17ml_processor_info+0x128
fffffff00920fe34: bl 0xfffffff0092395ec                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x6b8
fffffff00920fe38: mov x19, x0
fffffff00920fe3c: str xzr, [sp, #8]
fffffff00920fe40: ldr x16, [x20]
fffffff00920fe44: mov x17, x20
fffffff00920fe48: movk x17, #0xcda1, lsl #48
fffffff00920fe4c: autda x16, x17
fffffff00920fe50: mov x17, #0x688
fffffff00920fe54: add x16, x16, x17
fffffff00920fe58: ldr x8, [x16]
fffffff00920fe5c: add x1, sp, #0xc
fffffff00920fe60: add x2, sp, #0x8
fffffff00920fe64: mov x0, x20
fffffff00920fe68: movk x16, #0x659e, lsl #48
fffffff00920fe6c: blraa x8, x16
fffffff00920fe70: add x8, x20, #0x3f, lsl #12
fffffff00920fe74: add x22, x8, #0x150
fffffff00920fe78: ldr x8, [x22]
fffffff00920fe7c: ldp w9, w10, [sp, #8]
fffffff00920fe80: mov w11, #0x8e08
fffffff00920fe84: lsl x10, x10, #3
fffffff00920fe88: umaddl x9, w9, w11, x10
fffffff00920fe8c: mov w10, #0x8098
fffffff00920fe90: add x9, x9, x10
fffffff00920fe94: cmp x9, w9, sxtw
fffffff00920fe98: add x10, x8, w9, sxtw
fffffff00920fe9c: add x16, x8, x9
fffffff00920fea0: movk x16, #0x2bad, lsl #48
fffffff00920fea4: csel x10, x10, x16, eq
fffffff00920fea8: ldr x1, [x10]
fffffff00920feac: mov x0, x20
fffffff00920feb0: mov w2, #0x1
fffffff00920feb4: mov x3, x21
fffffff00920feb8: bl 0xfffffff00920f048                  ; __ZN9ApplePMGR8_cpuIdleEPNS_7CPUCoreEbPy
fffffff00920febc: mov w8, #0x1b60
fffffff00920fec0: add x8, x20, x8
fffffff00920fec4: ldrb w8, [x8]
fffffff00920fec8: tbz w8, #0, 0xfffffff00920ff08
fffffff00920fecc: ldr x8, [x22]
fffffff00920fed0: ldr w9, [sp, #8]
fffffff00920fed4: mov w10, #0x8e08
fffffff00920fed8: mov w11, #0x8340
fffffff00920fedc: umaddl x9, w9, w10, x11
fffffff00920fee0: cmp x9, w9, sxtw
fffffff00920fee4: add x10, x8, w9, sxtw
fffffff00920fee8: add x16, x8, x9
fffffff00920feec: movk x16, #0x2bad, lsl #48
fffffff00920fef0: csel x10, x10, x16, eq
fffffff00920fef4: ldr x20, [x10]
fffffff00920fef8: bl 0xfffffff0092395ec                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x6b8
fffffff00920fefc: sub x1, x0, x19
fffffff00920ff00: mov x0, x20
fffffff00920ff04: bl 0xfffffff00923933c                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x408
fffffff00920ff08: ldp x29, x30, [sp, #48]
fffffff00920ff0c: ldp x20, x19, [sp, #32]
fffffff00920ff10: ldp x22, x21, [sp, #16]
fffffff00920ff14: add sp, sp, #0x40
fffffff00920ff18: retab
fffffff00920ff1c: bti c
fffffff00920ff20: pacibsp
fffffff00920ff24: sub sp, sp, #0x40
fffffff00920ff28: stp x22, x21, [sp, #16]
fffffff00920ff2c: stp x20, x19, [sp, #32]
fffffff00920ff30: stp x29, x30, [sp, #48]
fffffff00920ff34: add x29, sp, #0x30
fffffff00920ff38: mov x21, x1
fffffff00920ff3c: mov x20, x0
fffffff00920ff40: mov w8, #0x1b60
fffffff00920ff44: add x8, x0, x8
fffffff00920ff48: ldrb w8, [x8]
fffffff00920ff4c: tbnz w8, #0, 0xfffffff00920ff58
fffffff00920ff50: mov x19, #0x0
fffffff00920ff54: b 0xfffffff00920ff60                   ; __ZN9ApplePMGR12_cpuIdleInitEP17ml_processor_info+0x24c
fffffff00920ff58: bl 0xfffffff0092395ec                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x6b8
fffffff00920ff5c: mov x19, x0
fffffff00920ff60: str xzr, [sp, #8]
fffffff00920ff64: ldr x16, [x20]
fffffff00920ff68: mov x17, x20
fffffff00920ff6c: movk x17, #0xcda1, lsl #48
fffffff00920ff70: autda x16, x17
fffffff00920ff74: mov x17, #0x688
fffffff00920ff78: add x16, x16, x17
fffffff00920ff7c: ldr x8, [x16]
fffffff00920ff80: add x1, sp, #0xc
fffffff00920ff84: add x2, sp, #0x8
fffffff00920ff88: mov x0, x20
fffffff00920ff8c: movk x16, #0x659e, lsl #48
fffffff00920ff90: blraa x8, x16
fffffff00920ff94: add x8, x20, #0x3f, lsl #12
fffffff00920ff98: add x22, x8, #0x150
fffffff00920ff9c: ldr x8, [x22]
fffffff00920ffa0: ldp w9, w10, [sp, #8]
fffffff00920ffa4: mov w11, #0x8e08
fffffff00920ffa8: lsl x10, x10, #3
fffffff00920ffac: umaddl x9, w9, w11, x10
fffffff00920ffb0: mov w10, #0x8098
fffffff00920ffb4: add x9, x9, x10
fffffff00920ffb8: cmp x9, w9, sxtw
fffffff00920ffbc: add x10, x8, w9, sxtw
fffffff00920ffc0: add x16, x8, x9
fffffff00920ffc4: movk x16, #0x2bad, lsl #48
fffffff00920ffc8: csel x10, x10, x16, eq
fffffff00920ffcc: ldr x1, [x10]
fffffff00920ffd0: mov x0, x20
fffffff00920ffd4: mov w2, #0x0
fffffff00920ffd8: mov x3, x21
fffffff00920ffdc: bl 0xfffffff00920f048                  ; __ZN9ApplePMGR8_cpuIdleEPNS_7CPUCoreEbPy
fffffff00920ffe0: mov w8, #0x1b60
fffffff00920ffe4: add x8, x20, x8
fffffff00920ffe8: ldrb w8, [x8]
fffffff00920ffec: tbz w8, #0, 0xfffffff00921002c
fffffff00920fff0: ldr x8, [x22]
fffffff00920fff4: ldr w9, [sp, #8]
fffffff00920fff8: mov w10, #0x8e08
fffffff00920fffc: mov w11, #0x8348
fffffff009210000: umaddl x9, w9, w10, x11
fffffff009210004: cmp x9, w9, sxtw
fffffff009210008: add x10, x8, w9, sxtw
fffffff00921000c: add x16, x8, x9
fffffff009210010: movk x16, #0x2bad, lsl #48
fffffff009210014: csel x10, x10, x16, eq
fffffff009210018: ldr x20, [x10]
fffffff00921001c: bl 0xfffffff0092395ec                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x6b8
fffffff009210020: sub x1, x0, x19
fffffff009210024: mov x0, x20
fffffff009210028: bl 0xfffffff00923933c                  ; __ZN20ACCSlewRateAnalyticsnwEm.cold.1+0x408
fffffff00921002c: ldp x29, x30, [sp, #48]
fffffff009210030: ldp x20, x19, [sp, #32]
fffffff009210034: ldp x22, x21, [sp, #16]
fffffff009210038: add sp, sp, #0x40
fffffff00921003c: retab
fffffff009210040: bti c
fffffff009210044: pacibsp
fffffff009210048: sub sp, sp, #0x30
fffffff00921004c: stp x20, x19, [sp, #16]
fffffff009210050: stp x29, x30, [sp, #32]
fffffff009210054: add x29, sp, #0x20
fffffff009210058: mov x19, x1
fffffff00921005c: mov x20, x0
fffffff009210060: str xzr, [sp, #8]
fffffff009210064: ldr x16, [x0]
fffffff009210068: mov x17, x0
fffffff00921006c: movk x17, #0xcda1, lsl #48
fffffff009210070: autda x16, x17
fffffff009210074: mov x17, #0x688
fffffff009210078: add x16, x16, x17
fffffff00921007c: ldr x8, [x16]
fffffff009210080: add x1, sp, #0xc
fffffff009210084: add x2, sp, #0x8
fffffff009210088: movk x16, #0x659e, lsl #48
fffffff00921008c: blraa x8, x16
fffffff009210090: add x8, x20, #0x3f, lsl #12
fffffff009210094: add x8, x8, #0x150
fffffff009210098: ldr x8, [x8]
fffffff00921009c: ldp w9, w10, [sp, #8]
fffffff0092100a0: mov w11, #0x8e08
fffffff0092100a4: lsl x10, x10, #3
fffffff0092100a8: umaddl x9, w9, w11, x10
fffffff0092100ac: mov w10, #0x8098
fffffff0092100b0: add x9, x9, x10
fffffff0092100b4: cmp x9, w9, sxtw
fffffff0092100b8: add x10, x8, w9, sxtw
fffffff0092100bc: add x16, x8, x9
