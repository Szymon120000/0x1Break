00000000fffffff0087329d0 <__ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext>:
fffffff0087329d0: hint	#34
fffffff0087329d4: pacibsp
fffffff0087329d8: sub	sp, sp, #192                    ; =192
fffffff0087329dc: stp	x28, x27, [sp, #96]
fffffff0087329e0: stp	x26, x25, [sp, #112]
fffffff0087329e4: stp	x24, x23, [sp, #128]
fffffff0087329e8: stp	x22, x21, [sp, #144]
fffffff0087329ec: stp	x20, x19, [sp, #160]
fffffff0087329f0: stp	x29, x30, [sp, #176]
fffffff0087329f4: add	x29, sp, #176                   ; =176
fffffff0087329f8: mov	x21, x5
fffffff0087329fc: mov	x24, x4
fffffff008732a00: mov	x20, x3
fffffff008732a04: mov	x27, x2
fffffff008732a08: mov	x25, x1
fffffff008732a0c: mov	x22, x0
fffffff008732a10: ldr	w8, [x5]
fffffff008732a14: cbz	w8, #48	 ; -> 0xfffffff008732a44 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x74
fffffff008732a18: add	x9, x21, #4                     ; =4
fffffff008732a1c: sbfiz	x8, x8, #4, #32
fffffff008732a20: sub	x8, x8, #8                      ; =8
fffffff008732a24: cmp	x8, w8, sxtw
fffffff008732a28: add	x10, x9, w8, sxtw
fffffff008732a2c: add	x16, x9, x8
fffffff008732a30: movk	x16, #11181, lsl #48
fffffff008732a34: csel	x10, x10, x16, eq
fffffff008732a38: ldp	w9, w8, [x10]
fffffff008732a3c: add	w28, w9, w8
fffffff008732a40: b	#8	 ; -> 0xfffffff008732a48 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x78
fffffff008732a44: mov	w28, #0
fffffff008732a48: mov	w8, #2048
fffffff008732a4c: sub	w26, w8, w28
fffffff008732a50: adrp	x0, #-9449472
fffffff008732a54: add	x0, x0, #304                    ; =304
fffffff008732a58: bl	#36848	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008732a5c: mov	x19, x0
fffffff008732a60: bl	#-177300	 ; -> 0xfffffff0087075cc __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x1b4
fffffff008732a64: cbz	x0, #164	 ; -> 0xfffffff008732b08 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x138
fffffff008732a68: add	x8, x21, w28, sxtw
fffffff008732a6c: add	x28, x8, #340                   ; =340
fffffff008732a70: mov	x0, x19
fffffff008732a74: mov	x1, #0
fffffff008732a78: mov	x2, x28
fffffff008732a7c: mov	x3, x26
fffffff008732a80: mov	w4, #1
fffffff008732a84: bl	#-177224	 ; -> 0xfffffff00870763c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x224
fffffff008732a88: cbz	w0, #256	 ; -> 0xfffffff008732b88 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x1b8
fffffff008732a8c: mov	x23, x0
fffffff008732a90: mov	w0, #194
fffffff008732a94: mov	w1, #4
fffffff008732a98: bl	#-639516	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732a9c: cbz	w0, #636	 ; -> 0xfffffff008732d18 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x348
fffffff008732aa0: mov	w0, #194
fffffff008732aa4: bl	#-639456	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732aa8: mov	x25, x0
fffffff008732aac: bl	#-155232	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732ab0: mov	x24, x0
fffffff008732ab4: mov	w0, #4
fffffff008732ab8: bl	#-639420	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732abc: cbz	w25, #328	 ; -> 0xfffffff008732c04 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x234
fffffff008732ac0: stp	x26, x23, [sp, #80]
fffffff008732ac4: adrp	x8, #-21340160
fffffff008732ac8: add	x8, x8, #2322                   ; =2322
fffffff008732acc: stp	x21, x28, [sp, #64]
fffffff008732ad0: stp	x8, x22, [sp, #48]
fffffff008732ad4: mov	w8, #110
fffffff008732ad8: adrp	x9, #-21340160
fffffff008732adc: add	x9, x9, #1962                   ; =1962
fffffff008732ae0: stp	x9, x8, [sp, #32]
fffffff008732ae4: adrp	x8, #-21049344
fffffff008732ae8: add	x8, x8, #1253                   ; =1253
fffffff008732aec: stp	x0, x8, [sp, #16]
fffffff008732af0: mov	w8, #194
fffffff008732af4: adrp	x0, #-21053440
fffffff008732af8: add	x0, x0, #1827                   ; =1827
fffffff008732afc: stp	x24, x8, [sp]
fffffff008732b00: bl	#38376	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008732b04: b	#532	 ; -> 0xfffffff008732d18 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x348
fffffff008732b08: mov	w0, #194
fffffff008732b0c: mov	w1, #4
fffffff008732b10: bl	#-639636	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732b14: cbz	w0, #424	 ; -> 0xfffffff008732cbc __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x2ec
fffffff008732b18: mov	w0, #194
fffffff008732b1c: bl	#-639576	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732b20: mov	x24, x0
fffffff008732b24: bl	#-155352	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732b28: mov	x23, x0
fffffff008732b2c: mov	w0, #4
fffffff008732b30: bl	#-639540	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732b34: add	x8, x21, w28, sxtw
fffffff008732b38: add	x8, x8, #340                    ; =340
fffffff008732b3c: cbz	w24, #296	 ; -> 0xfffffff008732c64 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x294
fffffff008732b40: stp	x8, x26, [sp, #72]
fffffff008732b44: adrp	x9, #-21053440
fffffff008732b48: add	x10, x9, #1801                  ; =1801
fffffff008732b4c: stp	x22, x21, [sp, #56]
fffffff008732b50: mov	w8, #106
fffffff008732b54: adrp	x9, #-21340160
fffffff008732b58: add	x9, x9, #1962                   ; =1962
fffffff008732b5c: stp	x8, x10, [sp, #40]
fffffff008732b60: adrp	x8, #-21049344
fffffff008732b64: add	x8, x8, #1253                   ; =1253
fffffff008732b68: stp	x8, x9, [sp, #24]
fffffff008732b6c: str	x0, [sp, #16]
fffffff008732b70: mov	w8, #194
fffffff008732b74: adrp	x0, #-21065728
fffffff008732b78: add	x0, x0, #1452                   ; =1452
fffffff008732b7c: stp	x23, x8, [sp]
fffffff008732b80: bl	#38248	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008732b84: b	#312	 ; -> 0xfffffff008732cbc __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x2ec
fffffff008732b88: mov	w0, #33
fffffff008732b8c: mov	w1, #0
fffffff008732b90: mov	w2, #1
fffffff008732b94: mov	x3, x19
fffffff008732b98: bl	#-3052	 ; -> 0xfffffff008731fac AppleAVE2Driver::AppleAVE2Driver+0x38
fffffff008732b9c: cbnz	w0, #376	 ; -> 0xfffffff008732d14 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x344
fffffff008732ba0: strb	w27, [x22, #6]
fffffff008732ba4: tbnz	w20, #31, #8	 ; -> 0xfffffff008732bac __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x1dc
fffffff008732ba8: strb	w20, [x22, #444]
fffffff008732bac: mov	w0, #194
fffffff008732bb0: mov	w1, #7
fffffff008732bb4: bl	#-639800	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732bb8: cbz	w0, #316	 ; -> 0xfffffff008732cf4 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x324
fffffff008732bbc: mov	w0, #194
fffffff008732bc0: bl	#-639740	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732bc4: mov	x26, x0
fffffff008732bc8: bl	#-155516	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732bcc: mov	x23, x0
fffffff008732bd0: mov	w0, #7
fffffff008732bd4: bl	#-639704	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732bd8: ldrsb	w8, [x22, #444]
fffffff008732bdc: ldrsb	w9, [x22, #6]
fffffff008732be0: cbz	w26, #228	 ; -> 0xfffffff008732cc4 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x2f4
fffffff008732be4: stp	x8, x9, [sp, #24]
fffffff008732be8: mov	w8, #194
fffffff008732bec: stp	x8, x0, [sp, #8]
fffffff008732bf0: str	x23, [sp]
fffffff008732bf4: adrp	x0, #-21053440
fffffff008732bf8: add	x0, x0, #1905                   ; =1905
fffffff008732bfc: bl	#38124	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008732c00: b	#244	 ; -> 0xfffffff008732cf4 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x324
fffffff008732c04: mov	x8, x23
fffffff008732c08: stp	x26, x8, [sp, #80]
fffffff008732c0c: stp	x21, x28, [sp, #64]
fffffff008732c10: adrp	x8, #-21340160
fffffff008732c14: add	x8, x8, #2322                   ; =2322
fffffff008732c18: stp	x8, x22, [sp, #48]
fffffff008732c1c: mov	w8, #110
fffffff008732c20: adrp	x9, #-21340160
fffffff008732c24: add	x9, x9, #1962                   ; =1962
fffffff008732c28: stp	x9, x8, [sp, #32]
fffffff008732c2c: adrp	x8, #-21049344
fffffff008732c30: add	x8, x8, #1253                   ; =1253
fffffff008732c34: stp	x0, x8, [sp, #16]
fffffff008732c38: mov	w8, #194
fffffff008732c3c: adrp	x3, #-20676608
fffffff008732c40: add	x3, x3, #3897                   ; =3897
fffffff008732c44: stp	x24, x8, [sp]
fffffff008732c48: adrp	x0, #-21655552
fffffff008732c4c: add	x0, x0, #2064                   ; =2064
fffffff008732c50: adrp	x1, #-9441280
fffffff008732c54: ldr	x1, [x1, #1024]
fffffff008732c58: mov	w2, #0
fffffff008732c5c: bl	#37804	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008732c60: b	#184	 ; -> 0xfffffff008732d18 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x348
fffffff008732c64: stp	x8, x26, [sp, #72]
fffffff008732c68: stp	x22, x21, [sp, #56]
fffffff008732c6c: adrp	x8, #-21053440
fffffff008732c70: add	x10, x8, #1801                  ; =1801
fffffff008732c74: mov	w8, #106
fffffff008732c78: adrp	x9, #-21340160
fffffff008732c7c: add	x9, x9, #1962                   ; =1962
fffffff008732c80: stp	x8, x10, [sp, #40]
fffffff008732c84: adrp	x8, #-21049344
fffffff008732c88: add	x8, x8, #1253                   ; =1253
fffffff008732c8c: stp	x8, x9, [sp, #24]
fffffff008732c90: mov	w8, #194
fffffff008732c94: adrp	x3, #-20676608
fffffff008732c98: add	x3, x3, #3823                   ; =3823
fffffff008732c9c: stp	x8, x0, [sp, #8]
fffffff008732ca0: str	x23, [sp]
fffffff008732ca4: adrp	x0, #-21655552
fffffff008732ca8: add	x0, x0, #2064                   ; =2064
fffffff008732cac: adrp	x1, #-9441280
fffffff008732cb0: ldr	x1, [x1, #1024]
fffffff008732cb4: mov	w2, #0
fffffff008732cb8: bl	#37712	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008732cbc: mov	w23, #-1003
fffffff008732cc0: b	#88	 ; -> 0xfffffff008732d18 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x348
fffffff008732cc4: stp	x8, x9, [sp, #24]
fffffff008732cc8: mov	w8, #194
fffffff008732ccc: stp	x8, x0, [sp, #8]
fffffff008732cd0: str	x23, [sp]
fffffff008732cd4: adrp	x0, #-21655552
fffffff008732cd8: add	x0, x0, #2064                   ; =2064
fffffff008732cdc: adrp	x1, #-9441280
fffffff008732ce0: ldr	x1, [x1, #1024]
fffffff008732ce4: adrp	x3, #-20676608
fffffff008732ce8: add	x3, x3, #3974                   ; =3974
fffffff008732cec: mov	w2, #0
fffffff008732cf0: bl	#37656	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008732cf4: mov	x0, x22
fffffff008732cf8: mov	x1, x25
fffffff008732cfc: mov	x2, x19
fffffff008732d00: bl	#460	 ; -> 0xfffffff008732ecc __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter
fffffff008732d04: cbnz	w0, #16	 ; -> 0xfffffff008732d14 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x344
fffffff008732d08: mov	x0, x19
fffffff008732d0c: bl	#-176520	 ; -> 0xfffffff008707b84 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x76c
fffffff008732d10: cbz	w0, #256	 ; -> 0xfffffff008732e10 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x440
fffffff008732d14: mov	x23, x0
fffffff008732d18: mov	w0, #194
fffffff008732d1c: mov	w1, #4
fffffff008732d20: bl	#-640164	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732d24: cbz	w0, #92	 ; -> 0xfffffff008732d80 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3b0
fffffff008732d28: mov	w0, #194
fffffff008732d2c: bl	#-640104	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732d30: mov	x22, x0
fffffff008732d34: bl	#-155880	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732d38: mov	x21, x0
fffffff008732d3c: mov	w0, #4
fffffff008732d40: bl	#-640068	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732d44: mov	x8, x23
fffffff008732d48: cbz	w22, #120	 ; -> 0xfffffff008732dc0 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3f0
fffffff008732d4c: stp	x20, x8, [sp, #48]
fffffff008732d50: mov	w8, #144
fffffff008732d54: adrp	x9, #-21340160
fffffff008732d58: add	x9, x9, #1962                   ; =1962
fffffff008732d5c: stp	x9, x8, [sp, #32]
fffffff008732d60: adrp	x8, #-21049344
fffffff008732d64: add	x8, x8, #1253                   ; =1253
fffffff008732d68: stp	x0, x8, [sp, #16]
fffffff008732d6c: mov	w8, #194
fffffff008732d70: adrp	x0, #-21053440
fffffff008732d74: add	x0, x0, #2037                   ; =2037
fffffff008732d78: stp	x21, x8, [sp]
fffffff008732d7c: bl	#37740	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008732d80: cbz	x19, #28	 ; -> 0xfffffff008732d9c __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3cc
fffffff008732d84: mov	x0, x19
fffffff008732d88: bl	#-178020	 ; -> 0xfffffff008707624 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x20c
fffffff008732d8c: adrp	x0, #-9449472
fffffff008732d90: add	x0, x0, #368                    ; =368
fffffff008732d94: mov	x1, x19
fffffff008732d98: bl	#35920	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008732d9c: mov	x0, x23
fffffff008732da0: ldp	x29, x30, [sp, #176]
fffffff008732da4: ldp	x20, x19, [sp, #160]
fffffff008732da8: ldp	x22, x21, [sp, #144]
fffffff008732dac: ldp	x24, x23, [sp, #128]
fffffff008732db0: ldp	x26, x25, [sp, #112]
fffffff008732db4: ldp	x28, x27, [sp, #96]
fffffff008732db8: add	sp, sp, #192                    ; =192
fffffff008732dbc: retab
fffffff008732dc0: stp	x20, x8, [sp, #48]
fffffff008732dc4: mov	w8, #144
fffffff008732dc8: adrp	x9, #-21340160
fffffff008732dcc: add	x9, x9, #1962                   ; =1962
fffffff008732dd0: stp	x9, x8, [sp, #32]
fffffff008732dd4: adrp	x8, #-21049344
fffffff008732dd8: add	x8, x8, #1253                   ; =1253
fffffff008732ddc: stp	x0, x8, [sp, #16]
fffffff008732de0: mov	w8, #194
fffffff008732de4: stp	x21, x8, [sp]
fffffff008732de8: adrp	x0, #-21655552
fffffff008732dec: add	x0, x0, #2064                   ; =2064
fffffff008732df0: adrp	x1, #-9441280
fffffff008732df4: ldr	x1, [x1, #1024]
fffffff008732df8: adrp	x3, #-20672512
fffffff008732dfc: add	x3, x3, #8                      ; =8
fffffff008732e00: mov	w2, #0
fffffff008732e04: bl	#37380	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008732e08: cbnz	x19, #-132	 ; -> 0xfffffff008732d84 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3b4
fffffff008732e0c: b	#-112	 ; -> 0xfffffff008732d9c __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3cc
fffffff008732e10: ldr	w8, [x19, #12]
fffffff008732e14: str	w8, [x22, #7280]
fffffff008732e18: mov	w0, #194
fffffff008732e1c: mov	w1, #7
fffffff008732e20: bl	#-640420	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732e24: cbz	w0, #136	 ; -> 0xfffffff008732eac __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x4dc
fffffff008732e28: mov	w0, #194
fffffff008732e2c: bl	#-640360	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732e30: mov	x23, x0
fffffff008732e34: bl	#-156136	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732e38: mov	x22, x0
fffffff008732e3c: mov	w0, #7
fffffff008732e40: bl	#-640324	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732e44: ldr	w8, [x19, #8]
fffffff008732e48: adds	w9, w8, #7                      ; =7
fffffff008732e4c: add	w10, w8, #14                    ; =14
fffffff008732e50: csel	w9, w10, w9, lt
fffffff008732e54: asr	w9, w9, #3
fffffff008732e58: cbz	w23, #36	 ; -> 0xfffffff008732e7c __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x4ac
fffffff008732e5c: stp	x8, x9, [sp, #24]
fffffff008732e60: mov	w8, #194
fffffff008732e64: stp	x8, x0, [sp, #8]
fffffff008732e68: str	x22, [sp]
fffffff008732e6c: adrp	x0, #-21053440
fffffff008732e70: add	x0, x0, #1991                   ; =1991
fffffff008732e74: bl	#37492	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008732e78: b	#52	 ; -> 0xfffffff008732eac __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x4dc
fffffff008732e7c: stp	x8, x9, [sp, #24]
fffffff008732e80: mov	w8, #194
fffffff008732e84: stp	x8, x0, [sp, #8]
fffffff008732e88: str	x22, [sp]
fffffff008732e8c: adrp	x0, #-21655552
fffffff008732e90: add	x0, x0, #2064                   ; =2064
fffffff008732e94: adrp	x1, #-9441280
fffffff008732e98: ldr	x1, [x1, #1024]
fffffff008732e9c: adrp	x3, #-20676608
fffffff008732ea0: add	x3, x3, #4059                   ; =4059
fffffff008732ea4: mov	w2, #0
fffffff008732ea8: bl	#37216	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008732eac: ldr	w2, [x19, #8]
fffffff008732eb0: mov	w0, #2
fffffff008732eb4: mov	x1, x24
fffffff008732eb8: mov	x3, x21
fffffff008732ebc: bl	#-628600	 ; -> 0xfffffff008699744 __Z15AVE_PSInfo_Make13_E_AVE_PSTypeiiP16_S_AVE_PSContext
fffffff008732ec0: mov	x23, x0
fffffff008732ec4: cbnz	w0, #-428	 ; -> 0xfffffff008732d18 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x348
fffffff008732ec8: b	#-324	 ; -> 0xfffffff008732d84 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext+0x3b4

00000000fffffff008732ecc <__ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter>:
fffffff008732ecc: hint	#34
fffffff008732ed0: pacibsp
fffffff008732ed4: sub	sp, sp, #176                    ; =176
fffffff008732ed8: stp	x28, x27, [sp, #80]
fffffff008732edc: stp	x26, x25, [sp, #96]
fffffff008732ee0: stp	x24, x23, [sp, #112]
fffffff008732ee4: stp	x22, x21, [sp, #128]
fffffff008732ee8: stp	x20, x19, [sp, #144]
fffffff008732eec: stp	x29, x30, [sp, #160]
fffffff008732ef0: add	x29, sp, #160                   ; =160
fffffff008732ef4: mov	x19, x2
fffffff008732ef8: mov	x21, x1
fffffff008732efc: mov	x20, x0
fffffff008732f00: ldrsb	w1, [x0, #6]
fffffff008732f04: mov	x0, x2
fffffff008732f08: mov	w2, #4
fffffff008732f0c: bl	#-177660	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008732f10: cbnz	w0, #180	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f14: ldr	w1, [x20, #8]
fffffff008732f18: mov	x0, x19
fffffff008732f1c: mov	w2, #3
fffffff008732f20: bl	#-177680	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008732f24: cbnz	w0, #160	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f28: ldrb	w8, [x20, #12]
fffffff008732f2c: and	w1, w8, #0x1
fffffff008732f30: mov	x0, x19
fffffff008732f34: bl	#-178360	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
