00000000fffffff008708538 <__Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti>:
fffffff008708538: hint	#34
fffffff00870853c: pacibsp
fffffff008708540: sub	sp, sp, #128                    ; =128
fffffff008708544: stp	x24, x23, [sp, #64]
fffffff008708548: stp	x22, x21, [sp, #80]
fffffff00870854c: stp	x20, x19, [sp, #96]
fffffff008708550: stp	x29, x30, [sp, #112]
fffffff008708554: add	x29, sp, #112                   ; =112
fffffff008708558: mov	x20, x1
fffffff00870855c: mov	x19, x0
fffffff008708560: mov	w0, #124
fffffff008708564: mov	w1, #8
fffffff008708568: bl	#-466156	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff00870856c: cbz	w0, #136	 ; -> 0xfffffff0087085f4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0xbc
fffffff008708570: mov	w0, #124
fffffff008708574: bl	#-466096	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008708578: mov	x22, x0
fffffff00870857c: bl	#18128	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008708580: mov	x21, x0
fffffff008708584: mov	w0, #8
fffffff008708588: bl	#-466060	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff00870858c: cbz	w22, #44	 ; -> 0xfffffff0087085b8 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x80
fffffff008708590: stp	x19, x20, [sp, #32]
fffffff008708594: adrp	x8, #-20910080
fffffff008708598: add	x8, x8, #2241                   ; =2241
fffffff00870859c: stp	x0, x8, [sp, #16]
fffffff0087085a0: mov	w8, #124
fffffff0087085a4: stp	x21, x8, [sp]
fffffff0087085a8: adrp	x0, #-21024768
fffffff0087085ac: add	x0, x0, #3464                   ; =3464
fffffff0087085b0: bl	#211768	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0087085b4: b	#64	 ; -> 0xfffffff0087085f4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0xbc
fffffff0087085b8: mov	x8, x20
fffffff0087085bc: stp	x19, x8, [sp, #32]
fffffff0087085c0: adrp	x8, #-20910080
fffffff0087085c4: add	x8, x8, #2241                   ; =2241
fffffff0087085c8: stp	x0, x8, [sp, #16]
fffffff0087085cc: mov	w8, #124
fffffff0087085d0: stp	x21, x8, [sp]
fffffff0087085d4: adrp	x0, #-21483520
fffffff0087085d8: add	x0, x0, #2064                   ; =2064
fffffff0087085dc: adrp	x1, #-9269248
fffffff0087085e0: ldr	x1, [x1, #1024]
fffffff0087085e4: adrp	x3, #-20537344
fffffff0087085e8: add	x3, x3, #4070                   ; =4070
fffffff0087085ec: mov	w2, #0
fffffff0087085f0: bl	#211480	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0087085f4: cmp	w20, #1                         ; =1
fffffff0087085f8: b.ne	#236	 ; -> 0xfffffff0087086e4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1ac
fffffff0087085fc: ldr	x0, [x19, #56]
fffffff008708600: bl	#94752	 ; -> 0xfffffff00871f820 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3c8
fffffff008708604: mov	x21, x0
fffffff008708608: ldr	w8, [x19, #624]
fffffff00870860c: cmp	w8, #1                          ; =1
fffffff008708610: mov	w8, #25576
fffffff008708614: mov	w9, #11836
fffffff008708618: csel	x8, x9, x8, eq
fffffff00870861c: ldr	w22, [x19, x8]
fffffff008708620: ldr	x0, [x19, #1512]
fffffff008708624: bl	#-1645928	 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
fffffff008708628: cmp	w0, #1                          ; =1
fffffff00870862c: mov	w8, #10
fffffff008708630: csel	w8, wzr, w8, eq
fffffff008708634: ldr	w9, [x19, #7036]
fffffff008708638: ldr	w10, [x19, #7040]
fffffff00870863c: mul	w9, w10, w9
fffffff008708640: mov	w10, #16777216
fffffff008708644: cmp	w9, w10
fffffff008708648: ccmp	w21, #10, #0, gt
fffffff00870864c: ccmp	w22, #3, #0, eq
fffffff008708650: mov	w9, #8
fffffff008708654: csel	w0, w9, w8, eq
fffffff008708658: ldr	w8, [x19, #8364]
fffffff00870865c: cmp	w8, #1                          ; =1
fffffff008708660: b.lt	#28	 ; -> 0xfffffff00870867c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x144
fffffff008708664: ldr	w8, [x19, #8240]
fffffff008708668: cmp	w0, #4                          ; =4
fffffff00870866c: mov	w10, #4
fffffff008708670: csel	w9, w0, w10, gt
fffffff008708674: cmp	w8, #3                          ; =3
fffffff008708678: csinc	w0, w9, w0, eq
fffffff00870867c: cmp	w0, #15                         ; =15
fffffff008708680: mov	w8, #15
fffffff008708684: csel	w21, w0, w8, lt
fffffff008708688: mov	w0, #124
fffffff00870868c: mov	w1, #8
fffffff008708690: bl	#-466452	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008708694: cbz	w0, #196	 ; -> 0xfffffff008708758 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x220
fffffff008708698: mov	w0, #124
fffffff00870869c: bl	#-466392	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0087086a0: mov	x23, x0
fffffff0087086a4: bl	#17832	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0087086a8: mov	x22, x0
fffffff0087086ac: mov	w0, #8
fffffff0087086b0: bl	#-466356	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0087086b4: cbz	w23, #104	 ; -> 0xfffffff00870871c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1e4
fffffff0087086b8: stp	x20, x21, [sp, #40]
fffffff0087086bc: adrp	x8, #-20910080
fffffff0087086c0: add	x8, x8, #2241                   ; =2241
fffffff0087086c4: stp	x8, x19, [sp, #24]
fffffff0087086c8: str	x0, [sp, #16]
fffffff0087086cc: mov	w8, #124
fffffff0087086d0: adrp	x0, #-21024768
fffffff0087086d4: add	x0, x0, #3651                   ; =3651
fffffff0087086d8: stp	x22, x8, [sp]
fffffff0087086dc: bl	#211468	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0087086e0: b	#120	 ; -> 0xfffffff008708758 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x220
fffffff0087086e4: ldr	x0, [x19, #1512]
fffffff0087086e8: bl	#-1646124	 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
fffffff0087086ec: cmp	w0, #1                          ; =1
fffffff0087086f0: b.ne	#24	 ; -> 0xfffffff008708708 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1d0
fffffff0087086f4: ldr	w8, [x19, #7076]
fffffff0087086f8: cmp	w8, #1                          ; =1
fffffff0087086fc: b.ne	#12	 ; -> 0xfffffff008708708 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1d0
fffffff008708700: mov	w0, #0
fffffff008708704: b	#-172	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff008708708: ldr	w9, [x19, #8240]
fffffff00870870c: cmp	w9, #1                          ; =1
fffffff008708710: b.lt	#100	 ; -> 0xfffffff008708774 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x23c
fffffff008708714: mov	w0, #2
fffffff008708718: b	#116	 ; -> 0xfffffff00870878c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x254
fffffff00870871c: stp	x20, x21, [sp, #40]
fffffff008708720: adrp	x8, #-20910080
fffffff008708724: add	x8, x8, #2241                   ; =2241
fffffff008708728: stp	x8, x19, [sp, #24]
fffffff00870872c: mov	w8, #124
fffffff008708730: stp	x8, x0, [sp, #8]
fffffff008708734: str	x22, [sp]
fffffff008708738: adrp	x0, #-21483520
fffffff00870873c: add	x0, x0, #2064                   ; =2064
fffffff008708740: adrp	x1, #-9269248
fffffff008708744: ldr	x1, [x1, #1024]
fffffff008708748: adrp	x3, #-20533248
fffffff00870874c: add	x3, x3, #5                      ; =5
fffffff008708750: mov	w2, #0
fffffff008708754: bl	#211124	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008708758: mov	x0, x21
fffffff00870875c: ldp	x29, x30, [sp, #112]
fffffff008708760: ldp	x20, x19, [sp, #96]
fffffff008708764: ldp	x22, x21, [sp, #80]
fffffff008708768: ldp	x24, x23, [sp, #64]
fffffff00870876c: add	sp, sp, #128                    ; =128
fffffff008708770: retab
fffffff008708774: mov	w8, #8024
fffffff008708778: add	x8, x19, x8
fffffff00870877c: ldrb	w8, [x8]
fffffff008708780: tst	w8, #0x40
fffffff008708784: mov	w8, #1
fffffff008708788: cinc	w0, w8, ne
fffffff00870878c: ldr	w8, [x19, #8828]
fffffff008708790: ldr	w10, [x19, #8272]
fffffff008708794: cmp	w10, #1                         ; =1
fffffff008708798: b.gt	#24	 ; -> 0xfffffff0087087b0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x278
fffffff00870879c: cmp	w9, #3                          ; =3
fffffff0087087a0: b.lt	#48	 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
fffffff0087087a4: ldr	w10, [x19, #8244]
fffffff0087087a8: cmp	w10, #3                         ; =3
fffffff0087087ac: b.lt	#36	 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
fffffff0087087b0: ldr	w10, [x19, #8876]
fffffff0087087b4: cbz	w10, #16	 ; -> 0xfffffff0087087c4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x28c
fffffff0087087b8: cbz	w9, #20	 ; -> 0xfffffff0087087cc __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x294
fffffff0087087bc: mov	w0, #4
fffffff0087087c0: b	#16	 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
fffffff0087087c4: cmp	w9, #3                          ; =3
fffffff0087087c8: b.eq	#-12	 ; -> 0xfffffff0087087bc __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x284
fffffff0087087cc: mov	w0, #3
fffffff0087087d0: cmp	w8, #19                         ; =19
fffffff0087087d4: b.gt	#36	 ; -> 0xfffffff0087087f8 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2c0
fffffff0087087d8: cbz	w8, #48	 ; -> 0xfffffff008708808 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2d0
fffffff0087087dc: cmp	w8, #1                          ; =1
fffffff0087087e0: b.ne	#-392	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff0087087e4: ldr	w8, [x19, #8740]
fffffff0087087e8: cmp	w8, #7                          ; =7
fffffff0087087ec: b.ne	#52	 ; -> 0xfffffff008708820 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2e8
fffffff0087087f0: mov	w0, #15
fffffff0087087f4: b	#-412	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff0087087f8: cmp	w8, #20                         ; =20
fffffff0087087fc: b.eq	#12	 ; -> 0xfffffff008708808 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2d0
fffffff008708800: cmp	w8, #37                         ; =37
fffffff008708804: b.ne	#-428	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff008708808: ldr	w8, [x19, #8292]
fffffff00870880c: cmp	w8, #1                          ; =1
fffffff008708810: b.le	#-440	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff008708814: ldr	w8, [x19, #8312]
fffffff008708818: add	w0, w8, w0
fffffff00870881c: b	#-452	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
fffffff008708820: mov	w8, #9200
fffffff008708824: add	x21, x19, x8
fffffff008708828: ldr	w8, [x19, #624]
fffffff00870882c: ldr	w0, [x19, #7036]
fffffff008708830: ldr	w1, [x19, #7040]
fffffff008708834: cmp	w8, #1                          ; =1
fffffff008708838: b.ne	#16	 ; -> 0xfffffff008708848 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x310
fffffff00870883c: ldr	w2, [x19, #11828]
fffffff008708840: bl	#-1522316	 ; -> 0xfffffff008594db4 __Z18AVC_CalcMaxDpbSizeii12_E_AVC_Level
fffffff008708844: b	#24	 ; -> 0xfffffff00870885c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x324
fffffff008708848: mov	w8, #25152
fffffff00870884c: add	x8, x19, x8
fffffff008708850: ldr	w2, [x8]
fffffff008708854: ldr	w3, [x8, #52]
fffffff008708858: bl	#171348	 ; -> 0xfffffff0087325ac __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level
fffffff00870885c: mov	x2, x0
fffffff008708860: ldr	w1, [x19, #9204]
fffffff008708864: ldr	w8, [x19, #8280]
fffffff008708868: ubfx	w3, w8, #1, #1
fffffff00870886c: ldrb	w8, [x21]
fffffff008708870: and	w0, w8, #0x1
fffffff008708874: bl	#-1535992	 ; -> 0xfffffff00859187c __ZN7AVE_DRC10calcRefNumEbjjb
fffffff008708878: b	#-544	 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120

