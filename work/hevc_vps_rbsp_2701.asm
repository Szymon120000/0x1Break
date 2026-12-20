00000000fffffff0086a59ec <__ZN8HEVC_VPS24video_parameter_set_rbspEv>:
fffffff0086a59ec: hint	#34
fffffff0086a59f0: pacibsp
fffffff0086a59f4: sub	sp, sp, #144                    ; =144
fffffff0086a59f8: stp	x24, x23, [sp, #80]
fffffff0086a59fc: stp	x22, x21, [sp, #96]
fffffff0086a5a00: stp	x20, x19, [sp, #112]
fffffff0086a5a04: stp	x29, x30, [sp, #128]
fffffff0086a5a08: add	x29, sp, #128                   ; =128
fffffff0086a5a0c: mov	x19, x0
fffffff0086a5a10: ldr	x0, [x0, #16]
fffffff0086a5a14: bl	#400288	 ; -> 0xfffffff0087075b4 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x19c
fffffff0086a5a18: ldr	x3, [x19, #16]
fffffff0086a5a1c: mov	w0, #32
fffffff0086a5a20: mov	w1, #0
fffffff0086a5a24: mov	w2, #1
fffffff0086a5a28: bl	#574852	 ; -> 0xfffffff008731fac AppleAVE2Driver::AppleAVE2Driver+0x38
fffffff0086a5a2c: cbz	w0, #112	 ; -> 0xfffffff0086a5a9c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb0
fffffff0086a5a30: mov	x20, x0
fffffff0086a5a34: mov	w0, #193
fffffff0086a5a38: mov	w1, #4
fffffff0086a5a3c: bl	#-61888	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a5a40: cbz	w0, #416	 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
fffffff0086a5a44: mov	w0, #193
fffffff0086a5a48: bl	#-61828	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a5a4c: mov	x21, x0
fffffff0086a5a50: bl	#422396	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a5a54: mov	x19, x0
fffffff0086a5a58: mov	w0, #4
fffffff0086a5a5c: bl	#-61792	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a5a60: cbz	w21, #308	 ; -> 0xfffffff0086a5b94 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1a8
fffffff0086a5a64: mov	w8, #969
fffffff0086a5a68: adrp	x9, #-20557824
fffffff0086a5a6c: add	x9, x9, #2676                   ; =2676
fffffff0086a5a70: stp	x8, x20, [sp, #40]
fffffff0086a5a74: adrp	x8, #-20557824
fffffff0086a5a78: add	x8, x8, #2701                   ; =2701
fffffff0086a5a7c: stp	x8, x9, [sp, #24]
fffffff0086a5a80: str	x0, [sp, #16]
fffffff0086a5a84: mov	w8, #193
fffffff0086a5a88: adrp	x0, #-20557824
fffffff0086a5a8c: add	x0, x0, #2452                   ; =2452
fffffff0086a5a90: stp	x19, x8, [sp]
fffffff0086a5a94: bl	#616020	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a5a98: b	#328	 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
fffffff0086a5a9c: ldr	x8, [x19]
fffffff0086a5aa0: ldr	w9, [x8, #8]
fffffff0086a5aa4: cmp	w9, #6                          ; =6
fffffff0086a5aa8: b.hi	#1192	 ; -> 0xfffffff0086a5f50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x564
fffffff0086a5aac: ldr	x0, [x19, #16]
fffffff0086a5ab0: ldrsb	w1, [x8]
fffffff0086a5ab4: mov	w2, #4
fffffff0086a5ab8: bl	#400984	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5abc: cbnz	w0, #-140	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5ac0: ldr	x0, [x19, #16]
fffffff0086a5ac4: ldr	x8, [x19]
fffffff0086a5ac8: ldrb	w8, [x8, #1]
fffffff0086a5acc: and	w1, w8, #0x1
fffffff0086a5ad0: bl	#400300	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5ad4: cbnz	w0, #-164	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5ad8: ldr	x0, [x19, #16]
fffffff0086a5adc: ldr	x8, [x19]
fffffff0086a5ae0: ldrb	w8, [x8, #2]
fffffff0086a5ae4: and	w1, w8, #0x1
fffffff0086a5ae8: bl	#400276	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5aec: cbnz	w0, #-188	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5af0: ldr	x0, [x19, #16]
fffffff0086a5af4: ldr	x8, [x19]
fffffff0086a5af8: ldr	w1, [x8, #4]
fffffff0086a5afc: mov	w2, #6
fffffff0086a5b00: bl	#400912	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5b04: cbnz	w0, #-212	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b08: ldr	x0, [x19, #16]
fffffff0086a5b0c: ldr	x8, [x19]
fffffff0086a5b10: ldr	w1, [x8, #8]
fffffff0086a5b14: mov	w2, #3
fffffff0086a5b18: bl	#400888	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5b1c: cbnz	w0, #-236	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b20: ldr	x0, [x19, #16]
fffffff0086a5b24: ldr	x8, [x19]
fffffff0086a5b28: ldrb	w8, [x8, #12]
fffffff0086a5b2c: and	w1, w8, #0x1
fffffff0086a5b30: bl	#400204	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5b34: cbnz	w0, #-260	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b38: ldr	x0, [x19, #16]
fffffff0086a5b3c: mov	w1, #1
fffffff0086a5b40: mov	w2, #16
fffffff0086a5b44: bl	#400716	 ; -> 0xfffffff008707890 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x478
fffffff0086a5b48: cbnz	w0, #-280	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b4c: ldr	x8, [x19]
fffffff0086a5b50: ldr	w2, [x8, #8]
fffffff0086a5b54: ldr	x3, [x19, #16]
fffffff0086a5b58: add	x0, x8, #16                     ; =16
fffffff0086a5b5c: mov	w1, #1
fffffff0086a5b60: bl	#574660	 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
fffffff0086a5b64: cbnz	w0, #-308	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b68: ldr	x0, [x19, #16]
fffffff0086a5b6c: ldr	x8, [x19]
fffffff0086a5b70: ldrb	w8, [x8, #3868]
fffffff0086a5b74: and	w1, w8, #0x1
fffffff0086a5b78: bl	#400132	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5b7c: cbnz	w0, #-332	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5b80: ldr	x8, [x19]
fffffff0086a5b84: ldrb	w9, [x8, #3868]
fffffff0086a5b88: tbz	w9, #0, #116	 ; -> 0xfffffff0086a5bfc __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x210
fffffff0086a5b8c: mov	w21, #0
fffffff0086a5b90: b	#112	 ; -> 0xfffffff0086a5c00 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x214
fffffff0086a5b94: mov	x8, x20
fffffff0086a5b98: str	x8, [sp, #48]
fffffff0086a5b9c: mov	w8, #969
fffffff0086a5ba0: adrp	x9, #-20557824
fffffff0086a5ba4: add	x9, x9, #2676                   ; =2676
fffffff0086a5ba8: stp	x9, x8, [sp, #32]
fffffff0086a5bac: adrp	x8, #-20557824
fffffff0086a5bb0: add	x8, x8, #2701                   ; =2701
fffffff0086a5bb4: stp	x0, x8, [sp, #16]
fffffff0086a5bb8: mov	w8, #193
fffffff0086a5bbc: stp	x19, x8, [sp]
fffffff0086a5bc0: adrp	x0, #-21078016
fffffff0086a5bc4: add	x0, x0, #2064                   ; =2064
fffffff0086a5bc8: adrp	x1, #-8863744
fffffff0086a5bcc: ldr	x1, [x1, #1024]
fffffff0086a5bd0: adrp	x3, #-20209664
fffffff0086a5bd4: add	x3, x3, #3259                   ; =3259
fffffff0086a5bd8: mov	w2, #0
fffffff0086a5bdc: bl	#615468	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a5be0: mov	x0, x20
fffffff0086a5be4: ldp	x29, x30, [sp, #128]
fffffff0086a5be8: ldp	x20, x19, [sp, #112]
fffffff0086a5bec: ldp	x22, x21, [sp, #96]
fffffff0086a5bf0: ldp	x24, x23, [sp, #80]
fffffff0086a5bf4: add	sp, sp, #144                    ; =144
fffffff0086a5bf8: retab
fffffff0086a5bfc: ldr	w21, [x8, #8]
fffffff0086a5c00: ldr	x0, [x19, #16]
fffffff0086a5c04: add	x8, x8, #3872                   ; =3872
fffffff0086a5c08: ubfiz	x9, x21, #2, #32
fffffff0086a5c0c: cmp	x9, w9, sxtw
fffffff0086a5c10: add	x10, x8, w9, sxtw
fffffff0086a5c14: add	x16, x8, x9
fffffff0086a5c18: movk	x16, #11181, lsl #48
fffffff0086a5c1c: csel	x10, x10, x16, eq
fffffff0086a5c20: ldr	w1, [x10]
fffffff0086a5c24: bl	#400684	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5c28: cbnz	w0, #-504	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5c2c: mov	w21, w21
fffffff0086a5c30: ldr	x0, [x19, #16]
fffffff0086a5c34: ldr	x8, [x19]
fffffff0086a5c38: add	x8, x8, #3900                   ; =3900
fffffff0086a5c3c: lsl	x22, x21, #2
fffffff0086a5c40: cmp	x22, w22, sxtw
fffffff0086a5c44: add	x9, x8, w22, sxtw
fffffff0086a5c48: add	x16, x8, x22
fffffff0086a5c4c: movk	x16, #11181, lsl #48
fffffff0086a5c50: csel	x9, x9, x16, eq
fffffff0086a5c54: ldr	w1, [x9]
fffffff0086a5c58: bl	#400632	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5c5c: cbnz	w0, #-556	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5c60: ldr	x0, [x19, #16]
fffffff0086a5c64: ldr	x8, [x19]
fffffff0086a5c68: add	x8, x8, #3928                   ; =3928
fffffff0086a5c6c: cmp	x22, w22, sxtw
fffffff0086a5c70: add	x9, x8, w22, sxtw
fffffff0086a5c74: add	x16, x8, x22
fffffff0086a5c78: movk	x16, #11181, lsl #48
fffffff0086a5c7c: csel	x9, x9, x16, eq
fffffff0086a5c80: ldr	w1, [x9]
fffffff0086a5c84: bl	#400588	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5c88: cbnz	w0, #-600	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5c8c: add	w21, w21, #1                    ; =1
fffffff0086a5c90: ldr	x8, [x19]
fffffff0086a5c94: ldr	w9, [x8, #8]
fffffff0086a5c98: cmp	w21, w9
fffffff0086a5c9c: b.ls	#-156	 ; -> 0xfffffff0086a5c00 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x214
fffffff0086a5ca0: ldr	x0, [x19, #16]
fffffff0086a5ca4: ldr	w1, [x8, #3956]
fffffff0086a5ca8: mov	w2, #6
fffffff0086a5cac: bl	#400484	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5cb0: cbnz	w0, #-640	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5cb4: ldr	x0, [x19, #16]
fffffff0086a5cb8: ldr	x8, [x19]
fffffff0086a5cbc: ldr	w1, [x8, #3960]
fffffff0086a5cc0: bl	#400528	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5cc4: cbnz	w0, #-660	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5cc8: ldr	x8, [x19]
fffffff0086a5ccc: ldr	w9, [x8, #3956]
fffffff0086a5cd0: cmp	w9, #62                         ; =62
fffffff0086a5cd4: b.hi	#636	 ; -> 0xfffffff0086a5f50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x564
fffffff0086a5cd8: ldr	w9, [x8, #3960]
fffffff0086a5cdc: cbz	w9, #96	 ; -> 0xfffffff0086a5d3c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x350
fffffff0086a5ce0: mov	w9, #1
fffffff0086a5ce4: mov	w21, #0
fffffff0086a5ce8: mov	w22, w9
fffffff0086a5cec: ldr	x0, [x19, #16]
fffffff0086a5cf0: add	x8, x8, #3964                   ; =3964
fffffff0086a5cf4: add	x9, x8, x22, lsl #6
fffffff0086a5cf8: eor	x16, x8, x9
fffffff0086a5cfc: tst	x16, #0xffc0000000000000
fffffff0086a5d00: b.eq	#8	 ; -> 0xfffffff0086a5d08 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x31c
fffffff0086a5d04: movk	x9, #51362, lsl #48
fffffff0086a5d08: ldrb	w8, [x9, w21, uxtw]
fffffff0086a5d0c: and	w1, w8, #0x1
fffffff0086a5d10: bl	#399724	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5d14: cbnz	w0, #-740	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5d18: add	w21, w21, #1                    ; =1
fffffff0086a5d1c: ldr	x8, [x19]
fffffff0086a5d20: ldr	w9, [x8, #3956]
fffffff0086a5d24: cmp	w21, w9
fffffff0086a5d28: b.ls	#-60	 ; -> 0xfffffff0086a5cec __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x300
fffffff0086a5d2c: add	w9, w22, #1                     ; =1
fffffff0086a5d30: ldr	w10, [x8, #3960]
fffffff0086a5d34: cmp	w9, w10
fffffff0086a5d38: b.ls	#-84	 ; -> 0xfffffff0086a5ce4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x2f8
fffffff0086a5d3c: ldr	x0, [x19, #16]
fffffff0086a5d40: mov	w9, #4988
fffffff0086a5d44: add	x8, x8, x9
fffffff0086a5d48: ldrb	w8, [x8]
fffffff0086a5d4c: and	w1, w8, #0x1
fffffff0086a5d50: bl	#399660	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5d54: cbnz	w0, #-804	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5d58: ldr	x8, [x19]
fffffff0086a5d5c: mov	w9, #4988
fffffff0086a5d60: add	x9, x8, x9
fffffff0086a5d64: ldrb	w9, [x9]
fffffff0086a5d68: tbz	w9, #0, #232	 ; -> 0xfffffff0086a5e50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x464
fffffff0086a5d6c: ldr	x0, [x19, #16]
fffffff0086a5d70: ldr	w1, [x8, #4992]
fffffff0086a5d74: mov	w2, #32
fffffff0086a5d78: bl	#400280	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5d7c: cbnz	w0, #-844	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5d80: ldr	x0, [x19, #16]
fffffff0086a5d84: ldr	x8, [x19]
fffffff0086a5d88: ldr	w1, [x8, #4996]
fffffff0086a5d8c: mov	w2, #32
fffffff0086a5d90: bl	#400256	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a5d94: cbnz	w0, #-868	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5d98: ldr	x0, [x19, #16]
fffffff0086a5d9c: ldr	x8, [x19]
fffffff0086a5da0: mov	w9, #5000
fffffff0086a5da4: add	x8, x8, x9
fffffff0086a5da8: ldrb	w8, [x8]
fffffff0086a5dac: and	w1, w8, #0x1
fffffff0086a5db0: bl	#399564	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5db4: cbnz	w0, #-900	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5db8: ldr	x8, [x19]
fffffff0086a5dbc: mov	w9, #5000
fffffff0086a5dc0: add	x9, x8, x9
fffffff0086a5dc4: ldrb	w9, [x9]
fffffff0086a5dc8: tbz	w9, #0, #24	 ; -> 0xfffffff0086a5de0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x3f4
fffffff0086a5dcc: ldr	x0, [x19, #16]
fffffff0086a5dd0: ldr	w1, [x8, #5004]
fffffff0086a5dd4: bl	#400252	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5dd8: cbnz	w0, #-936	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5ddc: ldr	x8, [x19]
fffffff0086a5de0: ldr	x0, [x19, #16]
fffffff0086a5de4: ldr	w1, [x8, #5008]
fffffff0086a5de8: bl	#400232	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5dec: cbnz	w0, #-956	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5df0: ldr	x8, [x19]
fffffff0086a5df4: ldr	w9, [x8, #5008]
fffffff0086a5df8: cbz	w9, #88	 ; -> 0xfffffff0086a5e50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x464
fffffff0086a5dfc: mov	x21, #0
fffffff0086a5e00: mov	w22, #5012
fffffff0086a5e04: mov	w23, #5076
fffffff0086a5e08: ldr	x0, [x19, #16]
fffffff0086a5e0c: add	x8, x8, x22
fffffff0086a5e10: ldr	w1, [x8, x21, lsl #2]
fffffff0086a5e14: bl	#400188	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a5e18: cbnz	w0, #-1000	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5e1c: cbz	x21, #32	 ; -> 0xfffffff0086a5e3c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x450
fffffff0086a5e20: ldr	x0, [x19, #16]
fffffff0086a5e24: ldr	x8, [x19]
fffffff0086a5e28: add	x8, x8, x23
fffffff0086a5e2c: ldrb	w8, [x8, x21]
fffffff0086a5e30: and	w1, w8, #0x1
fffffff0086a5e34: bl	#399432	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5e38: cbnz	w0, #-1032	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5e3c: add	x21, x21, #1                    ; =1
fffffff0086a5e40: ldr	x8, [x19]
fffffff0086a5e44: ldr	w9, [x8, #5008]
fffffff0086a5e48: cmp	x21, x9
fffffff0086a5e4c: b.lo	#-68	 ; -> 0xfffffff0086a5e08 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x41c
fffffff0086a5e50: ldr	x0, [x19, #16]
fffffff0086a5e54: mov	w9, #5092
fffffff0086a5e58: add	x8, x8, x9
fffffff0086a5e5c: ldrb	w8, [x8]
fffffff0086a5e60: and	w1, w8, #0x1
fffffff0086a5e64: bl	#399384	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5e68: cbnz	w0, #-1080	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5e6c: ldr	x8, [x19]
fffffff0086a5e70: mov	w9, #5092
fffffff0086a5e74: add	x8, x8, x9
fffffff0086a5e78: ldrb	w8, [x8]
fffffff0086a5e7c: tbz	w8, #0, #44	 ; -> 0xfffffff0086a5ea8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x4bc
fffffff0086a5e80: ldr	x0, [x19, #16]
fffffff0086a5e84: bl	#400816	 ; -> 0xfffffff008707c34 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x81c
fffffff0086a5e88: cbnz	w0, #-1112	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5e8c: mov	x0, x19
fffffff0086a5e90: bl	#2892	 ; -> 0xfffffff0086a69dc __ZN8HEVC_VPS13vps_extensionEv
fffffff0086a5e94: cbnz	w0, #-1124	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5e98: ldr	x0, [x19, #16]
fffffff0086a5e9c: mov	w1, #0
fffffff0086a5ea0: bl	#399324	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a5ea4: cbnz	w0, #-1140	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5ea8: ldr	x0, [x19, #16]
fffffff0086a5eac: bl	#400600	 ; -> 0xfffffff008707b84 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x76c
fffffff0086a5eb0: cbnz	w0, #-1152	 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
fffffff0086a5eb4: ldr	x8, [x19, #16]
fffffff0086a5eb8: ldr	w8, [x8, #12]
fffffff0086a5ebc: add	w8, w8, #32                     ; =32
fffffff0086a5ec0: ldr	x9, [x19]
fffffff0086a5ec4: str	w8, [x9, #10952]
fffffff0086a5ec8: mov	w0, #193
fffffff0086a5ecc: mov	w1, #7
fffffff0086a5ed0: bl	#-63060	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a5ed4: cbz	w0, #116	 ; -> 0xfffffff0086a5f48 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x55c
fffffff0086a5ed8: mov	w0, #193
fffffff0086a5edc: bl	#-63000	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a5ee0: mov	x21, x0
fffffff0086a5ee4: bl	#421224	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a5ee8: mov	x20, x0
fffffff0086a5eec: mov	w0, #7
fffffff0086a5ef0: bl	#-62964	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a5ef4: ldr	x8, [x19, #16]
fffffff0086a5ef8: ldr	w8, [x8, #8]
fffffff0086a5efc: adds	w9, w8, #7                      ; =7
fffffff0086a5f00: add	w10, w8, #14                    ; =14
fffffff0086a5f04: csel	w9, w10, w9, lt
fffffff0086a5f08: asr	w9, w9, #3
fffffff0086a5f0c: cbz	w21, #76	 ; -> 0xfffffff0086a5f58 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x56c
fffffff0086a5f10: stp	x8, x9, [sp, #56]
fffffff0086a5f14: mov	w8, #964
fffffff0086a5f18: adrp	x9, #-20557824
fffffff0086a5f1c: add	x9, x9, #2676                   ; =2676
fffffff0086a5f20: stp	x8, x19, [sp, #40]
fffffff0086a5f24: adrp	x8, #-20557824
fffffff0086a5f28: add	x8, x8, #2701                   ; =2701
fffffff0086a5f2c: stp	x8, x9, [sp, #24]
fffffff0086a5f30: str	x0, [sp, #16]
fffffff0086a5f34: mov	w8, #193
fffffff0086a5f38: adrp	x0, #-20557824
fffffff0086a5f3c: add	x0, x0, #2627                   ; =2627
fffffff0086a5f40: stp	x20, x8, [sp]
fffffff0086a5f44: bl	#614820	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a5f48: mov	w20, #0
fffffff0086a5f4c: b	#-876	 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
fffffff0086a5f50: mov	w20, #-1001
fffffff0086a5f54: b	#-1312	 ; -> 0xfffffff0086a5a34 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x48
fffffff0086a5f58: stp	x8, x9, [sp, #56]
fffffff0086a5f5c: mov	w8, #964
fffffff0086a5f60: adrp	x9, #-20557824
fffffff0086a5f64: add	x9, x9, #2676                   ; =2676
fffffff0086a5f68: stp	x8, x19, [sp, #40]
fffffff0086a5f6c: adrp	x8, #-20557824
fffffff0086a5f70: add	x8, x8, #2701                   ; =2701
fffffff0086a5f74: stp	x8, x9, [sp, #24]
fffffff0086a5f78: mov	w8, #193
fffffff0086a5f7c: stp	x8, x0, [sp, #8]
fffffff0086a5f80: str	x20, [sp]
fffffff0086a5f84: adrp	x0, #-21078016
fffffff0086a5f88: add	x0, x0, #2064                   ; =2064
fffffff0086a5f8c: adrp	x1, #-8863744
fffffff0086a5f90: ldr	x1, [x1, #1024]
fffffff0086a5f94: adrp	x3, #-20209664
fffffff0086a5f98: add	x3, x3, #3211                   ; =3211
fffffff0086a5f9c: mov	w2, #0
fffffff0086a5fa0: bl	#614504	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a5fa4: mov	w20, #0
fffffff0086a5fa8: b	#-968	 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
fffffff0086a5fac: hint	#34
fffffff0086a5fb0: pacibsp
fffffff0086a5fb4: stp	x28, x27, [sp, #-96]!
fffffff0086a5fb8: stp	x26, x25, [sp, #16]
fffffff0086a5fbc: stp	x24, x23, [sp, #32]
fffffff0086a5fc0: stp	x22, x21, [sp, #48]
fffffff0086a5fc4: stp	x20, x19, [sp, #64]
fffffff0086a5fc8: stp	x29, x30, [sp, #80]
fffffff0086a5fcc: add	x29, sp, #80                    ; =80
fffffff0086a5fd0: mov	w9, #8912
fffffff0086a5fd4: adrp	x17, #-8863744
fffffff0086a5fd8: add	x17, x17, #1136                 ; =1136
fffffff0086a5fdc: ldr	x16, [x17]
fffffff0086a5fe0: blraa	x16, x17
fffffff0086a5fe4: sub	sp, sp, #2, lsl #12             ; =8192
fffffff0086a5fe8: sub	sp, sp, #720                    ; =720
fffffff0086a5fec: mov	x21, x2
fffffff0086a5ff0: mov	x19, x1
fffffff0086a5ff4: mov	x20, x0
fffffff0086a5ff8: adrp	x8, #-8863744
fffffff0086a5ffc: ldr	x8, [x8, #1016]
fffffff0086a6000: ldr	x8, [x8]
fffffff0086a6004: stur	x8, [x29, #-96]
fffffff0086a6008: movi	v0.2d, #0000000000000000
fffffff0086a600c: str	q0, [sp, #8880]
fffffff0086a6010: str	q0, [sp, #8864]
fffffff0086a6014: str	q0, [sp, #8848]
fffffff0086a6018: str	q0, [sp, #8832]
fffffff0086a601c: str	q0, [sp, #8816]
fffffff0086a6020: str	q0, [sp, #8800]
fffffff0086a6024: str	q0, [sp, #8784]
fffffff0086a6028: str	q0, [sp, #8768]
fffffff0086a602c: str	q0, [sp, #8752]
fffffff0086a6030: str	q0, [sp, #8736]
fffffff0086a6034: str	q0, [sp, #8720]
fffffff0086a6038: str	q0, [sp, #8704]
fffffff0086a603c: str	q0, [sp, #8688]
fffffff0086a6040: str	q0, [sp, #8672]
fffffff0086a6044: str	q0, [sp, #8656]
fffffff0086a6048: str	q0, [sp, #8640]
fffffff0086a604c: str	q0, [sp, #8624]
fffffff0086a6050: str	q0, [sp, #8608]
fffffff0086a6054: str	q0, [sp, #8592]
fffffff0086a6058: str	q0, [sp, #8576]
fffffff0086a605c: str	q0, [sp, #8560]
fffffff0086a6060: str	q0, [sp, #8544]
fffffff0086a6064: str	q0, [sp, #8528]
fffffff0086a6068: str	q0, [sp, #8512]
fffffff0086a606c: str	q0, [sp, #8496]
fffffff0086a6070: str	q0, [sp, #8480]
fffffff0086a6074: str	q0, [sp, #8464]
fffffff0086a6078: str	q0, [sp, #8448]
fffffff0086a607c: str	q0, [sp, #8432]
fffffff0086a6080: str	q0, [sp, #8416]
fffffff0086a6084: str	q0, [sp, #8400]
fffffff0086a6088: str	q0, [sp, #8384]
fffffff0086a608c: add	x0, sp, #1, lsl #12             ; =4096
fffffff0086a6090: add	x0, x0, #192                    ; =192
fffffff0086a6094: mov	w1, #4096
fffffff0086a6098: bl	#614320	 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
fffffff0086a609c: movi	v0.2d, #0000000000000000
fffffff0086a60a0: str	q0, [sp, #4272]
fffffff0086a60a4: str	q0, [sp, #4256]
fffffff0086a60a8: str	q0, [sp, #4240]
fffffff0086a60ac: str	q0, [sp, #4224]
fffffff0086a60b0: str	q0, [sp, #4208]
fffffff0086a60b4: str	q0, [sp, #4192]
fffffff0086a60b8: str	q0, [sp, #4176]
fffffff0086a60bc: str	q0, [sp, #4160]
fffffff0086a60c0: add	x0, sp, #64                     ; =64
fffffff0086a60c4: mov	w1, #4096
fffffff0086a60c8: bl	#614272	 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
fffffff0086a60cc: ldr	x22, [x20]
fffffff0086a60d0: ldr	w8, [x22, #4]
fffffff0086a60d4: cmp	w8, #63                         ; =63
fffffff0086a60d8: b.hi	#1180	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a60dc: mov	x9, #0
fffffff0086a60e0: mov	w10, #6208
fffffff0086a60e4: add	x10, x22, x10
fffffff0086a60e8: add	x11, sp, #2, lsl #12            ; =8192
fffffff0086a60ec: add	x11, x11, #192                  ; =192
fffffff0086a60f0: mov	w12, #1
fffffff0086a60f4: mov	w14, #0
fffffff0086a60f8: and	x13, x9, #0xff
fffffff0086a60fc: ldr	x15, [x10, x13, lsl #3]
fffffff0086a6100: ldr	x16, [x11, x13, lsl #3]
fffffff0086a6104: lsl	x17, x12, x14
fffffff0086a6108: orr	x0, x16, x17
fffffff0086a610c: bic	x16, x16, x17
fffffff0086a6110: tst	x15, x17
fffffff0086a6114: csel	x16, x16, x0, eq
fffffff0086a6118: str	x16, [x11, x13, lsl #3]
fffffff0086a611c: cbz	w13, #48	 ; -> 0xfffffff0086a614c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x760
fffffff0086a6120: mov	x0, #0
fffffff0086a6124: lsr	x1, x15, x0
fffffff0086a6128: tbz	w1, #0, #24	 ; -> 0xfffffff0086a6140 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x754
fffffff0086a612c: ldr	x1, [x11, x0, lsl #3]
fffffff0086a6130: tst	x1, x17
fffffff0086a6134: b.eq	#12	 ; -> 0xfffffff0086a6140 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x754
fffffff0086a6138: orr	x16, x16, x17
fffffff0086a613c: str	x16, [x11, x13, lsl #3]
fffffff0086a6140: add	x0, x0, #1                      ; =1
fffffff0086a6144: cmp	x9, x0
fffffff0086a6148: b.ne	#-36	 ; -> 0xfffffff0086a6124 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x738
fffffff0086a614c: cmp	w14, w8
fffffff0086a6150: add	w14, w14, #1                    ; =1
fffffff0086a6154: b.lo	#-80	 ; -> 0xfffffff0086a6104 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x718
fffffff0086a6158: add	x9, x9, #1                      ; =1
fffffff0086a615c: cmp	w13, w8
fffffff0086a6160: b.lo	#-108	 ; -> 0xfffffff0086a60f4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x708
fffffff0086a6164: mov	w0, #0
fffffff0086a6168: mov	w9, #6139
fffffff0086a616c: mov	w10, #6208
fffffff0086a6170: mov	w11, #1
fffffff0086a6174: add	x12, sp, #2, lsl #12            ; =8192
fffffff0086a6178: add	x12, x12, #192                  ; =192
fffffff0086a617c: add	x13, sp, #1, lsl #12            ; =4096
fffffff0086a6180: add	x13, x13, #128                  ; =128
fffffff0086a6184: add	x14, sp, #1, lsl #12            ; =4096
fffffff0086a6188: add	x14, x14, #192                  ; =192
fffffff0086a618c: add	x15, x22, x9
fffffff0086a6190: add	x16, x15, w0, uxtb
fffffff0086a6194: ldrb	w17, [x16]
fffffff0086a6198: cmp	x17, #63                        ; =63
fffffff0086a619c: b.hi	#984	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a61a0: mov	w5, #0
fffffff0086a61a4: mov	w16, #0
fffffff0086a61a8: mov	w2, #0
fffffff0086a61ac: mov	w1, #0
fffffff0086a61b0: and	x0, x0, #0xff
fffffff0086a61b4: add	x3, x22, x10
fffffff0086a61b8: ldr	x3, [x3, x0, lsl #3]
fffffff0086a61bc: lsl	x4, x11, x0
fffffff0086a61c0: add	x6, x15, w5, uxtb
fffffff0086a61c4: ldrb	w6, [x6]
fffffff0086a61c8: lsl	x7, x11, x5
fffffff0086a61cc: tst	x3, x7
fffffff0086a61d0: b.eq	#16	 ; -> 0xfffffff0086a61e0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7f4
fffffff0086a61d4: cmp	w1, #63                         ; =63
fffffff0086a61d8: b.hi	#924	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a61dc: add	w1, w1, #1                      ; =1
fffffff0086a61e0: ldr	x22, [x12, x0, lsl #3]
fffffff0086a61e4: tst	x22, x7
fffffff0086a61e8: b.eq	#16	 ; -> 0xfffffff0086a61f8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x80c
fffffff0086a61ec: cmp	w2, #63                         ; =63
fffffff0086a61f0: b.hi	#900	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a61f4: add	w2, w2, #1                      ; =1
fffffff0086a61f8: and	x5, x5, #0xff
fffffff0086a61fc: ldr	x7, [x12, x5, lsl #3]
fffffff0086a6200: tst	x7, x4
fffffff0086a6204: b.eq	#52	 ; -> 0xfffffff0086a6238 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x84c
fffffff0086a6208: cmp	w16, #63                        ; =63
fffffff0086a620c: b.hi	#872	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a6210: lsl	x7, x17, #6
fffffff0086a6214: add	x7, x7, w16, uxtw
fffffff0086a6218: add	w22, w16, #1                    ; =1
fffffff0086a621c: cmp	x7, w7, sxtw
fffffff0086a6220: add	x23, x14, w7, sxtw
fffffff0086a6224: add	x16, x14, x7
fffffff0086a6228: movk	x16, #11181, lsl #48
fffffff0086a622c: csel	x23, x23, x16, eq
fffffff0086a6230: strb	w6, [x23]
fffffff0086a6234: mov	x16, x22
fffffff0086a6238: add	w5, w5, #1                      ; =1
fffffff0086a623c: cmp	w8, w5, uxtb
fffffff0086a6240: b.hs	#-128	 ; -> 0xfffffff0086a61c0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7d4
fffffff0086a6244: strb	w1, [x21, x17]
fffffff0086a6248: strb	w16, [x13, x17]
fffffff0086a624c: add	w0, w0, #1                      ; =1
fffffff0086a6250: ldr	x22, [x20]
fffffff0086a6254: ldr	w8, [x22, #4]
fffffff0086a6258: cmp	w8, w0, uxtb
fffffff0086a625c: b.hs	#-208	 ; -> 0xfffffff0086a618c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7a0
fffffff0086a6260: mov	w9, #0
fffffff0086a6264: mov	w23, #0
fffffff0086a6268: mov	x10, #0
fffffff0086a626c: mov	w11, #6139
fffffff0086a6270: add	x11, x22, x11
fffffff0086a6274: add	x12, sp, #64                    ; =64
fffffff0086a6278: add	x13, sp, #1, lsl #12            ; =4096
fffffff0086a627c: add	x13, x13, #128                  ; =128
fffffff0086a6280: add	x14, sp, #1, lsl #12            ; =4096
fffffff0086a6284: add	x14, x14, #64                   ; =64
fffffff0086a6288: add	x15, sp, #1, lsl #12            ; =4096
fffffff0086a628c: add	x15, x15, #192                  ; =192
fffffff0086a6290: mov	w17, #1
fffffff0086a6294: add	x16, x11, w9, uxtb
fffffff0086a6298: ldrb	w1, [x16]
fffffff0086a629c: cmp	x1, #63                         ; =63
fffffff0086a62a0: b.hi	#724	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a62a4: ldrb	w16, [x21, x1]
fffffff0086a62a8: cbnz	w16, #112	 ; -> 0xfffffff0086a6318 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x92c
fffffff0086a62ac: and	x0, x23, #0xff
fffffff0086a62b0: lsl	x16, x0, #6
fffffff0086a62b4: strb	w1, [x12, x16]
fffffff0086a62b8: ldrb	w2, [x13, x1]
fffffff0086a62bc: cmp	w2, #64                         ; =64
fffffff0086a62c0: b.hi	#692	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a62c4: cbz	w2, #72	 ; -> 0xfffffff0086a630c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x920
fffffff0086a62c8: mov	x4, #0
fffffff0086a62cc: mov	w3, #1
fffffff0086a62d0: add	x5, x15, x1, lsl #6
fffffff0086a62d4: ldrb	w5, [x5, x4]
fffffff0086a62d8: lsl	x6, x17, x5
fffffff0086a62dc: tst	x6, x10
fffffff0086a62e0: b.ne	#28	 ; -> 0xfffffff0086a62fc __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x910
fffffff0086a62e4: cmp	w3, #63                         ; =63
fffffff0086a62e8: b.hi	#652	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a62ec: add	x7, x12, x0, lsl #6
fffffff0086a62f0: strb	w5, [x7, w3, uxtw]
fffffff0086a62f4: add	w3, w3, #1                      ; =1
fffffff0086a62f8: orr	x10, x6, x10
fffffff0086a62fc: add	x4, x4, #1                      ; =1
fffffff0086a6300: subs	x2, x2, #1                      ; =1
fffffff0086a6304: b.ne	#-52	 ; -> 0xfffffff0086a62d0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x8e4
fffffff0086a6308: b	#8	 ; -> 0xfffffff0086a6310 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x924
fffffff0086a630c: mov	w3, #1
fffffff0086a6310: add	w23, w23, #1                    ; =1
fffffff0086a6314: strb	w3, [x14, x0]
fffffff0086a6318: add	w9, w9, #1                      ; =1
fffffff0086a631c: cmp	w8, w9, uxtb
fffffff0086a6320: b.hs	#-140	 ; -> 0xfffffff0086a6294 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x8a8
fffffff0086a6324: and	w24, w23, #0xff
fffffff0086a6328: cmp	w24, #2                         ; =2
fffffff0086a632c: b.lo	#40	 ; -> 0xfffffff0086a6354 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x968
fffffff0086a6330: ldr	x0, [x20, #16]
fffffff0086a6334: mov	w8, #6720
fffffff0086a6338: add	x8, x22, x8
fffffff0086a633c: ldrb	w1, [x8]
fffffff0086a6340: bl	#398864	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0086a6344: cbz	w0, #12	 ; -> 0xfffffff0086a6350 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x964
fffffff0086a6348: mov	x22, x0
fffffff0086a634c: b	#556	 ; -> 0xfffffff0086a6578 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb8c
fffffff0086a6350: ldr	x22, [x20]
fffffff0086a6354: mov	w8, #6720
fffffff0086a6358: add	x8, x22, x8
fffffff0086a635c: ldrb	w8, [x8]
fffffff0086a6360: cmp	w8, #64                         ; =64
fffffff0086a6364: b.hi	#528	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a6368: add	x21, x20, #24                   ; =24
fffffff0086a636c: mov	x0, x21
fffffff0086a6370: mov	w1, #4096
fffffff0086a6374: bl	#613588	 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
fffffff0086a6378: mov	w10, #0
fffffff0086a637c: mov	w9, #0
fffffff0086a6380: mov	w8, #0
fffffff0086a6384: add	x11, x22, #3964                 ; =3964
fffffff0086a6388: and	x10, x10, #0xff
fffffff0086a638c: add	x12, x11, x10, lsl #6
fffffff0086a6390: add	x12, x12, w9, uxtb
fffffff0086a6394: ldrb	w12, [x12]
fffffff0086a6398: tbz	w12, #0, #32	 ; -> 0xfffffff0086a63b8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9cc
fffffff0086a639c: add	x12, x21, x10, lsl #6
fffffff0086a63a0: eor	x16, x21, x12
fffffff0086a63a4: tst	x16, #0xffc0000000000000
fffffff0086a63a8: b.eq	#8	 ; -> 0xfffffff0086a63b0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9c4
fffffff0086a63ac: movk	x12, #51362, lsl #48
fffffff0086a63b0: strb	w9, [x12, w8, uxtw]
fffffff0086a63b4: add	w8, w8, #1                      ; =1
fffffff0086a63b8: add	w9, w9, #1                      ; =1
fffffff0086a63bc: ldr	w12, [x22, #3956]
fffffff0086a63c0: cmp	w12, w9, uxtb
fffffff0086a63c4: b.hs	#-56	 ; -> 0xfffffff0086a638c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9a0
fffffff0086a63c8: strb	w8, [x19, x10]
fffffff0086a63cc: add	w10, w10, #1                    ; =1
fffffff0086a63d0: ldr	x22, [x20]
fffffff0086a63d4: ldr	w8, [x22, #3960]
fffffff0086a63d8: cmp	w8, w10, uxtb
fffffff0086a63dc: b.hs	#-96	 ; -> 0xfffffff0086a637c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x990
fffffff0086a63e0: mov	w8, #6720
fffffff0086a63e4: add	x8, x22, x8
fffffff0086a63e8: ldrb	w8, [x8]
fffffff0086a63ec: cbz	w8, #384	 ; -> 0xfffffff0086a656c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb80
fffffff0086a63f0: mov	w25, #0
fffffff0086a63f4: add	x10, sp, #1, lsl #12            ; =4096
fffffff0086a63f8: add	x10, x10, #64                   ; =64
fffffff0086a63fc: mov	w2, #6721
fffffff0086a6400: add	x26, sp, #64                    ; =64
fffffff0086a6404: mov	w9, #6720
fffffff0086a6408: and	w8, w23, #0xff
fffffff0086a640c: cmp	w8, #1                          ; =1
fffffff0086a6410: b.ls	#328	 ; -> 0xfffffff0086a6558 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb6c
fffffff0086a6414: sxtb	x28, w25
fffffff0086a6418: add	w25, w25, #1                    ; =1
fffffff0086a641c: mov	w9, #1
fffffff0086a6420: mov	w8, #0
fffffff0086a6424: sxtb	x27, w9
fffffff0086a6428: add	x9, x10, w9, sxtb
fffffff0086a642c: ldrb	w9, [x9]
fffffff0086a6430: add	w8, w8, #1                      ; =1
fffffff0086a6434: cmp	w9, #1                          ; =1
fffffff0086a6438: lsr	w9, w9, #1
fffffff0086a643c: b.hi	#-12	 ; -> 0xfffffff0086a6430 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa44
fffffff0086a6440: ldr	x0, [x20, #16]
fffffff0086a6444: ldr	x9, [x20]
fffffff0086a6448: add	x9, x9, x2
fffffff0086a644c: add	x10, x9, x28, lsl #6
fffffff0086a6450: eor	x16, x9, x10
fffffff0086a6454: tst	x16, #0xffc0000000000000
fffffff0086a6458: b.eq	#8	 ; -> 0xfffffff0086a6460 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa74
fffffff0086a645c: movk	x10, #51362, lsl #48
fffffff0086a6460: ldrb	w1, [x10, x27]
fffffff0086a6464: and	w2, w8, #0xff
fffffff0086a6468: bl	#398504	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a646c: cbnz	w0, #-292	 ; -> 0xfffffff0086a6348 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x95c
fffffff0086a6470: ldr	x10, [x20]
fffffff0086a6474: ldrb	w8, [x10, #3960]
fffffff0086a6478: add	w9, w25, w8
fffffff0086a647c: and	w8, w9, #0xff
fffffff0086a6480: cmp	w8, #63                         ; =63
fffffff0086a6484: b.hi	#240	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a6488: mov	x8, #0
fffffff0086a648c: mov	w2, #6721
fffffff0086a6490: add	x10, x10, x2
fffffff0086a6494: and	x9, x9, #0xff
fffffff0086a6498: mov	w11, #1
fffffff0086a649c: mov	w3, #64
fffffff0086a64a0: add	x12, x10, x28, lsl #6
fffffff0086a64a4: eor	x16, x10, x12
fffffff0086a64a8: tst	x16, #0xffc0000000000000
fffffff0086a64ac: b.eq	#8	 ; -> 0xfffffff0086a64b4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xac8
fffffff0086a64b0: movk	x12, #51362, lsl #48
fffffff0086a64b4: add	x12, x12, w11, uxtb
fffffff0086a64b8: ldrb	w13, [x12]
fffffff0086a64bc: cmp	w13, #64                        ; =64
fffffff0086a64c0: b.hi	#180	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a64c4: and	x11, x11, #0xff
fffffff0086a64c8: cbz	w13, #92	 ; -> 0xfffffff0086a6524 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb38
fffffff0086a64cc: cmp	x8, #63                         ; =63
fffffff0086a64d0: b.hi	#164	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a64d4: mov	x13, #0
fffffff0086a64d8: cmp	x8, #64                         ; =64
fffffff0086a64dc: csel	x14, x8, x3, lo
fffffff0086a64e0: sub	x14, x14, #64                   ; =64
fffffff0086a64e4: mov	w15, #1
fffffff0086a64e8: mov	x17, x8
fffffff0086a64ec: add	x0, x26, x11, lsl #6
fffffff0086a64f0: ldrb	w0, [x0, x13]
fffffff0086a64f4: add	x1, x21, x9, lsl #6
fffffff0086a64f8: strb	w0, [x1, x17]
fffffff0086a64fc: ldrb	w16, [x12]
fffffff0086a6500: cmp	x15, x16
fffffff0086a6504: b.hs	#28	 ; -> 0xfffffff0086a6520 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb34
fffffff0086a6508: add	x15, x15, #1                    ; =1
fffffff0086a650c: add	x13, x13, #1                    ; =1
fffffff0086a6510: add	x17, x17, #1                    ; =1
fffffff0086a6514: adds	x14, x14, #1                    ; =1
fffffff0086a6518: b.hs	#92	 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
fffffff0086a651c: b	#-48	 ; -> 0xfffffff0086a64ec __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb00
fffffff0086a6520: add	x8, x8, x15
fffffff0086a6524: add	w11, w11, #1                    ; =1
fffffff0086a6528: and	w12, w11, #0xff
fffffff0086a652c: cmp	w12, w23, uxtb
fffffff0086a6530: b.lo	#-144	 ; -> 0xfffffff0086a64a0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xab4
fffffff0086a6534: strb	w8, [x19, x9]
fffffff0086a6538: add	w9, w27, #1                     ; =1
fffffff0086a653c: cmp	w24, w9, sxtb
fffffff0086a6540: add	x10, sp, #1, lsl #12            ; =4096
fffffff0086a6544: add	x10, x10, #64                   ; =64
fffffff0086a6548: b.gt	#-296	 ; -> 0xfffffff0086a6420 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa34
fffffff0086a654c: ldr	x22, [x20]
fffffff0086a6550: mov	w9, #6720
fffffff0086a6554: b	#8	 ; -> 0xfffffff0086a655c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb70
fffffff0086a6558: add	w25, w25, #1                    ; =1
fffffff0086a655c: add	x8, x22, x9
fffffff0086a6560: ldrb	w8, [x8]
fffffff0086a6564: cmp	w8, w25, sxtb
fffffff0086a6568: b.gt	#-352	 ; -> 0xfffffff0086a6408 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa1c
fffffff0086a656c: mov	w22, #0
fffffff0086a6570: b	#188	 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
fffffff0086a6574: mov	w22, #-1001
fffffff0086a6578: mov	w0, #193
fffffff0086a657c: mov	w1, #4
fffffff0086a6580: bl	#-64772	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a6584: cbz	w0, #168	 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
fffffff0086a6588: mov	w0, #193
fffffff0086a658c: bl	#-64712	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a6590: mov	x20, x0
fffffff0086a6594: bl	#419512	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a6598: mov	x19, x0
fffffff0086a659c: mov	w0, #4
fffffff0086a65a0: bl	#-64676	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a65a4: cbz	w20, #60	 ; -> 0xfffffff0086a65e0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xbf4
fffffff0086a65a8: mov	w8, #324
fffffff0086a65ac: adrp	x9, #-20561920
fffffff0086a65b0: add	x9, x9, #2491                   ; =2491
fffffff0086a65b4: stp	x8, x22, [sp, #40]
fffffff0086a65b8: adrp	x8, #-20561920
fffffff0086a65bc: add	x8, x8, #2701                   ; =2701
fffffff0086a65c0: stp	x8, x9, [sp, #24]
fffffff0086a65c4: str	x0, [sp, #16]
fffffff0086a65c8: mov	w8, #193
fffffff0086a65cc: adrp	x0, #-20561920
fffffff0086a65d0: add	x0, x0, #2452                   ; =2452
fffffff0086a65d4: stp	x19, x8, [sp]
fffffff0086a65d8: bl	#613136	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a65dc: b	#80	 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
fffffff0086a65e0: mov	x8, x22
fffffff0086a65e4: str	x8, [sp, #48]
fffffff0086a65e8: mov	w8, #324
fffffff0086a65ec: adrp	x9, #-20561920
fffffff0086a65f0: add	x9, x9, #2491                   ; =2491
fffffff0086a65f4: stp	x9, x8, [sp, #32]
fffffff0086a65f8: adrp	x8, #-20561920
fffffff0086a65fc: add	x8, x8, #2701                   ; =2701
fffffff0086a6600: stp	x0, x8, [sp, #16]
fffffff0086a6604: mov	w8, #193
fffffff0086a6608: stp	x19, x8, [sp]
fffffff0086a660c: adrp	x0, #-21082112
fffffff0086a6610: add	x0, x0, #2064                   ; =2064
fffffff0086a6614: adrp	x1, #-8867840
fffffff0086a6618: ldr	x1, [x1, #1024]
fffffff0086a661c: adrp	x3, #-20213760
fffffff0086a6620: add	x3, x3, #3043                   ; =3043
fffffff0086a6624: mov	w2, #0
fffffff0086a6628: bl	#612832	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a662c: ldur	x8, [x29, #-96]
fffffff0086a6630: adrp	x9, #-8867840
fffffff0086a6634: ldr	x9, [x9, #1016]
fffffff0086a6638: ldr	x9, [x9]
fffffff0086a663c: cmp	x9, x8
fffffff0086a6640: b.ne	#44	 ; -> 0xfffffff0086a666c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc80
fffffff0086a6644: mov	x0, x22
fffffff0086a6648: add	sp, sp, #2, lsl #12             ; =8192
fffffff0086a664c: add	sp, sp, #720                    ; =720
fffffff0086a6650: ldp	x29, x30, [sp, #80]
fffffff0086a6654: ldp	x20, x19, [sp, #64]
fffffff0086a6658: ldp	x22, x21, [sp, #48]
fffffff0086a665c: ldp	x24, x23, [sp, #32]
fffffff0086a6660: ldp	x26, x25, [sp, #16]
fffffff0086a6664: ldp	x28, x27, [sp], #96
fffffff0086a6668: retab
fffffff0086a666c: bl	#612732	 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640

00000000fffffff0086a6670 <__ZN8HEVC_VPS7vps_vuiEv>:
fffffff0086a6670: hint	#34
fffffff0086a6674: pacibsp
fffffff0086a6678: sub	sp, sp, #112                    ; =112
fffffff0086a667c: stp	x22, x21, [sp, #64]
fffffff0086a6680: stp	x20, x19, [sp, #80]
fffffff0086a6684: stp	x29, x30, [sp, #96]
fffffff0086a6688: add	x29, sp, #96                    ; =96
fffffff0086a668c: mov	x19, x0
fffffff0086a6690: ldr	x8, [x0, #8]
fffffff0086a6694: cbz	x8, #424	 ; -> 0xfffffff0086a683c __ZN8HEVC_VPS7vps_vuiEv+0x1cc
fffffff0086a6698: ldr	x0, [x19, #16]
fffffff0086a669c: mov	w1, #0
fffffff0086a66a0: bl	#397276	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a66a4: cbnz	w0, #400	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66a8: ldr	x0, [x19, #16]
fffffff0086a66ac: mov	w1, #0
fffffff0086a66b0: bl	#397260	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a66b4: cbnz	w0, #384	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66b8: ldr	x0, [x19, #16]
fffffff0086a66bc: mov	w1, #0
fffffff0086a66c0: bl	#397244	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a66c4: cbnz	w0, #368	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66c8: ldr	x0, [x19, #16]
fffffff0086a66cc: mov	w1, #0
fffffff0086a66d0: bl	#397228	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a66d4: cbnz	w0, #352	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66d8: ldr	x0, [x19, #16]
fffffff0086a66dc: mov	w1, #1
fffffff0086a66e0: bl	#397212	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a66e4: cbnz	w0, #336	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66e8: ldr	x0, [x19, #16]
fffffff0086a66ec: mov	w1, #0
fffffff0086a66f0: mov	w2, #4
fffffff0086a66f4: bl	#397724	 ; -> 0xfffffff008707890 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x478
fffffff0086a66f8: cbnz	w0, #316	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a66fc: ldp	x8, x0, [x19, #8]
fffffff0086a6700: ldr	w1, [x8, #20]
fffffff0086a6704: mov	w2, #3
fffffff0086a6708: bl	#397832	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a670c: cbnz	w0, #296	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6710: ldp	x8, x0, [x19, #8]
fffffff0086a6714: ldr	w1, [x8, #24]
fffffff0086a6718: bl	#397156	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a671c: cbnz	w0, #280	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6720: ldp	x8, x0, [x19, #8]
fffffff0086a6724: ldr	w1, [x8, #32]
fffffff0086a6728: mov	w2, #8
fffffff0086a672c: bl	#397796	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6730: cbnz	w0, #260	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6734: ldp	x8, x0, [x19, #8]
fffffff0086a6738: ldr	w1, [x8, #36]
fffffff0086a673c: mov	w2, #8
fffffff0086a6740: bl	#397776	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6744: cbnz	w0, #240	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6748: ldp	x8, x0, [x19, #8]
fffffff0086a674c: ldr	w1, [x8, #40]
fffffff0086a6750: mov	w2, #8
fffffff0086a6754: bl	#397756	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0086a6758: cbnz	w0, #220	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a675c: ldr	x0, [x19, #16]
fffffff0086a6760: mov	w1, #0
fffffff0086a6764: bl	#397080	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6768: cbnz	w0, #204	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a676c: ldr	x9, [x19]
fffffff0086a6770: ldrb	w8, [x9, #1]
fffffff0086a6774: mov	w10, #1
fffffff0086a6778: bic	w8, w10, w8
fffffff0086a677c: ldr	w9, [x9, #4]
fffffff0086a6780: cmp	w9, w8
fffffff0086a6784: b.lt	#44	 ; -> 0xfffffff0086a67b0 __ZN8HEVC_VPS7vps_vuiEv+0x140
fffffff0086a6788: sub	w21, w8, #1                     ; =1
fffffff0086a678c: ldr	x0, [x19, #16]
fffffff0086a6790: mov	w1, #0
fffffff0086a6794: bl	#397032	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6798: cbnz	w0, #156	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a679c: ldr	x8, [x19]
fffffff0086a67a0: ldr	w8, [x8, #4]
fffffff0086a67a4: add	w21, w21, #1                    ; =1
fffffff0086a67a8: cmp	w21, w8
fffffff0086a67ac: b.lt	#-32	 ; -> 0xfffffff0086a678c __ZN8HEVC_VPS7vps_vuiEv+0x11c
fffffff0086a67b0: ldr	x0, [x19, #16]
fffffff0086a67b4: mov	w1, #0
fffffff0086a67b8: bl	#396996	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a67bc: cbnz	w0, #120	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a67c0: ldr	x9, [x19]
fffffff0086a67c4: ldrb	w8, [x9, #1]
fffffff0086a67c8: mov	w10, #1
fffffff0086a67cc: bic	w8, w10, w8
fffffff0086a67d0: ldr	w9, [x9, #4]
fffffff0086a67d4: cmp	w9, w8
fffffff0086a67d8: b.lt	#44	 ; -> 0xfffffff0086a6804 __ZN8HEVC_VPS7vps_vuiEv+0x194
fffffff0086a67dc: sub	w21, w8, #1                     ; =1
fffffff0086a67e0: ldr	x0, [x19, #16]
fffffff0086a67e4: mov	w1, #0
fffffff0086a67e8: bl	#396948	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a67ec: cbnz	w0, #72	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a67f0: ldr	x8, [x19]
fffffff0086a67f4: ldr	w8, [x8, #4]
fffffff0086a67f8: add	w21, w21, #1                    ; =1
fffffff0086a67fc: cmp	w21, w8
fffffff0086a6800: b.lt	#-32	 ; -> 0xfffffff0086a67e0 __ZN8HEVC_VPS7vps_vuiEv+0x170
fffffff0086a6804: ldr	x0, [x19, #16]
fffffff0086a6808: mov	w1, #0
fffffff0086a680c: bl	#396912	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6810: cbnz	w0, #36	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6814: ldr	x0, [x19, #16]
fffffff0086a6818: mov	w1, #0
fffffff0086a681c: bl	#396896	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6820: cbnz	w0, #20	 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
fffffff0086a6824: ldr	x0, [x19, #16]
fffffff0086a6828: mov	w1, #0
fffffff0086a682c: bl	#396880	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a6830: cbz	w0, #404	 ; -> 0xfffffff0086a69c4 __ZN8HEVC_VPS7vps_vuiEv+0x354
fffffff0086a6834: mov	x20, x0
fffffff0086a6838: b	#192	 ; -> 0xfffffff0086a68f8 __ZN8HEVC_VPS7vps_vuiEv+0x288
fffffff0086a683c: mov	w0, #193
fffffff0086a6840: mov	w1, #4
fffffff0086a6844: bl	#-65480	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a6848: cbz	w0, #172	 ; -> 0xfffffff0086a68f4 __ZN8HEVC_VPS7vps_vuiEv+0x284
fffffff0086a684c: mov	w0, #193
fffffff0086a6850: bl	#-65420	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a6854: mov	x21, x0
fffffff0086a6858: bl	#418804	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a685c: mov	x20, x0
fffffff0086a6860: mov	w0, #4
fffffff0086a6864: bl	#-65384	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a6868: adrp	x8, #-20561920
fffffff0086a686c: add	x8, x8, #2594                   ; =2594
fffffff0086a6870: cbz	w21, #60	 ; -> 0xfffffff0086a68ac __ZN8HEVC_VPS7vps_vuiEv+0x23c
fffffff0086a6874: stp	x8, x19, [sp, #48]
fffffff0086a6878: mov	w8, #336
fffffff0086a687c: adrp	x9, #-20561920
fffffff0086a6880: add	x9, x9, #2586                   ; =2586
fffffff0086a6884: stp	x9, x8, [sp, #32]
fffffff0086a6888: adrp	x8, #-20561920
fffffff0086a688c: add	x8, x8, #2701                   ; =2701
fffffff0086a6890: stp	x0, x8, [sp, #16]
fffffff0086a6894: mov	w8, #193
fffffff0086a6898: adrp	x0, #-20561920
fffffff0086a689c: add	x0, x0, #2531                   ; =2531
fffffff0086a68a0: stp	x20, x8, [sp]
fffffff0086a68a4: bl	#612420	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a68a8: b	#76	 ; -> 0xfffffff0086a68f4 __ZN8HEVC_VPS7vps_vuiEv+0x284
fffffff0086a68ac: stp	x8, x19, [sp, #48]
fffffff0086a68b0: mov	w8, #336
fffffff0086a68b4: adrp	x9, #-20561920
fffffff0086a68b8: add	x9, x9, #2586                   ; =2586
fffffff0086a68bc: stp	x9, x8, [sp, #32]
fffffff0086a68c0: adrp	x8, #-20561920
fffffff0086a68c4: add	x8, x8, #2701                   ; =2701
fffffff0086a68c8: stp	x0, x8, [sp, #16]
fffffff0086a68cc: mov	w8, #193
fffffff0086a68d0: stp	x20, x8, [sp]
fffffff0086a68d4: adrp	x0, #-21082112
fffffff0086a68d8: add	x0, x0, #2064                   ; =2064
fffffff0086a68dc: adrp	x1, #-8867840
fffffff0086a68e0: ldr	x1, [x1, #1024]
fffffff0086a68e4: adrp	x3, #-20213760
fffffff0086a68e8: add	x3, x3, #3081                   ; =3081
fffffff0086a68ec: mov	w2, #0
fffffff0086a68f0: bl	#612120	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a68f4: mov	w20, #-1001
fffffff0086a68f8: mov	w0, #193
fffffff0086a68fc: mov	w1, #4
fffffff0086a6900: bl	#-65668	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a6904: cbz	w0, #168	 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c
fffffff0086a6908: mov	w0, #193
fffffff0086a690c: bl	#-65608	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a6910: mov	x21, x0
fffffff0086a6914: bl	#418616	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a6918: mov	x19, x0
fffffff0086a691c: mov	w0, #4
fffffff0086a6920: bl	#-65572	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a6924: cbz	w21, #60	 ; -> 0xfffffff0086a6960 __ZN8HEVC_VPS7vps_vuiEv+0x2f0
fffffff0086a6928: mov	w8, #418
fffffff0086a692c: adrp	x9, #-20561920
fffffff0086a6930: add	x9, x9, #2586                   ; =2586
fffffff0086a6934: stp	x8, x20, [sp, #40]
fffffff0086a6938: adrp	x8, #-20561920
fffffff0086a693c: add	x8, x8, #2701                   ; =2701
fffffff0086a6940: stp	x8, x9, [sp, #24]
fffffff0086a6944: str	x0, [sp, #16]
fffffff0086a6948: mov	w8, #193
fffffff0086a694c: adrp	x0, #-20561920
fffffff0086a6950: add	x0, x0, #2452                   ; =2452
fffffff0086a6954: stp	x19, x8, [sp]
fffffff0086a6958: bl	#612240	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a695c: b	#80	 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c
fffffff0086a6960: mov	x8, x20
fffffff0086a6964: str	x8, [sp, #48]
fffffff0086a6968: mov	w8, #418
fffffff0086a696c: adrp	x9, #-20561920
fffffff0086a6970: add	x9, x9, #2586                   ; =2586
fffffff0086a6974: stp	x9, x8, [sp, #32]
fffffff0086a6978: adrp	x8, #-20561920
fffffff0086a697c: add	x8, x8, #2701                   ; =2701
fffffff0086a6980: stp	x0, x8, [sp, #16]
fffffff0086a6984: mov	w8, #193
fffffff0086a6988: stp	x19, x8, [sp]
fffffff0086a698c: adrp	x0, #-21082112
fffffff0086a6990: add	x0, x0, #2064                   ; =2064
fffffff0086a6994: adrp	x1, #-8867840
fffffff0086a6998: ldr	x1, [x1, #1024]
fffffff0086a699c: adrp	x3, #-20213760
fffffff0086a69a0: add	x3, x3, #3135                   ; =3135
fffffff0086a69a4: mov	w2, #0
fffffff0086a69a8: bl	#611936	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a69ac: mov	x0, x20
fffffff0086a69b0: ldp	x29, x30, [sp, #96]
fffffff0086a69b4: ldp	x20, x19, [sp, #80]
fffffff0086a69b8: ldp	x22, x21, [sp, #64]
fffffff0086a69bc: add	sp, sp, #112                    ; =112
fffffff0086a69c0: retab
fffffff0086a69c4: ldr	x0, [x19, #16]
fffffff0086a69c8: mov	w1, #0
fffffff0086a69cc: bl	#396464	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0086a69d0: mov	x20, x0
fffffff0086a69d4: cbnz	w0, #-220	 ; -> 0xfffffff0086a68f8 __ZN8HEVC_VPS7vps_vuiEv+0x288
fffffff0086a69d8: b	#-44	 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c

