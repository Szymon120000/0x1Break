0xfffffff0086877f4: hint	#34
0xfffffff0086877f8: pacibsp
0xfffffff0086877fc: sub	sp, sp, #256                    ; =256
0xfffffff008687800: stp	x28, x27, [sp, #160]
0xfffffff008687804: stp	x26, x25, [sp, #176]
0xfffffff008687808: stp	x24, x23, [sp, #192]
0xfffffff00868780c: stp	x22, x21, [sp, #208]
0xfffffff008687810: stp	x20, x19, [sp, #224]
0xfffffff008687814: stp	x29, x30, [sp, #240]
0xfffffff008687818: add	x29, sp, #240                   ; =240
0xfffffff00868781c: mov	x22, x5
0xfffffff008687820: mov	x20, x4
0xfffffff008687824: mov	x21, x3
0xfffffff008687828: mov	x27, x2
0xfffffff00868782c: mov	x28, x1
0xfffffff008687830: mov	x23, x0
0xfffffff008687834: mov	w0, #212
0xfffffff008687838: mov	w1, #6
0xfffffff00868783c: bl	#61504 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687840: cbz	w0, #172 ; -> 0xfffffff0086878ec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
0xfffffff008687844: mov	w0, #212
0xfffffff008687848: bl	#61564 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00868784c: mov	x26, x0
0xfffffff008687850: bl	#545788 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687854: mov	x24, x0
0xfffffff008687858: mov	w0, #6
0xfffffff00868785c: bl	#61600 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687860: cbz	w26, #60 ; -> 0xfffffff00868789c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xa8
0xfffffff008687864: stp	x21, x22, [sp, #56]
0xfffffff008687868: stp	x28, x27, [sp, #40]
0xfffffff00868786c: adrp	x8, #-20643840
0xfffffff008687870: add	x9, x8, #1692                   ; =1692
0xfffffff008687874: adrp	x8, #-20451328
0xfffffff008687878: add	x8, x8, #473                    ; =473
0xfffffff00868787c: stp	x8, x9, [sp, #24]
0xfffffff008687880: str	x0, [sp, #16]
0xfffffff008687884: mov	w8, #212
0xfffffff008687888: adrp	x0, #-20455424
0xfffffff00868788c: add	x0, x0, #10                     ; =10
0xfffffff008687890: stp	x24, x8, [sp]
0xfffffff008687894: bl	#739412 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008687898: b	#84 ; -> 0xfffffff0086878ec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
0xfffffff00868789c: mov	x8, x22
0xfffffff0086878a0: str	x8, [sp, #64]
0xfffffff0086878a4: mov	x8, x21
0xfffffff0086878a8: stp	x27, x8, [sp, #48]
0xfffffff0086878ac: adrp	x8, #-20643840
0xfffffff0086878b0: add	x8, x8, #1692                   ; =1692
0xfffffff0086878b4: stp	x8, x28, [sp, #32]
0xfffffff0086878b8: adrp	x8, #-20451328
0xfffffff0086878bc: add	x8, x8, #473                    ; =473
0xfffffff0086878c0: stp	x0, x8, [sp, #16]
0xfffffff0086878c4: mov	w8, #212
0xfffffff0086878c8: stp	x24, x8, [sp]
0xfffffff0086878cc: adrp	x0, #-20955136
0xfffffff0086878d0: add	x0, x0, #2064                   ; =2064
0xfffffff0086878d4: adrp	x1, #-8740864
0xfffffff0086878d8: ldr	x1, [x1, #1024]
0xfffffff0086878dc: adrp	x3, #-20111360
0xfffffff0086878e0: add	x3, x3, #3114                   ; =3114
0xfffffff0086878e4: mov	w2, #0
0xfffffff0086878e8: bl	#739104 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086878ec: movi	v0.2d, #0000000000000000
0xfffffff0086878f0: str	w21, [x23, #16]
0xfffffff0086878f4: fmov	d0, d0
0xfffffff0086878f8: stur	q0, [x23, #24]
0xfffffff0086878fc: stp	x28, x27, [x23]
0xfffffff008687900: ldr	w8, [x27, #8036]
0xfffffff008687904: cmp	w8, #20                         ; =20
0xfffffff008687908: stur	w20, [x29, #-112]
0xfffffff00868790c: b.ne	#12 ; -> 0xfffffff008687918 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x124
0xfffffff008687910: mov	w19, #0
0xfffffff008687914: b	#32 ; -> 0xfffffff008687934 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x140
0xfffffff008687918: cmp	w21, #2                         ; =2
0xfffffff00868791c: b.ne	#20 ; -> 0xfffffff008687930 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13c
0xfffffff008687920: ldr	w8, [x27, #620]
0xfffffff008687924: cmp	w8, #2                          ; =2
0xfffffff008687928: cset	w19, ne
0xfffffff00868792c: b	#28 ; -> 0xfffffff008687948 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x154
0xfffffff008687930: mov	w19, #1
0xfffffff008687934: cmp	w21, #1                         ; =1
0xfffffff008687938: b.eq	#72 ; -> 0xfffffff008687980 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x18c
0xfffffff00868793c: mov	x0, x27
0xfffffff008687940: cmp	w21, #2                         ; =2
0xfffffff008687944: b.ne	#76 ; -> 0xfffffff008687990 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
0xfffffff008687948: mov	w8, #56840
0xfffffff00868794c: mov	w9, #48264
0xfffffff008687950: mov	w10, #39689
0xfffffff008687954: mov	w11, #32405
0xfffffff008687958: add	x8, x27, x8
0xfffffff00868795c: add	x9, x27, x9
0xfffffff008687960: add	x11, x27, x11
0xfffffff008687964: strb	w19, [x11]
0xfffffff008687968: strb	w19, [x9]
0xfffffff00868796c: add	x9, x27, x10
0xfffffff008687970: strb	w19, [x9]
0xfffffff008687974: strb	w19, [x8]
0xfffffff008687978: mov	x0, x27
0xfffffff00868797c: b	#20 ; -> 0xfffffff008687990 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
0xfffffff008687980: mov	w8, #11945
0xfffffff008687984: add	x8, x27, x8
0xfffffff008687988: strb	w19, [x8]
0xfffffff00868798c: ldr	x0, [x23, #8]
0xfffffff008687990: mov	x1, x22
0xfffffff008687994: bl	#528104 ; -> 0xfffffff00870887c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti
0xfffffff008687998: mov	x25, x0
0xfffffff00868799c: ldr	w8, [x23, #16]
0xfffffff0086879a0: cmp	w8, #3                          ; =3
0xfffffff0086879a4: b.eq	#260 ; -> 0xfffffff008687aa8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2b4
0xfffffff0086879a8: cmp	w8, #2                          ; =2
0xfffffff0086879ac: b.eq	#52 ; -> 0xfffffff0086879e0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1ec
0xfffffff0086879b0: cmp	w8, #1                          ; =1
0xfffffff0086879b4: b.ne	#268 ; -> 0xfffffff008687ac0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2cc
0xfffffff0086879b8: cbz	w22, #276 ; -> 0xfffffff008687acc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d8
0xfffffff0086879bc: ldr	x8, [x23, #8]
0xfffffff0086879c0: ldr	w0, [x8, #7036]
0xfffffff0086879c4: ldr	w1, [x8, #7040]
0xfffffff0086879c8: ldr	w2, [x8, #11828]
0xfffffff0086879cc: bl	#-994328 ; -> 0xfffffff008594db4 __Z18AVC_CalcMaxDpbSizeii12_E_AVC_Level
0xfffffff0086879d0: mov	x26, x0
0xfffffff0086879d4: cmp	w25, w0
0xfffffff0086879d8: csel	w24, w25, w0, lt
0xfffffff0086879dc: b	#248 ; -> 0xfffffff008687ad4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2e0
0xfffffff0086879e0: ldr	x8, [x23, #8]
0xfffffff0086879e4: cbnz	w22, #16 ; -> 0xfffffff0086879f4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x200
0xfffffff0086879e8: ldr	w9, [x8, #8036]
0xfffffff0086879ec: cmp	w9, #20                         ; =20
0xfffffff0086879f0: b.ne	#2324 ; -> 0xfffffff008688304 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb10
0xfffffff0086879f4: add	x9, x8, #6, lsl #12             ; =24576
0xfffffff0086879f8: ldr	w0, [x8, #7036]
0xfffffff0086879fc: ldr	w1, [x8, #7040]
0xfffffff008687a00: ldr	w2, [x9, #576]
0xfffffff008687a04: ldr	w3, [x9, #628]
0xfffffff008687a08: bl	#699300 ; -> 0xfffffff0087325ac __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level
0xfffffff008687a0c: mov	x26, x0
0xfffffff008687a10: mov	x9, #0
0xfffffff008687a14: cmp	w0, #1                          ; =1
0xfffffff008687a18: csinc	w8, w0, wzr, gt
0xfffffff008687a1c: sub	w8, w8, #1                      ; =1
0xfffffff008687a20: cmp	w25, w8
0xfffffff008687a24: csel	w24, w25, w8, lt
0xfffffff008687a28: ldr	x8, [x23, #8]
0xfffffff008687a2c: mov	w10, #18040
0xfffffff008687a30: add	x10, x8, x10
0xfffffff008687a34: ldr	w11, [x8, #14176]
0xfffffff008687a38: mov	x12, #-1
0xfffffff008687a3c: str	w24, [x10, x9, lsl #2]
0xfffffff008687a40: add	x9, x9, #1                      ; =1
0xfffffff008687a44: add	x12, x12, #1                    ; =1
0xfffffff008687a48: cmp	x12, x11
0xfffffff008687a4c: b.lo	#-16 ; -> 0xfffffff008687a3c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x248
0xfffffff008687a50: mov	x13, #0
0xfffffff008687a54: mov	w9, #25128
0xfffffff008687a58: add	x9, x8, x9
0xfffffff008687a5c: mov	w14, #1
0xfffffff008687a60: mov	w10, #7284
0xfffffff008687a64: mov	x12, #0
0xfffffff008687a68: mov	x11, x14
0xfffffff008687a6c: mul	x13, x13, x10
0xfffffff008687a70: add	x14, x9, x13
0xfffffff008687a74: add	x13, x14, #508                  ; =508
0xfffffff008687a78: ldr	w14, [x14, #8]
0xfffffff008687a7c: mov	x15, #-1
0xfffffff008687a80: str	w24, [x13, x12, lsl #2]
0xfffffff008687a84: add	x12, x12, #1                    ; =1
0xfffffff008687a88: add	x15, x15, #1                    ; =1
0xfffffff008687a8c: cmp	x15, x14
0xfffffff008687a90: b.lo	#-16 ; -> 0xfffffff008687a80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x28c
0xfffffff008687a94: mov	w14, #0
0xfffffff008687a98: mov	w13, #1
0xfffffff008687a9c: tbnz	w11, #0, #-56 ; -> 0xfffffff008687a64 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x270
0xfffffff008687aa0: mov	w9, #8464
0xfffffff008687aa4: b	#88 ; -> 0xfffffff008687afc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x308
0xfffffff008687aa8: mov	w26, #0
0xfffffff008687aac: ldr	x8, [x23, #8]
0xfffffff008687ab0: mov	w9, #8464
0xfffffff008687ab4: add	x8, x8, x9
0xfffffff008687ab8: strb	w25, [x8]
0xfffffff008687abc: b	#8 ; -> 0xfffffff008687ac4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d0
0xfffffff008687ac0: mov	w26, #0
0xfffffff008687ac4: mov	x24, x25
0xfffffff008687ac8: b	#60 ; -> 0xfffffff008687b04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
0xfffffff008687acc: mov	w26, #0
0xfffffff008687ad0: mov	x24, x25
0xfffffff008687ad4: ldr	x8, [x23, #8]
0xfffffff008687ad8: mov	w9, #11852
0xfffffff008687adc: add	x8, x8, x9
0xfffffff008687ae0: strb	w24, [x8]
0xfffffff008687ae4: ldr	x8, [x23, #8]
0xfffffff008687ae8: mov	w9, #8008
0xfffffff008687aec: add	x9, x8, x9
0xfffffff008687af0: ldrb	w9, [x9]
0xfffffff008687af4: tbz	w9, #7, #16 ; -> 0xfffffff008687b04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
0xfffffff008687af8: mov	w9, #11899
0xfffffff008687afc: add	x8, x8, x9
0xfffffff008687b00: strb	w24, [x8]
0xfffffff008687b04: mov	w0, #212
0xfffffff008687b08: mov	w1, #8
0xfffffff008687b0c: bl	#60784 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687b10: cbz	w0, #244 ; -> 0xfffffff008687c04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x410
0xfffffff008687b14: stp	x28, x27, [x29, #-104]
0xfffffff008687b18: mov	w0, #212
0xfffffff008687b1c: bl	#60840 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687b20: mov	x28, x0
0xfffffff008687b24: bl	#545064 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687b28: mov	x27, x0
0xfffffff008687b2c: mov	w0, #8
0xfffffff008687b30: bl	#60876 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687b34: mov	x20, x23
0xfffffff008687b38: ldr	x8, [x23, #8]
0xfffffff008687b3c: ldr	x9, [x8, #96]
0xfffffff008687b40: ldr	w10, [x8, #8036]
0xfffffff008687b44: ldr	w11, [x8, #620]
0xfffffff008687b48: cbz	w28, #84 ; -> 0xfffffff008687b9c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x3a8
0xfffffff008687b4c: stp	x25, x24, [sp, #112]
0xfffffff008687b50: stp	x19, x26, [sp, #96]
0xfffffff008687b54: stp	x10, x11, [sp, #80]
0xfffffff008687b58: mov	x10, x22
0xfffffff008687b5c: mov	x11, x21
0xfffffff008687b60: stp	x11, x10, [sp, #64]
0xfffffff008687b64: stp	x8, x9, [sp, #48]
0xfffffff008687b68: mov	w8, #142
0xfffffff008687b6c: adrp	x9, #-20643840
0xfffffff008687b70: add	x9, x9, #1692                   ; =1692
0xfffffff008687b74: stp	x9, x8, [sp, #32]
0xfffffff008687b78: adrp	x8, #-20451328
0xfffffff008687b7c: add	x8, x8, #473                    ; =473
0xfffffff008687b80: stp	x0, x8, [sp, #16]
0xfffffff008687b84: mov	w8, #212
0xfffffff008687b88: adrp	x0, #-20455424
0xfffffff008687b8c: add	x0, x0, #54                     ; =54
0xfffffff008687b90: stp	x27, x8, [sp]
0xfffffff008687b94: bl	#738644 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008687b98: b	#100 ; -> 0xfffffff008687bfc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x408
0xfffffff008687b9c: stp	x25, x24, [sp, #112]
0xfffffff008687ba0: stp	x19, x26, [sp, #96]
0xfffffff008687ba4: stp	x10, x11, [sp, #80]
0xfffffff008687ba8: mov	x10, x22
0xfffffff008687bac: mov	x11, x21
0xfffffff008687bb0: stp	x11, x10, [sp, #64]
0xfffffff008687bb4: stp	x8, x9, [sp, #48]
0xfffffff008687bb8: mov	w8, #142
0xfffffff008687bbc: adrp	x9, #-20643840
0xfffffff008687bc0: add	x9, x9, #1692                   ; =1692
0xfffffff008687bc4: stp	x9, x8, [sp, #32]
0xfffffff008687bc8: adrp	x8, #-20451328
0xfffffff008687bcc: add	x8, x8, #473                    ; =473
0xfffffff008687bd0: stp	x0, x8, [sp, #16]
0xfffffff008687bd4: mov	w8, #212
0xfffffff008687bd8: adrp	x3, #-20111360
0xfffffff008687bdc: add	x3, x3, #3157                   ; =3157
0xfffffff008687be0: stp	x27, x8, [sp]
0xfffffff008687be4: adrp	x0, #-20955136
0xfffffff008687be8: add	x0, x0, #2064                   ; =2064
0xfffffff008687bec: adrp	x1, #-8740864
0xfffffff008687bf0: ldr	x1, [x1, #1024]
0xfffffff008687bf4: mov	w2, #0
0xfffffff008687bf8: bl	#738320 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008687bfc: ldp	x28, x27, [x29, #-104]
0xfffffff008687c00: mov	x23, x20
0xfffffff008687c04: ldr	w8, [x23, #16]
0xfffffff008687c08: cmp	w8, #3                          ; =3
0xfffffff008687c0c: b.eq	#984 ; -> 0xfffffff008687fe4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
0xfffffff008687c10: cmp	w8, #2                          ; =2
0xfffffff008687c14: b.eq	#276 ; -> 0xfffffff008687d28 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x534
0xfffffff008687c18: cmp	w8, #1                          ; =1
0xfffffff008687c1c: b.ne	#516 ; -> 0xfffffff008687e20 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x62c
0xfffffff008687c20: adrp	x0, #-8757248
0xfffffff008687c24: add	x0, x0, #2224                   ; =2224
0xfffffff008687c28: bl	#736800 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff008687c2c: bl	#-250532 ; -> 0xfffffff00864a988 __Z14AVE_AVC_SetSPSPK21_S_AVE_Syntax_Cfg_AVCyP10_S_AVC_SPS+0x250
0xfffffff008687c30: str	x0, [x23, #40]
0xfffffff008687c34: adrp	x0, #-8757248
0xfffffff008687c38: add	x0, x0, #2288                   ; =2288
0xfffffff008687c3c: bl	#736780 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff008687c40: bl	#517332 ; -> 0xfffffff008706114 __Z18AVE_SVESched_PrintP15_S_AVE_SVESchedjiPKci+0x544
0xfffffff008687c44: str	x0, [x23, #48]
0xfffffff008687c48: adrp	x0, #-8757248
0xfffffff008687c4c: add	x0, x0, #2352                   ; =2352
0xfffffff008687c50: bl	#736760 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff008687c54: mov	x24, x0
0xfffffff008687c58: bl	#-1133656 ; -> 0xfffffff008573000 __ZN9AVC_Slice25Write_dec_ref_pic_markingEP16AVE_SyntaxWriter+0xa5c
0xfffffff008687c5c: str	x0, [x23, #56]
0xfffffff008687c60: ldr	x0, [x23, #40]
0xfffffff008687c64: cbz	x0, #560 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff008687c68: cbz	x24, #556 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff008687c6c: ldr	x8, [x23, #48]
0xfffffff008687c70: cbz	x8, #548 ; -> 0xfffffff008687e94 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff008687c74: ldp	x1, x8, [x23]
0xfffffff008687c78: mov	w9, #11820
0xfffffff008687c7c: mov	w10, #12980
0xfffffff008687c80: ldr	x4, [x8, #6976]
0xfffffff008687c84: add	x2, x8, x9
0xfffffff008687c88: add	x3, x8, x10
0xfffffff008687c8c: bl	#-250180 ; -> 0xfffffff00864ab48 __ZN11AVE_AVC_SPS4InitEyPK21_S_AVE_Syntax_Cfg_AVCP10_S_AVC_SPSy
0xfffffff008687c90: cbz	w0, #1888 ; -> 0xfffffff0086883f0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xbfc
0xfffffff008687c94: mov	x24, x0
0xfffffff008687c98: mov	w0, #212
0xfffffff008687c9c: mov	w1, #4
0xfffffff008687ca0: bl	#60380 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687ca4: cbz	w0, #3364 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
0xfffffff008687ca8: mov	w0, #212
0xfffffff008687cac: bl	#60440 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687cb0: mov	x26, x0
0xfffffff008687cb4: bl	#544664 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687cb8: mov	x25, x0
0xfffffff008687cbc: mov	w0, #4
0xfffffff008687cc0: bl	#60476 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687cc4: ldr	x9, [x23, #40]
0xfffffff008687cc8: ldp	x8, x12, [x23]
0xfffffff008687ccc: mov	w10, #11820
0xfffffff008687cd0: add	x10, x12, x10
0xfffffff008687cd4: mov	w11, #12980
0xfffffff008687cd8: add	x11, x12, x11
0xfffffff008687cdc: ldr	x12, [x12, #6976]
0xfffffff008687ce0: cbz	w26, #2392 ; -> 0xfffffff008688638 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe44
0xfffffff008687ce4: stp	x12, x24, [sp, #96]
0xfffffff008687ce8: stp	x10, x11, [sp, #80]
0xfffffff008687cec: adrp	x10, #-20639744
0xfffffff008687cf0: add	x10, x10, #2322                 ; =2322
0xfffffff008687cf4: stp	x8, x9, [sp, #64]
0xfffffff008687cf8: stp	x10, x23, [sp, #48]
0xfffffff008687cfc: mov	w8, #166
0xfffffff008687d00: adrp	x9, #-20643840
0xfffffff008687d04: add	x9, x9, #1692                   ; =1692
0xfffffff008687d08: stp	x9, x8, [sp, #32]
0xfffffff008687d0c: adrp	x8, #-20451328
0xfffffff008687d10: add	x8, x8, #473                    ; =473
0xfffffff008687d14: stp	x0, x8, [sp, #16]
0xfffffff008687d18: mov	w8, #212
0xfffffff008687d1c: adrp	x0, #-20455424
0xfffffff008687d20: add	x0, x0, #299                    ; =299
0xfffffff008687d24: b	#2860 ; -> 0xfffffff008688850 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x105c
0xfffffff008687d28: adrp	x0, #-8757248
0xfffffff008687d2c: add	x0, x0, #2416                   ; =2416
0xfffffff008687d30: bl	#736536 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff008687d34: mov	x24, x0
0xfffffff008687d38: ldr	x8, [x23, #8]
0xfffffff008687d3c: mov	w9, #14168
0xfffffff008687d40: mov	w10, #32220
0xfffffff008687d44: add	x1, x8, x9
0xfffffff008687d48: add	x2, x8, x10
0xfffffff008687d4c: bl	#120620 ; -> 0xfffffff0086a5478 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3c0
0xfffffff008687d50: str	x0, [x23, #40]
0xfffffff008687d54: cbz	x0, #444 ; -> 0xfffffff008687f10 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x71c
0xfffffff008687d58: stur	x22, [x29, #-96]
0xfffffff008687d5c: mov	x22, x21
0xfffffff008687d60: ldr	x19, [x23, #8]
0xfffffff008687d64: mov	w21, #8224
0xfffffff008687d68: ldr	w26, [x19, #7076]
0xfffffff008687d6c: ldr	x0, [x19, #1512]
0xfffffff008687d70: bl	#-1119412 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff008687d74: mov	x3, x0
0xfffffff008687d78: ldr	x8, [x23, #8]
0xfffffff008687d7c: mov	w9, #8736
0xfffffff008687d80: add	x8, x8, x9
0xfffffff008687d84: ldrb	w8, [x8]
0xfffffff008687d88: add	x1, x19, x21
0xfffffff008687d8c: and	w4, w8, #0x1
0xfffffff008687d90: mov	x0, x24
0xfffffff008687d94: mov	x2, x26
0xfffffff008687d98: bl	#120604 ; -> 0xfffffff0086a54b4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3fc
0xfffffff008687d9c: cbz	w0, #812 ; -> 0xfffffff0086880c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x8d4
0xfffffff008687da0: mov	x24, x0
0xfffffff008687da4: mov	w0, #212
0xfffffff008687da8: mov	w1, #4
0xfffffff008687dac: bl	#60112 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687db0: cbz	w0, #3088 ; -> 0xfffffff0086889c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11cc
0xfffffff008687db4: mov	w0, #212
0xfffffff008687db8: bl	#60172 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687dbc: mov	x26, x0
0xfffffff008687dc0: bl	#544396 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687dc4: mov	x25, x0
0xfffffff008687dc8: mov	w0, #4
0xfffffff008687dcc: bl	#60208 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687dd0: ldr	x8, [x23]
0xfffffff008687dd4: mov	x21, x22
0xfffffff008687dd8: cbz	w26, #1740 ; -> 0xfffffff0086884a4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xcb0
0xfffffff008687ddc: adrp	x9, #-20639744
0xfffffff008687de0: add	x10, x9, #2322                  ; =2322
0xfffffff008687de4: stp	x23, x8, [sp, #56]
0xfffffff008687de8: mov	w8, #199
0xfffffff008687dec: adrp	x9, #-20643840
0xfffffff008687df0: add	x9, x9, #1692                   ; =1692
0xfffffff008687df4: stp	x8, x10, [sp, #40]
0xfffffff008687df8: adrp	x8, #-20451328
0xfffffff008687dfc: add	x8, x8, #473                    ; =473
0xfffffff008687e00: stp	x8, x9, [sp, #24]
0xfffffff008687e04: str	x0, [sp, #16]
0xfffffff008687e08: mov	w8, #212
0xfffffff008687e0c: adrp	x0, #-20455424
0xfffffff008687e10: add	x0, x0, #555                    ; =555
0xfffffff008687e14: stp	x25, x8, [sp]
0xfffffff008687e18: bl	#738000 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008687e1c: b	#2984 ; -> 0xfffffff0086889c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d0
0xfffffff008687e20: mov	w0, #212
0xfffffff008687e24: mov	w1, #5
0xfffffff008687e28: bl	#59988 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687e2c: cbz	w0, #428 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff008687e30: mov	w0, #212
0xfffffff008687e34: bl	#60048 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687e38: mov	x25, x0
0xfffffff008687e3c: bl	#544272 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687e40: mov	x24, x0
0xfffffff008687e44: mov	w0, #5
0xfffffff008687e48: bl	#60084 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687e4c: ldr	x8, [x23]
0xfffffff008687e50: mov	x9, x21
0xfffffff008687e54: cbz	w25, #312 ; -> 0xfffffff008687f8c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x798
0xfffffff008687e58: stp	x8, x9, [sp, #56]
0xfffffff008687e5c: mov	w8, #258
0xfffffff008687e60: adrp	x9, #-20643840
0xfffffff008687e64: add	x9, x9, #1692                   ; =1692
0xfffffff008687e68: stp	x8, x23, [sp, #40]
0xfffffff008687e6c: adrp	x8, #-20451328
0xfffffff008687e70: add	x8, x8, #473                    ; =473
0xfffffff008687e74: stp	x8, x9, [sp, #24]
0xfffffff008687e78: str	x0, [sp, #16]
0xfffffff008687e7c: mov	w8, #212
0xfffffff008687e80: adrp	x0, #-20455424
0xfffffff008687e84: add	x0, x0, #1175                   ; =1175
0xfffffff008687e88: stp	x24, x8, [sp]
0xfffffff008687e8c: bl	#737884 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008687e90: b	#328 ; -> 0xfffffff008687fd8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff008687e94: mov	w0, #212
0xfffffff008687e98: mov	w1, #4
0xfffffff008687e9c: bl	#59872 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687ea0: cbz	w0, #1712 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
0xfffffff008687ea4: mov	w0, #212
0xfffffff008687ea8: bl	#59932 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687eac: mov	x25, x0
0xfffffff008687eb0: bl	#544156 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687eb4: mov	x24, x0
0xfffffff008687eb8: mov	w0, #4
0xfffffff008687ebc: bl	#59968 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687ec0: ldr	x8, [x23]
0xfffffff008687ec4: ldp	x9, x10, [x23, #40]
0xfffffff008687ec8: ldr	x11, [x23, #56]
0xfffffff008687ecc: cbz	w25, #1092 ; -> 0xfffffff008688310 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb1c
0xfffffff008687ed0: stp	x10, x11, [sp, #80]
0xfffffff008687ed4: adrp	x10, #-20455424
0xfffffff008687ed8: add	x10, x10, #201                  ; =201
0xfffffff008687edc: stp	x8, x9, [sp, #64]
0xfffffff008687ee0: stp	x10, x23, [sp, #48]
0xfffffff008687ee4: mov	w8, #159
0xfffffff008687ee8: adrp	x9, #-20643840
0xfffffff008687eec: add	x9, x9, #1692                   ; =1692
0xfffffff008687ef0: stp	x9, x8, [sp, #32]
0xfffffff008687ef4: adrp	x8, #-20451328
0xfffffff008687ef8: add	x8, x8, #473                    ; =473
0xfffffff008687efc: stp	x0, x8, [sp, #16]
0xfffffff008687f00: mov	w8, #212
0xfffffff008687f04: adrp	x0, #-20455424
0xfffffff008687f08: add	x0, x0, #117                    ; =117
0xfffffff008687f0c: b	#116 ; -> 0xfffffff008687f80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
0xfffffff008687f10: mov	w0, #212
0xfffffff008687f14: mov	w1, #4
0xfffffff008687f18: bl	#59748 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008687f1c: cbz	w0, #1588 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
0xfffffff008687f20: mov	w0, #212
0xfffffff008687f24: bl	#59808 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008687f28: mov	x25, x0
0xfffffff008687f2c: bl	#544032 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008687f30: mov	x24, x0
0xfffffff008687f34: mov	w0, #4
0xfffffff008687f38: bl	#59844 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008687f3c: ldr	x8, [x23]
0xfffffff008687f40: ldr	x9, [x23, #40]
0xfffffff008687f44: cbz	w25, #1464 ; -> 0xfffffff0086884fc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd08
0xfffffff008687f48: adrp	x10, #-20455424
0xfffffff008687f4c: add	x10, x10, #523                  ; =523
0xfffffff008687f50: stp	x8, x9, [sp, #64]
0xfffffff008687f54: stp	x10, x23, [sp, #48]
0xfffffff008687f58: mov	w8, #192
0xfffffff008687f5c: adrp	x9, #-20643840
0xfffffff008687f60: add	x9, x9, #1692                   ; =1692
0xfffffff008687f64: stp	x9, x8, [sp, #32]
0xfffffff008687f68: adrp	x8, #-20451328
0xfffffff008687f6c: add	x8, x8, #473                    ; =473
0xfffffff008687f70: stp	x0, x8, [sp, #16]
0xfffffff008687f74: mov	w8, #212
0xfffffff008687f78: adrp	x0, #-20455424
0xfffffff008687f7c: add	x0, x0, #454                    ; =454
0xfffffff008687f80: stp	x24, x8, [sp]
0xfffffff008687f84: bl	#737636 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008687f88: b	#1480 ; -> 0xfffffff008688550 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd5c
0xfffffff008687f8c: stp	x8, x9, [sp, #56]
0xfffffff008687f90: mov	w8, #258
0xfffffff008687f94: adrp	x9, #-20643840
0xfffffff008687f98: add	x9, x9, #1692                   ; =1692
0xfffffff008687f9c: stp	x8, x23, [sp, #40]
0xfffffff008687fa0: adrp	x8, #-20451328
0xfffffff008687fa4: add	x8, x8, #473                    ; =473
0xfffffff008687fa8: stp	x8, x9, [sp, #24]
0xfffffff008687fac: mov	w8, #212
0xfffffff008687fb0: stp	x8, x0, [sp, #8]
0xfffffff008687fb4: str	x24, [sp]
0xfffffff008687fb8: adrp	x0, #-20955136
0xfffffff008687fbc: add	x0, x0, #2064                   ; =2064
0xfffffff008687fc0: adrp	x1, #-8740864
0xfffffff008687fc4: ldr	x1, [x1, #1024]
0xfffffff008687fc8: adrp	x3, #-20111360
0xfffffff008687fcc: add	x3, x3, #3998                   ; =3998
0xfffffff008687fd0: mov	w2, #0
0xfffffff008687fd4: bl	#737332 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008687fd8: ldr	w8, [x23, #16]
0xfffffff008687fdc: cmp	w8, #3                          ; =3
0xfffffff008687fe0: b.ne	#12 ; -> 0xfffffff008687fec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f8
0xfffffff008687fe4: mov	w24, #0
0xfffffff008687fe8: b	#2876 ; -> 0xfffffff008688b24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
0xfffffff008687fec: ldr	x8, [x23, #8]
0xfffffff008687ff0: ldr	w9, [x8, #8036]
0xfffffff008687ff4: cmp	w9, #20                         ; =20
0xfffffff008687ff8: b.eq	#16 ; -> 0xfffffff008688008 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x814
0xfffffff008687ffc: ldr	w9, [x8, #620]
0xfffffff008688000: cmp	w9, #2                          ; =2
0xfffffff008688004: b.ne	#-32 ; -> 0xfffffff008687fe4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
0xfffffff008688008: mov	w9, #9432
0xfffffff00868800c: str	wzr, [x8, #9768]
0xfffffff008688010: add	x25, x8, x9
0xfffffff008688014: movi	v0.2d, #0000000000000000
0xfffffff008688018: stp	q0, q0, [x25, #304]
0xfffffff00868801c: stp	q0, q0, [x25, #272]
0xfffffff008688020: stp	q0, q0, [x25, #240]
0xfffffff008688024: stp	q0, q0, [x25, #208]
0xfffffff008688028: stp	q0, q0, [x25, #176]
0xfffffff00868802c: stp	q0, q0, [x25, #144]
0xfffffff008688030: stp	q0, q0, [x25, #112]
0xfffffff008688034: stp	q0, q0, [x25, #80]
0xfffffff008688038: stp	q0, q0, [x25, #48]
0xfffffff00868803c: stp	q0, q0, [x25, #16]
0xfffffff008688040: str	q0, [x25]
0xfffffff008688044: mov	x0, x23
0xfffffff008688048: mov	x1, x25
0xfffffff00868804c: bl	#3728 ; -> 0xfffffff008688edc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext
0xfffffff008688050: cbz	w0, #796 ; -> 0xfffffff00868836c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb78
0xfffffff008688054: mov	x24, x0
0xfffffff008688058: mov	w0, #212
0xfffffff00868805c: mov	w1, #4
0xfffffff008688060: bl	#59420 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008688064: cbz	w0, #2404 ; -> 0xfffffff0086889c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11d4
0xfffffff008688068: mov	w0, #212
0xfffffff00868806c: bl	#59480 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008688070: mov	x19, x0
0xfffffff008688074: bl	#543704 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008688078: mov	x26, x0
0xfffffff00868807c: mov	w0, #4
0xfffffff008688080: bl	#59516 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008688084: ldr	x8, [x23]
0xfffffff008688088: cbz	w19, #1232 ; -> 0xfffffff008688558 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd64
0xfffffff00868808c: adrp	x9, #-20643840
0xfffffff008688090: add	x9, x9, #2322                   ; =2322
0xfffffff008688094: stp	x8, x25, [sp, #64]
0xfffffff008688098: stp	x9, x23, [sp, #48]
0xfffffff00868809c: mov	w8, #273
0xfffffff0086880a0: adrp	x9, #-20647936
0xfffffff0086880a4: add	x9, x9, #1692                   ; =1692
0xfffffff0086880a8: stp	x9, x8, [sp, #32]
0xfffffff0086880ac: adrp	x8, #-20455424
0xfffffff0086880b0: add	x8, x8, #473                    ; =473
0xfffffff0086880b4: stp	x0, x8, [sp, #16]
0xfffffff0086880b8: mov	w8, #212
0xfffffff0086880bc: adrp	x0, #-20459520
0xfffffff0086880c0: add	x0, x0, #1231                   ; =1231
0xfffffff0086880c4: b	#1388 ; -> 0xfffffff008688630 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe3c
0xfffffff0086880c8: stur	x28, [x29, #-104]
0xfffffff0086880cc: ldr	x8, [x23, #8]
