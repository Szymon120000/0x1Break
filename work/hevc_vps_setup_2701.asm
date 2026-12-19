0xfffffff0086a54b4: hint	#34
0xfffffff0086a54b8: tbnz	w4, #0, #256 ; -> 0xfffffff0086a55b8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086a54bc: ldr	w8, [x1, #48]
0xfffffff0086a54c0: cmp	w8, #2                          ; =2
0xfffffff0086a54c4: b.lt	#108 ; -> 0xfffffff0086a5530 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x478
0xfffffff0086a54c8: ldr	w9, [x1, #16]
0xfffffff0086a54cc: cmp	w9, #0                          ; =0
0xfffffff0086a54d0: mov	w9, #2
0xfffffff0086a54d4: csel	w9, wzr, w9, eq
0xfffffff0086a54d8: ldr	x10, [x0]
0xfffffff0086a54dc: add	x11, x10, #3900                 ; =3900
0xfffffff0086a54e0: sbfiz	x8, x8, #2, #32
0xfffffff0086a54e4: sub	x8, x8, #4                      ; =4
0xfffffff0086a54e8: cmp	x8, w8, sxtw
0xfffffff0086a54ec: add	x12, x11, w8, sxtw
0xfffffff0086a54f0: add	x16, x11, x8
0xfffffff0086a54f4: movk	x16, #11181, lsl #48
0xfffffff0086a54f8: csel	x12, x12, x16, eq
0xfffffff0086a54fc: str	w9, [x12]
0xfffffff0086a5500: add	x8, x10, #3872                  ; =3872
0xfffffff0086a5504: ldrsw	x9, [x1, #48]
0xfffffff0086a5508: lsl	x9, x9, #2
0xfffffff0086a550c: sub	x9, x9, #4                      ; =4
0xfffffff0086a5510: cmp	x9, w9, sxtw
0xfffffff0086a5514: add	x10, x8, w9, sxtw
0xfffffff0086a5518: add	x16, x8, x9
0xfffffff0086a551c: movk	x16, #11181, lsl #48
0xfffffff0086a5520: csel	x10, x10, x16, eq
0xfffffff0086a5524: mov	w8, #4
0xfffffff0086a5528: str	w8, [x10]
0xfffffff0086a552c: b	#140 ; -> 0xfffffff0086a55b8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086a5530: ldr	w9, [x1, #20]
0xfffffff0086a5534: cmp	w9, #2                          ; =2
0xfffffff0086a5538: b.le	#24 ; -> 0xfffffff0086a5550 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x498
0xfffffff0086a553c: ldr	w9, [x1, #16]
0xfffffff0086a5540: cmp	w9, #3                          ; =3
0xfffffff0086a5544: b.lt	#12 ; -> 0xfffffff0086a5550 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x498
0xfffffff0086a5548: mov	w9, #2
0xfffffff0086a554c: b	#-116 ; -> 0xfffffff0086a54d8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x420
0xfffffff0086a5550: ldrb	w8, [x1, #1]
0xfffffff0086a5554: tbnz	w8, #2, #28 ; -> 0xfffffff0086a5570 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4b8
0xfffffff0086a5558: cmp	w2, #1                          ; =1
0xfffffff0086a555c: b.ne	#52 ; -> 0xfffffff0086a5590 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4d8
0xfffffff0086a5560: cmp	w3, #1                          ; =1
0xfffffff0086a5564: b.ne	#44 ; -> 0xfffffff0086a5590 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4d8
0xfffffff0086a5568: mov	w8, #0
0xfffffff0086a556c: b	#48 ; -> 0xfffffff0086a559c __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4e4
0xfffffff0086a5570: ldr	w9, [x1, #16]
0xfffffff0086a5574: ldr	x8, [x0]
0xfffffff0086a5578: cmp	w9, #4                          ; =4
0xfffffff0086a557c: b.eq	#44 ; -> 0xfffffff0086a55a8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4f0
0xfffffff0086a5580: cmp	w9, #3                          ; =3
0xfffffff0086a5584: b.ne	#44 ; -> 0xfffffff0086a55b0 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4f8
0xfffffff0086a5588: mov	w9, #2
0xfffffff0086a558c: b	#40 ; -> 0xfffffff0086a55b4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4fc
0xfffffff0086a5590: ldr	w8, [x1, #16]
0xfffffff0086a5594: cmp	w8, #0                          ; =0
0xfffffff0086a5598: cset	w8, ne
0xfffffff0086a559c: ldr	x9, [x0]
0xfffffff0086a55a0: str	w8, [x9, #3900]
0xfffffff0086a55a4: b	#20 ; -> 0xfffffff0086a55b8 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x500
0xfffffff0086a55a8: mov	w9, #3
0xfffffff0086a55ac: b	#8 ; -> 0xfffffff0086a55b4 __Z26AVE_Client_GGM_Check_ResetP13_S_AVE_ClientP16_S_AVE_FrameInfo+0x4fc
0xfffffff0086a55b0: mov	w9, #1
0xfffffff0086a55b4: str	w9, [x8, #3900]
0xfffffff0086a55b8: mov	w0, #0
0xfffffff0086a55bc: ret
