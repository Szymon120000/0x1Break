0xfffffff0086bc838: hint	#34
0xfffffff0086bc83c: pacibsp
0xfffffff0086bc840: sub	sp, sp, #256                    ; =256
0xfffffff0086bc844: stp	x28, x27, [sp, #160]
0xfffffff0086bc848: stp	x26, x25, [sp, #176]
0xfffffff0086bc84c: stp	x24, x23, [sp, #192]
0xfffffff0086bc850: stp	x22, x21, [sp, #208]
0xfffffff0086bc854: stp	x20, x19, [sp, #224]
0xfffffff0086bc858: stp	x29, x30, [sp, #240]
0xfffffff0086bc85c: add	x29, sp, #240                   ; =240
0xfffffff0086bc860: mov	x22, x5
0xfffffff0086bc864: mov	x20, x4
0xfffffff0086bc868: mov	x21, x3
0xfffffff0086bc86c: mov	x27, x2
0xfffffff0086bc870: mov	x28, x1
0xfffffff0086bc874: mov	x23, x0
0xfffffff0086bc878: mov	w0, #212
0xfffffff0086bc87c: mov	w1, #6
0xfffffff0086bc880: bl	#61544 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bc884: cbz	w0, #172 ; -> 0xfffffff0086bc930 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
0xfffffff0086bc888: mov	w0, #212
0xfffffff0086bc88c: bl	#61604 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bc890: mov	x26, x0
0xfffffff0086bc894: bl	#547092 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bc898: mov	x24, x0
0xfffffff0086bc89c: mov	w0, #6
0xfffffff0086bc8a0: bl	#61640 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bc8a4: cbz	w26, #60 ; -> 0xfffffff0086bc8e0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xa8
0xfffffff0086bc8a8: stp	x21, x22, [sp, #56]
0xfffffff0086bc8ac: stp	x28, x27, [sp, #40]
0xfffffff0086bc8b0: adrp	x8, #-20840448
0xfffffff0086bc8b4: add	x9, x8, #812                    ; =812
0xfffffff0086bc8b8: adrp	x8, #-20647936
0xfffffff0086bc8bc: add	x8, x8, #3832                   ; =3832
0xfffffff0086bc8c0: stp	x8, x9, [sp, #24]
0xfffffff0086bc8c4: str	x0, [sp, #16]
0xfffffff0086bc8c8: mov	w8, #212
0xfffffff0086bc8cc: adrp	x0, #-20652032
0xfffffff0086bc8d0: add	x0, x0, #3369                   ; =3369
0xfffffff0086bc8d4: stp	x24, x8, [sp]
0xfffffff0086bc8d8: bl	#740736 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bc8dc: b	#84 ; -> 0xfffffff0086bc930 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf8
0xfffffff0086bc8e0: mov	x8, x22
0xfffffff0086bc8e4: str	x8, [sp, #64]
0xfffffff0086bc8e8: mov	x8, x21
0xfffffff0086bc8ec: stp	x27, x8, [sp, #48]
0xfffffff0086bc8f0: adrp	x8, #-20840448
0xfffffff0086bc8f4: add	x8, x8, #812                    ; =812
0xfffffff0086bc8f8: stp	x8, x28, [sp, #32]
0xfffffff0086bc8fc: adrp	x8, #-20647936
0xfffffff0086bc900: add	x8, x8, #3832                   ; =3832
0xfffffff0086bc904: stp	x0, x8, [sp, #16]
0xfffffff0086bc908: mov	w8, #212
0xfffffff0086bc90c: stp	x24, x8, [sp]
0xfffffff0086bc910: adrp	x0, #-21151744
0xfffffff0086bc914: add	x0, x0, #1232                   ; =1232
0xfffffff0086bc918: adrp	x1, #-8892416
0xfffffff0086bc91c: ldr	x1, [x1, #3800]
0xfffffff0086bc920: adrp	x3, #-20299776
0xfffffff0086bc924: add	x3, x3, #3799                   ; =3799
0xfffffff0086bc928: mov	w2, #0
0xfffffff0086bc92c: bl	#740428 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bc930: movi	v0.2d, #0000000000000000
0xfffffff0086bc934: str	w21, [x23, #16]
0xfffffff0086bc938: fmov	d0, d0
0xfffffff0086bc93c: stur	q0, [x23, #24]
0xfffffff0086bc940: stp	x28, x27, [x23]
0xfffffff0086bc944: ldr	w8, [x27, #8044]
0xfffffff0086bc948: cmp	w8, #20                         ; =20
0xfffffff0086bc94c: stur	w20, [x29, #-112]
0xfffffff0086bc950: b.ne	#12 ; -> 0xfffffff0086bc95c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x124
0xfffffff0086bc954: mov	w19, #0
0xfffffff0086bc958: b	#32 ; -> 0xfffffff0086bc978 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x140
0xfffffff0086bc95c: cmp	w21, #2                         ; =2
0xfffffff0086bc960: b.ne	#20 ; -> 0xfffffff0086bc974 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13c
0xfffffff0086bc964: ldr	w8, [x27, #620]
0xfffffff0086bc968: cmp	w8, #2                          ; =2
0xfffffff0086bc96c: cset	w19, ne
0xfffffff0086bc970: b	#28 ; -> 0xfffffff0086bc98c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x154
0xfffffff0086bc974: mov	w19, #1
0xfffffff0086bc978: cmp	w21, #1                         ; =1
0xfffffff0086bc97c: b.eq	#72 ; -> 0xfffffff0086bc9c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x18c
0xfffffff0086bc980: mov	x0, x27
0xfffffff0086bc984: cmp	w21, #2                         ; =2
0xfffffff0086bc988: b.ne	#76 ; -> 0xfffffff0086bc9d4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
0xfffffff0086bc98c: mov	w8, #56848
0xfffffff0086bc990: mov	w9, #48272
0xfffffff0086bc994: mov	w10, #39697
0xfffffff0086bc998: mov	w11, #32413
0xfffffff0086bc99c: add	x8, x27, x8
0xfffffff0086bc9a0: add	x9, x27, x9
0xfffffff0086bc9a4: add	x11, x27, x11
0xfffffff0086bc9a8: strb	w19, [x11]
0xfffffff0086bc9ac: strb	w19, [x9]
0xfffffff0086bc9b0: add	x9, x27, x10
0xfffffff0086bc9b4: strb	w19, [x9]
0xfffffff0086bc9b8: strb	w19, [x8]
0xfffffff0086bc9bc: mov	x0, x27
0xfffffff0086bc9c0: b	#20 ; -> 0xfffffff0086bc9d4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x19c
0xfffffff0086bc9c4: mov	w8, #11953
0xfffffff0086bc9c8: add	x8, x27, x8
0xfffffff0086bc9cc: strb	w19, [x8]
0xfffffff0086bc9d0: ldr	x0, [x23, #8]
0xfffffff0086bc9d4: mov	x1, x22
0xfffffff0086bc9d8: bl	#529408 ; -> 0xfffffff00873ddd8 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti
0xfffffff0086bc9dc: mov	x25, x0
0xfffffff0086bc9e0: ldr	w8, [x23, #16]
0xfffffff0086bc9e4: cmp	w8, #3                          ; =3
0xfffffff0086bc9e8: b.eq	#260 ; -> 0xfffffff0086bcaec __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2b4
0xfffffff0086bc9ec: cmp	w8, #2                          ; =2
0xfffffff0086bc9f0: b.eq	#52 ; -> 0xfffffff0086bca24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1ec
0xfffffff0086bc9f4: cmp	w8, #1                          ; =1
0xfffffff0086bc9f8: b.ne	#268 ; -> 0xfffffff0086bcb04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2cc
0xfffffff0086bc9fc: cbz	w22, #276 ; -> 0xfffffff0086bcb10 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d8
0xfffffff0086bca00: ldr	x8, [x23, #8]
0xfffffff0086bca04: ldr	w0, [x8, #7044]
0xfffffff0086bca08: ldr	w1, [x8, #7048]
0xfffffff0086bca0c: ldr	w2, [x8, #11836]
0xfffffff0086bca10: bl	#-1008656 ; -> 0xfffffff0085c6600 __Z18AVC_CalcMaxDpbSizeii12_E_AVC_Level
0xfffffff0086bca14: mov	x26, x0
0xfffffff0086bca18: cmp	w25, w0
0xfffffff0086bca1c: csel	w24, w25, w0, lt
0xfffffff0086bca20: b	#248 ; -> 0xfffffff0086bcb18 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2e0
0xfffffff0086bca24: ldr	x8, [x23, #8]
0xfffffff0086bca28: cbnz	w22, #16 ; -> 0xfffffff0086bca38 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x200
0xfffffff0086bca2c: ldr	w9, [x8, #8044]
0xfffffff0086bca30: cmp	w9, #20                         ; =20
0xfffffff0086bca34: b.ne	#2364 ; -> 0xfffffff0086bd370 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb38
0xfffffff0086bca38: add	x9, x8, #6, lsl #12             ; =24576
0xfffffff0086bca3c: ldr	w0, [x8, #7044]
0xfffffff0086bca40: ldr	w1, [x8, #7048]
0xfffffff0086bca44: ldr	w2, [x9, #584]
0xfffffff0086bca48: ldr	w3, [x9, #636]
0xfffffff0086bca4c: bl	#700616 ; -> 0xfffffff008767b14 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level
0xfffffff0086bca50: mov	x26, x0
0xfffffff0086bca54: mov	x9, #0
0xfffffff0086bca58: cmp	w0, #1                          ; =1
0xfffffff0086bca5c: csinc	w8, w0, wzr, gt
0xfffffff0086bca60: sub	w8, w8, #1                      ; =1
0xfffffff0086bca64: cmp	w25, w8
0xfffffff0086bca68: csel	w24, w25, w8, lt
0xfffffff0086bca6c: ldr	x8, [x23, #8]
0xfffffff0086bca70: mov	w10, #18048
0xfffffff0086bca74: add	x10, x8, x10
0xfffffff0086bca78: ldr	w11, [x8, #14184]
0xfffffff0086bca7c: mov	x12, #-1
0xfffffff0086bca80: str	w24, [x10, x9, lsl #2]
0xfffffff0086bca84: add	x9, x9, #1                      ; =1
0xfffffff0086bca88: add	x12, x12, #1                    ; =1
0xfffffff0086bca8c: cmp	x12, x11
0xfffffff0086bca90: b.lo	#-16 ; -> 0xfffffff0086bca80 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x248
0xfffffff0086bca94: mov	x13, #0
0xfffffff0086bca98: mov	w9, #25136
0xfffffff0086bca9c: add	x9, x8, x9
0xfffffff0086bcaa0: mov	w14, #1
0xfffffff0086bcaa4: mov	w10, #7284
0xfffffff0086bcaa8: mov	x12, #0
0xfffffff0086bcaac: mov	x11, x14
0xfffffff0086bcab0: mul	x13, x13, x10
0xfffffff0086bcab4: add	x14, x9, x13
0xfffffff0086bcab8: add	x13, x14, #508                  ; =508
0xfffffff0086bcabc: ldr	w14, [x14, #8]
0xfffffff0086bcac0: mov	x15, #-1
0xfffffff0086bcac4: str	w24, [x13, x12, lsl #2]
0xfffffff0086bcac8: add	x12, x12, #1                    ; =1
0xfffffff0086bcacc: add	x15, x15, #1                    ; =1
0xfffffff0086bcad0: cmp	x15, x14
0xfffffff0086bcad4: b.lo	#-16 ; -> 0xfffffff0086bcac4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x28c
0xfffffff0086bcad8: mov	w14, #0
0xfffffff0086bcadc: mov	w13, #1
0xfffffff0086bcae0: tbnz	w11, #0, #-56 ; -> 0xfffffff0086bcaa8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x270
0xfffffff0086bcae4: mov	w9, #8472
0xfffffff0086bcae8: b	#88 ; -> 0xfffffff0086bcb40 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x308
0xfffffff0086bcaec: mov	w26, #0
0xfffffff0086bcaf0: ldr	x8, [x23, #8]
0xfffffff0086bcaf4: mov	w9, #8472
0xfffffff0086bcaf8: add	x8, x8, x9
0xfffffff0086bcafc: strb	w25, [x8]
0xfffffff0086bcb00: b	#8 ; -> 0xfffffff0086bcb08 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2d0
0xfffffff0086bcb04: mov	w26, #0
0xfffffff0086bcb08: mov	x24, x25
0xfffffff0086bcb0c: b	#60 ; -> 0xfffffff0086bcb48 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
0xfffffff0086bcb10: mov	w26, #0
0xfffffff0086bcb14: mov	x24, x25
0xfffffff0086bcb18: ldr	x8, [x23, #8]
0xfffffff0086bcb1c: mov	w9, #11860
0xfffffff0086bcb20: add	x8, x8, x9
0xfffffff0086bcb24: strb	w24, [x8]
0xfffffff0086bcb28: ldr	x8, [x23, #8]
0xfffffff0086bcb2c: mov	w9, #8016
0xfffffff0086bcb30: add	x9, x8, x9
0xfffffff0086bcb34: ldrb	w9, [x9]
0xfffffff0086bcb38: tbz	w9, #7, #16 ; -> 0xfffffff0086bcb48 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x310
0xfffffff0086bcb3c: mov	w9, #11907
0xfffffff0086bcb40: add	x8, x8, x9
0xfffffff0086bcb44: strb	w24, [x8]
0xfffffff0086bcb48: mov	w0, #212
0xfffffff0086bcb4c: mov	w1, #8
0xfffffff0086bcb50: bl	#60824 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bcb54: cbz	w0, #244 ; -> 0xfffffff0086bcc48 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x410
0xfffffff0086bcb58: stp	x28, x27, [x29, #-104]
0xfffffff0086bcb5c: mov	w0, #212
0xfffffff0086bcb60: bl	#60880 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bcb64: mov	x28, x0
0xfffffff0086bcb68: bl	#546368 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bcb6c: mov	x27, x0
0xfffffff0086bcb70: mov	w0, #8
0xfffffff0086bcb74: bl	#60916 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bcb78: mov	x20, x23
0xfffffff0086bcb7c: ldr	x8, [x23, #8]
0xfffffff0086bcb80: ldr	x9, [x8, #96]
0xfffffff0086bcb84: ldr	w10, [x8, #8044]
0xfffffff0086bcb88: ldr	w11, [x8, #620]
0xfffffff0086bcb8c: cbz	w28, #84 ; -> 0xfffffff0086bcbe0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x3a8
0xfffffff0086bcb90: stp	x25, x24, [sp, #112]
0xfffffff0086bcb94: stp	x19, x26, [sp, #96]
0xfffffff0086bcb98: stp	x10, x11, [sp, #80]
0xfffffff0086bcb9c: mov	x10, x22
0xfffffff0086bcba0: mov	x11, x21
0xfffffff0086bcba4: stp	x11, x10, [sp, #64]
0xfffffff0086bcba8: stp	x8, x9, [sp, #48]
0xfffffff0086bcbac: mov	w8, #142
0xfffffff0086bcbb0: adrp	x9, #-20840448
0xfffffff0086bcbb4: add	x9, x9, #812                    ; =812
0xfffffff0086bcbb8: stp	x9, x8, [sp, #32]
0xfffffff0086bcbbc: adrp	x8, #-20647936
0xfffffff0086bcbc0: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcbc4: stp	x0, x8, [sp, #16]
0xfffffff0086bcbc8: mov	w8, #212
0xfffffff0086bcbcc: adrp	x0, #-20652032
0xfffffff0086bcbd0: add	x0, x0, #3413                   ; =3413
0xfffffff0086bcbd4: stp	x27, x8, [sp]
0xfffffff0086bcbd8: bl	#739968 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bcbdc: b	#100 ; -> 0xfffffff0086bcc40 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x408
0xfffffff0086bcbe0: stp	x25, x24, [sp, #112]
0xfffffff0086bcbe4: stp	x19, x26, [sp, #96]
0xfffffff0086bcbe8: stp	x10, x11, [sp, #80]
0xfffffff0086bcbec: mov	x10, x22
0xfffffff0086bcbf0: mov	x11, x21
0xfffffff0086bcbf4: stp	x11, x10, [sp, #64]
0xfffffff0086bcbf8: stp	x8, x9, [sp, #48]
0xfffffff0086bcbfc: mov	w8, #142
0xfffffff0086bcc00: adrp	x9, #-20840448
0xfffffff0086bcc04: add	x9, x9, #812                    ; =812
0xfffffff0086bcc08: stp	x9, x8, [sp, #32]
0xfffffff0086bcc0c: adrp	x8, #-20647936
0xfffffff0086bcc10: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcc14: stp	x0, x8, [sp, #16]
0xfffffff0086bcc18: mov	w8, #212
0xfffffff0086bcc1c: adrp	x3, #-20299776
0xfffffff0086bcc20: add	x3, x3, #3842                   ; =3842
0xfffffff0086bcc24: stp	x27, x8, [sp]
0xfffffff0086bcc28: adrp	x0, #-21151744
0xfffffff0086bcc2c: add	x0, x0, #1232                   ; =1232
0xfffffff0086bcc30: adrp	x1, #-8892416
0xfffffff0086bcc34: ldr	x1, [x1, #3800]
0xfffffff0086bcc38: mov	w2, #0
0xfffffff0086bcc3c: bl	#739644 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bcc40: ldp	x28, x27, [x29, #-104]
0xfffffff0086bcc44: mov	x23, x20
0xfffffff0086bcc48: ldr	w8, [x23, #16]
0xfffffff0086bcc4c: cmp	w8, #3                          ; =3
0xfffffff0086bcc50: b.eq	#984 ; -> 0xfffffff0086bd028 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
0xfffffff0086bcc54: cmp	w8, #2                          ; =2
0xfffffff0086bcc58: b.eq	#276 ; -> 0xfffffff0086bcd6c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x534
0xfffffff0086bcc5c: cmp	w8, #1                          ; =1
0xfffffff0086bcc60: b.ne	#516 ; -> 0xfffffff0086bce64 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x62c
0xfffffff0086bcc64: adrp	x0, #-8904704
0xfffffff0086bcc68: add	x0, x0, #904                    ; =904
0xfffffff0086bcc6c: bl	#738124 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bcc70: bl	#-250644 ; -> 0xfffffff00867f95c __Z14AVE_AVC_SetSPSPK21_S_AVE_Syntax_Cfg_AVCyP10_S_AVC_SPS+0x250
0xfffffff0086bcc74: str	x0, [x23, #40]
0xfffffff0086bcc78: adrp	x0, #-8904704
0xfffffff0086bcc7c: add	x0, x0, #968                    ; =968
0xfffffff0086bcc80: bl	#738104 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bcc84: bl	#518636 ; -> 0xfffffff00873b670 __Z18AVE_SVESched_PrintP15_S_AVE_SVESchedjiPKci+0x544
0xfffffff0086bcc88: str	x0, [x23, #48]
0xfffffff0086bcc8c: adrp	x0, #-8904704
0xfffffff0086bcc90: add	x0, x0, #1032                   ; =1032
0xfffffff0086bcc94: bl	#738084 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bcc98: mov	x24, x0
0xfffffff0086bcc9c: bl	#-1148412 ; -> 0xfffffff0085a46a0 __ZN9AVC_Slice25Write_dec_ref_pic_markingEP16AVE_SyntaxWriter+0xa5c
0xfffffff0086bcca0: str	x0, [x23, #56]
0xfffffff0086bcca4: ldr	x0, [x23, #40]
0xfffffff0086bcca8: cbz	x0, #560 ; -> 0xfffffff0086bced8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff0086bccac: cbz	x24, #556 ; -> 0xfffffff0086bced8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff0086bccb0: ldr	x8, [x23, #48]
0xfffffff0086bccb4: cbz	x8, #548 ; -> 0xfffffff0086bced8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x6a0
0xfffffff0086bccb8: ldp	x1, x8, [x23]
0xfffffff0086bccbc: mov	w9, #11828
0xfffffff0086bccc0: mov	w10, #12988
0xfffffff0086bccc4: ldr	x4, [x8, #6984]
0xfffffff0086bccc8: add	x2, x8, x9
0xfffffff0086bcccc: add	x3, x8, x10
0xfffffff0086bccd0: bl	#-250292 ; -> 0xfffffff00867fb1c __ZN11AVE_AVC_SPS4InitEyPK21_S_AVE_Syntax_Cfg_AVCP10_S_AVC_SPSy
0xfffffff0086bccd4: cbz	w0, #1928 ; -> 0xfffffff0086bd45c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xc24
0xfffffff0086bccd8: mov	x24, x0
0xfffffff0086bccdc: mov	w0, #212
0xfffffff0086bcce0: mov	w1, #4
0xfffffff0086bcce4: bl	#60420 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bcce8: cbz	w0, #3404 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bccec: mov	w0, #212
0xfffffff0086bccf0: bl	#60480 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bccf4: mov	x26, x0
0xfffffff0086bccf8: bl	#545968 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bccfc: mov	x25, x0
0xfffffff0086bcd00: mov	w0, #4
0xfffffff0086bcd04: bl	#60516 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bcd08: ldr	x9, [x23, #40]
0xfffffff0086bcd0c: ldp	x8, x12, [x23]
0xfffffff0086bcd10: mov	w10, #11828
0xfffffff0086bcd14: add	x10, x12, x10
0xfffffff0086bcd18: mov	w11, #12988
0xfffffff0086bcd1c: add	x11, x12, x11
0xfffffff0086bcd20: ldr	x12, [x12, #6984]
0xfffffff0086bcd24: cbz	w26, #2432 ; -> 0xfffffff0086bd6a4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe6c
0xfffffff0086bcd28: stp	x12, x24, [sp, #96]
0xfffffff0086bcd2c: stp	x10, x11, [sp, #80]
0xfffffff0086bcd30: adrp	x10, #-20836352
0xfffffff0086bcd34: add	x10, x10, #1442                 ; =1442
0xfffffff0086bcd38: stp	x8, x9, [sp, #64]
0xfffffff0086bcd3c: stp	x10, x23, [sp, #48]
0xfffffff0086bcd40: mov	w8, #166
0xfffffff0086bcd44: adrp	x9, #-20840448
0xfffffff0086bcd48: add	x9, x9, #812                    ; =812
0xfffffff0086bcd4c: stp	x9, x8, [sp, #32]
0xfffffff0086bcd50: adrp	x8, #-20647936
0xfffffff0086bcd54: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcd58: stp	x0, x8, [sp, #16]
0xfffffff0086bcd5c: mov	w8, #212
0xfffffff0086bcd60: adrp	x0, #-20652032
0xfffffff0086bcd64: add	x0, x0, #3658                   ; =3658
0xfffffff0086bcd68: b	#2900 ; -> 0xfffffff0086bd8bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1084
0xfffffff0086bcd6c: adrp	x0, #-8904704
0xfffffff0086bcd70: add	x0, x0, #1096                   ; =1096
0xfffffff0086bcd74: bl	#737860 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bcd78: mov	x24, x0
0xfffffff0086bcd7c: ldr	x8, [x23, #8]
0xfffffff0086bcd80: mov	w9, #14176
0xfffffff0086bcd84: mov	w10, #32228
0xfffffff0086bcd88: add	x1, x8, x9
0xfffffff0086bcd8c: add	x2, x8, x10
0xfffffff0086bcd90: bl	#121304 ; -> 0xfffffff0086da768 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3c0
0xfffffff0086bcd94: str	x0, [x23, #40]
0xfffffff0086bcd98: cbz	x0, #444 ; -> 0xfffffff0086bcf54 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x71c
0xfffffff0086bcd9c: stur	x22, [x29, #-96]
0xfffffff0086bcda0: mov	x22, x21
0xfffffff0086bcda4: ldr	x19, [x23, #8]
0xfffffff0086bcda8: mov	w21, #8232
0xfffffff0086bcdac: ldr	w26, [x19, #7084]
0xfffffff0086bcdb0: ldr	x0, [x19, #1512]
0xfffffff0086bcdb4: bl	#-1134156 ; -> 0xfffffff0085a7f68 __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0086bcdb8: mov	x3, x0
0xfffffff0086bcdbc: ldr	x8, [x23, #8]
0xfffffff0086bcdc0: mov	w9, #8744
0xfffffff0086bcdc4: add	x8, x8, x9
0xfffffff0086bcdc8: ldrb	w8, [x8]
0xfffffff0086bcdcc: add	x1, x19, x21
0xfffffff0086bcdd0: and	w4, w8, #0x1
0xfffffff0086bcdd4: mov	x0, x24
0xfffffff0086bcdd8: mov	x2, x26
0xfffffff0086bcddc: bl	#121288 ; -> 0xfffffff0086da7a4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x3fc
0xfffffff0086bcde0: cbz	w0, #852 ; -> 0xfffffff0086bd134 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x8fc
0xfffffff0086bcde4: mov	x24, x0
0xfffffff0086bcde8: mov	w0, #212
0xfffffff0086bcdec: mov	w1, #4
0xfffffff0086bcdf0: bl	#60152 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bcdf4: cbz	w0, #3128 ; -> 0xfffffff0086bda2c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11f4
0xfffffff0086bcdf8: mov	w0, #212
0xfffffff0086bcdfc: bl	#60212 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bce00: mov	x26, x0
0xfffffff0086bce04: bl	#545700 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bce08: mov	x25, x0
0xfffffff0086bce0c: mov	w0, #4
0xfffffff0086bce10: bl	#60248 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bce14: ldr	x8, [x23]
0xfffffff0086bce18: mov	x21, x22
0xfffffff0086bce1c: cbz	w26, #1780 ; -> 0xfffffff0086bd510 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xcd8
0xfffffff0086bce20: adrp	x9, #-20836352
0xfffffff0086bce24: add	x10, x9, #1442                  ; =1442
0xfffffff0086bce28: stp	x23, x8, [sp, #56]
0xfffffff0086bce2c: mov	w8, #199
0xfffffff0086bce30: adrp	x9, #-20840448
0xfffffff0086bce34: add	x9, x9, #812                    ; =812
0xfffffff0086bce38: stp	x8, x10, [sp, #40]
0xfffffff0086bce3c: adrp	x8, #-20647936
0xfffffff0086bce40: add	x8, x8, #3832                   ; =3832
0xfffffff0086bce44: stp	x8, x9, [sp, #24]
0xfffffff0086bce48: str	x0, [sp, #16]
0xfffffff0086bce4c: mov	w8, #212
0xfffffff0086bce50: adrp	x0, #-20652032
0xfffffff0086bce54: add	x0, x0, #3914                   ; =3914
0xfffffff0086bce58: stp	x25, x8, [sp]
0xfffffff0086bce5c: bl	#739324 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bce60: b	#3024 ; -> 0xfffffff0086bda30 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11f8
0xfffffff0086bce64: mov	w0, #212
0xfffffff0086bce68: mov	w1, #5
0xfffffff0086bce6c: bl	#60028 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bce70: cbz	w0, #428 ; -> 0xfffffff0086bd01c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff0086bce74: mov	w0, #212
0xfffffff0086bce78: bl	#60088 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bce7c: mov	x25, x0
0xfffffff0086bce80: bl	#545576 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bce84: mov	x24, x0
0xfffffff0086bce88: mov	w0, #5
0xfffffff0086bce8c: bl	#60124 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bce90: ldr	x8, [x23]
0xfffffff0086bce94: mov	x9, x21
0xfffffff0086bce98: cbz	w25, #312 ; -> 0xfffffff0086bcfd0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x798
0xfffffff0086bce9c: stp	x8, x9, [sp, #56]
0xfffffff0086bcea0: mov	w8, #258
0xfffffff0086bcea4: adrp	x9, #-20840448
0xfffffff0086bcea8: add	x9, x9, #812                    ; =812
0xfffffff0086bceac: stp	x8, x23, [sp, #40]
0xfffffff0086bceb0: adrp	x8, #-20647936
0xfffffff0086bceb4: add	x8, x8, #3832                   ; =3832
0xfffffff0086bceb8: stp	x8, x9, [sp, #24]
0xfffffff0086bcebc: str	x0, [sp, #16]
0xfffffff0086bcec0: mov	w8, #212
0xfffffff0086bcec4: adrp	x0, #-20647936
0xfffffff0086bcec8: add	x0, x0, #438                    ; =438
0xfffffff0086bcecc: stp	x24, x8, [sp]
0xfffffff0086bced0: bl	#739208 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bced4: b	#328 ; -> 0xfffffff0086bd01c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff0086bced8: mov	w0, #212
0xfffffff0086bcedc: mov	w1, #4
0xfffffff0086bcee0: bl	#59912 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bcee4: cbz	w0, #1752 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bcee8: mov	w0, #212
0xfffffff0086bceec: bl	#59972 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bcef0: mov	x25, x0
0xfffffff0086bcef4: bl	#545460 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bcef8: mov	x24, x0
0xfffffff0086bcefc: mov	w0, #4
0xfffffff0086bcf00: bl	#60008 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bcf04: ldr	x8, [x23]
0xfffffff0086bcf08: ldp	x9, x10, [x23, #40]
0xfffffff0086bcf0c: ldr	x11, [x23, #56]
0xfffffff0086bcf10: cbz	w25, #1132 ; -> 0xfffffff0086bd37c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xb44
0xfffffff0086bcf14: stp	x10, x11, [sp, #80]
0xfffffff0086bcf18: adrp	x10, #-20652032
0xfffffff0086bcf1c: add	x10, x10, #3560                 ; =3560
0xfffffff0086bcf20: stp	x8, x9, [sp, #64]
0xfffffff0086bcf24: stp	x10, x23, [sp, #48]
0xfffffff0086bcf28: mov	w8, #159
0xfffffff0086bcf2c: adrp	x9, #-20840448
0xfffffff0086bcf30: add	x9, x9, #812                    ; =812
0xfffffff0086bcf34: stp	x9, x8, [sp, #32]
0xfffffff0086bcf38: adrp	x8, #-20647936
0xfffffff0086bcf3c: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcf40: stp	x0, x8, [sp, #16]
0xfffffff0086bcf44: mov	w8, #212
0xfffffff0086bcf48: adrp	x0, #-20652032
0xfffffff0086bcf4c: add	x0, x0, #3476                   ; =3476
0xfffffff0086bcf50: b	#116 ; -> 0xfffffff0086bcfc4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
0xfffffff0086bcf54: mov	w0, #212
0xfffffff0086bcf58: mov	w1, #4
0xfffffff0086bcf5c: bl	#59788 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bcf60: cbz	w0, #1628 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bcf64: mov	w0, #212
0xfffffff0086bcf68: bl	#59848 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bcf6c: mov	x25, x0
0xfffffff0086bcf70: bl	#545336 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bcf74: mov	x24, x0
0xfffffff0086bcf78: mov	w0, #4
0xfffffff0086bcf7c: bl	#59884 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bcf80: ldr	x8, [x23]
0xfffffff0086bcf84: ldr	x9, [x23, #40]
0xfffffff0086bcf88: cbz	w25, #1504 ; -> 0xfffffff0086bd568 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd30
0xfffffff0086bcf8c: adrp	x10, #-20652032
0xfffffff0086bcf90: add	x10, x10, #3882                 ; =3882
0xfffffff0086bcf94: stp	x8, x9, [sp, #64]
0xfffffff0086bcf98: stp	x10, x23, [sp, #48]
0xfffffff0086bcf9c: mov	w8, #192
0xfffffff0086bcfa0: adrp	x9, #-20840448
0xfffffff0086bcfa4: add	x9, x9, #812                    ; =812
0xfffffff0086bcfa8: stp	x9, x8, [sp, #32]
0xfffffff0086bcfac: adrp	x8, #-20647936
0xfffffff0086bcfb0: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcfb4: stp	x0, x8, [sp, #16]
0xfffffff0086bcfb8: mov	w8, #212
0xfffffff0086bcfbc: adrp	x0, #-20652032
0xfffffff0086bcfc0: add	x0, x0, #3813                   ; =3813
0xfffffff0086bcfc4: stp	x24, x8, [sp]
0xfffffff0086bcfc8: bl	#738960 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bcfcc: b	#1520 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bcfd0: stp	x8, x9, [sp, #56]
0xfffffff0086bcfd4: mov	w8, #258
0xfffffff0086bcfd8: adrp	x9, #-20840448
0xfffffff0086bcfdc: add	x9, x9, #812                    ; =812
0xfffffff0086bcfe0: stp	x8, x23, [sp, #40]
0xfffffff0086bcfe4: adrp	x8, #-20647936
0xfffffff0086bcfe8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bcfec: stp	x8, x9, [sp, #24]
0xfffffff0086bcff0: mov	w8, #212
0xfffffff0086bcff4: stp	x8, x0, [sp, #8]
0xfffffff0086bcff8: str	x24, [sp]
0xfffffff0086bcffc: adrp	x0, #-21151744
0xfffffff0086bd000: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd004: adrp	x1, #-8896512
0xfffffff0086bd008: ldr	x1, [x1, #3800]
0xfffffff0086bd00c: adrp	x3, #-20299776
0xfffffff0086bd010: add	x3, x3, #587                    ; =587
0xfffffff0086bd014: mov	w2, #0
0xfffffff0086bd018: bl	#738656 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd01c: ldr	w8, [x23, #16]
0xfffffff0086bd020: cmp	w8, #3                          ; =3
0xfffffff0086bd024: b.ne	#12 ; -> 0xfffffff0086bd030 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f8
0xfffffff0086bd028: mov	w24, #0
0xfffffff0086bd02c: b	#2916 ; -> 0xfffffff0086bdb90 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1358
0xfffffff0086bd030: ldr	x8, [x23, #8]
0xfffffff0086bd034: ldr	w9, [x8, #8044]
0xfffffff0086bd038: cmp	w9, #20                         ; =20
0xfffffff0086bd03c: b.eq	#16 ; -> 0xfffffff0086bd04c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x814
0xfffffff0086bd040: ldr	w9, [x8, #620]
0xfffffff0086bd044: cmp	w9, #2                          ; =2
0xfffffff0086bd048: b.ne	#-32 ; -> 0xfffffff0086bd028 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7f0
0xfffffff0086bd04c: mov	w9, #9440
0xfffffff0086bd050: str	wzr, [x8, #9776]
0xfffffff0086bd054: add	x25, x8, x9
0xfffffff0086bd058: movi	v0.2d, #0000000000000000
0xfffffff0086bd05c: str	q0, [x8, #9760]
0xfffffff0086bd060: str	q0, [x8, #9744]
0xfffffff0086bd064: str	q0, [x8, #9728]
0xfffffff0086bd068: str	q0, [x8, #9712]
0xfffffff0086bd06c: str	q0, [x8, #9696]
0xfffffff0086bd070: str	q0, [x8, #9680]
0xfffffff0086bd074: str	q0, [x8, #9664]
0xfffffff0086bd078: str	q0, [x8, #9648]
0xfffffff0086bd07c: str	q0, [x8, #9632]
0xfffffff0086bd080: str	q0, [x8, #9616]
0xfffffff0086bd084: str	q0, [x8, #9600]
0xfffffff0086bd088: str	q0, [x8, #9584]
0xfffffff0086bd08c: str	q0, [x8, #9568]
0xfffffff0086bd090: str	q0, [x8, #9552]
0xfffffff0086bd094: str	q0, [x8, #9536]
0xfffffff0086bd098: str	q0, [x8, #9520]
0xfffffff0086bd09c: str	q0, [x8, #9504]
0xfffffff0086bd0a0: str	q0, [x8, #9488]
0xfffffff0086bd0a4: str	q0, [x8, #9472]
0xfffffff0086bd0a8: str	q0, [x8, #9456]
0xfffffff0086bd0ac: str	q0, [x8, #9440]
0xfffffff0086bd0b0: mov	x0, x23
0xfffffff0086bd0b4: mov	x1, x25
0xfffffff0086bd0b8: bl	#3728 ; -> 0xfffffff0086bdf48 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext
0xfffffff0086bd0bc: cbz	w0, #796 ; -> 0xfffffff0086bd3d8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xba0
0xfffffff0086bd0c0: mov	x24, x0
0xfffffff0086bd0c4: mov	w0, #212
0xfffffff0086bd0c8: mov	w1, #4
0xfffffff0086bd0cc: bl	#59420 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd0d0: cbz	w0, #2404 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd0d4: mov	w0, #212
0xfffffff0086bd0d8: bl	#59480 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd0dc: mov	x19, x0
0xfffffff0086bd0e0: bl	#544968 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd0e4: mov	x26, x0
0xfffffff0086bd0e8: mov	w0, #4
0xfffffff0086bd0ec: bl	#59516 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd0f0: ldr	x8, [x23]
0xfffffff0086bd0f4: cbz	w19, #1232 ; -> 0xfffffff0086bd5c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd8c
0xfffffff0086bd0f8: adrp	x9, #-20840448
0xfffffff0086bd0fc: add	x9, x9, #1442                   ; =1442
0xfffffff0086bd100: stp	x8, x25, [sp, #64]
0xfffffff0086bd104: stp	x9, x23, [sp, #48]
0xfffffff0086bd108: mov	w8, #273
0xfffffff0086bd10c: adrp	x9, #-20844544
0xfffffff0086bd110: add	x9, x9, #812                    ; =812
0xfffffff0086bd114: stp	x9, x8, [sp, #32]
0xfffffff0086bd118: adrp	x8, #-20652032
0xfffffff0086bd11c: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd120: stp	x0, x8, [sp, #16]
0xfffffff0086bd124: mov	w8, #212
0xfffffff0086bd128: adrp	x0, #-20652032
0xfffffff0086bd12c: add	x0, x0, #494                    ; =494
0xfffffff0086bd130: b	#1388 ; -> 0xfffffff0086bd69c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe64
0xfffffff0086bd134: stur	x28, [x29, #-104]
0xfffffff0086bd138: ldr	x8, [x23, #8]
0xfffffff0086bd13c: ldr	w8, [x8, #7088]
0xfffffff0086bd140: cmp	w8, #1                          ; =1
0xfffffff0086bd144: b.lt	#252 ; -> 0xfffffff0086bd240 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xa08
0xfffffff0086bd148: mov	x19, #0
0xfffffff0086bd14c: add	x28, x23, #48                   ; =48
0xfffffff0086bd150: add	x25, x23, #64                   ; =64
0xfffffff0086bd154: mov	w26, #8576
0xfffffff0086bd158: adrp	x20, #-8908800
0xfffffff0086bd15c: add	x20, x20, #1224                 ; =1224
0xfffffff0086bd160: adrp	x0, #-8908800
0xfffffff0086bd164: add	x0, x0, #1160                   ; =1160
0xfffffff0086bd168: bl	#736848 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bd16c: mov	x24, x0
0xfffffff0086bd170: ldr	x8, [x23, #8]
0xfffffff0086bd174: mov	w9, #25136
0xfffffff0086bd178: add	x8, x8, x9
0xfffffff0086bd17c: mov	w9, #7284
0xfffffff0086bd180: mul	x9, x19, x9
0xfffffff0086bd184: add	x1, x8, x9
0xfffffff0086bd188: eor	x16, x8, x1
0xfffffff0086bd18c: tst	x16, #0xffc0000000000000
0xfffffff0086bd190: b.eq	#8 ; -> 0xfffffff0086bd198 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x960
0xfffffff0086bd194: movk	x1, #51362, lsl #48
0xfffffff0086bd198: bl	#699492 ; -> 0xfffffff008767dfc __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x2e8
0xfffffff0086bd19c: str	x0, [x28, x19, lsl #3]
0xfffffff0086bd1a0: cbz	x0, #1564 ; -> 0xfffffff0086bd7bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf84
0xfffffff0086bd1a4: ldr	x21, [x23, #8]
0xfffffff0086bd1a8: ldr	x0, [x21, #1512]
0xfffffff0086bd1ac: bl	#-1135172 ; -> 0xfffffff0085a7f68 __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0086bd1b0: mov	x5, x0
0xfffffff0086bd1b4: ldr	x8, [x23, #8]
0xfffffff0086bd1b8: mov	w9, #8744
0xfffffff0086bd1bc: add	x8, x8, x9
0xfffffff0086bd1c0: ldrb	w8, [x8]
0xfffffff0086bd1c4: mov	w9, #6984
0xfffffff0086bd1c8: add	x1, x21, x9
0xfffffff0086bd1cc: mov	w9, #8000
0xfffffff0086bd1d0: add	x2, x21, x9
0xfffffff0086bd1d4: mov	w9, #8456
0xfffffff0086bd1d8: add	x3, x21, x9
0xfffffff0086bd1dc: mov	w9, #8732
0xfffffff0086bd1e0: add	x4, x21, x9
0xfffffff0086bd1e4: and	w6, w8, #0x1
0xfffffff0086bd1e8: mov	x0, x24
0xfffffff0086bd1ec: bl	#699444 ; -> 0xfffffff008767e20 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x30c
0xfffffff0086bd1f0: cbnz	w0, #1620 ; -> 0xfffffff0086bd844 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x100c
0xfffffff0086bd1f4: mov	x0, x20
0xfffffff0086bd1f8: bl	#736704 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bd1fc: ldr	x8, [x23, #8]
0xfffffff0086bd200: mov	w9, #39704
0xfffffff0086bd204: add	x8, x8, x9
0xfffffff0086bd208: mul	x9, x19, x26
0xfffffff0086bd20c: add	x1, x8, x9
0xfffffff0086bd210: eor	x16, x8, x1
0xfffffff0086bd214: tst	x16, #0xffc0000000000000
0xfffffff0086bd218: b.eq	#8 ; -> 0xfffffff0086bd220 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x9e8
0xfffffff0086bd21c: movk	x1, #51362, lsl #48
0xfffffff0086bd220: bl	#705444 ; -> 0xfffffff0087695c4 __ZNK8HEVC_SPS20Write_vui_parametersEP16AVE_SyntaxWriter+0x42c
0xfffffff0086bd224: str	x0, [x25, x19, lsl #3]
0xfffffff0086bd228: cbz	x0, #1696 ; -> 0xfffffff0086bd8c8 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1090
0xfffffff0086bd22c: add	x19, x19, #1                    ; =1
0xfffffff0086bd230: ldr	x8, [x23, #8]
0xfffffff0086bd234: ldrsw	x8, [x8, #7088]
0xfffffff0086bd238: cmp	x19, x8
0xfffffff0086bd23c: b.lt	#-220 ; -> 0xfffffff0086bd160 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x928
0xfffffff0086bd240: adrp	x0, #-8908800
0xfffffff0086bd244: add	x0, x0, #1288                   ; =1288
0xfffffff0086bd248: bl	#736624 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bd24c: ldr	x8, [x23, #8]
0xfffffff0086bd250: mov	w9, #56856
0xfffffff0086bd254: add	x1, x8, x9
0xfffffff0086bd258: bl	#710612 ; -> 0xfffffff00876aa2c __ZN8HEVC_PPS11GenerateAllEPKsiiii14_E_AVE_EncModePK16_S_AVE_PSContextPS3_+0x794
0xfffffff0086bd25c: str	x0, [x23, #80]
0xfffffff0086bd260: mov	x21, x22
0xfffffff0086bd264: cbz	x0, #1188 ; -> 0xfffffff0086bd708 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xed0
0xfffffff0086bd268: adrp	x0, #-8908800
0xfffffff0086bd26c: add	x0, x0, #1352                   ; =1352
0xfffffff0086bd270: bl	#736584 ; -> 0xfffffff008770fb8 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086bd274: mov	x24, x0
0xfffffff0086bd278: ldr	x8, [x23, #8]
0xfffffff0086bd27c: mov	w9, #59872
0xfffffff0086bd280: add	x1, x8, x9
0xfffffff0086bd284: bl	#715820 ; -> 0xfffffff00876beb0 __ZN10HEVC_Slice8GenerateEPK8HEVC_SPSPK8HEVC_PPSP23HEVCSlicePerFrameFields+0xca4
0xfffffff0086bd288: str	x0, [x23, #88]
0xfffffff0086bd28c: cbz	x0, #1724 ; -> 0xfffffff0086bd948 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1110
0xfffffff0086bd290: ldr	x19, [x23, #8]
0xfffffff0086bd294: mov	w21, #6984
0xfffffff0086bd298: mov	w28, #8000
0xfffffff0086bd29c: mov	w25, #8456
0xfffffff0086bd2a0: mov	w20, #8732
0xfffffff0086bd2a4: ldr	x8, [x23, #48]
0xfffffff0086bd2a8: ldr	w26, [x8, #500]
0xfffffff0086bd2ac: ldr	x0, [x19, #1512]
0xfffffff0086bd2b0: bl	#-1135432 ; -> 0xfffffff0085a7f68 __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0086bd2b4: mov	x7, x0
0xfffffff0086bd2b8: ldr	x8, [x23, #8]
0xfffffff0086bd2bc: mov	w9, #8744
0xfffffff0086bd2c0: add	x8, x8, x9
0xfffffff0086bd2c4: ldrb	w8, [x8]
0xfffffff0086bd2c8: and	w8, w8, #0x1
0xfffffff0086bd2cc: strb	w8, [sp]
0xfffffff0086bd2d0: add	x1, x19, x21
0xfffffff0086bd2d4: mov	x21, x22
0xfffffff0086bd2d8: add	x2, x19, x28
0xfffffff0086bd2dc: add	x3, x19, x25
0xfffffff0086bd2e0: add	x4, x19, x20
0xfffffff0086bd2e4: mov	x0, x24
0xfffffff0086bd2e8: ldur	w5, [x29, #-112]
0xfffffff0086bd2ec: mov	x6, x26
0xfffffff0086bd2f0: bl	#715720 ; -> 0xfffffff00876beb8 __ZN8HEVC_RPS4InitEP18_S_AVE_Session_CfgP14_S_AVE_Alg_CfgP16AVE_VIDEO_PARAMSP23AVE_VIDEO_PARAMS_DRIVERijjb
0xfffffff0086bd2f4: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd2f8: cbz	w0, #-732 ; -> 0xfffffff0086bd01c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff0086bd2fc: mov	x24, x0
0xfffffff0086bd300: mov	w0, #212
0xfffffff0086bd304: mov	w1, #4
0xfffffff0086bd308: bl	#58848 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd30c: cbz	w0, #1832 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd310: mov	w0, #212
0xfffffff0086bd314: bl	#58908 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd318: mov	x26, x0
0xfffffff0086bd31c: bl	#544396 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd320: mov	x25, x0
0xfffffff0086bd324: mov	w0, #4
0xfffffff0086bd328: bl	#58944 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd32c: ldr	x8, [x23]
0xfffffff0086bd330: cbz	w26, #2920 ; -> 0xfffffff0086bde98 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1660
0xfffffff0086bd334: adrp	x9, #-20840448
0xfffffff0086bd338: add	x10, x9, #1442                  ; =1442
0xfffffff0086bd33c: stp	x23, x8, [sp, #56]
0xfffffff0086bd340: mov	w8, #250
0xfffffff0086bd344: adrp	x9, #-20844544
0xfffffff0086bd348: add	x9, x9, #812                    ; =812
0xfffffff0086bd34c: stp	x8, x10, [sp, #40]
0xfffffff0086bd350: adrp	x8, #-20652032
0xfffffff0086bd354: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd358: stp	x8, x9, [sp, #24]
0xfffffff0086bd35c: str	x0, [sp, #16]
0xfffffff0086bd360: mov	w8, #212
0xfffffff0086bd364: adrp	x0, #-20652032
0xfffffff0086bd368: add	x0, x0, #368                    ; =368
0xfffffff0086bd36c: b	#1360 ; -> 0xfffffff0086bd8bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1084
0xfffffff0086bd370: mov	w26, #0
0xfffffff0086bd374: mov	x24, x25
0xfffffff0086bd378: b	#-2196 ; -> 0xfffffff0086bcae4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x2ac
0xfffffff0086bd37c: stp	x10, x11, [sp, #80]
0xfffffff0086bd380: stp	x8, x9, [sp, #64]
0xfffffff0086bd384: adrp	x8, #-20656128
0xfffffff0086bd388: add	x8, x8, #3560                   ; =3560
0xfffffff0086bd38c: stp	x8, x23, [sp, #48]
0xfffffff0086bd390: mov	w8, #159
0xfffffff0086bd394: adrp	x9, #-20844544
0xfffffff0086bd398: add	x9, x9, #812                    ; =812
0xfffffff0086bd39c: stp	x9, x8, [sp, #32]
0xfffffff0086bd3a0: adrp	x8, #-20652032
0xfffffff0086bd3a4: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd3a8: stp	x0, x8, [sp, #16]
0xfffffff0086bd3ac: mov	w8, #212
0xfffffff0086bd3b0: adrp	x3, #-20303872
0xfffffff0086bd3b4: add	x3, x3, #3904                   ; =3904
0xfffffff0086bd3b8: stp	x24, x8, [sp]
0xfffffff0086bd3bc: adrp	x0, #-21155840
0xfffffff0086bd3c0: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd3c4: adrp	x1, #-8896512
0xfffffff0086bd3c8: ldr	x1, [x1, #3800]
0xfffffff0086bd3cc: mov	w2, #0
0xfffffff0086bd3d0: bl	#737704 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd3d4: b	#488 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bd3d8: mov	x0, x23
0xfffffff0086bd3dc: mov	x1, x25
0xfffffff0086bd3e0: bl	#3844 ; -> 0xfffffff0086be2e4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext
0xfffffff0086bd3e4: cbz	w0, #568 ; -> 0xfffffff0086bd61c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xde4
0xfffffff0086bd3e8: mov	x24, x0
0xfffffff0086bd3ec: mov	w0, #212
0xfffffff0086bd3f0: mov	w1, #4
0xfffffff0086bd3f4: bl	#58612 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd3f8: cbz	w0, #1596 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd3fc: mov	w0, #212
0xfffffff0086bd400: bl	#58672 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd404: mov	x19, x0
0xfffffff0086bd408: bl	#544160 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd40c: mov	x26, x0
0xfffffff0086bd410: mov	w0, #4
0xfffffff0086bd414: bl	#58708 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd418: ldr	x8, [x23]
0xfffffff0086bd41c: cbz	w19, #1456 ; -> 0xfffffff0086bd9cc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1194
0xfffffff0086bd420: adrp	x9, #-20840448
0xfffffff0086bd424: add	x9, x9, #1442                   ; =1442
0xfffffff0086bd428: stp	x8, x25, [sp, #64]
0xfffffff0086bd42c: stp	x9, x23, [sp, #48]
0xfffffff0086bd430: mov	w8, #277
0xfffffff0086bd434: adrp	x9, #-20844544
0xfffffff0086bd438: add	x9, x9, #812                    ; =812
0xfffffff0086bd43c: stp	x9, x8, [sp, #32]
0xfffffff0086bd440: adrp	x8, #-20652032
0xfffffff0086bd444: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd448: stp	x0, x8, [sp, #16]
0xfffffff0086bd44c: mov	w8, #212
0xfffffff0086bd450: adrp	x0, #-20652032
0xfffffff0086bd454: add	x0, x0, #560                    ; =560
0xfffffff0086bd458: b	#580 ; -> 0xfffffff0086bd69c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xe64
0xfffffff0086bd45c: ldr	x0, [x23, #48]
0xfffffff0086bd460: mov	w8, #11828
0xfffffff0086bd464: mov	w9, #13084
0xfffffff0086bd468: ldp	x1, x10, [x23]
0xfffffff0086bd46c: add	x2, x10, x8
0xfffffff0086bd470: add	x3, x10, x9
0xfffffff0086bd474: bl	#517052 ; -> 0xfffffff00873b830 __ZN11AVE_AVC_PPS4InitEyPK21_S_AVE_Syntax_Cfg_AVCP10_S_AVC_PPS
0xfffffff0086bd478: cbz	w0, #776 ; -> 0xfffffff0086bd780 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xf48
0xfffffff0086bd47c: mov	x24, x0
0xfffffff0086bd480: mov	w0, #212
0xfffffff0086bd484: mov	w1, #4
0xfffffff0086bd488: bl	#58464 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd48c: cbz	w0, #1448 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd490: mov	w0, #212
0xfffffff0086bd494: bl	#58524 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd498: mov	x26, x0
0xfffffff0086bd49c: bl	#544012 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd4a0: mov	x25, x0
0xfffffff0086bd4a4: mov	w0, #4
0xfffffff0086bd4a8: bl	#58560 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd4ac: ldr	x9, [x23, #48]
0xfffffff0086bd4b0: ldp	x8, x11, [x23]
0xfffffff0086bd4b4: mov	w10, #11828
0xfffffff0086bd4b8: add	x10, x11, x10
0xfffffff0086bd4bc: mov	w12, #13084
0xfffffff0086bd4c0: add	x11, x11, x12
0xfffffff0086bd4c4: mov	x12, x24
0xfffffff0086bd4c8: cbz	w26, #1964 ; -> 0xfffffff0086bdc74 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x143c
0xfffffff0086bd4cc: stp	x11, x12, [sp, #88]
0xfffffff0086bd4d0: stp	x9, x10, [sp, #72]
0xfffffff0086bd4d4: adrp	x10, #-20840448
0xfffffff0086bd4d8: add	x10, x10, #1442                 ; =1442
0xfffffff0086bd4dc: stp	x23, x8, [sp, #56]
0xfffffff0086bd4e0: mov	w8, #172
0xfffffff0086bd4e4: adrp	x9, #-20844544
0xfffffff0086bd4e8: add	x9, x9, #812                    ; =812
0xfffffff0086bd4ec: stp	x8, x10, [sp, #40]
0xfffffff0086bd4f0: adrp	x8, #-20652032
0xfffffff0086bd4f4: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd4f8: stp	x8, x9, [sp, #24]
0xfffffff0086bd4fc: str	x0, [sp, #16]
0xfffffff0086bd500: mov	w8, #212
0xfffffff0086bd504: adrp	x0, #-20656128
0xfffffff0086bd508: add	x0, x0, #3738                   ; =3738
0xfffffff0086bd50c: b	#944 ; -> 0xfffffff0086bd8bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1084
0xfffffff0086bd510: stp	x23, x8, [sp, #56]
0xfffffff0086bd514: adrp	x8, #-20840448
0xfffffff0086bd518: add	x10, x8, #1442                  ; =1442
0xfffffff0086bd51c: mov	w8, #199
0xfffffff0086bd520: adrp	x9, #-20844544
0xfffffff0086bd524: add	x9, x9, #812                    ; =812
0xfffffff0086bd528: stp	x8, x10, [sp, #40]
0xfffffff0086bd52c: adrp	x8, #-20652032
0xfffffff0086bd530: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd534: stp	x8, x9, [sp, #24]
0xfffffff0086bd538: mov	w8, #212
0xfffffff0086bd53c: stp	x8, x0, [sp, #8]
0xfffffff0086bd540: str	x25, [sp]
0xfffffff0086bd544: adrp	x0, #-21155840
0xfffffff0086bd548: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd54c: adrp	x1, #-8896512
0xfffffff0086bd550: ldr	x1, [x1, #3800]
0xfffffff0086bd554: adrp	x3, #-20299776
0xfffffff0086bd558: add	x3, x3, #112                    ; =112
0xfffffff0086bd55c: mov	w2, #0
0xfffffff0086bd560: bl	#737304 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd564: b	#1228 ; -> 0xfffffff0086bda30 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11f8
0xfffffff0086bd568: stp	x8, x9, [sp, #64]
0xfffffff0086bd56c: adrp	x8, #-20656128
0xfffffff0086bd570: add	x8, x8, #3882                   ; =3882
0xfffffff0086bd574: stp	x8, x23, [sp, #48]
0xfffffff0086bd578: mov	w8, #192
0xfffffff0086bd57c: adrp	x9, #-20844544
0xfffffff0086bd580: add	x9, x9, #812                    ; =812
0xfffffff0086bd584: stp	x9, x8, [sp, #32]
0xfffffff0086bd588: adrp	x8, #-20652032
0xfffffff0086bd58c: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd590: stp	x0, x8, [sp, #16]
0xfffffff0086bd594: mov	w8, #212
0xfffffff0086bd598: stp	x24, x8, [sp]
0xfffffff0086bd59c: adrp	x0, #-21155840
0xfffffff0086bd5a0: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd5a4: adrp	x1, #-8896512
0xfffffff0086bd5a8: ldr	x1, [x1, #3800]
0xfffffff0086bd5ac: adrp	x3, #-20299776
0xfffffff0086bd5b0: add	x3, x3, #44                     ; =44
0xfffffff0086bd5b4: mov	w2, #0
0xfffffff0086bd5b8: bl	#737216 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd5bc: mov	w24, #-1003
0xfffffff0086bd5c0: b	#1140 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd5c4: stp	x8, x25, [sp, #64]
0xfffffff0086bd5c8: adrp	x8, #-20840448
0xfffffff0086bd5cc: add	x8, x8, #1442                   ; =1442
0xfffffff0086bd5d0: stp	x8, x23, [sp, #48]
0xfffffff0086bd5d4: mov	w8, #273
0xfffffff0086bd5d8: adrp	x9, #-20844544
0xfffffff0086bd5dc: add	x9, x9, #812                    ; =812
0xfffffff0086bd5e0: stp	x9, x8, [sp, #32]
0xfffffff0086bd5e4: adrp	x8, #-20652032
0xfffffff0086bd5e8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd5ec: stp	x0, x8, [sp, #16]
0xfffffff0086bd5f0: mov	w8, #212
0xfffffff0086bd5f4: stp	x26, x8, [sp]
0xfffffff0086bd5f8: adrp	x0, #-21155840
0xfffffff0086bd5fc: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd600: adrp	x1, #-8896512
0xfffffff0086bd604: ldr	x1, [x1, #3800]
0xfffffff0086bd608: adrp	x3, #-20299776
0xfffffff0086bd60c: add	x3, x3, #642                    ; =642
0xfffffff0086bd610: mov	w2, #0
0xfffffff0086bd614: bl	#737124 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd618: b	#1052 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd61c: mov	x0, x23
0xfffffff0086bd620: mov	x1, x25
0xfffffff0086bd624: bl	#4320 ; -> 0xfffffff0086be704 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext
0xfffffff0086bd628: mov	x24, x0
0xfffffff0086bd62c: cbz	w0, #1380 ; -> 0xfffffff0086bdb90 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1358
0xfffffff0086bd630: mov	w0, #212
0xfffffff0086bd634: mov	w1, #4
0xfffffff0086bd638: bl	#58032 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd63c: cbz	w0, #1016 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd640: mov	w0, #212
0xfffffff0086bd644: bl	#58092 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd648: mov	x19, x0
0xfffffff0086bd64c: bl	#543580 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd650: mov	x26, x0
0xfffffff0086bd654: mov	w0, #4
0xfffffff0086bd658: bl	#58128 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd65c: ldr	x8, [x23]
0xfffffff0086bd660: cbz	w19, #2016 ; -> 0xfffffff0086bde40 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1608
0xfffffff0086bd664: adrp	x9, #-20840448
0xfffffff0086bd668: add	x9, x9, #1442                   ; =1442
0xfffffff0086bd66c: stp	x8, x25, [sp, #64]
0xfffffff0086bd670: stp	x9, x23, [sp, #48]
0xfffffff0086bd674: mov	w8, #281
0xfffffff0086bd678: adrp	x9, #-20844544
0xfffffff0086bd67c: add	x9, x9, #812                    ; =812
0xfffffff0086bd680: stp	x9, x8, [sp, #32]
0xfffffff0086bd684: adrp	x8, #-20652032
0xfffffff0086bd688: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd68c: stp	x0, x8, [sp, #16]
0xfffffff0086bd690: mov	w8, #212
0xfffffff0086bd694: adrp	x0, #-20652032
0xfffffff0086bd698: add	x0, x0, #626                    ; =626
0xfffffff0086bd69c: stp	x26, x8, [sp]
0xfffffff0086bd6a0: b	#544 ; -> 0xfffffff0086bd8c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1088
0xfffffff0086bd6a4: mov	x13, x24
0xfffffff0086bd6a8: stp	x12, x13, [sp, #96]
0xfffffff0086bd6ac: stp	x10, x11, [sp, #80]
0xfffffff0086bd6b0: stp	x8, x9, [sp, #64]
0xfffffff0086bd6b4: adrp	x8, #-20840448
0xfffffff0086bd6b8: add	x8, x8, #1442                   ; =1442
0xfffffff0086bd6bc: stp	x8, x23, [sp, #48]
0xfffffff0086bd6c0: mov	w8, #166
0xfffffff0086bd6c4: adrp	x9, #-20844544
0xfffffff0086bd6c8: add	x9, x9, #812                    ; =812
0xfffffff0086bd6cc: stp	x9, x8, [sp, #32]
0xfffffff0086bd6d0: adrp	x8, #-20652032
0xfffffff0086bd6d4: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd6d8: stp	x0, x8, [sp, #16]
0xfffffff0086bd6dc: mov	w8, #212
0xfffffff0086bd6e0: adrp	x3, #-20303872
0xfffffff0086bd6e4: add	x3, x3, #3987                   ; =3987
0xfffffff0086bd6e8: stp	x25, x8, [sp]
0xfffffff0086bd6ec: adrp	x0, #-21155840
0xfffffff0086bd6f0: add	x0, x0, #1232                   ; =1232
0xfffffff0086bd6f4: adrp	x1, #-8896512
0xfffffff0086bd6f8: ldr	x1, [x1, #3800]
0xfffffff0086bd6fc: mov	w2, #0
0xfffffff0086bd700: bl	#736888 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bd704: b	#816 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd708: mov	w0, #212
0xfffffff0086bd70c: mov	w1, #4
0xfffffff0086bd710: bl	#57816 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd714: cbz	w0, #684 ; -> 0xfffffff0086bd9c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1188
0xfffffff0086bd718: mov	w0, #212
0xfffffff0086bd71c: bl	#57876 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd720: mov	x25, x0
0xfffffff0086bd724: bl	#543364 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd728: mov	x24, x0
0xfffffff0086bd72c: mov	w0, #4
0xfffffff0086bd730: bl	#57912 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd734: ldr	x8, [x23]
0xfffffff0086bd738: ldr	x9, [x23, #80]
0xfffffff0086bd73c: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd740: cbz	w25, #1428 ; -> 0xfffffff0086bdcd4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x149c
0xfffffff0086bd744: adrp	x10, #-20652032
0xfffffff0086bd748: add	x10, x10, #233                  ; =233
0xfffffff0086bd74c: stp	x8, x9, [sp, #64]
0xfffffff0086bd750: stp	x10, x23, [sp, #48]
0xfffffff0086bd754: mov	w8, #233
0xfffffff0086bd758: adrp	x9, #-20844544
0xfffffff0086bd75c: add	x9, x9, #812                    ; =812
0xfffffff0086bd760: stp	x9, x8, [sp, #32]
0xfffffff0086bd764: adrp	x8, #-20652032
0xfffffff0086bd768: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd76c: stp	x0, x8, [sp, #16]
0xfffffff0086bd770: mov	w8, #212
0xfffffff0086bd774: adrp	x0, #-20652032
0xfffffff0086bd778: add	x0, x0, #165                    ; =165
0xfffffff0086bd77c: b	#-1976 ; -> 0xfffffff0086bcfc4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
0xfffffff0086bd780: ldr	x9, [x23, #8]
0xfffffff0086bd784: mov	w8, #1
0xfffffff0086bd788: str	w8, [x9, #11976]
0xfffffff0086bd78c: ldr	x9, [x23, #8]
0xfffffff0086bd790: mov	w10, #11984
0xfffffff0086bd794: add	x9, x9, x10
0xfffffff0086bd798: strb	w8, [x9]
0xfffffff0086bd79c: ldr	x9, [x23, #8]
0xfffffff0086bd7a0: ldr	w10, [x9, #620]
0xfffffff0086bd7a4: cmp	w10, #2                         ; =2
0xfffffff0086bd7a8: b.ne	#-1932 ; -> 0xfffffff0086bd01c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff0086bd7ac: mov	w10, #11989
0xfffffff0086bd7b0: add	x9, x9, x10
0xfffffff0086bd7b4: strb	w8, [x9]
0xfffffff0086bd7b8: b	#-1948 ; -> 0xfffffff0086bd01c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x7e4
0xfffffff0086bd7bc: mov	w0, #212
0xfffffff0086bd7c0: mov	w1, #4
0xfffffff0086bd7c4: bl	#57636 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd7c8: cbz	w0, #604 ; -> 0xfffffff0086bda24 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11ec
0xfffffff0086bd7cc: mov	w0, #212
0xfffffff0086bd7d0: bl	#57696 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd7d4: mov	x25, x0
0xfffffff0086bd7d8: bl	#543184 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd7dc: mov	x24, x0
0xfffffff0086bd7e0: mov	w0, #4
0xfffffff0086bd7e4: bl	#57732 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd7e8: ldr	x8, [x23]
0xfffffff0086bd7ec: ldr	x9, [x28, x19, lsl #3]
0xfffffff0086bd7f0: ldur	x28, [x29, #-104]
0xfffffff0086bd7f4: mov	x21, x22
0xfffffff0086bd7f8: cbz	w25, #1332 ; -> 0xfffffff0086bdd2c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x14f4
0xfffffff0086bd7fc: stp	x19, x9, [sp, #72]
0xfffffff0086bd800: adrp	x9, #-20656128
0xfffffff0086bd804: add	x10, x9, #4050                  ; =4050
0xfffffff0086bd808: stp	x23, x8, [sp, #56]
0xfffffff0086bd80c: mov	w8, #209
0xfffffff0086bd810: adrp	x9, #-20844544
0xfffffff0086bd814: add	x9, x9, #812                    ; =812
0xfffffff0086bd818: stp	x8, x10, [sp, #40]
0xfffffff0086bd81c: adrp	x8, #-20652032
0xfffffff0086bd820: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd824: stp	x8, x9, [sp, #24]
0xfffffff0086bd828: str	x0, [sp, #16]
0xfffffff0086bd82c: mov	w8, #212
0xfffffff0086bd830: adrp	x0, #-20656128
0xfffffff0086bd834: add	x0, x0, #3978                   ; =3978
0xfffffff0086bd838: stp	x24, x8, [sp]
0xfffffff0086bd83c: bl	#736796 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bd840: b	#1348 ; -> 0xfffffff0086bdd84 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x154c
0xfffffff0086bd844: mov	x24, x0
0xfffffff0086bd848: mov	w0, #212
0xfffffff0086bd84c: mov	w1, #4
0xfffffff0086bd850: bl	#57496 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd854: mov	x21, x22
0xfffffff0086bd858: cbz	w0, #364 ; -> 0xfffffff0086bd9c4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x118c
0xfffffff0086bd85c: mov	w0, #212
0xfffffff0086bd860: bl	#57552 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd864: mov	x26, x0
0xfffffff0086bd868: bl	#543040 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd86c: mov	x25, x0
0xfffffff0086bd870: mov	w0, #4
0xfffffff0086bd874: bl	#57588 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd878: ldr	x8, [x23]
0xfffffff0086bd87c: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd880: cbz	w26, #1292 ; -> 0xfffffff0086bdd8c __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1554
0xfffffff0086bd884: adrp	x9, #-20840448
0xfffffff0086bd888: add	x9, x9, #1442                   ; =1442
0xfffffff0086bd88c: stp	x8, x19, [sp, #64]
0xfffffff0086bd890: stp	x9, x23, [sp, #48]
0xfffffff0086bd894: mov	w8, #218
0xfffffff0086bd898: adrp	x9, #-20844544
0xfffffff0086bd89c: add	x9, x9, #812                    ; =812
0xfffffff0086bd8a0: stp	x9, x8, [sp, #32]
0xfffffff0086bd8a4: adrp	x8, #-20652032
0xfffffff0086bd8a8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd8ac: stp	x0, x8, [sp, #16]
0xfffffff0086bd8b0: mov	w8, #212
0xfffffff0086bd8b4: adrp	x0, #-20656128
0xfffffff0086bd8b8: add	x0, x0, #4086                   ; =4086
0xfffffff0086bd8bc: stp	x25, x8, [sp]
0xfffffff0086bd8c0: bl	#736664 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bd8c4: b	#368 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd8c8: mov	x21, x22
0xfffffff0086bd8cc: mov	w0, #212
0xfffffff0086bd8d0: mov	w1, #4
0xfffffff0086bd8d4: bl	#57364 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd8d8: cbz	w0, #232 ; -> 0xfffffff0086bd9c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1188
0xfffffff0086bd8dc: mov	w0, #212
0xfffffff0086bd8e0: bl	#57424 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd8e4: mov	x26, x0
0xfffffff0086bd8e8: bl	#542912 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd8ec: mov	x24, x0
0xfffffff0086bd8f0: mov	w0, #4
0xfffffff0086bd8f4: bl	#57460 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd8f8: ldr	x8, [x23]
0xfffffff0086bd8fc: ldr	x9, [x25, x19, lsl #3]
0xfffffff0086bd900: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd904: cbz	w26, #1248 ; -> 0xfffffff0086bdde4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x15ac
0xfffffff0086bd908: stp	x19, x9, [sp, #72]
0xfffffff0086bd90c: adrp	x9, #-20652032
0xfffffff0086bd910: add	x10, x9, #129                   ; =129
0xfffffff0086bd914: stp	x23, x8, [sp, #56]
0xfffffff0086bd918: mov	w8, #225
0xfffffff0086bd91c: adrp	x9, #-20844544
0xfffffff0086bd920: add	x9, x9, #812                    ; =812
0xfffffff0086bd924: stp	x8, x10, [sp, #40]
0xfffffff0086bd928: adrp	x8, #-20652032
0xfffffff0086bd92c: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd930: stp	x8, x9, [sp, #24]
0xfffffff0086bd934: str	x0, [sp, #16]
0xfffffff0086bd938: mov	w8, #212
0xfffffff0086bd93c: adrp	x0, #-20652032
0xfffffff0086bd940: add	x0, x0, #57                     ; =57
0xfffffff0086bd944: b	#-2432 ; -> 0xfffffff0086bcfc4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
0xfffffff0086bd948: mov	w0, #212
0xfffffff0086bd94c: mov	w1, #4
0xfffffff0086bd950: bl	#57240 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bd954: cbz	w0, #108 ; -> 0xfffffff0086bd9c0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1188
0xfffffff0086bd958: mov	w0, #212
0xfffffff0086bd95c: bl	#57300 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bd960: mov	x25, x0
0xfffffff0086bd964: bl	#542788 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bd968: mov	x24, x0
0xfffffff0086bd96c: mov	w0, #4
0xfffffff0086bd970: bl	#57336 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bd974: ldr	x8, [x23]
0xfffffff0086bd978: ldr	x9, [x23, #88]
0xfffffff0086bd97c: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd980: cbz	w25, #1392 ; -> 0xfffffff0086bdef0 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x16b8
0xfffffff0086bd984: adrp	x10, #-20652032
0xfffffff0086bd988: add	x10, x10, #336                  ; =336
0xfffffff0086bd98c: stp	x8, x9, [sp, #64]
0xfffffff0086bd990: stp	x10, x23, [sp, #48]
0xfffffff0086bd994: mov	w8, #239
0xfffffff0086bd998: adrp	x9, #-20844544
0xfffffff0086bd99c: add	x9, x9, #812                    ; =812
0xfffffff0086bd9a0: stp	x9, x8, [sp, #32]
0xfffffff0086bd9a4: adrp	x8, #-20652032
0xfffffff0086bd9a8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd9ac: stp	x0, x8, [sp, #16]
0xfffffff0086bd9b0: mov	w8, #212
0xfffffff0086bd9b4: adrp	x0, #-20652032
0xfffffff0086bd9b8: add	x0, x0, #267                    ; =267
0xfffffff0086bd9bc: b	#-2552 ; -> 0xfffffff0086bcfc4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x78c
0xfffffff0086bd9c0: mov	w24, #-1003
0xfffffff0086bd9c4: ldp	x28, x22, [x29, #-104]
0xfffffff0086bd9c8: b	#108 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bd9cc: stp	x8, x25, [sp, #64]
0xfffffff0086bd9d0: adrp	x8, #-20840448
0xfffffff0086bd9d4: add	x8, x8, #1442                   ; =1442
0xfffffff0086bd9d8: stp	x8, x23, [sp, #48]
0xfffffff0086bd9dc: mov	w8, #277
0xfffffff0086bd9e0: adrp	x9, #-20844544
0xfffffff0086bd9e4: add	x9, x9, #812                    ; =812
0xfffffff0086bd9e8: stp	x9, x8, [sp, #32]
0xfffffff0086bd9ec: adrp	x8, #-20652032
0xfffffff0086bd9f0: add	x8, x8, #3832                   ; =3832
0xfffffff0086bd9f4: stp	x0, x8, [sp, #16]
0xfffffff0086bd9f8: mov	w8, #212
0xfffffff0086bd9fc: stp	x26, x8, [sp]
0xfffffff0086bda00: adrp	x0, #-21155840
0xfffffff0086bda04: add	x0, x0, #1232                   ; =1232
0xfffffff0086bda08: adrp	x1, #-8896512
0xfffffff0086bda0c: ldr	x1, [x1, #3800]
0xfffffff0086bda10: adrp	x3, #-20299776
0xfffffff0086bda14: add	x3, x3, #707                    ; =707
0xfffffff0086bda18: mov	w2, #0
0xfffffff0086bda1c: bl	#736092 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bda20: b	#20 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bda24: mov	w24, #-1003
0xfffffff0086bda28: ldur	x28, [x29, #-104]
0xfffffff0086bda2c: mov	x21, x22
0xfffffff0086bda30: ldur	x22, [x29, #-96]
0xfffffff0086bda34: ldr	x25, [x23, #40]
0xfffffff0086bda38: cmp	w21, #1                         ; =1
0xfffffff0086bda3c: b.ne	#112 ; -> 0xfffffff0086bdaac __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1274
0xfffffff0086bda40: cbz	x25, #32 ; -> 0xfffffff0086bda60 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1228
0xfffffff0086bda44: mov	x0, x25
0xfffffff0086bda48: bl	#-253784 ; -> 0xfffffff00867faf0 __Z14AVE_AVC_SetSPSPK21_S_AVE_Syntax_Cfg_AVCyP10_S_AVC_SPS+0x3e4
0xfffffff0086bda4c: adrp	x0, #-8908800
0xfffffff0086bda50: add	x0, x0, #1416                   ; =1416
0xfffffff0086bda54: mov	x1, x25
0xfffffff0086bda58: bl	#734464 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bda5c: str	xzr, [x23, #40]
0xfffffff0086bda60: ldr	x25, [x23, #48]
0xfffffff0086bda64: cbz	x25, #32 ; -> 0xfffffff0086bda84 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x124c
0xfffffff0086bda68: mov	x0, x25
0xfffffff0086bda6c: bl	#515480 ; -> 0xfffffff00873b804 __Z18AVE_SVESched_PrintP15_S_AVE_SVESchedjiPKci+0x6d8
0xfffffff0086bda70: adrp	x0, #-8908800
0xfffffff0086bda74: add	x0, x0, #1480                   ; =1480
0xfffffff0086bda78: mov	x1, x25
0xfffffff0086bda7c: bl	#734428 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bda80: str	xzr, [x23, #48]
0xfffffff0086bda84: ldr	x25, [x23, #56]
0xfffffff0086bda88: cbz	x25, #264 ; -> 0xfffffff0086bdb90 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1358
0xfffffff0086bda8c: mov	x0, x25
0xfffffff0086bda90: bl	#-1151580 ; -> 0xfffffff0085a4834 __ZN9AVC_Slice25Write_dec_ref_pic_markingEP16AVE_SyntaxWriter+0xbf0
0xfffffff0086bda94: adrp	x0, #-8908800
0xfffffff0086bda98: add	x0, x0, #1544                   ; =1544
0xfffffff0086bda9c: mov	x1, x25
0xfffffff0086bdaa0: bl	#734392 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdaa4: str	xzr, [x23, #56]
0xfffffff0086bdaa8: b	#232 ; -> 0xfffffff0086bdb90 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1358
0xfffffff0086bdaac: stp	x24, x21, [x29, #-112]
0xfffffff0086bdab0: mov	x24, x22
0xfffffff0086bdab4: stur	x27, [x29, #-96]
0xfffffff0086bdab8: mov	x20, x28
0xfffffff0086bdabc: cbz	x25, #24 ; -> 0xfffffff0086bdad4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x129c
0xfffffff0086bdac0: adrp	x0, #-8908800
0xfffffff0086bdac4: add	x0, x0, #1608                   ; =1608
0xfffffff0086bdac8: mov	x1, x25
0xfffffff0086bdacc: bl	#734348 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdad0: str	xzr, [x23, #40]
0xfffffff0086bdad4: mov	x28, #0
0xfffffff0086bdad8: add	x19, x23, #48                   ; =48
0xfffffff0086bdadc: add	x22, x23, #64                   ; =64
0xfffffff0086bdae0: mov	w8, #1
0xfffffff0086bdae4: adrp	x25, #-8908800
0xfffffff0086bdae8: add	x25, x25, #1736                 ; =1736
0xfffffff0086bdaec: adrp	x26, #-8908800
0xfffffff0086bdaf0: add	x26, x26, #1672                 ; =1672
0xfffffff0086bdaf4: mov	x21, x8
0xfffffff0086bdaf8: ldr	x27, [x19, x28, lsl #3]
0xfffffff0086bdafc: cbz	x27, #28 ; -> 0xfffffff0086bdb18 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x12e0
0xfffffff0086bdb00: mov	x0, x27
0xfffffff0086bdb04: bl	#697108 ; -> 0xfffffff008767e18 __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level+0x304
0xfffffff0086bdb08: mov	x0, x26
0xfffffff0086bdb0c: mov	x1, x27
0xfffffff0086bdb10: bl	#734280 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdb14: str	xzr, [x19, x28, lsl #3]
0xfffffff0086bdb18: ldr	x27, [x22, x28, lsl #3]
0xfffffff0086bdb1c: cbz	x27, #28 ; -> 0xfffffff0086bdb38 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1300
0xfffffff0086bdb20: mov	x0, x27
0xfffffff0086bdb24: bl	#703164 ; -> 0xfffffff0087695e0 __ZNK8HEVC_SPS20Write_vui_parametersEP16AVE_SyntaxWriter+0x448
0xfffffff0086bdb28: mov	x0, x25
0xfffffff0086bdb2c: mov	x1, x27
0xfffffff0086bdb30: bl	#734248 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdb34: str	xzr, [x22, x28, lsl #3]
0xfffffff0086bdb38: mov	w8, #0
0xfffffff0086bdb3c: mov	w28, #1
0xfffffff0086bdb40: tbnz	w21, #0, #-76 ; -> 0xfffffff0086bdaf4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x12bc
0xfffffff0086bdb44: ldr	x25, [x23, #80]
0xfffffff0086bdb48: cbz	x25, #32 ; -> 0xfffffff0086bdb68 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1330
0xfffffff0086bdb4c: mov	x0, x25
0xfffffff0086bdb50: bl	#708352 ; -> 0xfffffff00876aa50 __ZN8HEVC_PPS11GenerateAllEPKsiiii14_E_AVE_EncModePK16_S_AVE_PSContextPS3_+0x7b8
0xfffffff0086bdb54: adrp	x0, #-8908800
0xfffffff0086bdb58: add	x0, x0, #1800                   ; =1800
0xfffffff0086bdb5c: mov	x1, x25
0xfffffff0086bdb60: bl	#734200 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdb64: str	xzr, [x23, #80]
0xfffffff0086bdb68: ldr	x1, [x23, #88]
0xfffffff0086bdb6c: mov	x28, x20
0xfffffff0086bdb70: mov	x22, x24
0xfffffff0086bdb74: cbz	x1, #20 ; -> 0xfffffff0086bdb88 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1350
0xfffffff0086bdb78: adrp	x0, #-8908800
0xfffffff0086bdb7c: add	x0, x0, #1864                   ; =1864
0xfffffff0086bdb80: bl	#734168 ; -> 0xfffffff008770f58 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086bdb84: str	xzr, [x23, #88]
0xfffffff0086bdb88: ldp	x21, x27, [x29, #-104]
0xfffffff0086bdb8c: ldur	x24, [x29, #-112]
0xfffffff0086bdb90: mov	w0, #212
0xfffffff0086bdb94: mov	w1, #6
0xfffffff0086bdb98: bl	#56656 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086bdb9c: cbz	w0, #180 ; -> 0xfffffff0086bdc50 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1418
0xfffffff0086bdba0: mov	w0, #212
0xfffffff0086bdba4: bl	#56716 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086bdba8: mov	x25, x0
0xfffffff0086bdbac: bl	#542204 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086bdbb0: mov	x23, x0
0xfffffff0086bdbb4: mov	w0, #6
0xfffffff0086bdbb8: bl	#56752 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086bdbbc: mov	x8, x24
0xfffffff0086bdbc0: mov	x9, x22
0xfffffff0086bdbc4: cbz	w25, #64 ; -> 0xfffffff0086bdc04 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x13cc
0xfffffff0086bdbc8: stp	x9, x8, [sp, #64]
0xfffffff0086bdbcc: mov	x8, x21
0xfffffff0086bdbd0: stp	x27, x8, [sp, #48]
0xfffffff0086bdbd4: adrp	x8, #-20844544
0xfffffff0086bdbd8: add	x8, x8, #812                    ; =812
0xfffffff0086bdbdc: stp	x8, x28, [sp, #32]
0xfffffff0086bdbe0: adrp	x8, #-20652032
0xfffffff0086bdbe4: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdbe8: stp	x0, x8, [sp, #16]
0xfffffff0086bdbec: mov	w8, #212
0xfffffff0086bdbf0: adrp	x0, #-20652032
0xfffffff0086bdbf4: add	x0, x0, #692                    ; =692
0xfffffff0086bdbf8: stp	x23, x8, [sp]
0xfffffff0086bdbfc: bl	#735836 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086bdc00: b	#80 ; -> 0xfffffff0086bdc50 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x1418
0xfffffff0086bdc04: stp	x9, x8, [sp, #64]
0xfffffff0086bdc08: mov	x8, x21
0xfffffff0086bdc0c: stp	x27, x8, [sp, #48]
0xfffffff0086bdc10: adrp	x8, #-20844544
0xfffffff0086bdc14: add	x8, x8, #812                    ; =812
0xfffffff0086bdc18: stp	x8, x28, [sp, #32]
0xfffffff0086bdc1c: adrp	x8, #-20652032
0xfffffff0086bdc20: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdc24: stp	x0, x8, [sp, #16]
0xfffffff0086bdc28: mov	w8, #212
0xfffffff0086bdc2c: stp	x23, x8, [sp]
0xfffffff0086bdc30: adrp	x0, #-21155840
0xfffffff0086bdc34: add	x0, x0, #1232                   ; =1232
0xfffffff0086bdc38: adrp	x1, #-8896512
0xfffffff0086bdc3c: ldr	x1, [x1, #3800]
0xfffffff0086bdc40: adrp	x3, #-20299776
0xfffffff0086bdc44: add	x3, x3, #837                    ; =837
0xfffffff0086bdc48: mov	w2, #0
0xfffffff0086bdc4c: bl	#735532 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdc50: mov	x0, x24
0xfffffff0086bdc54: ldp	x29, x30, [sp, #240]
0xfffffff0086bdc58: ldp	x20, x19, [sp, #224]
0xfffffff0086bdc5c: ldp	x22, x21, [sp, #208]
0xfffffff0086bdc60: ldp	x24, x23, [sp, #192]
0xfffffff0086bdc64: ldp	x26, x25, [sp, #176]
0xfffffff0086bdc68: ldp	x28, x27, [sp, #160]
0xfffffff0086bdc6c: add	sp, sp, #256                    ; =256
0xfffffff0086bdc70: retab
0xfffffff0086bdc74: stp	x11, x12, [sp, #88]
0xfffffff0086bdc78: stp	x9, x10, [sp, #72]
0xfffffff0086bdc7c: stp	x23, x8, [sp, #56]
0xfffffff0086bdc80: adrp	x8, #-20840448
0xfffffff0086bdc84: add	x10, x8, #1442                  ; =1442
0xfffffff0086bdc88: mov	w8, #172
0xfffffff0086bdc8c: adrp	x9, #-20844544
0xfffffff0086bdc90: add	x9, x9, #812                    ; =812
0xfffffff0086bdc94: stp	x8, x10, [sp, #40]
0xfffffff0086bdc98: adrp	x8, #-20652032
0xfffffff0086bdc9c: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdca0: stp	x8, x9, [sp, #24]
0xfffffff0086bdca4: mov	w8, #212
0xfffffff0086bdca8: adrp	x3, #-20303872
0xfffffff0086bdcac: add	x3, x3, #4066                   ; =4066
0xfffffff0086bdcb0: stp	x8, x0, [sp, #8]
0xfffffff0086bdcb4: str	x25, [sp]
0xfffffff0086bdcb8: adrp	x0, #-21155840
0xfffffff0086bdcbc: add	x0, x0, #1232                   ; =1232
0xfffffff0086bdcc0: adrp	x1, #-8896512
0xfffffff0086bdcc4: ldr	x1, [x1, #3800]
0xfffffff0086bdcc8: mov	w2, #0
0xfffffff0086bdccc: bl	#735404 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdcd0: b	#-668 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bdcd4: stp	x8, x9, [sp, #64]
0xfffffff0086bdcd8: adrp	x8, #-20652032
0xfffffff0086bdcdc: add	x8, x8, #233                    ; =233
0xfffffff0086bdce0: stp	x8, x23, [sp, #48]
0xfffffff0086bdce4: mov	w8, #233
0xfffffff0086bdce8: adrp	x9, #-20844544
0xfffffff0086bdcec: add	x9, x9, #812                    ; =812
0xfffffff0086bdcf0: stp	x9, x8, [sp, #32]
0xfffffff0086bdcf4: adrp	x8, #-20652032
0xfffffff0086bdcf8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdcfc: stp	x0, x8, [sp, #16]
0xfffffff0086bdd00: mov	w8, #212
0xfffffff0086bdd04: stp	x24, x8, [sp]
0xfffffff0086bdd08: adrp	x0, #-21155840
0xfffffff0086bdd0c: add	x0, x0, #1232                   ; =1232
0xfffffff0086bdd10: adrp	x1, #-8896512
0xfffffff0086bdd14: ldr	x1, [x1, #3800]
0xfffffff0086bdd18: adrp	x3, #-20299776
0xfffffff0086bdd1c: add	x3, x3, #383                    ; =383
0xfffffff0086bdd20: mov	w2, #0
0xfffffff0086bdd24: bl	#735316 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdd28: b	#-1900 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bdd2c: stp	x19, x9, [sp, #72]
0xfffffff0086bdd30: stp	x23, x8, [sp, #56]
0xfffffff0086bdd34: adrp	x8, #-20656128
0xfffffff0086bdd38: add	x10, x8, #4050                  ; =4050
0xfffffff0086bdd3c: mov	w8, #209
0xfffffff0086bdd40: adrp	x9, #-20844544
0xfffffff0086bdd44: add	x9, x9, #812                    ; =812
0xfffffff0086bdd48: stp	x8, x10, [sp, #40]
0xfffffff0086bdd4c: adrp	x8, #-20652032
0xfffffff0086bdd50: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdd54: stp	x8, x9, [sp, #24]
0xfffffff0086bdd58: mov	w8, #212
0xfffffff0086bdd5c: adrp	x3, #-20299776
0xfffffff0086bdd60: add	x3, x3, #175                    ; =175
0xfffffff0086bdd64: stp	x8, x0, [sp, #8]
0xfffffff0086bdd68: str	x24, [sp]
0xfffffff0086bdd6c: adrp	x0, #-21155840
0xfffffff0086bdd70: add	x0, x0, #1232                   ; =1232
0xfffffff0086bdd74: adrp	x1, #-8896512
0xfffffff0086bdd78: ldr	x1, [x1, #3800]
0xfffffff0086bdd7c: mov	w2, #0
0xfffffff0086bdd80: bl	#735224 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdd84: mov	w24, #-1003
0xfffffff0086bdd88: b	#-856 ; -> 0xfffffff0086bda30 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11f8
0xfffffff0086bdd8c: stp	x8, x19, [sp, #64]
0xfffffff0086bdd90: adrp	x8, #-20840448
0xfffffff0086bdd94: add	x8, x8, #1442                   ; =1442
0xfffffff0086bdd98: stp	x8, x23, [sp, #48]
0xfffffff0086bdd9c: mov	w8, #218
0xfffffff0086bdda0: adrp	x9, #-20844544
0xfffffff0086bdda4: add	x9, x9, #812                    ; =812
0xfffffff0086bdda8: stp	x9, x8, [sp, #32]
0xfffffff0086bddac: adrp	x8, #-20652032
0xfffffff0086bddb0: add	x8, x8, #3832                   ; =3832
0xfffffff0086bddb4: stp	x0, x8, [sp, #16]
0xfffffff0086bddb8: mov	w8, #212
0xfffffff0086bddbc: stp	x25, x8, [sp]
0xfffffff0086bddc0: adrp	x0, #-21155840
0xfffffff0086bddc4: add	x0, x0, #1232                   ; =1232
0xfffffff0086bddc8: adrp	x1, #-8896512
0xfffffff0086bddcc: ldr	x1, [x1, #3800]
0xfffffff0086bddd0: adrp	x3, #-20299776
0xfffffff0086bddd4: add	x3, x3, #246                    ; =246
0xfffffff0086bddd8: mov	w2, #0
0xfffffff0086bdddc: bl	#735132 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdde0: b	#-940 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bdde4: stp	x19, x9, [sp, #72]
0xfffffff0086bdde8: stp	x23, x8, [sp, #56]
0xfffffff0086bddec: adrp	x8, #-20652032
0xfffffff0086bddf0: add	x10, x8, #129                   ; =129
0xfffffff0086bddf4: mov	w8, #225
0xfffffff0086bddf8: adrp	x9, #-20844544
0xfffffff0086bddfc: add	x9, x9, #812                    ; =812
0xfffffff0086bde00: stp	x8, x10, [sp, #40]
0xfffffff0086bde04: adrp	x8, #-20652032
0xfffffff0086bde08: add	x8, x8, #3832                   ; =3832
0xfffffff0086bde0c: stp	x8, x9, [sp, #24]
0xfffffff0086bde10: mov	w8, #212
0xfffffff0086bde14: adrp	x3, #-20299776
0xfffffff0086bde18: add	x3, x3, #312                    ; =312
0xfffffff0086bde1c: stp	x8, x0, [sp, #8]
0xfffffff0086bde20: str	x24, [sp]
0xfffffff0086bde24: adrp	x0, #-21155840
0xfffffff0086bde28: add	x0, x0, #1232                   ; =1232
0xfffffff0086bde2c: adrp	x1, #-8896512
0xfffffff0086bde30: ldr	x1, [x1, #3800]
0xfffffff0086bde34: mov	w2, #0
0xfffffff0086bde38: bl	#735040 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bde3c: b	#-2176 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
0xfffffff0086bde40: stp	x8, x25, [sp, #64]
0xfffffff0086bde44: adrp	x8, #-20840448
0xfffffff0086bde48: add	x8, x8, #1442                   ; =1442
0xfffffff0086bde4c: stp	x8, x23, [sp, #48]
0xfffffff0086bde50: mov	w8, #281
0xfffffff0086bde54: adrp	x9, #-20844544
0xfffffff0086bde58: add	x9, x9, #812                    ; =812
0xfffffff0086bde5c: stp	x9, x8, [sp, #32]
0xfffffff0086bde60: adrp	x8, #-20652032
0xfffffff0086bde64: add	x8, x8, #3832                   ; =3832
0xfffffff0086bde68: stp	x0, x8, [sp, #16]
0xfffffff0086bde6c: mov	w8, #212
0xfffffff0086bde70: stp	x26, x8, [sp]
0xfffffff0086bde74: adrp	x0, #-21155840
0xfffffff0086bde78: add	x0, x0, #1232                   ; =1232
0xfffffff0086bde7c: adrp	x1, #-8896512
0xfffffff0086bde80: ldr	x1, [x1, #3800]
0xfffffff0086bde84: adrp	x3, #-20299776
0xfffffff0086bde88: add	x3, x3, #772                    ; =772
0xfffffff0086bde8c: mov	w2, #0
0xfffffff0086bde90: bl	#734952 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bde94: b	#-1120 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bde98: stp	x23, x8, [sp, #56]
0xfffffff0086bde9c: adrp	x8, #-20840448
0xfffffff0086bdea0: add	x10, x8, #1442                  ; =1442
0xfffffff0086bdea4: mov	w8, #250
0xfffffff0086bdea8: adrp	x9, #-20844544
0xfffffff0086bdeac: add	x9, x9, #812                    ; =812
0xfffffff0086bdeb0: stp	x8, x10, [sp, #40]
0xfffffff0086bdeb4: adrp	x8, #-20652032
0xfffffff0086bdeb8: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdebc: stp	x8, x9, [sp, #24]
0xfffffff0086bdec0: mov	w8, #212
0xfffffff0086bdec4: stp	x8, x0, [sp, #8]
0xfffffff0086bdec8: str	x25, [sp]
0xfffffff0086bdecc: adrp	x0, #-21155840
0xfffffff0086bded0: add	x0, x0, #1232                   ; =1232
0xfffffff0086bded4: adrp	x1, #-8896512
0xfffffff0086bded8: ldr	x1, [x1, #3800]
0xfffffff0086bdedc: adrp	x3, #-20299776
0xfffffff0086bdee0: add	x3, x3, #518                    ; =518
0xfffffff0086bdee4: mov	w2, #0
0xfffffff0086bdee8: bl	#734864 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdeec: b	#-1208 ; -> 0xfffffff0086bda34 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0x11fc
0xfffffff0086bdef0: stp	x8, x9, [sp, #64]
0xfffffff0086bdef4: adrp	x8, #-20652032
0xfffffff0086bdef8: add	x8, x8, #336                    ; =336
0xfffffff0086bdefc: stp	x8, x23, [sp, #48]
0xfffffff0086bdf00: mov	w8, #239
0xfffffff0086bdf04: adrp	x9, #-20844544
0xfffffff0086bdf08: add	x9, x9, #812                    ; =812
0xfffffff0086bdf0c: stp	x9, x8, [sp, #32]
0xfffffff0086bdf10: adrp	x8, #-20652032
0xfffffff0086bdf14: add	x8, x8, #3832                   ; =3832
0xfffffff0086bdf18: stp	x0, x8, [sp, #16]
0xfffffff0086bdf1c: mov	w8, #212
0xfffffff0086bdf20: stp	x24, x8, [sp]
0xfffffff0086bdf24: adrp	x0, #-21155840
0xfffffff0086bdf28: add	x0, x0, #1232                   ; =1232
0xfffffff0086bdf2c: adrp	x1, #-8896512
0xfffffff0086bdf30: ldr	x1, [x1, #3800]
0xfffffff0086bdf34: adrp	x3, #-20299776
0xfffffff0086bdf38: add	x3, x3, #450                    ; =450
0xfffffff0086bdf3c: mov	w2, #0
0xfffffff0086bdf40: bl	#734776 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086bdf44: b	#-2440 ; -> 0xfffffff0086bd5bc __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii+0xd84
