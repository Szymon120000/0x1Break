0xfffffff0086e3b4c: hint	#34
0xfffffff0086e3b50: pacibsp
0xfffffff0086e3b54: sub	sp, sp, #240                    ; =240
0xfffffff0086e3b58: stp	x28, x27, [sp, #144]
0xfffffff0086e3b5c: stp	x26, x25, [sp, #160]
0xfffffff0086e3b60: stp	x24, x23, [sp, #176]
0xfffffff0086e3b64: stp	x22, x21, [sp, #192]
0xfffffff0086e3b68: stp	x20, x19, [sp, #208]
0xfffffff0086e3b6c: stp	x29, x30, [sp, #224]
0xfffffff0086e3b70: add	x29, sp, #224                   ; =224
0xfffffff0086e3b74: mov	x19, x0
0xfffffff0086e3b78: str	wzr, [sp, #128]
0xfffffff0086e3b7c: movi	v0.2d, #0000000000000000
0xfffffff0086e3b80: stp	q0, q0, [sp, #96]
0xfffffff0086e3b84: mov	w0, #96
0xfffffff0086e3b88: mov	w1, #7
0xfffffff0086e3b8c: bl	#-316176 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3b90: cbz	w0, #160 ; -> 0xfffffff0086e3c30 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xe4
0xfffffff0086e3b94: mov	w0, #96
0xfffffff0086e3b98: bl	#-316116 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3b9c: mov	x21, x0
0xfffffff0086e3ba0: bl	#168108 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3ba4: mov	x20, x0
0xfffffff0086e3ba8: mov	w0, #7
0xfffffff0086e3bac: bl	#-316080 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3bb0: ldr	x8, [x19, #8]
0xfffffff0086e3bb4: cbz	w21, #56 ; -> 0xfffffff0086e3bec __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xa0
0xfffffff0086e3bb8: stp	x19, x8, [sp, #40]
0xfffffff0086e3bbc: adrp	x8, #-20787200
0xfffffff0086e3bc0: add	x9, x8, #1505                   ; =1505
0xfffffff0086e3bc4: adrp	x8, #-20779008
0xfffffff0086e3bc8: add	x8, x8, #863                    ; =863
0xfffffff0086e3bcc: stp	x8, x9, [sp, #24]
0xfffffff0086e3bd0: str	x0, [sp, #16]
0xfffffff0086e3bd4: mov	w8, #96
0xfffffff0086e3bd8: adrp	x0, #-21020672
0xfffffff0086e3bdc: add	x0, x0, #1935                   ; =1935
0xfffffff0086e3be0: stp	x20, x8, [sp]
0xfffffff0086e3be4: bl	#361732 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3be8: b	#72 ; -> 0xfffffff0086e3c30 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xe4
0xfffffff0086e3bec: stp	x19, x8, [sp, #40]
0xfffffff0086e3bf0: adrp	x8, #-20787200
0xfffffff0086e3bf4: add	x9, x8, #1505                   ; =1505
0xfffffff0086e3bf8: adrp	x8, #-20779008
0xfffffff0086e3bfc: add	x8, x8, #863                    ; =863
0xfffffff0086e3c00: stp	x8, x9, [sp, #24]
0xfffffff0086e3c04: mov	w8, #96
0xfffffff0086e3c08: stp	x8, x0, [sp, #8]
0xfffffff0086e3c0c: str	x20, [sp]
0xfffffff0086e3c10: adrp	x0, #-21331968
0xfffffff0086e3c14: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3c18: adrp	x1, #-9117696
0xfffffff0086e3c1c: ldr	x1, [x1, #1024]
0xfffffff0086e3c20: adrp	x3, #-20414464
0xfffffff0086e3c24: add	x3, x3, #2990                   ; =2990
0xfffffff0086e3c28: mov	w2, #0
0xfffffff0086e3c2c: bl	#361436 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3c30: ldr	x0, [x19, #32]
0xfffffff0086e3c34: ldr	w8, [x0, #8036]
0xfffffff0086e3c38: cmp	w8, #20                         ; =20
0xfffffff0086e3c3c: b.ne	#716 ; -> 0xfffffff0086e3f08 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x3bc
0xfffffff0086e3c40: add	x8, x19, #28, lsl #12           ; =114688
0xfffffff0086e3c44: add	x27, x8, #392                   ; =392
0xfffffff0086e3c48: ldr	w8, [x0, #624]
0xfffffff0086e3c4c: cmp	w8, #2                          ; =2
0xfffffff0086e3c50: b.eq	#156 ; -> 0xfffffff0086e3cec __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x1a0
0xfffffff0086e3c54: cmp	w8, #1                          ; =1
0xfffffff0086e3c58: b.ne	#292 ; -> 0xfffffff0086e3d7c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x230
0xfffffff0086e3c5c: adrp	x0, #-9129984
0xfffffff0086e3c60: add	x0, x0, #1968                   ; =1968
0xfffffff0086e3c64: bl	#359908 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086e3c68: mov	x20, x0
0xfffffff0086e3c6c: ldr	x8, [x19, #32]
0xfffffff0086e3c70: ldr	w21, [x8, #7036]
0xfffffff0086e3c74: ldr	w22, [x8, #7040]
0xfffffff0086e3c78: ldr	w23, [x8, #11828]
0xfffffff0086e3c7c: ldr	w24, [x8, #96]
0xfffffff0086e3c80: ldr	x9, [x8, #6984]
0xfffffff0086e3c84: tst	x9, #0x2
0xfffffff0086e3c88: cset	w25, eq
0xfffffff0086e3c8c: mov	w9, #8473
0xfffffff0086e3c90: add	x9, x8, x9
0xfffffff0086e3c94: ldr	x0, [x8, #1512]
0xfffffff0086e3c98: ldrb	w26, [x9]
0xfffffff0086e3c9c: bl	#-1496032 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0086e3ca0: mov	x7, x0
0xfffffff0086e3ca4: and	w6, w26, #0x1
0xfffffff0086e3ca8: mov	x0, x20
0xfffffff0086e3cac: mov	x1, x21
0xfffffff0086e3cb0: mov	x2, x22
0xfffffff0086e3cb4: mov	x3, x23
0xfffffff0086e3cb8: mov	x4, x24
0xfffffff0086e3cbc: mov	x5, x25
0xfffffff0086e3cc0: bl	#-1452184 ; -> 0xfffffff008581428 __ZN8AVE_DDPBC2Ejj12_E_AVC_Leveljbbj+0x1d8
0xfffffff0086e3cc4: str	x20, [x27]
0xfffffff0086e3cc8: cbz	x20, #720 ; -> 0xfffffff0086e3f98 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x44c
0xfffffff0086e3ccc: ldr	x0, [x19, #32]
0xfffffff0086e3cd0: mov	w8, #11848
0xfffffff0086e3cd4: add	x8, x0, x8
0xfffffff0086e3cd8: ldrb	w8, [x8]
0xfffffff0086e3cdc: mov	w9, #1
0xfffffff0086e3ce0: lsl	w8, w9, w8
0xfffffff0086e3ce4: str	w8, [x20, #4]
0xfffffff0086e3ce8: b	#156 ; -> 0xfffffff0086e3d84 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x238
0xfffffff0086e3cec: adrp	x0, #-9129984
0xfffffff0086e3cf0: add	x0, x0, #1968                   ; =1968
0xfffffff0086e3cf4: bl	#359764 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086e3cf8: mov	x20, x0
0xfffffff0086e3cfc: ldr	x8, [x19, #32]
0xfffffff0086e3d00: mov	w9, #25152
0xfffffff0086e3d04: add	x9, x8, x9
0xfffffff0086e3d08: mov	w10, #8473
0xfffffff0086e3d0c: add	x10, x8, x10
0xfffffff0086e3d10: ldr	w21, [x8, #7036]
0xfffffff0086e3d14: ldr	w22, [x8, #7040]
0xfffffff0086e3d18: ldr	w23, [x9, #52]
0xfffffff0086e3d1c: ldr	w24, [x9]
0xfffffff0086e3d20: ldr	w25, [x8, #96]
0xfffffff0086e3d24: ldr	x9, [x8, #6984]
0xfffffff0086e3d28: tst	x9, #0x2
0xfffffff0086e3d2c: cset	w26, eq
0xfffffff0086e3d30: ldr	x0, [x8, #1512]
0xfffffff0086e3d34: ldrb	w28, [x10]
0xfffffff0086e3d38: bl	#-1496188 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0086e3d3c: ldr	x8, [x19, #32]
0xfffffff0086e3d40: ldr	w8, [x8, #7076]
0xfffffff0086e3d44: stp	w0, w8, [sp]
0xfffffff0086e3d48: and	w7, w28, #0x1
0xfffffff0086e3d4c: mov	x0, x20
0xfffffff0086e3d50: mov	x1, x21
0xfffffff0086e3d54: mov	x2, x22
0xfffffff0086e3d58: mov	x3, x23
0xfffffff0086e3d5c: mov	x4, x24
0xfffffff0086e3d60: mov	x5, x25
0xfffffff0086e3d64: mov	x6, x26
0xfffffff0086e3d68: bl	#-1451692 ; -> 0xfffffff0085816bc __ZN8AVE_DDPBC1Ejj13_E_HEVC_Level15_E_HEVC_Profilejbbjj
0xfffffff0086e3d6c: str	x20, [x27]
0xfffffff0086e3d70: cbz	x20, #640 ; -> 0xfffffff0086e3ff0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x4a4
0xfffffff0086e3d74: ldr	x0, [x19, #32]
0xfffffff0086e3d78: b	#12 ; -> 0xfffffff0086e3d84 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x238
0xfffffff0086e3d7c: ldr	x8, [x27]
0xfffffff0086e3d80: cbz	x8, #260 ; -> 0xfffffff0086e3e84 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x338
0xfffffff0086e3d84: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086e3d88: add	x20, x8, #2320                  ; =2320
0xfffffff0086e3d8c: ldr	x8, [x19, #48]
0xfffffff0086e3d90: ldr	w1, [x8, #20]
0xfffffff0086e3d94: bl	#150248 ; -> 0xfffffff00870887c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti
0xfffffff0086e3d98: mov	x1, x0
0xfffffff0086e3d9c: ldr	x0, [x27]
0xfffffff0086e3da0: ldr	w2, [x20]
0xfffffff0086e3da4: ldr	w3, [x20, #48]
0xfffffff0086e3da8: ldr	x8, [x19, #32]
0xfffffff0086e3dac: ldr	w9, [x8, #8828]
0xfffffff0086e3db0: cmp	w9, #1                          ; =1
0xfffffff0086e3db4: b.ne	#24 ; -> 0xfffffff0086e3dcc __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x280
0xfffffff0086e3db8: mov	w9, #7994
0xfffffff0086e3dbc: add	x8, x8, x9
0xfffffff0086e3dc0: ldrb	w8, [x8]
0xfffffff0086e3dc4: ubfx	w8, w8, #2, #1
0xfffffff0086e3dc8: b	#8 ; -> 0xfffffff0086e3dd0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x284
0xfffffff0086e3dcc: mov	w8, #0
0xfffffff0086e3dd0: strb	w8, [sp]
0xfffffff0086e3dd4: add	x8, x19, #25, lsl #12           ; =102400
0xfffffff0086e3dd8: add	x4, x8, #3512                   ; =3512
0xfffffff0086e3ddc: add	x8, x19, #26, lsl #12           ; =106496
0xfffffff0086e3de0: add	x5, x8, #1832                   ; =1832
0xfffffff0086e3de4: add	x8, x19, #26, lsl #12           ; =106496
0xfffffff0086e3de8: add	x6, x8, #2384                   ; =2384
0xfffffff0086e3dec: add	x8, x19, #27, lsl #12           ; =110592
0xfffffff0086e3df0: add	x7, x8, #848                    ; =848
0xfffffff0086e3df4: bl	#-1451464 ; -> 0xfffffff00858182c __ZN8AVE_DDPB12SetRefFramesEjjjPA2_A17_P11AVE_SurfacePS1_S5_S5_b
0xfffffff0086e3df8: cbz	w0, #136 ; -> 0xfffffff0086e3e80 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x334
0xfffffff0086e3dfc: mov	w0, #96
0xfffffff0086e3e00: mov	w1, #4
0xfffffff0086e3e04: bl	#-316808 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3e08: cbz	w0, #700 ; -> 0xfffffff0086e40c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x578
0xfffffff0086e3e0c: mov	w0, #96
0xfffffff0086e3e10: bl	#-316748 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3e14: mov	x21, x0
0xfffffff0086e3e18: bl	#167476 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3e1c: mov	x20, x0
0xfffffff0086e3e20: mov	w0, #4
0xfffffff0086e3e24: bl	#-316712 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3e28: ldr	x8, [x19, #8]
0xfffffff0086e3e2c: ldr	x9, [x19, #32]
0xfffffff0086e3e30: ldr	x10, [x9, #96]
0xfffffff0086e3e34: cbz	w21, #568 ; -> 0xfffffff0086e406c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x520
0xfffffff0086e3e38: stp	x9, x10, [sp, #72]
0xfffffff0086e3e3c: adrp	x10, #-20885504
0xfffffff0086e3e40: add	x10, x10, #3699                 ; =3699
0xfffffff0086e3e44: stp	x19, x8, [sp, #56]
0xfffffff0086e3e48: mov	w8, #450
0xfffffff0086e3e4c: adrp	x9, #-20787200
0xfffffff0086e3e50: add	x9, x9, #1505                   ; =1505
0xfffffff0086e3e54: stp	x8, x10, [sp, #40]
0xfffffff0086e3e58: adrp	x8, #-20779008
0xfffffff0086e3e5c: add	x8, x8, #863                    ; =863
0xfffffff0086e3e60: stp	x8, x9, [sp, #24]
0xfffffff0086e3e64: str	x0, [sp, #16]
0xfffffff0086e3e68: mov	w8, #96
0xfffffff0086e3e6c: adrp	x0, #-20787200
0xfffffff0086e3e70: add	x0, x0, #1613                   ; =1613
0xfffffff0086e3e74: stp	x20, x8, [sp]
0xfffffff0086e3e78: bl	#361072 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3e7c: b	#584 ; -> 0xfffffff0086e40c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x578
0xfffffff0086e3e80: ldr	x0, [x19, #32]
0xfffffff0086e3e84: ldr	w8, [x0, #8828]
0xfffffff0086e3e88: cmp	w8, #1                          ; =1
0xfffffff0086e3e8c: b.ne	#132 ; -> 0xfffffff0086e3f10 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x3c4
0xfffffff0086e3e90: mov	w8, #7036
0xfffffff0086e3e94: add	x8, x0, x8
0xfffffff0086e3e98: stp	xzr, xzr, [sp, #112]
0xfffffff0086e3e9c: str	wzr, [sp, #128]
0xfffffff0086e3ea0: ldr	d0, [x8]
0xfffffff0086e3ea4: str	d0, [sp, #96]
0xfffffff0086e3ea8: ldr	w9, [x0, #8324]
0xfffffff0086e3eac: ldr	w10, [x0, #8280]
0xfffffff0086e3eb0: stp	w10, w9, [sp, #104]
0xfffffff0086e3eb4: ldrb	w9, [x8, #2164]
0xfffffff0086e3eb8: and	w9, w9, #0x1
0xfffffff0086e3ebc: strb	w9, [sp, #116]
0xfffffff0086e3ec0: ldr	w9, [x0, #9204]
0xfffffff0086e3ec4: str	w9, [sp, #120]
0xfffffff0086e3ec8: ldrb	w8, [x8, #2308]
0xfffffff0086e3ecc: and	w8, w8, #0x1
0xfffffff0086e3ed0: strb	w8, [sp, #124]
0xfffffff0086e3ed4: ldr	x8, [x27]
0xfffffff0086e3ed8: ldr	w8, [x8]
0xfffffff0086e3edc: str	w8, [sp, #112]
0xfffffff0086e3ee0: ldr	w8, [x0, #624]
0xfffffff0086e3ee4: str	w8, [sp, #128]
0xfffffff0086e3ee8: adrp	x0, #-9129984
0xfffffff0086e3eec: add	x0, x0, #2032                   ; =2032
0xfffffff0086e3ef0: bl	#359256 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086e3ef4: bl	#-1387624 ; -> 0xfffffff00859128c __ZN7AVE_HwC8PrintAllEjjiPKci+0x440
0xfffffff0086e3ef8: str	x0, [x27, #8]
0xfffffff0086e3efc: cbz	x0, #464 ; -> 0xfffffff0086e40cc __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x580
0xfffffff0086e3f00: add	x1, sp, #96                     ; =96
0xfffffff0086e3f04: bl	#-1387616 ; -> 0xfffffff0085912a4 __ZN7AVE_HwC8PrintAllEjjiPKci+0x458
0xfffffff0086e3f08: mov	w20, #0
0xfffffff0086e3f0c: b	#1024 ; -> 0xfffffff0086e430c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x7c0
0xfffffff0086e3f10: mov	w0, #96
0xfffffff0086e3f14: mov	w1, #4
0xfffffff0086e3f18: bl	#-317084 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3f1c: cbz	w0, #652 ; -> 0xfffffff0086e41a8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x65c
0xfffffff0086e3f20: mov	w0, #96
0xfffffff0086e3f24: bl	#-317024 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3f28: mov	x21, x0
0xfffffff0086e3f2c: bl	#167200 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3f30: mov	x20, x0
0xfffffff0086e3f34: mov	w0, #4
0xfffffff0086e3f38: bl	#-316988 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3f3c: ldr	x8, [x19, #8]
0xfffffff0086e3f40: ldr	x9, [x19, #32]
0xfffffff0086e3f44: ldr	x10, [x9, #96]
0xfffffff0086e3f48: ldr	w11, [x9, #8828]
0xfffffff0086e3f4c: cbz	w21, #516 ; -> 0xfffffff0086e4150 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x604
0xfffffff0086e3f50: stp	x10, x11, [sp, #80]
0xfffffff0086e3f54: adrp	x10, #-21000192
0xfffffff0086e3f58: add	x10, x10, #437                  ; =437
0xfffffff0086e3f5c: stp	x8, x9, [sp, #64]
0xfffffff0086e3f60: stp	x10, x19, [sp, #48]
0xfffffff0086e3f64: mov	w8, #486
0xfffffff0086e3f68: adrp	x9, #-20787200
0xfffffff0086e3f6c: add	x9, x9, #1505                   ; =1505
0xfffffff0086e3f70: stp	x9, x8, [sp, #32]
0xfffffff0086e3f74: adrp	x8, #-20779008
0xfffffff0086e3f78: add	x8, x8, #863                    ; =863
0xfffffff0086e3f7c: stp	x0, x8, [sp, #16]
0xfffffff0086e3f80: mov	w8, #96
0xfffffff0086e3f84: adrp	x0, #-20787200
0xfffffff0086e3f88: add	x0, x0, #1773                   ; =1773
0xfffffff0086e3f8c: stp	x20, x8, [sp]
0xfffffff0086e3f90: bl	#360792 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3f94: b	#532 ; -> 0xfffffff0086e41a8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x65c
0xfffffff0086e3f98: mov	w0, #96
0xfffffff0086e3f9c: mov	w1, #4
0xfffffff0086e3fa0: bl	#-317220 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3fa4: cbz	w0, #796 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e3fa8: mov	w0, #96
0xfffffff0086e3fac: bl	#-317160 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3fb0: mov	x21, x0
0xfffffff0086e3fb4: bl	#167064 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3fb8: mov	x20, x0
0xfffffff0086e3fbc: mov	w0, #4
0xfffffff0086e3fc0: bl	#-317124 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3fc4: ldr	x8, [x19, #8]
0xfffffff0086e3fc8: ldr	x9, [x19, #32]
0xfffffff0086e3fcc: ldr	x10, [x9, #96]
0xfffffff0086e3fd0: cbz	w21, #480 ; -> 0xfffffff0086e41b0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x664
0xfffffff0086e3fd4: stp	x9, x10, [sp, #72]
0xfffffff0086e3fd8: adrp	x10, #-20787200
0xfffffff0086e3fdc: add	x10, x10, #1594                 ; =1594
0xfffffff0086e3fe0: stp	x19, x8, [sp, #56]
0xfffffff0086e3fe4: str	x10, [sp, #48]
0xfffffff0086e3fe8: mov	w8, #410
0xfffffff0086e3fec: b	#88 ; -> 0xfffffff0086e4044 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x4f8
0xfffffff0086e3ff0: mov	w0, #96
0xfffffff0086e3ff4: mov	w1, #4
0xfffffff0086e3ff8: bl	#-317308 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3ffc: cbz	w0, #708 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e4000: mov	w0, #96
0xfffffff0086e4004: bl	#-317248 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e4008: mov	x21, x0
0xfffffff0086e400c: bl	#166976 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e4010: mov	x20, x0
0xfffffff0086e4014: mov	w0, #4
0xfffffff0086e4018: bl	#-317212 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e401c: ldr	x8, [x19, #8]
0xfffffff0086e4020: ldr	x9, [x19, #32]
0xfffffff0086e4024: ldr	x10, [x9, #96]
0xfffffff0086e4028: cbz	w21, #484 ; -> 0xfffffff0086e420c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x6c0
0xfffffff0086e402c: stp	x9, x10, [sp, #72]
0xfffffff0086e4030: adrp	x10, #-20791296
0xfffffff0086e4034: add	x10, x10, #1594                 ; =1594
0xfffffff0086e4038: stp	x19, x8, [sp, #56]
0xfffffff0086e403c: str	x10, [sp, #48]
0xfffffff0086e4040: mov	w8, #428
0xfffffff0086e4044: adrp	x9, #-20791296
0xfffffff0086e4048: add	x9, x9, #1505                   ; =1505
0xfffffff0086e404c: stp	x9, x8, [sp, #32]
0xfffffff0086e4050: adrp	x8, #-20783104
0xfffffff0086e4054: add	x8, x8, #863                    ; =863
0xfffffff0086e4058: stp	x0, x8, [sp, #16]
0xfffffff0086e405c: mov	w8, #96
0xfffffff0086e4060: adrp	x0, #-20791296
0xfffffff0086e4064: add	x0, x0, #1525                   ; =1525
0xfffffff0086e4068: b	#220 ; -> 0xfffffff0086e4144 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x5f8
0xfffffff0086e406c: stp	x9, x10, [sp, #72]
0xfffffff0086e4070: stp	x19, x8, [sp, #56]
0xfffffff0086e4074: adrp	x8, #-20889600
0xfffffff0086e4078: add	x10, x8, #3699                  ; =3699
0xfffffff0086e407c: mov	w8, #450
0xfffffff0086e4080: adrp	x9, #-20791296
0xfffffff0086e4084: add	x9, x9, #1505                   ; =1505
0xfffffff0086e4088: stp	x8, x10, [sp, #40]
0xfffffff0086e408c: adrp	x8, #-20783104
0xfffffff0086e4090: add	x8, x8, #863                    ; =863
0xfffffff0086e4094: stp	x8, x9, [sp, #24]
0xfffffff0086e4098: mov	w8, #96
0xfffffff0086e409c: adrp	x3, #-20418560
0xfffffff0086e40a0: add	x3, x3, #3163                   ; =3163
0xfffffff0086e40a4: stp	x8, x0, [sp, #8]
0xfffffff0086e40a8: str	x20, [sp]
0xfffffff0086e40ac: adrp	x0, #-21336064
0xfffffff0086e40b0: add	x0, x0, #2064                   ; =2064
0xfffffff0086e40b4: adrp	x1, #-9121792
0xfffffff0086e40b8: ldr	x1, [x1, #1024]
0xfffffff0086e40bc: mov	w2, #0
0xfffffff0086e40c0: bl	#360264 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e40c4: mov	w20, #-1000
0xfffffff0086e40c8: b	#508 ; -> 0xfffffff0086e42c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x778
0xfffffff0086e40cc: mov	w0, #96
0xfffffff0086e40d0: mov	w1, #4
0xfffffff0086e40d4: bl	#-317528 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e40d8: cbz	w0, #488 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e40dc: mov	w0, #96
0xfffffff0086e40e0: bl	#-317468 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e40e4: mov	x21, x0
0xfffffff0086e40e8: bl	#166756 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e40ec: mov	x20, x0
0xfffffff0086e40f0: mov	w0, #4
0xfffffff0086e40f4: bl	#-317432 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e40f8: ldr	x8, [x19, #8]
0xfffffff0086e40fc: ldr	x9, [x19, #32]
0xfffffff0086e4100: ldr	x10, [x9, #96]
0xfffffff0086e4104: cbz	w21, #356 ; -> 0xfffffff0086e4268 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x71c
0xfffffff0086e4108: stp	x9, x10, [sp, #72]
0xfffffff0086e410c: adrp	x10, #-20791296
0xfffffff0086e4110: add	x10, x10, #1754                 ; =1754
0xfffffff0086e4114: stp	x19, x8, [sp, #56]
0xfffffff0086e4118: mov	w8, #478
0xfffffff0086e411c: adrp	x9, #-20791296
0xfffffff0086e4120: add	x9, x9, #1505                   ; =1505
0xfffffff0086e4124: stp	x8, x10, [sp, #40]
0xfffffff0086e4128: adrp	x8, #-20783104
0xfffffff0086e412c: add	x8, x8, #863                    ; =863
0xfffffff0086e4130: stp	x8, x9, [sp, #24]
0xfffffff0086e4134: str	x0, [sp, #16]
0xfffffff0086e4138: mov	w8, #96
0xfffffff0086e413c: adrp	x0, #-20791296
0xfffffff0086e4140: add	x0, x0, #1686                   ; =1686
0xfffffff0086e4144: stp	x20, x8, [sp]
0xfffffff0086e4148: bl	#360352 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e414c: b	#372 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e4150: stp	x10, x11, [sp, #80]
0xfffffff0086e4154: stp	x8, x9, [sp, #64]
0xfffffff0086e4158: adrp	x8, #-21004288
0xfffffff0086e415c: add	x8, x8, #437                    ; =437
0xfffffff0086e4160: stp	x8, x19, [sp, #48]
0xfffffff0086e4164: mov	w8, #486
0xfffffff0086e4168: adrp	x9, #-20791296
0xfffffff0086e416c: add	x9, x9, #1505                   ; =1505
0xfffffff0086e4170: stp	x9, x8, [sp, #32]
0xfffffff0086e4174: adrp	x8, #-20783104
0xfffffff0086e4178: add	x8, x8, #863                    ; =863
0xfffffff0086e417c: stp	x0, x8, [sp, #16]
0xfffffff0086e4180: mov	w8, #96
0xfffffff0086e4184: adrp	x3, #-20418560
0xfffffff0086e4188: add	x3, x3, #3302                   ; =3302
0xfffffff0086e418c: stp	x20, x8, [sp]
0xfffffff0086e4190: adrp	x0, #-21336064
0xfffffff0086e4194: add	x0, x0, #2064                   ; =2064
0xfffffff0086e4198: adrp	x1, #-9121792
0xfffffff0086e419c: ldr	x1, [x1, #1024]
0xfffffff0086e41a0: mov	w2, #0
0xfffffff0086e41a4: bl	#360036 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e41a8: mov	w20, #-1002
0xfffffff0086e41ac: b	#280 ; -> 0xfffffff0086e42c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x778
0xfffffff0086e41b0: stp	x9, x10, [sp, #72]
0xfffffff0086e41b4: stp	x19, x8, [sp, #56]
0xfffffff0086e41b8: adrp	x8, #-20791296
0xfffffff0086e41bc: add	x10, x8, #1594                  ; =1594
0xfffffff0086e41c0: mov	w8, #410
0xfffffff0086e41c4: adrp	x9, #-20791296
0xfffffff0086e41c8: add	x9, x9, #1505                   ; =1505
0xfffffff0086e41cc: stp	x8, x10, [sp, #40]
0xfffffff0086e41d0: adrp	x8, #-20783104
0xfffffff0086e41d4: add	x8, x8, #863                    ; =863
0xfffffff0086e41d8: stp	x8, x9, [sp, #24]
0xfffffff0086e41dc: mov	w8, #96
0xfffffff0086e41e0: adrp	x3, #-20418560
0xfffffff0086e41e4: add	x3, x3, #3027                   ; =3027
0xfffffff0086e41e8: stp	x8, x0, [sp, #8]
0xfffffff0086e41ec: str	x20, [sp]
0xfffffff0086e41f0: adrp	x0, #-21336064
0xfffffff0086e41f4: add	x0, x0, #2064                   ; =2064
0xfffffff0086e41f8: adrp	x1, #-9121792
0xfffffff0086e41fc: ldr	x1, [x1, #1024]
0xfffffff0086e4200: mov	w2, #0
0xfffffff0086e4204: bl	#359940 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e4208: b	#184 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e420c: stp	x9, x10, [sp, #72]
0xfffffff0086e4210: stp	x19, x8, [sp, #56]
0xfffffff0086e4214: adrp	x8, #-20791296
0xfffffff0086e4218: add	x10, x8, #1594                  ; =1594
0xfffffff0086e421c: mov	w8, #428
0xfffffff0086e4220: adrp	x9, #-20791296
0xfffffff0086e4224: add	x9, x9, #1505                   ; =1505
0xfffffff0086e4228: stp	x8, x10, [sp, #40]
0xfffffff0086e422c: adrp	x8, #-20783104
0xfffffff0086e4230: add	x8, x8, #863                    ; =863
0xfffffff0086e4234: stp	x8, x9, [sp, #24]
0xfffffff0086e4238: mov	w8, #96
0xfffffff0086e423c: adrp	x3, #-20418560
0xfffffff0086e4240: add	x3, x3, #3095                   ; =3095
0xfffffff0086e4244: stp	x8, x0, [sp, #8]
0xfffffff0086e4248: str	x20, [sp]
0xfffffff0086e424c: adrp	x0, #-21336064
0xfffffff0086e4250: add	x0, x0, #2064                   ; =2064
0xfffffff0086e4254: adrp	x1, #-9121792
0xfffffff0086e4258: ldr	x1, [x1, #1024]
0xfffffff0086e425c: mov	w2, #0
0xfffffff0086e4260: bl	#359848 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e4264: b	#92 ; -> 0xfffffff0086e42c0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x774
0xfffffff0086e4268: stp	x9, x10, [sp, #72]
0xfffffff0086e426c: stp	x19, x8, [sp, #56]
0xfffffff0086e4270: adrp	x8, #-20791296
0xfffffff0086e4274: add	x10, x8, #1754                  ; =1754
0xfffffff0086e4278: mov	w8, #478
0xfffffff0086e427c: adrp	x9, #-20791296
0xfffffff0086e4280: add	x9, x9, #1505                   ; =1505
0xfffffff0086e4284: stp	x8, x10, [sp, #40]
0xfffffff0086e4288: adrp	x8, #-20783104
0xfffffff0086e428c: add	x8, x8, #863                    ; =863
0xfffffff0086e4290: stp	x8, x9, [sp, #24]
0xfffffff0086e4294: mov	w8, #96
0xfffffff0086e4298: adrp	x3, #-20418560
0xfffffff0086e429c: add	x3, x3, #3235                   ; =3235
0xfffffff0086e42a0: stp	x8, x0, [sp, #8]
0xfffffff0086e42a4: str	x20, [sp]
0xfffffff0086e42a8: adrp	x0, #-21336064
0xfffffff0086e42ac: add	x0, x0, #2064                   ; =2064
0xfffffff0086e42b0: adrp	x1, #-9121792
0xfffffff0086e42b4: ldr	x1, [x1, #1024]
0xfffffff0086e42b8: mov	w2, #0
0xfffffff0086e42bc: bl	#359756 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e42c0: mov	w20, #-1003
0xfffffff0086e42c4: ldr	x21, [x27, #8]
0xfffffff0086e42c8: cbz	x21, #32 ; -> 0xfffffff0086e42e8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x79c
0xfffffff0086e42cc: mov	x0, x21
0xfffffff0086e42d0: bl	#-1388596 ; -> 0xfffffff00859129c __ZN7AVE_HwC8PrintAllEjjiPKci+0x450
0xfffffff0086e42d4: adrp	x0, #-9134080
0xfffffff0086e42d8: add	x0, x0, #2096                   ; =2096
0xfffffff0086e42dc: mov	x1, x21
0xfffffff0086e42e0: bl	#358152 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e42e4: str	xzr, [x27, #8]
0xfffffff0086e42e8: ldr	x21, [x27]
0xfffffff0086e42ec: cbz	x21, #32 ; -> 0xfffffff0086e430c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x7c0
0xfffffff0086e42f0: mov	x0, x21
0xfffffff0086e42f4: bl	#-1452924 ; -> 0xfffffff008581778 __ZN8AVE_DDPBC1Ejj13_E_HEVC_Level15_E_HEVC_Profilejbbjj+0xbc
0xfffffff0086e42f8: adrp	x0, #-9134080
0xfffffff0086e42fc: add	x0, x0, #2160                   ; =2160
0xfffffff0086e4300: mov	x1, x21
0xfffffff0086e4304: bl	#358116 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e4308: str	xzr, [x27]
0xfffffff0086e430c: mov	w0, #96
0xfffffff0086e4310: mov	w1, #7
0xfffffff0086e4314: bl	#-318104 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e4318: cbz	w0, #164 ; -> 0xfffffff0086e43bc __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x870
0xfffffff0086e431c: mov	w0, #96
0xfffffff0086e4320: bl	#-318044 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e4324: mov	x22, x0
0xfffffff0086e4328: bl	#166180 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e432c: mov	x21, x0
0xfffffff0086e4330: mov	w0, #7
0xfffffff0086e4334: bl	#-318008 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e4338: ldr	x8, [x19, #8]
0xfffffff0086e433c: cbz	w22, #56 ; -> 0xfffffff0086e4374 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x828
0xfffffff0086e4340: stp	x8, x20, [sp, #48]
0xfffffff0086e4344: adrp	x8, #-20791296
0xfffffff0086e4348: add	x8, x8, #1505                   ; =1505
0xfffffff0086e434c: stp	x8, x19, [sp, #32]
0xfffffff0086e4350: adrp	x8, #-20783104
0xfffffff0086e4354: add	x8, x8, #863                    ; =863
0xfffffff0086e4358: stp	x0, x8, [sp, #16]
0xfffffff0086e435c: mov	w8, #96
0xfffffff0086e4360: adrp	x0, #-21020672
0xfffffff0086e4364: add	x0, x0, #705                    ; =705
0xfffffff0086e4368: stp	x21, x8, [sp]
0xfffffff0086e436c: bl	#359804 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e4370: b	#76 ; -> 0xfffffff0086e43bc __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x870
0xfffffff0086e4374: mov	x9, x20
0xfffffff0086e4378: stp	x8, x9, [sp, #48]
0xfffffff0086e437c: adrp	x8, #-20791296
0xfffffff0086e4380: add	x8, x8, #1505                   ; =1505
0xfffffff0086e4384: stp	x8, x19, [sp, #32]
0xfffffff0086e4388: adrp	x8, #-20783104
0xfffffff0086e438c: add	x8, x8, #863                    ; =863
0xfffffff0086e4390: stp	x0, x8, [sp, #16]
0xfffffff0086e4394: mov	w8, #96
0xfffffff0086e4398: stp	x21, x8, [sp]
0xfffffff0086e439c: adrp	x0, #-21336064
0xfffffff0086e43a0: add	x0, x0, #2064                   ; =2064
0xfffffff0086e43a4: adrp	x1, #-9121792
0xfffffff0086e43a8: ldr	x1, [x1, #1024]
0xfffffff0086e43ac: adrp	x3, #-20418560
0xfffffff0086e43b0: add	x3, x3, #3380                   ; =3380
0xfffffff0086e43b4: mov	w2, #0
0xfffffff0086e43b8: bl	#359504 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e43bc: mov	x0, x20
0xfffffff0086e43c0: ldp	x29, x30, [sp, #224]
0xfffffff0086e43c4: ldp	x20, x19, [sp, #208]
0xfffffff0086e43c8: ldp	x22, x21, [sp, #192]
0xfffffff0086e43cc: ldp	x24, x23, [sp, #176]
0xfffffff0086e43d0: ldp	x26, x25, [sp, #160]
0xfffffff0086e43d4: ldp	x28, x27, [sp, #144]
0xfffffff0086e43d8: add	sp, sp, #240                    ; =240
0xfffffff0086e43dc: retab
0xfffffff0086e43e0: hint	#34
0xfffffff0086e43e4: pacibsp
0xfffffff0086e43e8: sub	sp, sp, #112                    ; =112
0xfffffff0086e43ec: stp	x22, x21, [sp, #64]
0xfffffff0086e43f0: stp	x20, x19, [sp, #80]
0xfffffff0086e43f4: stp	x29, x30, [sp, #96]
0xfffffff0086e43f8: add	x29, sp, #96                    ; =96
0xfffffff0086e43fc: mov	x19, x0
0xfffffff0086e4400: mov	w0, #96
0xfffffff0086e4404: mov	w1, #6
0xfffffff0086e4408: bl	#-318348 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e440c: cbz	w0, #160 ; -> 0xfffffff0086e44ac __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x960
0xfffffff0086e4410: mov	w0, #96
0xfffffff0086e4414: bl	#-318288 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e4418: mov	x21, x0
0xfffffff0086e441c: bl	#165936 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e4420: mov	x20, x0
0xfffffff0086e4424: mov	w0, #6
0xfffffff0086e4428: bl	#-318252 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e442c: ldr	x8, [x19, #8]
0xfffffff0086e4430: cbz	w21, #56 ; -> 0xfffffff0086e4468 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x91c
0xfffffff0086e4434: stp	x19, x8, [sp, #40]
0xfffffff0086e4438: adrp	x8, #-20791296
0xfffffff0086e443c: add	x9, x8, #1852                   ; =1852
0xfffffff0086e4440: adrp	x8, #-20783104
0xfffffff0086e4444: add	x8, x8, #863                    ; =863
0xfffffff0086e4448: stp	x8, x9, [sp, #24]
0xfffffff0086e444c: str	x0, [sp, #16]
0xfffffff0086e4450: mov	w8, #96
0xfffffff0086e4454: adrp	x0, #-21024768
0xfffffff0086e4458: add	x0, x0, #1935                   ; =1935
0xfffffff0086e445c: stp	x20, x8, [sp]
0xfffffff0086e4460: bl	#359560 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e4464: b	#72 ; -> 0xfffffff0086e44ac __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x960
0xfffffff0086e4468: stp	x19, x8, [sp, #40]
0xfffffff0086e446c: adrp	x8, #-20791296
0xfffffff0086e4470: add	x9, x8, #1852                   ; =1852
0xfffffff0086e4474: adrp	x8, #-20783104
0xfffffff0086e4478: add	x8, x8, #863                    ; =863
0xfffffff0086e447c: stp	x8, x9, [sp, #24]
0xfffffff0086e4480: mov	w8, #96
0xfffffff0086e4484: stp	x8, x0, [sp, #8]
0xfffffff0086e4488: str	x20, [sp]
0xfffffff0086e448c: adrp	x0, #-21336064
0xfffffff0086e4490: add	x0, x0, #2064                   ; =2064
0xfffffff0086e4494: adrp	x1, #-9121792
0xfffffff0086e4498: ldr	x1, [x1, #1024]
0xfffffff0086e449c: adrp	x3, #-20418560
0xfffffff0086e44a0: add	x3, x3, #3420                   ; =3420
0xfffffff0086e44a4: mov	w2, #0
0xfffffff0086e44a8: bl	#359264 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e44ac: mov	w0, #96
0xfffffff0086e44b0: mov	w1, #6
0xfffffff0086e44b4: bl	#-318520 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e44b8: cbz	w0, #160 ; -> 0xfffffff0086e4558 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xa0c
0xfffffff0086e44bc: mov	w0, #96
0xfffffff0086e44c0: bl	#-318460 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e44c4: mov	x21, x0
0xfffffff0086e44c8: bl	#165764 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e44cc: mov	x20, x0
0xfffffff0086e44d0: mov	w0, #6
0xfffffff0086e44d4: bl	#-318424 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e44d8: ldr	x8, [x19, #8]
0xfffffff0086e44dc: cbz	w21, #56 ; -> 0xfffffff0086e4514 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0x9c8
0xfffffff0086e44e0: stp	x8, xzr, [sp, #48]
0xfffffff0086e44e4: adrp	x8, #-20791296
0xfffffff0086e44e8: add	x8, x8, #1852                   ; =1852
0xfffffff0086e44ec: stp	x8, x19, [sp, #32]
0xfffffff0086e44f0: adrp	x8, #-20783104
0xfffffff0086e44f4: add	x8, x8, #863                    ; =863
0xfffffff0086e44f8: stp	x0, x8, [sp, #16]
0xfffffff0086e44fc: mov	w8, #96
0xfffffff0086e4500: adrp	x0, #-21024768
0xfffffff0086e4504: add	x0, x0, #2023                   ; =2023
0xfffffff0086e4508: stp	x20, x8, [sp]
0xfffffff0086e450c: bl	#359388 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e4510: b	#72 ; -> 0xfffffff0086e4558 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xa0c
0xfffffff0086e4514: stp	x8, xzr, [sp, #48]
0xfffffff0086e4518: adrp	x8, #-20791296
0xfffffff0086e451c: add	x8, x8, #1852                   ; =1852
0xfffffff0086e4520: stp	x8, x19, [sp, #32]
0xfffffff0086e4524: adrp	x8, #-20783104
0xfffffff0086e4528: add	x8, x8, #863                    ; =863
0xfffffff0086e452c: stp	x0, x8, [sp, #16]
0xfffffff0086e4530: mov	w8, #96
0xfffffff0086e4534: stp	x20, x8, [sp]
0xfffffff0086e4538: adrp	x0, #-21336064
0xfffffff0086e453c: add	x0, x0, #2064                   ; =2064
0xfffffff0086e4540: adrp	x1, #-9121792
0xfffffff0086e4544: ldr	x1, [x1, #1024]
0xfffffff0086e4548: adrp	x3, #-20418560
0xfffffff0086e454c: add	x3, x3, #3457                   ; =3457
0xfffffff0086e4550: mov	w2, #0
0xfffffff0086e4554: bl	#359092 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e4558: mov	w0, #0
0xfffffff0086e455c: ldp	x29, x30, [sp, #96]
0xfffffff0086e4560: ldp	x20, x19, [sp, #80]
0xfffffff0086e4564: ldp	x22, x21, [sp, #64]
0xfffffff0086e4568: add	sp, sp, #112                    ; =112
0xfffffff0086e456c: retab
0xfffffff0086e4570: hint	#34
0xfffffff0086e4574: pacibsp
0xfffffff0086e4578: sub	sp, sp, #112                    ; =112
0xfffffff0086e457c: stp	x22, x21, [sp, #64]
0xfffffff0086e4580: stp	x20, x19, [sp, #80]
0xfffffff0086e4584: stp	x29, x30, [sp, #96]
0xfffffff0086e4588: add	x29, sp, #96                    ; =96
0xfffffff0086e458c: mov	x19, x0
0xfffffff0086e4590: mov	w0, #96
0xfffffff0086e4594: mov	w1, #6
0xfffffff0086e4598: bl	#-318748 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e459c: cbz	w0, #160 ; -> 0xfffffff0086e463c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xaf0
0xfffffff0086e45a0: mov	w0, #96
0xfffffff0086e45a4: bl	#-318688 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e45a8: mov	x21, x0
0xfffffff0086e45ac: bl	#165536 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e45b0: mov	x20, x0
0xfffffff0086e45b4: mov	w0, #6
0xfffffff0086e45b8: bl	#-318652 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e45bc: ldr	x8, [x19, #8]
0xfffffff0086e45c0: cbz	w21, #56 ; -> 0xfffffff0086e45f8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xaac
0xfffffff0086e45c4: stp	x19, x8, [sp, #40]
0xfffffff0086e45c8: adrp	x8, #-20791296
0xfffffff0086e45cc: add	x9, x8, #1873                   ; =1873
0xfffffff0086e45d0: adrp	x8, #-20783104
0xfffffff0086e45d4: add	x8, x8, #863                    ; =863
0xfffffff0086e45d8: stp	x8, x9, [sp, #24]
0xfffffff0086e45dc: str	x0, [sp, #16]
0xfffffff0086e45e0: mov	w8, #96
0xfffffff0086e45e4: adrp	x0, #-21024768
0xfffffff0086e45e8: add	x0, x0, #1935                   ; =1935
0xfffffff0086e45ec: stp	x20, x8, [sp]
0xfffffff0086e45f0: bl	#359160 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e45f4: b	#72 ; -> 0xfffffff0086e463c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xaf0
0xfffffff0086e45f8: stp	x19, x8, [sp, #40]
0xfffffff0086e45fc: adrp	x8, #-20791296
0xfffffff0086e4600: add	x9, x8, #1873                   ; =1873
0xfffffff0086e4604: adrp	x8, #-20783104
0xfffffff0086e4608: add	x8, x8, #863                    ; =863
0xfffffff0086e460c: stp	x8, x9, [sp, #24]
0xfffffff0086e4610: mov	w8, #96
0xfffffff0086e4614: stp	x8, x0, [sp, #8]
0xfffffff0086e4618: str	x20, [sp]
0xfffffff0086e461c: adrp	x0, #-21336064
0xfffffff0086e4620: add	x0, x0, #2064                   ; =2064
0xfffffff0086e4624: adrp	x1, #-9121792
0xfffffff0086e4628: ldr	x1, [x1, #1024]
0xfffffff0086e462c: adrp	x3, #-20418560
0xfffffff0086e4630: add	x3, x3, #3496                   ; =3496
0xfffffff0086e4634: mov	w2, #0
0xfffffff0086e4638: bl	#358864 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e463c: mov	w0, #96
0xfffffff0086e4640: mov	w1, #6
0xfffffff0086e4644: bl	#-318920 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e4648: cbz	w0, #160 ; -> 0xfffffff0086e46e8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xb9c
0xfffffff0086e464c: mov	w0, #96
0xfffffff0086e4650: bl	#-318860 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e4654: mov	x21, x0
0xfffffff0086e4658: bl	#165364 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e465c: mov	x20, x0
0xfffffff0086e4660: mov	w0, #6
0xfffffff0086e4664: bl	#-318824 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e4668: ldr	x8, [x19, #8]
0xfffffff0086e466c: cbz	w21, #56 ; -> 0xfffffff0086e46a4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xb58
0xfffffff0086e4670: stp	x8, xzr, [sp, #48]
0xfffffff0086e4674: adrp	x8, #-20791296
0xfffffff0086e4678: add	x8, x8, #1873                   ; =1873
0xfffffff0086e467c: stp	x8, x19, [sp, #32]
0xfffffff0086e4680: adrp	x8, #-20783104
0xfffffff0086e4684: add	x8, x8, #863                    ; =863
0xfffffff0086e4688: stp	x0, x8, [sp, #16]
0xfffffff0086e468c: mov	w8, #96
0xfffffff0086e4690: adrp	x0, #-21024768
0xfffffff0086e4694: add	x0, x0, #2023                   ; =2023
0xfffffff0086e4698: stp	x20, x8, [sp]
0xfffffff0086e469c: bl	#358988 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e46a0: b	#72 ; -> 0xfffffff0086e46e8 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xb9c
0xfffffff0086e46a4: stp	x8, xzr, [sp, #48]
0xfffffff0086e46a8: adrp	x8, #-20791296
0xfffffff0086e46ac: add	x8, x8, #1873                   ; =1873
0xfffffff0086e46b0: stp	x8, x19, [sp, #32]
0xfffffff0086e46b4: adrp	x8, #-20783104
0xfffffff0086e46b8: add	x8, x8, #863                    ; =863
0xfffffff0086e46bc: stp	x0, x8, [sp, #16]
0xfffffff0086e46c0: mov	w8, #96
0xfffffff0086e46c4: stp	x20, x8, [sp]
0xfffffff0086e46c8: adrp	x0, #-21336064
0xfffffff0086e46cc: add	x0, x0, #2064                   ; =2064
0xfffffff0086e46d0: adrp	x1, #-9121792
0xfffffff0086e46d4: ldr	x1, [x1, #1024]
0xfffffff0086e46d8: adrp	x3, #-20418560
0xfffffff0086e46dc: add	x3, x3, #3533                   ; =3533
0xfffffff0086e46e0: mov	w2, #0
0xfffffff0086e46e4: bl	#358692 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e46e8: mov	w0, #0
0xfffffff0086e46ec: ldp	x29, x30, [sp, #96]
0xfffffff0086e46f0: ldp	x20, x19, [sp, #80]
0xfffffff0086e46f4: ldp	x22, x21, [sp, #64]
0xfffffff0086e46f8: add	sp, sp, #112                    ; =112
0xfffffff0086e46fc: retab
0xfffffff0086e4700: hint	#34
0xfffffff0086e4704: pacibsp
0xfffffff0086e4708: sub	sp, sp, #112                    ; =112
0xfffffff0086e470c: stp	x22, x21, [sp, #64]
0xfffffff0086e4710: stp	x20, x19, [sp, #80]
0xfffffff0086e4714: stp	x29, x30, [sp, #96]
0xfffffff0086e4718: add	x29, sp, #96                    ; =96
0xfffffff0086e471c: mov	x19, x0
0xfffffff0086e4720: add	x22, x0, #28, lsl #12           ; =114688
0xfffffff0086e4724: mov	w0, #96
0xfffffff0086e4728: mov	w1, #6
0xfffffff0086e472c: bl	#-319152 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e4730: cbz	w0, #160 ; -> 0xfffffff0086e47d0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xc84
0xfffffff0086e4734: mov	w0, #96
0xfffffff0086e4738: bl	#-319092 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e473c: mov	x21, x0
0xfffffff0086e4740: bl	#165132 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e4744: mov	x20, x0
0xfffffff0086e4748: mov	w0, #6
0xfffffff0086e474c: bl	#-319056 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e4750: ldr	x8, [x19, #8]
0xfffffff0086e4754: cbz	w21, #56 ; -> 0xfffffff0086e478c __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xc40
0xfffffff0086e4758: stp	x19, x8, [sp, #40]
0xfffffff0086e475c: adrp	x8, #-20791296
0xfffffff0086e4760: add	x9, x8, #1894                   ; =1894
0xfffffff0086e4764: adrp	x8, #-20783104
0xfffffff0086e4768: add	x8, x8, #863                    ; =863
0xfffffff0086e476c: stp	x8, x9, [sp, #24]
0xfffffff0086e4770: str	x0, [sp, #16]
0xfffffff0086e4774: mov	w8, #96
0xfffffff0086e4778: adrp	x0, #-21024768
0xfffffff0086e477c: add	x0, x0, #1935                   ; =1935
0xfffffff0086e4780: stp	x20, x8, [sp]
0xfffffff0086e4784: bl	#358756 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e4788: b	#72 ; -> 0xfffffff0086e47d0 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xc84
0xfffffff0086e478c: stp	x19, x8, [sp, #40]
0xfffffff0086e4790: adrp	x8, #-20791296
0xfffffff0086e4794: add	x9, x8, #1894                   ; =1894
0xfffffff0086e4798: adrp	x8, #-20783104
0xfffffff0086e479c: add	x8, x8, #863                    ; =863
0xfffffff0086e47a0: stp	x8, x9, [sp, #24]
0xfffffff0086e47a4: mov	w8, #96
0xfffffff0086e47a8: stp	x8, x0, [sp, #8]
0xfffffff0086e47ac: str	x20, [sp]
0xfffffff0086e47b0: adrp	x0, #-21336064
0xfffffff0086e47b4: add	x0, x0, #2064                   ; =2064
0xfffffff0086e47b8: adrp	x1, #-9121792
0xfffffff0086e47bc: ldr	x1, [x1, #1024]
0xfffffff0086e47c0: adrp	x3, #-20418560
0xfffffff0086e47c4: add	x3, x3, #3572                   ; =3572
0xfffffff0086e47c8: mov	w2, #0
0xfffffff0086e47cc: bl	#358460 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e47d0: ldr	x20, [x22, #400]
0xfffffff0086e47d4: cbz	x20, #32 ; -> 0xfffffff0086e47f4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xca8
0xfffffff0086e47d8: mov	x0, x20
0xfffffff0086e47dc: bl	#-1389888 ; -> 0xfffffff00859129c __ZN7AVE_HwC8PrintAllEjjiPKci+0x450
0xfffffff0086e47e0: adrp	x0, #-9134080
0xfffffff0086e47e4: add	x0, x0, #2096                   ; =2096
0xfffffff0086e47e8: mov	x1, x20
0xfffffff0086e47ec: bl	#356860 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e47f0: str	xzr, [x22, #400]
0xfffffff0086e47f4: ldr	x20, [x22, #392]
0xfffffff0086e47f8: cbz	x20, #32 ; -> 0xfffffff0086e4818 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xccc
0xfffffff0086e47fc: mov	x0, x20
0xfffffff0086e4800: bl	#-1454216 ; -> 0xfffffff008581778 __ZN8AVE_DDPBC1Ejj13_E_HEVC_Level15_E_HEVC_Profilejbbjj+0xbc
0xfffffff0086e4804: adrp	x0, #-9134080
0xfffffff0086e4808: add	x0, x0, #2160                   ; =2160
0xfffffff0086e480c: mov	x1, x20
0xfffffff0086e4810: bl	#356824 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e4814: str	xzr, [x22, #392]
0xfffffff0086e4818: mov	w0, #96
0xfffffff0086e481c: mov	w1, #6
0xfffffff0086e4820: bl	#-319396 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e4824: cbz	w0, #160 ; -> 0xfffffff0086e48c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xd78
0xfffffff0086e4828: mov	w0, #96
0xfffffff0086e482c: bl	#-319336 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e4830: mov	x21, x0
0xfffffff0086e4834: bl	#164888 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e4838: mov	x20, x0
0xfffffff0086e483c: mov	w0, #6
0xfffffff0086e4840: bl	#-319300 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e4844: ldr	x8, [x19, #8]
0xfffffff0086e4848: cbz	w21, #56 ; -> 0xfffffff0086e4880 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xd34
0xfffffff0086e484c: stp	x8, xzr, [sp, #48]
0xfffffff0086e4850: adrp	x8, #-20791296
0xfffffff0086e4854: add	x8, x8, #1894                   ; =1894
0xfffffff0086e4858: stp	x8, x19, [sp, #32]
0xfffffff0086e485c: adrp	x8, #-20783104
0xfffffff0086e4860: add	x8, x8, #863                    ; =863
0xfffffff0086e4864: stp	x0, x8, [sp, #16]
0xfffffff0086e4868: mov	w8, #96
0xfffffff0086e486c: adrp	x0, #-21024768
0xfffffff0086e4870: add	x0, x0, #2023                   ; =2023
0xfffffff0086e4874: stp	x20, x8, [sp]
0xfffffff0086e4878: bl	#358512 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e487c: b	#72 ; -> 0xfffffff0086e48c4 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xd78
0xfffffff0086e4880: stp	x8, xzr, [sp, #48]
0xfffffff0086e4884: adrp	x8, #-20791296
0xfffffff0086e4888: add	x8, x8, #1894                   ; =1894
0xfffffff0086e488c: stp	x8, x19, [sp, #32]
0xfffffff0086e4890: adrp	x8, #-20783104
0xfffffff0086e4894: add	x8, x8, #863                    ; =863
0xfffffff0086e4898: stp	x0, x8, [sp, #16]
0xfffffff0086e489c: mov	w8, #96
0xfffffff0086e48a0: stp	x20, x8, [sp]
0xfffffff0086e48a4: adrp	x0, #-21336064
0xfffffff0086e48a8: add	x0, x0, #2064                   ; =2064
0xfffffff0086e48ac: adrp	x1, #-9121792
0xfffffff0086e48b0: ldr	x1, [x1, #1024]
0xfffffff0086e48b4: adrp	x3, #-20418560
0xfffffff0086e48b8: add	x3, x3, #3609                   ; =3609
0xfffffff0086e48bc: mov	w2, #0
0xfffffff0086e48c0: bl	#358216 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e48c4: mov	w0, #0
0xfffffff0086e48c8: ldp	x29, x30, [sp, #96]
0xfffffff0086e48cc: ldp	x20, x19, [sp, #80]
0xfffffff0086e48d0: ldp	x22, x21, [sp, #64]
0xfffffff0086e48d4: add	sp, sp, #112                    ; =112
0xfffffff0086e48d8: retab
