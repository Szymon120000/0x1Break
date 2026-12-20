00000000fffffff0086877f4 <__ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii>:
fffffff0086877f4: hint	#34
fffffff0086877f8: pacibsp
fffffff0086877fc: sub	sp, sp, #256                    ; =256
fffffff008687800: stp	x28, x27, [sp, #160]
fffffff008687804: stp	x26, x25, [sp, #176]
fffffff008687808: stp	x24, x23, [sp, #192]
fffffff00868780c: stp	x22, x21, [sp, #208]
fffffff008687810: stp	x20, x19, [sp, #224]
fffffff008687814: stp	x29, x30, [sp, #240]
fffffff008687818: add	x29, sp, #240                   ; =240
fffffff00868781c: mov	x22, x5
fffffff008687820: mov	x20, x4
fffffff008687824: mov	x21, x3
fffffff008687828: mov	x27, x2
fffffff00868782c: mov	x28, x1
fffffff008687830: mov	x23, x0
fffffff008687834: mov	w0, #212
fffffff008687838: mov	w1, #6
fffffff00868783c: bl	#61504	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687840: cbz	w0, #172	 ; -> 0xfffffff0086878ec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
fffffff008687844: mov	w0, #212
fffffff008687848: bl	#61564	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff00868784c: mov	x26, x0
fffffff008687850: bl	#545788	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687854: mov	x24, x0
fffffff008687858: mov	w0, #6
fffffff00868785c: bl	#61600	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687860: cbz	w26, #60	 ; -> 0xfffffff00868789c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xa8
fffffff008687864: stp	x21, x22, [sp, #56]
fffffff008687868: stp	x28, x27, [sp, #40]
fffffff00868786c: adrp	x8, #-20643840
fffffff008687870: add	x9, x8, #1692                   ; =1692
fffffff008687874: adrp	x8, #-20451328
fffffff008687878: add	x8, x8, #473                    ; =473
fffffff00868787c: stp	x8, x9, [sp, #24]
fffffff008687880: str	x0, [sp, #16]
fffffff008687884: mov	w8, #212
fffffff008687888: adrp	x0, #-20455424
fffffff00868788c: add	x0, x0, #10                     ; =10
fffffff008687890: stp	x24, x8, [sp]
fffffff008687894: bl	#739412	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008687898: b	#84	 ; -> 0xfffffff0086878ec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
fffffff00868789c: mov	x8, x22
fffffff0086878a0: str	x8, [sp, #64]
fffffff0086878a4: mov	x8, x21
fffffff0086878a8: stp	x27, x8, [sp, #48]
fffffff0086878ac: adrp	x8, #-20643840
fffffff0086878b0: add	x8, x8, #1692                   ; =1692
fffffff0086878b4: stp	x8, x28, [sp, #32]
fffffff0086878b8: adrp	x8, #-20451328
fffffff0086878bc: add	x8, x8, #473                    ; =473
fffffff0086878c0: stp	x0, x8, [sp, #16]
fffffff0086878c4: mov	w8, #212
fffffff0086878c8: stp	x24, x8, [sp]
fffffff0086878cc: adrp	x0, #-20955136
fffffff0086878d0: add	x0, x0, #2064                   ; =2064
fffffff0086878d4: adrp	x1, #-8740864
fffffff0086878d8: ldr	x1, [x1, #1024]
fffffff0086878dc: adrp	x3, #-20111360
fffffff0086878e0: add	x3, x3, #3114                   ; =3114
fffffff0086878e4: mov	w2, #0
fffffff0086878e8: bl	#739104	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086878ec: movi	v0.2d, #0000000000000000
fffffff0086878f0: str	w21, [x23, #16]
fffffff0086878f4: fmov	d0, d0
fffffff0086878f8: stur	q0, [x23, #24]
fffffff0086878fc: stp	x28, x27, [x23]
fffffff008687900: ldr	w8, [x27, #8036]
fffffff008687904: cmp	w8, #20                         ; =20
fffffff008687908: stur	w20, [x29, #-112]
fffffff00868790c: b.ne	#12	 ; -> 0xfffffff008687918 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x124
fffffff008687910: mov	w19, #0
fffffff008687914: b	#32	 ; -> 0xfffffff008687934 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x140
fffffff008687918: cmp	w21, #2                         ; =2
fffffff00868791c: b.ne	#20	 ; -> 0xfffffff008687930 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13c
fffffff008687920: ldr	w8, [x27, #620]
fffffff008687924: cmp	w8, #2                          ; =2
fffffff008687928: cset	w19, ne
fffffff00868792c: b	#28	 ; -> 0xfffffff008687948 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x154
fffffff008687930: mov	w19, #1
fffffff008687934: cmp	w21, #1                         ; =1
fffffff008687938: b.eq	#72	 ; -> 0xfffffff008687980 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x18c
fffffff00868793c: mov	x0, x27
fffffff008687940: cmp	w21, #2                         ; =2
fffffff008687944: b.ne	#76	 ; -> 0xfffffff008687990 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
fffffff008687948: mov	w8, #56840
fffffff00868794c: mov	w9, #48264
fffffff008687950: mov	w10, #39689
fffffff008687954: mov	w11, #32405
fffffff008687958: add	x8, x27, x8
fffffff00868795c: add	x9, x27, x9
fffffff008687960: add	x11, x27, x11
fffffff008687964: strb	w19, [x11]
fffffff008687968: strb	w19, [x9]
fffffff00868796c: add	x9, x27, x10
fffffff008687970: strb	w19, [x9]
fffffff008687974: strb	w19, [x8]
fffffff008687978: mov	x0, x27
fffffff00868797c: b	#20	 ; -> 0xfffffff008687990 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
fffffff008687980: mov	w8, #11945
fffffff008687984: add	x8, x27, x8
fffffff008687988: strb	w19, [x8]
fffffff00868798c: ldr	x0, [x23, #8]
fffffff008687990: mov	x1, x22
fffffff008687994: bl	#528104	 ; -> 0xfffffff00870887c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti
fffffff008687998: mov	x25, x0
fffffff00868799c: ldr	w8, [x23, #16]
fffffff0086879a0: cmp	w8, #3                          ; =3
fffffff0086879a4: b.eq	#260	 ; -> 0xfffffff008687aa8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2b4
fffffff0086879a8: cmp	w8, #2                          ; =2
fffffff0086879ac: b.eq	#52	 ; -> 0xfffffff0086879e0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1ec
fffffff0086879b0: cmp	w8, #1                          ; =1
fffffff0086879b4: b.ne	#268	 ; -> 0xfffffff008687ac0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2cc
fffffff0086879b8: cbz	w22, #276	 ; -> 0xfffffff008687acc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d8
fffffff0086879bc: ldr	x8, [x23, #8]
fffffff0086879c0: ldr	w0, [x8, #7036]
fffffff0086879c4: ldr	w1, [x8, #7040]
fffffff0086879c8: ldr	w2, [x8, #11828]
fffffff0086879cc: bl	#-994328	 ; -> 0xfffffff008594db4 __Z18AVC_CalcMaxDpbSizeii12_E_AVC_Level
fffffff0086879d0: mov	x26, x0
fffffff0086879d4: cmp	w25, w0
fffffff0086879d8: csel	w24, w25, w0, lt
fffffff0086879dc: b	#248	 ; -> 0xfffffff008687ad4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2e0
fffffff0086879e0: ldr	x8, [x23, #8]
fffffff0086879e4: cbnz	w22, #16	 ; -> 0xfffffff0086879f4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x200
fffffff0086879e8: ldr	w9, [x8, #8036]
fffffff0086879ec: cmp	w9, #20                         ; =20
fffffff0086879f0: b.ne	#2324	 ; -> 0xfffffff008688304 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb10
fffffff0086879f4: add	x9, x8, #6, lsl #12             ; =24576
fffffff0086879f8: ldr	w0, [x8, #7036]
fffffff0086879fc: ldr	w1, [x8, #7040]
fffffff008687a00: ldr	w2, [x9, #576]
fffffff008687a04: ldr	w3, [x9, #628]
fffffff008687a08: bl	#699300	 ; -> 0xfffffff0087325ac __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level
fffffff008687a0c: mov	x26, x0
fffffff008687a10: mov	x9, #0
fffffff008687a14: cmp	w0, #1                          ; =1
fffffff008687a18: csinc	w8, w0, wzr, gt
fffffff008687a1c: sub	w8, w8, #1                      ; =1
fffffff008687a20: cmp	w25, w8
fffffff008687a24: csel	w24, w25, w8, lt
fffffff008687a28: ldr	x8, [x23, #8]
fffffff008687a2c: mov	w10, #18040
fffffff008687a30: add	x10, x8, x10
fffffff008687a34: ldr	w11, [x8, #14176]
fffffff008687a38: mov	x12, #-1
fffffff008687a3c: str	w24, [x10, x9, lsl #2]
fffffff008687a40: add	x9, x9, #1                      ; =1
fffffff008687a44: add	x12, x12, #1                    ; =1
fffffff008687a48: cmp	x12, x11
fffffff008687a4c: b.lo	#-16	 ; -> 0xfffffff008687a3c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x248
fffffff008687a50: mov	x13, #0
fffffff008687a54: mov	w9, #25128
fffffff008687a58: add	x9, x8, x9
fffffff008687a5c: mov	w14, #1
fffffff008687a60: mov	w10, #7284
fffffff008687a64: mov	x12, #0
fffffff008687a68: mov	x11, x14
fffffff008687a6c: mul	x13, x13, x10
fffffff008687a70: add	x14, x9, x13
fffffff008687a74: add	x13, x14, #508                  ; =508
fffffff008687a78: ldr	w14, [x14, #8]
fffffff008687a7c: mov	x15, #-1
fffffff008687a80: str	w24, [x13, x12, lsl #2]
fffffff008687a84: add	x12, x12, #1                    ; =1
fffffff008687a88: add	x15, x15, #1                    ; =1
fffffff008687a8c: cmp	x15, x14
fffffff008687a90: b.lo	#-16	 ; -> 0xfffffff008687a80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x28c
fffffff008687a94: mov	w14, #0
fffffff008687a98: mov	w13, #1
fffffff008687a9c: tbnz	w11, #0, #-56	 ; -> 0xfffffff008687a64 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x270
fffffff008687aa0: mov	w9, #8464
fffffff008687aa4: b	#88	 ; -> 0xfffffff008687afc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x308
fffffff008687aa8: mov	w26, #0
fffffff008687aac: ldr	x8, [x23, #8]
fffffff008687ab0: mov	w9, #8464
fffffff008687ab4: add	x8, x8, x9
fffffff008687ab8: strb	w25, [x8]
fffffff008687abc: b	#8	 ; -> 0xfffffff008687ac4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d0
fffffff008687ac0: mov	w26, #0
fffffff008687ac4: mov	x24, x25
fffffff008687ac8: b	#60	 ; -> 0xfffffff008687b04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
fffffff008687acc: mov	w26, #0
fffffff008687ad0: mov	x24, x25
fffffff008687ad4: ldr	x8, [x23, #8]
fffffff008687ad8: mov	w9, #11852
fffffff008687adc: add	x8, x8, x9
fffffff008687ae0: strb	w24, [x8]
fffffff008687ae4: ldr	x8, [x23, #8]
fffffff008687ae8: mov	w9, #8008
fffffff008687aec: add	x9, x8, x9
fffffff008687af0: ldrb	w9, [x9]
fffffff008687af4: tbz	w9, #7, #16	 ; -> 0xfffffff008687b04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
fffffff008687af8: mov	w9, #11899
fffffff008687afc: add	x8, x8, x9
fffffff008687b00: strb	w24, [x8]
fffffff008687b04: mov	w0, #212
fffffff008687b08: mov	w1, #8
fffffff008687b0c: bl	#60784	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687b10: cbz	w0, #244	 ; -> 0xfffffff008687c04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x410
fffffff008687b14: stp	x28, x27, [x29, #-104]
fffffff008687b18: mov	w0, #212
fffffff008687b1c: bl	#60840	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687b20: mov	x28, x0
fffffff008687b24: bl	#545064	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687b28: mov	x27, x0
fffffff008687b2c: mov	w0, #8
fffffff008687b30: bl	#60876	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687b34: mov	x20, x23
fffffff008687b38: ldr	x8, [x23, #8]
fffffff008687b3c: ldr	x9, [x8, #96]
fffffff008687b40: ldr	w10, [x8, #8036]
fffffff008687b44: ldr	w11, [x8, #620]
fffffff008687b48: cbz	w28, #84	 ; -> 0xfffffff008687b9c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x3a8
fffffff008687b4c: stp	x25, x24, [sp, #112]
fffffff008687b50: stp	x19, x26, [sp, #96]
fffffff008687b54: stp	x10, x11, [sp, #80]
fffffff008687b58: mov	x10, x22
fffffff008687b5c: mov	x11, x21
fffffff008687b60: stp	x11, x10, [sp, #64]
fffffff008687b64: stp	x8, x9, [sp, #48]
fffffff008687b68: mov	w8, #142
fffffff008687b6c: adrp	x9, #-20643840
fffffff008687b70: add	x9, x9, #1692                   ; =1692
fffffff008687b74: stp	x9, x8, [sp, #32]
fffffff008687b78: adrp	x8, #-20451328
fffffff008687b7c: add	x8, x8, #473                    ; =473
fffffff008687b80: stp	x0, x8, [sp, #16]
fffffff008687b84: mov	w8, #212
fffffff008687b88: adrp	x0, #-20455424
fffffff008687b8c: add	x0, x0, #54                     ; =54
fffffff008687b90: stp	x27, x8, [sp]
fffffff008687b94: bl	#738644	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008687b98: b	#100	 ; -> 0xfffffff008687bfc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x408
fffffff008687b9c: stp	x25, x24, [sp, #112]
fffffff008687ba0: stp	x19, x26, [sp, #96]
fffffff008687ba4: stp	x10, x11, [sp, #80]
fffffff008687ba8: mov	x10, x22
fffffff008687bac: mov	x11, x21
fffffff008687bb0: stp	x11, x10, [sp, #64]
fffffff008687bb4: stp	x8, x9, [sp, #48]
fffffff008687bb8: mov	w8, #142
fffffff008687bbc: adrp	x9, #-20643840
fffffff008687bc0: add	x9, x9, #1692                   ; =1692
fffffff008687bc4: stp	x9, x8, [sp, #32]
fffffff008687bc8: adrp	x8, #-20451328
fffffff008687bcc: add	x8, x8, #473                    ; =473
fffffff008687bd0: stp	x0, x8, [sp, #16]
fffffff008687bd4: mov	w8, #212
fffffff008687bd8: adrp	x3, #-20111360
fffffff008687bdc: add	x3, x3, #3157                   ; =3157
fffffff008687be0: stp	x27, x8, [sp]
fffffff008687be4: adrp	x0, #-20955136
fffffff008687be8: add	x0, x0, #2064                   ; =2064
fffffff008687bec: adrp	x1, #-8740864
fffffff008687bf0: ldr	x1, [x1, #1024]
fffffff008687bf4: mov	w2, #0
fffffff008687bf8: bl	#738320	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008687bfc: ldp	x28, x27, [x29, #-104]
fffffff008687c00: mov	x23, x20
fffffff008687c04: ldr	w8, [x23, #16]
fffffff008687c08: cmp	w8, #3                          ; =3
fffffff008687c0c: b.eq	#984	 ; -> 0xfffffff008687fe4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
fffffff008687c10: cmp	w8, #2                          ; =2
fffffff008687c14: b.eq	#276	 ; -> 0xfffffff008687d28 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x534
fffffff008687c18: cmp	w8, #1                          ; =1
fffffff008687c1c: b.ne	#516	 ; -> 0xfffffff008687e20 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x62c
fffffff008687c20: adrp	x0, #-8757248
fffffff008687c24: add	x0, x0, #2224                   ; =2224
fffffff008687c28: bl	#736800	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008687c2c: bl	#-250532	 ; -> 0xfffffff00864a988 __Z14AVE_AVC_SetSPSPK21_S_AVE_Syntax_Cfg_AVCyP10_S_AVC_SPS+0x250
fffffff008687c30: str	x0, [x23, #40]
fffffff008687c34: adrp	x0, #-8757248
fffffff008687c38: add	x0, x0, #2288                   ; =2288
fffffff008687c3c: bl	#736780	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008687c40: bl	#517332	 ; -> 0xfffffff008706114 __Z18AVE_SVESched_PrintP15_S_AVE_SVESchedjiPKci+0x544
fffffff008687c44: str	x0, [x23, #48]
fffffff008687c48: adrp	x0, #-8757248
fffffff008687c4c: add	x0, x0, #2352                   ; =2352
fffffff008687c50: bl	#736760	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008687c54: mov	x24, x0
fffffff008687c58: bl	#-1133656	 ; -> 0xfffffff008573000 __ZN9AVC_Slice25Write_dec_ref_pic_markingEP16AVE_SyntaxWriter+0xa5c
fffffff008687c5c: str	x0, [x23, #56]
fffffff008687c60: ldr	x0, [x23, #40]
fffffff008687c64: cbz	x0, #560	 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
fffffff008687c68: cbz	x24, #556	 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
fffffff008687c6c: ldr	x8, [x23, #48]
fffffff008687c70: cbz	x8, #548	 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
fffffff008687c74: ldp	x1, x8, [x23]
fffffff008687c78: mov	w9, #11820
fffffff008687c7c: mov	w10, #12980
fffffff008687c80: ldr	x4, [x8, #6976]
fffffff008687c84: add	x2, x8, x9
fffffff008687c88: add	x3, x8, x10
fffffff008687c8c: bl	#-250180	 ; -> 0xfffffff00864ab48 __ZN11AVE_AVC_SPS4InitEyPK21_S_AVE_Syntax_Cfg_AVCP10_S_AVC_SPSy
fffffff008687c90: cbz	w0, #1888	 ; -> 0xfffffff0086883f0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xbfc
fffffff008687c94: mov	x24, x0
fffffff008687c98: mov	w0, #212
fffffff008687c9c: mov	w1, #4
fffffff008687ca0: bl	#60380	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687ca4: cbz	w0, #3364	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008687ca8: mov	w0, #212
fffffff008687cac: bl	#60440	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687cb0: mov	x26, x0
fffffff008687cb4: bl	#544664	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687cb8: mov	x25, x0
fffffff008687cbc: mov	w0, #4
fffffff008687cc0: bl	#60476	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687cc4: ldr	x9, [x23, #40]
fffffff008687cc8: ldp	x8, x12, [x23]
fffffff008687ccc: mov	w10, #11820
fffffff008687cd0: add	x10, x12, x10
fffffff008687cd4: mov	w11, #12980
fffffff008687cd8: add	x11, x12, x11
fffffff008687cdc: ldr	x12, [x12, #6976]
fffffff008687ce0: cbz	w26, #2392	 ; -> 0xfffffff008688638 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe44
fffffff008687ce4: stp	x12, x24, [sp, #96]
fffffff008687ce8: stp	x10, x11, [sp, #80]
fffffff008687cec: adrp	x10, #-20639744
fffffff008687cf0: add	x10, x10, #2322                 ; =2322
fffffff008687cf4: stp	x8, x9, [sp, #64]
fffffff008687cf8: stp	x10, x23, [sp, #48]
fffffff008687cfc: mov	w8, #166
fffffff008687d00: adrp	x9, #-20643840
fffffff008687d04: add	x9, x9, #1692                   ; =1692
fffffff008687d08: stp	x9, x8, [sp, #32]
fffffff008687d0c: adrp	x8, #-20451328
fffffff008687d10: add	x8, x8, #473                    ; =473
fffffff008687d14: stp	x0, x8, [sp, #16]
fffffff008687d18: mov	w8, #212
fffffff008687d1c: adrp	x0, #-20455424
fffffff008687d20: add	x0, x0, #299                    ; =299
fffffff008687d24: b	#2860	 ; -> 0xfffffff008688850 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x105c
fffffff008687d28: adrp	x0, #-8757248
fffffff008687d2c: add	x0, x0, #2416                   ; =2416
fffffff008687d30: bl	#736536	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008687d34: mov	x24, x0
fffffff008687d38: ldr	x8, [x23, #8]
fffffff008687d3c: mov	w9, #14168
fffffff008687d40: mov	w10, #32220
fffffff008687d44: add	x1, x8, x9
fffffff008687d48: add	x2, x8, x10
fffffff008687d4c: bl	#120620	 ; -> 0xfffffff0086a5478 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3c0
fffffff008687d50: str	x0, [x23, #40]
fffffff008687d54: cbz	x0, #444	 ; -> 0xfffffff008687f10 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x71c
fffffff008687d58: stur	x22, [x29, #-96]
fffffff008687d5c: mov	x22, x21
fffffff008687d60: ldr	x19, [x23, #8]
fffffff008687d64: mov	w21, #8224
fffffff008687d68: ldr	w26, [x19, #7076]
fffffff008687d6c: ldr	x0, [x19, #1512]
fffffff008687d70: bl	#-1119412	 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
fffffff008687d74: mov	x3, x0
fffffff008687d78: ldr	x8, [x23, #8]
fffffff008687d7c: mov	w9, #8736
fffffff008687d80: add	x8, x8, x9
fffffff008687d84: ldrb	w8, [x8]
fffffff008687d88: add	x1, x19, x21
fffffff008687d8c: and	w4, w8, #0x1
fffffff008687d90: mov	x0, x24
fffffff008687d94: mov	x2, x26
fffffff008687d98: bl	#120604	 ; -> 0xfffffff0086a54b4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3fc
fffffff008687d9c: cbz	w0, #812	 ; -> 0xfffffff0086880c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x8d4
fffffff008687da0: mov	x24, x0
fffffff008687da4: mov	w0, #212
fffffff008687da8: mov	w1, #4
fffffff008687dac: bl	#60112	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687db0: cbz	w0, #3088	 ; -> 0xfffffff0086889c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11cc
fffffff008687db4: mov	w0, #212
fffffff008687db8: bl	#60172	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687dbc: mov	x26, x0
fffffff008687dc0: bl	#544396	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687dc4: mov	x25, x0
fffffff008687dc8: mov	w0, #4
fffffff008687dcc: bl	#60208	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687dd0: ldr	x8, [x23]
fffffff008687dd4: mov	x21, x22
fffffff008687dd8: cbz	w26, #1740	 ; -> 0xfffffff0086884a4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xcb0
fffffff008687ddc: adrp	x9, #-20639744
fffffff008687de0: add	x10, x9, #2322                  ; =2322
fffffff008687de4: stp	x23, x8, [sp, #56]
fffffff008687de8: mov	w8, #199
fffffff008687dec: adrp	x9, #-20643840
fffffff008687df0: add	x9, x9, #1692                   ; =1692
fffffff008687df4: stp	x8, x10, [sp, #40]
fffffff008687df8: adrp	x8, #-20451328
fffffff008687dfc: add	x8, x8, #473                    ; =473
fffffff008687e00: stp	x8, x9, [sp, #24]
fffffff008687e04: str	x0, [sp, #16]
fffffff008687e08: mov	w8, #212
fffffff008687e0c: adrp	x0, #-20455424
fffffff008687e10: add	x0, x0, #555                    ; =555
fffffff008687e14: stp	x25, x8, [sp]
fffffff008687e18: bl	#738000	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008687e1c: b	#2984	 ; -> 0xfffffff0086889c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d0
fffffff008687e20: mov	w0, #212
fffffff008687e24: mov	w1, #5
fffffff008687e28: bl	#59988	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687e2c: cbz	w0, #428	 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
fffffff008687e30: mov	w0, #212
fffffff008687e34: bl	#60048	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687e38: mov	x25, x0
fffffff008687e3c: bl	#544272	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687e40: mov	x24, x0
fffffff008687e44: mov	w0, #5
fffffff008687e48: bl	#60084	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687e4c: ldr	x8, [x23]
fffffff008687e50: mov	x9, x21
fffffff008687e54: cbz	w25, #312	 ; -> 0xfffffff008687f8c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x798
fffffff008687e58: stp	x8, x9, [sp, #56]
fffffff008687e5c: mov	w8, #258
fffffff008687e60: adrp	x9, #-20643840
fffffff008687e64: add	x9, x9, #1692                   ; =1692
fffffff008687e68: stp	x8, x23, [sp, #40]
fffffff008687e6c: adrp	x8, #-20451328
fffffff008687e70: add	x8, x8, #473                    ; =473
fffffff008687e74: stp	x8, x9, [sp, #24]
fffffff008687e78: str	x0, [sp, #16]
fffffff008687e7c: mov	w8, #212
fffffff008687e80: adrp	x0, #-20455424
fffffff008687e84: add	x0, x0, #1175                   ; =1175
fffffff008687e88: stp	x24, x8, [sp]
fffffff008687e8c: bl	#737884	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008687e90: b	#328	 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
fffffff008687e94: mov	w0, #212
fffffff008687e98: mov	w1, #4
fffffff008687e9c: bl	#59872	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687ea0: cbz	w0, #1712	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff008687ea4: mov	w0, #212
fffffff008687ea8: bl	#59932	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687eac: mov	x25, x0
fffffff008687eb0: bl	#544156	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687eb4: mov	x24, x0
fffffff008687eb8: mov	w0, #4
fffffff008687ebc: bl	#59968	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687ec0: ldr	x8, [x23]
fffffff008687ec4: ldp	x9, x10, [x23, #40]
fffffff008687ec8: ldr	x11, [x23, #56]
fffffff008687ecc: cbz	w25, #1092	 ; -> 0xfffffff008688310 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb1c
fffffff008687ed0: stp	x10, x11, [sp, #80]
fffffff008687ed4: adrp	x10, #-20455424
fffffff008687ed8: add	x10, x10, #201                  ; =201
fffffff008687edc: stp	x8, x9, [sp, #64]
fffffff008687ee0: stp	x10, x23, [sp, #48]
fffffff008687ee4: mov	w8, #159
fffffff008687ee8: adrp	x9, #-20643840
fffffff008687eec: add	x9, x9, #1692                   ; =1692
fffffff008687ef0: stp	x9, x8, [sp, #32]
fffffff008687ef4: adrp	x8, #-20451328
fffffff008687ef8: add	x8, x8, #473                    ; =473
fffffff008687efc: stp	x0, x8, [sp, #16]
fffffff008687f00: mov	w8, #212
fffffff008687f04: adrp	x0, #-20455424
fffffff008687f08: add	x0, x0, #117                    ; =117
fffffff008687f0c: b	#116	 ; -> 0xfffffff008687f80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
fffffff008687f10: mov	w0, #212
fffffff008687f14: mov	w1, #4
fffffff008687f18: bl	#59748	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008687f1c: cbz	w0, #1588	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff008687f20: mov	w0, #212
fffffff008687f24: bl	#59808	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008687f28: mov	x25, x0
fffffff008687f2c: bl	#544032	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008687f30: mov	x24, x0
fffffff008687f34: mov	w0, #4
fffffff008687f38: bl	#59844	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008687f3c: ldr	x8, [x23]
fffffff008687f40: ldr	x9, [x23, #40]
fffffff008687f44: cbz	w25, #1464	 ; -> 0xfffffff0086884fc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd08
fffffff008687f48: adrp	x10, #-20455424
fffffff008687f4c: add	x10, x10, #523                  ; =523
fffffff008687f50: stp	x8, x9, [sp, #64]
fffffff008687f54: stp	x10, x23, [sp, #48]
fffffff008687f58: mov	w8, #192
fffffff008687f5c: adrp	x9, #-20643840
fffffff008687f60: add	x9, x9, #1692                   ; =1692
fffffff008687f64: stp	x9, x8, [sp, #32]
fffffff008687f68: adrp	x8, #-20451328
fffffff008687f6c: add	x8, x8, #473                    ; =473
fffffff008687f70: stp	x0, x8, [sp, #16]
fffffff008687f74: mov	w8, #212
fffffff008687f78: adrp	x0, #-20455424
fffffff008687f7c: add	x0, x0, #454                    ; =454
fffffff008687f80: stp	x24, x8, [sp]
fffffff008687f84: bl	#737636	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008687f88: b	#1480	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff008687f8c: stp	x8, x9, [sp, #56]
fffffff008687f90: mov	w8, #258
fffffff008687f94: adrp	x9, #-20643840
fffffff008687f98: add	x9, x9, #1692                   ; =1692
fffffff008687f9c: stp	x8, x23, [sp, #40]
fffffff008687fa0: adrp	x8, #-20451328
fffffff008687fa4: add	x8, x8, #473                    ; =473
fffffff008687fa8: stp	x8, x9, [sp, #24]
fffffff008687fac: mov	w8, #212
fffffff008687fb0: stp	x8, x0, [sp, #8]
fffffff008687fb4: str	x24, [sp]
fffffff008687fb8: adrp	x0, #-20955136
fffffff008687fbc: add	x0, x0, #2064                   ; =2064
fffffff008687fc0: adrp	x1, #-8740864
fffffff008687fc4: ldr	x1, [x1, #1024]
fffffff008687fc8: adrp	x3, #-20111360
fffffff008687fcc: add	x3, x3, #3998                   ; =3998
fffffff008687fd0: mov	w2, #0
fffffff008687fd4: bl	#737332	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008687fd8: ldr	w8, [x23, #16]
fffffff008687fdc: cmp	w8, #3                          ; =3
fffffff008687fe0: b.ne	#12	 ; -> 0xfffffff008687fec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f8
fffffff008687fe4: mov	w24, #0
fffffff008687fe8: b	#2876	 ; -> 0xfffffff008688b24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
fffffff008687fec: ldr	x8, [x23, #8]
fffffff008687ff0: ldr	w9, [x8, #8036]
fffffff008687ff4: cmp	w9, #20                         ; =20
fffffff008687ff8: b.eq	#16	 ; -> 0xfffffff008688008 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x814
fffffff008687ffc: ldr	w9, [x8, #620]
fffffff008688000: cmp	w9, #2                          ; =2
fffffff008688004: b.ne	#-32	 ; -> 0xfffffff008687fe4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
fffffff008688008: mov	w9, #9432
fffffff00868800c: str	wzr, [x8, #9768]
fffffff008688010: add	x25, x8, x9
fffffff008688014: movi	v0.2d, #0000000000000000
fffffff008688018: stp	q0, q0, [x25, #304]
fffffff00868801c: stp	q0, q0, [x25, #272]
fffffff008688020: stp	q0, q0, [x25, #240]
fffffff008688024: stp	q0, q0, [x25, #208]
fffffff008688028: stp	q0, q0, [x25, #176]
fffffff00868802c: stp	q0, q0, [x25, #144]
fffffff008688030: stp	q0, q0, [x25, #112]
fffffff008688034: stp	q0, q0, [x25, #80]
fffffff008688038: stp	q0, q0, [x25, #48]
fffffff00868803c: stp	q0, q0, [x25, #16]
fffffff008688040: str	q0, [x25]
fffffff008688044: mov	x0, x23
fffffff008688048: mov	x1, x25
fffffff00868804c: bl	#3728	 ; -> 0xfffffff008688edc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext
fffffff008688050: cbz	w0, #796	 ; -> 0xfffffff00868836c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb78
fffffff008688054: mov	x24, x0
fffffff008688058: mov	w0, #212
fffffff00868805c: mov	w1, #4
fffffff008688060: bl	#59420	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008688064: cbz	w0, #2404	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688068: mov	w0, #212
fffffff00868806c: bl	#59480	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688070: mov	x19, x0
fffffff008688074: bl	#543704	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688078: mov	x26, x0
fffffff00868807c: mov	w0, #4
fffffff008688080: bl	#59516	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688084: ldr	x8, [x23]
fffffff008688088: cbz	w19, #1232	 ; -> 0xfffffff008688558 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd64
fffffff00868808c: adrp	x9, #-20643840
fffffff008688090: add	x9, x9, #2322                   ; =2322
fffffff008688094: stp	x8, x25, [sp, #64]
fffffff008688098: stp	x9, x23, [sp, #48]
fffffff00868809c: mov	w8, #273
fffffff0086880a0: adrp	x9, #-20647936
fffffff0086880a4: add	x9, x9, #1692                   ; =1692
fffffff0086880a8: stp	x9, x8, [sp, #32]
fffffff0086880ac: adrp	x8, #-20455424
fffffff0086880b0: add	x8, x8, #473                    ; =473
fffffff0086880b4: stp	x0, x8, [sp, #16]
fffffff0086880b8: mov	w8, #212
fffffff0086880bc: adrp	x0, #-20459520
fffffff0086880c0: add	x0, x0, #1231                   ; =1231
fffffff0086880c4: b	#1388	 ; -> 0xfffffff008688630 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe3c
fffffff0086880c8: stur	x28, [x29, #-104]
fffffff0086880cc: ldr	x8, [x23, #8]
fffffff0086880d0: ldr	w8, [x8, #7080]
fffffff0086880d4: cmp	w8, #1                          ; =1
fffffff0086880d8: b.lt	#252	 ; -> 0xfffffff0086881d4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x9e0
fffffff0086880dc: mov	x19, #0
fffffff0086880e0: add	x28, x23, #48                   ; =48
fffffff0086880e4: add	x25, x23, #64                   ; =64
fffffff0086880e8: mov	w26, #8576
fffffff0086880ec: adrp	x20, #-8761344
fffffff0086880f0: add	x20, x20, #2544                 ; =2544
fffffff0086880f4: adrp	x0, #-8761344
fffffff0086880f8: add	x0, x0, #2480                   ; =2480
fffffff0086880fc: bl	#735564	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008688100: mov	x24, x0
fffffff008688104: ldr	x8, [x23, #8]
fffffff008688108: mov	w9, #25128
fffffff00868810c: add	x8, x8, x9
fffffff008688110: mov	w9, #7284
fffffff008688114: mul	x9, x19, x9
fffffff008688118: add	x1, x8, x9
fffffff00868811c: eor	x16, x8, x1
fffffff008688120: tst	x16, #0xffc0000000000000
fffffff008688124: b.eq	#8	 ; -> 0xfffffff00868812c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x938
fffffff008688128: movk	x1, #51362, lsl #48
fffffff00868812c: bl	#698216	 ; -> 0xfffffff008732894 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2e8
fffffff008688130: str	x0, [x28, x19, lsl #3]
fffffff008688134: cbz	x0, #1564	 ; -> 0xfffffff008688750 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf5c
fffffff008688138: ldr	x21, [x23, #8]
fffffff00868813c: ldr	x0, [x21, #1512]
fffffff008688140: bl	#-1120388	 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
fffffff008688144: mov	x5, x0
fffffff008688148: ldr	x8, [x23, #8]
fffffff00868814c: mov	w9, #8736
fffffff008688150: add	x8, x8, x9
fffffff008688154: ldrb	w8, [x8]
fffffff008688158: mov	w9, #6976
fffffff00868815c: add	x1, x21, x9
fffffff008688160: mov	w9, #7992
fffffff008688164: add	x2, x21, x9
fffffff008688168: mov	w9, #8448
fffffff00868816c: add	x3, x21, x9
fffffff008688170: mov	w9, #8724
fffffff008688174: add	x4, x21, x9
fffffff008688178: and	w6, w8, #0x1
fffffff00868817c: mov	x0, x24
fffffff008688180: bl	#698168	 ; -> 0xfffffff0087328b8 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x30c
fffffff008688184: cbnz	w0, #1620	 ; -> 0xfffffff0086887d8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xfe4
fffffff008688188: mov	x0, x20
fffffff00868818c: bl	#735420	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008688190: ldr	x8, [x23, #8]
fffffff008688194: mov	w9, #39696
fffffff008688198: add	x8, x8, x9
fffffff00868819c: mul	x9, x19, x26
fffffff0086881a0: add	x1, x8, x9
fffffff0086881a4: eor	x16, x8, x1
fffffff0086881a8: tst	x16, #0xffc0000000000000
fffffff0086881ac: b.eq	#8	 ; -> 0xfffffff0086881b4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x9c0
fffffff0086881b0: movk	x1, #51362, lsl #48
fffffff0086881b4: bl	#704168	 ; -> 0xfffffff00873405c __ZNK8HEVC_SPS20Write_vui_parametersEP16AVE_SyntaxWriter+0x42c
fffffff0086881b8: str	x0, [x25, x19, lsl #3]
fffffff0086881bc: cbz	x0, #1696	 ; -> 0xfffffff00868885c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1068
fffffff0086881c0: add	x19, x19, #1                    ; =1
fffffff0086881c4: ldr	x8, [x23, #8]
fffffff0086881c8: ldrsw	x8, [x8, #7080]
fffffff0086881cc: cmp	x19, x8
fffffff0086881d0: b.lt	#-220	 ; -> 0xfffffff0086880f4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x900
fffffff0086881d4: adrp	x0, #-8761344
fffffff0086881d8: add	x0, x0, #2608                   ; =2608
fffffff0086881dc: bl	#735340	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086881e0: ldr	x8, [x23, #8]
fffffff0086881e4: mov	w9, #56848
fffffff0086881e8: add	x1, x8, x9
fffffff0086881ec: bl	#709336	 ; -> 0xfffffff0087354c4 __ZN8HEVC_PPS11GenerateAllEPKsiiii14_E_AVE_EncModePK16_S_AVE_PSContextPS3_+0x794
fffffff0086881f0: str	x0, [x23, #80]
fffffff0086881f4: mov	x21, x22
fffffff0086881f8: cbz	x0, #1188	 ; -> 0xfffffff00868869c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xea8
fffffff0086881fc: adrp	x0, #-8761344
fffffff008688200: add	x0, x0, #2672                   ; =2672
fffffff008688204: bl	#735300	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff008688208: mov	x24, x0
fffffff00868820c: ldr	x8, [x23, #8]
fffffff008688210: mov	w9, #59864
fffffff008688214: add	x1, x8, x9
fffffff008688218: bl	#714544	 ; -> 0xfffffff008736948 __ZN10HEVC_Slice8GenerateEPK8HEVC_SPSPK8HEVC_PPSP23HEVCSlicePerFrameFields+0xca4
fffffff00868821c: str	x0, [x23, #88]
fffffff008688220: cbz	x0, #1724	 ; -> 0xfffffff0086888dc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x10e8
fffffff008688224: ldr	x19, [x23, #8]
fffffff008688228: mov	w21, #6976
fffffff00868822c: mov	w28, #7992
fffffff008688230: mov	w25, #8448
fffffff008688234: mov	w20, #8724
fffffff008688238: ldr	x8, [x23, #48]
fffffff00868823c: ldr	w26, [x8, #500]
fffffff008688240: ldr	x0, [x19, #1512]
fffffff008688244: bl	#-1120648	 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
fffffff008688248: mov	x7, x0
fffffff00868824c: ldr	x8, [x23, #8]
fffffff008688250: mov	w9, #8736
fffffff008688254: add	x8, x8, x9
fffffff008688258: ldrb	w8, [x8]
fffffff00868825c: and	w8, w8, #0x1
fffffff008688260: strb	w8, [sp]
fffffff008688264: add	x1, x19, x21
fffffff008688268: mov	x21, x22
fffffff00868826c: add	x2, x19, x28
fffffff008688270: add	x3, x19, x25
fffffff008688274: add	x4, x19, x20
fffffff008688278: mov	x0, x24
fffffff00868827c: ldur	w5, [x29, #-112]
fffffff008688280: mov	x6, x26
fffffff008688284: bl	#714444	 ; -> 0xfffffff008736950 __ZN8HEVC_RPS4InitEP18_S_AVE_Session_CfgP14_S_AVE_Alg_CfgP16AVE_VIDEO_PARAMSP23AVE_VIDEO_PARAMS_DRIVERijjb
fffffff008688288: ldp	x28, x22, [x29, #-104]
fffffff00868828c: cbz	w0, #-692	 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
fffffff008688290: mov	x24, x0
fffffff008688294: mov	w0, #212
fffffff008688298: mov	w1, #4
fffffff00868829c: bl	#58848	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086882a0: cbz	w0, #1832	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff0086882a4: mov	w0, #212
fffffff0086882a8: bl	#58908	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086882ac: mov	x26, x0
fffffff0086882b0: bl	#543132	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086882b4: mov	x25, x0
fffffff0086882b8: mov	w0, #4
fffffff0086882bc: bl	#58944	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086882c0: ldr	x8, [x23]
fffffff0086882c4: cbz	w26, #2920	 ; -> 0xfffffff008688e2c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1638
fffffff0086882c8: adrp	x9, #-20643840
fffffff0086882cc: add	x10, x9, #2322                  ; =2322
fffffff0086882d0: stp	x23, x8, [sp, #56]
fffffff0086882d4: mov	w8, #250
fffffff0086882d8: adrp	x9, #-20647936
fffffff0086882dc: add	x9, x9, #1692                   ; =1692
fffffff0086882e0: stp	x8, x10, [sp, #40]
fffffff0086882e4: adrp	x8, #-20455424
fffffff0086882e8: add	x8, x8, #473                    ; =473
fffffff0086882ec: stp	x8, x9, [sp, #24]
fffffff0086882f0: str	x0, [sp, #16]
fffffff0086882f4: mov	w8, #212
fffffff0086882f8: adrp	x0, #-20459520
fffffff0086882fc: add	x0, x0, #1105                   ; =1105
fffffff008688300: b	#1360	 ; -> 0xfffffff008688850 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x105c
fffffff008688304: mov	w26, #0
fffffff008688308: mov	x24, x25
fffffff00868830c: b	#-2156	 ; -> 0xfffffff008687aa0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2ac
fffffff008688310: stp	x10, x11, [sp, #80]
fffffff008688314: stp	x8, x9, [sp, #64]
fffffff008688318: adrp	x8, #-20459520
fffffff00868831c: add	x8, x8, #201                    ; =201
fffffff008688320: stp	x8, x23, [sp, #48]
fffffff008688324: mov	w8, #159
fffffff008688328: adrp	x9, #-20647936
fffffff00868832c: add	x9, x9, #1692                   ; =1692
fffffff008688330: stp	x9, x8, [sp, #32]
fffffff008688334: adrp	x8, #-20455424
fffffff008688338: add	x8, x8, #473                    ; =473
fffffff00868833c: stp	x0, x8, [sp, #16]
fffffff008688340: mov	w8, #212
fffffff008688344: adrp	x3, #-20115456
fffffff008688348: add	x3, x3, #3219                   ; =3219
fffffff00868834c: stp	x24, x8, [sp]
fffffff008688350: adrp	x0, #-20959232
fffffff008688354: add	x0, x0, #2064                   ; =2064
fffffff008688358: adrp	x1, #-8744960
fffffff00868835c: ldr	x1, [x1, #1024]
fffffff008688360: mov	w2, #0
fffffff008688364: bl	#736420	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688368: b	#488	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff00868836c: mov	x0, x23
fffffff008688370: mov	x1, x25
fffffff008688374: bl	#3844	 ; -> 0xfffffff008689278 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext
fffffff008688378: cbz	w0, #568	 ; -> 0xfffffff0086885b0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xdbc
fffffff00868837c: mov	x24, x0
fffffff008688380: mov	w0, #212
fffffff008688384: mov	w1, #4
fffffff008688388: bl	#58612	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff00868838c: cbz	w0, #1596	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688390: mov	w0, #212
fffffff008688394: bl	#58672	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688398: mov	x19, x0
fffffff00868839c: bl	#542896	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086883a0: mov	x26, x0
fffffff0086883a4: mov	w0, #4
fffffff0086883a8: bl	#58708	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086883ac: ldr	x8, [x23]
fffffff0086883b0: cbz	w19, #1456	 ; -> 0xfffffff008688960 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x116c
fffffff0086883b4: adrp	x9, #-20643840
fffffff0086883b8: add	x9, x9, #2322                   ; =2322
fffffff0086883bc: stp	x8, x25, [sp, #64]
fffffff0086883c0: stp	x9, x23, [sp, #48]
fffffff0086883c4: mov	w8, #277
fffffff0086883c8: adrp	x9, #-20647936
fffffff0086883cc: add	x9, x9, #1692                   ; =1692
fffffff0086883d0: stp	x9, x8, [sp, #32]
fffffff0086883d4: adrp	x8, #-20455424
fffffff0086883d8: add	x8, x8, #473                    ; =473
fffffff0086883dc: stp	x0, x8, [sp, #16]
fffffff0086883e0: mov	w8, #212
fffffff0086883e4: adrp	x0, #-20459520
fffffff0086883e8: add	x0, x0, #1297                   ; =1297
fffffff0086883ec: b	#580	 ; -> 0xfffffff008688630 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe3c
fffffff0086883f0: ldr	x0, [x23, #48]
fffffff0086883f4: mov	w8, #11820
fffffff0086883f8: mov	w9, #13076
fffffff0086883fc: ldp	x1, x10, [x23]
fffffff008688400: add	x2, x10, x8
fffffff008688404: add	x3, x10, x9
fffffff008688408: bl	#515788	 ; -> 0xfffffff0087062d4 __ZN11AVE_AVC_PPS4InitEyPK21_S_AVE_Syntax_Cfg_AVCP10_S_AVC_PPS
fffffff00868840c: cbz	w0, #776	 ; -> 0xfffffff008688714 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf20
fffffff008688410: mov	x24, x0
fffffff008688414: mov	w0, #212
fffffff008688418: mov	w1, #4
fffffff00868841c: bl	#58464	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008688420: cbz	w0, #1448	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688424: mov	w0, #212
fffffff008688428: bl	#58524	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff00868842c: mov	x26, x0
fffffff008688430: bl	#542748	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688434: mov	x25, x0
fffffff008688438: mov	w0, #4
fffffff00868843c: bl	#58560	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688440: ldr	x9, [x23, #48]
fffffff008688444: ldp	x8, x11, [x23]
fffffff008688448: mov	w10, #11820
fffffff00868844c: add	x10, x11, x10
fffffff008688450: mov	w12, #13076
fffffff008688454: add	x11, x11, x12
fffffff008688458: mov	x12, x24
fffffff00868845c: cbz	w26, #1964	 ; -> 0xfffffff008688c08 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1414
fffffff008688460: stp	x11, x12, [sp, #88]
fffffff008688464: stp	x9, x10, [sp, #72]
fffffff008688468: adrp	x10, #-20643840
fffffff00868846c: add	x10, x10, #2322                 ; =2322
fffffff008688470: stp	x23, x8, [sp, #56]
fffffff008688474: mov	w8, #172
fffffff008688478: adrp	x9, #-20647936
fffffff00868847c: add	x9, x9, #1692                   ; =1692
fffffff008688480: stp	x8, x10, [sp, #40]
fffffff008688484: adrp	x8, #-20455424
fffffff008688488: add	x8, x8, #473                    ; =473
fffffff00868848c: stp	x8, x9, [sp, #24]
fffffff008688490: str	x0, [sp, #16]
fffffff008688494: mov	w8, #212
fffffff008688498: adrp	x0, #-20459520
fffffff00868849c: add	x0, x0, #379                    ; =379
fffffff0086884a0: b	#944	 ; -> 0xfffffff008688850 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x105c
fffffff0086884a4: stp	x23, x8, [sp, #56]
fffffff0086884a8: adrp	x8, #-20643840
fffffff0086884ac: add	x10, x8, #2322                  ; =2322
fffffff0086884b0: mov	w8, #199
fffffff0086884b4: adrp	x9, #-20647936
fffffff0086884b8: add	x9, x9, #1692                   ; =1692
fffffff0086884bc: stp	x8, x10, [sp, #40]
fffffff0086884c0: adrp	x8, #-20455424
fffffff0086884c4: add	x8, x8, #473                    ; =473
fffffff0086884c8: stp	x8, x9, [sp, #24]
fffffff0086884cc: mov	w8, #212
fffffff0086884d0: stp	x8, x0, [sp, #8]
fffffff0086884d4: str	x25, [sp]
fffffff0086884d8: adrp	x0, #-20959232
fffffff0086884dc: add	x0, x0, #2064                   ; =2064
fffffff0086884e0: adrp	x1, #-8744960
fffffff0086884e4: ldr	x1, [x1, #1024]
fffffff0086884e8: adrp	x3, #-20115456
fffffff0086884ec: add	x3, x3, #3523                   ; =3523
fffffff0086884f0: mov	w2, #0
fffffff0086884f4: bl	#736020	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086884f8: b	#1228	 ; -> 0xfffffff0086889c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d0
fffffff0086884fc: stp	x8, x9, [sp, #64]
fffffff008688500: adrp	x8, #-20459520
fffffff008688504: add	x8, x8, #523                    ; =523
fffffff008688508: stp	x8, x23, [sp, #48]
fffffff00868850c: mov	w8, #192
fffffff008688510: adrp	x9, #-20647936
fffffff008688514: add	x9, x9, #1692                   ; =1692
fffffff008688518: stp	x9, x8, [sp, #32]
fffffff00868851c: adrp	x8, #-20455424
fffffff008688520: add	x8, x8, #473                    ; =473
fffffff008688524: stp	x0, x8, [sp, #16]
fffffff008688528: mov	w8, #212
fffffff00868852c: stp	x24, x8, [sp]
fffffff008688530: adrp	x0, #-20959232
fffffff008688534: add	x0, x0, #2064                   ; =2064
fffffff008688538: adrp	x1, #-8744960
fffffff00868853c: ldr	x1, [x1, #1024]
fffffff008688540: adrp	x3, #-20115456
fffffff008688544: add	x3, x3, #3455                   ; =3455
fffffff008688548: mov	w2, #0
fffffff00868854c: bl	#735932	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688550: mov	w24, #-1003
fffffff008688554: b	#1140	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688558: stp	x8, x25, [sp, #64]
fffffff00868855c: adrp	x8, #-20643840
fffffff008688560: add	x8, x8, #2322                   ; =2322
fffffff008688564: stp	x8, x23, [sp, #48]
fffffff008688568: mov	w8, #273
fffffff00868856c: adrp	x9, #-20647936
fffffff008688570: add	x9, x9, #1692                   ; =1692
fffffff008688574: stp	x9, x8, [sp, #32]
fffffff008688578: adrp	x8, #-20455424
fffffff00868857c: add	x8, x8, #473                    ; =473
fffffff008688580: stp	x0, x8, [sp, #16]
fffffff008688584: mov	w8, #212
fffffff008688588: stp	x26, x8, [sp]
fffffff00868858c: adrp	x0, #-20959232
fffffff008688590: add	x0, x0, #2064                   ; =2064
fffffff008688594: adrp	x1, #-8744960
fffffff008688598: ldr	x1, [x1, #1024]
fffffff00868859c: adrp	x3, #-20115456
fffffff0086885a0: add	x3, x3, #4053                   ; =4053
fffffff0086885a4: mov	w2, #0
fffffff0086885a8: bl	#735840	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086885ac: b	#1052	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff0086885b0: mov	x0, x23
fffffff0086885b4: mov	x1, x25
fffffff0086885b8: bl	#4320	 ; -> 0xfffffff008689698 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext
fffffff0086885bc: mov	x24, x0
fffffff0086885c0: cbz	w0, #1380	 ; -> 0xfffffff008688b24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
fffffff0086885c4: mov	w0, #212
fffffff0086885c8: mov	w1, #4
fffffff0086885cc: bl	#58032	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086885d0: cbz	w0, #1016	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff0086885d4: mov	w0, #212
fffffff0086885d8: bl	#58092	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086885dc: mov	x19, x0
fffffff0086885e0: bl	#542316	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086885e4: mov	x26, x0
fffffff0086885e8: mov	w0, #4
fffffff0086885ec: bl	#58128	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086885f0: ldr	x8, [x23]
fffffff0086885f4: cbz	w19, #2016	 ; -> 0xfffffff008688dd4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x15e0
fffffff0086885f8: adrp	x9, #-20643840
fffffff0086885fc: add	x9, x9, #2322                   ; =2322
fffffff008688600: stp	x8, x25, [sp, #64]
fffffff008688604: stp	x9, x23, [sp, #48]
fffffff008688608: mov	w8, #281
fffffff00868860c: adrp	x9, #-20647936
fffffff008688610: add	x9, x9, #1692                   ; =1692
fffffff008688614: stp	x9, x8, [sp, #32]
fffffff008688618: adrp	x8, #-20455424
fffffff00868861c: add	x8, x8, #473                    ; =473
fffffff008688620: stp	x0, x8, [sp, #16]
fffffff008688624: mov	w8, #212
fffffff008688628: adrp	x0, #-20459520
fffffff00868862c: add	x0, x0, #1363                   ; =1363
fffffff008688630: stp	x26, x8, [sp]
fffffff008688634: b	#544	 ; -> 0xfffffff008688854 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1060
fffffff008688638: mov	x13, x24
fffffff00868863c: stp	x12, x13, [sp, #96]
fffffff008688640: stp	x10, x11, [sp, #80]
fffffff008688644: stp	x8, x9, [sp, #64]
fffffff008688648: adrp	x8, #-20643840
fffffff00868864c: add	x8, x8, #2322                   ; =2322
fffffff008688650: stp	x8, x23, [sp, #48]
fffffff008688654: mov	w8, #166
fffffff008688658: adrp	x9, #-20647936
fffffff00868865c: add	x9, x9, #1692                   ; =1692
fffffff008688660: stp	x9, x8, [sp, #32]
fffffff008688664: adrp	x8, #-20455424
fffffff008688668: add	x8, x8, #473                    ; =473
fffffff00868866c: stp	x0, x8, [sp, #16]
fffffff008688670: mov	w8, #212
fffffff008688674: adrp	x3, #-20115456
fffffff008688678: add	x3, x3, #3302                   ; =3302
fffffff00868867c: stp	x25, x8, [sp]
fffffff008688680: adrp	x0, #-20959232
fffffff008688684: add	x0, x0, #2064                   ; =2064
fffffff008688688: adrp	x1, #-8744960
fffffff00868868c: ldr	x1, [x1, #1024]
fffffff008688690: mov	w2, #0
fffffff008688694: bl	#735604	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688698: b	#816	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff00868869c: mov	w0, #212
fffffff0086886a0: mov	w1, #4
fffffff0086886a4: bl	#57816	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086886a8: cbz	w0, #684	 ; -> 0xfffffff008688954 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1160
fffffff0086886ac: mov	w0, #212
fffffff0086886b0: bl	#57876	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086886b4: mov	x25, x0
fffffff0086886b8: bl	#542100	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086886bc: mov	x24, x0
fffffff0086886c0: mov	w0, #4
fffffff0086886c4: bl	#57912	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086886c8: ldr	x8, [x23]
fffffff0086886cc: ldr	x9, [x23, #80]
fffffff0086886d0: ldp	x28, x22, [x29, #-104]
fffffff0086886d4: cbz	w25, #1428	 ; -> 0xfffffff008688c68 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1474
fffffff0086886d8: adrp	x10, #-20459520
fffffff0086886dc: add	x10, x10, #970                  ; =970
fffffff0086886e0: stp	x8, x9, [sp, #64]
fffffff0086886e4: stp	x10, x23, [sp, #48]
fffffff0086886e8: mov	w8, #233
fffffff0086886ec: adrp	x9, #-20647936
fffffff0086886f0: add	x9, x9, #1692                   ; =1692
fffffff0086886f4: stp	x9, x8, [sp, #32]
fffffff0086886f8: adrp	x8, #-20455424
fffffff0086886fc: add	x8, x8, #473                    ; =473
fffffff008688700: stp	x0, x8, [sp, #16]
fffffff008688704: mov	w8, #212
fffffff008688708: adrp	x0, #-20459520
fffffff00868870c: add	x0, x0, #902                    ; =902
fffffff008688710: b	#-1936	 ; -> 0xfffffff008687f80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
fffffff008688714: ldr	x9, [x23, #8]
fffffff008688718: mov	w8, #1
fffffff00868871c: str	w8, [x9, #11968]
fffffff008688720: ldr	x9, [x23, #8]
fffffff008688724: mov	w10, #11976
fffffff008688728: add	x9, x9, x10
fffffff00868872c: strb	w8, [x9]
fffffff008688730: ldr	x9, [x23, #8]
fffffff008688734: ldr	w10, [x9, #620]
fffffff008688738: cmp	w10, #2                         ; =2
fffffff00868873c: b.ne	#-1892	 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
fffffff008688740: mov	w10, #11981
fffffff008688744: add	x9, x9, x10
fffffff008688748: strb	w8, [x9]
fffffff00868874c: b	#-1908	 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
fffffff008688750: mov	w0, #212
fffffff008688754: mov	w1, #4
fffffff008688758: bl	#57636	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff00868875c: cbz	w0, #604	 ; -> 0xfffffff0086889b8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11c4
fffffff008688760: mov	w0, #212
fffffff008688764: bl	#57696	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688768: mov	x25, x0
fffffff00868876c: bl	#541920	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688770: mov	x24, x0
fffffff008688774: mov	w0, #4
fffffff008688778: bl	#57732	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff00868877c: ldr	x8, [x23]
fffffff008688780: ldr	x9, [x28, x19, lsl #3]
fffffff008688784: ldur	x28, [x29, #-104]
fffffff008688788: mov	x21, x22
fffffff00868878c: cbz	w25, #1332	 ; -> 0xfffffff008688cc0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x14cc
fffffff008688790: stp	x19, x9, [sp, #72]
fffffff008688794: adrp	x9, #-20459520
fffffff008688798: add	x10, x9, #691                   ; =691
fffffff00868879c: stp	x23, x8, [sp, #56]
fffffff0086887a0: mov	w8, #209
fffffff0086887a4: adrp	x9, #-20647936
fffffff0086887a8: add	x9, x9, #1692                   ; =1692
fffffff0086887ac: stp	x8, x10, [sp, #40]
fffffff0086887b0: adrp	x8, #-20455424
fffffff0086887b4: add	x8, x8, #473                    ; =473
fffffff0086887b8: stp	x8, x9, [sp, #24]
fffffff0086887bc: str	x0, [sp, #16]
fffffff0086887c0: mov	w8, #212
fffffff0086887c4: adrp	x0, #-20459520
fffffff0086887c8: add	x0, x0, #619                    ; =619
fffffff0086887cc: stp	x24, x8, [sp]
fffffff0086887d0: bl	#735512	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086887d4: b	#1348	 ; -> 0xfffffff008688d18 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1524
fffffff0086887d8: mov	x24, x0
fffffff0086887dc: mov	w0, #212
fffffff0086887e0: mov	w1, #4
fffffff0086887e4: bl	#57496	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086887e8: mov	x21, x22
fffffff0086887ec: cbz	w0, #364	 ; -> 0xfffffff008688958 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1164
fffffff0086887f0: mov	w0, #212
fffffff0086887f4: bl	#57552	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086887f8: mov	x26, x0
fffffff0086887fc: bl	#541776	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688800: mov	x25, x0
fffffff008688804: mov	w0, #4
fffffff008688808: bl	#57588	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff00868880c: ldr	x8, [x23]
fffffff008688810: ldp	x28, x22, [x29, #-104]
fffffff008688814: cbz	w26, #1292	 ; -> 0xfffffff008688d20 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x152c
fffffff008688818: adrp	x9, #-20643840
fffffff00868881c: add	x9, x9, #2322                   ; =2322
fffffff008688820: stp	x8, x19, [sp, #64]
fffffff008688824: stp	x9, x23, [sp, #48]
fffffff008688828: mov	w8, #218
fffffff00868882c: adrp	x9, #-20647936
fffffff008688830: add	x9, x9, #1692                   ; =1692
fffffff008688834: stp	x9, x8, [sp, #32]
fffffff008688838: adrp	x8, #-20455424
fffffff00868883c: add	x8, x8, #473                    ; =473
fffffff008688840: stp	x0, x8, [sp, #16]
fffffff008688844: mov	w8, #212
fffffff008688848: adrp	x0, #-20459520
fffffff00868884c: add	x0, x0, #727                    ; =727
fffffff008688850: stp	x25, x8, [sp]
fffffff008688854: bl	#735380	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008688858: b	#368	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff00868885c: mov	x21, x22
fffffff008688860: mov	w0, #212
fffffff008688864: mov	w1, #4
fffffff008688868: bl	#57364	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff00868886c: cbz	w0, #232	 ; -> 0xfffffff008688954 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1160
fffffff008688870: mov	w0, #212
fffffff008688874: bl	#57424	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688878: mov	x26, x0
fffffff00868887c: bl	#541648	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688880: mov	x24, x0
fffffff008688884: mov	w0, #4
fffffff008688888: bl	#57460	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff00868888c: ldr	x8, [x23]
fffffff008688890: ldr	x9, [x25, x19, lsl #3]
fffffff008688894: ldp	x28, x22, [x29, #-104]
fffffff008688898: cbz	w26, #1248	 ; -> 0xfffffff008688d78 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1584
fffffff00868889c: stp	x19, x9, [sp, #72]
fffffff0086888a0: adrp	x9, #-20459520
fffffff0086888a4: add	x10, x9, #866                   ; =866
fffffff0086888a8: stp	x23, x8, [sp, #56]
fffffff0086888ac: mov	w8, #225
fffffff0086888b0: adrp	x9, #-20647936
fffffff0086888b4: add	x9, x9, #1692                   ; =1692
fffffff0086888b8: stp	x8, x10, [sp, #40]
fffffff0086888bc: adrp	x8, #-20455424
fffffff0086888c0: add	x8, x8, #473                    ; =473
fffffff0086888c4: stp	x8, x9, [sp, #24]
fffffff0086888c8: str	x0, [sp, #16]
fffffff0086888cc: mov	w8, #212
fffffff0086888d0: adrp	x0, #-20459520
fffffff0086888d4: add	x0, x0, #794                    ; =794
fffffff0086888d8: b	#-2392	 ; -> 0xfffffff008687f80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
fffffff0086888dc: mov	w0, #212
fffffff0086888e0: mov	w1, #4
fffffff0086888e4: bl	#57240	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086888e8: cbz	w0, #108	 ; -> 0xfffffff008688954 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1160
fffffff0086888ec: mov	w0, #212
fffffff0086888f0: bl	#57300	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086888f4: mov	x25, x0
fffffff0086888f8: bl	#541524	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086888fc: mov	x24, x0
fffffff008688900: mov	w0, #4
fffffff008688904: bl	#57336	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688908: ldr	x8, [x23]
fffffff00868890c: ldr	x9, [x23, #88]
fffffff008688910: ldp	x28, x22, [x29, #-104]
fffffff008688914: cbz	w25, #1392	 ; -> 0xfffffff008688e84 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1690
fffffff008688918: adrp	x10, #-20459520
fffffff00868891c: add	x10, x10, #1073                 ; =1073
fffffff008688920: stp	x8, x9, [sp, #64]
fffffff008688924: stp	x10, x23, [sp, #48]
fffffff008688928: mov	w8, #239
fffffff00868892c: adrp	x9, #-20647936
fffffff008688930: add	x9, x9, #1692                   ; =1692
fffffff008688934: stp	x9, x8, [sp, #32]
fffffff008688938: adrp	x8, #-20455424
fffffff00868893c: add	x8, x8, #473                    ; =473
fffffff008688940: stp	x0, x8, [sp, #16]
fffffff008688944: mov	w8, #212
fffffff008688948: adrp	x0, #-20459520
fffffff00868894c: add	x0, x0, #1004                   ; =1004
fffffff008688950: b	#-2512	 ; -> 0xfffffff008687f80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
fffffff008688954: mov	w24, #-1003
fffffff008688958: ldp	x28, x22, [x29, #-104]
fffffff00868895c: b	#108	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688960: stp	x8, x25, [sp, #64]
fffffff008688964: adrp	x8, #-20643840
fffffff008688968: add	x8, x8, #2322                   ; =2322
fffffff00868896c: stp	x8, x23, [sp, #48]
fffffff008688970: mov	w8, #277
fffffff008688974: adrp	x9, #-20647936
fffffff008688978: add	x9, x9, #1692                   ; =1692
fffffff00868897c: stp	x9, x8, [sp, #32]
fffffff008688980: adrp	x8, #-20455424
fffffff008688984: add	x8, x8, #473                    ; =473
fffffff008688988: stp	x0, x8, [sp, #16]
fffffff00868898c: mov	w8, #212
fffffff008688990: stp	x26, x8, [sp]
fffffff008688994: adrp	x0, #-20959232
fffffff008688998: add	x0, x0, #2064                   ; =2064
fffffff00868899c: adrp	x1, #-8744960
fffffff0086889a0: ldr	x1, [x1, #1024]
fffffff0086889a4: adrp	x3, #-20111360
fffffff0086889a8: add	x3, x3, #22                     ; =22
fffffff0086889ac: mov	w2, #0
fffffff0086889b0: bl	#734808	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086889b4: b	#20	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff0086889b8: mov	w24, #-1003
fffffff0086889bc: ldur	x28, [x29, #-104]
fffffff0086889c0: mov	x21, x22
fffffff0086889c4: ldur	x22, [x29, #-96]
fffffff0086889c8: ldr	x25, [x23, #40]
fffffff0086889cc: cmp	w21, #1                         ; =1
fffffff0086889d0: b.ne	#112	 ; -> 0xfffffff008688a40 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x124c
fffffff0086889d4: cbz	x25, #32	 ; -> 0xfffffff0086889f4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1200
fffffff0086889d8: mov	x0, x25
fffffff0086889dc: bl	#-253632	 ; -> 0xfffffff00864ab1c __Z14AVE_AVC_SetSPSPK21_S_AVE_Syntax_Cfg_AVCyP10_S_AVC_SPS+0x3e4
fffffff0086889e0: adrp	x0, #-8761344
fffffff0086889e4: add	x0, x0, #2736                   ; =2736
fffffff0086889e8: mov	x1, x25
fffffff0086889ec: bl	#733180	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0086889f0: str	xzr, [x23, #40]
fffffff0086889f4: ldr	x25, [x23, #48]
fffffff0086889f8: cbz	x25, #32	 ; -> 0xfffffff008688a18 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1224
fffffff0086889fc: mov	x0, x25
fffffff008688a00: bl	#514216	 ; -> 0xfffffff0087062a8 __Z18AVE_SVESched_PrintP15_S_AVE_SVESchedjiPKci+0x6d8
fffffff008688a04: adrp	x0, #-8761344
fffffff008688a08: add	x0, x0, #2800                   ; =2800
fffffff008688a0c: mov	x1, x25
fffffff008688a10: bl	#733144	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688a14: str	xzr, [x23, #48]
fffffff008688a18: ldr	x25, [x23, #56]
fffffff008688a1c: cbz	x25, #264	 ; -> 0xfffffff008688b24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
fffffff008688a20: mov	x0, x25
fffffff008688a24: bl	#-1136784	 ; -> 0xfffffff008573194 __ZN9AVC_Slice25Write_dec_ref_pic_markingEP16AVE_SyntaxWriter+0xbf0
fffffff008688a28: adrp	x0, #-8761344
fffffff008688a2c: add	x0, x0, #2864                   ; =2864
fffffff008688a30: mov	x1, x25
fffffff008688a34: bl	#733108	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688a38: str	xzr, [x23, #56]
fffffff008688a3c: b	#232	 ; -> 0xfffffff008688b24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
fffffff008688a40: stp	x24, x21, [x29, #-112]
fffffff008688a44: mov	x24, x22
fffffff008688a48: stur	x27, [x29, #-96]
fffffff008688a4c: mov	x20, x28
fffffff008688a50: cbz	x25, #24	 ; -> 0xfffffff008688a68 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1274
fffffff008688a54: adrp	x0, #-8761344
fffffff008688a58: add	x0, x0, #2928                   ; =2928
fffffff008688a5c: mov	x1, x25
fffffff008688a60: bl	#733064	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688a64: str	xzr, [x23, #40]
fffffff008688a68: mov	x28, #0
fffffff008688a6c: add	x19, x23, #48                   ; =48
fffffff008688a70: add	x22, x23, #64                   ; =64
fffffff008688a74: mov	w8, #1
fffffff008688a78: adrp	x25, #-8761344
fffffff008688a7c: add	x25, x25, #3056                 ; =3056
fffffff008688a80: adrp	x26, #-8761344
fffffff008688a84: add	x26, x26, #2992                 ; =2992
fffffff008688a88: mov	x21, x8
fffffff008688a8c: ldr	x27, [x19, x28, lsl #3]
fffffff008688a90: cbz	x27, #28	 ; -> 0xfffffff008688aac __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x12b8
fffffff008688a94: mov	x0, x27
fffffff008688a98: bl	#695832	 ; -> 0xfffffff0087328b0 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x304
fffffff008688a9c: mov	x0, x26
fffffff008688aa0: mov	x1, x27
fffffff008688aa4: bl	#732996	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688aa8: str	xzr, [x19, x28, lsl #3]
fffffff008688aac: ldr	x27, [x22, x28, lsl #3]
fffffff008688ab0: cbz	x27, #28	 ; -> 0xfffffff008688acc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x12d8
fffffff008688ab4: mov	x0, x27
fffffff008688ab8: bl	#701888	 ; -> 0xfffffff008734078 __ZNK8HEVC_SPS20Write_vui_parametersEP16AVE_SyntaxWriter+0x448
fffffff008688abc: mov	x0, x25
fffffff008688ac0: mov	x1, x27
fffffff008688ac4: bl	#732964	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688ac8: str	xzr, [x22, x28, lsl #3]
fffffff008688acc: mov	w8, #0
fffffff008688ad0: mov	w28, #1
fffffff008688ad4: tbnz	w21, #0, #-76	 ; -> 0xfffffff008688a88 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1294
fffffff008688ad8: ldr	x25, [x23, #80]
fffffff008688adc: cbz	x25, #32	 ; -> 0xfffffff008688afc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1308
fffffff008688ae0: mov	x0, x25
fffffff008688ae4: bl	#707076	 ; -> 0xfffffff0087354e8 __ZN8HEVC_PPS11GenerateAllEPKsiiii14_E_AVE_EncModePK16_S_AVE_PSContextPS3_+0x7b8
fffffff008688ae8: adrp	x0, #-8761344
fffffff008688aec: add	x0, x0, #3120                   ; =3120
fffffff008688af0: mov	x1, x25
fffffff008688af4: bl	#732916	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688af8: str	xzr, [x23, #80]
fffffff008688afc: ldr	x1, [x23, #88]
fffffff008688b00: mov	x28, x20
fffffff008688b04: mov	x22, x24
fffffff008688b08: cbz	x1, #20	 ; -> 0xfffffff008688b1c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1328
fffffff008688b0c: adrp	x0, #-8761344
fffffff008688b10: add	x0, x0, #3184                   ; =3184
fffffff008688b14: bl	#732884	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff008688b18: str	xzr, [x23, #88]
fffffff008688b1c: ldp	x21, x27, [x29, #-104]
fffffff008688b20: ldur	x24, [x29, #-112]
fffffff008688b24: mov	w0, #212
fffffff008688b28: mov	w1, #6
fffffff008688b2c: bl	#56656	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008688b30: cbz	w0, #180	 ; -> 0xfffffff008688be4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13f0
fffffff008688b34: mov	w0, #212
fffffff008688b38: bl	#56716	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688b3c: mov	x25, x0
fffffff008688b40: bl	#540940	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688b44: mov	x23, x0
fffffff008688b48: mov	w0, #6
fffffff008688b4c: bl	#56752	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688b50: mov	x8, x24
fffffff008688b54: mov	x9, x22
fffffff008688b58: cbz	w25, #64	 ; -> 0xfffffff008688b98 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13a4
fffffff008688b5c: stp	x9, x8, [sp, #64]
fffffff008688b60: mov	x8, x21
fffffff008688b64: stp	x27, x8, [sp, #48]
fffffff008688b68: adrp	x8, #-20647936
fffffff008688b6c: add	x8, x8, #1692                   ; =1692
fffffff008688b70: stp	x8, x28, [sp, #32]
fffffff008688b74: adrp	x8, #-20455424
fffffff008688b78: add	x8, x8, #473                    ; =473
fffffff008688b7c: stp	x0, x8, [sp, #16]
fffffff008688b80: mov	w8, #212
fffffff008688b84: adrp	x0, #-20459520
fffffff008688b88: add	x0, x0, #1429                   ; =1429
fffffff008688b8c: stp	x23, x8, [sp]
fffffff008688b90: bl	#734552	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008688b94: b	#80	 ; -> 0xfffffff008688be4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13f0
fffffff008688b98: stp	x9, x8, [sp, #64]
fffffff008688b9c: mov	x8, x21
fffffff008688ba0: stp	x27, x8, [sp, #48]
fffffff008688ba4: adrp	x8, #-20647936
fffffff008688ba8: add	x8, x8, #1692                   ; =1692
fffffff008688bac: stp	x8, x28, [sp, #32]
fffffff008688bb0: adrp	x8, #-20455424
fffffff008688bb4: add	x8, x8, #473                    ; =473
fffffff008688bb8: stp	x0, x8, [sp, #16]
fffffff008688bbc: mov	w8, #212
fffffff008688bc0: stp	x23, x8, [sp]
fffffff008688bc4: adrp	x0, #-20959232
fffffff008688bc8: add	x0, x0, #2064                   ; =2064
fffffff008688bcc: adrp	x1, #-8744960
fffffff008688bd0: ldr	x1, [x1, #1024]
fffffff008688bd4: adrp	x3, #-20111360
fffffff008688bd8: add	x3, x3, #152                    ; =152
fffffff008688bdc: mov	w2, #0
fffffff008688be0: bl	#734248	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688be4: mov	x0, x24
fffffff008688be8: ldp	x29, x30, [sp, #240]
fffffff008688bec: ldp	x20, x19, [sp, #224]
fffffff008688bf0: ldp	x22, x21, [sp, #208]
fffffff008688bf4: ldp	x24, x23, [sp, #192]
fffffff008688bf8: ldp	x26, x25, [sp, #176]
fffffff008688bfc: ldp	x28, x27, [sp, #160]
fffffff008688c00: add	sp, sp, #256                    ; =256
fffffff008688c04: retab
fffffff008688c08: stp	x11, x12, [sp, #88]
fffffff008688c0c: stp	x9, x10, [sp, #72]
fffffff008688c10: stp	x23, x8, [sp, #56]
fffffff008688c14: adrp	x8, #-20643840
fffffff008688c18: add	x10, x8, #2322                  ; =2322
fffffff008688c1c: mov	w8, #172
fffffff008688c20: adrp	x9, #-20647936
fffffff008688c24: add	x9, x9, #1692                   ; =1692
fffffff008688c28: stp	x8, x10, [sp, #40]
fffffff008688c2c: adrp	x8, #-20455424
fffffff008688c30: add	x8, x8, #473                    ; =473
fffffff008688c34: stp	x8, x9, [sp, #24]
fffffff008688c38: mov	w8, #212
fffffff008688c3c: adrp	x3, #-20115456
fffffff008688c40: add	x3, x3, #3381                   ; =3381
fffffff008688c44: stp	x8, x0, [sp, #8]
fffffff008688c48: str	x25, [sp]
fffffff008688c4c: adrp	x0, #-20959232
fffffff008688c50: add	x0, x0, #2064                   ; =2064
fffffff008688c54: adrp	x1, #-8744960
fffffff008688c58: ldr	x1, [x1, #1024]
fffffff008688c5c: mov	w2, #0
fffffff008688c60: bl	#734120	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688c64: b	#-668	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688c68: stp	x8, x9, [sp, #64]
fffffff008688c6c: adrp	x8, #-20459520
fffffff008688c70: add	x8, x8, #970                    ; =970
fffffff008688c74: stp	x8, x23, [sp, #48]
fffffff008688c78: mov	w8, #233
fffffff008688c7c: adrp	x9, #-20647936
fffffff008688c80: add	x9, x9, #1692                   ; =1692
fffffff008688c84: stp	x9, x8, [sp, #32]
fffffff008688c88: adrp	x8, #-20455424
fffffff008688c8c: add	x8, x8, #473                    ; =473
fffffff008688c90: stp	x0, x8, [sp, #16]
fffffff008688c94: mov	w8, #212
fffffff008688c98: stp	x24, x8, [sp]
fffffff008688c9c: adrp	x0, #-20959232
fffffff008688ca0: add	x0, x0, #2064                   ; =2064
fffffff008688ca4: adrp	x1, #-8744960
fffffff008688ca8: ldr	x1, [x1, #1024]
fffffff008688cac: adrp	x3, #-20115456
fffffff008688cb0: add	x3, x3, #3794                   ; =3794
fffffff008688cb4: mov	w2, #0
fffffff008688cb8: bl	#734032	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688cbc: b	#-1900	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff008688cc0: stp	x19, x9, [sp, #72]
fffffff008688cc4: stp	x23, x8, [sp, #56]
fffffff008688cc8: adrp	x8, #-20459520
fffffff008688ccc: add	x10, x8, #691                   ; =691
fffffff008688cd0: mov	w8, #209
fffffff008688cd4: adrp	x9, #-20647936
fffffff008688cd8: add	x9, x9, #1692                   ; =1692
fffffff008688cdc: stp	x8, x10, [sp, #40]
fffffff008688ce0: adrp	x8, #-20455424
fffffff008688ce4: add	x8, x8, #473                    ; =473
fffffff008688ce8: stp	x8, x9, [sp, #24]
fffffff008688cec: mov	w8, #212
fffffff008688cf0: adrp	x3, #-20115456
fffffff008688cf4: add	x3, x3, #3586                   ; =3586
fffffff008688cf8: stp	x8, x0, [sp, #8]
fffffff008688cfc: str	x24, [sp]
fffffff008688d00: adrp	x0, #-20959232
fffffff008688d04: add	x0, x0, #2064                   ; =2064
fffffff008688d08: adrp	x1, #-8744960
fffffff008688d0c: ldr	x1, [x1, #1024]
fffffff008688d10: mov	w2, #0
fffffff008688d14: bl	#733940	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688d18: mov	w24, #-1003
fffffff008688d1c: b	#-856	 ; -> 0xfffffff0086889c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d0
fffffff008688d20: stp	x8, x19, [sp, #64]
fffffff008688d24: adrp	x8, #-20643840
fffffff008688d28: add	x8, x8, #2322                   ; =2322
fffffff008688d2c: stp	x8, x23, [sp, #48]
fffffff008688d30: mov	w8, #218
fffffff008688d34: adrp	x9, #-20647936
fffffff008688d38: add	x9, x9, #1692                   ; =1692
fffffff008688d3c: stp	x9, x8, [sp, #32]
fffffff008688d40: adrp	x8, #-20455424
fffffff008688d44: add	x8, x8, #473                    ; =473
fffffff008688d48: stp	x0, x8, [sp, #16]
fffffff008688d4c: mov	w8, #212
fffffff008688d50: stp	x25, x8, [sp]
fffffff008688d54: adrp	x0, #-20959232
fffffff008688d58: add	x0, x0, #2064                   ; =2064
fffffff008688d5c: adrp	x1, #-8744960
fffffff008688d60: ldr	x1, [x1, #1024]
fffffff008688d64: adrp	x3, #-20115456
fffffff008688d68: add	x3, x3, #3657                   ; =3657
fffffff008688d6c: mov	w2, #0
fffffff008688d70: bl	#733848	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688d74: b	#-940	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688d78: stp	x19, x9, [sp, #72]
fffffff008688d7c: stp	x23, x8, [sp, #56]
fffffff008688d80: adrp	x8, #-20459520
fffffff008688d84: add	x10, x8, #866                   ; =866
fffffff008688d88: mov	w8, #225
fffffff008688d8c: adrp	x9, #-20647936
fffffff008688d90: add	x9, x9, #1692                   ; =1692
fffffff008688d94: stp	x8, x10, [sp, #40]
fffffff008688d98: adrp	x8, #-20455424
fffffff008688d9c: add	x8, x8, #473                    ; =473
fffffff008688da0: stp	x8, x9, [sp, #24]
fffffff008688da4: mov	w8, #212
fffffff008688da8: adrp	x3, #-20115456
fffffff008688dac: add	x3, x3, #3723                   ; =3723
fffffff008688db0: stp	x8, x0, [sp, #8]
fffffff008688db4: str	x24, [sp]
fffffff008688db8: adrp	x0, #-20959232
fffffff008688dbc: add	x0, x0, #2064                   ; =2064
fffffff008688dc0: adrp	x1, #-8744960
fffffff008688dc4: ldr	x1, [x1, #1024]
fffffff008688dc8: mov	w2, #0
fffffff008688dcc: bl	#733756	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688dd0: b	#-2176	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
fffffff008688dd4: stp	x8, x25, [sp, #64]
fffffff008688dd8: adrp	x8, #-20643840
fffffff008688ddc: add	x8, x8, #2322                   ; =2322
fffffff008688de0: stp	x8, x23, [sp, #48]
fffffff008688de4: mov	w8, #281
fffffff008688de8: adrp	x9, #-20647936
fffffff008688dec: add	x9, x9, #1692                   ; =1692
fffffff008688df0: stp	x9, x8, [sp, #32]
fffffff008688df4: adrp	x8, #-20455424
fffffff008688df8: add	x8, x8, #473                    ; =473
fffffff008688dfc: stp	x0, x8, [sp, #16]
fffffff008688e00: mov	w8, #212
fffffff008688e04: stp	x26, x8, [sp]
fffffff008688e08: adrp	x0, #-20959232
fffffff008688e0c: add	x0, x0, #2064                   ; =2064
fffffff008688e10: adrp	x1, #-8744960
fffffff008688e14: ldr	x1, [x1, #1024]
fffffff008688e18: adrp	x3, #-20111360
fffffff008688e1c: add	x3, x3, #87                     ; =87
fffffff008688e20: mov	w2, #0
fffffff008688e24: bl	#733668	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688e28: b	#-1120	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688e2c: stp	x23, x8, [sp, #56]
fffffff008688e30: adrp	x8, #-20643840
fffffff008688e34: add	x10, x8, #2322                  ; =2322
fffffff008688e38: mov	w8, #250
fffffff008688e3c: adrp	x9, #-20647936
fffffff008688e40: add	x9, x9, #1692                   ; =1692
fffffff008688e44: stp	x8, x10, [sp, #40]
fffffff008688e48: adrp	x8, #-20455424
fffffff008688e4c: add	x8, x8, #473                    ; =473
fffffff008688e50: stp	x8, x9, [sp, #24]
fffffff008688e54: mov	w8, #212
fffffff008688e58: stp	x8, x0, [sp, #8]
fffffff008688e5c: str	x25, [sp]
fffffff008688e60: adrp	x0, #-20959232
fffffff008688e64: add	x0, x0, #2064                   ; =2064
fffffff008688e68: adrp	x1, #-8744960
fffffff008688e6c: ldr	x1, [x1, #1024]
fffffff008688e70: adrp	x3, #-20115456
fffffff008688e74: add	x3, x3, #3929                   ; =3929
fffffff008688e78: mov	w2, #0
fffffff008688e7c: bl	#733580	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688e80: b	#-1208	 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
fffffff008688e84: stp	x8, x9, [sp, #64]
fffffff008688e88: adrp	x8, #-20459520
fffffff008688e8c: add	x8, x8, #1073                   ; =1073
fffffff008688e90: stp	x8, x23, [sp, #48]
fffffff008688e94: mov	w8, #239
fffffff008688e98: adrp	x9, #-20647936
fffffff008688e9c: add	x9, x9, #1692                   ; =1692
fffffff008688ea0: stp	x9, x8, [sp, #32]
fffffff008688ea4: adrp	x8, #-20455424
fffffff008688ea8: add	x8, x8, #473                    ; =473
fffffff008688eac: stp	x0, x8, [sp, #16]
fffffff008688eb0: mov	w8, #212
fffffff008688eb4: stp	x24, x8, [sp]
fffffff008688eb8: adrp	x0, #-20959232
fffffff008688ebc: add	x0, x0, #2064                   ; =2064
fffffff008688ec0: adrp	x1, #-8744960
fffffff008688ec4: ldr	x1, [x1, #1024]
fffffff008688ec8: adrp	x3, #-20115456
fffffff008688ecc: add	x3, x3, #3861                   ; =3861
fffffff008688ed0: mov	w2, #0
fffffff008688ed4: bl	#733492	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008688ed8: b	#-2440	 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c

