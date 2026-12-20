00000000fffffff0086a55c0 <__ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext>:
fffffff0086a55c0: hint	#34
fffffff0086a55c4: pacibsp
fffffff0086a55c8: sub	sp, sp, #144                    ; =144
fffffff0086a55cc: stp	x24, x23, [sp, #80]
fffffff0086a55d0: stp	x22, x21, [sp, #96]
fffffff0086a55d4: stp	x20, x19, [sp, #112]
fffffff0086a55d8: stp	x29, x30, [sp, #128]
fffffff0086a55dc: add	x29, sp, #128                   ; =128
fffffff0086a55e0: mov	x21, x2
fffffff0086a55e4: mov	x20, x1
fffffff0086a55e8: mov	x19, x0
fffffff0086a55ec: ldr	w8, [x2]
fffffff0086a55f0: cbz	w8, #48	 ; -> 0xfffffff0086a5620 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x60
fffffff0086a55f4: add	x9, x21, #4                     ; =4
fffffff0086a55f8: sbfiz	x8, x8, #4, #32
fffffff0086a55fc: sub	x8, x8, #8                      ; =8
fffffff0086a5600: cmp	x8, w8, sxtw
fffffff0086a5604: add	x10, x9, w8, sxtw
fffffff0086a5608: add	x16, x9, x8
fffffff0086a560c: movk	x16, #11181, lsl #48
fffffff0086a5610: csel	x10, x10, x16, eq
fffffff0086a5614: ldp	w9, w8, [x10]
fffffff0086a5618: add	w22, w9, w8
fffffff0086a561c: b	#8	 ; -> 0xfffffff0086a5624 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x64
fffffff0086a5620: mov	w22, #0
fffffff0086a5624: adrp	x0, #-8876032
fffffff0086a5628: add	x0, x0, #304                    ; =304
fffffff0086a562c: bl	#615452	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0086a5630: bl	#401308	 ; -> 0xfffffff0087075cc __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x1b4
fffffff0086a5634: str	x0, [x19, #16]
fffffff0086a5638: cbz	x0, #156	 ; -> 0xfffffff0086a56d4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x114
fffffff0086a563c: mov	w8, #2048
fffffff0086a5640: sub	w3, w8, w22
fffffff0086a5644: add	x8, x21, w22, sxtw
fffffff0086a5648: add	x2, x8, #340                    ; =340
fffffff0086a564c: mov	x1, #0
fffffff0086a5650: mov	w4, #1
fffffff0086a5654: bl	#401384	 ; -> 0xfffffff00870763c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x224
fffffff0086a5658: cbz	w0, #240	 ; -> 0xfffffff0086a5748 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x188
fffffff0086a565c: mov	x22, x0
fffffff0086a5660: mov	w0, #193
fffffff0086a5664: mov	w1, #4
fffffff0086a5668: bl	#-60908	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a566c: cbz	w0, #652	 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
fffffff0086a5670: mov	w0, #193
fffffff0086a5674: bl	#-60848	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a5678: mov	x24, x0
fffffff0086a567c: bl	#423376	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a5680: mov	x23, x0
fffffff0086a5684: mov	w0, #4
fffffff0086a5688: bl	#-60812	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a568c: cbz	w24, #312	 ; -> 0xfffffff0086a57c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x204
fffffff0086a5690: adrp	x8, #-20762624
fffffff0086a5694: add	x8, x8, #2322                   ; =2322
fffffff0086a5698: stp	x21, x22, [sp, #64]
fffffff0086a569c: stp	x8, x19, [sp, #48]
fffffff0086a56a0: mov	w8, #88
fffffff0086a56a4: adrp	x9, #-20762624
fffffff0086a56a8: add	x9, x9, #1962                   ; =1962
fffffff0086a56ac: stp	x9, x8, [sp, #32]
fffffff0086a56b0: adrp	x8, #-20557824
fffffff0086a56b4: add	x8, x8, #2701                   ; =2701
fffffff0086a56b8: stp	x0, x8, [sp, #16]
fffffff0086a56bc: mov	w8, #193
fffffff0086a56c0: adrp	x0, #-20557824
fffffff0086a56c4: add	x0, x0, #2260                   ; =2260
fffffff0086a56c8: stp	x23, x8, [sp]
fffffff0086a56cc: bl	#616988	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a56d0: b	#552	 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
fffffff0086a56d4: mov	w0, #193
fffffff0086a56d8: mov	w1, #4
fffffff0086a56dc: bl	#-61024	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a56e0: cbz	w0, #404	 ; -> 0xfffffff0086a5874 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2b4
fffffff0086a56e4: mov	w0, #193
fffffff0086a56e8: bl	#-60964	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a56ec: mov	x23, x0
fffffff0086a56f0: bl	#423260	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a56f4: mov	x22, x0
fffffff0086a56f8: mov	w0, #4
fffffff0086a56fc: bl	#-60928	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a5700: cbz	w23, #288	 ; -> 0xfffffff0086a5820 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x260
fffffff0086a5704: adrp	x8, #-20557824
fffffff0086a5708: add	x10, x8, #2232                  ; =2232
fffffff0086a570c: stp	x19, x21, [sp, #56]
fffffff0086a5710: mov	w8, #85
fffffff0086a5714: adrp	x9, #-20762624
fffffff0086a5718: add	x9, x9, #1962                   ; =1962
fffffff0086a571c: stp	x8, x10, [sp, #40]
fffffff0086a5720: adrp	x8, #-20557824
fffffff0086a5724: add	x8, x8, #2701                   ; =2701
fffffff0086a5728: stp	x8, x9, [sp, #24]
fffffff0086a572c: str	x0, [sp, #16]
fffffff0086a5730: mov	w8, #193
fffffff0086a5734: adrp	x0, #-20557824
fffffff0086a5738: add	x0, x0, #2163                   ; =2163
fffffff0086a573c: stp	x22, x8, [sp]
fffffff0086a5740: bl	#616872	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a5744: b	#304	 ; -> 0xfffffff0086a5874 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2b4
fffffff0086a5748: tbnz	w20, #31, #12	 ; -> 0xfffffff0086a5754 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x194
fffffff0086a574c: ldr	x8, [x19]
fffffff0086a5750: strb	w20, [x8]
fffffff0086a5754: mov	w0, #193
fffffff0086a5758: mov	w1, #7
fffffff0086a575c: bl	#-61152	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a5760: cbz	w0, #356	 ; -> 0xfffffff0086a58c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x304
fffffff0086a5764: mov	w0, #193
fffffff0086a5768: bl	#-61092	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a576c: mov	x23, x0
fffffff0086a5770: bl	#423132	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a5774: mov	x22, x0
fffffff0086a5778: mov	w0, #7
fffffff0086a577c: bl	#-61056	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a5780: ldr	x8, [x19]
fffffff0086a5784: ldrsb	w8, [x8]
fffffff0086a5788: cbz	w23, #244	 ; -> 0xfffffff0086a587c __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2bc
fffffff0086a578c: stp	x19, x8, [sp, #48]
fffffff0086a5790: mov	w8, #96
fffffff0086a5794: adrp	x9, #-20762624
fffffff0086a5798: add	x9, x9, #1962                   ; =1962
fffffff0086a579c: stp	x9, x8, [sp, #32]
fffffff0086a57a0: adrp	x8, #-20557824
fffffff0086a57a4: add	x8, x8, #2701                   ; =2701
fffffff0086a57a8: stp	x0, x8, [sp, #16]
fffffff0086a57ac: mov	w8, #193
fffffff0086a57b0: adrp	x0, #-20557824
fffffff0086a57b4: add	x0, x0, #2334                   ; =2334
fffffff0086a57b8: stp	x22, x8, [sp]
fffffff0086a57bc: bl	#616748	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a57c0: b	#260	 ; -> 0xfffffff0086a58c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x304
fffffff0086a57c4: mov	x8, x22
fffffff0086a57c8: stp	x21, x8, [sp, #64]
fffffff0086a57cc: adrp	x8, #-20762624
fffffff0086a57d0: add	x8, x8, #2322                   ; =2322
fffffff0086a57d4: stp	x8, x19, [sp, #48]
fffffff0086a57d8: mov	w8, #88
fffffff0086a57dc: adrp	x9, #-20762624
fffffff0086a57e0: add	x9, x9, #1962                   ; =1962
fffffff0086a57e4: stp	x9, x8, [sp, #32]
fffffff0086a57e8: adrp	x8, #-20557824
fffffff0086a57ec: add	x8, x8, #2701                   ; =2701
fffffff0086a57f0: stp	x0, x8, [sp, #16]
fffffff0086a57f4: mov	w8, #193
fffffff0086a57f8: stp	x23, x8, [sp]
fffffff0086a57fc: adrp	x0, #-21078016
fffffff0086a5800: add	x0, x0, #2064                   ; =2064
fffffff0086a5804: adrp	x1, #-8863744
fffffff0086a5808: ldr	x1, [x1, #1024]
fffffff0086a580c: adrp	x3, #-20209664
fffffff0086a5810: add	x3, x3, #2854                   ; =2854
fffffff0086a5814: mov	w2, #0
fffffff0086a5818: bl	#616432	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a581c: b	#220	 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
fffffff0086a5820: stp	x19, x21, [sp, #56]
fffffff0086a5824: adrp	x8, #-20557824
fffffff0086a5828: add	x10, x8, #2232                  ; =2232
fffffff0086a582c: mov	w8, #85
fffffff0086a5830: adrp	x9, #-20762624
fffffff0086a5834: add	x9, x9, #1962                   ; =1962
fffffff0086a5838: stp	x8, x10, [sp, #40]
fffffff0086a583c: adrp	x8, #-20557824
fffffff0086a5840: add	x8, x8, #2701                   ; =2701
fffffff0086a5844: stp	x8, x9, [sp, #24]
fffffff0086a5848: mov	w8, #193
fffffff0086a584c: stp	x8, x0, [sp, #8]
fffffff0086a5850: str	x22, [sp]
fffffff0086a5854: adrp	x0, #-21078016
fffffff0086a5858: add	x0, x0, #2064                   ; =2064
fffffff0086a585c: adrp	x1, #-8863744
fffffff0086a5860: ldr	x1, [x1, #1024]
fffffff0086a5864: adrp	x3, #-20209664
fffffff0086a5868: add	x3, x3, #2786                   ; =2786
fffffff0086a586c: mov	w2, #0
fffffff0086a5870: bl	#616344	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a5874: mov	w22, #-1003
fffffff0086a5878: b	#128	 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
fffffff0086a587c: stp	x19, x8, [sp, #48]
fffffff0086a5880: mov	w8, #96
fffffff0086a5884: adrp	x9, #-20762624
fffffff0086a5888: add	x9, x9, #1962                   ; =1962
fffffff0086a588c: stp	x9, x8, [sp, #32]
fffffff0086a5890: adrp	x8, #-20557824
fffffff0086a5894: add	x8, x8, #2701                   ; =2701
fffffff0086a5898: stp	x0, x8, [sp, #16]
fffffff0086a589c: mov	w8, #193
fffffff0086a58a0: stp	x22, x8, [sp]
fffffff0086a58a4: adrp	x0, #-21078016
fffffff0086a58a8: add	x0, x0, #2064                   ; =2064
fffffff0086a58ac: adrp	x1, #-8863744
fffffff0086a58b0: ldr	x1, [x1, #1024]
fffffff0086a58b4: adrp	x3, #-20209664
fffffff0086a58b8: add	x3, x3, #2927                   ; =2927
fffffff0086a58bc: mov	w2, #0
fffffff0086a58c0: bl	#616264	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a58c4: mov	x0, x19
fffffff0086a58c8: bl	#292	 ; -> 0xfffffff0086a59ec __ZN8HEVC_VPS24video_parameter_set_rbspEv
fffffff0086a58cc: cbz	w0, #12	 ; -> 0xfffffff0086a58d8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x318
fffffff0086a58d0: mov	x22, x0
fffffff0086a58d4: b	#36	 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
fffffff0086a58d8: ldr	x8, [x19, #16]
fffffff0086a58dc: ldr	w2, [x8, #8]
fffffff0086a58e0: mov	w0, #1
fffffff0086a58e4: mov	w1, #0
fffffff0086a58e8: mov	x3, x21
fffffff0086a58ec: bl	#-49576	 ; -> 0xfffffff008699744 __Z15AVE_PSInfo_Make13_E_AVE_PSTypeiiP16_S_AVE_PSContext
fffffff0086a58f0: mov	x22, x0
fffffff0086a58f4: cbz	w0, #184	 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
fffffff0086a58f8: mov	w0, #193
fffffff0086a58fc: mov	w1, #4
fffffff0086a5900: bl	#-61572	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086a5904: cbz	w0, #168	 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
fffffff0086a5908: mov	w0, #193
fffffff0086a590c: bl	#-61512	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086a5910: mov	x23, x0
fffffff0086a5914: bl	#422712	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086a5918: mov	x21, x0
fffffff0086a591c: mov	w0, #4
fffffff0086a5920: bl	#-61476	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086a5924: mov	x8, x22
fffffff0086a5928: cbz	w23, #60	 ; -> 0xfffffff0086a5964 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3a4
fffffff0086a592c: stp	x20, x8, [sp, #48]
fffffff0086a5930: mov	w8, #109
fffffff0086a5934: adrp	x9, #-20762624
fffffff0086a5938: add	x9, x9, #1962                   ; =1962
fffffff0086a593c: stp	x9, x8, [sp, #32]
fffffff0086a5940: adrp	x8, #-20557824
fffffff0086a5944: add	x8, x8, #2701                   ; =2701
fffffff0086a5948: stp	x0, x8, [sp, #16]
fffffff0086a594c: mov	w8, #193
fffffff0086a5950: adrp	x0, #-20557824
fffffff0086a5954: add	x0, x0, #2394                   ; =2394
fffffff0086a5958: stp	x21, x8, [sp]
fffffff0086a595c: bl	#616332	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086a5960: b	#76	 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
fffffff0086a5964: stp	x20, x8, [sp, #48]
fffffff0086a5968: mov	w8, #109
fffffff0086a596c: adrp	x9, #-20762624
fffffff0086a5970: add	x9, x9, #1962                   ; =1962
fffffff0086a5974: stp	x9, x8, [sp, #32]
fffffff0086a5978: adrp	x8, #-20557824
fffffff0086a597c: add	x8, x8, #2701                   ; =2701
fffffff0086a5980: stp	x0, x8, [sp, #16]
fffffff0086a5984: mov	w8, #193
fffffff0086a5988: stp	x21, x8, [sp]
fffffff0086a598c: adrp	x0, #-21078016
fffffff0086a5990: add	x0, x0, #2064                   ; =2064
fffffff0086a5994: adrp	x1, #-8863744
fffffff0086a5998: ldr	x1, [x1, #1024]
fffffff0086a599c: adrp	x3, #-20209664
fffffff0086a59a0: add	x3, x3, #2986                   ; =2986
fffffff0086a59a4: mov	w2, #0
fffffff0086a59a8: bl	#616032	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086a59ac: ldr	x20, [x19, #16]
fffffff0086a59b0: cbz	x20, #32	 ; -> 0xfffffff0086a59d0 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x410
fffffff0086a59b4: mov	x0, x20
fffffff0086a59b8: bl	#400492	 ; -> 0xfffffff008707624 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x20c
fffffff0086a59bc: adrp	x0, #-8876032
fffffff0086a59c0: add	x0, x0, #368                    ; =368
fffffff0086a59c4: mov	x1, x20
fffffff0086a59c8: bl	#614432	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0086a59cc: str	xzr, [x19, #16]
fffffff0086a59d0: mov	x0, x22
fffffff0086a59d4: ldp	x29, x30, [sp, #128]
fffffff0086a59d8: ldp	x20, x19, [sp, #112]
fffffff0086a59dc: ldp	x22, x21, [sp, #96]
fffffff0086a59e0: ldp	x24, x23, [sp, #80]
fffffff0086a59e4: add	sp, sp, #144                    ; =144
fffffff0086a59e8: retab

00000000fffffff0086a59ec <__ZN8HEVC_VPS24video_parameter_set_rbspEv>:
fffffff0086a59ec: hint	#34
fffffff0086a59f0: pacibsp
fffffff0086a59f4: sub	sp, sp, #144                    ; =144
fffffff0086a59f8: stp	x24, x23, [sp, #80]
fffffff0086a59fc: stp	x22, x21, [sp, #96]
fffffff0086a5a00: stp	x20, x19, [sp, #112]
fffffff0086a5a04: stp	x29, x30, [sp, #128]
