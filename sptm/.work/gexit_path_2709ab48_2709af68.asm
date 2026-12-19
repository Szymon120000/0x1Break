0xfffffff02709ab48: bti      j
0xfffffff02709ab4c: mrs      x8, S3_6_C15_C11_1
0xfffffff02709ab50: add      x8, x8, #0xb00
0xfffffff02709ab54: ldr      x9, [x8, #0x20]
0xfffffff02709ab58: mov      sp, x9
0xfffffff02709ab5c: add      x9, x8, #0x40
0xfffffff02709ab60: ldp      x0, x1, [x9]
0xfffffff02709ab64: ldp      x2, x3, [x9, #0x10]
0xfffffff02709ab68: ldp      x4, x5, [x9, #0x20]
0xfffffff02709ab6c: ldp      x6, x7, [x9, #0x30]
0xfffffff02709ab70: ldr      x10, [x8, #0x38]
0xfffffff02709ab74: sub      x10, x10, #0x1
0xfffffff02709ab78: str      x10, [x8, #0x38]
0xfffffff02709ab7c: cmp      x10, #0x2
0xfffffff02709ab80: b.hi     0xfffffff02709ab80 <__text+0x2b80>  ; target=0xfffffff02709ab80
0xfffffff02709ab84: cmp      x10, #0x2
0xfffffff02709ab88: b.hi     0xfffffff02709ab88 <__text+0x2b88>  ; target=0xfffffff02709ab88
0xfffffff02709ab8c: b.eq     0xfffffff02709aba0 <__text+0x2ba0>  ; target=0xfffffff02709aba0
0xfffffff02709ab90: cmp      x10, #0x1
0xfffffff02709ab94: b.eq     0xfffffff02709aba8 <__text+0x2ba8>  ; target=0xfffffff02709aba8
0xfffffff02709ab98: add      x9, x8, #0x80
0xfffffff02709ab9c: b        0xfffffff02709abac <__text+0x2bac>  ; target=0xfffffff02709abac
0xfffffff02709aba0: add      x9, x8, #0x200
0xfffffff02709aba4: b        0xfffffff02709abac <__text+0x2bac>  ; target=0xfffffff02709abac
0xfffffff02709aba8: add      x9, x8, #0x140
0xfffffff02709abac: ldp      x19, x20, [x9]
0xfffffff02709abb0: ldp      x21, x22, [x9, #0x10]
0xfffffff02709abb4: ldp      x23, x24, [x9, #0x20]
0xfffffff02709abb8: ldp      x25, x26, [x9, #0x30]
0xfffffff02709abbc: ldp      x27, x28, [x9, #0x40]
0xfffffff02709abc0: ldp      x29, x30, [x9, #0x90]
0xfffffff02709abc4: ldp      d8, d9, [x9, #0x50]
0xfffffff02709abc8: ldp      d10, d11, [x9, #0x60]
0xfffffff02709abcc: ldp      d12, d13, [x9, #0x70]
0xfffffff02709abd0: ldp      d14, d15, [x9, #0x80]
0xfffffff02709abd4: ldr      x10, [x9, #0xb0]
0xfffffff02709abd8: msr      S3_6_C15_C10_3, x10
0xfffffff02709abdc: ldr      x10, [x9, #0xa0]
0xfffffff02709abe0: msr      SP_EL0, x10
0xfffffff02709abe4: ldr      x10, [x9, #0xa8]
0xfffffff02709abe8: msr      S3_6_C15_C10_6, x10
0xfffffff02709abec: eret     
0xfffffff02709abf0: bti      j
0xfffffff02709abf4: mrs      x8, S3_6_C15_C11_1
0xfffffff02709abf8: add      x8, x8, #0xb00
0xfffffff02709abfc: ldr      x9, [x8, #0x20]
0xfffffff02709ac00: mov      sp, x9
0xfffffff02709ac04: add      x9, x8, #0x40
0xfffffff02709ac08: ldp      x0, x1, [x9]
0xfffffff02709ac0c: ldp      x2, x3, [x9, #0x10]
0xfffffff02709ac10: ldp      x4, x5, [x9, #0x20]
0xfffffff02709ac14: ldp      x6, x7, [x9, #0x30]
0xfffffff02709ac18: ldr      x10, [x8, #0x38]
0xfffffff02709ac1c: sub      x10, x10, #0x1
0xfffffff02709ac20: str      x10, [x8, #0x38]
0xfffffff02709ac24: cmp      x10, #0x2
0xfffffff02709ac28: b.hi     0xfffffff02709ac28 <__text+0x2c28>  ; target=0xfffffff02709ac28
0xfffffff02709ac2c: cmp      x10, #0x2
0xfffffff02709ac30: b.hi     0xfffffff02709ac30 <__text+0x2c30>  ; target=0xfffffff02709ac30
0xfffffff02709ac34: b.eq     0xfffffff02709ac48 <__text+0x2c48>  ; target=0xfffffff02709ac48
0xfffffff02709ac38: cmp      x10, #0x1
0xfffffff02709ac3c: b.eq     0xfffffff02709ac50 <__text+0x2c50>  ; target=0xfffffff02709ac50
0xfffffff02709ac40: add      x9, x8, #0x80
0xfffffff02709ac44: b        0xfffffff02709ac54 <__text+0x2c54>  ; target=0xfffffff02709ac54
0xfffffff02709ac48: add      x9, x8, #0x200
0xfffffff02709ac4c: b        0xfffffff02709ac54 <__text+0x2c54>  ; target=0xfffffff02709ac54
0xfffffff02709ac50: add      x9, x8, #0x140
0xfffffff02709ac54: ldp      x19, x20, [x9]
0xfffffff02709ac58: ldp      x21, x22, [x9, #0x10]
0xfffffff02709ac5c: ldp      x23, x24, [x9, #0x20]
0xfffffff02709ac60: ldp      x25, x26, [x9, #0x30]
0xfffffff02709ac64: ldp      x27, x28, [x9, #0x40]
0xfffffff02709ac68: ldp      x29, x30, [x9, #0x90]
0xfffffff02709ac6c: ldp      d8, d9, [x9, #0x50]
0xfffffff02709ac70: ldp      d10, d11, [x9, #0x60]
0xfffffff02709ac74: ldp      d12, d13, [x9, #0x70]
0xfffffff02709ac78: ldp      d14, d15, [x9, #0x80]
0xfffffff02709ac7c: ldr      x10, [x9, #0xb0]
0xfffffff02709ac80: msr      S3_6_C15_C10_3, x10
0xfffffff02709ac84: ldr      x10, [x9, #0xa0]
0xfffffff02709ac88: msr      S3_6_C15_C10_0, x10
0xfffffff02709ac8c: ldr      x10, [x9, #0xa8]
0xfffffff02709ac90: msr      S3_6_C15_C10_6, x10
0xfffffff02709ac94: eret     
0xfffffff02709ac98: pacibsp  
0xfffffff02709ac9c: mrs      x11, DAIF
0xfffffff02709aca0: msr      DAIFSet, #0xf
0xfffffff02709aca4: msr      SPSel, #0x1
0xfffffff02709aca8: mrs      x8, S3_6_C15_C11_1
0xfffffff02709acac: add      x8, x8, #0xb00
0xfffffff02709acb0: ldr      x9, [x8, #0x20]
0xfffffff02709acb4: mov      sp, x9
0xfffffff02709acb8: ldr      x9, [x8, #0x38]
0xfffffff02709acbc: cmp      x9, #0x1
0xfffffff02709acc0: b.ne     0xfffffff02709acc0 <__text+0x2cc0>  ; target=0xfffffff02709acc0
0xfffffff02709acc4: add      x9, x8, #0x40
0xfffffff02709acc8: stp      x0, x1, [x9]
0xfffffff02709accc: stp      x2, x3, [x9, #0x10]
0xfffffff02709acd0: stp      x4, x5, [x9, #0x20]
0xfffffff02709acd4: stp      x6, x7, [x9, #0x30]
0xfffffff02709acd8: ldr      x10, [x8, #0x38]
0xfffffff02709acdc: cmp      x10, #0x2
0xfffffff02709ace0: b.hi     0xfffffff02709ace0 <__text+0x2ce0>  ; target=0xfffffff02709ace0
0xfffffff02709ace4: cmp      x10, #0x2
0xfffffff02709ace8: b.hi     0xfffffff02709ace8 <__text+0x2ce8>  ; target=0xfffffff02709ace8
0xfffffff02709acec: b.eq     0xfffffff02709ad00 <__text+0x2d00>  ; target=0xfffffff02709ad00
0xfffffff02709acf0: cmp      x10, #0x1
0xfffffff02709acf4: b.eq     0xfffffff02709ad08 <__text+0x2d08>  ; target=0xfffffff02709ad08
0xfffffff02709acf8: add      x9, x8, #0x80
0xfffffff02709acfc: b        0xfffffff02709ad0c <__text+0x2d0c>  ; target=0xfffffff02709ad0c
0xfffffff02709ad00: add      x9, x8, #0x200
0xfffffff02709ad04: b        0xfffffff02709ad0c <__text+0x2d0c>  ; target=0xfffffff02709ad0c
0xfffffff02709ad08: add      x9, x8, #0x140
0xfffffff02709ad0c: stp      x19, x20, [x9]
0xfffffff02709ad10: stp      x21, x22, [x9, #0x10]
0xfffffff02709ad14: stp      x23, x24, [x9, #0x20]
0xfffffff02709ad18: stp      x25, x26, [x9, #0x30]
0xfffffff02709ad1c: stp      x27, x28, [x9, #0x40]
0xfffffff02709ad20: stp      x29, x30, [x9, #0x90]
0xfffffff02709ad24: stp      d8, d9, [x9, #0x50]
0xfffffff02709ad28: stp      d10, d11, [x9, #0x60]
0xfffffff02709ad2c: stp      d12, d13, [x9, #0x70]
0xfffffff02709ad30: stp      d14, d15, [x9, #0x80]
0xfffffff02709ad34: add      x10, x10, #0x1
0xfffffff02709ad38: str      x10, [x8, #0x38]
0xfffffff02709ad3c: mrs      x10, SP_EL0
0xfffffff02709ad40: str      x10, [x9, #0xa0]
0xfffffff02709ad44: str      x11, [x9, #0xb0]
0xfffffff02709ad48: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709ad4c: mov      x29, sp
0xfffffff02709ad50: mov      x0, #0x3        ; =3
0xfffffff02709ad54: mov      x1, x16
0xfffffff02709ad58: adr      x30, 0xfffffff02709ad60 <__text+0x2d60>
0xfffffff02709ad5c: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709ad60: mov      x0, #0xdead     ; =57005
0xfffffff02709ad64: wfe      
0xfffffff02709ad68: b        0xfffffff02709ad64 <__text+0x2d64>  ; target=0xfffffff02709ad64
0xfffffff02709ad6c: bti      j
0xfffffff02709ad70: mrs      x8, S3_6_C15_C11_1
0xfffffff02709ad74: add      x8, x8, #0xb00
0xfffffff02709ad78: ldr      x9, [x8, #0x20]
0xfffffff02709ad7c: mov      sp, x9
0xfffffff02709ad80: ldr      x9, [x8, #0x38]
0xfffffff02709ad84: cmp      x9, #0x2
0xfffffff02709ad88: b.ne     0xfffffff02709ad88 <__text+0x2d88>  ; target=0xfffffff02709ad88
0xfffffff02709ad8c: add      x9, x8, #0x40
0xfffffff02709ad90: ldp      x0, x1, [x9]
0xfffffff02709ad94: ldp      x2, x3, [x9, #0x10]
0xfffffff02709ad98: ldp      x4, x5, [x9, #0x20]
0xfffffff02709ad9c: ldp      x6, x7, [x9, #0x30]
0xfffffff02709ada0: ldr      x10, [x8, #0x38]
0xfffffff02709ada4: sub      x10, x10, #0x1
0xfffffff02709ada8: str      x10, [x8, #0x38]
0xfffffff02709adac: cmp      x10, #0x2
0xfffffff02709adb0: b.hi     0xfffffff02709adb0 <__text+0x2db0>  ; target=0xfffffff02709adb0
0xfffffff02709adb4: cmp      x10, #0x2
0xfffffff02709adb8: b.hi     0xfffffff02709adb8 <__text+0x2db8>  ; target=0xfffffff02709adb8
0xfffffff02709adbc: b.eq     0xfffffff02709add0 <__text+0x2dd0>  ; target=0xfffffff02709add0
0xfffffff02709adc0: cmp      x10, #0x1
0xfffffff02709adc4: b.eq     0xfffffff02709add8 <__text+0x2dd8>  ; target=0xfffffff02709add8
0xfffffff02709adc8: add      x9, x8, #0x80
0xfffffff02709adcc: b        0xfffffff02709addc <__text+0x2ddc>  ; target=0xfffffff02709addc
0xfffffff02709add0: add      x9, x8, #0x200
0xfffffff02709add4: b        0xfffffff02709addc <__text+0x2ddc>  ; target=0xfffffff02709addc
0xfffffff02709add8: add      x9, x8, #0x140
0xfffffff02709addc: ldp      x19, x20, [x9]
0xfffffff02709ade0: ldp      x21, x22, [x9, #0x10]
0xfffffff02709ade4: ldp      x23, x24, [x9, #0x20]
0xfffffff02709ade8: ldp      x25, x26, [x9, #0x30]
0xfffffff02709adec: ldp      x27, x28, [x9, #0x40]
0xfffffff02709adf0: ldp      x29, x30, [x9, #0x90]
0xfffffff02709adf4: ldp      d8, d9, [x9, #0x50]
0xfffffff02709adf8: ldp      d10, d11, [x9, #0x60]
0xfffffff02709adfc: ldp      d12, d13, [x9, #0x70]
0xfffffff02709ae00: ldp      d14, d15, [x9, #0x80]
0xfffffff02709ae04: ldr      x10, [x9, #0xa0]
0xfffffff02709ae08: msr      SP_EL0, x10
0xfffffff02709ae0c: msr      SPSel, #0x0
0xfffffff02709ae10: ldr      x10, [x9, #0xb0]
0xfffffff02709ae14: msr      DAIF, x10
0xfffffff02709ae18: retab      ; RET
0xfffffff02709ae1c: bti      c
0xfffffff02709ae20: mrs      x8, S3_6_C15_C11_1
0xfffffff02709ae24: add      x8, x8, #0xb00
0xfffffff02709ae28: msr      SPSel, #0x1
0xfffffff02709ae2c: ldr      x9, [x8, #0x20]
0xfffffff02709ae30: mov      sp, x9
0xfffffff02709ae34: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709ae38: mov      x29, sp
0xfffffff02709ae3c: mov      x1, x0
0xfffffff02709ae40: mov      x0, #0x0        ; =0
0xfffffff02709ae44: adr      x30, 0xfffffff02709ae4c <__text+0x2e4c>
0xfffffff02709ae48: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709ae4c: mov      x0, #0xdead     ; =57005
0xfffffff02709ae50: wfe      
0xfffffff02709ae54: b        0xfffffff02709ae50 <__text+0x2e50>  ; target=0xfffffff02709ae50
0xfffffff02709ae58: pacibsp  
0xfffffff02709ae5c: mrs      x11, DAIF
0xfffffff02709ae60: msr      DAIFSet, #0xf
0xfffffff02709ae64: msr      SPSel, #0x1
0xfffffff02709ae68: mrs      x8, S3_6_C15_C11_1
0xfffffff02709ae6c: add      x8, x8, #0xb00
0xfffffff02709ae70: ldr      x9, [x8, #0x20]
0xfffffff02709ae74: mov      sp, x9
0xfffffff02709ae78: ldr      x9, [x8, #0x38]
0xfffffff02709ae7c: cmp      x9, #0x1
0xfffffff02709ae80: b.ne     0xfffffff02709ae80 <__text+0x2e80>  ; target=0xfffffff02709ae80
0xfffffff02709ae84: add      x9, x8, #0x40
0xfffffff02709ae88: stp      x0, x1, [x9]
0xfffffff02709ae8c: stp      x2, x3, [x9, #0x10]
0xfffffff02709ae90: stp      x4, x5, [x9, #0x20]
0xfffffff02709ae94: stp      x6, x7, [x9, #0x30]
0xfffffff02709ae98: ldr      x10, [x8, #0x38]
0xfffffff02709ae9c: cmp      x10, #0x2
0xfffffff02709aea0: b.hi     0xfffffff02709aea0 <__text+0x2ea0>  ; target=0xfffffff02709aea0
0xfffffff02709aea4: cmp      x10, #0x2
0xfffffff02709aea8: b.hi     0xfffffff02709aea8 <__text+0x2ea8>  ; target=0xfffffff02709aea8
0xfffffff02709aeac: b.eq     0xfffffff02709aec0 <__text+0x2ec0>  ; target=0xfffffff02709aec0
0xfffffff02709aeb0: cmp      x10, #0x1
0xfffffff02709aeb4: b.eq     0xfffffff02709aec8 <__text+0x2ec8>  ; target=0xfffffff02709aec8
0xfffffff02709aeb8: add      x9, x8, #0x80
0xfffffff02709aebc: b        0xfffffff02709aecc <__text+0x2ecc>  ; target=0xfffffff02709aecc
0xfffffff02709aec0: add      x9, x8, #0x200
0xfffffff02709aec4: b        0xfffffff02709aecc <__text+0x2ecc>  ; target=0xfffffff02709aecc
0xfffffff02709aec8: add      x9, x8, #0x140
0xfffffff02709aecc: stp      x19, x20, [x9]
0xfffffff02709aed0: stp      x21, x22, [x9, #0x10]
0xfffffff02709aed4: stp      x23, x24, [x9, #0x20]
0xfffffff02709aed8: stp      x25, x26, [x9, #0x30]
0xfffffff02709aedc: stp      x27, x28, [x9, #0x40]
0xfffffff02709aee0: stp      x29, x30, [x9, #0x90]
0xfffffff02709aee4: stp      d8, d9, [x9, #0x50]
0xfffffff02709aee8: stp      d10, d11, [x9, #0x60]
0xfffffff02709aeec: stp      d12, d13, [x9, #0x70]
0xfffffff02709aef0: stp      d14, d15, [x9, #0x80]
0xfffffff02709aef4: add      x10, x10, #0x1
0xfffffff02709aef8: str      x10, [x8, #0x38]
0xfffffff02709aefc: mrs      x10, SP_EL0
0xfffffff02709af00: str      x10, [x9, #0xa0]
0xfffffff02709af04: str      x11, [x9, #0xb0]
0xfffffff02709af08: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709af0c: mov      x29, sp
0xfffffff02709af10: mov      x0, #0x4        ; =4
0xfffffff02709af14: mov      x1, x16
0xfffffff02709af18: adr      x30, 0xfffffff02709af20 <__text+0x2f20>
0xfffffff02709af1c: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709af20: mov      x0, #0xdead     ; =57005
0xfffffff02709af24: wfe      
0xfffffff02709af28: b        0xfffffff02709af24 <__text+0x2f24>  ; target=0xfffffff02709af24
0xfffffff02709af2c: bti      c
0xfffffff02709af30: mrs      x8, S3_6_C15_C11_1
0xfffffff02709af34: add      x8, x8, #0xb00
0xfffffff02709af38: msr      SPSel, #0x1
0xfffffff02709af3c: ldr      x9, [x8, #0x20]
0xfffffff02709af40: mov      sp, x9
0xfffffff02709af44: stp      x29, x30, [sp, #-0x10]!
0xfffffff02709af48: mov      x29, sp
0xfffffff02709af4c: mov      x1, x0
0xfffffff02709af50: mov      x0, #0x1        ; =1
0xfffffff02709af54: adr      x30, 0xfffffff02709af5c <__text+0x2f5c>
0xfffffff02709af58: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff02709af5c: mov      x0, #0xdead     ; =57005
0xfffffff02709af60: wfe      
0xfffffff02709af64: b        0xfffffff02709af60 <__text+0x2f60>  ; target=0xfffffff02709af60
