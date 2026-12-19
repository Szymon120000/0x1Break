00000000fffffff00859187c <__ZN7AVE_DRC10calcRefNumEbjjb>:
fffffff00859187c: hint	#34
fffffff008591880: pacibsp
fffffff008591884: sub	sp, sp, #160                    ; =160
fffffff008591888: stp	x26, x25, [sp, #80]
fffffff00859188c: stp	x24, x23, [sp, #96]
fffffff008591890: stp	x22, x21, [sp, #112]
fffffff008591894: stp	x20, x19, [sp, #128]
fffffff008591898: stp	x29, x30, [sp, #144]
fffffff00859189c: add	x29, sp, #144                   ; =144
fffffff0085918a0: mov	x22, x3
fffffff0085918a4: mov	x21, x2
fffffff0085918a8: mov	x20, x1
fffffff0085918ac: mov	x19, x0
fffffff0085918b0: mov	w0, #235
fffffff0085918b4: mov	w1, #8
fffffff0085918b8: bl	#1068996	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085918bc: cbz	w0, #88	 ; -> 0xfffffff008591914 __ZN7AVE_DRC10calcRefNumEbjjb+0x98
fffffff0085918c0: mov	w0, #235
fffffff0085918c4: bl	#1069056	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085918c8: mov	x24, x0
fffffff0085918cc: bl	#1553280	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085918d0: mov	x23, x0
fffffff0085918d4: mov	w0, #8
fffffff0085918d8: bl	#1069092	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085918dc: cbz	w24, #92	 ; -> 0xfffffff008591938 __ZN7AVE_DRC10calcRefNumEbjjb+0xbc
fffffff0085918e0: stp	x21, x22, [sp, #56]
fffffff0085918e4: stp	x19, x20, [sp, #40]
fffffff0085918e8: adrp	x8, #-19603456
fffffff0085918ec: add	x9, x8, #964                    ; =964
fffffff0085918f0: adrp	x8, #-19603456
fffffff0085918f4: add	x8, x8, #1019                   ; =1019
fffffff0085918f8: stp	x8, x9, [sp, #24]
fffffff0085918fc: str	x0, [sp, #16]
fffffff008591900: mov	w8, #235
fffffff008591904: adrp	x0, #-19603456
fffffff008591908: add	x0, x0, #922                    ; =922
fffffff00859190c: stp	x23, x8, [sp]
fffffff008591910: bl	#1746904	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008591914: cbz	w19, #128	 ; -> 0xfffffff008591994 __ZN7AVE_DRC10calcRefNumEbjjb+0x118
fffffff008591918: cbz	w20, #124	 ; -> 0xfffffff008591994 __ZN7AVE_DRC10calcRefNumEbjjb+0x118
fffffff00859191c: cmp	w20, #10                        ; =10
fffffff008591920: mov	w9, #10
fffffff008591924: csel	w8, w20, w9, lo
fffffff008591928: sub	w8, w8, #2                      ; =2
fffffff00859192c: cmp	w20, #2                         ; =2
fffffff008591930: csel	w8, wzr, w8, lo
fffffff008591934: b	#112	 ; -> 0xfffffff0085919a4 __ZN7AVE_DRC10calcRefNumEbjjb+0x128
fffffff008591938: mov	x8, x22
fffffff00859193c: str	x8, [sp, #64]
fffffff008591940: mov	x8, x21
fffffff008591944: mov	x9, x20
fffffff008591948: stp	x9, x8, [sp, #48]
fffffff00859194c: mov	x8, x19
fffffff008591950: adrp	x9, #-19603456
fffffff008591954: add	x9, x9, #964                    ; =964
fffffff008591958: stp	x9, x8, [sp, #32]
fffffff00859195c: adrp	x8, #-19603456
fffffff008591960: add	x8, x8, #1019                   ; =1019
fffffff008591964: stp	x0, x8, [sp, #16]
fffffff008591968: mov	w8, #235
fffffff00859196c: stp	x23, x8, [sp]
fffffff008591970: adrp	x0, #-19947520
fffffff008591974: add	x0, x0, #2064                   ; =2064
fffffff008591978: adrp	x1, #-7733248
fffffff00859197c: ldr	x1, [x1, #1024]
fffffff008591980: adrp	x3, #-19308544
fffffff008591984: add	x3, x3, #2916                   ; =2916
fffffff008591988: mov	w2, #0
fffffff00859198c: bl	#1746556	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008591990: cbnz	w19, #-120	 ; -> 0xfffffff008591918 __ZN7AVE_DRC10calcRefNumEbjjb+0x9c
fffffff008591994: cmp	w21, #9                         ; =9
fffffff008591998: mov	w9, #9
fffffff00859199c: csel	w8, w21, w9, lo
fffffff0085919a0: sub	w8, w8, #1                      ; =1
fffffff0085919a4: cmp	w8, #1                          ; =1
fffffff0085919a8: cset	w9, gt
fffffff0085919ac: tst	w22, w9
fffffff0085919b0: mov	w9, #1
fffffff0085919b4: csinc	w23, w9, w8, eq
fffffff0085919b8: mov	w0, #235
fffffff0085919bc: mov	w1, #8
fffffff0085919c0: bl	#1068732	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085919c4: cbz	w0, #164	 ; -> 0xfffffff008591a68 __ZN7AVE_DRC10calcRefNumEbjjb+0x1ec
fffffff0085919c8: mov	w0, #235
fffffff0085919cc: bl	#1068792	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085919d0: mov	x25, x0
fffffff0085919d4: bl	#1553016	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085919d8: mov	x24, x0
fffffff0085919dc: mov	w0, #8
fffffff0085919e0: bl	#1068828	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085919e4: cbz	w25, #60	 ; -> 0xfffffff008591a20 __ZN7AVE_DRC10calcRefNumEbjjb+0x1a4
fffffff0085919e8: stp	x22, x23, [sp, #64]
fffffff0085919ec: stp	x20, x21, [sp, #48]
fffffff0085919f0: adrp	x8, #-19603456
fffffff0085919f4: add	x8, x8, #964                    ; =964
fffffff0085919f8: stp	x8, x19, [sp, #32]
fffffff0085919fc: adrp	x8, #-19603456
fffffff008591a00: add	x8, x8, #1019                   ; =1019
fffffff008591a04: stp	x0, x8, [sp, #16]
fffffff008591a08: mov	w8, #235
fffffff008591a0c: adrp	x0, #-19603456
fffffff008591a10: add	x0, x0, #975                    ; =975
fffffff008591a14: stp	x24, x8, [sp]
fffffff008591a18: bl	#1746640	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008591a1c: b	#76	 ; -> 0xfffffff008591a68 __ZN7AVE_DRC10calcRefNumEbjjb+0x1ec
fffffff008591a20: stp	x22, x23, [sp, #64]
fffffff008591a24: stp	x20, x21, [sp, #48]
fffffff008591a28: adrp	x8, #-19603456
fffffff008591a2c: add	x8, x8, #964                    ; =964
fffffff008591a30: stp	x8, x19, [sp, #32]
fffffff008591a34: adrp	x8, #-19603456
fffffff008591a38: add	x8, x8, #1019                   ; =1019
fffffff008591a3c: stp	x0, x8, [sp, #16]
fffffff008591a40: mov	w8, #235
fffffff008591a44: stp	x24, x8, [sp]
fffffff008591a48: adrp	x0, #-19947520
fffffff008591a4c: add	x0, x0, #2064                   ; =2064
fffffff008591a50: adrp	x1, #-7733248
fffffff008591a54: ldr	x1, [x1, #1024]
fffffff008591a58: adrp	x3, #-19308544
fffffff008591a5c: add	x3, x3, #2957                   ; =2957
fffffff008591a60: mov	w2, #0
fffffff008591a64: bl	#1746340	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008591a68: mov	x0, x23
fffffff008591a6c: ldp	x29, x30, [sp, #144]
fffffff008591a70: ldp	x20, x19, [sp, #128]
fffffff008591a74: ldp	x22, x21, [sp, #112]
fffffff008591a78: ldp	x24, x23, [sp, #96]
fffffff008591a7c: ldp	x26, x25, [sp, #80]
fffffff008591a80: add	sp, sp, #160                    ; =160
fffffff008591a84: retab
fffffff008591a88: hint	#34
fffffff008591a8c: ldrb	w8, [x0, #136]
fffffff008591a90: tbnz	w8, #1, #12	 ; -> 0xfffffff008591a9c __ZN7AVE_DRC10calcRefNumEbjjb+0x220
fffffff008591a94: mov	w0, #1
fffffff008591a98: ret
fffffff008591a9c: ldrb	w8, [x0, #44]
fffffff008591aa0: mov	w9, #1
fffffff008591aa4: cmp	w8, #2                          ; =2
fffffff008591aa8: csinc	w0, w9, w8, lo
fffffff008591aac: ret
fffffff008591ab0: hint	#34
fffffff008591ab4: str	x1, [x0, #8]
fffffff008591ab8: ret
fffffff008591abc: hint	#34
fffffff008591ac0: ldr	w8, [x1, #2880]
fffffff008591ac4: strb	w8, [x0, #45]
fffffff008591ac8: add	x8, x1, #704                    ; =704
fffffff008591acc: ldr	w9, [x1, #2884]
fffffff008591ad0: add	x10, x8, x9, lsl #7
fffffff008591ad4: eor	x16, x8, x10
fffffff008591ad8: tst	x16, #0xffc0000000000000
fffffff008591adc: b.eq	#8	 ; -> 0xfffffff008591ae4 __ZN7AVE_DRC10calcRefNumEbjjb+0x268
fffffff008591ae0: movk	x10, #51362, lsl #48
fffffff008591ae4: str	x10, [x0, #48]
fffffff008591ae8: ret
fffffff008591aec: hint	#34
fffffff008591af0: pacibsp
fffffff008591af4: stp	x29, x30, [sp, #-16]!
fffffff008591af8: mov	x29, sp
fffffff008591afc: bl	#660952	 ; -> 0xfffffff0086330d4 __ZN10AVE_LACost10CalcLACostEPKhS1_S1_PKiiPiPfS4_S4_S4_+0x744
fffffff008591b00: adrp	x16, #-7806976
fffffff008591b04: add	x16, x16, #320                  ; =320
fffffff008591b08: add	x16, x16, #16                   ; =16
fffffff008591b0c: mov	x17, x0
fffffff008591b10: movk	x17, #33523, lsl #48
fffffff008591b14: pacda	x16, x17
fffffff008591b18: str	x16, [x0]
fffffff008591b1c: add	x8, x0, #25, lsl #12            ; =102400
fffffff008591b20: add	x8, x8, #1400                   ; =1400
fffffff008591b24: movi	v0.2d, #0000000000000000
fffffff008591b28: str	q0, [x8]
fffffff008591b2c: ldp	x29, x30, [sp], #16
fffffff008591b30: retab
fffffff008591b34: hint	#34
fffffff008591b38: pacibsp
fffffff008591b3c: stp	x29, x30, [sp, #-16]!
fffffff008591b40: mov	x29, sp
fffffff008591b44: bl	#660880	 ; -> 0xfffffff0086330d4 __ZN10AVE_LACost10CalcLACostEPKhS1_S1_PKiiPiPfS4_S4_S4_+0x744
fffffff008591b48: adrp	x16, #-7806976
fffffff008591b4c: add	x16, x16, #320                  ; =320
fffffff008591b50: add	x16, x16, #16                   ; =16
fffffff008591b54: mov	x17, x0
fffffff008591b58: movk	x17, #33523, lsl #48
fffffff008591b5c: pacda	x16, x17
fffffff008591b60: str	x16, [x0]
fffffff008591b64: add	x8, x0, #25, lsl #12            ; =102400
fffffff008591b68: add	x8, x8, #1400                   ; =1400
fffffff008591b6c: movi	v0.2d, #0000000000000000
fffffff008591b70: str	q0, [x8]
fffffff008591b74: ldp	x29, x30, [sp], #16
fffffff008591b78: retab
fffffff008591b7c: hint	#34
fffffff008591b80: pacibsp
fffffff008591b84: stp	x20, x19, [sp, #-32]!
fffffff008591b88: stp	x29, x30, [sp, #16]
fffffff008591b8c: add	x29, sp, #16                    ; =16
fffffff008591b90: mov	x19, x0
fffffff008591b94: adrp	x16, #-7806976
fffffff008591b98: add	x16, x16, #320                  ; =320
fffffff008591b9c: add	x16, x16, #16                   ; =16
fffffff008591ba0: mov	x17, x0
fffffff008591ba4: movk	x17, #33523, lsl #48
fffffff008591ba8: pacda	x16, x17
fffffff008591bac: str	x16, [x0]
fffffff008591bb0: bl	#36	 ; -> 0xfffffff008591bd4 __ZN12AVE_MD_LAGOP4InitEPK10_S_AVE_CfgPvP14_S_AVE_History
fffffff008591bb4: mov	x0, x19
fffffff008591bb8: ldp	x29, x30, [sp, #16]
fffffff008591bbc: ldp	x20, x19, [sp], #32
fffffff008591bc0: autibsp
fffffff008591bc4: eor	x16, x30, x30, lsl #1
fffffff008591bc8: tbz	x16, #62, #8	 ; -> 0xfffffff008591bd0 __ZN7AVE_DRC10calcRefNumEbjjb+0x354
fffffff008591bcc: brk	#0xc471
fffffff008591bd0: b	#660976	 ; -> 0xfffffff0086331c0 __ZN10AVE_LACost10CalcLACostEPKhS1_S1_PKiiPiPfS4_S4_S4_+0x830

