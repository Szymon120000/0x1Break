00000000fffffff0086a69dc <__ZN8HEVC_VPS13vps_extensionEv>:
fffffff0086a69dc: hint	#34
fffffff0086a69e0: pacibsp
fffffff0086a69e4: stp	x28, x27, [sp, #-96]!
fffffff0086a69e8: stp	x26, x25, [sp, #16]
fffffff0086a69ec: stp	x24, x23, [sp, #32]
fffffff0086a69f0: stp	x22, x21, [sp, #48]
fffffff0086a69f4: stp	x20, x19, [sp, #64]
fffffff0086a69f8: stp	x29, x30, [sp, #80]
fffffff0086a69fc: add	x29, sp, #80                    ; =80
fffffff0086a6a00: sub	sp, sp, #880                    ; =880
fffffff0086a6a04: mov	x19, x0
fffffff0086a6a08: adrp	x8, #-8867840
fffffff0086a6a0c: ldr	x8, [x8, #1016]
fffffff0086a6a10: ldr	x8, [x8]
fffffff0086a6a14: stur	x8, [x29, #-96]
fffffff0086a6a18: movi	v0.2d, #0000000000000000
fffffff0086a6a1c: stp	q0, q0, [x29, #-128]
fffffff0086a6a20: stp	q0, q0, [x29, #-160]
fffffff0086a6a24: ldr	x8, [x0]
fffffff0086a6a28: mov	w9, #10821
fffffff0086a6a2c: add	x9, x8, x9
fffffff0086a6a30: mov	w10, #6720
fffffff0086a6a34: add	x10, x8, x10
fffffff0086a6a38: ldrb	w21, [x8, #3960]
fffffff0086a6a3c: ldrb	w22, [x10]
fffffff0086a6a40: ldrb	w23, [x9]
fffffff0086a6a44: stp	q0, q0, [x29, #-192]
fffffff0086a6a48: stp	q0, q0, [x29, #-224]
fffffff0086a6a4c: stp	q0, q0, [sp, #704]
fffffff0086a6a50: stp	q0, q0, [sp, #672]
fffffff0086a6a54: stp	q0, q0, [sp, #640]
fffffff0086a6a58: stp	q0, q0, [sp, #608]
fffffff0086a6a5c: stp	q0, q0, [sp, #576]
fffffff0086a6a60: stp	q0, q0, [sp, #544]
fffffff0086a6a64: stp	q0, q0, [sp, #512]
fffffff0086a6a68: stp	q0, q0, [sp, #480]
fffffff0086a6a6c: stp	q0, q0, [sp, #448]
fffffff0086a6a70: stp	q0, q0, [sp, #416]
fffffff0086a6a74: stp	q0, q0, [sp, #384]
fffffff0086a6a78: stp	q0, q0, [sp, #352]
fffffff0086a6a7c: stp	q0, q0, [sp, #320]
fffffff0086a6a80: stp	q0, q0, [sp, #288]
fffffff0086a6a84: stp	q0, q0, [sp, #256]
fffffff0086a6a88: stp	q0, q0, [sp, #224]
fffffff0086a6a8c: stp	q0, q0, [sp, #192]
fffffff0086a6a90: stp	q0, q0, [sp, #160]
fffffff0086a6a94: stp	q0, q0, [sp, #128]
fffffff0086a6a98: ldr	w9, [x8, #4]
fffffff0086a6a9c: add	w25, w9, #1                     ; =1
fffffff0086a6aa0: cmp	w25, #2                         ; =2
fffffff0086a6aa4: mov	w10, #2
fffffff0086a6aa8: csinc	w24, w10, w9, hs
fffffff0086a6aac: stp	q0, q0, [sp, #96]
fffffff0086a6ab0: cbz	w9, #40	 ; -> 0xfffffff0086a6ad8 __ZN8HEVC_VPS13vps_extensionEv+0xfc
fffffff0086a6ab4: ldrb	w9, [x8, #1]
fffffff0086a6ab8: tbz	w9, #0, #32	 ; -> 0xfffffff0086a6ad8 __ZN8HEVC_VPS13vps_extensionEv+0xfc
fffffff0086a6abc: ldr	w2, [x8, #8]
fffffff0086a6ac0: ldr	x3, [x19, #16]
fffffff0086a6ac4: add	x0, x8, #16                     ; =16
fffffff0086a6ac8: mov	w1, #0
fffffff0086a6acc: bl	#570712	 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
fffffff0086a6ad0: cbnz	w0, #32	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6ad4: ldr	x8, [x19]
fffffff0086a6ad8: ldr	x0, [x19, #16]
fffffff0086a6adc: mov	w9, #5095
fffffff0086a6ae0: add	x8, x8, x9
fffffff0086a6ae4: ldrb	w1, [x8]
fffffff0086a6ae8: bl	#396180	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6aec: cbz	w0, #112	 ; -> 0xfffffff0086a6b5c __ZN8HEVC_VPS13vps_extensionEv+0x180
fffffff0086a6af0: mov	x20, x0
fffffff0086a6af4: mov	w0, #193
fffffff0086a6af8: mov	w1, #4
fffffff0086a6afc: bl	#-66176	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a6b00: cbz	w0, #596	 ; -> 0xfffffff0086a6d54 __ZN8HEVC_VPS13vps_extensionEv+0x378
fffffff0086a6b04: mov	w0, #193
fffffff0086a6b08: bl	#-66116	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a6b0c: mov	x21, x0
fffffff0086a6b10: bl	#418108	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a6b14: mov	x19, x0
fffffff0086a6b18: mov	w0, #4
fffffff0086a6b1c: bl	#-66080	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a6b20: cbz	w21, #488	 ; -> 0xfffffff0086a6d08 __ZN8HEVC_VPS13vps_extensionEv+0x32c
fffffff0086a6b24: mov	w8, #836
fffffff0086a6b28: adrp	x9, #-20561920
fffffff0086a6b2c: add	x9, x9, #2613                   ; =2613
fffffff0086a6b30: stp	x8, x20, [sp, #40]
fffffff0086a6b34: adrp	x8, #-20561920
fffffff0086a6b38: add	x8, x8, #2701                   ; =2701
fffffff0086a6b3c: stp	x8, x9, [sp, #24]
fffffff0086a6b40: str	x0, [sp, #16]
fffffff0086a6b44: mov	w8, #193
fffffff0086a6b48: adrp	x0, #-20561920
fffffff0086a6b4c: add	x0, x0, #2452                   ; =2452
fffffff0086a6b50: stp	x19, x8, [sp]
fffffff0086a6b54: bl	#611732	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a6b58: b	#508	 ; -> 0xfffffff0086a6d54 __ZN8HEVC_VPS13vps_extensionEv+0x378
fffffff0086a6b5c: mov	w27, #0
fffffff0086a6b60: mov	w26, #0
fffffff0086a6b64: add	w8, w21, w22
fffffff0086a6b68: add	w22, w8, #1                     ; =1
fffffff0086a6b6c: add	w23, w22, w23
fffffff0086a6b70: ldr	x8, [x19]
fffffff0086a6b74: ldrh	w8, [x8, #5096]
fffffff0086a6b78: lsr	w8, w8, w27
fffffff0086a6b7c: and	w21, w8, #0x1
fffffff0086a6b80: ldr	x0, [x19, #16]
fffffff0086a6b84: mov	x1, x21
fffffff0086a6b88: bl	#396020	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6b8c: cbnz	w0, #-156	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6b90: add	w26, w21, w26
fffffff0086a6b94: add	w27, w27, #1                    ; =1
fffffff0086a6b98: cmp	w27, #16                        ; =16
fffffff0086a6b9c: b.ne	#-44	 ; -> 0xfffffff0086a6b70 __ZN8HEVC_VPS13vps_extensionEv+0x194
fffffff0086a6ba0: ldr	x8, [x19]
fffffff0086a6ba4: mov	w9, #5095
fffffff0086a6ba8: add	x9, x8, x9
fffffff0086a6bac: ldrb	w9, [x9]
fffffff0086a6bb0: sub	w10, w26, w9
fffffff0086a6bb4: cmp	w10, #16                        ; =16
fffffff0086a6bb8: b.gt	#2932	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a6bbc: str	x23, [sp, #88]
fffffff0086a6bc0: cmp	w26, w9
fffffff0086a6bc4: b.ls	#72	 ; -> 0xfffffff0086a6c0c __ZN8HEVC_VPS13vps_extensionEv+0x230
fffffff0086a6bc8: mov	x21, #0
fffffff0086a6bcc: mov	w27, #5098
fffffff0086a6bd0: mov	w28, #5095
fffffff0086a6bd4: sxtw	x23, w26
fffffff0086a6bd8: ldr	x0, [x19, #16]
fffffff0086a6bdc: add	x8, x8, x27
fffffff0086a6be0: ldrb	w1, [x8, x21]
fffffff0086a6be4: mov	w2, #3
fffffff0086a6be8: bl	#396584	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6bec: cbnz	w0, #-252	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6bf0: add	x21, x21, #1                    ; =1
fffffff0086a6bf4: ldr	x8, [x19]
fffffff0086a6bf8: add	x9, x8, x28
fffffff0086a6bfc: ldrb	w9, [x9]
fffffff0086a6c00: sub	x9, x23, x9
fffffff0086a6c04: cmp	x21, x9
fffffff0086a6c08: b.lt	#-48	 ; -> 0xfffffff0086a6bd8 __ZN8HEVC_VPS13vps_extensionEv+0x1fc
fffffff0086a6c0c: ldr	x0, [x19, #16]
fffffff0086a6c10: mov	w9, #6138
fffffff0086a6c14: add	x8, x8, x9
fffffff0086a6c18: ldrb	w8, [x8]
fffffff0086a6c1c: and	w1, w8, #0x1
fffffff0086a6c20: bl	#395868	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6c24: cbnz	w0, #-308	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6c28: ldr	x8, [x19]
fffffff0086a6c2c: ldr	w9, [x8, #4]
fffffff0086a6c30: cmp	w9, #63                         ; =63
fffffff0086a6c34: b.hi	#2808	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a6c38: cbz	w9, #344	 ; -> 0xfffffff0086a6d90 __ZN8HEVC_VPS13vps_extensionEv+0x3b4
fffffff0086a6c3c: mov	w21, #1
fffffff0086a6c40: mov	w23, #6138
fffffff0086a6c44: mov	w27, #5114
fffffff0086a6c48: mov	w28, #5098
fffffff0086a6c4c: str	x22, [sp, #80]
fffffff0086a6c50: add	x9, x8, x23
fffffff0086a6c54: ldrb	w9, [x9]
fffffff0086a6c58: tbz	w9, #0, #36	 ; -> 0xfffffff0086a6c7c __ZN8HEVC_VPS13vps_extensionEv+0x2a0
fffffff0086a6c5c: ldr	x0, [x19, #16]
fffffff0086a6c60: mov	w9, #6139
fffffff0086a6c64: add	x8, x8, x9
fffffff0086a6c68: ldrb	w1, [x8, x21]
fffffff0086a6c6c: mov	w2, #6
fffffff0086a6c70: bl	#396448	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6c74: cbnz	w0, #-388	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6c78: ldr	x8, [x19]
fffffff0086a6c7c: mov	w9, #5095
fffffff0086a6c80: add	x9, x8, x9
fffffff0086a6c84: ldrb	w9, [x9]
fffffff0086a6c88: cbz	w9, #24	 ; -> 0xfffffff0086a6ca0 __ZN8HEVC_VPS13vps_extensionEv+0x2c4
fffffff0086a6c8c: ldrsw	x9, [x8, #4]
fffffff0086a6c90: cmp	x21, x9
fffffff0086a6c94: add	x21, x21, #1                    ; =1
fffffff0086a6c98: b.lt	#-72	 ; -> 0xfffffff0086a6c50 __ZN8HEVC_VPS13vps_extensionEv+0x274
fffffff0086a6c9c: b	#244	 ; -> 0xfffffff0086a6d90 __ZN8HEVC_VPS13vps_extensionEv+0x3b4
fffffff0086a6ca0: cmp	w26, #16                        ; =16
fffffff0086a6ca4: b.hi	#2696	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a6ca8: cbz	w26, #-28	 ; -> 0xfffffff0086a6c8c __ZN8HEVC_VPS13vps_extensionEv+0x2b0
fffffff0086a6cac: mov	x23, #0
fffffff0086a6cb0: mov	x22, x26
fffffff0086a6cb4: ldr	x0, [x19, #16]
fffffff0086a6cb8: ldr	x8, [x19]
fffffff0086a6cbc: add	x9, x8, x27
fffffff0086a6cc0: add	x10, x9, x21, lsl #4
fffffff0086a6cc4: eor	x16, x9, x10
fffffff0086a6cc8: tst	x16, #0xffc0000000000000
fffffff0086a6ccc: b.eq	#8	 ; -> 0xfffffff0086a6cd4 __ZN8HEVC_VPS13vps_extensionEv+0x2f8
fffffff0086a6cd0: movk	x10, #51362, lsl #48
fffffff0086a6cd4: ldrb	w1, [x10, x23]
fffffff0086a6cd8: add	x8, x8, x28
fffffff0086a6cdc: ldrb	w8, [x8, x23]
fffffff0086a6ce0: add	w2, w8, #1                      ; =1
fffffff0086a6ce4: bl	#396332	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6ce8: cbnz	w0, #-504	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6cec: add	x23, x23, #1                    ; =1
fffffff0086a6cf0: subs	x22, x22, #1                    ; =1
fffffff0086a6cf4: b.ne	#-64	 ; -> 0xfffffff0086a6cb4 __ZN8HEVC_VPS13vps_extensionEv+0x2d8
fffffff0086a6cf8: ldr	x8, [x19]
fffffff0086a6cfc: ldr	x22, [sp, #80]
fffffff0086a6d00: mov	w23, #6138
fffffff0086a6d04: b	#-120	 ; -> 0xfffffff0086a6c8c __ZN8HEVC_VPS13vps_extensionEv+0x2b0
fffffff0086a6d08: mov	x8, x20
fffffff0086a6d0c: str	x8, [sp, #48]
fffffff0086a6d10: mov	w8, #836
fffffff0086a6d14: adrp	x9, #-20561920
fffffff0086a6d18: add	x9, x9, #2613                   ; =2613
fffffff0086a6d1c: stp	x9, x8, [sp, #32]
fffffff0086a6d20: adrp	x8, #-20561920
fffffff0086a6d24: add	x8, x8, #2701                   ; =2701
fffffff0086a6d28: stp	x0, x8, [sp, #16]
fffffff0086a6d2c: mov	w8, #193
fffffff0086a6d30: stp	x19, x8, [sp]
fffffff0086a6d34: adrp	x0, #-21082112
fffffff0086a6d38: add	x0, x0, #2064                   ; =2064
fffffff0086a6d3c: adrp	x1, #-8867840
fffffff0086a6d40: ldr	x1, [x1, #1024]
fffffff0086a6d44: adrp	x3, #-20213760
fffffff0086a6d48: add	x3, x3, #3173                   ; =3173
fffffff0086a6d4c: mov	w2, #0
fffffff0086a6d50: bl	#611000	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a6d54: ldur	x8, [x29, #-96]
fffffff0086a6d58: adrp	x9, #-8867840
fffffff0086a6d5c: ldr	x9, [x9, #1016]
fffffff0086a6d60: ldr	x9, [x9]
fffffff0086a6d64: cmp	x9, x8
fffffff0086a6d68: b.ne	#2508	 ; -> 0xfffffff0086a7734 __ZN8HEVC_VPS13vps_extensionEv+0xd58
fffffff0086a6d6c: mov	x0, x20
fffffff0086a6d70: add	sp, sp, #880                    ; =880
fffffff0086a6d74: ldp	x29, x30, [sp, #80]
fffffff0086a6d78: ldp	x20, x19, [sp, #64]
fffffff0086a6d7c: ldp	x22, x21, [sp, #48]
fffffff0086a6d80: ldp	x24, x23, [sp, #32]
fffffff0086a6d84: ldp	x26, x25, [sp, #16]
fffffff0086a6d88: ldp	x28, x27, [sp], #96
fffffff0086a6d8c: retab
fffffff0086a6d90: ldr	x0, [x19, #16]
fffffff0086a6d94: mov	w9, #6203
fffffff0086a6d98: add	x8, x8, x9
fffffff0086a6d9c: ldrb	w1, [x8]
fffffff0086a6da0: mov	w2, #4
fffffff0086a6da4: bl	#396140	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6da8: cbnz	w0, #-696	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6dac: mov	x28, x22
fffffff0086a6db0: ldr	x8, [x19]
fffffff0086a6db4: mov	w9, #6203
fffffff0086a6db8: add	x9, x8, x9
fffffff0086a6dbc: ldrb	w9, [x9]
fffffff0086a6dc0: cmp	w9, #0                          ; =0
fffffff0086a6dc4: ccmp	w25, #0, #4, ne
fffffff0086a6dc8: b.eq	#64	 ; -> 0xfffffff0086a6e08 __ZN8HEVC_VPS13vps_extensionEv+0x42c
fffffff0086a6dcc: mov	x21, #0
fffffff0086a6dd0: mov	w23, #6204
fffffff0086a6dd4: mov	w22, #6203
fffffff0086a6dd8: ldr	x0, [x19, #16]
fffffff0086a6ddc: ldr	x8, [x19]
fffffff0086a6de0: add	x9, x8, x23
fffffff0086a6de4: ldrb	w1, [x9, x21]
fffffff0086a6de8: add	x8, x8, x22
fffffff0086a6dec: ldrb	w2, [x8]
fffffff0086a6df0: bl	#396064	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6df4: cbnz	w0, #-772	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6df8: add	x21, x21, #1                    ; =1
fffffff0086a6dfc: subs	x24, x24, #1                    ; =1
fffffff0086a6e00: b.ne	#-40	 ; -> 0xfffffff0086a6dd8 __ZN8HEVC_VPS13vps_extensionEv+0x3fc
fffffff0086a6e04: ldr	x8, [x19]
fffffff0086a6e08: ldr	w8, [x8, #4]
fffffff0086a6e0c: cmp	w8, #1                          ; =1
fffffff0086a6e10: b.lt	#80	 ; -> 0xfffffff0086a6e60 __ZN8HEVC_VPS13vps_extensionEv+0x484
fffffff0086a6e14: mov	w21, #1
fffffff0086a6e18: mov	w24, #6208
fffffff0086a6e1c: mov	x22, #0
fffffff0086a6e20: ldr	x0, [x19, #16]
fffffff0086a6e24: ldr	x8, [x19]
fffffff0086a6e28: add	x8, x8, x24
fffffff0086a6e2c: ldr	x8, [x8, x21, lsl #3]
fffffff0086a6e30: lsr	x8, x8, x22
fffffff0086a6e34: and	w1, w8, #0x1
fffffff0086a6e38: bl	#395332	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6e3c: cbnz	w0, #-844	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6e40: add	x22, x22, #1                    ; =1
fffffff0086a6e44: cmp	x21, x22
fffffff0086a6e48: b.ne	#-40	 ; -> 0xfffffff0086a6e20 __ZN8HEVC_VPS13vps_extensionEv+0x444
fffffff0086a6e4c: ldr	x8, [x19]
fffffff0086a6e50: ldrsw	x8, [x8, #4]
fffffff0086a6e54: cmp	x21, x8
fffffff0086a6e58: add	x21, x21, #1                    ; =1
fffffff0086a6e5c: b.lt	#-64	 ; -> 0xfffffff0086a6e1c __ZN8HEVC_VPS13vps_extensionEv+0x440
fffffff0086a6e60: sub	x1, x29, #160                   ; =160
fffffff0086a6e64: add	x2, sp, #96                     ; =96
fffffff0086a6e68: mov	x0, x19
fffffff0086a6e6c: bl	#-3776	 ; -> 0xfffffff0086a5fac __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x5c0
fffffff0086a6e70: cbnz	w0, #-896	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6e74: ldr	x0, [x19, #16]
fffffff0086a6e78: ldr	x8, [x19]
fffffff0086a6e7c: mov	w9, #10817
fffffff0086a6e80: add	x8, x8, x9
fffffff0086a6e84: ldrb	w8, [x8]
fffffff0086a6e88: and	w1, w8, #0x1
fffffff0086a6e8c: bl	#395248	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6e90: cbnz	w0, #-928	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6e94: ldr	x0, [x19, #16]
fffffff0086a6e98: ldr	x8, [x19]
fffffff0086a6e9c: mov	w9, #10818
fffffff0086a6ea0: add	x8, x8, x9
fffffff0086a6ea4: ldrb	w8, [x8]
fffffff0086a6ea8: and	w1, w8, #0x1
fffffff0086a6eac: bl	#395216	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6eb0: cbnz	w0, #-960	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6eb4: ldr	x0, [x19, #16]
fffffff0086a6eb8: ldr	x8, [x19]
fffffff0086a6ebc: mov	w9, #10819
fffffff0086a6ec0: add	x8, x8, x9
fffffff0086a6ec4: ldrb	w8, [x8]
fffffff0086a6ec8: and	w1, w8, #0x1
fffffff0086a6ecc: bl	#395184	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6ed0: cbnz	w0, #-992	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6ed4: ldr	x0, [x19, #16]
fffffff0086a6ed8: ldr	x8, [x19]
fffffff0086a6edc: mov	w9, #10820
fffffff0086a6ee0: add	x8, x8, x9
fffffff0086a6ee4: ldrb	w1, [x8]
fffffff0086a6ee8: bl	#395880	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a6eec: cbnz	w0, #-1020	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6ef0: ldr	x8, [x19]
fffffff0086a6ef4: ldrb	w8, [x8, #1]
fffffff0086a6ef8: and	w21, w8, #0x1
fffffff0086a6efc: mov	w24, #10820
fffffff0086a6f00: mov	w25, #5094
fffffff0086a6f04: mov	w26, #428
fffffff0086a6f08: add	w21, w21, #1                    ; =1
fffffff0086a6f0c: ldr	x9, [x19]
fffffff0086a6f10: add	x8, x9, x24
fffffff0086a6f14: ldrb	w10, [x8]
fffffff0086a6f18: cmp	w10, w21, uxtb
fffffff0086a6f1c: b.lo	#88	 ; -> 0xfffffff0086a6f74 __ZN8HEVC_VPS13vps_extensionEv+0x598
fffffff0086a6f20: add	x8, x9, x25
fffffff0086a6f24: ldr	x0, [x19, #16]
fffffff0086a6f28: ldrb	w1, [x8]
fffffff0086a6f2c: bl	#395088	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6f30: cbnz	w0, #-1088	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6f34: and	x8, x21, #0xff
fffffff0086a6f38: ldr	x9, [x19]
fffffff0086a6f3c: add	x10, x9, #16                    ; =16
fffffff0086a6f40: umull	x8, w8, w26
fffffff0086a6f44: sub	x8, x8, #428                    ; =428
fffffff0086a6f48: add	x0, x10, x8
fffffff0086a6f4c: eor	x16, x10, x0
fffffff0086a6f50: tst	x16, #0xffc0000000000000
fffffff0086a6f54: b.eq	#8	 ; -> 0xfffffff0086a6f5c __ZN8HEVC_VPS13vps_extensionEv+0x580
fffffff0086a6f58: movk	x0, #51362, lsl #48
fffffff0086a6f5c: ldr	w2, [x9, #8]
fffffff0086a6f60: ldr	x3, [x19, #16]
fffffff0086a6f64: mov	w1, #1
fffffff0086a6f68: bl	#569532	 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
fffffff0086a6f6c: cbnz	w0, #-1148	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6f70: b	#-104	 ; -> 0xfffffff0086a6f08 __ZN8HEVC_VPS13vps_extensionEv+0x52c
fffffff0086a6f74: and	w9, w28, #0xff
fffffff0086a6f78: cmp	w9, #2                          ; =2
fffffff0086a6f7c: b.lo	#52	 ; -> 0xfffffff0086a6fb0 __ZN8HEVC_VPS13vps_extensionEv+0x5d4
fffffff0086a6f80: ldr	x0, [x19, #16]
fffffff0086a6f84: ldrb	w1, [x8, #1]
fffffff0086a6f88: bl	#395720	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a6f8c: cbnz	w0, #-1180	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6f90: ldr	x0, [x19, #16]
fffffff0086a6f94: ldr	x8, [x19]
fffffff0086a6f98: mov	w9, #10822
fffffff0086a6f9c: add	x8, x8, x9
fffffff0086a6fa0: ldrb	w1, [x8]
fffffff0086a6fa4: mov	w2, #2
fffffff0086a6fa8: bl	#395624	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6fac: cbnz	w0, #-1212	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a6fb0: ldr	x8, [sp, #88]
fffffff0086a6fb4: and	w8, w8, #0xff
fffffff0086a6fb8: cmp	w8, #64                         ; =64
fffffff0086a6fbc: b.hi	#1904	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a6fc0: ldr	x8, [sp, #88]
fffffff0086a6fc4: tst	w8, #0xff
fffffff0086a6fc8: b.eq	#56	 ; -> 0xfffffff0086a7000 __ZN8HEVC_VPS13vps_extensionEv+0x624
fffffff0086a6fcc: mov	x8, #0
fffffff0086a6fd0: and	x9, x28, #0xff
fffffff0086a6fd4: ldr	x10, [sp, #88]
fffffff0086a6fd8: and	x10, x10, #0xff
fffffff0086a6fdc: add	x11, sp, #672                   ; =672
fffffff0086a6fe0: sub	x12, x29, #224                  ; =224
fffffff0086a6fe4: strb	wzr, [x11, x8]
fffffff0086a6fe8: cmp	x8, x9
fffffff0086a6fec: csinc	w13, w8, wzr, lo
fffffff0086a6ff0: strb	w13, [x12, x8]
fffffff0086a6ff4: add	x8, x8, #1                      ; =1
fffffff0086a6ff8: cmp	x10, x8
fffffff0086a6ffc: b.ne	#-24	 ; -> 0xfffffff0086a6fe4 __ZN8HEVC_VPS13vps_extensionEv+0x608
fffffff0086a7000: ldr	x8, [x19]
fffffff0086a7004: ldr	w11, [x8, #3960]
fffffff0086a7008: cmp	w11, #63                        ; =63
fffffff0086a700c: b.hi	#1824	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a7010: mov	x9, #0
fffffff0086a7014: mov	w10, #10822
fffffff0086a7018: add	x10, x8, x10
fffffff0086a701c: add	x11, x11, #1                    ; =1
fffffff0086a7020: sub	x12, x29, #224                  ; =224
fffffff0086a7024: sub	x13, x29, #160                  ; =160
fffffff0086a7028: add	x14, sp, #160                   ; =160
fffffff0086a702c: mov	w15, #1
fffffff0086a7030: ldrb	w16, [x12, x9]
fffffff0086a7034: cmp	w16, #63                        ; =63
fffffff0086a7038: b.hi	#1780	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a703c: ldrb	w17, [x13, w16, uxtw]
fffffff0086a7040: cmp	w17, #64                        ; =64
fffffff0086a7044: b.hi	#1768	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a7048: cbz	w17, #80	 ; -> 0xfffffff0086a7098 __ZN8HEVC_VPS13vps_extensionEv+0x6bc
fffffff0086a704c: mov	w0, #0
fffffff0086a7050: ldrb	w1, [x10]
fffffff0086a7054: ldr	x2, [x14, x9, lsl #3]
fffffff0086a7058: cmp	w16, #1                         ; =1
fffffff0086a705c: ccmp	w0, #0, #0, eq
fffffff0086a7060: cset	w4, eq
fffffff0086a7064: lsl	w3, w15, w0
fffffff0086a7068: cbz	w1, #24	 ; -> 0xfffffff0086a7080 __ZN8HEVC_VPS13vps_extensionEv+0x6a4
fffffff0086a706c: cbnz	w4, #20	 ; -> 0xfffffff0086a7080 __ZN8HEVC_VPS13vps_extensionEv+0x6a4
fffffff0086a7070: mvn	w3, w3
fffffff0086a7074: sxtw	x3, w3
fffffff0086a7078: and	x2, x2, x3
fffffff0086a707c: b	#12	 ; -> 0xfffffff0086a7088 __ZN8HEVC_VPS13vps_extensionEv+0x6ac
fffffff0086a7080: sxtw	x3, w3
fffffff0086a7084: orr	x2, x2, x3
fffffff0086a7088: add	w0, w0, #1                      ; =1
fffffff0086a708c: cmp	w17, w0
fffffff0086a7090: b.ne	#-56	 ; -> 0xfffffff0086a7058 __ZN8HEVC_VPS13vps_extensionEv+0x67c
fffffff0086a7094: str	x2, [x14, x9, lsl #3]
fffffff0086a7098: add	x9, x9, #1                      ; =1
fffffff0086a709c: cmp	x9, x11
fffffff0086a70a0: b.ne	#-112	 ; -> 0xfffffff0086a7030 __ZN8HEVC_VPS13vps_extensionEv+0x654
fffffff0086a70a4: ldr	x9, [sp, #88]
fffffff0086a70a8: and	w9, w9, #0xff
fffffff0086a70ac: cmp	w9, #2                          ; =2
fffffff0086a70b0: b.lo	#448	 ; -> 0xfffffff0086a7270 __ZN8HEVC_VPS13vps_extensionEv+0x894
fffffff0086a70b4: add	x9, x19, #24                    ; =24
fffffff0086a70b8: and	x8, x28, #0xff
fffffff0086a70bc: stp	x8, x9, [sp, #64]
fffffff0086a70c0: ldr	x8, [sp, #88]
fffffff0086a70c4: and	x8, x8, #0xff
fffffff0086a70c8: str	x8, [sp, #88]
fffffff0086a70cc: mov	w25, #1
fffffff0086a70d0: add	x22, sp, #160                   ; =160
fffffff0086a70d4: add	x23, sp, #96                    ; =96
fffffff0086a70d8: mov	w26, #1
fffffff0086a70dc: and	w8, w28, #0xff
fffffff0086a70e0: cmp	w8, #3                          ; =3
fffffff0086a70e4: ldr	x8, [sp, #64]
fffffff0086a70e8: ccmp	x26, x8, #0, hs
fffffff0086a70ec: b.lo	#28	 ; -> 0xfffffff0086a7108 __ZN8HEVC_VPS13vps_extensionEv+0x72c
fffffff0086a70f0: ldr	x0, [x19, #16]
fffffff0086a70f4: add	x8, sp, #672                    ; =672
fffffff0086a70f8: ldrb	w1, [x8, x26]
fffffff0086a70fc: mov	w2, #2
fffffff0086a7100: bl	#395280	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a7104: cbnz	w0, #-1556	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7108: ldr	x8, [x19]
fffffff0086a710c: ldrsw	x9, [x8, #3960]
fffffff0086a7110: cmp	x26, x9
fffffff0086a7114: b.gt	#24	 ; -> 0xfffffff0086a712c __ZN8HEVC_VPS13vps_extensionEv+0x750
fffffff0086a7118: mov	w9, #10822
fffffff0086a711c: add	x8, x8, x9
fffffff0086a7120: ldrb	w8, [x8]
fffffff0086a7124: cmp	w8, #2                          ; =2
fffffff0086a7128: b.ne	#96	 ; -> 0xfffffff0086a7188 __ZN8HEVC_VPS13vps_extensionEv+0x7ac
fffffff0086a712c: sub	x8, x29, #224                   ; =224
fffffff0086a7130: ldrb	w24, [x8, x26]
fffffff0086a7134: cmp	x24, #63                        ; =63
fffffff0086a7138: b.hi	#1524	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a713c: sub	x8, x29, #160                   ; =160
fffffff0086a7140: ldrb	w27, [x8, x24]
fffffff0086a7144: cmp	w27, #64                        ; =64
fffffff0086a7148: b.hi	#1508	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a714c: cbz	w27, #272	 ; -> 0xfffffff0086a725c __ZN8HEVC_VPS13vps_extensionEv+0x880
fffffff0086a7150: mov	w21, #0
fffffff0086a7154: ldr	x0, [x19, #16]
fffffff0086a7158: mov	w1, #1
fffffff0086a715c: bl	#394528	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a7160: cbnz	w0, #-1648	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7164: lsl	w8, w25, w21
fffffff0086a7168: ldr	x9, [x22, x26, lsl #3]
fffffff0086a716c: sxtw	x8, w8
fffffff0086a7170: orr	x8, x9, x8
fffffff0086a7174: str	x8, [x22, x26, lsl #3]
fffffff0086a7178: add	w21, w21, #1                    ; =1
fffffff0086a717c: cmp	w27, w21
fffffff0086a7180: b.ne	#-44	 ; -> 0xfffffff0086a7154 __ZN8HEVC_VPS13vps_extensionEv+0x778
fffffff0086a7184: b	#24	 ; -> 0xfffffff0086a719c __ZN8HEVC_VPS13vps_extensionEv+0x7c0
fffffff0086a7188: sub	x8, x29, #224                   ; =224
fffffff0086a718c: ldrb	w24, [x8, x26]
fffffff0086a7190: sub	x8, x29, #160                   ; =160
fffffff0086a7194: add	x8, x8, x24
fffffff0086a7198: ldrb	w27, [x8]
fffffff0086a719c: cbz	w27, #192	 ; -> 0xfffffff0086a725c __ZN8HEVC_VPS13vps_extensionEv+0x880
fffffff0086a71a0: mov	x21, #0
fffffff0086a71a4: mov	w27, w27
fffffff0086a71a8: ldr	x9, [x19]
fffffff0086a71ac: mov	w8, #10820
fffffff0086a71b0: add	x8, x9, x8
fffffff0086a71b4: ldrb	w10, [x8]
fffffff0086a71b8: cbz	w10, #152	 ; -> 0xfffffff0086a7250 __ZN8HEVC_VPS13vps_extensionEv+0x874
fffffff0086a71bc: ldr	w8, [x9, #3956]
fffffff0086a71c0: cbz	w8, #80	 ; -> 0xfffffff0086a7210 __ZN8HEVC_VPS13vps_extensionEv+0x834
fffffff0086a71c4: mov	w8, #0
fffffff0086a71c8: add	w8, w8, #1                      ; =1
fffffff0086a71cc: cmp	w10, #1                         ; =1
fffffff0086a71d0: lsr	w10, w10, #1
fffffff0086a71d4: b.hi	#-12	 ; -> 0xfffffff0086a71c8 __ZN8HEVC_VPS13vps_extensionEv+0x7ec
fffffff0086a71d8: mov	w10, #0
fffffff0086a71dc: ldr	w11, [x9, #4]
fffffff0086a71e0: mov	w12, #6139
fffffff0086a71e4: add	x9, x9, x12
fffffff0086a71e8: add	x12, x9, w10, uxtb
fffffff0086a71ec: ldrb	w12, [x12]
fffffff0086a71f0: add	x12, x23, x12
fffffff0086a71f4: ldrb	w12, [x12]
fffffff0086a71f8: cbnz	w12, #44	 ; -> 0xfffffff0086a7224 __ZN8HEVC_VPS13vps_extensionEv+0x848
fffffff0086a71fc: add	w10, w10, #1                    ; =1
fffffff0086a7200: cmp	w11, w10, uxtb
fffffff0086a7204: b.hs	#-28	 ; -> 0xfffffff0086a71e8 __ZN8HEVC_VPS13vps_extensionEv+0x80c
fffffff0086a7208: add	w1, w21, #1                     ; =1
fffffff0086a720c: b	#52	 ; -> 0xfffffff0086a7240 __ZN8HEVC_VPS13vps_extensionEv+0x864
fffffff0086a7210: ldr	x0, [x19, #16]
fffffff0086a7214: mov	w1, #0
fffffff0086a7218: bl	#394340	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a721c: cbnz	w0, #-1836	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7220: b	#48	 ; -> 0xfffffff0086a7250 __ZN8HEVC_VPS13vps_extensionEv+0x874
fffffff0086a7224: ldr	x10, [sp, #72]
fffffff0086a7228: add	x9, x10, x24, lsl #6
fffffff0086a722c: ldrb	w9, [x9, x21]
fffffff0086a7230: add	x9, x23, x9
fffffff0086a7234: ldrb	w9, [x9]
fffffff0086a7238: cmp	w9, #0                          ; =0
fffffff0086a723c: cinc	w1, w25, ne
fffffff0086a7240: ldr	x0, [x19, #16]
fffffff0086a7244: and	w2, w8, #0xff
fffffff0086a7248: bl	#394952	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a724c: cbnz	w0, #-1884	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7250: add	x21, x21, #1                    ; =1
fffffff0086a7254: cmp	x21, x27
fffffff0086a7258: b.ne	#-176	 ; -> 0xfffffff0086a71a8 __ZN8HEVC_VPS13vps_extensionEv+0x7cc
fffffff0086a725c: add	x26, x26, #1                    ; =1
fffffff0086a7260: ldr	x8, [sp, #88]
fffffff0086a7264: cmp	x26, x8
fffffff0086a7268: b.ne	#-396	 ; -> 0xfffffff0086a70dc __ZN8HEVC_VPS13vps_extensionEv+0x700
fffffff0086a726c: ldr	x8, [x19]
fffffff0086a7270: ldr	x0, [x19, #16]
fffffff0086a7274: mov	w9, #10823
fffffff0086a7278: add	x8, x8, x9
fffffff0086a727c: ldrb	w1, [x8]
fffffff0086a7280: bl	#394960	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a7284: cbnz	w0, #-1940	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7288: mov	x21, #0
fffffff0086a728c: mov	x23, #-1
fffffff0086a7290: ldr	x8, [x19]
fffffff0086a7294: mov	w24, #10896
fffffff0086a7298: mov	w25, #10898
fffffff0086a729c: mov	w26, #10900
fffffff0086a72a0: mov	w22, #10916
fffffff0086a72a4: mov	w27, #10932
fffffff0086a72a8: ldr	x0, [x19, #16]
fffffff0086a72ac: add	x8, x8, x24
fffffff0086a72b0: ldrsh	w1, [x8]
fffffff0086a72b4: mov	w2, #16
fffffff0086a72b8: bl	#394840	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a72bc: cbnz	w0, #-1996	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a72c0: ldr	x0, [x19, #16]
fffffff0086a72c4: ldr	x8, [x19]
fffffff0086a72c8: add	x8, x8, x25
fffffff0086a72cc: ldrsh	w1, [x8]
fffffff0086a72d0: mov	w2, #16
fffffff0086a72d4: bl	#394812	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a72d8: cbnz	w0, #-2024	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a72dc: ldr	x0, [x19, #16]
fffffff0086a72e0: ldr	x8, [x19]
fffffff0086a72e4: add	x8, x8, x26
fffffff0086a72e8: ldrb	w8, [x8]
fffffff0086a72ec: and	w1, w8, #0x1
fffffff0086a72f0: bl	#394124	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a72f4: cbnz	w0, #-2052	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a72f8: ldr	x8, [x19]
fffffff0086a72fc: add	x9, x8, x26
fffffff0086a7300: ldrb	w9, [x9]
fffffff0086a7304: tbz	w9, #0, #88	 ; -> 0xfffffff0086a735c __ZN8HEVC_VPS13vps_extensionEv+0x980
fffffff0086a7308: ldr	x0, [x19, #16]
fffffff0086a730c: mov	w9, #10904
fffffff0086a7310: add	x8, x8, x9
fffffff0086a7314: ldr	w1, [x8, x21, lsl #2]
fffffff0086a7318: mov	w2, #2
fffffff0086a731c: bl	#394740	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a7320: cbnz	w0, #-2096	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7324: ldr	x8, [x19]
fffffff0086a7328: mov	w9, #10904
fffffff0086a732c: add	x9, x8, x9
fffffff0086a7330: ldr	w9, [x9, x21, lsl #2]
fffffff0086a7334: cmp	w9, #3                          ; =3
fffffff0086a7338: b.ne	#36	 ; -> 0xfffffff0086a735c __ZN8HEVC_VPS13vps_extensionEv+0x980
fffffff0086a733c: ldr	x0, [x19, #16]
fffffff0086a7340: mov	w9, #10912
fffffff0086a7344: add	x8, x8, x9
fffffff0086a7348: ldrb	w8, [x8]
fffffff0086a734c: and	w1, w8, #0x1
fffffff0086a7350: bl	#394028	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a7354: cbnz	w0, #-2148	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7358: ldr	x8, [x19]
fffffff0086a735c: ldr	x0, [x19, #16]
fffffff0086a7360: add	x8, x8, x22
fffffff0086a7364: ldr	w1, [x8, x21, lsl #2]
fffffff0086a7368: mov	w2, #4
fffffff0086a736c: bl	#394660	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a7370: cbnz	w0, #-2176	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7374: ldr	x0, [x19, #16]
fffffff0086a7378: ldr	x8, [x19]
fffffff0086a737c: mov	w9, #10924
fffffff0086a7380: add	x8, x8, x9
fffffff0086a7384: ldr	w1, [x8, x21, lsl #2]
fffffff0086a7388: mov	w2, #4
fffffff0086a738c: bl	#394628	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a7390: cbnz	w0, #-2208	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7394: ldr	x0, [x19, #16]
fffffff0086a7398: ldr	x8, [x19]
fffffff0086a739c: add	x8, x8, x27
fffffff0086a73a0: ldrb	w8, [x8]
fffffff0086a73a4: and	w1, w8, #0x1
fffffff0086a73a8: bl	#393940	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a73ac: cbnz	w0, #-2236	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a73b0: ldr	x8, [x19]
fffffff0086a73b4: add	x9, x8, x27
fffffff0086a73b8: ldrb	w9, [x9]
fffffff0086a73bc: tbz	w9, #0, #84	 ; -> 0xfffffff0086a7410 __ZN8HEVC_VPS13vps_extensionEv+0xa34
fffffff0086a73c0: ldr	x0, [x19, #16]
fffffff0086a73c4: ldr	w1, [x8, #10936]
fffffff0086a73c8: bl	#394632	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a73cc: cbnz	w0, #-2268	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a73d0: ldr	x0, [x19, #16]
fffffff0086a73d4: ldr	x8, [x19]
fffffff0086a73d8: ldr	w1, [x8, #10940]
fffffff0086a73dc: bl	#394612	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a73e0: cbnz	w0, #-2288	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a73e4: ldr	x0, [x19, #16]
fffffff0086a73e8: ldr	x8, [x19]
fffffff0086a73ec: ldr	w1, [x8, #10944]
fffffff0086a73f0: bl	#394592	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a73f4: cbnz	w0, #-2308	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a73f8: ldr	x0, [x19, #16]
fffffff0086a73fc: ldr	x8, [x19]
fffffff0086a7400: ldr	w1, [x8, #10948]
fffffff0086a7404: bl	#394572	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a7408: cbnz	w0, #-2328	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a740c: ldr	x8, [x19]
fffffff0086a7410: add	x21, x21, #1                    ; =1
fffffff0086a7414: mov	w9, #10823
fffffff0086a7418: add	x9, x8, x9
fffffff0086a741c: ldrb	w9, [x9]
fffffff0086a7420: add	x23, x23, #1                    ; =1
fffffff0086a7424: cmp	x23, x9
fffffff0086a7428: b.lo	#-384	 ; -> 0xfffffff0086a72a8 __ZN8HEVC_VPS13vps_extensionEv+0x8cc
fffffff0086a742c: cbz	w9, #136	 ; -> 0xfffffff0086a74b4 __ZN8HEVC_VPS13vps_extensionEv+0xad8
fffffff0086a7430: ldr	x0, [x19, #16]
fffffff0086a7434: mov	w1, #1
fffffff0086a7438: bl	#393796	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a743c: cbnz	w0, #-2380	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7440: ldr	x8, [x19]
fffffff0086a7444: ldrb	w9, [x8, #1]
fffffff0086a7448: and	x21, x9, #0x1
fffffff0086a744c: ldr	w9, [x8, #4]
fffffff0086a7450: cmp	w9, w21
fffffff0086a7454: b.lt	#96	 ; -> 0xfffffff0086a74b4 __ZN8HEVC_VPS13vps_extensionEv+0xad8
fffffff0086a7458: sub	x23, x21, #1                    ; =1
fffffff0086a745c: mov	w24, #6139
fffffff0086a7460: add	x25, sp, #96                    ; =96
fffffff0086a7464: cmp	w23, #1                         ; =1
fffffff0086a7468: b.hi	#36	 ; -> 0xfffffff0086a748c __ZN8HEVC_VPS13vps_extensionEv+0xab0
fffffff0086a746c: add	x8, x8, x24
fffffff0086a7470: ldrb	w8, [x8, x21]
fffffff0086a7474: add	x8, x25, x8
fffffff0086a7478: ldrb	w8, [x8]
fffffff0086a747c: cbz	w8, #16	 ; -> 0xfffffff0086a748c __ZN8HEVC_VPS13vps_extensionEv+0xab0
fffffff0086a7480: ldr	x0, [x19, #16]
fffffff0086a7484: mov	w1, #0
fffffff0086a7488: b	#12	 ; -> 0xfffffff0086a7494 __ZN8HEVC_VPS13vps_extensionEv+0xab8
fffffff0086a748c: ldr	x0, [x19, #16]
fffffff0086a7490: mov	w1, #1
fffffff0086a7494: bl	#393704	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a7498: cbnz	w0, #-2472	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a749c: add	x21, x21, #1                    ; =1
fffffff0086a74a0: ldr	x8, [x19]
fffffff0086a74a4: ldrsw	x9, [x8, #4]
fffffff0086a74a8: add	x23, x23, #1                    ; =1
fffffff0086a74ac: cmp	x23, x9
fffffff0086a74b0: b.lt	#-76	 ; -> 0xfffffff0086a7464 __ZN8HEVC_VPS13vps_extensionEv+0xa88
fffffff0086a74b4: ldr	x0, [x19, #16]
fffffff0086a74b8: mov	w9, #10824
fffffff0086a74bc: add	x8, x8, x9
fffffff0086a74c0: ldrb	w8, [x8]
fffffff0086a74c4: and	w1, w8, #0x1
fffffff0086a74c8: bl	#393652	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a74cc: cbnz	w0, #-2524	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a74d0: ldr	x0, [x19, #16]
fffffff0086a74d4: ldr	x8, [x19]
fffffff0086a74d8: mov	w9, #10825
fffffff0086a74dc: add	x8, x8, x9
fffffff0086a74e0: ldrb	w8, [x8]
fffffff0086a74e4: and	w1, w8, #0x1
fffffff0086a74e8: bl	#393620	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a74ec: cbnz	w0, #-2556	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a74f0: ldr	x8, [x19]
fffffff0086a74f4: ldr	w9, [x8, #4]
fffffff0086a74f8: cmp	w9, #1                          ; =1
fffffff0086a74fc: b.lt	#80	 ; -> 0xfffffff0086a754c __ZN8HEVC_VPS13vps_extensionEv+0xb70
fffffff0086a7500: mov	x21, #0
fffffff0086a7504: mov	w23, #1
fffffff0086a7508: mov	w24, #6139
fffffff0086a750c: add	x25, sp, #96                    ; =96
fffffff0086a7510: add	x9, x8, x24
fffffff0086a7514: ldrb	w9, [x9, x23]
fffffff0086a7518: add	x9, x25, x9
fffffff0086a751c: ldrb	w9, [x9]
fffffff0086a7520: cbnz	w9, #24	 ; -> 0xfffffff0086a7538 __ZN8HEVC_VPS13vps_extensionEv+0xb5c
fffffff0086a7524: ldr	x0, [x19, #16]
fffffff0086a7528: mov	w1, #1
fffffff0086a752c: bl	#393552	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a7530: cbnz	w0, #-2624	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7534: ldr	x8, [x19]
fffffff0086a7538: add	x23, x23, #1                    ; =1
fffffff0086a753c: ldrsw	x9, [x8, #4]
fffffff0086a7540: add	x21, x21, #1                    ; =1
fffffff0086a7544: cmp	x21, x9
fffffff0086a7548: b.lt	#-56	 ; -> 0xfffffff0086a7510 __ZN8HEVC_VPS13vps_extensionEv+0xb34
fffffff0086a754c: mov	w9, #10821
fffffff0086a7550: add	x9, x8, x9
fffffff0086a7554: ldrb	w9, [x9]
fffffff0086a7558: add	w9, w9, w28
fffffff0086a755c: tbnz	w9, #7, #464	 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
fffffff0086a7560: and	w10, w9, #0xff
fffffff0086a7564: cmp	w10, #2                         ; =2
fffffff0086a7568: b.lo	#160	 ; -> 0xfffffff0086a7608 __ZN8HEVC_VPS13vps_extensionEv+0xc2c
fffffff0086a756c: and	x21, x9, #0xff
fffffff0086a7570: mov	w22, #1
fffffff0086a7574: mov	w23, #10890
fffffff0086a7578: sub	x24, x29, #224                  ; =224
fffffff0086a757c: sub	x25, x29, #160                  ; =160
fffffff0086a7580: mov	w26, #1
fffffff0086a7584: ldr	x0, [x19, #16]
fffffff0086a7588: ldr	x8, [x19]
fffffff0086a758c: add	x8, x8, x23
fffffff0086a7590: ldrh	w8, [x8]
fffffff0086a7594: lsl	w9, w22, w26
fffffff0086a7598: and	w1, w9, w8
fffffff0086a759c: bl	#393440	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a75a0: cbnz	w0, #-2736	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a75a4: ldrb	w8, [x24, x26]
fffffff0086a75a8: add	x8, x25, x8
fffffff0086a75ac: ldrb	w27, [x8]
fffffff0086a75b0: cbz	w27, #32	 ; -> 0xfffffff0086a75d0 __ZN8HEVC_VPS13vps_extensionEv+0xbf4
fffffff0086a75b4: ldr	x0, [x19, #16]
fffffff0086a75b8: ldr	x8, [x19]
fffffff0086a75bc: ldr	w1, [x8, #3872]
fffffff0086a75c0: bl	#394128	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a75c4: cbnz	w0, #-2772	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a75c8: subs	w27, w27, #1                    ; =1
fffffff0086a75cc: b.ne	#-24	 ; -> 0xfffffff0086a75b4 __ZN8HEVC_VPS13vps_extensionEv+0xbd8
fffffff0086a75d0: ldr	x0, [x19, #16]
fffffff0086a75d4: ldr	x8, [x19]
fffffff0086a75d8: ldr	w1, [x8, #3900]
fffffff0086a75dc: bl	#394100	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a75e0: cbnz	w0, #-2800	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a75e4: ldr	x0, [x19, #16]
fffffff0086a75e8: ldr	x8, [x19]
fffffff0086a75ec: ldr	w1, [x8, #3928]
fffffff0086a75f0: bl	#394080	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a75f4: cbnz	w0, #-2820	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a75f8: add	x26, x26, #1                    ; =1
fffffff0086a75fc: cmp	x26, x21
fffffff0086a7600: b.ne	#-124	 ; -> 0xfffffff0086a7584 __ZN8HEVC_VPS13vps_extensionEv+0xba8
fffffff0086a7604: ldr	x8, [x19]
fffffff0086a7608: ldr	x0, [x19, #16]
fffffff0086a760c: mov	w9, #10892
fffffff0086a7610: add	x8, x8, x9
fffffff0086a7614: ldrb	w1, [x8]
fffffff0086a7618: bl	#394040	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a761c: cbnz	w0, #-2860	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7620: ldr	x0, [x19, #16]
fffffff0086a7624: ldr	x8, [x19]
fffffff0086a7628: mov	w9, #10893
fffffff0086a762c: add	x8, x8, x9
fffffff0086a7630: ldrb	w8, [x8]
fffffff0086a7634: and	w1, w8, #0x1
fffffff0086a7638: bl	#393284	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a763c: cbnz	w0, #-2892	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7640: ldr	x8, [x19]
fffffff0086a7644: mov	w9, #10893
fffffff0086a7648: add	x9, x8, x9
fffffff0086a764c: ldrb	w9, [x9]
fffffff0086a7650: tbz	w9, #0, #28	 ; -> 0xfffffff0086a766c __ZN8HEVC_VPS13vps_extensionEv+0xc90
fffffff0086a7654: ldr	x0, [x19, #16]
fffffff0086a7658: mov	w1, #2
fffffff0086a765c: mov	w2, #2
fffffff0086a7660: bl	#393904	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a7664: cbnz	w0, #-2932	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7668: ldr	x8, [x19]
fffffff0086a766c: ldr	x0, [x19, #16]
fffffff0086a7670: mov	w9, #10894
fffffff0086a7674: add	x8, x8, x9
fffffff0086a7678: ldrb	w1, [x8]
fffffff0086a767c: bl	#393940	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a7680: cbnz	w0, #-2960	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7684: ldr	x0, [x19, #16]
fffffff0086a7688: ldr	x8, [x19]
fffffff0086a768c: mov	w9, #10895
fffffff0086a7690: add	x8, x8, x9
fffffff0086a7694: ldrb	w8, [x8]
fffffff0086a7698: and	w1, w8, #0x1
fffffff0086a769c: bl	#393184	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a76a0: cbnz	w0, #-2992	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a76a4: ldr	x8, [x19]
fffffff0086a76a8: mov	w9, #10895
fffffff0086a76ac: add	x8, x8, x9
fffffff0086a76b0: ldrb	w8, [x8]
fffffff0086a76b4: tbz	w8, #0, #112	 ; -> 0xfffffff0086a7724 __ZN8HEVC_VPS13vps_extensionEv+0xd48
fffffff0086a76b8: ldr	x0, [x19, #16]
fffffff0086a76bc: bl	#394616	 ; -> 0xfffffff008707c34 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x81c
fffffff0086a76c0: cbnz	w0, #-3024	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a76c4: mov	x0, x19
fffffff0086a76c8: bl	#-4184	 ; -> 0xfffffff0086a6670 __ZN8HEVC_VPS7vps_vuiEv
fffffff0086a76cc: cbnz	w0, #-3036	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a76d0: ldr	x8, [x19]
fffffff0086a76d4: ldr	w9, [x8, #4]
fffffff0086a76d8: cbz	w9, #76	 ; -> 0xfffffff0086a7724 __ZN8HEVC_VPS13vps_extensionEv+0xd48
fffffff0086a76dc: mov	w21, #1
fffffff0086a76e0: mov	w22, #6139
fffffff0086a76e4: add	x23, sp, #96                    ; =96
fffffff0086a76e8: add	x9, x8, w21, uxtb
fffffff0086a76ec: add	x9, x9, x22
fffffff0086a76f0: ldrb	w9, [x9]
fffffff0086a76f4: add	x9, x23, x9
fffffff0086a76f8: ldrb	w9, [x9]
fffffff0086a76fc: cbnz	w9, #24	 ; -> 0xfffffff0086a7714 __ZN8HEVC_VPS13vps_extensionEv+0xd38
fffffff0086a7700: ldr	x0, [x19, #16]
fffffff0086a7704: mov	w1, #0
fffffff0086a7708: bl	#393076	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a770c: cbnz	w0, #-3100	 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
fffffff0086a7710: ldr	x8, [x19]
fffffff0086a7714: add	w21, w21, #1                    ; =1
fffffff0086a7718: ldr	w9, [x8, #4]
fffffff0086a771c: cmp	w9, w21, uxtb
fffffff0086a7720: b.hs	#-56	 ; -> 0xfffffff0086a76e8 __ZN8HEVC_VPS13vps_extensionEv+0xd0c
fffffff0086a7724: mov	w20, #0
fffffff0086a7728: b	#-2516	 ; -> 0xfffffff0086a6d54 __ZN8HEVC_VPS13vps_extensionEv+0x378
fffffff0086a772c: mov	w20, #-1001
fffffff0086a7730: b	#-3132	 ; -> 0xfffffff0086a6af4 __ZN8HEVC_VPS13vps_extensionEv+0x118
fffffff0086a7734: bl	#608436	 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
fffffff0086a7738: hint	#34
fffffff0086a773c: pacibsp
fffffff0086a7740: sub	sp, sp, #128                    ; =128
fffffff0086a7744: stp	x24, x23, [sp, #64]
fffffff0086a7748: stp	x22, x21, [sp, #80]
fffffff0086a774c: stp	x20, x19, [sp, #96]
fffffff0086a7750: stp	x29, x30, [sp, #112]
fffffff0086a7754: add	x29, sp, #112                   ; =112
fffffff0086a7758: mov	x20, x1
fffffff0086a775c: mov	x19, x0
fffffff0086a7760: mov	w0, #91
fffffff0086a7764: mov	w1, #7
fffffff0086a7768: bl	#-69356	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a776c: cbz	w0, #132	 ; -> 0xfffffff0086a77f0 __ZN8HEVC_VPS13vps_extensionEv+0xe14
fffffff0086a7770: mov	w0, #91
fffffff0086a7774: bl	#-69296	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7778: mov	x22, x0
fffffff0086a777c: bl	#414928	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7780: mov	x21, x0
fffffff0086a7784: mov	w0, #7
fffffff0086a7788: bl	#-69260	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a778c: cbz	w22, #44	 ; -> 0xfffffff0086a77b8 __ZN8HEVC_VPS13vps_extensionEv+0xddc
fffffff0086a7790: stp	x19, x20, [sp, #32]
fffffff0086a7794: adrp	x8, #-20566016
fffffff0086a7798: add	x8, x8, #2710                   ; =2710
fffffff0086a779c: stp	x0, x8, [sp, #16]
fffffff0086a77a0: mov	w8, #91
fffffff0086a77a4: stp	x21, x8, [sp]
fffffff0086a77a8: adrp	x0, #-20766720
fffffff0086a77ac: add	x0, x0, #1725                   ; =1725
fffffff0086a77b0: bl	#608568	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a77b4: b	#60	 ; -> 0xfffffff0086a77f0 __ZN8HEVC_VPS13vps_extensionEv+0xe14
fffffff0086a77b8: stp	x19, x20, [sp, #32]
fffffff0086a77bc: adrp	x8, #-20566016
fffffff0086a77c0: add	x8, x8, #2710                   ; =2710
fffffff0086a77c4: stp	x0, x8, [sp, #16]
fffffff0086a77c8: mov	w8, #91
fffffff0086a77cc: stp	x21, x8, [sp]
fffffff0086a77d0: adrp	x0, #-21086208
fffffff0086a77d4: add	x0, x0, #2064                   ; =2064
fffffff0086a77d8: adrp	x1, #-8871936
fffffff0086a77dc: ldr	x1, [x1, #1024]
fffffff0086a77e0: adrp	x3, #-20217856
fffffff0086a77e4: add	x3, x3, #3297                   ; =3297
fffffff0086a77e8: mov	w2, #0
fffffff0086a77ec: bl	#608284	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a77f0: mov	w0, #91
fffffff0086a77f4: mov	w1, #8
fffffff0086a77f8: bl	#-69500	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a77fc: cbz	w0, #168	 ; -> 0xfffffff0086a78a4 __ZN8HEVC_VPS13vps_extensionEv+0xec8
fffffff0086a7800: mov	w0, #91
fffffff0086a7804: bl	#-69440	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7808: mov	x23, x0
fffffff0086a780c: bl	#414784	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7810: mov	x21, x0
fffffff0086a7814: mov	w0, #8
fffffff0086a7818: bl	#-69404	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a781c: mov	x22, x0
fffffff0086a7820: mov	x0, x19
fffffff0086a7824: mov	w1, #1
fffffff0086a7828: mov	w2, #327680
fffffff0086a782c: bl	#25332	 ; -> 0xfffffff0086adb20 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x3e8
fffffff0086a7830: cbz	w23, #52	 ; -> 0xfffffff0086a7864 __ZN8HEVC_VPS13vps_extensionEv+0xe88
fffffff0086a7834: stp	x20, x0, [sp, #48]
fffffff0086a7838: mov	w8, #24
fffffff0086a783c: stp	x8, x19, [sp, #32]
fffffff0086a7840: adrp	x8, #-20566016
fffffff0086a7844: add	x8, x8, #2710                   ; =2710
fffffff0086a7848: stp	x22, x8, [sp, #16]
fffffff0086a784c: mov	w8, #91
fffffff0086a7850: adrp	x0, #-20766720
fffffff0086a7854: add	x0, x0, #1781                   ; =1781
fffffff0086a7858: stp	x21, x8, [sp]
fffffff0086a785c: bl	#608396	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7860: b	#68	 ; -> 0xfffffff0086a78a4 __ZN8HEVC_VPS13vps_extensionEv+0xec8
fffffff0086a7864: stp	x20, x0, [sp, #48]
fffffff0086a7868: mov	w8, #24
fffffff0086a786c: stp	x8, x19, [sp, #32]
fffffff0086a7870: adrp	x8, #-20566016
fffffff0086a7874: add	x8, x8, #2710                   ; =2710
fffffff0086a7878: stp	x22, x8, [sp, #16]
fffffff0086a787c: mov	w8, #91
fffffff0086a7880: stp	x21, x8, [sp]
fffffff0086a7884: adrp	x0, #-21086208
fffffff0086a7888: add	x0, x0, #2064                   ; =2064
fffffff0086a788c: adrp	x1, #-8871936
fffffff0086a7890: ldr	x1, [x1, #1024]
fffffff0086a7894: adrp	x3, #-20217856
fffffff0086a7898: add	x3, x3, #3332                   ; =3332
fffffff0086a789c: mov	w2, #0
fffffff0086a78a0: bl	#608104	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a78a4: and	x21, x20, #0x3fffffff800
fffffff0086a78a8: mov	x0, x19
fffffff0086a78ac: mov	w1, #1
fffffff0086a78b0: mov	w2, #327680
fffffff0086a78b4: mov	x3, x21
fffffff0086a78b8: bl	#25292	 ; -> 0xfffffff0086adb84 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x44c
fffffff0086a78bc: mov	w0, #91
fffffff0086a78c0: mov	w1, #7
fffffff0086a78c4: bl	#-69704	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a78c8: cbz	w0, #140	 ; -> 0xfffffff0086a7954 __ZN8HEVC_VPS13vps_extensionEv+0xf78
fffffff0086a78cc: mov	w0, #91
fffffff0086a78d0: bl	#-69644	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a78d4: mov	x23, x0
fffffff0086a78d8: bl	#414580	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a78dc: mov	x22, x0
fffffff0086a78e0: mov	w0, #7
fffffff0086a78e4: bl	#-69608	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a78e8: cbz	w23, #48	 ; -> 0xfffffff0086a7918 __ZN8HEVC_VPS13vps_extensionEv+0xf3c
fffffff0086a78ec: stp	x21, xzr, [sp, #48]
fffffff0086a78f0: stp	x19, x20, [sp, #32]
fffffff0086a78f4: adrp	x8, #-20566016
fffffff0086a78f8: add	x8, x8, #2710                   ; =2710
fffffff0086a78fc: stp	x0, x8, [sp, #16]
fffffff0086a7900: mov	w8, #91
fffffff0086a7904: adrp	x0, #-20746240
fffffff0086a7908: add	x0, x0, #2219                   ; =2219
fffffff0086a790c: stp	x22, x8, [sp]
fffffff0086a7910: bl	#608216	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7914: b	#64	 ; -> 0xfffffff0086a7954 __ZN8HEVC_VPS13vps_extensionEv+0xf78
fffffff0086a7918: stp	x21, xzr, [sp, #48]
fffffff0086a791c: stp	x19, x20, [sp, #32]
fffffff0086a7920: adrp	x8, #-20566016
fffffff0086a7924: add	x8, x8, #2710                   ; =2710
fffffff0086a7928: stp	x0, x8, [sp, #16]
fffffff0086a792c: mov	w8, #91
fffffff0086a7930: stp	x22, x8, [sp]
fffffff0086a7934: adrp	x0, #-21086208
fffffff0086a7938: add	x0, x0, #2064                   ; =2064
fffffff0086a793c: adrp	x1, #-8871936
fffffff0086a7940: ldr	x1, [x1, #1024]
fffffff0086a7944: adrp	x3, #-20217856
fffffff0086a7948: add	x3, x3, #3371                   ; =3371
fffffff0086a794c: mov	w2, #0
fffffff0086a7950: bl	#607928	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7954: mov	w0, #0
fffffff0086a7958: ldp	x29, x30, [sp, #112]
fffffff0086a795c: ldp	x20, x19, [sp, #96]
fffffff0086a7960: ldp	x22, x21, [sp, #80]
fffffff0086a7964: ldp	x24, x23, [sp, #64]
fffffff0086a7968: add	sp, sp, #128                    ; =128
fffffff0086a796c: retab
fffffff0086a7970: hint	#34
fffffff0086a7974: pacibsp
fffffff0086a7978: sub	sp, sp, #96                     ; =96
fffffff0086a797c: stp	x22, x21, [sp, #48]
fffffff0086a7980: stp	x20, x19, [sp, #64]
fffffff0086a7984: stp	x29, x30, [sp, #80]
fffffff0086a7988: add	x29, sp, #80                    ; =80
fffffff0086a798c: mov	x19, x0
fffffff0086a7990: mov	w0, #91
fffffff0086a7994: mov	w1, #7
fffffff0086a7998: bl	#-69916	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a799c: cbz	w0, #132	 ; -> 0xfffffff0086a7a20 __ZN8HEVC_VPS13vps_extensionEv+0x1044
fffffff0086a79a0: mov	w0, #91
fffffff0086a79a4: bl	#-69856	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a79a8: mov	x21, x0
fffffff0086a79ac: bl	#414368	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a79b0: mov	x20, x0
fffffff0086a79b4: mov	w0, #7
fffffff0086a79b8: bl	#-69820	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a79bc: cbz	w21, #44	 ; -> 0xfffffff0086a79e8 __ZN8HEVC_VPS13vps_extensionEv+0x100c
fffffff0086a79c0: adrp	x8, #-20566016
fffffff0086a79c4: add	x8, x8, #2730                   ; =2730
fffffff0086a79c8: stp	x8, x19, [sp, #24]
fffffff0086a79cc: mov	w8, #91
fffffff0086a79d0: stp	x8, x0, [sp, #8]
fffffff0086a79d4: str	x20, [sp]
fffffff0086a79d8: adrp	x0, #-20766720
fffffff0086a79dc: add	x0, x0, #1859                   ; =1859
fffffff0086a79e0: bl	#608008	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a79e4: b	#60	 ; -> 0xfffffff0086a7a20 __ZN8HEVC_VPS13vps_extensionEv+0x1044
fffffff0086a79e8: adrp	x8, #-20566016
fffffff0086a79ec: add	x8, x8, #2730                   ; =2730
fffffff0086a79f0: stp	x8, x19, [sp, #24]
fffffff0086a79f4: mov	w8, #91
fffffff0086a79f8: stp	x8, x0, [sp, #8]
fffffff0086a79fc: str	x20, [sp]
fffffff0086a7a00: adrp	x0, #-21086208
fffffff0086a7a04: add	x0, x0, #2064                   ; =2064
fffffff0086a7a08: adrp	x1, #-8871936
fffffff0086a7a0c: ldr	x1, [x1, #1024]
fffffff0086a7a10: adrp	x3, #-20217856
fffffff0086a7a14: add	x3, x3, #3415                   ; =3415
fffffff0086a7a18: mov	w2, #0
fffffff0086a7a1c: bl	#607724	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7a20: mov	w20, #68
fffffff0086a7a24: movk	w20, #96, lsl #16
fffffff0086a7a28: add	w2, w20, #1988                  ; =1988
fffffff0086a7a2c: mov	x0, x19
fffffff0086a7a30: mov	w1, #1
fffffff0086a7a34: mov	w3, #1
fffffff0086a7a38: bl	#24860	 ; -> 0xfffffff0086adb54 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x41c
fffffff0086a7a3c: mov	x0, x19
fffffff0086a7a40: mov	w1, #1
fffffff0086a7a44: mov	w2, #68
fffffff0086a7a48: movk	w2, #96, lsl #16
fffffff0086a7a4c: mov	w3, #0
fffffff0086a7a50: bl	#24836	 ; -> 0xfffffff0086adb54 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x41c
fffffff0086a7a54: add	w2, w20, #956                   ; =956
fffffff0086a7a58: mov	x0, x19
fffffff0086a7a5c: mov	w1, #1
fffffff0086a7a60: mov	w3, #65536
fffffff0086a7a64: bl	#24816	 ; -> 0xfffffff0086adb54 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x41c
fffffff0086a7a68: mov	x0, x19
fffffff0086a7a6c: mov	w1, #1
fffffff0086a7a70: mov	w2, #68
fffffff0086a7a74: movk	w2, #96, lsl #16
fffffff0086a7a78: mov	w3, #16
fffffff0086a7a7c: bl	#24792	 ; -> 0xfffffff0086adb54 __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x41c
fffffff0086a7a80: mov	w0, #91
fffffff0086a7a84: mov	w1, #7
fffffff0086a7a88: bl	#-70156	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7a8c: cbz	w0, #132	 ; -> 0xfffffff0086a7b10 __ZN8HEVC_VPS13vps_extensionEv+0x1134
fffffff0086a7a90: mov	w0, #91
fffffff0086a7a94: bl	#-70096	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7a98: mov	x21, x0
fffffff0086a7a9c: bl	#414128	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7aa0: mov	x20, x0
fffffff0086a7aa4: mov	w0, #7
fffffff0086a7aa8: bl	#-70060	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a7aac: cbz	w21, #44	 ; -> 0xfffffff0086a7ad8 __ZN8HEVC_VPS13vps_extensionEv+0x10fc
fffffff0086a7ab0: stp	x19, xzr, [sp, #32]
fffffff0086a7ab4: adrp	x8, #-20566016
fffffff0086a7ab8: add	x8, x8, #2730                   ; =2730
fffffff0086a7abc: stp	x0, x8, [sp, #16]
fffffff0086a7ac0: mov	w8, #91
fffffff0086a7ac4: stp	x20, x8, [sp]
fffffff0086a7ac8: adrp	x0, #-20766720
fffffff0086a7acc: add	x0, x0, #1907                   ; =1907
fffffff0086a7ad0: bl	#607768	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7ad4: b	#60	 ; -> 0xfffffff0086a7b10 __ZN8HEVC_VPS13vps_extensionEv+0x1134
fffffff0086a7ad8: stp	x19, xzr, [sp, #32]
fffffff0086a7adc: adrp	x8, #-20566016
fffffff0086a7ae0: add	x8, x8, #2730                   ; =2730
fffffff0086a7ae4: stp	x0, x8, [sp, #16]
fffffff0086a7ae8: mov	w8, #91
fffffff0086a7aec: stp	x20, x8, [sp]
fffffff0086a7af0: adrp	x0, #-21086208
fffffff0086a7af4: add	x0, x0, #2064                   ; =2064
fffffff0086a7af8: adrp	x1, #-8871936
fffffff0086a7afc: ldr	x1, [x1, #1024]
fffffff0086a7b00: adrp	x3, #-20217856
fffffff0086a7b04: add	x3, x3, #3443                   ; =3443
fffffff0086a7b08: mov	w2, #0
fffffff0086a7b0c: bl	#607484	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7b10: mov	w0, #0
fffffff0086a7b14: ldp	x29, x30, [sp, #80]
fffffff0086a7b18: ldp	x20, x19, [sp, #64]
fffffff0086a7b1c: ldp	x22, x21, [sp, #48]
fffffff0086a7b20: add	sp, sp, #96                     ; =96
fffffff0086a7b24: retab
fffffff0086a7b28: hint	#34
fffffff0086a7b2c: pacibsp
fffffff0086a7b30: sub	sp, sp, #128                    ; =128
fffffff0086a7b34: stp	x24, x23, [sp, #64]
fffffff0086a7b38: stp	x22, x21, [sp, #80]
fffffff0086a7b3c: stp	x20, x19, [sp, #96]
fffffff0086a7b40: stp	x29, x30, [sp, #112]
fffffff0086a7b44: add	x29, sp, #112                   ; =112
fffffff0086a7b48: mov	x19, x0
fffffff0086a7b4c: mov	w0, #91
fffffff0086a7b50: mov	w1, #8
fffffff0086a7b54: bl	#-70360	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7b58: cbz	w0, #132	 ; -> 0xfffffff0086a7bdc __ZN8HEVC_VPS13vps_extensionEv+0x1200
fffffff0086a7b5c: mov	w0, #91
fffffff0086a7b60: bl	#-70300	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7b64: mov	x21, x0
fffffff0086a7b68: bl	#413924	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7b6c: mov	x20, x0
fffffff0086a7b70: mov	w0, #8
fffffff0086a7b74: bl	#-70264	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a7b78: cbz	w21, #44	 ; -> 0xfffffff0086a7ba4 __ZN8HEVC_VPS13vps_extensionEv+0x11c8
fffffff0086a7b7c: adrp	x8, #-20566016
fffffff0086a7b80: add	x8, x8, #2749                   ; =2749
fffffff0086a7b84: stp	x8, x19, [sp, #24]
fffffff0086a7b88: mov	w8, #91
fffffff0086a7b8c: stp	x8, x0, [sp, #8]
fffffff0086a7b90: str	x20, [sp]
fffffff0086a7b94: adrp	x0, #-20766720
fffffff0086a7b98: add	x0, x0, #1859                   ; =1859
fffffff0086a7b9c: bl	#607564	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7ba0: b	#60	 ; -> 0xfffffff0086a7bdc __ZN8HEVC_VPS13vps_extensionEv+0x1200
fffffff0086a7ba4: adrp	x8, #-20566016
fffffff0086a7ba8: add	x8, x8, #2749                   ; =2749
fffffff0086a7bac: stp	x8, x19, [sp, #24]
fffffff0086a7bb0: mov	w8, #91
fffffff0086a7bb4: stp	x8, x0, [sp, #8]
fffffff0086a7bb8: str	x20, [sp]
fffffff0086a7bbc: adrp	x0, #-21086208
fffffff0086a7bc0: add	x0, x0, #2064                   ; =2064
fffffff0086a7bc4: adrp	x1, #-8871936
fffffff0086a7bc8: ldr	x1, [x1, #1024]
fffffff0086a7bcc: adrp	x3, #-20217856
fffffff0086a7bd0: add	x3, x3, #3473                   ; =3473
fffffff0086a7bd4: mov	w2, #0
fffffff0086a7bd8: bl	#607280	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7bdc: mov	x0, x19
fffffff0086a7be0: mov	w1, #1
fffffff0086a7be4: mov	w2, #72
fffffff0086a7be8: movk	w2, #96, lsl #16
fffffff0086a7bec: bl	#24320	 ; -> 0xfffffff0086adaec __ZN7AVE_Reg4InitEP9IOServiceP11AVE_DevInfoji+0x3b4
fffffff0086a7bf0: mov	x21, x0
fffffff0086a7bf4: tst	w0, #0x2
fffffff0086a7bf8: csel	w20, w0, wzr, eq
fffffff0086a7bfc: mov	w0, #91
fffffff0086a7c00: mov	w1, #8
fffffff0086a7c04: bl	#-70536	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7c08: cbz	w0, #140	 ; -> 0xfffffff0086a7c94 __ZN8HEVC_VPS13vps_extensionEv+0x12b8
fffffff0086a7c0c: mov	w0, #91
fffffff0086a7c10: bl	#-70476	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7c14: mov	x23, x0
fffffff0086a7c18: bl	#413748	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7c1c: mov	x22, x0
fffffff0086a7c20: mov	w0, #8
fffffff0086a7c24: bl	#-70440	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a7c28: cbz	w23, #48	 ; -> 0xfffffff0086a7c58 __ZN8HEVC_VPS13vps_extensionEv+0x127c
fffffff0086a7c2c: stp	x21, x20, [sp, #40]
fffffff0086a7c30: adrp	x8, #-20566016
fffffff0086a7c34: add	x8, x8, #2749                   ; =2749
fffffff0086a7c38: stp	x8, x19, [sp, #24]
fffffff0086a7c3c: str	x0, [sp, #16]
fffffff0086a7c40: mov	w8, #91
fffffff0086a7c44: adrp	x0, #-20766720
fffffff0086a7c48: add	x0, x0, #1961                   ; =1961
fffffff0086a7c4c: stp	x22, x8, [sp]
fffffff0086a7c50: bl	#607384	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7c54: b	#64	 ; -> 0xfffffff0086a7c94 __ZN8HEVC_VPS13vps_extensionEv+0x12b8
fffffff0086a7c58: stp	x21, x20, [sp, #40]
fffffff0086a7c5c: adrp	x8, #-20566016
fffffff0086a7c60: add	x8, x8, #2749                   ; =2749
fffffff0086a7c64: stp	x8, x19, [sp, #24]
fffffff0086a7c68: mov	w8, #91
fffffff0086a7c6c: stp	x8, x0, [sp, #8]
fffffff0086a7c70: str	x22, [sp]
fffffff0086a7c74: adrp	x0, #-21086208
fffffff0086a7c78: add	x0, x0, #2064                   ; =2064
fffffff0086a7c7c: adrp	x1, #-8871936
fffffff0086a7c80: ldr	x1, [x1, #1024]
fffffff0086a7c84: adrp	x3, #-20217856
fffffff0086a7c88: add	x3, x3, #3501                   ; =3501
fffffff0086a7c8c: mov	w2, #0
fffffff0086a7c90: bl	#607096	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7c94: mov	x0, x20
fffffff0086a7c98: ldp	x29, x30, [sp, #112]
fffffff0086a7c9c: ldp	x20, x19, [sp, #96]
fffffff0086a7ca0: ldp	x22, x21, [sp, #80]
fffffff0086a7ca4: ldp	x24, x23, [sp, #64]
fffffff0086a7ca8: add	sp, sp, #128                    ; =128
fffffff0086a7cac: retab

00000000fffffff0086a7cb0 <__Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg>:
fffffff0086a7cb0: hint	#34
fffffff0086a7cb4: pacibsp
fffffff0086a7cb8: sub	sp, sp, #96                     ; =96
fffffff0086a7cbc: stp	x22, x21, [sp, #48]
fffffff0086a7cc0: stp	x20, x19, [sp, #64]
fffffff0086a7cc4: stp	x29, x30, [sp, #80]
fffffff0086a7cc8: add	x29, sp, #80                    ; =80
fffffff0086a7ccc: mov	x19, x0
fffffff0086a7cd0: mov	w0, #91
fffffff0086a7cd4: mov	w1, #8
fffffff0086a7cd8: bl	#-70748	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7cdc: cbz	w0, #132	 ; -> 0xfffffff0086a7d60 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0xb0
fffffff0086a7ce0: mov	w0, #91
fffffff0086a7ce4: bl	#-70688	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7ce8: mov	x21, x0
fffffff0086a7cec: bl	#413536	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7cf0: mov	x20, x0
fffffff0086a7cf4: mov	w0, #8
fffffff0086a7cf8: bl	#-70652	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a7cfc: cbz	w21, #44	 ; -> 0xfffffff0086a7d28 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x78
fffffff0086a7d00: adrp	x8, #-20566016
fffffff0086a7d04: add	x8, x8, #2772                   ; =2772
fffffff0086a7d08: stp	x8, x19, [sp, #24]
fffffff0086a7d0c: mov	w8, #91
fffffff0086a7d10: stp	x8, x0, [sp, #8]
fffffff0086a7d14: str	x20, [sp]
fffffff0086a7d18: adrp	x0, #-20766720
fffffff0086a7d1c: add	x0, x0, #1859                   ; =1859
fffffff0086a7d20: bl	#607176	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7d24: b	#60	 ; -> 0xfffffff0086a7d60 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0xb0
fffffff0086a7d28: adrp	x8, #-20566016
fffffff0086a7d2c: add	x8, x8, #2772                   ; =2772
fffffff0086a7d30: stp	x8, x19, [sp, #24]
fffffff0086a7d34: mov	w8, #91
fffffff0086a7d38: stp	x8, x0, [sp, #8]
fffffff0086a7d3c: str	x20, [sp]
fffffff0086a7d40: adrp	x0, #-21086208
fffffff0086a7d44: add	x0, x0, #2064                   ; =2064
fffffff0086a7d48: adrp	x1, #-8871936
fffffff0086a7d4c: ldr	x1, [x1, #1024]
fffffff0086a7d50: adrp	x3, #-20217856
fffffff0086a7d54: add	x3, x3, #3536                   ; =3536
fffffff0086a7d58: mov	w2, #0
fffffff0086a7d5c: bl	#606892	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7d60: mov	x0, x19
fffffff0086a7d64: mov	w1, #32768
fffffff0086a7d68: movk	w1, #55, lsl #16
fffffff0086a7d6c: mov	w2, #32
fffffff0086a7d70: movk	w2, #54, lsl #16
fffffff0086a7d74: mov	w3, #1
fffffff0086a7d78: bl	#-95604	 ; -> 0xfffffff008690804 __Z21AVE_IOP_GetCurrTime64P7AVE_Regjji
fffffff0086a7d7c: mov	x20, x0
fffffff0086a7d80: mov	w0, #91
fffffff0086a7d84: mov	w1, #8
fffffff0086a7d88: bl	#-70924	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7d8c: cbz	w0, #132	 ; -> 0xfffffff0086a7e10 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x160
fffffff0086a7d90: mov	w0, #91
fffffff0086a7d94: bl	#-70864	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a7d98: mov	x22, x0
fffffff0086a7d9c: bl	#413360	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a7da0: mov	x21, x0
fffffff0086a7da4: mov	w0, #8
fffffff0086a7da8: bl	#-70828	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a7dac: cbz	w22, #44	 ; -> 0xfffffff0086a7dd8 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x128
fffffff0086a7db0: stp	x19, x20, [sp, #32]
fffffff0086a7db4: adrp	x8, #-20566016
fffffff0086a7db8: add	x8, x8, #2772                   ; =2772
fffffff0086a7dbc: stp	x0, x8, [sp, #16]
fffffff0086a7dc0: mov	w8, #91
fffffff0086a7dc4: stp	x21, x8, [sp]
fffffff0086a7dc8: adrp	x0, #-20766720
fffffff0086a7dcc: add	x0, x0, #2022                   ; =2022
fffffff0086a7dd0: bl	#607000	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a7dd4: b	#60	 ; -> 0xfffffff0086a7e10 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x160
fffffff0086a7dd8: stp	x19, x20, [sp, #32]
fffffff0086a7ddc: adrp	x8, #-20566016
fffffff0086a7de0: add	x8, x8, #2772                   ; =2772
fffffff0086a7de4: stp	x0, x8, [sp, #16]
fffffff0086a7de8: mov	w8, #91
fffffff0086a7dec: stp	x21, x8, [sp]
fffffff0086a7df0: adrp	x0, #-21086208
fffffff0086a7df4: add	x0, x0, #2064                   ; =2064
fffffff0086a7df8: adrp	x1, #-8871936
fffffff0086a7dfc: ldr	x1, [x1, #1024]
fffffff0086a7e00: adrp	x3, #-20217856
fffffff0086a7e04: add	x3, x3, #3564                   ; =3564
fffffff0086a7e08: mov	w2, #0
fffffff0086a7e0c: bl	#606716	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a7e10: mov	x0, x20
fffffff0086a7e14: ldp	x29, x30, [sp, #80]
fffffff0086a7e18: ldp	x20, x19, [sp, #64]
fffffff0086a7e1c: ldp	x22, x21, [sp, #48]
fffffff0086a7e20: add	sp, sp, #96                     ; =96
fffffff0086a7e24: retab
fffffff0086a7e28: hint	#34
fffffff0086a7e2c: ldr	w9, [x0], #8
fffffff0086a7e30: cmp	w9, #1                          ; =1
fffffff0086a7e34: b.lt	#88	 ; -> 0xfffffff0086a7e8c __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1dc
fffffff0086a7e38: mov	w10, #0
fffffff0086a7e3c: mov	w11, #1
fffffff0086a7e40: sub	w12, w11, #1                    ; =1
fffffff0086a7e44: add	x8, x0, x12, lsl #5
fffffff0086a7e48: eor	x16, x0, x8
fffffff0086a7e4c: tst	x16, #0xffc0000000000000
fffffff0086a7e50: b.eq	#8	 ; -> 0xfffffff0086a7e58 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1a8
fffffff0086a7e54: movk	x8, #51362, lsl #48
fffffff0086a7e58: ldr	w12, [x8, #4]
fffffff0086a7e5c: cmp	w1, w12
fffffff0086a7e60: b.ne	#24	 ; -> 0xfffffff0086a7e78 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1c8
fffffff0086a7e64: ldr	x12, [x8, #8]
fffffff0086a7e68: cmp	x2, x12
fffffff0086a7e6c: ccmp	w11, w9, #0, le
fffffff0086a7e70: b.ge	#32	 ; -> 0xfffffff0086a7e90 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1e0
fffffff0086a7e74: b	#12	 ; -> 0xfffffff0086a7e80 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1d0
fffffff0086a7e78: cmp	w11, w9
fffffff0086a7e7c: b.ge	#20	 ; -> 0xfffffff0086a7e90 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x1e0
fffffff0086a7e80: add	w10, w10, #1                    ; =1
fffffff0086a7e84: add	w11, w11, #1                    ; =1
fffffff0086a7e88: b	#-72	 ; -> 0xfffffff0086a7e40 __Z24AVE_IOP_GetCurrTime_ErosP7AVE_Reg+0x190
fffffff0086a7e8c: mov	x8, #0
fffffff0086a7e90: mov	x0, x8
fffffff0086a7e94: ret

00000000fffffff0086a7e98 <__Z27AVE_DevCap_Throughput_PrintPK24_S_AVE_DevCap_ThroughputjiPKci>:
fffffff0086a7e98: hint	#34
fffffff0086a7e9c: pacibsp
fffffff0086a7ea0: sub	sp, sp, #224                    ; =224
fffffff0086a7ea4: stp	x28, x27, [sp, #128]
fffffff0086a7ea8: stp	x26, x25, [sp, #144]
fffffff0086a7eac: stp	x24, x23, [sp, #160]
fffffff0086a7eb0: stp	x22, x21, [sp, #176]
fffffff0086a7eb4: stp	x20, x19, [sp, #192]
fffffff0086a7eb8: stp	x29, x30, [sp, #208]
fffffff0086a7ebc: add	x29, sp, #208                   ; =208
fffffff0086a7ec0: mov	x22, x4
fffffff0086a7ec4: mov	x23, x3
fffffff0086a7ec8: mov	x19, x2
fffffff0086a7ecc: mov	x20, x1
fffffff0086a7ed0: mov	x21, x0
fffffff0086a7ed4: adrp	x8, #-8871936
fffffff0086a7ed8: ldr	x8, [x8, #1016]
fffffff0086a7edc: ldr	x8, [x8]
fffffff0086a7ee0: stur	x8, [x29, #-88]
fffffff0086a7ee4: movi	v0.2d, #0000000000000000
fffffff0086a7ee8: stp	q0, q0, [sp, #80]
fffffff0086a7eec: mov	x0, x1
fffffff0086a7ef0: mov	x1, x2
fffffff0086a7ef4: bl	#-71288	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a7ef8: cbz	w0, #120	 ; -> 0xfffffff0086a7f70 __Z27AVE_DevCap_Throughput_PrintPK24_S_AVE_DevCap_ThroughputjiPKci+0xd8
fffffff0086a7efc: add	x2, sp, #80                     ; =80
fffffff0086a7f00: mov	x0, x23
fffffff0086a7f04: mov	x1, x22
fffffff0086a7f08: mov	w3, #32
fffffff0086a7f0c: bl	#-1239960	 ; -> 0xfffffff008579374 _AVE_ComposePosStr
fffffff0086a7f10: mov	x0, x20
fffffff0086a7f14: mov	x1, x19
