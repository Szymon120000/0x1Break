0xfffffff00870887c: hint	#34
0xfffffff008708880: pacibsp
0xfffffff008708884: sub	sp, sp, #128                    ; =128
0xfffffff008708888: stp	x24, x23, [sp, #64]
0xfffffff00870888c: stp	x22, x21, [sp, #80]
0xfffffff008708890: stp	x20, x19, [sp, #96]
0xfffffff008708894: stp	x29, x30, [sp, #112]
0xfffffff008708898: add	x29, sp, #112                   ; =112
0xfffffff00870889c: mov	x20, x1
0xfffffff0087088a0: mov	x19, x0
0xfffffff0087088a4: mov	w0, #124
0xfffffff0087088a8: mov	w1, #8
0xfffffff0087088ac: bl	#-466992 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0087088b0: cbz	w0, #136 ; -> 0xfffffff008708938 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xbc
0xfffffff0087088b4: mov	w0, #124
0xfffffff0087088b8: bl	#-466932 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087088bc: mov	x22, x0
0xfffffff0087088c0: bl	#17292 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087088c4: mov	x21, x0
0xfffffff0087088c8: mov	w0, #8
0xfffffff0087088cc: bl	#-466896 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087088d0: cbz	w22, #44 ; -> 0xfffffff0087088fc __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x80
0xfffffff0087088d4: stp	x19, x20, [sp, #32]
0xfffffff0087088d8: adrp	x8, #-20910080
0xfffffff0087088dc: add	x8, x8, #2269                   ; =2269
0xfffffff0087088e0: stp	x0, x8, [sp, #16]
0xfffffff0087088e4: mov	w8, #124
0xfffffff0087088e8: stp	x21, x8, [sp]
0xfffffff0087088ec: adrp	x0, #-21024768
0xfffffff0087088f0: add	x0, x0, #3464                   ; =3464
0xfffffff0087088f4: bl	#210932 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087088f8: b	#64 ; -> 0xfffffff008708938 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xbc
0xfffffff0087088fc: mov	x8, x20
0xfffffff008708900: stp	x19, x8, [sp, #32]
0xfffffff008708904: adrp	x8, #-20910080
0xfffffff008708908: add	x8, x8, #2269                   ; =2269
0xfffffff00870890c: stp	x0, x8, [sp, #16]
0xfffffff008708910: mov	w8, #124
0xfffffff008708914: stp	x21, x8, [sp]
0xfffffff008708918: adrp	x0, #-21483520
0xfffffff00870891c: add	x0, x0, #2064                   ; =2064
0xfffffff008708920: adrp	x1, #-9269248
0xfffffff008708924: ldr	x1, [x1, #1024]
0xfffffff008708928: adrp	x3, #-20533248
0xfffffff00870892c: add	x3, x3, #38                     ; =38
0xfffffff008708930: mov	w2, #0
0xfffffff008708934: bl	#210644 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008708938: ldr	w8, [x19, #8828]
0xfffffff00870893c: cmp	w8, #1                          ; =1
0xfffffff008708940: b.ne	#36 ; -> 0xfffffff008708964 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe8
0xfffffff008708944: mov	w8, #9200
0xfffffff008708948: add	x8, x19, x8
0xfffffff00870894c: ldrb	w8, [x8]
0xfffffff008708950: tbz	w8, #0, #20 ; -> 0xfffffff008708964 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe8
0xfffffff008708954: ldr	w8, [x19, #9204]
0xfffffff008708958: cbz	w8, #12 ; -> 0xfffffff008708964 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe8
0xfffffff00870895c: sub	w0, w8, #1                      ; =1
0xfffffff008708960: b	#16 ; -> 0xfffffff008708970 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf4
0xfffffff008708964: mov	x0, x19
0xfffffff008708968: mov	x1, x20
0xfffffff00870896c: bl	#-1076 ; -> 0xfffffff008708538 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti
0xfffffff008708970: cmp	w0, #16                         ; =16
0xfffffff008708974: mov	w8, #16
0xfffffff008708978: csel	w21, w0, w8, lt
0xfffffff00870897c: mov	w0, #124
0xfffffff008708980: mov	w1, #8
0xfffffff008708984: bl	#-467208 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008708988: cbz	w0, #140 ; -> 0xfffffff008708a14 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x198
0xfffffff00870898c: mov	w0, #124
0xfffffff008708990: bl	#-467148 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008708994: mov	x23, x0
0xfffffff008708998: bl	#17076 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00870899c: mov	x22, x0
0xfffffff0087089a0: mov	w0, #8
0xfffffff0087089a4: bl	#-467112 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087089a8: cbz	w23, #48 ; -> 0xfffffff0087089d8 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x15c
0xfffffff0087089ac: stp	x20, x21, [sp, #40]
0xfffffff0087089b0: adrp	x8, #-20910080
0xfffffff0087089b4: add	x8, x8, #2269                   ; =2269
0xfffffff0087089b8: stp	x8, x19, [sp, #24]
0xfffffff0087089bc: str	x0, [sp, #16]
0xfffffff0087089c0: mov	w8, #124
0xfffffff0087089c4: adrp	x0, #-21024768
0xfffffff0087089c8: add	x0, x0, #3651                   ; =3651
0xfffffff0087089cc: stp	x22, x8, [sp]
0xfffffff0087089d0: bl	#210712 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087089d4: b	#64 ; -> 0xfffffff008708a14 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x198
0xfffffff0087089d8: stp	x20, x21, [sp, #40]
0xfffffff0087089dc: adrp	x8, #-20910080
0xfffffff0087089e0: add	x8, x8, #2269                   ; =2269
0xfffffff0087089e4: stp	x8, x19, [sp, #24]
0xfffffff0087089e8: mov	w8, #124
0xfffffff0087089ec: stp	x8, x0, [sp, #8]
0xfffffff0087089f0: str	x22, [sp]
0xfffffff0087089f4: adrp	x0, #-21483520
0xfffffff0087089f8: add	x0, x0, #2064                   ; =2064
0xfffffff0087089fc: adrp	x1, #-9269248
0xfffffff008708a00: ldr	x1, [x1, #1024]
0xfffffff008708a04: adrp	x3, #-20533248
0xfffffff008708a08: add	x3, x3, #69                     ; =69
0xfffffff008708a0c: mov	w2, #0
0xfffffff008708a10: bl	#210424 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008708a14: mov	x0, x21
0xfffffff008708a18: ldp	x29, x30, [sp, #112]
0xfffffff008708a1c: ldp	x20, x19, [sp, #96]
0xfffffff008708a20: ldp	x22, x21, [sp, #80]
0xfffffff008708a24: ldp	x24, x23, [sp, #64]
0xfffffff008708a28: add	sp, sp, #128                    ; =128
0xfffffff008708a2c: retab
0xfffffff008708a30: hint	#34
0xfffffff008708a34: pacibsp
0xfffffff008708a38: stp	x28, x27, [sp, #-96]!
0xfffffff008708a3c: stp	x26, x25, [sp, #16]
0xfffffff008708a40: stp	x24, x23, [sp, #32]
0xfffffff008708a44: stp	x22, x21, [sp, #48]
0xfffffff008708a48: stp	x20, x19, [sp, #64]
0xfffffff008708a4c: stp	x29, x30, [sp, #80]
0xfffffff008708a50: add	x29, sp, #80                    ; =80
0xfffffff008708a54: sub	sp, sp, #528                    ; =528
0xfffffff008708a58: mov	x19, x2
0xfffffff008708a5c: mov	x21, x1
0xfffffff008708a60: mov	x28, x0
0xfffffff008708a64: adrp	x8, #-9269248
0xfffffff008708a68: ldr	x8, [x8, #1016]
0xfffffff008708a6c: ldr	x8, [x8]
0xfffffff008708a70: stur	x8, [x29, #-104]
0xfffffff008708a74: mov	w8, #7044
0xfffffff008708a78: add	x23, x0, x8
0xfffffff008708a7c: mov	x0, x2
0xfffffff008708a80: mov	w1, #2064
0xfffffff008708a84: bl	#210372 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff008708a88: ldr	w9, [x28, #7036]
0xfffffff008708a8c: ldr	w8, [x28, #7040]
0xfffffff008708a90: stp	w9, w8, [sp, #212]
0xfffffff008708a94: ldr	x0, [x28, #56]
0xfffffff008708a98: bl	#93576 ; -> 0xfffffff00871f820 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3c8
0xfffffff008708a9c: str	w0, [sp, #112]
0xfffffff008708aa0: ldr	w8, [x28, #624]
0xfffffff008708aa4: mov	x24, x8
0xfffffff008708aa8: cmp	w8, #3                          ; =3
0xfffffff008708aac: b.eq	#108 ; -> 0xfffffff008708b18 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x29c
0xfffffff008708ab0: cmp	w24, #2                         ; =2
0xfffffff008708ab4: b.eq	#48 ; -> 0xfffffff008708ae4 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x268
0xfffffff008708ab8: cmp	w24, #1                         ; =1
0xfffffff008708abc: b.ne	#140 ; -> 0xfffffff008708b48 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x2cc
0xfffffff008708ac0: str	wzr, [sp, #180]
0xfffffff008708ac4: mov	w8, #11841
0xfffffff008708ac8: add	x8, x28, x8
0xfffffff008708acc: ldrsb	w9, [x8]
0xfffffff008708ad0: str	w9, [sp, #224]
0xfffffff008708ad4: ldrsb	w8, [x8, #1]
0xfffffff008708ad8: stp	wzr, w8, [sp, #116]
0xfffffff008708adc: ldr	w10, [x28, #11836]
0xfffffff008708ae0: b	#120 ; -> 0xfffffff008708b58 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x2dc
0xfffffff008708ae4: mov	w8, #25576
0xfffffff008708ae8: add	x8, x28, x8
0xfffffff008708aec: ldp	w9, w10, [x8, #44]
0xfffffff008708af0: add	w9, w9, #8                      ; =8
0xfffffff008708af4: str	w9, [sp, #224]
0xfffffff008708af8: add	w9, w10, #8                     ; =8
0xfffffff008708afc: stp	wzr, w9, [sp, #116]
0xfffffff008708b00: ldr	w10, [x8]
0xfffffff008708b04: ldr	w8, [x28, #3196]
0xfffffff008708b08: cmp	w8, #0                          ; =0
0xfffffff008708b0c: cset	w8, gt
0xfffffff008708b10: str	w8, [sp, #180]
0xfffffff008708b14: b	#68 ; -> 0xfffffff008708b58 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x2dc
0xfffffff008708b18: str	wzr, [sp, #180]
0xfffffff008708b1c: ldrsb	w11, [x23]
0xfffffff008708b20: ldr	w10, [x28, #8456]
0xfffffff008708b24: mov	w8, #8324
0xfffffff008708b28: add	x8, x28, x8
0xfffffff008708b2c: ldrb	w8, [x8]
0xfffffff008708b30: mov	w9, #54
0xfffffff008708b34: tst	w8, w9
0xfffffff008708b38: cset	w8, ne
0xfffffff008708b3c: stp	w8, w11, [sp, #116]
0xfffffff008708b40: str	w11, [sp, #224]
0xfffffff008708b44: b	#20 ; -> 0xfffffff008708b58 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x2dc
0xfffffff008708b48: str	wzr, [sp, #224]
0xfffffff008708b4c: stp	wzr, wzr, [sp, #116]
0xfffffff008708b50: str	wzr, [sp, #180]
0xfffffff008708b54: mov	w10, #-1
0xfffffff008708b58: ldr	w8, [x28, #616]
0xfffffff008708b5c: str	w8, [sp, #32]
0xfffffff008708b60: ldr	x25, [x28, #6976]
0xfffffff008708b64: ldr	w9, [x28, #8016]
0xfffffff008708b68: ldr	w8, [x28, #3140]
0xfffffff008708b6c: str	w8, [sp, #148]
0xfffffff008708b70: ldr	w8, [x28, #8240]
0xfffffff008708b74: str	w8, [sp, #220]
0xfffffff008708b78: ldr	w8, [x28, #3144]
0xfffffff008708b7c: stp	w8, w9, [sp, #172]
0xfffffff008708b80: ldr	w8, [x28, #8828]
0xfffffff008708b84: str	w8, [sp, #128]
0xfffffff008708b88: ldrb	w8, [x23, #2156]
0xfffffff008708b8c: tbz	w8, #0, #12 ; -> 0xfffffff008708b98 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x31c
0xfffffff008708b90: ldr	w8, [x28, #9204]
0xfffffff008708b94: b	#8 ; -> 0xfffffff008708b9c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x320
0xfffffff008708b98: mov	w8, #-1
0xfffffff008708b9c: str	w8, [sp, #124]
0xfffffff008708ba0: ldrb	w8, [x23, #1428]
0xfffffff008708ba4: str	w8, [sp, #84]
0xfffffff008708ba8: ldr	w8, [x28, #8324]
0xfffffff008708bac: str	w8, [sp, #60]
0xfffffff008708bb0: ldr	w26, [x28, #8448]
0xfffffff008708bb4: ldr	w8, [x28, #7024]
0xfffffff008708bb8: stp	w10, w8, [sp, #184]
0xfffffff008708bbc: ldr	w8, [x28, #620]
0xfffffff008708bc0: str	w8, [sp, #196]
0xfffffff008708bc4: ldr	w8, [x28, #8036]
0xfffffff008708bc8: str	w8, [sp, #228]
0xfffffff008708bcc: ldr	w9, [x28, #8040]
0xfffffff008708bd0: ldr	w8, [x28, #8048]
0xfffffff008708bd4: stp	w8, w9, [sp, #164]
0xfffffff008708bd8: and	x27, x25, #0x800
0xfffffff008708bdc: ldr	x0, [x28, #1512]
0xfffffff008708be0: bl	#-1647396 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff008708be4: ldr	w8, [x28, #7076]
0xfffffff008708be8: str	w8, [sp, #48]
0xfffffff008708bec: ldrb	w9, [x23, #1688]
0xfffffff008708bf0: ldr	w8, [x28, #8280]
0xfffffff008708bf4: ubfx	w8, w8, #8, #1
0xfffffff008708bf8: stp	w8, w0, [sp, #52]
0xfffffff008708bfc: ldrb	w8, [x23, #1429]
0xfffffff008708c00: str	w8, [sp, #136]
0xfffffff008708c04: ldr	w20, [x28, #7144]
0xfffffff008708c08: ldr	w8, [x28, #7080]
0xfffffff008708c0c: str	w8, [sp, #208]
0xfffffff008708c10: ldr	w8, [x28, #6984]
0xfffffff008708c14: ubfx	w8, w8, #1, #1
0xfffffff008708c18: str	w8, [sp, #192]
0xfffffff008708c1c: ldrb	w8, [x28, #1520]
0xfffffff008708c20: str	w8, [sp, #96]
0xfffffff008708c24: ldr	w8, [x21, #24]
0xfffffff008708c28: stp	w9, w8, [sp, #200]
0xfffffff008708c2c: cmp	w24, #3                         ; =3
0xfffffff008708c30: b.ne	#132 ; -> 0xfffffff008708cb4 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x438
0xfffffff008708c34: sub	x8, x29, #240                   ; =240
0xfffffff008708c38: ldr	w9, [x28, #7404]
0xfffffff008708c3c: ldr	w10, [x28, #7408]
0xfffffff008708c40: mul	w23, w10, w9
0xfffffff008708c44: str	xzr, [sp, #232]
0xfffffff008708c48: movi	v0.2d, #0000000000000000
0xfffffff008708c4c: stp	q0, q0, [x8, #96]
0xfffffff008708c50: stp	q0, q0, [x8, #64]
0xfffffff008708c54: stp	q0, q0, [x8, #32]
0xfffffff008708c58: stp	q0, q0, [x8]
0xfffffff008708c5c: stp	q0, q0, [sp, #336]
0xfffffff008708c60: stp	q0, q0, [sp, #304]
0xfffffff008708c64: stp	q0, q0, [sp, #272]
0xfffffff008708c68: stp	q0, q0, [sp, #240]
0xfffffff008708c6c: ldr	w0, [x21, #28]
0xfffffff008708c70: ldr	w3, [x28, #7036]
0xfffffff008708c74: ldr	w4, [x28, #7040]
0xfffffff008708c78: add	x8, sp, #240                    ; =240
0xfffffff008708c7c: str	x8, [sp]
0xfffffff008708c80: add	x5, sp, #236                    ; =236
0xfffffff008708c84: add	x6, sp, #232                    ; =232
0xfffffff008708c88: sub	x7, x29, #240                   ; =240
0xfffffff008708c8c: mov	w1, #0
0xfffffff008708c90: mov	w2, #0
0xfffffff008708c94: bl	#-1691012 ; -> 0xfffffff00856bf10 __ZN18AppleAVDUserClient28removeNalTrailingZerosAndEPBEiPhijPjS1_j.cold.7+0xc88
0xfffffff008708c98: cbnz	w0, #20 ; -> 0xfffffff008708cac __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0x430
0xfffffff008708c9c: ldp	w9, w8, [sp, #232]
0xfffffff008708ca0: mul	w8, w9, w8
0xfffffff008708ca4: cmp	w23, w8
0xfffffff008708ca8: csel	w23, w23, w8, gt
0xfffffff008708cac: cmp	w23, w20
0xfffffff008708cb0: csel	w20, w23, w20, gt
0xfffffff008708cb4: str	w20, [sp, #132]
0xfffffff008708cb8: cmp	x27, #0                         ; =0
0xfffffff008708cbc: cset	w8, ne
0xfffffff008708cc0: str	w8, [sp, #44]
0xfffffff008708cc4: cmp	w26, #0                         ; =0
0xfffffff008708cc8: cset	w8, ne
0xfffffff008708ccc: str	w8, [sp, #24]
0xfffffff008708cd0: ubfx	x8, x25, #9, #1
0xfffffff008708cd4: str	x8, [sp, #152]
0xfffffff008708cd8: ldr	w8, [x28, #7072]
0xfffffff008708cdc: str	w8, [sp, #88]
0xfffffff008708ce0: ldr	w1, [x21, #20]
0xfffffff008708ce4: mov	x0, x28
0xfffffff008708ce8: bl	#-1132 ; -> 0xfffffff00870887c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti
0xfffffff008708cec: str	w0, [sp, #108]
0xfffffff008708cf0: ldr	w8, [x28, #7020]
0xfffffff008708cf4: ands	w8, w8, #0x3c0
0xfffffff008708cf8: str	w8, [sp, #92]
0xfffffff008708cfc: cset	w22, ne
0xfffffff008708d00: ldr	w23, [x28, #8524]
0xfffffff008708d04: ldr	w10, [x28, #8376]
0xfffffff008708d08: ldr	w8, [x28, #8364]
0xfffffff008708d0c: ldr	x9, [x28, #6984]
0xfffffff008708d10: tst	x9, #0x2
0xfffffff008708d14: ccmp	w8, #0, #4, eq
0xfffffff008708d18: cset	w8, ne
0xfffffff008708d1c: stp	w8, w10, [sp, #76]
0xfffffff008708d20: ubfx	x8, x9, #9, #1
0xfffffff008708d24: str	x8, [sp, #64]
0xfffffff008708d28: ldr	w20, [x21, #20]
0xfffffff008708d2c: ldr	w21, [x28, #8324]
0xfffffff008708d30: and	w9, w21, #0x40
0xfffffff008708d34: str	w9, [sp, #28]
0xfffffff008708d38: cmp	w20, #0                         ; =0
0xfffffff008708d3c: str	w20, [sp, #144]
0xfffffff008708d40: mov	w8, #4
0xfffffff008708d44: csinc	w8, w8, wzr, ne
0xfffffff008708d48: stp	w23, w8, [sp, #100]
0xfffffff008708d4c: ldr	w0, [sp, #32]
0xfffffff008708d50: mov	x1, x24
0xfffffff008708d54: mov	w2, #0
0xfffffff008708d58: mov	w3, #1
0xfffffff008708d5c: bl	#-1446084 ; -> 0xfffffff0085a7c98 __ZN11AVE_BlkPool4FreeEm+0x4a4
0xfffffff008708d60: str	w0, [x19, #216]
0xfffffff008708d64: ldr	w26, [sp, #112]
0xfffffff008708d68: mov	x0, x26
0xfffffff008708d6c: mov	x1, x24
0xfffffff008708d70: ldp	w2, w3, [sp, #212]
0xfffffff008708d74: mov	x25, x2
0xfffffff008708d78: str	x27, [sp, #32]
0xfffffff008708d7c: mov	x27, x3
0xfffffff008708d80: bl	#-1446096 ; -> 0xfffffff0085a7cb0 __ZN11AVE_BlkPool4FreeEm+0x4bc
0xfffffff008708d84: str	w0, [x19, #220]
0xfffffff008708d88: ldp	w9, w4, [sp, #188]
0xfffffff008708d8c: ldr	w8, [sp, #228]
0xfffffff008708d90: stp	w8, w9, [sp, #8]
0xfffffff008708d94: stp	w23, w20, [sp]
0xfffffff008708d98: ldr	w0, [sp, #24]
0xfffffff008708d9c: ldr	w1, [sp, #148]
0xfffffff008708da0: ldp	w2, w20, [sp, #204]
0xfffffff008708da4: ldr	w3, [sp, #220]
0xfffffff008708da8: mov	x5, x20
0xfffffff008708dac: ldr	w6, [sp, #196]
0xfffffff008708db0: str	w22, [sp, #140]
0xfffffff008708db4: mov	x7, x22
0xfffffff008708db8: bl	#-1443788 ; -> 0xfffffff0085a85ec __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x66c
0xfffffff008708dbc: str	w0, [x19, #552]
0xfffffff008708dc0: mov	x0, x26
0xfffffff008708dc4: mov	x1, x24
0xfffffff008708dc8: mov	x2, x25
0xfffffff008708dcc: mov	x3, x27
0xfffffff008708dd0: bl	#-1443748 ; -> 0xfffffff0085a862c __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x6ac
0xfffffff008708dd4: str	w0, [x19, #556]
0xfffffff008708dd8: mov	x0, x20
0xfffffff008708ddc: bl	#-1443248 ; -> 0xfffffff0085a882c __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x8ac
0xfffffff008708de0: str	w0, [x19, #596]
0xfffffff008708de4: ubfx	w23, w21, #6, #1
0xfffffff008708de8: tst	w21, #0x600
0xfffffff008708dec: ldr	w8, [sp, #116]
0xfffffff008708df0: ldr	w9, [sp, #28]
0xfffffff008708df4: orr	w8, w8, w9, lsr #6
0xfffffff008708df8: csinc	w1, w8, wzr, eq
0xfffffff008708dfc: mov	x0, x26
0xfffffff008708e00: bl	#-1443244 ; -> 0xfffffff0085a8854 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x8d4
0xfffffff008708e04: str	w0, [x19, #600]
0xfffffff008708e08: mov	x0, x26
0xfffffff008708e0c: mov	x1, x24
0xfffffff008708e10: mov	x2, x25
0xfffffff008708e14: mov	x3, x27
0xfffffff008708e18: bl	#-1442840 ; -> 0xfffffff0085a8a00 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0xa80
0xfffffff008708e1c: str	w0, [x19, #604]
0xfffffff008708e20: mov	x0, x20
0xfffffff008708e24: bl	#-1443252 ; -> 0xfffffff0085a8870 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x8f0
0xfffffff008708e28: str	w0, [x19, #644]
0xfffffff008708e2c: mov	x0, x26
0xfffffff008708e30: mov	x1, x23
0xfffffff008708e34: bl	#-1443248 ; -> 0xfffffff0085a8884 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x904
0xfffffff008708e38: str	w0, [x19, #648]
0xfffffff008708e3c: mov	x0, x26
0xfffffff008708e40: mov	x1, x24
0xfffffff008708e44: mov	x2, x25
0xfffffff008708e48: mov	x3, x27
0xfffffff008708e4c: bl	#-1443244 ; -> 0xfffffff0085a88a0 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x920
0xfffffff008708e50: str	w0, [x19, #652]
0xfffffff008708e54: mov	w8, #4096
0xfffffff008708e58: ldr	x9, [sp, #32]
0xfffffff008708e5c: sub	x8, x8, x9
0xfffffff008708e60: str	x8, [x19, #336]
0xfffffff008708e64: ldp	w8, w3, [sp, #188]
0xfffffff008708e68: ldr	w21, [sp, #228]
0xfffffff008708e6c: stp	w21, w8, [sp, #4]
0xfffffff008708e70: ldp	w25, w22, [sp, #144]
0xfffffff008708e74: str	w25, [sp]
0xfffffff008708e78: mov	x0, x22
0xfffffff008708e7c: ldr	w1, [sp, #204]
0xfffffff008708e80: ldr	w2, [sp, #220]
0xfffffff008708e84: mov	x4, x20
0xfffffff008708e88: ldr	w23, [sp, #196]
0xfffffff008708e8c: mov	x5, x23
0xfffffff008708e90: ldr	w6, [sp, #140]
0xfffffff008708e94: ldr	w27, [sp, #100]
0xfffffff008708e98: mov	x7, x27
0xfffffff008708e9c: bl	#-1445848 ; -> 0xfffffff0085a7ec4 __ZN11AVE_BlkPool4FreeEm+0x6d0
0xfffffff008708ea0: str	w0, [x19, #360]
0xfffffff008708ea4: ldr	w8, [sp, #224]
0xfffffff008708ea8: ldr	w9, [sp, #120]
0xfffffff008708eac: cmp	w8, w9
0xfffffff008708eb0: csel	w6, w8, w9, gt
0xfffffff008708eb4: str	w6, [sp, #116]
0xfffffff008708eb8: ldp	w9, w8, [sp, #164]
0xfffffff008708ebc: stp	w8, w9, [sp, #12]
0xfffffff008708ec0: stp	w23, w21, [sp, #4]
0xfffffff008708ec4: mov	x20, x21
0xfffffff008708ec8: mov	x21, x23
0xfffffff008708ecc: ldr	x8, [sp, #152]
0xfffffff008708ed0: strb	w8, [sp, #1]
0xfffffff008708ed4: ldp	w8, w5, [sp, #180]
0xfffffff008708ed8: strb	w8, [sp]
0xfffffff008708edc: ldp	w0, w7, [sp, #172]
0xfffffff008708ee0: mov	x1, x26
0xfffffff008708ee4: mov	x2, x24
0xfffffff008708ee8: ldp	w3, w4, [sp, #212]
0xfffffff008708eec: bl	#-1445740 ; -> 0xfffffff0085a7f80 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii
0xfffffff008708ef0: str	w0, [x19, #364]
0xfffffff008708ef4: ldr	w23, [sp, #188]
0xfffffff008708ef8: stp	w20, w23, [sp, #8]
0xfffffff008708efc: mov	x26, x25
0xfffffff008708f00: stp	w27, w25, [sp]
0xfffffff008708f04: mov	x20, x27
0xfffffff008708f08: mov	w0, #1
0xfffffff008708f0c: mov	x1, x22
0xfffffff008708f10: ldp	w22, w25, [sp, #204]
0xfffffff008708f14: mov	x2, x22
0xfffffff008708f18: ldr	w3, [sp, #220]
0xfffffff008708f1c: str	w24, [sp, #20]
0xfffffff008708f20: ldr	w27, [sp, #192]
0xfffffff008708f24: mov	x4, x27
0xfffffff008708f28: mov	x5, x25
0xfffffff008708f2c: mov	x6, x21
0xfffffff008708f30: ldr	w21, [sp, #140]
0xfffffff008708f34: mov	x7, x21
0xfffffff008708f38: bl	#-1444444 ; -> 0xfffffff0085a84dc __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x55c
0xfffffff008708f3c: str	w0, [x19, #408]
0xfffffff008708f40: bl	#-1444360 ; -> 0xfffffff0085a8538 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x5b8
0xfffffff008708f44: str	w0, [x19, #412]
0xfffffff008708f48: ldr	w8, [sp, #228]
0xfffffff008708f4c: stp	w8, w23, [sp, #8]
0xfffffff008708f50: stp	w20, w26, [sp]
0xfffffff008708f54: mov	x23, x26
0xfffffff008708f58: mov	x0, x24
0xfffffff008708f5c: ldr	w20, [sp, #148]
0xfffffff008708f60: mov	x1, x20
0xfffffff008708f64: mov	x2, x22
0xfffffff008708f68: ldr	w3, [sp, #220]
0xfffffff008708f6c: mov	x4, x27
0xfffffff008708f70: mov	x26, x25
0xfffffff008708f74: mov	x5, x25
0xfffffff008708f78: ldr	w24, [sp, #196]
0xfffffff008708f7c: mov	x6, x24
0xfffffff008708f80: mov	x7, x21
0xfffffff008708f84: bl	#-1444416 ; -> 0xfffffff0085a8544 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x5c4
0xfffffff008708f88: str	w0, [x19, #456]
0xfffffff008708f8c: ldr	w0, [sp, #132]
0xfffffff008708f90: bl	#-1444372 ; -> 0xfffffff0085a857c __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x5fc
0xfffffff008708f94: str	w0, [x19, #460]
0xfffffff008708f98: ldr	w8, [sp, #188]
0xfffffff008708f9c: ldr	w25, [sp, #228]
0xfffffff008708fa0: stp	w25, w8, [sp, #8]
0xfffffff008708fa4: ldr	w8, [sp, #100]
0xfffffff008708fa8: stp	w8, w23, [sp]
0xfffffff008708fac: ldr	w0, [sp, #44]
0xfffffff008708fb0: mov	x1, x20
0xfffffff008708fb4: mov	x2, x22
0xfffffff008708fb8: ldr	w22, [sp, #112]
0xfffffff008708fbc: ldr	w3, [sp, #220]
0xfffffff008708fc0: mov	x4, x27
0xfffffff008708fc4: mov	x5, x26
0xfffffff008708fc8: mov	x27, x26
0xfffffff008708fcc: mov	x6, x24
0xfffffff008708fd0: mov	x7, x21
0xfffffff008708fd4: bl	#-1444416 ; -> 0xfffffff0085a8594 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x614
0xfffffff008708fd8: str	w0, [x19, #504]
0xfffffff008708fdc: ldp	w9, w8, [sp, #164]
0xfffffff008708fe0: stp	w8, w9, [sp, #12]
0xfffffff008708fe4: stp	w24, w25, [sp, #4]
0xfffffff008708fe8: ldr	x8, [sp, #152]
0xfffffff008708fec: strb	w8, [sp, #1]
0xfffffff008708ff0: ldp	w8, w23, [sp, #180]
0xfffffff008708ff4: strb	w8, [sp]
0xfffffff008708ff8: ldp	w0, w7, [sp, #172]
0xfffffff008708ffc: mov	x1, x22
0xfffffff008709000: ldr	w24, [sp, #20]
0xfffffff008709004: mov	x2, x24
0xfffffff008709008: ldp	w20, w21, [sp, #212]
0xfffffff00870900c: mov	x3, x20
0xfffffff008709010: mov	x4, x21
0xfffffff008709014: mov	x5, x23
0xfffffff008709018: ldr	w6, [sp, #116]
0xfffffff00870901c: bl	#-1444424 ; -> 0xfffffff0085a85d4 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x654
0xfffffff008709020: str	w0, [x19, #508]
0xfffffff008709024: ldr	x8, [x28, #7992]
0xfffffff008709028: ubfx	x1, x8, #18, #1
0xfffffff00870902c: ldr	w26, [sp, #128]
0xfffffff008709030: mov	x0, x26
0xfffffff008709034: bl	#-1442976 ; -> 0xfffffff0085a8b94 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0xc14
0xfffffff008709038: str	w0, [x19, #256]
0xfffffff00870903c: mov	x0, x27
0xfffffff008709040: bl	#-1443840 ; -> 0xfffffff0085a8840 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0x8c0
0xfffffff008709044: str	w0, [x19, #260]
0xfffffff008709048: ldp	w8, w9, [sp, #56]
0xfffffff00870904c: ubfx	w5, w9, #16, #1
0xfffffff008709050: ldr	w9, [sp, #48]
0xfffffff008709054: mul	w6, w9, w8
0xfffffff008709058: ldp	w25, w27, [sp, #104]
0xfffffff00870905c: ldr	w8, [sp, #52]
0xfffffff008709060: stp	w8, w25, [sp, #8]
0xfffffff008709064: ldr	w8, [sp, #200]
0xfffffff008709068: and	w3, w8, #0x1
0xfffffff00870906c: stp	w20, w21, [sp]
0xfffffff008709070: mov	x0, x27
0xfffffff008709074: mov	x1, x26
0xfffffff008709078: ldr	w2, [sp, #124]
0xfffffff00870907c: ldr	w4, [sp, #228]
0xfffffff008709080: mov	x7, x24
0xfffffff008709084: bl	#-1443028 ; -> 0xfffffff0085a8bb0 __Z26AVE_CalcBufSizeOfCodedDatai14_E_AVE_DevType14_E_AVE_EncTypeii12_E_ChromaFmtiibb14_E_AVE_EncMode13_E_AVE_RCModeii+0xc30
0xfffffff008709088: str	w0, [x19, #264]
0xfffffff00870908c: add	x8, x19, #272                   ; =272
0xfffffff008709090: str	x8, [sp]
0xfffffff008709094: ldr	w8, [sp, #136]
0xfffffff008709098: and	w7, w8, #0x1
0xfffffff00870909c: mov	x0, x22
0xfffffff0087090a0: mov	x1, x24
0xfffffff0087090a4: mov	x2, x20
0xfffffff0087090a8: mov	x3, x21
0xfffffff0087090ac: ldr	w4, [sp, #224]
0xfffffff0087090b0: ldr	w5, [sp, #120]
0xfffffff0087090b4: mov	x6, x23
0xfffffff0087090b8: bl	#-1442928 ; -> 0xfffffff0085a8c48 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi
0xfffffff0087090bc: str	w0, [x19, #268]
0xfffffff0087090c0: ldr	x8, [x28, #7992]
0xfffffff0087090c4: ubfx	x1, x8, #18, #1
0xfffffff0087090c8: mov	x0, x26
0xfffffff0087090cc: bl	#-1440956 ; -> 0xfffffff0085a9410 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0x7c8
0xfffffff0087090d0: str	w0, [x19, #688]
0xfffffff0087090d4: ldr	w28, [sp, #208]
0xfffffff0087090d8: mov	x0, x28
0xfffffff0087090dc: bl	#-1440944 ; -> 0xfffffff0085a942c __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0x7e4
0xfffffff0087090e0: str	w0, [x19, #692]
0xfffffff0087090e4: ldr	w8, [sp, #200]
0xfffffff0087090e8: and	w3, w8, #0x1
0xfffffff0087090ec: mov	x0, x27
0xfffffff0087090f0: mov	x1, x26
0xfffffff0087090f4: ldr	w23, [sp, #124]
0xfffffff0087090f8: mov	x2, x23
0xfffffff0087090fc: mov	x4, x25
0xfffffff008709100: bl	#-1440960 ; -> 0xfffffff0085a9440 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0x7f8
0xfffffff008709104: str	w0, [x19, #696]
0xfffffff008709108: mov	x0, x22
0xfffffff00870910c: mov	x1, x24
0xfffffff008709110: mov	x27, x20
0xfffffff008709114: mov	x2, x20
0xfffffff008709118: mov	x3, x21
0xfffffff00870911c: bl	#-1440952 ; -> 0xfffffff0085a9464 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0x81c
0xfffffff008709120: str	w0, [x19, #700]
0xfffffff008709124: ldr	w20, [sp, #84]
0xfffffff008709128: and	w3, w20, #0x1
0xfffffff00870912c: mov	x0, x22
0xfffffff008709130: mov	w1, #1
0xfffffff008709134: ldr	w25, [sp, #140]
0xfffffff008709138: mov	x2, x25
0xfffffff00870913c: bl	#-1439124 ; -> 0xfffffff0085a9ba8 __Z20AVE_CalcBufSizeOfLRB14_E_AVE_DevType15_E_AVE_WorkType14_E_AVE_EncTypeii12_E_ChromaFmtbiiPi+0x494
0xfffffff008709140: str	w0, [x19, #744]
0xfffffff008709144: and	w6, w20, #0x1
0xfffffff008709148: add	x7, x19, #752                   ; =752
0xfffffff00870914c: mov	x0, x22
0xfffffff008709150: mov	w1, #1
0xfffffff008709154: mov	x2, x27
0xfffffff008709158: mov	x3, x21
0xfffffff00870915c: mov	x26, x21
0xfffffff008709160: ldr	w21, [sp, #184]
0xfffffff008709164: mov	x4, x21
0xfffffff008709168: ldr	w20, [sp, #224]
0xfffffff00870916c: mov	x5, x20
0xfffffff008709170: bl	#-1439144 ; -> 0xfffffff0085a9bc8 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi
0xfffffff008709174: str	w0, [x19, #748]
0xfffffff008709178: mov	x0, x25
0xfffffff00870917c: bl	#-1440524 ; -> 0xfffffff0085a9670 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0xa28
0xfffffff008709180: str	w0, [x19, #780]
0xfffffff008709184: mov	x0, x28
0xfffffff008709188: bl	#-1440516 ; -> 0xfffffff0085a9684 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0xa3c
0xfffffff00870918c: str	w0, [x19, #788]
0xfffffff008709190: strb	wzr, [sp]
0xfffffff008709194: ldr	w8, [sp, #200]
0xfffffff008709198: and	w5, w8, #0x1
0xfffffff00870919c: mov	x0, x22
0xfffffff0087091a0: mov	w1, #1
0xfffffff0087091a4: ldp	w7, w2, [sp, #104]
0xfffffff0087091a8: ldr	w3, [sp, #128]
0xfffffff0087091ac: mov	x4, x23
0xfffffff0087091b0: mov	x6, x25
0xfffffff0087091b4: bl	#-1440540 ; -> 0xfffffff0085a9698 __Z20AVE_CalcBufSizeOfDPB14_E_AVE_DevType14_E_AVE_EncTypeiiii12_E_ChromaFmtbPi+0xa50
0xfffffff0087091b8: str	w0, [x19, #792]
0xfffffff0087091bc: add	x8, x19, #800                   ; =800
0xfffffff0087091c0: str	x8, [sp, #8]
0xfffffff0087091c4: mov	w8, #2
0xfffffff0087091c8: str	w8, [sp]
0xfffffff0087091cc: mov	x0, x22
0xfffffff0087091d0: mov	w1, #1
0xfffffff0087091d4: mov	x2, x24
0xfffffff0087091d8: mov	x3, x27
0xfffffff0087091dc: mov	x4, x26
0xfffffff0087091e0: mov	x5, x21
0xfffffff0087091e4: ldr	x28, [sp, #64]
0xfffffff0087091e8: mov	x6, x28
0xfffffff0087091ec: mov	x7, x20
0xfffffff0087091f0: bl	#-1440476 ; -> 0xfffffff0085a9714 __Z20AVE_CalcBufSizeOfLRB14_E_AVE_DevType15_E_AVE_WorkType14_E_AVE_EncTypeii12_E_ChromaFmtbiiPi
0xfffffff0087091f4: str	w0, [x19, #796]
0xfffffff0087091f8: mov	x0, x22
0xfffffff0087091fc: bl	#-1438700 ; -> 0xfffffff0085a9e10 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x248
0xfffffff008709200: str	w0, [x19, #840]
0xfffffff008709204: mov	x0, x22
0xfffffff008709208: mov	x1, x27
0xfffffff00870920c: bl	#-1438700 ; -> 0xfffffff0085a9e20 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x258
0xfffffff008709210: str	w0, [x19, #844]
0xfffffff008709214: ldr	w23, [sp, #144]
0xfffffff008709218: mov	x0, x23
0xfffffff00870921c: bl	#-1438692 ; -> 0xfffffff0085a9e38 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x270
0xfffffff008709220: str	w0, [x19, #872]
0xfffffff008709224: mov	x0, x25
0xfffffff008709228: bl	#-1438684 ; -> 0xfffffff0085a9e4c __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x284
0xfffffff00870922c: str	w0, [x19, #876]
0xfffffff008709230: mov	w0, #1
0xfffffff008709234: ldr	w1, [sp, #192]
0xfffffff008709238: ldr	w20, [sp, #76]
0xfffffff00870923c: mov	x2, x20
0xfffffff008709240: mov	w3, #0
0xfffffff008709244: bl	#-1438692 ; -> 0xfffffff0085a9e60 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x298
0xfffffff008709248: str	w0, [x19, #888]
0xfffffff00870924c: mov	w0, #1
0xfffffff008709250: mov	x1, x22
0xfffffff008709254: mov	x2, x24
0xfffffff008709258: mov	x3, x27
0xfffffff00870925c: mov	x4, x26
0xfffffff008709260: mov	x5, x28
0xfffffff008709264: bl	#-1438668 ; -> 0xfffffff0085a9e98 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x2d0
0xfffffff008709268: str	w0, [x19, #892]
0xfffffff00870926c: mov	x0, x23
0xfffffff008709270: bl	#-1437640 ; -> 0xfffffff0085aa2a8 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x6e0
0xfffffff008709274: str	w0, [x19, #920]
0xfffffff008709278: mov	x0, x25
0xfffffff00870927c: bl	#-1437632 ; -> 0xfffffff0085aa2bc __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x6f4
0xfffffff008709280: str	w0, [x19, #924]
0xfffffff008709284: mov	x0, x22
0xfffffff008709288: mov	w1, #1
0xfffffff00870928c: mov	x2, x20
0xfffffff008709290: mov	w3, #0
0xfffffff008709294: ldr	w4, [sp, #80]
0xfffffff008709298: bl	#-1437640 ; -> 0xfffffff0085aa2d0 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x708
0xfffffff00870929c: str	w0, [x19, #936]
0xfffffff0087092a0: mov	x0, x22
0xfffffff0087092a4: mov	w1, #1
0xfffffff0087092a8: mov	x2, x20
0xfffffff0087092ac: mov	x3, x27
0xfffffff0087092b0: mov	x4, x26
0xfffffff0087092b4: mov	x5, x28
0xfffffff0087092b8: bl	#-1437600 ; -> 0xfffffff0085aa318 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x750
0xfffffff0087092bc: str	w0, [x19, #940]
0xfffffff0087092c0: ldr	w20, [sp, #204]
0xfffffff0087092c4: mov	x0, x20
0xfffffff0087092c8: bl	#-1437152 ; -> 0xfffffff0085aa4e8 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x920
0xfffffff0087092cc: str	w0, [x19, #984]
0xfffffff0087092d0: mov	x0, x22
0xfffffff0087092d4: mov	x1, x24
0xfffffff0087092d8: mov	x2, x27
0xfffffff0087092dc: mov	x3, x26
0xfffffff0087092e0: bl	#-1437156 ; -> 0xfffffff0085aa4fc __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0x934
0xfffffff0087092e4: str	w0, [x19, #988]
0xfffffff0087092e8: mov	x0, x20
0xfffffff0087092ec: mov	x1, x25
0xfffffff0087092f0: bl	#-1436740 ; -> 0xfffffff0085aa6ac __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xae4
0xfffffff0087092f4: str	w0, [x19, #1656]
0xfffffff0087092f8: mov	x0, x22
0xfffffff0087092fc: mov	x1, x24
0xfffffff008709300: mov	x2, x27
0xfffffff008709304: mov	x3, x26
0xfffffff008709308: bl	#-1436748 ; -> 0xfffffff0085aa6bc __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xaf4
0xfffffff00870930c: str	w0, [x19, #1660]
0xfffffff008709310: mov	x0, x20
0xfffffff008709314: bl	#-1436388 ; -> 0xfffffff0085aa830 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xc68
0xfffffff008709318: str	w0, [x19, #1032]
0xfffffff00870931c: mov	x0, x24
0xfffffff008709320: mov	x1, x27
0xfffffff008709324: mov	x2, x26
0xfffffff008709328: bl	#-1436388 ; -> 0xfffffff0085aa844 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xc7c
0xfffffff00870932c: str	w0, [x19, #1036]
0xfffffff008709330: mov	x0, x20
0xfffffff008709334: bl	#-1436028 ; -> 0xfffffff0085aa9b8 __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xdf0
0xfffffff008709338: str	w0, [x19, #1080]
0xfffffff00870933c: mov	x0, x22
0xfffffff008709340: mov	x1, x24
0xfffffff008709344: mov	x2, x27
0xfffffff008709348: bl	#-1436028 ; -> 0xfffffff0085aa9cc __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xe04
0xfffffff00870934c: str	w0, [x19, #1084]
0xfffffff008709350: mov	x0, x22
0xfffffff008709354: mov	x1, x20
0xfffffff008709358: bl	#-1435612 ; -> 0xfffffff0085aab7c __Z26AVE_CalcBufSizeOfHSCOutput14_E_AVE_DevType15_E_AVE_WorkTypeii12_E_ChromaFmtibPi+0xfb4
0xfffffff00870935c: str	w0, [x19, #1128]
0xfffffff008709360: mov	x0, x24
0xfffffff008709364: mov	x1, x27
0xfffffff008709368: bl	#-1435588 ; -> 0xfffffff0085aaba4 __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei
0xfffffff00870936c: str	w0, [x19, #1132]
0xfffffff008709370: mov	x0, x22
0xfffffff008709374: mov	x1, x24
0xfffffff008709378: mov	x2, x20
0xfffffff00870937c: bl	#-1435244 ; -> 0xfffffff0085aad10 __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei+0x16c
0xfffffff008709380: str	w0, [x19, #1176]
0xfffffff008709384: mov	x0, x24
0xfffffff008709388: mov	x1, x27
0xfffffff00870938c: bl	#-1435232 ; -> 0xfffffff0085aad2c __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei+0x188
0xfffffff008709390: str	w0, [x19, #1180]
0xfffffff008709394: mov	x0, x22
0xfffffff008709398: mov	x1, x24
0xfffffff00870939c: mov	x2, x20
0xfffffff0087093a0: bl	#-1434892 ; -> 0xfffffff0085aae94 __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei+0x2f0
0xfffffff0087093a4: str	w0, [x19, #1224]
0xfffffff0087093a8: mov	x0, x24
0xfffffff0087093ac: mov	x1, x26
0xfffffff0087093b0: bl	#-1434880 ; -> 0xfffffff0085aaeb0 __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei+0x30c
0xfffffff0087093b4: str	w0, [x19, #1228]
0xfffffff0087093b8: mov	x0, x22
0xfffffff0087093bc: mov	x1, x24
0xfffffff0087093c0: mov	x2, x20
0xfffffff0087093c4: bl	#-1434552 ; -> 0xfffffff0085ab00c __Z34AVE_CalcBufSizeOfSrcNeighborFwData14_E_AVE_EncTypei+0x468
0xfffffff0087093c8: str	w0, [x19, #1272]
0xfffffff0087093cc: mov	x0, x24
0xfffffff0087093d0: mov	x1, x21
0xfffffff0087093d4: ldr	w23, [sp, #224]
0xfffffff0087093d8: mov	x2, x23
0xfffffff0087093dc: mov	x3, x26
0xfffffff0087093e0: bl	#-1434552 ; -> 0xfffffff0085ab028 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii
0xfffffff0087093e4: str	w0, [x19, #1276]
0xfffffff0087093e8: mov	x0, x22
0xfffffff0087093ec: bl	#-1434128 ; -> 0xfffffff0085ab1dc __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x1b4
0xfffffff0087093f0: str	w0, [x19, #1320]
0xfffffff0087093f4: ldp	w9, w8, [sp, #164]
0xfffffff0087093f8: stp	w8, w9, [sp, #12]
0xfffffff0087093fc: ldr	w9, [sp, #228]
0xfffffff008709400: ldr	w8, [sp, #196]
0xfffffff008709404: stp	w8, w9, [sp, #4]
0xfffffff008709408: ldr	x28, [sp, #152]
0xfffffff00870940c: strb	w28, [sp, #1]
0xfffffff008709410: ldp	w7, w8, [sp, #176]
0xfffffff008709414: strb	w8, [sp]
0xfffffff008709418: ldr	w0, [sp, #172]
0xfffffff00870941c: mov	x1, x22
0xfffffff008709420: mov	x2, x24
0xfffffff008709424: mov	x3, x27
0xfffffff008709428: mov	x4, x26
0xfffffff00870942c: mov	x5, x21
0xfffffff008709430: ldr	w6, [sp, #116]
0xfffffff008709434: bl	#-1434176 ; -> 0xfffffff0085ab1f4 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x1cc
0xfffffff008709438: str	w0, [x19, #1324]
0xfffffff00870943c: ldr	w25, [sp, #96]
0xfffffff008709440: and	w1, w25, #0x1
0xfffffff008709444: mov	x0, x20
0xfffffff008709448: ldr	w2, [sp, #144]
0xfffffff00870944c: bl	#-1434124 ; -> 0xfffffff0085ab240 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x218
0xfffffff008709450: str	w0, [x19, #1360]
0xfffffff008709454: ldr	w8, [sp, #200]
0xfffffff008709458: and	w3, w8, #0x1
0xfffffff00870945c: mov	x0, x22
0xfffffff008709460: mov	x1, x24
0xfffffff008709464: mov	x2, x20
0xfffffff008709468: bl	#-1434120 ; -> 0xfffffff0085ab260 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x238
0xfffffff00870946c: str	w0, [x19, #1368]
0xfffffff008709470: and	w7, w25, #0x1
0xfffffff008709474: mov	x0, x22
0xfffffff008709478: mov	x1, x24
0xfffffff00870947c: mov	x2, x27
0xfffffff008709480: mov	x3, x26
0xfffffff008709484: mov	x4, x21
0xfffffff008709488: mov	x5, x23
0xfffffff00870948c: mov	x6, x28
0xfffffff008709490: bl	#-1434104 ; -> 0xfffffff0085ab298 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x270
0xfffffff008709494: str	w0, [x19, #1376]
0xfffffff008709498: mov	x0, x24
0xfffffff00870949c: ldr	w1, [sp, #132]
0xfffffff0087094a0: mov	x2, x26
0xfffffff0087094a4: bl	#-1433612 ; -> 0xfffffff0085ab498 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x470
0xfffffff0087094a8: str	w0, [x19, #1380]
0xfffffff0087094ac: ldr	w8, [x19, #1376]
0xfffffff0087094b0: add	w8, w8, w0
0xfffffff0087094b4: str	w8, [x19, #1372]
0xfffffff0087094b8: mov	x0, x22
0xfffffff0087094bc: mov	x1, x24
0xfffffff0087094c0: mov	x2, x20
0xfffffff0087094c4: bl	#-1433304 ; -> 0xfffffff0085ab5ec __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x5c4
0xfffffff0087094c8: str	w0, [x19, #1416]
0xfffffff0087094cc: mov	x0, x24
0xfffffff0087094d0: bl	#-1433292 ; -> 0xfffffff0085ab604 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x5dc
0xfffffff0087094d4: str	w0, [x19, #1420]
0xfffffff0087094d8: mov	x0, x24
0xfffffff0087094dc: bl	#-1433284 ; -> 0xfffffff0085ab618 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x5f0
0xfffffff0087094e0: str	w0, [x19, #1464]
0xfffffff0087094e4: mov	x0, x24
0xfffffff0087094e8: bl	#-1433276 ; -> 0xfffffff0085ab62c __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x604
0xfffffff0087094ec: str	w0, [x19, #1468]
0xfffffff0087094f0: mov	x0, x20
0xfffffff0087094f4: bl	#-1433244 ; -> 0xfffffff0085ab658 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x630
0xfffffff0087094f8: str	w0, [x19, #1512]
0xfffffff0087094fc: adrp	x8, #47140864
0xfffffff008709500: add	x8, x8, #264                    ; =264
0xfffffff008709504: ldr	w0, [x8]
0xfffffff008709508: bl	#-1433256 ; -> 0xfffffff0085ab660 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x638
0xfffffff00870950c: str	w0, [x19, #1516]
0xfffffff008709510: mov	x0, x20
0xfffffff008709514: bl	#-1433244 ; -> 0xfffffff0085ab678 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x650
0xfffffff008709518: str	w0, [x19, #1560]
0xfffffff00870951c: mov	x0, x20
0xfffffff008709520: bl	#-1433240 ; -> 0xfffffff0085ab688 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x660
0xfffffff008709524: str	w0, [x19, #1564]
0xfffffff008709528: ldr	w8, [sp, #88]
0xfffffff00870952c: cmp	w8, #2                          ; =2
0xfffffff008709530: b.lt	#24 ; -> 0xfffffff008709548 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xccc
0xfffffff008709534: mov	x0, x20
0xfffffff008709538: bl	#-1433336 ; -> 0xfffffff0085ab640 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x618
0xfffffff00870953c: str	w0, [x19, #1608]
0xfffffff008709540: bl	#-1433336 ; -> 0xfffffff0085ab648 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x620
0xfffffff008709544: str	w0, [x19, #1612]
0xfffffff008709548: ldr	w8, [sp, #92]
0xfffffff00870954c: cmp	w8, #0                          ; =0
0xfffffff008709550: cset	w23, ne
0xfffffff008709554: mov	x0, x23
0xfffffff008709558: bl	#-1433284 ; -> 0xfffffff0085ab694 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x66c
0xfffffff00870955c: str	w0, [x19, #1696]
0xfffffff008709560: ldr	w0, [sp, #208]
0xfffffff008709564: bl	#-1433288 ; -> 0xfffffff0085ab69c __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x674
0xfffffff008709568: str	w0, [x19, #1700]
0xfffffff00870956c: mov	x0, x23
0xfffffff008709570: bl	#-1433280 ; -> 0xfffffff0085ab6b0 __Z37AVE_CalcBufSizeOfSrcNeighborLeftPixel14_E_AVE_EncType12_E_ChromaFmtii+0x688
0xfffffff008709574: str	w0, [x19, #1704]
0xfffffff008709578: ldr	w8, [sp, #136]
0xfffffff00870957c: and	w6, w8, #0x1
0xfffffff008709580: add	x7, x19, #1712                  ; =1712
0xfffffff008709584: mov	x0, x22
0xfffffff008709588: mov	x1, x23
0xfffffff00870958c: ldp	w2, w3, [sp, #212]
0xfffffff008709590: mov	w4, #10
0xfffffff008709594: mov	x5, x21
0xfffffff008709598: bl	#-1433300 ; -> 0xfffffff0085ab6c4 __Z27AVE_CalcBufSizeOfMCTFOutput14_E_AVE_DevTypebiii12_E_ChromaFmtbPi
0xfffffff00870959c: str	w0, [x19, #1708]
0xfffffff0087095a0: ldur	x8, [x29, #-104]
0xfffffff0087095a4: adrp	x9, #-9273344
0xfffffff0087095a8: ldr	x9, [x9, #1016]
0xfffffff0087095ac: ldr	x9, [x9]
0xfffffff0087095b0: cmp	x9, x8
0xfffffff0087095b4: b.ne	#40 ; -> 0xfffffff0087095dc __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xd60
0xfffffff0087095b8: mov	w0, #0
0xfffffff0087095bc: add	sp, sp, #528                    ; =528
0xfffffff0087095c0: ldp	x29, x30, [sp, #80]
0xfffffff0087095c4: ldp	x20, x19, [sp, #64]
0xfffffff0087095c8: ldp	x22, x21, [sp, #48]
0xfffffff0087095cc: ldp	x24, x23, [sp, #32]
0xfffffff0087095d0: ldp	x26, x25, [sp, #16]
0xfffffff0087095d4: ldp	x28, x27, [sp], #96
0xfffffff0087095d8: retab
0xfffffff0087095dc: bl	#207372 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
0xfffffff0087095e0: hint	#34
0xfffffff0087095e4: add	w8, w2, #15                     ; =15
0xfffffff0087095e8: sbfx	x8, x8, #4, #28
0xfffffff0087095ec: sxtw	x9, w3
0xfffffff0087095f0: sbfiz	x10, x1, #4, #32
0xfffffff0087095f4: add	x10, x10, #240                  ; =240
0xfffffff0087095f8: and	x10, x10, #0xffffffffffffff00
0xfffffff0087095fc: mul	x9, x10, x9
0xfffffff008709600: mul	x8, x9, x8
0xfffffff008709604: sxtw	x9, w0
0xfffffff008709608: mov	w0, #4
0xfffffff00870960c: lsl	x9, x9, #4
0xfffffff008709610: adrp	x10, #-21180416
0xfffffff008709614: add	x10, x10, #960                  ; =960
0xfffffff008709618: mov	w11, #36864
0xfffffff00870961c: movk	w11, #126, lsl #16
0xfffffff008709620: sub	w12, w0, #1                     ; =1
0xfffffff008709624: add	x12, x9, w12, uxtw #2
0xfffffff008709628: cmp	x12, w12, sxtw
0xfffffff00870962c: add	x13, x10, w12, sxtw
0xfffffff008709630: add	x16, x10, x12
0xfffffff008709634: movk	x16, #11181, lsl #48
0xfffffff008709638: csel	x13, x13, x16, eq
0xfffffff00870963c: ldrsw	x12, [x13]
0xfffffff008709640: smull	x12, w12, w11
0xfffffff008709644: cmp	x8, x12
0xfffffff008709648: b.ge	#12 ; -> 0xfffffff008709654 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xdd8
0xfffffff00870964c: subs	w0, w0, #1                      ; =1
0xfffffff008709650: b.ne	#-48 ; -> 0xfffffff008709620 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xda4
0xfffffff008709654: ret
0xfffffff008709658: hint	#34
0xfffffff00870965c: pacibsp
0xfffffff008709660: stp	x20, x19, [sp, #-32]!
0xfffffff008709664: stp	x29, x30, [sp, #16]
0xfffffff008709668: add	x29, sp, #16                    ; =16
0xfffffff00870966c: mov	x19, x0
0xfffffff008709670: ldr	x0, [x0, #56]
0xfffffff008709674: bl	#90600 ; -> 0xfffffff00871f85c __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x404
0xfffffff008709678: ldr	w9, [x19, #7080]
0xfffffff00870967c: ldrh	w8, [x19, #7020]
0xfffffff008709680: tst	w8, #0x3c0
0xfffffff008709684: csel	w8, w0, wzr, eq
0xfffffff008709688: ldr	w10, [x19, #7144]
0xfffffff00870968c: cmp	w10, #1                         ; =1
0xfffffff008709690: ldr	w10, [x19, #8364]
0xfffffff008709694: ccmp	w10, #0, #0, le
0xfffffff008709698: ldr	w10, [x19, #3568]
0xfffffff00870969c: ccmp	w10, #0, #0, le
0xfffffff0087096a0: csel	w8, wzr, w8, gt
0xfffffff0087096a4: ldr	w10, [x19, #620]
0xfffffff0087096a8: cmp	w10, #2                         ; =2
0xfffffff0087096ac: ldr	w10, [x19, #8036]
0xfffffff0087096b0: ccmp	w10, #20, #4, ne
0xfffffff0087096b4: csel	w11, wzr, w0, eq
0xfffffff0087096b8: cmp	w10, #4                         ; =4
0xfffffff0087096bc: ccmp	w10, #2, #4, ne
0xfffffff0087096c0: csel	w10, w11, wzr, ne
0xfffffff0087096c4: cmp	w9, #1                          ; =1
0xfffffff0087096c8: ldr	w9, [x19, #7072]
0xfffffff0087096cc: ccmp	w9, #1, #0, le
0xfffffff0087096d0: csel	w9, wzr, w10, gt
0xfffffff0087096d4: ldr	w10, [x19, #624]
0xfffffff0087096d8: cmp	w10, #2                         ; =2
0xfffffff0087096dc: b.ne	#16 ; -> 0xfffffff0087096ec __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe70
0xfffffff0087096e0: ldr	w10, [x19, #3572]
0xfffffff0087096e4: cmp	w10, #0                         ; =0
0xfffffff0087096e8: csel	w9, wzr, w9, gt
0xfffffff0087096ec: mov	w10, #8840
0xfffffff0087096f0: add	x10, x19, x10
0xfffffff0087096f4: ldrb	w10, [x10]
0xfffffff0087096f8: tbnz	w10, #0, #16 ; -> 0xfffffff008709708 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe8c
0xfffffff0087096fc: ldr	w10, [x19, #5688]
0xfffffff008709700: cmp	w10, #1                         ; =1
0xfffffff008709704: b.lt	#8 ; -> 0xfffffff00870970c __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xe90
0xfffffff008709708: mov	w9, #0
0xfffffff00870970c: ldr	w10, [x19, #9188]
0xfffffff008709710: cmp	w10, #1                         ; =1
0xfffffff008709714: csel	w9, wzr, w9, eq
0xfffffff008709718: mov	w10, #8024
0xfffffff00870971c: add	x10, x19, x10
0xfffffff008709720: ldrb	w10, [x10]
0xfffffff008709724: tst	w10, #0x10
0xfffffff008709728: csel	w9, w9, wzr, eq
0xfffffff00870972c: cmp	w0, #1                          ; =1
0xfffffff008709730: b.le	#16 ; -> 0xfffffff008709740 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xec4
0xfffffff008709734: ldr	w10, [x19, #8240]
0xfffffff008709738: cmp	w10, w0
0xfffffff00870973c: csel	w9, w9, wzr, lt
0xfffffff008709740: mov	w10, #7993
0xfffffff008709744: add	x10, x19, x10
0xfffffff008709748: ldrb	w10, [x10]
0xfffffff00870974c: tst	w10, #0x4
0xfffffff008709750: csel	w9, w9, wzr, eq
0xfffffff008709754: ldr	w10, [x19, #8016]
0xfffffff008709758: cmp	w10, #1                         ; =1
0xfffffff00870975c: b.lt	#56 ; -> 0xfffffff008709794 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf18
0xfffffff008709760: ldr	w12, [x19, #8876]
0xfffffff008709764: cmp	w12, #1                         ; =1
0xfffffff008709768: b.lt	#44 ; -> 0xfffffff008709794 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf18
0xfffffff00870976c: udiv	w11, w10, w12
0xfffffff008709770: msub	w10, w11, w12, w10
0xfffffff008709774: cbz	w10, #12 ; -> 0xfffffff008709780 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf04
0xfffffff008709778: mov	w9, #0
0xfffffff00870977c: b	#24 ; -> 0xfffffff008709794 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf18
0xfffffff008709780: cbz	w8, #20 ; -> 0xfffffff008709794 __Z23AVE_Work_Enc_CalcRefNumP13_S_AVE_Clienti+0xf18
0xfffffff008709784: sdiv	w10, w8, w11
0xfffffff008709788: msub	w10, w10, w11, w8
0xfffffff00870978c: cmp	w10, #0                         ; =0
0xfffffff008709790: csel	w8, w8, wzr, eq
0xfffffff008709794: cmp	w8, w9
0xfffffff008709798: csel	w0, w8, w9, lt
0xfffffff00870979c: ldp	x29, x30, [sp, #16]
0xfffffff0087097a0: ldp	x20, x19, [sp], #32
0xfffffff0087097a4: retab
