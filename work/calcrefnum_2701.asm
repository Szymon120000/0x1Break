0xfffffff008708538: hint	#34
0xfffffff00870853c: pacibsp
0xfffffff008708540: sub	sp, sp, #128                    ; =128
0xfffffff008708544: stp	x24, x23, [sp, #64]
0xfffffff008708548: stp	x22, x21, [sp, #80]
0xfffffff00870854c: stp	x20, x19, [sp, #96]
0xfffffff008708550: stp	x29, x30, [sp, #112]
0xfffffff008708554: add	x29, sp, #112                   ; =112
0xfffffff008708558: mov	x20, x1
0xfffffff00870855c: mov	x19, x0
0xfffffff008708560: mov	w0, #124
0xfffffff008708564: mov	w1, #8
0xfffffff008708568: bl	#-466156 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00870856c: cbz	w0, #136 ; -> 0xfffffff0087085f4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0xbc
0xfffffff008708570: mov	w0, #124
0xfffffff008708574: bl	#-466096 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008708578: mov	x22, x0
0xfffffff00870857c: bl	#18128 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008708580: mov	x21, x0
0xfffffff008708584: mov	w0, #8
0xfffffff008708588: bl	#-466060 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00870858c: cbz	w22, #44 ; -> 0xfffffff0087085b8 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x80
0xfffffff008708590: stp	x19, x20, [sp, #32]
0xfffffff008708594: adrp	x8, #-20910080
0xfffffff008708598: add	x8, x8, #2241                   ; =2241
0xfffffff00870859c: stp	x0, x8, [sp, #16]
0xfffffff0087085a0: mov	w8, #124
0xfffffff0087085a4: stp	x21, x8, [sp]
0xfffffff0087085a8: adrp	x0, #-21024768
0xfffffff0087085ac: add	x0, x0, #3464                   ; =3464
0xfffffff0087085b0: bl	#211768 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087085b4: b	#64 ; -> 0xfffffff0087085f4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0xbc
0xfffffff0087085b8: mov	x8, x20
0xfffffff0087085bc: stp	x19, x8, [sp, #32]
0xfffffff0087085c0: adrp	x8, #-20910080
0xfffffff0087085c4: add	x8, x8, #2241                   ; =2241
0xfffffff0087085c8: stp	x0, x8, [sp, #16]
0xfffffff0087085cc: mov	w8, #124
0xfffffff0087085d0: stp	x21, x8, [sp]
0xfffffff0087085d4: adrp	x0, #-21483520
0xfffffff0087085d8: add	x0, x0, #2064                   ; =2064
0xfffffff0087085dc: adrp	x1, #-9269248
0xfffffff0087085e0: ldr	x1, [x1, #1024]
0xfffffff0087085e4: adrp	x3, #-20537344
0xfffffff0087085e8: add	x3, x3, #4070                   ; =4070
0xfffffff0087085ec: mov	w2, #0
0xfffffff0087085f0: bl	#211480 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0087085f4: cmp	w20, #1                         ; =1
0xfffffff0087085f8: b.ne	#236 ; -> 0xfffffff0087086e4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1ac
0xfffffff0087085fc: ldr	x0, [x19, #56]
0xfffffff008708600: bl	#94752 ; -> 0xfffffff00871f820 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3c8
0xfffffff008708604: mov	x21, x0
0xfffffff008708608: ldr	w8, [x19, #624]
0xfffffff00870860c: cmp	w8, #1                          ; =1
0xfffffff008708610: mov	w8, #25576
0xfffffff008708614: mov	w9, #11836
0xfffffff008708618: csel	x8, x9, x8, eq
0xfffffff00870861c: ldr	w22, [x19, x8]
0xfffffff008708620: ldr	x0, [x19, #1512]
0xfffffff008708624: bl	#-1645928 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff008708628: cmp	w0, #1                          ; =1
0xfffffff00870862c: mov	w8, #10
0xfffffff008708630: csel	w8, wzr, w8, eq
0xfffffff008708634: ldr	w9, [x19, #7036]
0xfffffff008708638: ldr	w10, [x19, #7040]
0xfffffff00870863c: mul	w9, w10, w9
0xfffffff008708640: mov	w10, #16777216
0xfffffff008708644: cmp	w9, w10
0xfffffff008708648: ccmp	w21, #10, #0, gt
0xfffffff00870864c: ccmp	w22, #3, #0, eq
0xfffffff008708650: mov	w9, #8
0xfffffff008708654: csel	w0, w9, w8, eq
0xfffffff008708658: ldr	w8, [x19, #8364]
0xfffffff00870865c: cmp	w8, #1                          ; =1
0xfffffff008708660: b.lt	#28 ; -> 0xfffffff00870867c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x144
0xfffffff008708664: ldr	w8, [x19, #8240]
0xfffffff008708668: cmp	w0, #4                          ; =4
0xfffffff00870866c: mov	w10, #4
0xfffffff008708670: csel	w9, w0, w10, gt
0xfffffff008708674: cmp	w8, #3                          ; =3
0xfffffff008708678: csinc	w0, w9, w0, eq
0xfffffff00870867c: cmp	w0, #15                         ; =15
0xfffffff008708680: mov	w8, #15
0xfffffff008708684: csel	w21, w0, w8, lt
0xfffffff008708688: mov	w0, #124
0xfffffff00870868c: mov	w1, #8
0xfffffff008708690: bl	#-466452 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008708694: cbz	w0, #196 ; -> 0xfffffff008708758 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x220
0xfffffff008708698: mov	w0, #124
0xfffffff00870869c: bl	#-466392 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087086a0: mov	x23, x0
0xfffffff0087086a4: bl	#17832 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087086a8: mov	x22, x0
0xfffffff0087086ac: mov	w0, #8
0xfffffff0087086b0: bl	#-466356 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087086b4: cbz	w23, #104 ; -> 0xfffffff00870871c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1e4
0xfffffff0087086b8: stp	x20, x21, [sp, #40]
0xfffffff0087086bc: adrp	x8, #-20910080
0xfffffff0087086c0: add	x8, x8, #2241                   ; =2241
0xfffffff0087086c4: stp	x8, x19, [sp, #24]
0xfffffff0087086c8: str	x0, [sp, #16]
0xfffffff0087086cc: mov	w8, #124
0xfffffff0087086d0: adrp	x0, #-21024768
0xfffffff0087086d4: add	x0, x0, #3651                   ; =3651
0xfffffff0087086d8: stp	x22, x8, [sp]
0xfffffff0087086dc: bl	#211468 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087086e0: b	#120 ; -> 0xfffffff008708758 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x220
0xfffffff0087086e4: ldr	x0, [x19, #1512]
0xfffffff0087086e8: bl	#-1646124 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0087086ec: cmp	w0, #1                          ; =1
0xfffffff0087086f0: b.ne	#24 ; -> 0xfffffff008708708 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1d0
0xfffffff0087086f4: ldr	w8, [x19, #7076]
0xfffffff0087086f8: cmp	w8, #1                          ; =1
0xfffffff0087086fc: b.ne	#12 ; -> 0xfffffff008708708 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x1d0
0xfffffff008708700: mov	w0, #0
0xfffffff008708704: b	#-172 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff008708708: ldr	w9, [x19, #8240]
0xfffffff00870870c: cmp	w9, #1                          ; =1
0xfffffff008708710: b.lt	#100 ; -> 0xfffffff008708774 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x23c
0xfffffff008708714: mov	w0, #2
0xfffffff008708718: b	#116 ; -> 0xfffffff00870878c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x254
0xfffffff00870871c: stp	x20, x21, [sp, #40]
0xfffffff008708720: adrp	x8, #-20910080
0xfffffff008708724: add	x8, x8, #2241                   ; =2241
0xfffffff008708728: stp	x8, x19, [sp, #24]
0xfffffff00870872c: mov	w8, #124
0xfffffff008708730: stp	x8, x0, [sp, #8]
0xfffffff008708734: str	x22, [sp]
0xfffffff008708738: adrp	x0, #-21483520
0xfffffff00870873c: add	x0, x0, #2064                   ; =2064
0xfffffff008708740: adrp	x1, #-9269248
0xfffffff008708744: ldr	x1, [x1, #1024]
0xfffffff008708748: adrp	x3, #-20533248
0xfffffff00870874c: add	x3, x3, #5                      ; =5
0xfffffff008708750: mov	w2, #0
0xfffffff008708754: bl	#211124 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008708758: mov	x0, x21
0xfffffff00870875c: ldp	x29, x30, [sp, #112]
0xfffffff008708760: ldp	x20, x19, [sp, #96]
0xfffffff008708764: ldp	x22, x21, [sp, #80]
0xfffffff008708768: ldp	x24, x23, [sp, #64]
0xfffffff00870876c: add	sp, sp, #128                    ; =128
0xfffffff008708770: retab
0xfffffff008708774: mov	w8, #8024
0xfffffff008708778: add	x8, x19, x8
0xfffffff00870877c: ldrb	w8, [x8]
0xfffffff008708780: tst	w8, #0x40
0xfffffff008708784: mov	w8, #1
0xfffffff008708788: cinc	w0, w8, ne
0xfffffff00870878c: ldr	w8, [x19, #8828]
0xfffffff008708790: ldr	w10, [x19, #8272]
0xfffffff008708794: cmp	w10, #1                         ; =1
0xfffffff008708798: b.gt	#24 ; -> 0xfffffff0087087b0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x278
0xfffffff00870879c: cmp	w9, #3                          ; =3
0xfffffff0087087a0: b.lt	#48 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
0xfffffff0087087a4: ldr	w10, [x19, #8244]
0xfffffff0087087a8: cmp	w10, #3                         ; =3
0xfffffff0087087ac: b.lt	#36 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
0xfffffff0087087b0: ldr	w10, [x19, #8876]
0xfffffff0087087b4: cbz	w10, #16 ; -> 0xfffffff0087087c4 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x28c
0xfffffff0087087b8: cbz	w9, #20 ; -> 0xfffffff0087087cc __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x294
0xfffffff0087087bc: mov	w0, #4
0xfffffff0087087c0: b	#16 ; -> 0xfffffff0087087d0 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x298
0xfffffff0087087c4: cmp	w9, #3                          ; =3
0xfffffff0087087c8: b.eq	#-12 ; -> 0xfffffff0087087bc __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x284
0xfffffff0087087cc: mov	w0, #3
0xfffffff0087087d0: cmp	w8, #19                         ; =19
0xfffffff0087087d4: b.gt	#36 ; -> 0xfffffff0087087f8 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2c0
0xfffffff0087087d8: cbz	w8, #48 ; -> 0xfffffff008708808 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2d0
0xfffffff0087087dc: cmp	w8, #1                          ; =1
0xfffffff0087087e0: b.ne	#-392 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff0087087e4: ldr	w8, [x19, #8740]
0xfffffff0087087e8: cmp	w8, #7                          ; =7
0xfffffff0087087ec: b.ne	#52 ; -> 0xfffffff008708820 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2e8
0xfffffff0087087f0: mov	w0, #15
0xfffffff0087087f4: b	#-412 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff0087087f8: cmp	w8, #20                         ; =20
0xfffffff0087087fc: b.eq	#12 ; -> 0xfffffff008708808 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x2d0
0xfffffff008708800: cmp	w8, #37                         ; =37
0xfffffff008708804: b.ne	#-428 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff008708808: ldr	w8, [x19, #8292]
0xfffffff00870880c: cmp	w8, #1                          ; =1
0xfffffff008708810: b.le	#-440 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff008708814: ldr	w8, [x19, #8312]
0xfffffff008708818: add	w0, w8, w0
0xfffffff00870881c: b	#-452 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
0xfffffff008708820: mov	w8, #9200
0xfffffff008708824: add	x21, x19, x8
0xfffffff008708828: ldr	w8, [x19, #624]
0xfffffff00870882c: ldr	w0, [x19, #7036]
0xfffffff008708830: ldr	w1, [x19, #7040]
0xfffffff008708834: cmp	w8, #1                          ; =1
0xfffffff008708838: b.ne	#16 ; -> 0xfffffff008708848 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x310
0xfffffff00870883c: ldr	w2, [x19, #11828]
0xfffffff008708840: bl	#-1522316 ; -> 0xfffffff008594db4 __Z18AVC_CalcMaxDpbSizeii12_E_AVC_Level
0xfffffff008708844: b	#24 ; -> 0xfffffff00870885c __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x324
0xfffffff008708848: mov	w8, #25152
0xfffffff00870884c: add	x8, x19, x8
0xfffffff008708850: ldr	w2, [x8]
0xfffffff008708854: ldr	w3, [x8, #52]
0xfffffff008708858: bl	#171348 ; -> 0xfffffff0087325ac __Z19HEVC_CalcMaxDpbSizeii15_E_HEVC_Profile13_E_HEVC_Level
0xfffffff00870885c: mov	x2, x0
0xfffffff008708860: ldr	w1, [x19, #9204]
0xfffffff008708864: ldr	w8, [x19, #8280]
0xfffffff008708868: ubfx	w3, w8, #1, #1
0xfffffff00870886c: ldrb	w8, [x21]
0xfffffff008708870: and	w0, w8, #0x1
0xfffffff008708874: bl	#-1535992 ; -> 0xfffffff00859187c __ZN7AVE_DRC10calcRefNumEbjjb
0xfffffff008708878: b	#-544 ; -> 0xfffffff008708658 __Z27AVE_Work_Enc_CalcRefNum_ExtP13_S_AVE_Clienti+0x120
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
