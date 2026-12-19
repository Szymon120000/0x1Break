00000000fffffff0086f7c58 <__ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline>:
fffffff0086f7c58: hint	#34
fffffff0086f7c5c: pacibsp
fffffff0086f7c60: sub	sp, sp, #160                    ; =160
fffffff0086f7c64: stp	x26, x25, [sp, #80]
fffffff0086f7c68: stp	x24, x23, [sp, #96]
fffffff0086f7c6c: stp	x22, x21, [sp, #112]
fffffff0086f7c70: stp	x20, x19, [sp, #128]
fffffff0086f7c74: stp	x29, x30, [sp, #144]
fffffff0086f7c78: add	x29, sp, #144                   ; =144
fffffff0086f7c7c: mov	x20, x1
fffffff0086f7c80: mov	x19, x0
fffffff0086f7c84: mov	w0, #127
fffffff0086f7c88: mov	w1, #6
fffffff0086f7c8c: bl	#-398352	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7c90: cbz	w0, #164	 ; -> 0xfffffff0086f7d34 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0xdc
fffffff0086f7c94: mov	w0, #127
fffffff0086f7c98: bl	#-398292	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7c9c: mov	x22, x0
fffffff0086f7ca0: bl	#85932	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7ca4: mov	x21, x0
fffffff0086f7ca8: mov	w0, #6
fffffff0086f7cac: bl	#-398256	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7cb0: ldr	x8, [x19]
fffffff0086f7cb4: cbz	w22, #56	 ; -> 0xfffffff0086f7cec __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x94
fffffff0086f7cb8: stp	x8, x20, [sp, #48]
fffffff0086f7cbc: adrp	x8, #-20852736
fffffff0086f7cc0: add	x8, x8, #3171                   ; =3171
fffffff0086f7cc4: stp	x8, x19, [sp, #32]
fffffff0086f7cc8: adrp	x8, #-20848640
fffffff0086f7ccc: add	x8, x8, #533                    ; =533
fffffff0086f7cd0: stp	x0, x8, [sp, #16]
fffffff0086f7cd4: mov	w8, #127
fffffff0086f7cd8: adrp	x0, #-21098496
fffffff0086f7cdc: add	x0, x0, #705                    ; =705
fffffff0086f7ce0: stp	x21, x8, [sp]
fffffff0086f7ce4: bl	#279556	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7ce8: b	#76	 ; -> 0xfffffff0086f7d34 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0xdc
fffffff0086f7cec: mov	x9, x20
fffffff0086f7cf0: stp	x8, x9, [sp, #48]
fffffff0086f7cf4: adrp	x8, #-20852736
fffffff0086f7cf8: add	x8, x8, #3171                   ; =3171
fffffff0086f7cfc: stp	x8, x19, [sp, #32]
fffffff0086f7d00: adrp	x8, #-20848640
fffffff0086f7d04: add	x8, x8, #533                    ; =533
fffffff0086f7d08: stp	x0, x8, [sp, #16]
fffffff0086f7d0c: mov	w8, #127
fffffff0086f7d10: stp	x21, x8, [sp]
fffffff0086f7d14: adrp	x0, #-21413888
fffffff0086f7d18: add	x0, x0, #2064                   ; =2064
fffffff0086f7d1c: adrp	x1, #-9199616
fffffff0086f7d20: ldr	x1, [x1, #1024]
fffffff0086f7d24: adrp	x3, #-20475904
fffffff0086f7d28: add	x3, x3, #64                     ; =64
fffffff0086f7d2c: mov	w2, #0
fffffff0086f7d30: bl	#279256	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f7d34: ldr	x0, [x19, #8]
fffffff0086f7d38: bl	#-1478756	 ; -> 0xfffffff00858ecd4 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x2c4
fffffff0086f7d3c: ldr	x22, [x19, #16]
fffffff0086f7d40: stp	w20, wzr, [x19, #24]
fffffff0086f7d44: cmp	w20, #3                         ; =3
fffffff0086f7d48: b.eq	#408	 ; -> 0xfffffff0086f7ee0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x288
fffffff0086f7d4c: cmp	w20, #2                         ; =2
fffffff0086f7d50: b.ne	#628	 ; -> 0xfffffff0086f7fc4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x36c
fffffff0086f7d54: ldr	w8, [x22, #8032]
fffffff0086f7d58: cmp	w8, #1                          ; =1
fffffff0086f7d5c: b.lt	#160	 ; -> 0xfffffff0086f7dfc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x1a4
fffffff0086f7d60: adrp	x0, #-9211904
fffffff0086f7d64: add	x0, x0, #2864                   ; =2864
fffffff0086f7d68: bl	#277728	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7d6c: ldr	x8, [x19]
fffffff0086f7d70: ldrsw	x3, [x19, #28]
fffffff0086f7d74: add	x1, x8, x3
fffffff0086f7d78: mov	w2, #4
fffffff0086f7d7c: bl	#-91660	 ; -> 0xfffffff0086e1770 __Z26AVE_Client_DMV_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x408
fffffff0086f7d80: add	x21, x19, #32                   ; =32
fffffff0086f7d84: ldrsw	x8, [x19, #28]
fffffff0086f7d88: lsl	x9, x8, #3
fffffff0086f7d8c: cmp	x9, w9, sxtw
fffffff0086f7d90: add	x10, x21, w9, sxtw
fffffff0086f7d94: add	x16, x21, x9
fffffff0086f7d98: movk	x16, #11181, lsl #48
fffffff0086f7d9c: csel	x10, x10, x16, eq
fffffff0086f7da0: str	x0, [x10]
fffffff0086f7da4: cbz	x0, #1068	 ; -> 0xfffffff0086f81d0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x578
fffffff0086f7da8: add	w8, w8, #1                      ; =1
fffffff0086f7dac: str	w8, [x19, #28]
fffffff0086f7db0: adrp	x0, #-9211904
fffffff0086f7db4: add	x0, x0, #2928                   ; =2928
fffffff0086f7db8: bl	#277648	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7dbc: ldr	x8, [x19]
fffffff0086f7dc0: ldrsw	x3, [x19, #28]
fffffff0086f7dc4: add	x1, x8, x3
fffffff0086f7dc8: mov	w2, #8
fffffff0086f7dcc: bl	#-1320936	 ; -> 0xfffffff0085b55e4 __Z18AVE_TaskCmd_CreatePviS_j+0xb30
fffffff0086f7dd0: ldrsw	x8, [x19, #28]
fffffff0086f7dd4: lsl	x9, x8, #3
fffffff0086f7dd8: cmp	x9, w9, sxtw
fffffff0086f7ddc: add	x10, x21, w9, sxtw
fffffff0086f7de0: add	x16, x21, x9
fffffff0086f7de4: movk	x16, #11181, lsl #48
fffffff0086f7de8: csel	x10, x10, x16, eq
fffffff0086f7dec: str	x0, [x10]
fffffff0086f7df0: cbz	x0, #1152	 ; -> 0xfffffff0086f8270 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x618
fffffff0086f7df4: add	w8, w8, #1                      ; =1
fffffff0086f7df8: str	w8, [x19, #28]
fffffff0086f7dfc: adrp	x0, #-9211904
fffffff0086f7e00: add	x0, x0, #2992                   ; =2992
fffffff0086f7e04: bl	#277572	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7e08: ldr	x8, [x19]
fffffff0086f7e0c: ldrsw	x3, [x19, #28]
fffffff0086f7e10: add	x1, x8, x3
fffffff0086f7e14: mov	w2, #9
fffffff0086f7e18: bl	#-1467108	 ; -> 0xfffffff008591b34 __ZN7AVE_DRC10calcRefNumEbjjb+0x2b8
fffffff0086f7e1c: add	x21, x19, #32                   ; =32
fffffff0086f7e20: ldrsw	x8, [x19, #28]
fffffff0086f7e24: lsl	x9, x8, #3
fffffff0086f7e28: cmp	x9, w9, sxtw
fffffff0086f7e2c: add	x10, x21, w9, sxtw
fffffff0086f7e30: add	x16, x21, x9
fffffff0086f7e34: movk	x16, #11181, lsl #48
fffffff0086f7e38: csel	x10, x10, x16, eq
fffffff0086f7e3c: str	x0, [x10]
fffffff0086f7e40: cbz	x0, #992	 ; -> 0xfffffff0086f8220 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x5c8
fffffff0086f7e44: add	w8, w8, #1                      ; =1
fffffff0086f7e48: str	w8, [x19, #28]
fffffff0086f7e4c: adrp	x0, #-9211904
fffffff0086f7e50: add	x0, x0, #2864                   ; =2864
fffffff0086f7e54: bl	#277492	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7e58: ldr	x8, [x19]
fffffff0086f7e5c: ldrsw	x3, [x19, #28]
fffffff0086f7e60: add	x1, x8, x3
fffffff0086f7e64: mov	w2, #1
fffffff0086f7e68: bl	#-91896	 ; -> 0xfffffff0086e1770 __Z26AVE_Client_DMV_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x408
fffffff0086f7e6c: ldrsw	x8, [x19, #28]
fffffff0086f7e70: lsl	x9, x8, #3
fffffff0086f7e74: cmp	x9, w9, sxtw
fffffff0086f7e78: add	x10, x21, w9, sxtw
fffffff0086f7e7c: add	x16, x21, x9
fffffff0086f7e80: movk	x16, #11181, lsl #48
fffffff0086f7e84: csel	x10, x10, x16, eq
fffffff0086f7e88: str	x0, [x10]
fffffff0086f7e8c: cbnz	x0, #416	 ; -> 0xfffffff0086f802c __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x3d4
fffffff0086f7e90: mov	w0, #127
fffffff0086f7e94: mov	w1, #4
fffffff0086f7e98: bl	#-398876	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7e9c: cbz	w0, #1092	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f7ea0: mov	w0, #127
fffffff0086f7ea4: bl	#-398816	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7ea8: mov	x22, x0
fffffff0086f7eac: bl	#85408	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7eb0: mov	x21, x0
fffffff0086f7eb4: mov	w0, #4
fffffff0086f7eb8: bl	#-398780	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7ebc: ldr	x8, [x19]
fffffff0086f7ec0: ldr	w9, [x19, #28]
fffffff0086f7ec4: cbz	w22, #2024	 ; -> 0xfffffff0086f86ac __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0xa54
fffffff0086f7ec8: stp	x8, x9, [sp, #56]
fffffff0086f7ecc: str	x19, [sp, #48]
fffffff0086f7ed0: adrp	x8, #-20852736
fffffff0086f7ed4: add	x8, x8, #3250                   ; =3250
fffffff0086f7ed8: mov	w9, #163
fffffff0086f7edc: b	#992	 ; -> 0xfffffff0086f82bc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x664
fffffff0086f7ee0: adrp	x0, #-9211904
fffffff0086f7ee4: add	x0, x0, #2864                   ; =2864
fffffff0086f7ee8: bl	#277344	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7eec: ldr	x8, [x19]
fffffff0086f7ef0: ldrsw	x3, [x19, #28]
fffffff0086f7ef4: add	x1, x8, x3
fffffff0086f7ef8: mov	w2, #1
fffffff0086f7efc: bl	#-92044	 ; -> 0xfffffff0086e1770 __Z26AVE_Client_DMV_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x408
fffffff0086f7f00: add	x21, x19, #32                   ; =32
fffffff0086f7f04: ldrsw	x8, [x19, #28]
fffffff0086f7f08: lsl	x9, x8, #3
fffffff0086f7f0c: cmp	x9, w9, sxtw
fffffff0086f7f10: add	x10, x21, w9, sxtw
fffffff0086f7f14: add	x16, x21, x9
fffffff0086f7f18: movk	x16, #11181, lsl #48
fffffff0086f7f1c: csel	x10, x10, x16, eq
fffffff0086f7f20: str	x0, [x10]
fffffff0086f7f24: cbz	x0, #504	 ; -> 0xfffffff0086f811c __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x4c4
fffffff0086f7f28: add	w8, w8, #1                      ; =1
fffffff0086f7f2c: str	w8, [x19, #28]
fffffff0086f7f30: adrp	x0, #-9211904
fffffff0086f7f34: add	x0, x0, #3056                   ; =3056
fffffff0086f7f38: bl	#277264	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f7f3c: ldr	x8, [x19]
fffffff0086f7f40: ldrsw	x3, [x19, #28]
fffffff0086f7f44: add	x1, x8, x3
fffffff0086f7f48: mov	w2, #10
fffffff0086f7f4c: bl	#-1478716	 ; -> 0xfffffff00858ef10 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x500
fffffff0086f7f50: ldrsw	x8, [x19, #28]
fffffff0086f7f54: lsl	x9, x8, #3
fffffff0086f7f58: cmp	x9, w9, sxtw
fffffff0086f7f5c: add	x10, x21, w9, sxtw
fffffff0086f7f60: add	x16, x21, x9
fffffff0086f7f64: movk	x16, #11181, lsl #48
fffffff0086f7f68: csel	x10, x10, x16, eq
fffffff0086f7f6c: str	x0, [x10]
fffffff0086f7f70: cbnz	x0, #188	 ; -> 0xfffffff0086f802c __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x3d4
fffffff0086f7f74: mov	w0, #127
fffffff0086f7f78: mov	w1, #4
fffffff0086f7f7c: bl	#-399104	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7f80: cbz	w0, #864	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f7f84: mov	w0, #127
fffffff0086f7f88: bl	#-399044	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7f8c: mov	x22, x0
fffffff0086f7f90: bl	#85180	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7f94: mov	x21, x0
fffffff0086f7f98: mov	w0, #4
fffffff0086f7f9c: bl	#-399008	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7fa0: ldr	x8, [x19]
fffffff0086f7fa4: ldr	w9, [x19, #28]
fffffff0086f7fa8: cbz	w22, #1368	 ; -> 0xfffffff0086f8500 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x8a8
fffffff0086f7fac: stp	x8, x9, [sp, #56]
fffffff0086f7fb0: str	x19, [sp, #48]
fffffff0086f7fb4: adrp	x8, #-20852736
fffffff0086f7fb8: add	x8, x8, #3250                   ; =3250
fffffff0086f7fbc: mov	w9, #179
fffffff0086f7fc0: b	#764	 ; -> 0xfffffff0086f82bc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x664
fffffff0086f7fc4: ldr	w8, [x22, #616]
fffffff0086f7fc8: sub	w8, w8, #2                      ; =2
fffffff0086f7fcc: cmp	w8, #3                          ; =3
fffffff0086f7fd0: b.hi	#44	 ; -> 0xfffffff0086f7ffc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x3a4
fffffff0086f7fd4: adrp	x9, #-21114880
fffffff0086f7fd8: add	x9, x9, #2784                   ; =2784
fffffff0086f7fdc: ubfiz	x8, x8, #2, #32
fffffff0086f7fe0: cmp	x8, w8, sxtw
fffffff0086f7fe4: add	x10, x9, w8, sxtw
fffffff0086f7fe8: add	x16, x9, x8
fffffff0086f7fec: movk	x16, #11181, lsl #48
fffffff0086f7ff0: csel	x10, x10, x16, eq
fffffff0086f7ff4: ldr	w21, [x10]
fffffff0086f7ff8: b	#8	 ; -> 0xfffffff0086f8000 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x3a8
fffffff0086f7ffc: mov	w21, #1
fffffff0086f8000: adrp	x0, #-9216000
fffffff0086f8004: add	x0, x0, #2864                   ; =2864
fffffff0086f8008: bl	#277056	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086f800c: ldr	x8, [x19]
fffffff0086f8010: ldrsw	x3, [x19, #28]
fffffff0086f8014: add	x1, x8, x3
fffffff0086f8018: mov	x2, x21
fffffff0086f801c: bl	#-92332	 ; -> 0xfffffff0086e1770 __Z26AVE_Client_DMV_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x408
fffffff0086f8020: str	x0, [x19, #32]
fffffff0086f8024: cbz	x0, #328	 ; -> 0xfffffff0086f816c __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x514
fffffff0086f8028: ldr	w8, [x19, #28]
fffffff0086f802c: add	w9, w8, #1                      ; =1
fffffff0086f8030: str	w9, [x19, #28]
fffffff0086f8034: tbnz	w8, #31, #224	 ; -> 0xfffffff0086f8114 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x4bc
fffffff0086f8038: mov	x25, #0
fffffff0086f803c: add	x26, x19, #32                   ; =32
fffffff0086f8040: adrp	x23, #-20856832
fffffff0086f8044: add	x23, x23, #3171                 ; =3171
fffffff0086f8048: ldr	x0, [x26, x25, lsl #3]
fffffff0086f804c: ldr	w8, [x0, #16]
fffffff0086f8050: sub	w9, w8, #1                      ; =1
fffffff0086f8054: cmp	w9, #6                          ; =6
fffffff0086f8058: b.hs	#104	 ; -> 0xfffffff0086f80c0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x468
fffffff0086f805c: ldp	x1, x2, [x22, #32]
fffffff0086f8060: ldp	x3, x4, [x22, #56]
fffffff0086f8064: ldr	x5, [x22, #48]
fffffff0086f8068: ldr	x7, [x22, #80]
fffffff0086f806c: mov	x6, x22
fffffff0086f8070: bl	#-91500	 ; -> 0xfffffff0086e1b04 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History
fffffff0086f8074: mov	x21, x0
fffffff0086f8078: cbnz	w0, #1324	 ; -> 0xfffffff0086f85a4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x94c
fffffff0086f807c: ldr	x0, [x26, x25, lsl #3]
fffffff0086f8080: ldr	x16, [x0]
fffffff0086f8084: mov	x17, x0
fffffff0086f8088: movk	x17, #33523, lsl #48
fffffff0086f808c: autda	x16, x17
fffffff0086f8090: ldr	x8, [x16, #120]!
fffffff0086f8094: mov	w1, #127
fffffff0086f8098: mov	w2, #6
fffffff0086f809c: mov	x3, x23
fffffff0086f80a0: mov	w4, #246
fffffff0086f80a4: movk	x16, #22858, lsl #48
fffffff0086f80a8: blraa	x8, x16
fffffff0086f80ac: add	x25, x25, #1                    ; =1
fffffff0086f80b0: ldrsw	x8, [x19, #28]
fffffff0086f80b4: cmp	x25, x8
fffffff0086f80b8: b.ge	#92	 ; -> 0xfffffff0086f8114 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x4bc
fffffff0086f80bc: b	#-116	 ; -> 0xfffffff0086f8048 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x3f0
fffffff0086f80c0: cmp	w8, #8                          ; =8
fffffff0086f80c4: b.eq	#40	 ; -> 0xfffffff0086f80ec __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x494
fffffff0086f80c8: cmp	w8, #9                          ; =9
fffffff0086f80cc: b.eq	#52	 ; -> 0xfffffff0086f8100 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x4a8
fffffff0086f80d0: cmp	w8, #10                         ; =10
fffffff0086f80d4: b.ne	#1228	 ; -> 0xfffffff0086f85a0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x948
fffffff0086f80d8: ldr	x1, [x22, #48]
fffffff0086f80dc: ldr	x3, [x22, #80]
fffffff0086f80e0: mov	x2, x22
fffffff0086f80e4: bl	#-1477904	 ; -> 0xfffffff00858f3d4 __ZN13AVE_MD_Crypto4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x434
fffffff0086f80e8: b	#-116	 ; -> 0xfffffff0086f8074 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x41c
fffffff0086f80ec: ldr	x1, [x22, #48]
fffffff0086f80f0: ldr	x3, [x22, #80]
fffffff0086f80f4: mov	x2, x22
fffffff0086f80f8: bl	#-1320516	 ; -> 0xfffffff0085b5ab4 __ZN13AVE_MD_LACost4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x42c
fffffff0086f80fc: b	#-136	 ; -> 0xfffffff0086f8074 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x41c
fffffff0086f8100: ldr	x1, [x22, #48]
fffffff0086f8104: ldr	x3, [x22, #80]
fffffff0086f8108: mov	x2, x22
fffffff0086f810c: bl	#-1466800	 ; -> 0xfffffff008591f5c __ZN12AVE_MD_LAGOP4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x388
fffffff0086f8110: b	#-156	 ; -> 0xfffffff0086f8074 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x41c
fffffff0086f8114: mov	w21, #0
fffffff0086f8118: b	#540	 ; -> 0xfffffff0086f8334 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x6dc
fffffff0086f811c: mov	w0, #127
fffffff0086f8120: mov	w1, #4
fffffff0086f8124: bl	#-399528	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f8128: cbz	w0, #440	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f812c: mov	w0, #127
fffffff0086f8130: bl	#-399468	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f8134: mov	x22, x0
fffffff0086f8138: bl	#84756	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f813c: mov	x21, x0
fffffff0086f8140: mov	w0, #4
fffffff0086f8144: bl	#-399432	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f8148: ldr	x8, [x19]
fffffff0086f814c: ldr	w9, [x19, #28]
fffffff0086f8150: cbz	w22, #708	 ; -> 0xfffffff0086f8414 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x7bc
fffffff0086f8154: stp	x8, x9, [sp, #56]
fffffff0086f8158: str	x19, [sp, #48]
fffffff0086f815c: adrp	x8, #-20856832
fffffff0086f8160: add	x8, x8, #3250                   ; =3250
fffffff0086f8164: mov	w9, #172
fffffff0086f8168: b	#340	 ; -> 0xfffffff0086f82bc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x664
fffffff0086f816c: mov	w0, #127
fffffff0086f8170: mov	w1, #4
fffffff0086f8174: bl	#-399608	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f8178: cbz	w0, #360	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f817c: mov	w0, #127
fffffff0086f8180: bl	#-399548	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f8184: mov	x22, x0
fffffff0086f8188: bl	#84676	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f818c: mov	x21, x0
fffffff0086f8190: mov	w0, #4
fffffff0086f8194: bl	#-399512	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f8198: ldr	x8, [x19]
fffffff0086f819c: cbz	w22, #712	 ; -> 0xfffffff0086f8464 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x80c
fffffff0086f81a0: stp	x19, x8, [sp, #48]
fffffff0086f81a4: adrp	x8, #-20856832
fffffff0086f81a8: add	x8, x8, #3341                   ; =3341
fffffff0086f81ac: mov	w9, #206
fffffff0086f81b0: stp	x9, x8, [sp, #32]
fffffff0086f81b4: adrp	x8, #-20856832
fffffff0086f81b8: add	x8, x8, #3171                   ; =3171
fffffff0086f81bc: stp	x0, x8, [sp, #16]
fffffff0086f81c0: mov	w8, #127
fffffff0086f81c4: adrp	x0, #-20856832
fffffff0086f81c8: add	x0, x0, #3277                   ; =3277
fffffff0086f81cc: b	#268	 ; -> 0xfffffff0086f82d8 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x680
fffffff0086f81d0: mov	w0, #127
fffffff0086f81d4: mov	w1, #4
fffffff0086f81d8: bl	#-399708	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f81dc: cbz	w0, #260	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f81e0: mov	w0, #127
fffffff0086f81e4: bl	#-399648	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f81e8: mov	x22, x0
fffffff0086f81ec: bl	#84576	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f81f0: mov	x21, x0
fffffff0086f81f4: mov	w0, #4
fffffff0086f81f8: bl	#-399612	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f81fc: ldr	x8, [x19]
fffffff0086f8200: ldr	w9, [x19, #28]
fffffff0086f8204: cbz	w22, #684	 ; -> 0xfffffff0086f84b0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x858
fffffff0086f8208: stp	x8, x9, [sp, #56]
fffffff0086f820c: str	x19, [sp, #48]
fffffff0086f8210: adrp	x8, #-20856832
fffffff0086f8214: add	x8, x8, #3250                   ; =3250
fffffff0086f8218: mov	w9, #141
fffffff0086f821c: b	#160	 ; -> 0xfffffff0086f82bc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x664
fffffff0086f8220: mov	w0, #127
fffffff0086f8224: mov	w1, #4
fffffff0086f8228: bl	#-399788	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f822c: cbz	w0, #180	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f8230: mov	w0, #127
fffffff0086f8234: bl	#-399728	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f8238: mov	x22, x0
fffffff0086f823c: bl	#84496	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f8240: mov	x21, x0
fffffff0086f8244: mov	w0, #4
fffffff0086f8248: bl	#-399692	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f824c: ldr	x8, [x19]
fffffff0086f8250: ldr	w9, [x19, #28]
fffffff0086f8254: cbz	w22, #764	 ; -> 0xfffffff0086f8550 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x8f8
fffffff0086f8258: stp	x8, x9, [sp, #56]
fffffff0086f825c: str	x19, [sp, #48]
fffffff0086f8260: adrp	x8, #-20856832
fffffff0086f8264: add	x8, x8, #3250                   ; =3250
fffffff0086f8268: mov	w9, #156
fffffff0086f826c: b	#80	 ; -> 0xfffffff0086f82bc __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x664
fffffff0086f8270: mov	w0, #127
fffffff0086f8274: mov	w1, #4
fffffff0086f8278: bl	#-399868	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f827c: cbz	w0, #100	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f8280: mov	w0, #127
fffffff0086f8284: bl	#-399808	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f8288: mov	x22, x0
fffffff0086f828c: bl	#84416	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f8290: mov	x21, x0
fffffff0086f8294: mov	w0, #4
fffffff0086f8298: bl	#-399772	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f829c: ldr	x8, [x19]
fffffff0086f82a0: ldr	w9, [x19, #28]
fffffff0086f82a4: cbz	w22, #952	 ; -> 0xfffffff0086f865c __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0xa04
fffffff0086f82a8: stp	x8, x9, [sp, #56]
fffffff0086f82ac: str	x19, [sp, #48]
fffffff0086f82b0: adrp	x8, #-20856832
fffffff0086f82b4: add	x8, x8, #3250                   ; =3250
fffffff0086f82b8: mov	w9, #148
fffffff0086f82bc: stp	x9, x8, [sp, #32]
fffffff0086f82c0: adrp	x8, #-20856832
fffffff0086f82c4: add	x8, x8, #3171                   ; =3171
fffffff0086f82c8: stp	x0, x8, [sp, #16]
fffffff0086f82cc: mov	w8, #127
fffffff0086f82d0: adrp	x0, #-20856832
fffffff0086f82d4: add	x0, x0, #3181                   ; =3181
fffffff0086f82d8: stp	x21, x8, [sp]
fffffff0086f82dc: bl	#278028	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f82e0: mov	w21, #-1003
fffffff0086f82e4: ldr	w8, [x19, #28]
fffffff0086f82e8: cmp	w8, #1                          ; =1
fffffff0086f82ec: b.lt	#68	 ; -> 0xfffffff0086f8330 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x6d8
fffffff0086f82f0: mov	x22, #0
fffffff0086f82f4: add	x23, x19, #32                   ; =32
fffffff0086f82f8: ldr	x0, [x23, x22, lsl #3]
fffffff0086f82fc: cbz	x0, #40	 ; -> 0xfffffff0086f8324 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x6cc
fffffff0086f8300: ldr	x16, [x0]
fffffff0086f8304: mov	x17, x0
fffffff0086f8308: movk	x17, #33523, lsl #48
fffffff0086f830c: autda	x16, x17
fffffff0086f8310: ldr	x8, [x16, #8]!
fffffff0086f8314: movk	x16, #41823, lsl #48
fffffff0086f8318: blraa	x8, x16
fffffff0086f831c: str	xzr, [x23, x22, lsl #3]
fffffff0086f8320: ldr	w8, [x19, #28]
fffffff0086f8324: add	x22, x22, #1                    ; =1
fffffff0086f8328: cmp	x22, w8, sxtw
fffffff0086f832c: b.lt	#-52	 ; -> 0xfffffff0086f82f8 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x6a0
fffffff0086f8330: str	wzr, [x19, #28]
fffffff0086f8334: ldr	x0, [x19, #8]
fffffff0086f8338: bl	#-1480228	 ; -> 0xfffffff00858ed14 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x304
fffffff0086f833c: mov	w0, #127
fffffff0086f8340: mov	w1, #6
fffffff0086f8344: bl	#-400072	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f8348: cbz	w0, #172	 ; -> 0xfffffff0086f83f4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x79c
fffffff0086f834c: mov	w0, #127
fffffff0086f8350: bl	#-400012	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f8354: mov	x23, x0
fffffff0086f8358: bl	#84212	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f835c: mov	x22, x0
fffffff0086f8360: mov	w0, #6
fffffff0086f8364: bl	#-399976	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f8368: ldr	x8, [x19]
fffffff0086f836c: mov	x9, x21
fffffff0086f8370: cbz	w23, #60	 ; -> 0xfffffff0086f83ac __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x754
fffffff0086f8374: stp	x20, x9, [sp, #56]
fffffff0086f8378: stp	x19, x8, [sp, #40]
fffffff0086f837c: adrp	x8, #-20856832
fffffff0086f8380: add	x9, x8, #3171                   ; =3171
fffffff0086f8384: adrp	x8, #-20852736
fffffff0086f8388: add	x8, x8, #533                    ; =533
fffffff0086f838c: stp	x8, x9, [sp, #24]
fffffff0086f8390: str	x0, [sp, #16]
fffffff0086f8394: mov	w8, #127
fffffff0086f8398: adrp	x0, #-21102592
fffffff0086f839c: add	x0, x0, #857                    ; =857
fffffff0086f83a0: stp	x22, x8, [sp]
fffffff0086f83a4: bl	#277828	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f83a8: b	#76	 ; -> 0xfffffff0086f83f4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x79c
fffffff0086f83ac: stp	x20, x9, [sp, #56]
fffffff0086f83b0: stp	x19, x8, [sp, #40]
fffffff0086f83b4: adrp	x8, #-20856832
fffffff0086f83b8: add	x9, x8, #3171                   ; =3171
fffffff0086f83bc: adrp	x8, #-20852736
fffffff0086f83c0: add	x8, x8, #533                    ; =533
fffffff0086f83c4: stp	x8, x9, [sp, #24]
fffffff0086f83c8: mov	w8, #127
fffffff0086f83cc: stp	x8, x0, [sp, #8]
fffffff0086f83d0: str	x22, [sp]
fffffff0086f83d4: adrp	x0, #-21417984
fffffff0086f83d8: add	x0, x0, #2064                   ; =2064
fffffff0086f83dc: adrp	x1, #-9203712
fffffff0086f83e0: ldr	x1, [x1, #1024]
fffffff0086f83e4: adrp	x3, #-20480000
fffffff0086f83e8: add	x3, x3, #645                    ; =645
fffffff0086f83ec: mov	w2, #0
fffffff0086f83f0: bl	#277528	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f83f4: mov	x0, x21
fffffff0086f83f8: ldp	x29, x30, [sp, #144]
fffffff0086f83fc: ldp	x20, x19, [sp, #128]
fffffff0086f8400: ldp	x22, x21, [sp, #112]
fffffff0086f8404: ldp	x24, x23, [sp, #96]
fffffff0086f8408: ldp	x26, x25, [sp, #80]
fffffff0086f840c: add	sp, sp, #160                    ; =160
fffffff0086f8410: retab
fffffff0086f8414: stp	x8, x9, [sp, #56]
fffffff0086f8418: adrp	x8, #-20856832
fffffff0086f841c: add	x8, x8, #3250                   ; =3250
fffffff0086f8420: mov	w9, #172
fffffff0086f8424: stp	x8, x19, [sp, #40]
fffffff0086f8428: adrp	x8, #-20856832
fffffff0086f842c: add	x8, x8, #3171                   ; =3171
fffffff0086f8430: stp	x8, x9, [sp, #24]
fffffff0086f8434: mov	w8, #127
fffffff0086f8438: stp	x8, x0, [sp, #8]
fffffff0086f843c: str	x21, [sp]
fffffff0086f8440: adrp	x0, #-21417984
fffffff0086f8444: add	x0, x0, #2064                   ; =2064
fffffff0086f8448: adrp	x1, #-9203712
fffffff0086f844c: ldr	x1, [x1, #1024]
fffffff0086f8450: adrp	x3, #-20480000
fffffff0086f8454: add	x3, x3, #376                    ; =376
fffffff0086f8458: mov	w2, #0
fffffff0086f845c: bl	#277420	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f8460: b	#-384	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f8464: stp	x19, x8, [sp, #48]
fffffff0086f8468: adrp	x8, #-20856832
fffffff0086f846c: add	x8, x8, #3341                   ; =3341
fffffff0086f8470: mov	w9, #206
fffffff0086f8474: stp	x9, x8, [sp, #32]
fffffff0086f8478: adrp	x8, #-20856832
fffffff0086f847c: add	x8, x8, #3171                   ; =3171
fffffff0086f8480: stp	x0, x8, [sp, #16]
fffffff0086f8484: mov	w8, #127
fffffff0086f8488: stp	x21, x8, [sp]
fffffff0086f848c: adrp	x0, #-21417984
fffffff0086f8490: add	x0, x0, #2064                   ; =2064
fffffff0086f8494: adrp	x1, #-9203712
fffffff0086f8498: ldr	x1, [x1, #1024]
fffffff0086f849c: adrp	x3, #-20480000
fffffff0086f84a0: add	x3, x3, #512                    ; =512
fffffff0086f84a4: mov	w2, #0
fffffff0086f84a8: bl	#277344	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f84ac: b	#-460	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f84b0: stp	x8, x9, [sp, #56]
fffffff0086f84b4: adrp	x8, #-20856832
fffffff0086f84b8: add	x8, x8, #3250                   ; =3250
fffffff0086f84bc: mov	w9, #141
fffffff0086f84c0: stp	x8, x19, [sp, #40]
fffffff0086f84c4: adrp	x8, #-20856832
fffffff0086f84c8: add	x8, x8, #3171                   ; =3171
fffffff0086f84cc: stp	x8, x9, [sp, #24]
fffffff0086f84d0: mov	w8, #127
fffffff0086f84d4: stp	x8, x0, [sp, #8]
fffffff0086f84d8: str	x21, [sp]
fffffff0086f84dc: adrp	x0, #-21417984
fffffff0086f84e0: add	x0, x0, #2064                   ; =2064
fffffff0086f84e4: adrp	x1, #-9203712
fffffff0086f84e8: ldr	x1, [x1, #1024]
fffffff0086f84ec: adrp	x3, #-20480000
fffffff0086f84f0: add	x3, x3, #104                    ; =104
fffffff0086f84f4: mov	w2, #0
fffffff0086f84f8: bl	#277264	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f84fc: b	#-540	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f8500: stp	x8, x9, [sp, #56]
fffffff0086f8504: adrp	x8, #-20856832
fffffff0086f8508: add	x8, x8, #3250                   ; =3250
fffffff0086f850c: mov	w9, #179
fffffff0086f8510: stp	x8, x19, [sp, #40]
fffffff0086f8514: adrp	x8, #-20856832
fffffff0086f8518: add	x8, x8, #3171                   ; =3171
fffffff0086f851c: stp	x8, x9, [sp, #24]
fffffff0086f8520: mov	w8, #127
fffffff0086f8524: stp	x8, x0, [sp, #8]
fffffff0086f8528: str	x21, [sp]
fffffff0086f852c: adrp	x0, #-21417984
fffffff0086f8530: add	x0, x0, #2064                   ; =2064
fffffff0086f8534: adrp	x1, #-9203712
fffffff0086f8538: ldr	x1, [x1, #1024]
fffffff0086f853c: adrp	x3, #-20480000
fffffff0086f8540: add	x3, x3, #444                    ; =444
fffffff0086f8544: mov	w2, #0
fffffff0086f8548: bl	#277184	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f854c: b	#-620	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f8550: stp	x8, x9, [sp, #56]
fffffff0086f8554: adrp	x8, #-20856832
fffffff0086f8558: add	x8, x8, #3250                   ; =3250
fffffff0086f855c: mov	w9, #156
fffffff0086f8560: stp	x8, x19, [sp, #40]
fffffff0086f8564: adrp	x8, #-20856832
fffffff0086f8568: add	x8, x8, #3171                   ; =3171
fffffff0086f856c: stp	x8, x9, [sp, #24]
fffffff0086f8570: mov	w8, #127
fffffff0086f8574: stp	x8, x0, [sp, #8]
fffffff0086f8578: str	x21, [sp]
fffffff0086f857c: adrp	x0, #-21417984
fffffff0086f8580: add	x0, x0, #2064                   ; =2064
fffffff0086f8584: adrp	x1, #-9203712
fffffff0086f8588: ldr	x1, [x1, #1024]
fffffff0086f858c: adrp	x3, #-20480000
fffffff0086f8590: add	x3, x3, #240                    ; =240
fffffff0086f8594: mov	w2, #0
fffffff0086f8598: bl	#277104	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f859c: b	#-700	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f85a0: mov	w21, #-1002
fffffff0086f85a4: mov	w0, #127
fffffff0086f85a8: mov	w1, #4
fffffff0086f85ac: bl	#-400688	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f85b0: cbz	w0, #-716	 ; -> 0xfffffff0086f82e4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x68c
fffffff0086f85b4: mov	w0, #127
fffffff0086f85b8: bl	#-400628	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f85bc: mov	x24, x0
fffffff0086f85c0: bl	#83596	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f85c4: mov	x22, x0
fffffff0086f85c8: mov	w0, #4
fffffff0086f85cc: bl	#-400592	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f85d0: ldr	x8, [x19]
fffffff0086f85d4: ldr	x9, [x26, x25, lsl #3]
fffffff0086f85d8: cbz	w24, #56	 ; -> 0xfffffff0086f8610 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x9b8
fffffff0086f85dc: stp	x9, x21, [sp, #64]
fffffff0086f85e0: adrp	x9, #-21102592
fffffff0086f85e4: add	x9, x9, #2322                   ; =2322
fffffff0086f85e8: stp	x19, x8, [sp, #48]
fffffff0086f85ec: mov	w8, #244
fffffff0086f85f0: stp	x8, x9, [sp, #32]
fffffff0086f85f4: stp	x0, x23, [sp, #16]
fffffff0086f85f8: mov	w8, #127
fffffff0086f85fc: adrp	x0, #-20856832
fffffff0086f8600: add	x0, x0, #3363                   ; =3363
fffffff0086f8604: stp	x22, x8, [sp]
fffffff0086f8608: bl	#277216	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f860c: b	#-808	 ; -> 0xfffffff0086f82e4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x68c
fffffff0086f8610: mov	x10, x21
fffffff0086f8614: stp	x9, x10, [sp, #64]
fffffff0086f8618: stp	x19, x8, [sp, #48]
fffffff0086f861c: adrp	x8, #-21102592
fffffff0086f8620: add	x8, x8, #2322                   ; =2322
fffffff0086f8624: mov	w9, #244
fffffff0086f8628: stp	x9, x8, [sp, #32]
fffffff0086f862c: stp	x0, x23, [sp, #16]
fffffff0086f8630: mov	w8, #127
fffffff0086f8634: stp	x22, x8, [sp]
fffffff0086f8638: adrp	x0, #-21417984
fffffff0086f863c: add	x0, x0, #2064                   ; =2064
fffffff0086f8640: adrp	x1, #-9203712
fffffff0086f8644: ldr	x1, [x1, #1024]
fffffff0086f8648: adrp	x3, #-20480000
fffffff0086f864c: add	x3, x3, #575                    ; =575
fffffff0086f8650: mov	w2, #0
fffffff0086f8654: bl	#276916	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f8658: b	#-884	 ; -> 0xfffffff0086f82e4 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x68c
fffffff0086f865c: stp	x8, x9, [sp, #56]
fffffff0086f8660: adrp	x8, #-20856832
fffffff0086f8664: add	x8, x8, #3250                   ; =3250
fffffff0086f8668: mov	w9, #148
fffffff0086f866c: stp	x8, x19, [sp, #40]
fffffff0086f8670: adrp	x8, #-20856832
fffffff0086f8674: add	x8, x8, #3171                   ; =3171
fffffff0086f8678: stp	x8, x9, [sp, #24]
fffffff0086f867c: mov	w8, #127
fffffff0086f8680: stp	x8, x0, [sp, #8]
fffffff0086f8684: str	x21, [sp]
fffffff0086f8688: adrp	x0, #-21417984
fffffff0086f868c: add	x0, x0, #2064                   ; =2064
fffffff0086f8690: adrp	x1, #-9203712
fffffff0086f8694: ldr	x1, [x1, #1024]
fffffff0086f8698: adrp	x3, #-20480000
fffffff0086f869c: add	x3, x3, #172                    ; =172
fffffff0086f86a0: mov	w2, #0
fffffff0086f86a4: bl	#276836	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f86a8: b	#-968	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688
fffffff0086f86ac: stp	x8, x9, [sp, #56]
fffffff0086f86b0: adrp	x8, #-20856832
fffffff0086f86b4: add	x8, x8, #3250                   ; =3250
fffffff0086f86b8: mov	w9, #163
fffffff0086f86bc: stp	x8, x19, [sp, #40]
fffffff0086f86c0: adrp	x8, #-20856832
fffffff0086f86c4: add	x8, x8, #3171                   ; =3171
fffffff0086f86c8: stp	x8, x9, [sp, #24]
fffffff0086f86cc: mov	w8, #127
fffffff0086f86d0: stp	x8, x0, [sp, #8]
fffffff0086f86d4: str	x21, [sp]
fffffff0086f86d8: adrp	x0, #-21417984
fffffff0086f86dc: add	x0, x0, #2064                   ; =2064
fffffff0086f86e0: adrp	x1, #-9203712
fffffff0086f86e4: ldr	x1, [x1, #1024]
fffffff0086f86e8: adrp	x3, #-20480000
fffffff0086f86ec: add	x3, x3, #308                    ; =308
fffffff0086f86f0: mov	w2, #0
fffffff0086f86f4: bl	#276756	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f86f8: b	#-1048	 ; -> 0xfffffff0086f82e0 __ZN12AVE_Pipeline9ConstructE15_E_AVE_Pipeline+0x688

