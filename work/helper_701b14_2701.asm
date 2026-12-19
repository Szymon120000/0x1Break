0xfffffff008701b14: hint	#34
0xfffffff008701b18: ldr	w8, [x1]
0xfffffff008701b1c: cmp	w8, #6                          ; =6
0xfffffff008701b20: b.ls	#12 ; -> 0xfffffff008701b2c __ZN9AVE_SVERC5PrintEjiPKci+0x5a0
0xfffffff008701b24: mov	w0, #-1018
0xfffffff008701b28: ret
0xfffffff008701b2c: pacibsp
0xfffffff008701b30: stp	x22, x21, [sp, #-48]!
0xfffffff008701b34: stp	x20, x19, [sp, #16]
0xfffffff008701b38: stp	x29, x30, [sp, #32]
0xfffffff008701b3c: add	x29, sp, #32                    ; =32
0xfffffff008701b40: mov	x19, x1
0xfffffff008701b44: ldr	w9, [x1, #4]
0xfffffff008701b48: cmp	w9, #2                          ; =2
0xfffffff008701b4c: b.ls	#12 ; -> 0xfffffff008701b58 __ZN9AVE_SVERC5PrintEjiPKci+0x5cc
0xfffffff008701b50: mov	w0, #-1018
0xfffffff008701b54: b	#76 ; -> 0xfffffff008701ba0 __ZN9AVE_SVERC5PrintEjiPKci+0x614
0xfffffff008701b58: cbz	w8, #68 ; -> 0xfffffff008701b9c __ZN9AVE_SVERC5PrintEjiPKci+0x610
0xfffffff008701b5c: mov	x20, x0
0xfffffff008701b60: mov	x21, #0
0xfffffff008701b64: add	x22, x19, #8                    ; =8
0xfffffff008701b68: add	x8, x21, x21, lsl #1
0xfffffff008701b6c: add	x1, x22, x8, lsl #4
0xfffffff008701b70: eor	x16, x22, x1
0xfffffff008701b74: tst	x16, #0xffc0000000000000
0xfffffff008701b78: b.eq	#8 ; -> 0xfffffff008701b80 __ZN9AVE_SVERC5PrintEjiPKci+0x5f4
0xfffffff008701b7c: movk	x1, #51362, lsl #48
0xfffffff008701b80: mov	x0, x20
0xfffffff008701b84: bl	#-264 ; -> 0xfffffff008701a7c __ZN9AVE_SVERC5PrintEjiPKci+0x4f0
0xfffffff008701b88: cbnz	w0, #24 ; -> 0xfffffff008701ba0 __ZN9AVE_SVERC5PrintEjiPKci+0x614
0xfffffff008701b8c: add	x21, x21, #1                    ; =1
0xfffffff008701b90: ldrsw	x8, [x19]
0xfffffff008701b94: cmp	x21, x8
0xfffffff008701b98: b.lt	#-48 ; -> 0xfffffff008701b68 __ZN9AVE_SVERC5PrintEjiPKci+0x5dc
0xfffffff008701b9c: mov	w0, #0
0xfffffff008701ba0: ldp	x29, x30, [sp, #32]
0xfffffff008701ba4: ldp	x20, x19, [sp, #16]
0xfffffff008701ba8: ldp	x22, x21, [sp], #48
0xfffffff008701bac: autibsp
0xfffffff008701bb0: ret
0xfffffff008701bb4: hint	#34
0xfffffff008701bb8: pacibsp
0xfffffff008701bbc: sub	sp, sp, #336                    ; =336
0xfffffff008701bc0: stp	x28, x27, [sp, #256]
0xfffffff008701bc4: stp	x24, x23, [sp, #272]
0xfffffff008701bc8: stp	x22, x21, [sp, #288]
0xfffffff008701bcc: stp	x20, x19, [sp, #304]
0xfffffff008701bd0: stp	x29, x30, [sp, #320]
0xfffffff008701bd4: add	x29, sp, #320                   ; =320
0xfffffff008701bd8: mov	x22, x4
0xfffffff008701bdc: mov	x23, x3
0xfffffff008701be0: mov	x21, x2
0xfffffff008701be4: mov	x20, x1
0xfffffff008701be8: mov	x19, x0
0xfffffff008701bec: adrp	x8, #-9240576
0xfffffff008701bf0: ldr	x8, [x8, #1016]
0xfffffff008701bf4: ldr	x8, [x8]
0xfffffff008701bf8: stur	x8, [x29, #-72]
0xfffffff008701bfc: movi	v0.2d, #0000000000000000
0xfffffff008701c00: stp	q0, q0, [x29, #-112]
0xfffffff008701c04: stp	q0, q0, [sp, #176]
0xfffffff008701c08: stp	q0, q0, [sp, #144]
0xfffffff008701c0c: stp	q0, q0, [sp, #112]
0xfffffff008701c10: stp	q0, q0, [sp, #80]
0xfffffff008701c14: mov	x0, x1
0xfffffff008701c18: mov	x1, x2
0xfffffff008701c1c: bl	#-439200 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008701c20: cbz	w0, #328 ; -> 0xfffffff008701d68 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x1b4
0xfffffff008701c24: sub	x2, x29, #112                   ; =112
0xfffffff008701c28: mov	x0, x23
0xfffffff008701c2c: mov	x1, x22
0xfffffff008701c30: mov	w3, #32
0xfffffff008701c34: bl	#-1607872 ; -> 0xfffffff008579374 _AVE_ComposePosStr
0xfffffff008701c38: add	x0, x19, #12                    ; =12
0xfffffff008701c3c: add	x1, sp, #80                     ; =80
0xfffffff008701c40: mov	w2, #128
0xfffffff008701c44: bl	#104212 ; -> 0xfffffff00871b358 __Z20AVE_ComposeStr_EUMapP12_S_AVE_EUMapPci
0xfffffff008701c48: mov	x0, x20
0xfffffff008701c4c: mov	x1, x21
0xfffffff008701c50: bl	#-439252 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008701c54: cbz	w0, #276 ; -> 0xfffffff008701d68 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x1b4
0xfffffff008701c58: mov	x0, x20
0xfffffff008701c5c: bl	#-439192 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008701c60: tbnz	w21, #31, #84 ; -> 0xfffffff008701cb4 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x100
0xfffffff008701c64: and	w23, w21, #0x20
0xfffffff008701c68: eor	w24, w0, #0x1
0xfffffff008701c6c: bl	#45024 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008701c70: mov	x22, x0
0xfffffff008701c74: mov	x0, x21
0xfffffff008701c78: bl	#-439164 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008701c7c: ldp	w8, w9, [x19]
0xfffffff008701c80: orr	w11, w24, w23, lsr #5
0xfffffff008701c84: ldr	w10, [x19, #8]
0xfffffff008701c88: tbnz	w11, #0, #100 ; -> 0xfffffff008701cec __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x138
0xfffffff008701c8c: add	x11, sp, #80                    ; =80
0xfffffff008701c90: stp	x10, x11, [sp, #56]
0xfffffff008701c94: stp	x8, x9, [sp, #40]
0xfffffff008701c98: sub	x8, x29, #112                   ; =112
0xfffffff008701c9c: stp	x8, x19, [sp, #24]
0xfffffff008701ca0: stp	x20, x0, [sp, #8]
0xfffffff008701ca4: adrp	x0, #-20885504
0xfffffff008701ca8: add	x0, x0, #498                    ; =498
0xfffffff008701cac: str	x22, [sp]
0xfffffff008701cb0: b	#52 ; -> 0xfffffff008701ce4 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x130
0xfffffff008701cb4: cbz	w0, #120 ; -> 0xfffffff008701d2c __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x178
0xfffffff008701cb8: neg	w8, w21
0xfffffff008701cbc: tbnz	w8, #5, #112 ; -> 0xfffffff008701d2c __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x178
0xfffffff008701cc0: ldp	w8, w9, [x19]
0xfffffff008701cc4: ldr	w10, [x19, #8]
0xfffffff008701cc8: add	x11, sp, #80                    ; =80
0xfffffff008701ccc: stp	x10, x11, [sp, #32]
0xfffffff008701cd0: stp	x8, x9, [sp, #16]
0xfffffff008701cd4: sub	x8, x29, #112                   ; =112
0xfffffff008701cd8: stp	x8, x19, [sp]
0xfffffff008701cdc: adrp	x0, #-20885504
0xfffffff008701ce0: add	x0, x0, #459                    ; =459
0xfffffff008701ce4: bl	#238596 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008701ce8: b	#128 ; -> 0xfffffff008701d68 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x1b4
0xfffffff008701cec: add	x11, sp, #80                    ; =80
0xfffffff008701cf0: stp	x10, x11, [sp, #56]
0xfffffff008701cf4: stp	x8, x9, [sp, #40]
0xfffffff008701cf8: sub	x8, x29, #112                   ; =112
0xfffffff008701cfc: stp	x8, x19, [sp, #24]
0xfffffff008701d00: stp	x20, x0, [sp, #8]
0xfffffff008701d04: str	x22, [sp]
0xfffffff008701d08: adrp	x0, #-21454848
0xfffffff008701d0c: add	x0, x0, #2064                   ; =2064
0xfffffff008701d10: adrp	x1, #-9240576
0xfffffff008701d14: ldr	x1, [x1, #1024]
0xfffffff008701d18: adrp	x3, #-20512768
0xfffffff008701d1c: add	x3, x3, #3493                   ; =3493
0xfffffff008701d20: mov	w2, #0
0xfffffff008701d24: bl	#238308 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008701d28: b	#64 ; -> 0xfffffff008701d68 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x1b4
0xfffffff008701d2c: ldp	w8, w9, [x19]
0xfffffff008701d30: ldr	w10, [x19, #8]
0xfffffff008701d34: add	x11, sp, #80                    ; =80
0xfffffff008701d38: stp	x10, x11, [sp, #32]
0xfffffff008701d3c: stp	x8, x9, [sp, #16]
0xfffffff008701d40: sub	x8, x29, #112                   ; =112
0xfffffff008701d44: stp	x8, x19, [sp]
0xfffffff008701d48: adrp	x0, #-21454848
0xfffffff008701d4c: add	x0, x0, #2064                   ; =2064
0xfffffff008701d50: adrp	x1, #-9240576
0xfffffff008701d54: ldr	x1, [x1, #1024]
0xfffffff008701d58: adrp	x3, #-20512768
0xfffffff008701d5c: add	x3, x3, #3455                   ; =3455
0xfffffff008701d60: mov	w2, #0
0xfffffff008701d64: bl	#238244 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008701d68: ldur	x8, [x29, #-72]
0xfffffff008701d6c: adrp	x9, #-9240576
0xfffffff008701d70: ldr	x9, [x9, #1016]
0xfffffff008701d74: ldr	x9, [x9]
0xfffffff008701d78: cmp	x9, x8
0xfffffff008701d7c: b.ne	#36 ; -> 0xfffffff008701da0 __Z20AVE_DLB_PrintUnitCfgP18_S_AVE_DLB_UnitCfgjiPKci+0x1ec
0xfffffff008701d80: mov	w0, #0
0xfffffff008701d84: ldp	x29, x30, [sp, #320]
0xfffffff008701d88: ldp	x20, x19, [sp, #304]
0xfffffff008701d8c: ldp	x22, x21, [sp, #288]
0xfffffff008701d90: ldp	x24, x23, [sp, #272]
0xfffffff008701d94: ldp	x28, x27, [sp, #256]
0xfffffff008701d98: add	sp, sp, #336                    ; =336
0xfffffff008701d9c: retab
0xfffffff008701da0: bl	#238152 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
0xfffffff008701da4: hint	#34
0xfffffff008701da8: pacibsp
0xfffffff008701dac: sub	sp, sp, #192                    ; =192
0xfffffff008701db0: stp	x26, x25, [sp, #112]
0xfffffff008701db4: stp	x24, x23, [sp, #128]
0xfffffff008701db8: stp	x22, x21, [sp, #144]
0xfffffff008701dbc: stp	x20, x19, [sp, #160]
0xfffffff008701dc0: stp	x29, x30, [sp, #176]
0xfffffff008701dc4: add	x29, sp, #176                   ; =176
0xfffffff008701dc8: mov	x19, x4
0xfffffff008701dcc: mov	x20, x3
0xfffffff008701dd0: mov	x21, x2
0xfffffff008701dd4: mov	x22, x1
0xfffffff008701dd8: mov	x23, x0
0xfffffff008701ddc: adrp	x8, #-9240576
0xfffffff008701de0: ldr	x8, [x8, #1016]
0xfffffff008701de4: ldr	x8, [x8]
0xfffffff008701de8: stur	x8, [x29, #-72]
0xfffffff008701dec: movi	v0.2d, #0000000000000000
0xfffffff008701df0: stp	q0, q0, [sp, #64]
0xfffffff008701df4: mov	x0, x1
0xfffffff008701df8: mov	x1, x2
0xfffffff008701dfc: bl	#-439680 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
