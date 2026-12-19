0xfffffff0086da768: hint	#34
0xfffffff0086da76c: pacibsp
0xfffffff0086da770: stp	x20, x19, [sp, #-32]!
0xfffffff0086da774: stp	x29, x30, [sp, #16]
0xfffffff0086da778: add	x29, sp, #16                    ; =16
0xfffffff0086da77c: mov	x19, x0
0xfffffff0086da780: stp	x1, x2, [x0]
0xfffffff0086da784: str	xzr, [x0, #16]
0xfffffff0086da788: add	x0, x0, #24                     ; =24
0xfffffff0086da78c: mov	w1, #4096
0xfffffff0086da790: bl	#618024 ; -> 0xfffffff0087715b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0086da794: mov	x0, x19
0xfffffff0086da798: ldp	x29, x30, [sp, #16]
0xfffffff0086da79c: ldp	x20, x19, [sp], #32
0xfffffff0086da7a0: retab
0xfffffff0086da7a4: hint	#34
0xfffffff0086da7a8: tbnz	w4, #0, #256 ; -> 0xfffffff0086da8a8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086da7ac: ldr	w8, [x1, #48]
0xfffffff0086da7b0: cmp	w8, #2                          ; =2
0xfffffff0086da7b4: b.lt	#108 ; -> 0xfffffff0086da820 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x478
0xfffffff0086da7b8: ldr	w9, [x1, #16]
0xfffffff0086da7bc: cmp	w9, #0                          ; =0
0xfffffff0086da7c0: mov	w9, #2
0xfffffff0086da7c4: csel	w9, wzr, w9, eq
0xfffffff0086da7c8: ldr	x10, [x0]
0xfffffff0086da7cc: add	x11, x10, #3900                 ; =3900
0xfffffff0086da7d0: sbfiz	x8, x8, #2, #32
0xfffffff0086da7d4: sub	x8, x8, #4                      ; =4
0xfffffff0086da7d8: cmp	x8, w8, sxtw
0xfffffff0086da7dc: add	x12, x11, w8, sxtw
0xfffffff0086da7e0: add	x16, x11, x8
0xfffffff0086da7e4: movk	x16, #11181, lsl #48
0xfffffff0086da7e8: csel	x12, x12, x16, eq
0xfffffff0086da7ec: str	w9, [x12]
0xfffffff0086da7f0: add	x8, x10, #3872                  ; =3872
0xfffffff0086da7f4: ldrsw	x9, [x1, #48]
0xfffffff0086da7f8: lsl	x9, x9, #2
0xfffffff0086da7fc: sub	x9, x9, #4                      ; =4
0xfffffff0086da800: cmp	x9, w9, sxtw
0xfffffff0086da804: add	x10, x8, w9, sxtw
0xfffffff0086da808: add	x16, x8, x9
0xfffffff0086da80c: movk	x16, #11181, lsl #48
0xfffffff0086da810: csel	x10, x10, x16, eq
0xfffffff0086da814: mov	w8, #4
0xfffffff0086da818: str	w8, [x10]
0xfffffff0086da81c: b	#140 ; -> 0xfffffff0086da8a8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086da820: ldr	w9, [x1, #20]
0xfffffff0086da824: cmp	w9, #2                          ; =2
0xfffffff0086da828: b.le	#24 ; -> 0xfffffff0086da840 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x498
0xfffffff0086da82c: ldr	w9, [x1, #16]
0xfffffff0086da830: cmp	w9, #3                          ; =3
0xfffffff0086da834: b.lt	#12 ; -> 0xfffffff0086da840 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x498
0xfffffff0086da838: mov	w9, #2
0xfffffff0086da83c: b	#-116 ; -> 0xfffffff0086da7c8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x420
0xfffffff0086da840: ldrb	w8, [x1, #1]
0xfffffff0086da844: tbnz	w8, #2, #28 ; -> 0xfffffff0086da860 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4b8
0xfffffff0086da848: cmp	w2, #1                          ; =1
0xfffffff0086da84c: b.ne	#52 ; -> 0xfffffff0086da880 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4d8
0xfffffff0086da850: cmp	w3, #1                          ; =1
0xfffffff0086da854: b.ne	#44 ; -> 0xfffffff0086da880 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4d8
0xfffffff0086da858: mov	w8, #0
0xfffffff0086da85c: b	#48 ; -> 0xfffffff0086da88c __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4e4
0xfffffff0086da860: ldr	w9, [x1, #16]
0xfffffff0086da864: ldr	x8, [x0]
0xfffffff0086da868: cmp	w9, #4                          ; =4
0xfffffff0086da86c: b.eq	#44 ; -> 0xfffffff0086da898 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4f0
0xfffffff0086da870: cmp	w9, #3                          ; =3
0xfffffff0086da874: b.ne	#44 ; -> 0xfffffff0086da8a0 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4f8
0xfffffff0086da878: mov	w9, #2
0xfffffff0086da87c: b	#40 ; -> 0xfffffff0086da8a4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4fc
0xfffffff0086da880: ldr	w8, [x1, #16]
0xfffffff0086da884: cmp	w8, #0                          ; =0
0xfffffff0086da888: cset	w8, ne
0xfffffff0086da88c: ldr	x9, [x0]
0xfffffff0086da890: str	w8, [x9, #3900]
0xfffffff0086da894: b	#20 ; -> 0xfffffff0086da8a8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086da898: mov	w9, #3
0xfffffff0086da89c: b	#8 ; -> 0xfffffff0086da8a4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4fc
0xfffffff0086da8a0: mov	w9, #1
0xfffffff0086da8a4: str	w9, [x8, #3900]
0xfffffff0086da8a8: mov	w0, #0
0xfffffff0086da8ac: ret
