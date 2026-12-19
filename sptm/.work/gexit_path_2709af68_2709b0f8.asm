0xfffffff02709af68: bti      c
0xfffffff02709af6c: mov      x29, #0x0       ; =0
0xfffffff02709af70: mov      x30, #0x0       ; =0
0xfffffff02709af74: adrp     x4, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709af78: add      x4, x4, #0x4c0  ; -> 0xfffffff0270904c0
0xfffffff02709af7c: ldr      x4, [x4]
0xfffffff02709af80: msr      S3_6_C15_C10_6, x4
0xfffffff02709af84: movk     x4, #0x0, lsl #48
0xfffffff02709af88: movk     x4, #0x0, lsl #32
0xfffffff02709af8c: movk     x4, #0x0, lsl #16
0xfffffff02709af90: movk     x4, #0x13c1
0xfffffff02709af94: mrs      x5, CurrentEL
0xfffffff02709af98: orr      x4, x4, x5
0xfffffff02709af9c: msr      S3_6_C15_C10_3, x4
0xfffffff02709afa0: isb      
0xfffffff02709afa4: mov      x4, #0x0        ; =0
0xfffffff02709afa8: msr      S3_6_C15_C10_4, x4
0xfffffff02709afac: <unknown> 
0xfffffff02709afb0: bti      j
0xfffffff02709afb4: mrs      x8, S3_6_C15_C11_1
0xfffffff02709afb8: add      x8, x8, #0xb00
0xfffffff02709afbc: ldr      x9, [x8, #0x20]
0xfffffff02709afc0: mov      sp, x9
0xfffffff02709afc4: add      x9, x8, #0x40
0xfffffff02709afc8: ldp      x0, x1, [x9]
0xfffffff02709afcc: ldp      x2, x3, [x9, #0x10]
0xfffffff02709afd0: ldp      x4, x5, [x9, #0x20]
0xfffffff02709afd4: ldp      x6, x7, [x9, #0x30]
0xfffffff02709afd8: add      x10, x8, #0x628
0xfffffff02709afdc: ldr      x9, [x10]
0xfffffff02709afe0: msr      S3_6_C15_C1_5, x9
0xfffffff02709afe4: ldr      x9, [x10, #0x8]
0xfffffff02709afe8: msr      MDSCR_EL1, x9
0xfffffff02709afec: ldr      x9, [x10, #0x10]
0xfffffff02709aff0: msr      S3_1_C15_C1_5, x9
0xfffffff02709aff4: ldr      x9, [x10, #0x18]
0xfffffff02709aff8: msr      S3_4_C15_C0_4, x9
0xfffffff02709affc: ldr      x9, [x10, #0x20]
0xfffffff02709b000: msr      SCTLR_EL1, x9
0xfffffff02709b004: ldr      x9, [x10, #0x28]
0xfffffff02709b008: msr      TCR_EL1, x9
0xfffffff02709b00c: ldr      x9, [x10, #0x30]
0xfffffff02709b010: msr      S3_6_C15_C0_5, x9
0xfffffff02709b014: ldr      x9, [x10, #0x38]
0xfffffff02709b018: msr      S3_4_C15_C15_4, x9
0xfffffff02709b01c: strb     wzr, [x8, #0x7c8]
0xfffffff02709b020: isb      
0xfffffff02709b024: ldr      x8, [x8, #0x18]
0xfffffff02709b028: msr      SPSel, #0x0
0xfffffff02709b02c: mov      sp, x8
0xfffffff02709b030: mov      x29, #0x0       ; =0
0xfffffff02709b034: adrp     x30, 0xfffffff02709c000 <__text+0x4000>  ; page 0xfffffff02709c000
0xfffffff02709b038: add      x30, x30, #0x114  ; -> 0xfffffff02709c114
0xfffffff02709b03c: add      x30, x30, #0x4  ; -> 0xfffffff02709c118
0xfffffff02709b040: b        0xfffffff0270b4f34 <__start+0x14bac>  ; target=0xfffffff0270b4f34
0xfffffff02709b044: mov      x0, #0xdead     ; =57005
0xfffffff02709b048: wfe      
0xfffffff02709b04c: b        0xfffffff02709b048 <__text+0x3048>  ; target=0xfffffff02709b048
0xfffffff02709b050: bti      j
0xfffffff02709b054: mrs      x8, S3_6_C15_C11_1
0xfffffff02709b058: add      x8, x8, #0xb00
0xfffffff02709b05c: ldr      x9, [x8, #0x20]
0xfffffff02709b060: mov      sp, x9
0xfffffff02709b064: add      x9, x8, #0x40
0xfffffff02709b068: ldp      x0, x1, [x9]
0xfffffff02709b06c: ldp      x2, x3, [x9, #0x10]
0xfffffff02709b070: ldp      x4, x5, [x9, #0x20]
0xfffffff02709b074: ldp      x6, x7, [x9, #0x30]
0xfffffff02709b078: ldr      x8, [x8, #0x18]
0xfffffff02709b07c: msr      SPSel, #0x0
0xfffffff02709b080: mov      sp, x8
0xfffffff02709b084: mov      x29, #0x0       ; =0
0xfffffff02709b088: adrp     x30, 0xfffffff02709c000 <__text+0x4000>  ; page 0xfffffff02709c000
0xfffffff02709b08c: add      x30, x30, #0x120  ; -> 0xfffffff02709c120
0xfffffff02709b090: add      x30, x30, #0x4  ; -> 0xfffffff02709c124
0xfffffff02709b094: b        0xfffffff0270b57ec <__start+0x15464>  ; target=0xfffffff0270b57ec
0xfffffff02709b098: mov      x0, #0xdead     ; =57005
0xfffffff02709b09c: wfe      
0xfffffff02709b0a0: b        0xfffffff02709b09c <__text+0x309c>  ; target=0xfffffff02709b09c
0xfffffff02709b0a4: bti      c
0xfffffff02709b0a8: mrs      x19, S3_6_C15_C11_1
0xfffffff02709b0ac: add      x19, x19, #0xb00
0xfffffff02709b0b0: mov      x20, x0
0xfffffff02709b0b4: adrp     x8, 0xfffffff027090000  ; page 0xfffffff027090000
0xfffffff02709b0b8: add      x8, x8, #0x4b0  ; -> 0xfffffff0270904b0
0xfffffff02709b0bc: ldr      x8, [x8]
0xfffffff02709b0c0: msr      S3_6_C15_C10_6, x8
0xfffffff02709b0c4: movk     x8, #0x0, lsl #48
0xfffffff02709b0c8: movk     x8, #0x0, lsl #32
0xfffffff02709b0cc: movk     x8, #0x0, lsl #16
0xfffffff02709b0d0: movk     x8, #0x13c5
0xfffffff02709b0d4: msr      S3_6_C15_C10_3, x8
0xfffffff02709b0d8: mov      x0, x19
0xfffffff02709b0dc: bl       0xfffffff0270e3d64 <__start+0x439dc>  ; target=0xfffffff0270e3d64
0xfffffff02709b0e0: mov      x0, x20
0xfffffff02709b0e4: ldr      x8, [x19, #0x20]
0xfffffff02709b0e8: mov      sp, x8
0xfffffff02709b0ec: mov      x29, #0x0       ; =0
0xfffffff02709b0f0: mov      x30, #0x0       ; =0
0xfffffff02709b0f4: eret     
