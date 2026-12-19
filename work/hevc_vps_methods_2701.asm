0xfffffff0086a55c0: hint	#34
0xfffffff0086a55c4: pacibsp
0xfffffff0086a55c8: sub	sp, sp, #144                    ; =144
0xfffffff0086a55cc: stp	x24, x23, [sp, #80]
0xfffffff0086a55d0: stp	x22, x21, [sp, #96]
0xfffffff0086a55d4: stp	x20, x19, [sp, #112]
0xfffffff0086a55d8: stp	x29, x30, [sp, #128]
0xfffffff0086a55dc: add	x29, sp, #128                   ; =128
0xfffffff0086a55e0: mov	x21, x2
0xfffffff0086a55e4: mov	x20, x1
0xfffffff0086a55e8: mov	x19, x0
0xfffffff0086a55ec: ldr	w8, [x2]
0xfffffff0086a55f0: cbz	w8, #48 ; -> 0xfffffff0086a5620 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x60
0xfffffff0086a55f4: add	x9, x21, #4                     ; =4
0xfffffff0086a55f8: sbfiz	x8, x8, #4, #32
0xfffffff0086a55fc: sub	x8, x8, #8                      ; =8
0xfffffff0086a5600: cmp	x8, w8, sxtw
0xfffffff0086a5604: add	x10, x9, w8, sxtw
0xfffffff0086a5608: add	x16, x9, x8
0xfffffff0086a560c: movk	x16, #11181, lsl #48
0xfffffff0086a5610: csel	x10, x10, x16, eq
0xfffffff0086a5614: ldp	w9, w8, [x10]
0xfffffff0086a5618: add	w22, w9, w8
0xfffffff0086a561c: b	#8 ; -> 0xfffffff0086a5624 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x64
0xfffffff0086a5620: mov	w22, #0
0xfffffff0086a5624: adrp	x0, #-8876032
0xfffffff0086a5628: add	x0, x0, #304                    ; =304
0xfffffff0086a562c: bl	#615452 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086a5630: bl	#401308 ; -> 0xfffffff0087075cc __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x1b4
0xfffffff0086a5634: str	x0, [x19, #16]
0xfffffff0086a5638: cbz	x0, #156 ; -> 0xfffffff0086a56d4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x114
0xfffffff0086a563c: mov	w8, #2048
0xfffffff0086a5640: sub	w3, w8, w22
0xfffffff0086a5644: add	x8, x21, w22, sxtw
0xfffffff0086a5648: add	x2, x8, #340                    ; =340
0xfffffff0086a564c: mov	x1, #0
0xfffffff0086a5650: mov	w4, #1
0xfffffff0086a5654: bl	#401384 ; -> 0xfffffff00870763c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x224
0xfffffff0086a5658: cbz	w0, #240 ; -> 0xfffffff0086a5748 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x188
0xfffffff0086a565c: mov	x22, x0
0xfffffff0086a5660: mov	w0, #193
0xfffffff0086a5664: mov	w1, #4
0xfffffff0086a5668: bl	#-60908 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a566c: cbz	w0, #652 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
0xfffffff0086a5670: mov	w0, #193
0xfffffff0086a5674: bl	#-60848 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a5678: mov	x24, x0
0xfffffff0086a567c: bl	#423376 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a5680: mov	x23, x0
0xfffffff0086a5684: mov	w0, #4
0xfffffff0086a5688: bl	#-60812 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a568c: cbz	w24, #312 ; -> 0xfffffff0086a57c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x204
0xfffffff0086a5690: adrp	x8, #-20762624
0xfffffff0086a5694: add	x8, x8, #2322                   ; =2322
0xfffffff0086a5698: stp	x21, x22, [sp, #64]
0xfffffff0086a569c: stp	x8, x19, [sp, #48]
0xfffffff0086a56a0: mov	w8, #88
0xfffffff0086a56a4: adrp	x9, #-20762624
0xfffffff0086a56a8: add	x9, x9, #1962                   ; =1962
0xfffffff0086a56ac: stp	x9, x8, [sp, #32]
0xfffffff0086a56b0: adrp	x8, #-20557824
0xfffffff0086a56b4: add	x8, x8, #2701                   ; =2701
0xfffffff0086a56b8: stp	x0, x8, [sp, #16]
0xfffffff0086a56bc: mov	w8, #193
0xfffffff0086a56c0: adrp	x0, #-20557824
0xfffffff0086a56c4: add	x0, x0, #2260                   ; =2260
0xfffffff0086a56c8: stp	x23, x8, [sp]
0xfffffff0086a56cc: bl	#616988 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a56d0: b	#552 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
0xfffffff0086a56d4: mov	w0, #193
0xfffffff0086a56d8: mov	w1, #4
0xfffffff0086a56dc: bl	#-61024 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a56e0: cbz	w0, #404 ; -> 0xfffffff0086a5874 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2b4
0xfffffff0086a56e4: mov	w0, #193
0xfffffff0086a56e8: bl	#-60964 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a56ec: mov	x23, x0
0xfffffff0086a56f0: bl	#423260 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a56f4: mov	x22, x0
0xfffffff0086a56f8: mov	w0, #4
0xfffffff0086a56fc: bl	#-60928 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a5700: cbz	w23, #288 ; -> 0xfffffff0086a5820 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x260
0xfffffff0086a5704: adrp	x8, #-20557824
0xfffffff0086a5708: add	x10, x8, #2232                  ; =2232
0xfffffff0086a570c: stp	x19, x21, [sp, #56]
0xfffffff0086a5710: mov	w8, #85
0xfffffff0086a5714: adrp	x9, #-20762624
0xfffffff0086a5718: add	x9, x9, #1962                   ; =1962
0xfffffff0086a571c: stp	x8, x10, [sp, #40]
0xfffffff0086a5720: adrp	x8, #-20557824
0xfffffff0086a5724: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5728: stp	x8, x9, [sp, #24]
0xfffffff0086a572c: str	x0, [sp, #16]
0xfffffff0086a5730: mov	w8, #193
0xfffffff0086a5734: adrp	x0, #-20557824
0xfffffff0086a5738: add	x0, x0, #2163                   ; =2163
0xfffffff0086a573c: stp	x22, x8, [sp]
0xfffffff0086a5740: bl	#616872 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a5744: b	#304 ; -> 0xfffffff0086a5874 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2b4
0xfffffff0086a5748: tbnz	w20, #31, #12 ; -> 0xfffffff0086a5754 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x194
0xfffffff0086a574c: ldr	x8, [x19]
0xfffffff0086a5750: strb	w20, [x8]
0xfffffff0086a5754: mov	w0, #193
0xfffffff0086a5758: mov	w1, #7
0xfffffff0086a575c: bl	#-61152 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a5760: cbz	w0, #356 ; -> 0xfffffff0086a58c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x304
0xfffffff0086a5764: mov	w0, #193
0xfffffff0086a5768: bl	#-61092 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a576c: mov	x23, x0
0xfffffff0086a5770: bl	#423132 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a5774: mov	x22, x0
0xfffffff0086a5778: mov	w0, #7
0xfffffff0086a577c: bl	#-61056 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a5780: ldr	x8, [x19]
0xfffffff0086a5784: ldrsb	w8, [x8]
0xfffffff0086a5788: cbz	w23, #244 ; -> 0xfffffff0086a587c __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x2bc
0xfffffff0086a578c: stp	x19, x8, [sp, #48]
0xfffffff0086a5790: mov	w8, #96
0xfffffff0086a5794: adrp	x9, #-20762624
0xfffffff0086a5798: add	x9, x9, #1962                   ; =1962
0xfffffff0086a579c: stp	x9, x8, [sp, #32]
0xfffffff0086a57a0: adrp	x8, #-20557824
0xfffffff0086a57a4: add	x8, x8, #2701                   ; =2701
0xfffffff0086a57a8: stp	x0, x8, [sp, #16]
0xfffffff0086a57ac: mov	w8, #193
0xfffffff0086a57b0: adrp	x0, #-20557824
0xfffffff0086a57b4: add	x0, x0, #2334                   ; =2334
0xfffffff0086a57b8: stp	x22, x8, [sp]
0xfffffff0086a57bc: bl	#616748 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a57c0: b	#260 ; -> 0xfffffff0086a58c4 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x304
0xfffffff0086a57c4: mov	x8, x22
0xfffffff0086a57c8: stp	x21, x8, [sp, #64]
0xfffffff0086a57cc: adrp	x8, #-20762624
0xfffffff0086a57d0: add	x8, x8, #2322                   ; =2322
0xfffffff0086a57d4: stp	x8, x19, [sp, #48]
0xfffffff0086a57d8: mov	w8, #88
0xfffffff0086a57dc: adrp	x9, #-20762624
0xfffffff0086a57e0: add	x9, x9, #1962                   ; =1962
0xfffffff0086a57e4: stp	x9, x8, [sp, #32]
0xfffffff0086a57e8: adrp	x8, #-20557824
0xfffffff0086a57ec: add	x8, x8, #2701                   ; =2701
0xfffffff0086a57f0: stp	x0, x8, [sp, #16]
0xfffffff0086a57f4: mov	w8, #193
0xfffffff0086a57f8: stp	x23, x8, [sp]
0xfffffff0086a57fc: adrp	x0, #-21078016
0xfffffff0086a5800: add	x0, x0, #2064                   ; =2064
0xfffffff0086a5804: adrp	x1, #-8863744
0xfffffff0086a5808: ldr	x1, [x1, #1024]
0xfffffff0086a580c: adrp	x3, #-20209664
0xfffffff0086a5810: add	x3, x3, #2854                   ; =2854
0xfffffff0086a5814: mov	w2, #0
0xfffffff0086a5818: bl	#616432 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a581c: b	#220 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
0xfffffff0086a5820: stp	x19, x21, [sp, #56]
0xfffffff0086a5824: adrp	x8, #-20557824
0xfffffff0086a5828: add	x10, x8, #2232                  ; =2232
0xfffffff0086a582c: mov	w8, #85
0xfffffff0086a5830: adrp	x9, #-20762624
0xfffffff0086a5834: add	x9, x9, #1962                   ; =1962
0xfffffff0086a5838: stp	x8, x10, [sp, #40]
0xfffffff0086a583c: adrp	x8, #-20557824
0xfffffff0086a5840: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5844: stp	x8, x9, [sp, #24]
0xfffffff0086a5848: mov	w8, #193
0xfffffff0086a584c: stp	x8, x0, [sp, #8]
0xfffffff0086a5850: str	x22, [sp]
0xfffffff0086a5854: adrp	x0, #-21078016
0xfffffff0086a5858: add	x0, x0, #2064                   ; =2064
0xfffffff0086a585c: adrp	x1, #-8863744
0xfffffff0086a5860: ldr	x1, [x1, #1024]
0xfffffff0086a5864: adrp	x3, #-20209664
0xfffffff0086a5868: add	x3, x3, #2786                   ; =2786
0xfffffff0086a586c: mov	w2, #0
0xfffffff0086a5870: bl	#616344 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a5874: mov	w22, #-1003
0xfffffff0086a5878: b	#128 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
0xfffffff0086a587c: stp	x19, x8, [sp, #48]
0xfffffff0086a5880: mov	w8, #96
0xfffffff0086a5884: adrp	x9, #-20762624
0xfffffff0086a5888: add	x9, x9, #1962                   ; =1962
0xfffffff0086a588c: stp	x9, x8, [sp, #32]
0xfffffff0086a5890: adrp	x8, #-20557824
0xfffffff0086a5894: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5898: stp	x0, x8, [sp, #16]
0xfffffff0086a589c: mov	w8, #193
0xfffffff0086a58a0: stp	x22, x8, [sp]
0xfffffff0086a58a4: adrp	x0, #-21078016
0xfffffff0086a58a8: add	x0, x0, #2064                   ; =2064
0xfffffff0086a58ac: adrp	x1, #-8863744
0xfffffff0086a58b0: ldr	x1, [x1, #1024]
0xfffffff0086a58b4: adrp	x3, #-20209664
0xfffffff0086a58b8: add	x3, x3, #2927                   ; =2927
0xfffffff0086a58bc: mov	w2, #0
0xfffffff0086a58c0: bl	#616264 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a58c4: mov	x0, x19
0xfffffff0086a58c8: bl	#292 ; -> 0xfffffff0086a59ec __ZN8HEVC_VPS24video_parameter_set_rbspEv
0xfffffff0086a58cc: cbz	w0, #12 ; -> 0xfffffff0086a58d8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x318
0xfffffff0086a58d0: mov	x22, x0
0xfffffff0086a58d4: b	#36 ; -> 0xfffffff0086a58f8 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x338
0xfffffff0086a58d8: ldr	x8, [x19, #16]
0xfffffff0086a58dc: ldr	w2, [x8, #8]
0xfffffff0086a58e0: mov	w0, #1
0xfffffff0086a58e4: mov	w1, #0
0xfffffff0086a58e8: mov	x3, x21
0xfffffff0086a58ec: bl	#-49576 ; -> 0xfffffff008699744 __Z15AVE_PSInfo_Make13_E_AVE_PSTypeiiP16_S_AVE_PSContext
0xfffffff0086a58f0: mov	x22, x0
0xfffffff0086a58f4: cbz	w0, #184 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
0xfffffff0086a58f8: mov	w0, #193
0xfffffff0086a58fc: mov	w1, #4
0xfffffff0086a5900: bl	#-61572 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a5904: cbz	w0, #168 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
0xfffffff0086a5908: mov	w0, #193
0xfffffff0086a590c: bl	#-61512 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a5910: mov	x23, x0
0xfffffff0086a5914: bl	#422712 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a5918: mov	x21, x0
0xfffffff0086a591c: mov	w0, #4
0xfffffff0086a5920: bl	#-61476 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a5924: mov	x8, x22
0xfffffff0086a5928: cbz	w23, #60 ; -> 0xfffffff0086a5964 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3a4
0xfffffff0086a592c: stp	x20, x8, [sp, #48]
0xfffffff0086a5930: mov	w8, #109
0xfffffff0086a5934: adrp	x9, #-20762624
0xfffffff0086a5938: add	x9, x9, #1962                   ; =1962
0xfffffff0086a593c: stp	x9, x8, [sp, #32]
0xfffffff0086a5940: adrp	x8, #-20557824
0xfffffff0086a5944: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5948: stp	x0, x8, [sp, #16]
0xfffffff0086a594c: mov	w8, #193
0xfffffff0086a5950: adrp	x0, #-20557824
0xfffffff0086a5954: add	x0, x0, #2394                   ; =2394
0xfffffff0086a5958: stp	x21, x8, [sp]
0xfffffff0086a595c: bl	#616332 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a5960: b	#76 ; -> 0xfffffff0086a59ac __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x3ec
0xfffffff0086a5964: stp	x20, x8, [sp, #48]
0xfffffff0086a5968: mov	w8, #109
0xfffffff0086a596c: adrp	x9, #-20762624
0xfffffff0086a5970: add	x9, x9, #1962                   ; =1962
0xfffffff0086a5974: stp	x9, x8, [sp, #32]
0xfffffff0086a5978: adrp	x8, #-20557824
0xfffffff0086a597c: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5980: stp	x0, x8, [sp, #16]
0xfffffff0086a5984: mov	w8, #193
0xfffffff0086a5988: stp	x21, x8, [sp]
0xfffffff0086a598c: adrp	x0, #-21078016
0xfffffff0086a5990: add	x0, x0, #2064                   ; =2064
0xfffffff0086a5994: adrp	x1, #-8863744
0xfffffff0086a5998: ldr	x1, [x1, #1024]
0xfffffff0086a599c: adrp	x3, #-20209664
0xfffffff0086a59a0: add	x3, x3, #2986                   ; =2986
0xfffffff0086a59a4: mov	w2, #0
0xfffffff0086a59a8: bl	#616032 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a59ac: ldr	x20, [x19, #16]
0xfffffff0086a59b0: cbz	x20, #32 ; -> 0xfffffff0086a59d0 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext+0x410
0xfffffff0086a59b4: mov	x0, x20
0xfffffff0086a59b8: bl	#400492 ; -> 0xfffffff008707624 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x20c
0xfffffff0086a59bc: adrp	x0, #-8876032
0xfffffff0086a59c0: add	x0, x0, #368                    ; =368
0xfffffff0086a59c4: mov	x1, x20
0xfffffff0086a59c8: bl	#614432 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086a59cc: str	xzr, [x19, #16]
0xfffffff0086a59d0: mov	x0, x22
0xfffffff0086a59d4: ldp	x29, x30, [sp, #128]
0xfffffff0086a59d8: ldp	x20, x19, [sp, #112]
0xfffffff0086a59dc: ldp	x22, x21, [sp, #96]
0xfffffff0086a59e0: ldp	x24, x23, [sp, #80]
0xfffffff0086a59e4: add	sp, sp, #144                    ; =144
0xfffffff0086a59e8: retab
0xfffffff0086a59ec: hint	#34
0xfffffff0086a59f0: pacibsp
0xfffffff0086a59f4: sub	sp, sp, #144                    ; =144
0xfffffff0086a59f8: stp	x24, x23, [sp, #80]
0xfffffff0086a59fc: stp	x22, x21, [sp, #96]
0xfffffff0086a5a00: stp	x20, x19, [sp, #112]
0xfffffff0086a5a04: stp	x29, x30, [sp, #128]
0xfffffff0086a5a08: add	x29, sp, #128                   ; =128
0xfffffff0086a5a0c: mov	x19, x0
0xfffffff0086a5a10: ldr	x0, [x0, #16]
0xfffffff0086a5a14: bl	#400288 ; -> 0xfffffff0087075b4 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x19c
0xfffffff0086a5a18: ldr	x3, [x19, #16]
0xfffffff0086a5a1c: mov	w0, #32
0xfffffff0086a5a20: mov	w1, #0
0xfffffff0086a5a24: mov	w2, #1
0xfffffff0086a5a28: bl	#574852 ; -> 0xfffffff008731fac AppleAVE2Driver::AppleAVE2Driver+0x38
0xfffffff0086a5a2c: cbz	w0, #112 ; -> 0xfffffff0086a5a9c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb0
0xfffffff0086a5a30: mov	x20, x0
0xfffffff0086a5a34: mov	w0, #193
0xfffffff0086a5a38: mov	w1, #4
0xfffffff0086a5a3c: bl	#-61888 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a5a40: cbz	w0, #416 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
0xfffffff0086a5a44: mov	w0, #193
0xfffffff0086a5a48: bl	#-61828 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a5a4c: mov	x21, x0
0xfffffff0086a5a50: bl	#422396 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a5a54: mov	x19, x0
0xfffffff0086a5a58: mov	w0, #4
0xfffffff0086a5a5c: bl	#-61792 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a5a60: cbz	w21, #308 ; -> 0xfffffff0086a5b94 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1a8
0xfffffff0086a5a64: mov	w8, #969
0xfffffff0086a5a68: adrp	x9, #-20557824
0xfffffff0086a5a6c: add	x9, x9, #2676                   ; =2676
0xfffffff0086a5a70: stp	x8, x20, [sp, #40]
0xfffffff0086a5a74: adrp	x8, #-20557824
0xfffffff0086a5a78: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5a7c: stp	x8, x9, [sp, #24]
0xfffffff0086a5a80: str	x0, [sp, #16]
0xfffffff0086a5a84: mov	w8, #193
0xfffffff0086a5a88: adrp	x0, #-20557824
0xfffffff0086a5a8c: add	x0, x0, #2452                   ; =2452
0xfffffff0086a5a90: stp	x19, x8, [sp]
0xfffffff0086a5a94: bl	#616020 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a5a98: b	#328 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
0xfffffff0086a5a9c: ldr	x8, [x19]
0xfffffff0086a5aa0: ldr	w9, [x8, #8]
0xfffffff0086a5aa4: cmp	w9, #6                          ; =6
0xfffffff0086a5aa8: b.hi	#1192 ; -> 0xfffffff0086a5f50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x564
0xfffffff0086a5aac: ldr	x0, [x19, #16]
0xfffffff0086a5ab0: ldrsb	w1, [x8]
0xfffffff0086a5ab4: mov	w2, #4
0xfffffff0086a5ab8: bl	#400984 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5abc: cbnz	w0, #-140 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5ac0: ldr	x0, [x19, #16]
0xfffffff0086a5ac4: ldr	x8, [x19]
0xfffffff0086a5ac8: ldrb	w8, [x8, #1]
0xfffffff0086a5acc: and	w1, w8, #0x1
0xfffffff0086a5ad0: bl	#400300 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5ad4: cbnz	w0, #-164 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5ad8: ldr	x0, [x19, #16]
0xfffffff0086a5adc: ldr	x8, [x19]
0xfffffff0086a5ae0: ldrb	w8, [x8, #2]
0xfffffff0086a5ae4: and	w1, w8, #0x1
0xfffffff0086a5ae8: bl	#400276 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5aec: cbnz	w0, #-188 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5af0: ldr	x0, [x19, #16]
0xfffffff0086a5af4: ldr	x8, [x19]
0xfffffff0086a5af8: ldr	w1, [x8, #4]
0xfffffff0086a5afc: mov	w2, #6
0xfffffff0086a5b00: bl	#400912 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5b04: cbnz	w0, #-212 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b08: ldr	x0, [x19, #16]
0xfffffff0086a5b0c: ldr	x8, [x19]
0xfffffff0086a5b10: ldr	w1, [x8, #8]
0xfffffff0086a5b14: mov	w2, #3
0xfffffff0086a5b18: bl	#400888 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5b1c: cbnz	w0, #-236 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b20: ldr	x0, [x19, #16]
0xfffffff0086a5b24: ldr	x8, [x19]
0xfffffff0086a5b28: ldrb	w8, [x8, #12]
0xfffffff0086a5b2c: and	w1, w8, #0x1
0xfffffff0086a5b30: bl	#400204 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5b34: cbnz	w0, #-260 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b38: ldr	x0, [x19, #16]
0xfffffff0086a5b3c: mov	w1, #1
0xfffffff0086a5b40: mov	w2, #16
0xfffffff0086a5b44: bl	#400716 ; -> 0xfffffff008707890 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x478
0xfffffff0086a5b48: cbnz	w0, #-280 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b4c: ldr	x8, [x19]
0xfffffff0086a5b50: ldr	w2, [x8, #8]
0xfffffff0086a5b54: ldr	x3, [x19, #16]
0xfffffff0086a5b58: add	x0, x8, #16                     ; =16
0xfffffff0086a5b5c: mov	w1, #1
0xfffffff0086a5b60: bl	#574660 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
0xfffffff0086a5b64: cbnz	w0, #-308 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b68: ldr	x0, [x19, #16]
0xfffffff0086a5b6c: ldr	x8, [x19]
0xfffffff0086a5b70: ldrb	w8, [x8, #3868]
0xfffffff0086a5b74: and	w1, w8, #0x1
0xfffffff0086a5b78: bl	#400132 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5b7c: cbnz	w0, #-332 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5b80: ldr	x8, [x19]
0xfffffff0086a5b84: ldrb	w9, [x8, #3868]
0xfffffff0086a5b88: tbz	w9, #0, #116 ; -> 0xfffffff0086a5bfc __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x210
0xfffffff0086a5b8c: mov	w21, #0
0xfffffff0086a5b90: b	#112 ; -> 0xfffffff0086a5c00 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x214
0xfffffff0086a5b94: mov	x8, x20
0xfffffff0086a5b98: str	x8, [sp, #48]
0xfffffff0086a5b9c: mov	w8, #969
0xfffffff0086a5ba0: adrp	x9, #-20557824
0xfffffff0086a5ba4: add	x9, x9, #2676                   ; =2676
0xfffffff0086a5ba8: stp	x9, x8, [sp, #32]
0xfffffff0086a5bac: adrp	x8, #-20557824
0xfffffff0086a5bb0: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5bb4: stp	x0, x8, [sp, #16]
0xfffffff0086a5bb8: mov	w8, #193
0xfffffff0086a5bbc: stp	x19, x8, [sp]
0xfffffff0086a5bc0: adrp	x0, #-21078016
0xfffffff0086a5bc4: add	x0, x0, #2064                   ; =2064
0xfffffff0086a5bc8: adrp	x1, #-8863744
0xfffffff0086a5bcc: ldr	x1, [x1, #1024]
0xfffffff0086a5bd0: adrp	x3, #-20209664
0xfffffff0086a5bd4: add	x3, x3, #3259                   ; =3259
0xfffffff0086a5bd8: mov	w2, #0
0xfffffff0086a5bdc: bl	#615468 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a5be0: mov	x0, x20
0xfffffff0086a5be4: ldp	x29, x30, [sp, #128]
0xfffffff0086a5be8: ldp	x20, x19, [sp, #112]
0xfffffff0086a5bec: ldp	x22, x21, [sp, #96]
0xfffffff0086a5bf0: ldp	x24, x23, [sp, #80]
0xfffffff0086a5bf4: add	sp, sp, #144                    ; =144
0xfffffff0086a5bf8: retab
0xfffffff0086a5bfc: ldr	w21, [x8, #8]
0xfffffff0086a5c00: ldr	x0, [x19, #16]
0xfffffff0086a5c04: add	x8, x8, #3872                   ; =3872
0xfffffff0086a5c08: ubfiz	x9, x21, #2, #32
0xfffffff0086a5c0c: cmp	x9, w9, sxtw
0xfffffff0086a5c10: add	x10, x8, w9, sxtw
0xfffffff0086a5c14: add	x16, x8, x9
0xfffffff0086a5c18: movk	x16, #11181, lsl #48
0xfffffff0086a5c1c: csel	x10, x10, x16, eq
0xfffffff0086a5c20: ldr	w1, [x10]
0xfffffff0086a5c24: bl	#400684 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5c28: cbnz	w0, #-504 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5c2c: mov	w21, w21
0xfffffff0086a5c30: ldr	x0, [x19, #16]
0xfffffff0086a5c34: ldr	x8, [x19]
0xfffffff0086a5c38: add	x8, x8, #3900                   ; =3900
0xfffffff0086a5c3c: lsl	x22, x21, #2
0xfffffff0086a5c40: cmp	x22, w22, sxtw
0xfffffff0086a5c44: add	x9, x8, w22, sxtw
0xfffffff0086a5c48: add	x16, x8, x22
0xfffffff0086a5c4c: movk	x16, #11181, lsl #48
0xfffffff0086a5c50: csel	x9, x9, x16, eq
0xfffffff0086a5c54: ldr	w1, [x9]
0xfffffff0086a5c58: bl	#400632 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5c5c: cbnz	w0, #-556 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5c60: ldr	x0, [x19, #16]
0xfffffff0086a5c64: ldr	x8, [x19]
0xfffffff0086a5c68: add	x8, x8, #3928                   ; =3928
0xfffffff0086a5c6c: cmp	x22, w22, sxtw
0xfffffff0086a5c70: add	x9, x8, w22, sxtw
0xfffffff0086a5c74: add	x16, x8, x22
0xfffffff0086a5c78: movk	x16, #11181, lsl #48
0xfffffff0086a5c7c: csel	x9, x9, x16, eq
0xfffffff0086a5c80: ldr	w1, [x9]
0xfffffff0086a5c84: bl	#400588 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5c88: cbnz	w0, #-600 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5c8c: add	w21, w21, #1                    ; =1
0xfffffff0086a5c90: ldr	x8, [x19]
0xfffffff0086a5c94: ldr	w9, [x8, #8]
0xfffffff0086a5c98: cmp	w21, w9
0xfffffff0086a5c9c: b.ls	#-156 ; -> 0xfffffff0086a5c00 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x214
0xfffffff0086a5ca0: ldr	x0, [x19, #16]
0xfffffff0086a5ca4: ldr	w1, [x8, #3956]
0xfffffff0086a5ca8: mov	w2, #6
0xfffffff0086a5cac: bl	#400484 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5cb0: cbnz	w0, #-640 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5cb4: ldr	x0, [x19, #16]
0xfffffff0086a5cb8: ldr	x8, [x19]
0xfffffff0086a5cbc: ldr	w1, [x8, #3960]
0xfffffff0086a5cc0: bl	#400528 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5cc4: cbnz	w0, #-660 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5cc8: ldr	x8, [x19]
0xfffffff0086a5ccc: ldr	w9, [x8, #3956]
0xfffffff0086a5cd0: cmp	w9, #62                         ; =62
0xfffffff0086a5cd4: b.hi	#636 ; -> 0xfffffff0086a5f50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x564
0xfffffff0086a5cd8: ldr	w9, [x8, #3960]
0xfffffff0086a5cdc: cbz	w9, #96 ; -> 0xfffffff0086a5d3c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x350
0xfffffff0086a5ce0: mov	w9, #1
0xfffffff0086a5ce4: mov	w21, #0
0xfffffff0086a5ce8: mov	w22, w9
0xfffffff0086a5cec: ldr	x0, [x19, #16]
0xfffffff0086a5cf0: add	x8, x8, #3964                   ; =3964
0xfffffff0086a5cf4: add	x9, x8, x22, lsl #6
0xfffffff0086a5cf8: eor	x16, x8, x9
0xfffffff0086a5cfc: tst	x16, #0xffc0000000000000
0xfffffff0086a5d00: b.eq	#8 ; -> 0xfffffff0086a5d08 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x31c
0xfffffff0086a5d04: movk	x9, #51362, lsl #48
0xfffffff0086a5d08: ldrb	w8, [x9, w21, uxtw]
0xfffffff0086a5d0c: and	w1, w8, #0x1
0xfffffff0086a5d10: bl	#399724 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5d14: cbnz	w0, #-740 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5d18: add	w21, w21, #1                    ; =1
0xfffffff0086a5d1c: ldr	x8, [x19]
0xfffffff0086a5d20: ldr	w9, [x8, #3956]
0xfffffff0086a5d24: cmp	w21, w9
0xfffffff0086a5d28: b.ls	#-60 ; -> 0xfffffff0086a5cec __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x300
0xfffffff0086a5d2c: add	w9, w22, #1                     ; =1
0xfffffff0086a5d30: ldr	w10, [x8, #3960]
0xfffffff0086a5d34: cmp	w9, w10
0xfffffff0086a5d38: b.ls	#-84 ; -> 0xfffffff0086a5ce4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x2f8
0xfffffff0086a5d3c: ldr	x0, [x19, #16]
0xfffffff0086a5d40: mov	w9, #4988
0xfffffff0086a5d44: add	x8, x8, x9
0xfffffff0086a5d48: ldrb	w8, [x8]
0xfffffff0086a5d4c: and	w1, w8, #0x1
0xfffffff0086a5d50: bl	#399660 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5d54: cbnz	w0, #-804 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5d58: ldr	x8, [x19]
0xfffffff0086a5d5c: mov	w9, #4988
0xfffffff0086a5d60: add	x9, x8, x9
0xfffffff0086a5d64: ldrb	w9, [x9]
0xfffffff0086a5d68: tbz	w9, #0, #232 ; -> 0xfffffff0086a5e50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x464
0xfffffff0086a5d6c: ldr	x0, [x19, #16]
0xfffffff0086a5d70: ldr	w1, [x8, #4992]
0xfffffff0086a5d74: mov	w2, #32
0xfffffff0086a5d78: bl	#400280 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5d7c: cbnz	w0, #-844 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5d80: ldr	x0, [x19, #16]
0xfffffff0086a5d84: ldr	x8, [x19]
0xfffffff0086a5d88: ldr	w1, [x8, #4996]
0xfffffff0086a5d8c: mov	w2, #32
0xfffffff0086a5d90: bl	#400256 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a5d94: cbnz	w0, #-868 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5d98: ldr	x0, [x19, #16]
0xfffffff0086a5d9c: ldr	x8, [x19]
0xfffffff0086a5da0: mov	w9, #5000
0xfffffff0086a5da4: add	x8, x8, x9
0xfffffff0086a5da8: ldrb	w8, [x8]
0xfffffff0086a5dac: and	w1, w8, #0x1
0xfffffff0086a5db0: bl	#399564 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5db4: cbnz	w0, #-900 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5db8: ldr	x8, [x19]
0xfffffff0086a5dbc: mov	w9, #5000
0xfffffff0086a5dc0: add	x9, x8, x9
0xfffffff0086a5dc4: ldrb	w9, [x9]
0xfffffff0086a5dc8: tbz	w9, #0, #24 ; -> 0xfffffff0086a5de0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x3f4
0xfffffff0086a5dcc: ldr	x0, [x19, #16]
0xfffffff0086a5dd0: ldr	w1, [x8, #5004]
0xfffffff0086a5dd4: bl	#400252 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5dd8: cbnz	w0, #-936 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5ddc: ldr	x8, [x19]
0xfffffff0086a5de0: ldr	x0, [x19, #16]
0xfffffff0086a5de4: ldr	w1, [x8, #5008]
0xfffffff0086a5de8: bl	#400232 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5dec: cbnz	w0, #-956 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5df0: ldr	x8, [x19]
0xfffffff0086a5df4: ldr	w9, [x8, #5008]
0xfffffff0086a5df8: cbz	w9, #88 ; -> 0xfffffff0086a5e50 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x464
0xfffffff0086a5dfc: mov	x21, #0
0xfffffff0086a5e00: mov	w22, #5012
0xfffffff0086a5e04: mov	w23, #5076
0xfffffff0086a5e08: ldr	x0, [x19, #16]
0xfffffff0086a5e0c: add	x8, x8, x22
0xfffffff0086a5e10: ldr	w1, [x8, x21, lsl #2]
0xfffffff0086a5e14: bl	#400188 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a5e18: cbnz	w0, #-1000 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5e1c: cbz	x21, #32 ; -> 0xfffffff0086a5e3c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x450
0xfffffff0086a5e20: ldr	x0, [x19, #16]
0xfffffff0086a5e24: ldr	x8, [x19]
0xfffffff0086a5e28: add	x8, x8, x23
0xfffffff0086a5e2c: ldrb	w8, [x8, x21]
0xfffffff0086a5e30: and	w1, w8, #0x1
0xfffffff0086a5e34: bl	#399432 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5e38: cbnz	w0, #-1032 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5e3c: add	x21, x21, #1                    ; =1
0xfffffff0086a5e40: ldr	x8, [x19]
0xfffffff0086a5e44: ldr	w9, [x8, #5008]
0xfffffff0086a5e48: cmp	x21, x9
0xfffffff0086a5e4c: b.lo	#-68 ; -> 0xfffffff0086a5e08 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x41c
0xfffffff0086a5e50: ldr	x0, [x19, #16]
0xfffffff0086a5e54: mov	w9, #5092
0xfffffff0086a5e58: add	x8, x8, x9
0xfffffff0086a5e5c: ldrb	w8, [x8]
0xfffffff0086a5e60: and	w1, w8, #0x1
0xfffffff0086a5e64: bl	#399384 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5e68: cbnz	w0, #-1080 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5e6c: ldr	x8, [x19]
0xfffffff0086a5e70: mov	w9, #5092
0xfffffff0086a5e74: add	x8, x8, x9
0xfffffff0086a5e78: ldrb	w8, [x8]
0xfffffff0086a5e7c: tbz	w8, #0, #44 ; -> 0xfffffff0086a5ea8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x4bc
0xfffffff0086a5e80: ldr	x0, [x19, #16]
0xfffffff0086a5e84: bl	#400816 ; -> 0xfffffff008707c34 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x81c
0xfffffff0086a5e88: cbnz	w0, #-1112 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5e8c: mov	x0, x19
0xfffffff0086a5e90: bl	#2892 ; -> 0xfffffff0086a69dc __ZN8HEVC_VPS13vps_extensionEv
0xfffffff0086a5e94: cbnz	w0, #-1124 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5e98: ldr	x0, [x19, #16]
0xfffffff0086a5e9c: mov	w1, #0
0xfffffff0086a5ea0: bl	#399324 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a5ea4: cbnz	w0, #-1140 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5ea8: ldr	x0, [x19, #16]
0xfffffff0086a5eac: bl	#400600 ; -> 0xfffffff008707b84 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x76c
0xfffffff0086a5eb0: cbnz	w0, #-1152 ; -> 0xfffffff0086a5a30 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x44
0xfffffff0086a5eb4: ldr	x8, [x19, #16]
0xfffffff0086a5eb8: ldr	w8, [x8, #12]
0xfffffff0086a5ebc: add	w8, w8, #32                     ; =32
0xfffffff0086a5ec0: ldr	x9, [x19]
0xfffffff0086a5ec4: str	w8, [x9, #10952]
0xfffffff0086a5ec8: mov	w0, #193
0xfffffff0086a5ecc: mov	w1, #7
0xfffffff0086a5ed0: bl	#-63060 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a5ed4: cbz	w0, #116 ; -> 0xfffffff0086a5f48 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x55c
0xfffffff0086a5ed8: mov	w0, #193
0xfffffff0086a5edc: bl	#-63000 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a5ee0: mov	x21, x0
0xfffffff0086a5ee4: bl	#421224 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a5ee8: mov	x20, x0
0xfffffff0086a5eec: mov	w0, #7
0xfffffff0086a5ef0: bl	#-62964 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a5ef4: ldr	x8, [x19, #16]
0xfffffff0086a5ef8: ldr	w8, [x8, #8]
0xfffffff0086a5efc: adds	w9, w8, #7                      ; =7
0xfffffff0086a5f00: add	w10, w8, #14                    ; =14
0xfffffff0086a5f04: csel	w9, w10, w9, lt
0xfffffff0086a5f08: asr	w9, w9, #3
0xfffffff0086a5f0c: cbz	w21, #76 ; -> 0xfffffff0086a5f58 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x56c
0xfffffff0086a5f10: stp	x8, x9, [sp, #56]
0xfffffff0086a5f14: mov	w8, #964
0xfffffff0086a5f18: adrp	x9, #-20557824
0xfffffff0086a5f1c: add	x9, x9, #2676                   ; =2676
0xfffffff0086a5f20: stp	x8, x19, [sp, #40]
0xfffffff0086a5f24: adrp	x8, #-20557824
0xfffffff0086a5f28: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5f2c: stp	x8, x9, [sp, #24]
0xfffffff0086a5f30: str	x0, [sp, #16]
0xfffffff0086a5f34: mov	w8, #193
0xfffffff0086a5f38: adrp	x0, #-20557824
0xfffffff0086a5f3c: add	x0, x0, #2627                   ; =2627
0xfffffff0086a5f40: stp	x20, x8, [sp]
0xfffffff0086a5f44: bl	#614820 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a5f48: mov	w20, #0
0xfffffff0086a5f4c: b	#-876 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
0xfffffff0086a5f50: mov	w20, #-1001
0xfffffff0086a5f54: b	#-1312 ; -> 0xfffffff0086a5a34 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x48
0xfffffff0086a5f58: stp	x8, x9, [sp, #56]
0xfffffff0086a5f5c: mov	w8, #964
0xfffffff0086a5f60: adrp	x9, #-20557824
0xfffffff0086a5f64: add	x9, x9, #2676                   ; =2676
0xfffffff0086a5f68: stp	x8, x19, [sp, #40]
0xfffffff0086a5f6c: adrp	x8, #-20557824
0xfffffff0086a5f70: add	x8, x8, #2701                   ; =2701
0xfffffff0086a5f74: stp	x8, x9, [sp, #24]
0xfffffff0086a5f78: mov	w8, #193
0xfffffff0086a5f7c: stp	x8, x0, [sp, #8]
0xfffffff0086a5f80: str	x20, [sp]
0xfffffff0086a5f84: adrp	x0, #-21078016
0xfffffff0086a5f88: add	x0, x0, #2064                   ; =2064
0xfffffff0086a5f8c: adrp	x1, #-8863744
0xfffffff0086a5f90: ldr	x1, [x1, #1024]
0xfffffff0086a5f94: adrp	x3, #-20209664
0xfffffff0086a5f98: add	x3, x3, #3211                   ; =3211
0xfffffff0086a5f9c: mov	w2, #0
0xfffffff0086a5fa0: bl	#614504 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a5fa4: mov	w20, #0
0xfffffff0086a5fa8: b	#-968 ; -> 0xfffffff0086a5be0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x1f4
0xfffffff0086a5fac: hint	#34
0xfffffff0086a5fb0: pacibsp
0xfffffff0086a5fb4: stp	x28, x27, [sp, #-96]!
0xfffffff0086a5fb8: stp	x26, x25, [sp, #16]
0xfffffff0086a5fbc: stp	x24, x23, [sp, #32]
0xfffffff0086a5fc0: stp	x22, x21, [sp, #48]
0xfffffff0086a5fc4: stp	x20, x19, [sp, #64]
0xfffffff0086a5fc8: stp	x29, x30, [sp, #80]
0xfffffff0086a5fcc: add	x29, sp, #80                    ; =80
0xfffffff0086a5fd0: mov	w9, #8912
0xfffffff0086a5fd4: adrp	x17, #-8863744
0xfffffff0086a5fd8: add	x17, x17, #1136                 ; =1136
0xfffffff0086a5fdc: ldr	x16, [x17]
0xfffffff0086a5fe0: blraa	x16, x17
0xfffffff0086a5fe4: sub	sp, sp, #2, lsl #12             ; =8192
0xfffffff0086a5fe8: sub	sp, sp, #720                    ; =720
0xfffffff0086a5fec: mov	x21, x2
0xfffffff0086a5ff0: mov	x19, x1
0xfffffff0086a5ff4: mov	x20, x0
0xfffffff0086a5ff8: adrp	x8, #-8863744
0xfffffff0086a5ffc: ldr	x8, [x8, #1016]
0xfffffff0086a6000: ldr	x8, [x8]
0xfffffff0086a6004: stur	x8, [x29, #-96]
0xfffffff0086a6008: movi	v0.2d, #0000000000000000
0xfffffff0086a600c: str	q0, [sp, #8880]
0xfffffff0086a6010: str	q0, [sp, #8864]
0xfffffff0086a6014: str	q0, [sp, #8848]
0xfffffff0086a6018: str	q0, [sp, #8832]
0xfffffff0086a601c: str	q0, [sp, #8816]
0xfffffff0086a6020: str	q0, [sp, #8800]
0xfffffff0086a6024: str	q0, [sp, #8784]
0xfffffff0086a6028: str	q0, [sp, #8768]
0xfffffff0086a602c: str	q0, [sp, #8752]
0xfffffff0086a6030: str	q0, [sp, #8736]
0xfffffff0086a6034: str	q0, [sp, #8720]
0xfffffff0086a6038: str	q0, [sp, #8704]
0xfffffff0086a603c: str	q0, [sp, #8688]
0xfffffff0086a6040: str	q0, [sp, #8672]
0xfffffff0086a6044: str	q0, [sp, #8656]
0xfffffff0086a6048: str	q0, [sp, #8640]
0xfffffff0086a604c: str	q0, [sp, #8624]
0xfffffff0086a6050: str	q0, [sp, #8608]
0xfffffff0086a6054: str	q0, [sp, #8592]
0xfffffff0086a6058: str	q0, [sp, #8576]
0xfffffff0086a605c: str	q0, [sp, #8560]
0xfffffff0086a6060: str	q0, [sp, #8544]
0xfffffff0086a6064: str	q0, [sp, #8528]
0xfffffff0086a6068: str	q0, [sp, #8512]
0xfffffff0086a606c: str	q0, [sp, #8496]
0xfffffff0086a6070: str	q0, [sp, #8480]
0xfffffff0086a6074: str	q0, [sp, #8464]
0xfffffff0086a6078: str	q0, [sp, #8448]
0xfffffff0086a607c: str	q0, [sp, #8432]
0xfffffff0086a6080: str	q0, [sp, #8416]
0xfffffff0086a6084: str	q0, [sp, #8400]
0xfffffff0086a6088: str	q0, [sp, #8384]
0xfffffff0086a608c: add	x0, sp, #1, lsl #12             ; =4096
0xfffffff0086a6090: add	x0, x0, #192                    ; =192
0xfffffff0086a6094: mov	w1, #4096
0xfffffff0086a6098: bl	#614320 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0086a609c: movi	v0.2d, #0000000000000000
0xfffffff0086a60a0: str	q0, [sp, #4272]
0xfffffff0086a60a4: str	q0, [sp, #4256]
0xfffffff0086a60a8: str	q0, [sp, #4240]
0xfffffff0086a60ac: str	q0, [sp, #4224]
0xfffffff0086a60b0: str	q0, [sp, #4208]
0xfffffff0086a60b4: str	q0, [sp, #4192]
0xfffffff0086a60b8: str	q0, [sp, #4176]
0xfffffff0086a60bc: str	q0, [sp, #4160]
0xfffffff0086a60c0: add	x0, sp, #64                     ; =64
0xfffffff0086a60c4: mov	w1, #4096
0xfffffff0086a60c8: bl	#614272 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0086a60cc: ldr	x22, [x20]
0xfffffff0086a60d0: ldr	w8, [x22, #4]
0xfffffff0086a60d4: cmp	w8, #63                         ; =63
0xfffffff0086a60d8: b.hi	#1180 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a60dc: mov	x9, #0
0xfffffff0086a60e0: mov	w10, #6208
0xfffffff0086a60e4: add	x10, x22, x10
0xfffffff0086a60e8: add	x11, sp, #2, lsl #12            ; =8192
0xfffffff0086a60ec: add	x11, x11, #192                  ; =192
0xfffffff0086a60f0: mov	w12, #1
0xfffffff0086a60f4: mov	w14, #0
0xfffffff0086a60f8: and	x13, x9, #0xff
0xfffffff0086a60fc: ldr	x15, [x10, x13, lsl #3]
0xfffffff0086a6100: ldr	x16, [x11, x13, lsl #3]
0xfffffff0086a6104: lsl	x17, x12, x14
0xfffffff0086a6108: orr	x0, x16, x17
0xfffffff0086a610c: bic	x16, x16, x17
0xfffffff0086a6110: tst	x15, x17
0xfffffff0086a6114: csel	x16, x16, x0, eq
0xfffffff0086a6118: str	x16, [x11, x13, lsl #3]
0xfffffff0086a611c: cbz	w13, #48 ; -> 0xfffffff0086a614c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x760
0xfffffff0086a6120: mov	x0, #0
0xfffffff0086a6124: lsr	x1, x15, x0
0xfffffff0086a6128: tbz	w1, #0, #24 ; -> 0xfffffff0086a6140 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x754
0xfffffff0086a612c: ldr	x1, [x11, x0, lsl #3]
0xfffffff0086a6130: tst	x1, x17
0xfffffff0086a6134: b.eq	#12 ; -> 0xfffffff0086a6140 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x754
0xfffffff0086a6138: orr	x16, x16, x17
0xfffffff0086a613c: str	x16, [x11, x13, lsl #3]
0xfffffff0086a6140: add	x0, x0, #1                      ; =1
0xfffffff0086a6144: cmp	x9, x0
0xfffffff0086a6148: b.ne	#-36 ; -> 0xfffffff0086a6124 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x738
0xfffffff0086a614c: cmp	w14, w8
0xfffffff0086a6150: add	w14, w14, #1                    ; =1
0xfffffff0086a6154: b.lo	#-80 ; -> 0xfffffff0086a6104 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x718
0xfffffff0086a6158: add	x9, x9, #1                      ; =1
0xfffffff0086a615c: cmp	w13, w8
0xfffffff0086a6160: b.lo	#-108 ; -> 0xfffffff0086a60f4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x708
0xfffffff0086a6164: mov	w0, #0
0xfffffff0086a6168: mov	w9, #6139
0xfffffff0086a616c: mov	w10, #6208
0xfffffff0086a6170: mov	w11, #1
0xfffffff0086a6174: add	x12, sp, #2, lsl #12            ; =8192
0xfffffff0086a6178: add	x12, x12, #192                  ; =192
0xfffffff0086a617c: add	x13, sp, #1, lsl #12            ; =4096
0xfffffff0086a6180: add	x13, x13, #128                  ; =128
0xfffffff0086a6184: add	x14, sp, #1, lsl #12            ; =4096
0xfffffff0086a6188: add	x14, x14, #192                  ; =192
0xfffffff0086a618c: add	x15, x22, x9
0xfffffff0086a6190: add	x16, x15, w0, uxtb
0xfffffff0086a6194: ldrb	w17, [x16]
0xfffffff0086a6198: cmp	x17, #63                        ; =63
0xfffffff0086a619c: b.hi	#984 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a61a0: mov	w5, #0
0xfffffff0086a61a4: mov	w16, #0
0xfffffff0086a61a8: mov	w2, #0
0xfffffff0086a61ac: mov	w1, #0
0xfffffff0086a61b0: and	x0, x0, #0xff
0xfffffff0086a61b4: add	x3, x22, x10
0xfffffff0086a61b8: ldr	x3, [x3, x0, lsl #3]
0xfffffff0086a61bc: lsl	x4, x11, x0
0xfffffff0086a61c0: add	x6, x15, w5, uxtb
0xfffffff0086a61c4: ldrb	w6, [x6]
0xfffffff0086a61c8: lsl	x7, x11, x5
0xfffffff0086a61cc: tst	x3, x7
0xfffffff0086a61d0: b.eq	#16 ; -> 0xfffffff0086a61e0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7f4
0xfffffff0086a61d4: cmp	w1, #63                         ; =63
0xfffffff0086a61d8: b.hi	#924 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a61dc: add	w1, w1, #1                      ; =1
0xfffffff0086a61e0: ldr	x22, [x12, x0, lsl #3]
0xfffffff0086a61e4: tst	x22, x7
0xfffffff0086a61e8: b.eq	#16 ; -> 0xfffffff0086a61f8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x80c
0xfffffff0086a61ec: cmp	w2, #63                         ; =63
0xfffffff0086a61f0: b.hi	#900 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a61f4: add	w2, w2, #1                      ; =1
0xfffffff0086a61f8: and	x5, x5, #0xff
0xfffffff0086a61fc: ldr	x7, [x12, x5, lsl #3]
0xfffffff0086a6200: tst	x7, x4
0xfffffff0086a6204: b.eq	#52 ; -> 0xfffffff0086a6238 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x84c
0xfffffff0086a6208: cmp	w16, #63                        ; =63
0xfffffff0086a620c: b.hi	#872 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a6210: lsl	x7, x17, #6
0xfffffff0086a6214: add	x7, x7, w16, uxtw
0xfffffff0086a6218: add	w22, w16, #1                    ; =1
0xfffffff0086a621c: cmp	x7, w7, sxtw
0xfffffff0086a6220: add	x23, x14, w7, sxtw
0xfffffff0086a6224: add	x16, x14, x7
0xfffffff0086a6228: movk	x16, #11181, lsl #48
0xfffffff0086a622c: csel	x23, x23, x16, eq
0xfffffff0086a6230: strb	w6, [x23]
0xfffffff0086a6234: mov	x16, x22
0xfffffff0086a6238: add	w5, w5, #1                      ; =1
0xfffffff0086a623c: cmp	w8, w5, uxtb
0xfffffff0086a6240: b.hs	#-128 ; -> 0xfffffff0086a61c0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7d4
0xfffffff0086a6244: strb	w1, [x21, x17]
0xfffffff0086a6248: strb	w16, [x13, x17]
0xfffffff0086a624c: add	w0, w0, #1                      ; =1
0xfffffff0086a6250: ldr	x22, [x20]
0xfffffff0086a6254: ldr	w8, [x22, #4]
0xfffffff0086a6258: cmp	w8, w0, uxtb
0xfffffff0086a625c: b.hs	#-208 ; -> 0xfffffff0086a618c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x7a0
0xfffffff0086a6260: mov	w9, #0
0xfffffff0086a6264: mov	w23, #0
0xfffffff0086a6268: mov	x10, #0
0xfffffff0086a626c: mov	w11, #6139
0xfffffff0086a6270: add	x11, x22, x11
0xfffffff0086a6274: add	x12, sp, #64                    ; =64
0xfffffff0086a6278: add	x13, sp, #1, lsl #12            ; =4096
0xfffffff0086a627c: add	x13, x13, #128                  ; =128
0xfffffff0086a6280: add	x14, sp, #1, lsl #12            ; =4096
0xfffffff0086a6284: add	x14, x14, #64                   ; =64
0xfffffff0086a6288: add	x15, sp, #1, lsl #12            ; =4096
0xfffffff0086a628c: add	x15, x15, #192                  ; =192
0xfffffff0086a6290: mov	w17, #1
0xfffffff0086a6294: add	x16, x11, w9, uxtb
0xfffffff0086a6298: ldrb	w1, [x16]
0xfffffff0086a629c: cmp	x1, #63                         ; =63
0xfffffff0086a62a0: b.hi	#724 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a62a4: ldrb	w16, [x21, x1]
0xfffffff0086a62a8: cbnz	w16, #112 ; -> 0xfffffff0086a6318 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x92c
0xfffffff0086a62ac: and	x0, x23, #0xff
0xfffffff0086a62b0: lsl	x16, x0, #6
0xfffffff0086a62b4: strb	w1, [x12, x16]
0xfffffff0086a62b8: ldrb	w2, [x13, x1]
0xfffffff0086a62bc: cmp	w2, #64                         ; =64
0xfffffff0086a62c0: b.hi	#692 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a62c4: cbz	w2, #72 ; -> 0xfffffff0086a630c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x920
0xfffffff0086a62c8: mov	x4, #0
0xfffffff0086a62cc: mov	w3, #1
0xfffffff0086a62d0: add	x5, x15, x1, lsl #6
0xfffffff0086a62d4: ldrb	w5, [x5, x4]
0xfffffff0086a62d8: lsl	x6, x17, x5
0xfffffff0086a62dc: tst	x6, x10
0xfffffff0086a62e0: b.ne	#28 ; -> 0xfffffff0086a62fc __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x910
0xfffffff0086a62e4: cmp	w3, #63                         ; =63
0xfffffff0086a62e8: b.hi	#652 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a62ec: add	x7, x12, x0, lsl #6
0xfffffff0086a62f0: strb	w5, [x7, w3, uxtw]
0xfffffff0086a62f4: add	w3, w3, #1                      ; =1
0xfffffff0086a62f8: orr	x10, x6, x10
0xfffffff0086a62fc: add	x4, x4, #1                      ; =1
0xfffffff0086a6300: subs	x2, x2, #1                      ; =1
0xfffffff0086a6304: b.ne	#-52 ; -> 0xfffffff0086a62d0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x8e4
0xfffffff0086a6308: b	#8 ; -> 0xfffffff0086a6310 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x924
0xfffffff0086a630c: mov	w3, #1
0xfffffff0086a6310: add	w23, w23, #1                    ; =1
0xfffffff0086a6314: strb	w3, [x14, x0]
0xfffffff0086a6318: add	w9, w9, #1                      ; =1
0xfffffff0086a631c: cmp	w8, w9, uxtb
0xfffffff0086a6320: b.hs	#-140 ; -> 0xfffffff0086a6294 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x8a8
0xfffffff0086a6324: and	w24, w23, #0xff
0xfffffff0086a6328: cmp	w24, #2                         ; =2
0xfffffff0086a632c: b.lo	#40 ; -> 0xfffffff0086a6354 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x968
0xfffffff0086a6330: ldr	x0, [x20, #16]
0xfffffff0086a6334: mov	w8, #6720
0xfffffff0086a6338: add	x8, x22, x8
0xfffffff0086a633c: ldrb	w1, [x8]
0xfffffff0086a6340: bl	#398864 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
0xfffffff0086a6344: cbz	w0, #12 ; -> 0xfffffff0086a6350 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x964
0xfffffff0086a6348: mov	x22, x0
0xfffffff0086a634c: b	#556 ; -> 0xfffffff0086a6578 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb8c
0xfffffff0086a6350: ldr	x22, [x20]
0xfffffff0086a6354: mov	w8, #6720
0xfffffff0086a6358: add	x8, x22, x8
0xfffffff0086a635c: ldrb	w8, [x8]
0xfffffff0086a6360: cmp	w8, #64                         ; =64
0xfffffff0086a6364: b.hi	#528 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a6368: add	x21, x20, #24                   ; =24
0xfffffff0086a636c: mov	x0, x21
0xfffffff0086a6370: mov	w1, #4096
0xfffffff0086a6374: bl	#613588 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0086a6378: mov	w10, #0
0xfffffff0086a637c: mov	w9, #0
0xfffffff0086a6380: mov	w8, #0
0xfffffff0086a6384: add	x11, x22, #3964                 ; =3964
0xfffffff0086a6388: and	x10, x10, #0xff
0xfffffff0086a638c: add	x12, x11, x10, lsl #6
0xfffffff0086a6390: add	x12, x12, w9, uxtb
0xfffffff0086a6394: ldrb	w12, [x12]
0xfffffff0086a6398: tbz	w12, #0, #32 ; -> 0xfffffff0086a63b8 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9cc
0xfffffff0086a639c: add	x12, x21, x10, lsl #6
0xfffffff0086a63a0: eor	x16, x21, x12
0xfffffff0086a63a4: tst	x16, #0xffc0000000000000
0xfffffff0086a63a8: b.eq	#8 ; -> 0xfffffff0086a63b0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9c4
0xfffffff0086a63ac: movk	x12, #51362, lsl #48
0xfffffff0086a63b0: strb	w9, [x12, w8, uxtw]
0xfffffff0086a63b4: add	w8, w8, #1                      ; =1
0xfffffff0086a63b8: add	w9, w9, #1                      ; =1
0xfffffff0086a63bc: ldr	w12, [x22, #3956]
0xfffffff0086a63c0: cmp	w12, w9, uxtb
0xfffffff0086a63c4: b.hs	#-56 ; -> 0xfffffff0086a638c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x9a0
0xfffffff0086a63c8: strb	w8, [x19, x10]
0xfffffff0086a63cc: add	w10, w10, #1                    ; =1
0xfffffff0086a63d0: ldr	x22, [x20]
0xfffffff0086a63d4: ldr	w8, [x22, #3960]
0xfffffff0086a63d8: cmp	w8, w10, uxtb
0xfffffff0086a63dc: b.hs	#-96 ; -> 0xfffffff0086a637c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x990
0xfffffff0086a63e0: mov	w8, #6720
0xfffffff0086a63e4: add	x8, x22, x8
0xfffffff0086a63e8: ldrb	w8, [x8]
0xfffffff0086a63ec: cbz	w8, #384 ; -> 0xfffffff0086a656c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb80
0xfffffff0086a63f0: mov	w25, #0
0xfffffff0086a63f4: add	x10, sp, #1, lsl #12            ; =4096
0xfffffff0086a63f8: add	x10, x10, #64                   ; =64
0xfffffff0086a63fc: mov	w2, #6721
0xfffffff0086a6400: add	x26, sp, #64                    ; =64
0xfffffff0086a6404: mov	w9, #6720
0xfffffff0086a6408: and	w8, w23, #0xff
0xfffffff0086a640c: cmp	w8, #1                          ; =1
0xfffffff0086a6410: b.ls	#328 ; -> 0xfffffff0086a6558 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb6c
0xfffffff0086a6414: sxtb	x28, w25
0xfffffff0086a6418: add	w25, w25, #1                    ; =1
0xfffffff0086a641c: mov	w9, #1
0xfffffff0086a6420: mov	w8, #0
0xfffffff0086a6424: sxtb	x27, w9
0xfffffff0086a6428: add	x9, x10, w9, sxtb
0xfffffff0086a642c: ldrb	w9, [x9]
0xfffffff0086a6430: add	w8, w8, #1                      ; =1
0xfffffff0086a6434: cmp	w9, #1                          ; =1
0xfffffff0086a6438: lsr	w9, w9, #1
0xfffffff0086a643c: b.hi	#-12 ; -> 0xfffffff0086a6430 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa44
0xfffffff0086a6440: ldr	x0, [x20, #16]
0xfffffff0086a6444: ldr	x9, [x20]
0xfffffff0086a6448: add	x9, x9, x2
0xfffffff0086a644c: add	x10, x9, x28, lsl #6
0xfffffff0086a6450: eor	x16, x9, x10
0xfffffff0086a6454: tst	x16, #0xffc0000000000000
0xfffffff0086a6458: b.eq	#8 ; -> 0xfffffff0086a6460 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa74
0xfffffff0086a645c: movk	x10, #51362, lsl #48
0xfffffff0086a6460: ldrb	w1, [x10, x27]
0xfffffff0086a6464: and	w2, w8, #0xff
0xfffffff0086a6468: bl	#398504 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a646c: cbnz	w0, #-292 ; -> 0xfffffff0086a6348 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x95c
0xfffffff0086a6470: ldr	x10, [x20]
0xfffffff0086a6474: ldrb	w8, [x10, #3960]
0xfffffff0086a6478: add	w9, w25, w8
0xfffffff0086a647c: and	w8, w9, #0xff
0xfffffff0086a6480: cmp	w8, #63                         ; =63
0xfffffff0086a6484: b.hi	#240 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a6488: mov	x8, #0
0xfffffff0086a648c: mov	w2, #6721
0xfffffff0086a6490: add	x10, x10, x2
0xfffffff0086a6494: and	x9, x9, #0xff
0xfffffff0086a6498: mov	w11, #1
0xfffffff0086a649c: mov	w3, #64
0xfffffff0086a64a0: add	x12, x10, x28, lsl #6
0xfffffff0086a64a4: eor	x16, x10, x12
0xfffffff0086a64a8: tst	x16, #0xffc0000000000000
0xfffffff0086a64ac: b.eq	#8 ; -> 0xfffffff0086a64b4 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xac8
0xfffffff0086a64b0: movk	x12, #51362, lsl #48
0xfffffff0086a64b4: add	x12, x12, w11, uxtb
0xfffffff0086a64b8: ldrb	w13, [x12]
0xfffffff0086a64bc: cmp	w13, #64                        ; =64
0xfffffff0086a64c0: b.hi	#180 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a64c4: and	x11, x11, #0xff
0xfffffff0086a64c8: cbz	w13, #92 ; -> 0xfffffff0086a6524 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb38
0xfffffff0086a64cc: cmp	x8, #63                         ; =63
0xfffffff0086a64d0: b.hi	#164 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a64d4: mov	x13, #0
0xfffffff0086a64d8: cmp	x8, #64                         ; =64
0xfffffff0086a64dc: csel	x14, x8, x3, lo
0xfffffff0086a64e0: sub	x14, x14, #64                   ; =64
0xfffffff0086a64e4: mov	w15, #1
0xfffffff0086a64e8: mov	x17, x8
0xfffffff0086a64ec: add	x0, x26, x11, lsl #6
0xfffffff0086a64f0: ldrb	w0, [x0, x13]
0xfffffff0086a64f4: add	x1, x21, x9, lsl #6
0xfffffff0086a64f8: strb	w0, [x1, x17]
0xfffffff0086a64fc: ldrb	w16, [x12]
0xfffffff0086a6500: cmp	x15, x16
0xfffffff0086a6504: b.hs	#28 ; -> 0xfffffff0086a6520 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb34
0xfffffff0086a6508: add	x15, x15, #1                    ; =1
0xfffffff0086a650c: add	x13, x13, #1                    ; =1
0xfffffff0086a6510: add	x17, x17, #1                    ; =1
0xfffffff0086a6514: adds	x14, x14, #1                    ; =1
0xfffffff0086a6518: b.hs	#92 ; -> 0xfffffff0086a6574 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb88
0xfffffff0086a651c: b	#-48 ; -> 0xfffffff0086a64ec __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb00
0xfffffff0086a6520: add	x8, x8, x15
0xfffffff0086a6524: add	w11, w11, #1                    ; =1
0xfffffff0086a6528: and	w12, w11, #0xff
0xfffffff0086a652c: cmp	w12, w23, uxtb
0xfffffff0086a6530: b.lo	#-144 ; -> 0xfffffff0086a64a0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xab4
0xfffffff0086a6534: strb	w8, [x19, x9]
0xfffffff0086a6538: add	w9, w27, #1                     ; =1
0xfffffff0086a653c: cmp	w24, w9, sxtb
0xfffffff0086a6540: add	x10, sp, #1, lsl #12            ; =4096
0xfffffff0086a6544: add	x10, x10, #64                   ; =64
0xfffffff0086a6548: b.gt	#-296 ; -> 0xfffffff0086a6420 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa34
0xfffffff0086a654c: ldr	x22, [x20]
0xfffffff0086a6550: mov	w9, #6720
0xfffffff0086a6554: b	#8 ; -> 0xfffffff0086a655c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xb70
0xfffffff0086a6558: add	w25, w25, #1                    ; =1
0xfffffff0086a655c: add	x8, x22, x9
0xfffffff0086a6560: ldrb	w8, [x8]
0xfffffff0086a6564: cmp	w8, w25, sxtb
0xfffffff0086a6568: b.gt	#-352 ; -> 0xfffffff0086a6408 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xa1c
0xfffffff0086a656c: mov	w22, #0
0xfffffff0086a6570: b	#188 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
0xfffffff0086a6574: mov	w22, #-1001
0xfffffff0086a6578: mov	w0, #193
0xfffffff0086a657c: mov	w1, #4
0xfffffff0086a6580: bl	#-64772 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a6584: cbz	w0, #168 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
0xfffffff0086a6588: mov	w0, #193
0xfffffff0086a658c: bl	#-64712 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a6590: mov	x20, x0
0xfffffff0086a6594: bl	#419512 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a6598: mov	x19, x0
0xfffffff0086a659c: mov	w0, #4
0xfffffff0086a65a0: bl	#-64676 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a65a4: cbz	w20, #60 ; -> 0xfffffff0086a65e0 __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xbf4
0xfffffff0086a65a8: mov	w8, #324
0xfffffff0086a65ac: adrp	x9, #-20561920
0xfffffff0086a65b0: add	x9, x9, #2491                   ; =2491
0xfffffff0086a65b4: stp	x8, x22, [sp, #40]
0xfffffff0086a65b8: adrp	x8, #-20561920
0xfffffff0086a65bc: add	x8, x8, #2701                   ; =2701
0xfffffff0086a65c0: stp	x8, x9, [sp, #24]
0xfffffff0086a65c4: str	x0, [sp, #16]
0xfffffff0086a65c8: mov	w8, #193
0xfffffff0086a65cc: adrp	x0, #-20561920
0xfffffff0086a65d0: add	x0, x0, #2452                   ; =2452
0xfffffff0086a65d4: stp	x19, x8, [sp]
0xfffffff0086a65d8: bl	#613136 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a65dc: b	#80 ; -> 0xfffffff0086a662c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc40
0xfffffff0086a65e0: mov	x8, x22
0xfffffff0086a65e4: str	x8, [sp, #48]
0xfffffff0086a65e8: mov	w8, #324
0xfffffff0086a65ec: adrp	x9, #-20561920
0xfffffff0086a65f0: add	x9, x9, #2491                   ; =2491
0xfffffff0086a65f4: stp	x9, x8, [sp, #32]
0xfffffff0086a65f8: adrp	x8, #-20561920
0xfffffff0086a65fc: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6600: stp	x0, x8, [sp, #16]
0xfffffff0086a6604: mov	w8, #193
0xfffffff0086a6608: stp	x19, x8, [sp]
0xfffffff0086a660c: adrp	x0, #-21082112
0xfffffff0086a6610: add	x0, x0, #2064                   ; =2064
0xfffffff0086a6614: adrp	x1, #-8867840
0xfffffff0086a6618: ldr	x1, [x1, #1024]
0xfffffff0086a661c: adrp	x3, #-20213760
0xfffffff0086a6620: add	x3, x3, #3043                   ; =3043
0xfffffff0086a6624: mov	w2, #0
0xfffffff0086a6628: bl	#612832 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a662c: ldur	x8, [x29, #-96]
0xfffffff0086a6630: adrp	x9, #-8867840
0xfffffff0086a6634: ldr	x9, [x9, #1016]
0xfffffff0086a6638: ldr	x9, [x9]
0xfffffff0086a663c: cmp	x9, x8
0xfffffff0086a6640: b.ne	#44 ; -> 0xfffffff0086a666c __ZN8HEVC_VPS24video_parameter_set_rbspEv+0xc80
0xfffffff0086a6644: mov	x0, x22
0xfffffff0086a6648: add	sp, sp, #2, lsl #12             ; =8192
0xfffffff0086a664c: add	sp, sp, #720                    ; =720
0xfffffff0086a6650: ldp	x29, x30, [sp, #80]
0xfffffff0086a6654: ldp	x20, x19, [sp, #64]
0xfffffff0086a6658: ldp	x22, x21, [sp, #48]
0xfffffff0086a665c: ldp	x24, x23, [sp, #32]
0xfffffff0086a6660: ldp	x26, x25, [sp, #16]
0xfffffff0086a6664: ldp	x28, x27, [sp], #96
0xfffffff0086a6668: retab
0xfffffff0086a666c: bl	#612732 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
0xfffffff0086a6670: hint	#34
0xfffffff0086a6674: pacibsp
0xfffffff0086a6678: sub	sp, sp, #112                    ; =112
0xfffffff0086a667c: stp	x22, x21, [sp, #64]
0xfffffff0086a6680: stp	x20, x19, [sp, #80]
0xfffffff0086a6684: stp	x29, x30, [sp, #96]
0xfffffff0086a6688: add	x29, sp, #96                    ; =96
0xfffffff0086a668c: mov	x19, x0
0xfffffff0086a6690: ldr	x8, [x0, #8]
0xfffffff0086a6694: cbz	x8, #424 ; -> 0xfffffff0086a683c __ZN8HEVC_VPS7vps_vuiEv+0x1cc
0xfffffff0086a6698: ldr	x0, [x19, #16]
0xfffffff0086a669c: mov	w1, #0
0xfffffff0086a66a0: bl	#397276 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a66a4: cbnz	w0, #400 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66a8: ldr	x0, [x19, #16]
0xfffffff0086a66ac: mov	w1, #0
0xfffffff0086a66b0: bl	#397260 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a66b4: cbnz	w0, #384 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66b8: ldr	x0, [x19, #16]
0xfffffff0086a66bc: mov	w1, #0
0xfffffff0086a66c0: bl	#397244 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a66c4: cbnz	w0, #368 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66c8: ldr	x0, [x19, #16]
0xfffffff0086a66cc: mov	w1, #0
0xfffffff0086a66d0: bl	#397228 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a66d4: cbnz	w0, #352 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66d8: ldr	x0, [x19, #16]
0xfffffff0086a66dc: mov	w1, #1
0xfffffff0086a66e0: bl	#397212 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a66e4: cbnz	w0, #336 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66e8: ldr	x0, [x19, #16]
0xfffffff0086a66ec: mov	w1, #0
0xfffffff0086a66f0: mov	w2, #4
0xfffffff0086a66f4: bl	#397724 ; -> 0xfffffff008707890 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x478
0xfffffff0086a66f8: cbnz	w0, #316 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a66fc: ldp	x8, x0, [x19, #8]
0xfffffff0086a6700: ldr	w1, [x8, #20]
0xfffffff0086a6704: mov	w2, #3
0xfffffff0086a6708: bl	#397832 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a670c: cbnz	w0, #296 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6710: ldp	x8, x0, [x19, #8]
0xfffffff0086a6714: ldr	w1, [x8, #24]
0xfffffff0086a6718: bl	#397156 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a671c: cbnz	w0, #280 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6720: ldp	x8, x0, [x19, #8]
0xfffffff0086a6724: ldr	w1, [x8, #32]
0xfffffff0086a6728: mov	w2, #8
0xfffffff0086a672c: bl	#397796 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6730: cbnz	w0, #260 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6734: ldp	x8, x0, [x19, #8]
0xfffffff0086a6738: ldr	w1, [x8, #36]
0xfffffff0086a673c: mov	w2, #8
0xfffffff0086a6740: bl	#397776 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6744: cbnz	w0, #240 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6748: ldp	x8, x0, [x19, #8]
0xfffffff0086a674c: ldr	w1, [x8, #40]
0xfffffff0086a6750: mov	w2, #8
0xfffffff0086a6754: bl	#397756 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6758: cbnz	w0, #220 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a675c: ldr	x0, [x19, #16]
0xfffffff0086a6760: mov	w1, #0
0xfffffff0086a6764: bl	#397080 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6768: cbnz	w0, #204 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a676c: ldr	x9, [x19]
0xfffffff0086a6770: ldrb	w8, [x9, #1]
0xfffffff0086a6774: mov	w10, #1
0xfffffff0086a6778: bic	w8, w10, w8
0xfffffff0086a677c: ldr	w9, [x9, #4]
0xfffffff0086a6780: cmp	w9, w8
0xfffffff0086a6784: b.lt	#44 ; -> 0xfffffff0086a67b0 __ZN8HEVC_VPS7vps_vuiEv+0x140
0xfffffff0086a6788: sub	w21, w8, #1                     ; =1
0xfffffff0086a678c: ldr	x0, [x19, #16]
0xfffffff0086a6790: mov	w1, #0
0xfffffff0086a6794: bl	#397032 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6798: cbnz	w0, #156 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a679c: ldr	x8, [x19]
0xfffffff0086a67a0: ldr	w8, [x8, #4]
0xfffffff0086a67a4: add	w21, w21, #1                    ; =1
0xfffffff0086a67a8: cmp	w21, w8
0xfffffff0086a67ac: b.lt	#-32 ; -> 0xfffffff0086a678c __ZN8HEVC_VPS7vps_vuiEv+0x11c
0xfffffff0086a67b0: ldr	x0, [x19, #16]
0xfffffff0086a67b4: mov	w1, #0
0xfffffff0086a67b8: bl	#396996 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a67bc: cbnz	w0, #120 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a67c0: ldr	x9, [x19]
0xfffffff0086a67c4: ldrb	w8, [x9, #1]
0xfffffff0086a67c8: mov	w10, #1
0xfffffff0086a67cc: bic	w8, w10, w8
0xfffffff0086a67d0: ldr	w9, [x9, #4]
0xfffffff0086a67d4: cmp	w9, w8
0xfffffff0086a67d8: b.lt	#44 ; -> 0xfffffff0086a6804 __ZN8HEVC_VPS7vps_vuiEv+0x194
0xfffffff0086a67dc: sub	w21, w8, #1                     ; =1
0xfffffff0086a67e0: ldr	x0, [x19, #16]
0xfffffff0086a67e4: mov	w1, #0
0xfffffff0086a67e8: bl	#396948 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a67ec: cbnz	w0, #72 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a67f0: ldr	x8, [x19]
0xfffffff0086a67f4: ldr	w8, [x8, #4]
0xfffffff0086a67f8: add	w21, w21, #1                    ; =1
0xfffffff0086a67fc: cmp	w21, w8
0xfffffff0086a6800: b.lt	#-32 ; -> 0xfffffff0086a67e0 __ZN8HEVC_VPS7vps_vuiEv+0x170
0xfffffff0086a6804: ldr	x0, [x19, #16]
0xfffffff0086a6808: mov	w1, #0
0xfffffff0086a680c: bl	#396912 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6810: cbnz	w0, #36 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6814: ldr	x0, [x19, #16]
0xfffffff0086a6818: mov	w1, #0
0xfffffff0086a681c: bl	#396896 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6820: cbnz	w0, #20 ; -> 0xfffffff0086a6834 __ZN8HEVC_VPS7vps_vuiEv+0x1c4
0xfffffff0086a6824: ldr	x0, [x19, #16]
0xfffffff0086a6828: mov	w1, #0
0xfffffff0086a682c: bl	#396880 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6830: cbz	w0, #404 ; -> 0xfffffff0086a69c4 __ZN8HEVC_VPS7vps_vuiEv+0x354
0xfffffff0086a6834: mov	x20, x0
0xfffffff0086a6838: b	#192 ; -> 0xfffffff0086a68f8 __ZN8HEVC_VPS7vps_vuiEv+0x288
0xfffffff0086a683c: mov	w0, #193
0xfffffff0086a6840: mov	w1, #4
0xfffffff0086a6844: bl	#-65480 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a6848: cbz	w0, #172 ; -> 0xfffffff0086a68f4 __ZN8HEVC_VPS7vps_vuiEv+0x284
0xfffffff0086a684c: mov	w0, #193
0xfffffff0086a6850: bl	#-65420 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a6854: mov	x21, x0
0xfffffff0086a6858: bl	#418804 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a685c: mov	x20, x0
0xfffffff0086a6860: mov	w0, #4
0xfffffff0086a6864: bl	#-65384 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a6868: adrp	x8, #-20561920
0xfffffff0086a686c: add	x8, x8, #2594                   ; =2594
0xfffffff0086a6870: cbz	w21, #60 ; -> 0xfffffff0086a68ac __ZN8HEVC_VPS7vps_vuiEv+0x23c
0xfffffff0086a6874: stp	x8, x19, [sp, #48]
0xfffffff0086a6878: mov	w8, #336
0xfffffff0086a687c: adrp	x9, #-20561920
0xfffffff0086a6880: add	x9, x9, #2586                   ; =2586
0xfffffff0086a6884: stp	x9, x8, [sp, #32]
0xfffffff0086a6888: adrp	x8, #-20561920
0xfffffff0086a688c: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6890: stp	x0, x8, [sp, #16]
0xfffffff0086a6894: mov	w8, #193
0xfffffff0086a6898: adrp	x0, #-20561920
0xfffffff0086a689c: add	x0, x0, #2531                   ; =2531
0xfffffff0086a68a0: stp	x20, x8, [sp]
0xfffffff0086a68a4: bl	#612420 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a68a8: b	#76 ; -> 0xfffffff0086a68f4 __ZN8HEVC_VPS7vps_vuiEv+0x284
0xfffffff0086a68ac: stp	x8, x19, [sp, #48]
0xfffffff0086a68b0: mov	w8, #336
0xfffffff0086a68b4: adrp	x9, #-20561920
0xfffffff0086a68b8: add	x9, x9, #2586                   ; =2586
0xfffffff0086a68bc: stp	x9, x8, [sp, #32]
0xfffffff0086a68c0: adrp	x8, #-20561920
0xfffffff0086a68c4: add	x8, x8, #2701                   ; =2701
0xfffffff0086a68c8: stp	x0, x8, [sp, #16]
0xfffffff0086a68cc: mov	w8, #193
0xfffffff0086a68d0: stp	x20, x8, [sp]
0xfffffff0086a68d4: adrp	x0, #-21082112
0xfffffff0086a68d8: add	x0, x0, #2064                   ; =2064
0xfffffff0086a68dc: adrp	x1, #-8867840
0xfffffff0086a68e0: ldr	x1, [x1, #1024]
0xfffffff0086a68e4: adrp	x3, #-20213760
0xfffffff0086a68e8: add	x3, x3, #3081                   ; =3081
0xfffffff0086a68ec: mov	w2, #0
0xfffffff0086a68f0: bl	#612120 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a68f4: mov	w20, #-1001
0xfffffff0086a68f8: mov	w0, #193
0xfffffff0086a68fc: mov	w1, #4
0xfffffff0086a6900: bl	#-65668 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a6904: cbz	w0, #168 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c
0xfffffff0086a6908: mov	w0, #193
0xfffffff0086a690c: bl	#-65608 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a6910: mov	x21, x0
0xfffffff0086a6914: bl	#418616 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a6918: mov	x19, x0
0xfffffff0086a691c: mov	w0, #4
0xfffffff0086a6920: bl	#-65572 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a6924: cbz	w21, #60 ; -> 0xfffffff0086a6960 __ZN8HEVC_VPS7vps_vuiEv+0x2f0
0xfffffff0086a6928: mov	w8, #418
0xfffffff0086a692c: adrp	x9, #-20561920
0xfffffff0086a6930: add	x9, x9, #2586                   ; =2586
0xfffffff0086a6934: stp	x8, x20, [sp, #40]
0xfffffff0086a6938: adrp	x8, #-20561920
0xfffffff0086a693c: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6940: stp	x8, x9, [sp, #24]
0xfffffff0086a6944: str	x0, [sp, #16]
0xfffffff0086a6948: mov	w8, #193
0xfffffff0086a694c: adrp	x0, #-20561920
0xfffffff0086a6950: add	x0, x0, #2452                   ; =2452
0xfffffff0086a6954: stp	x19, x8, [sp]
0xfffffff0086a6958: bl	#612240 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a695c: b	#80 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c
0xfffffff0086a6960: mov	x8, x20
0xfffffff0086a6964: str	x8, [sp, #48]
0xfffffff0086a6968: mov	w8, #418
0xfffffff0086a696c: adrp	x9, #-20561920
0xfffffff0086a6970: add	x9, x9, #2586                   ; =2586
0xfffffff0086a6974: stp	x9, x8, [sp, #32]
0xfffffff0086a6978: adrp	x8, #-20561920
0xfffffff0086a697c: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6980: stp	x0, x8, [sp, #16]
0xfffffff0086a6984: mov	w8, #193
0xfffffff0086a6988: stp	x19, x8, [sp]
0xfffffff0086a698c: adrp	x0, #-21082112
0xfffffff0086a6990: add	x0, x0, #2064                   ; =2064
0xfffffff0086a6994: adrp	x1, #-8867840
0xfffffff0086a6998: ldr	x1, [x1, #1024]
0xfffffff0086a699c: adrp	x3, #-20213760
0xfffffff0086a69a0: add	x3, x3, #3135                   ; =3135
0xfffffff0086a69a4: mov	w2, #0
0xfffffff0086a69a8: bl	#611936 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a69ac: mov	x0, x20
0xfffffff0086a69b0: ldp	x29, x30, [sp, #96]
0xfffffff0086a69b4: ldp	x20, x19, [sp, #80]
0xfffffff0086a69b8: ldp	x22, x21, [sp, #64]
0xfffffff0086a69bc: add	sp, sp, #112                    ; =112
0xfffffff0086a69c0: retab
0xfffffff0086a69c4: ldr	x0, [x19, #16]
0xfffffff0086a69c8: mov	w1, #0
0xfffffff0086a69cc: bl	#396464 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a69d0: mov	x20, x0
0xfffffff0086a69d4: cbnz	w0, #-220 ; -> 0xfffffff0086a68f8 __ZN8HEVC_VPS7vps_vuiEv+0x288
0xfffffff0086a69d8: b	#-44 ; -> 0xfffffff0086a69ac __ZN8HEVC_VPS7vps_vuiEv+0x33c
0xfffffff0086a69dc: hint	#34
0xfffffff0086a69e0: pacibsp
0xfffffff0086a69e4: stp	x28, x27, [sp, #-96]!
0xfffffff0086a69e8: stp	x26, x25, [sp, #16]
0xfffffff0086a69ec: stp	x24, x23, [sp, #32]
0xfffffff0086a69f0: stp	x22, x21, [sp, #48]
0xfffffff0086a69f4: stp	x20, x19, [sp, #64]
0xfffffff0086a69f8: stp	x29, x30, [sp, #80]
0xfffffff0086a69fc: add	x29, sp, #80                    ; =80
0xfffffff0086a6a00: sub	sp, sp, #880                    ; =880
0xfffffff0086a6a04: mov	x19, x0
0xfffffff0086a6a08: adrp	x8, #-8867840
0xfffffff0086a6a0c: ldr	x8, [x8, #1016]
0xfffffff0086a6a10: ldr	x8, [x8]
0xfffffff0086a6a14: stur	x8, [x29, #-96]
0xfffffff0086a6a18: movi	v0.2d, #0000000000000000
0xfffffff0086a6a1c: stp	q0, q0, [x29, #-128]
0xfffffff0086a6a20: stp	q0, q0, [x29, #-160]
0xfffffff0086a6a24: ldr	x8, [x0]
0xfffffff0086a6a28: mov	w9, #10821
0xfffffff0086a6a2c: add	x9, x8, x9
0xfffffff0086a6a30: mov	w10, #6720
0xfffffff0086a6a34: add	x10, x8, x10
0xfffffff0086a6a38: ldrb	w21, [x8, #3960]
0xfffffff0086a6a3c: ldrb	w22, [x10]
0xfffffff0086a6a40: ldrb	w23, [x9]
0xfffffff0086a6a44: stp	q0, q0, [x29, #-192]
0xfffffff0086a6a48: stp	q0, q0, [x29, #-224]
0xfffffff0086a6a4c: stp	q0, q0, [sp, #704]
0xfffffff0086a6a50: stp	q0, q0, [sp, #672]
0xfffffff0086a6a54: stp	q0, q0, [sp, #640]
0xfffffff0086a6a58: stp	q0, q0, [sp, #608]
0xfffffff0086a6a5c: stp	q0, q0, [sp, #576]
0xfffffff0086a6a60: stp	q0, q0, [sp, #544]
0xfffffff0086a6a64: stp	q0, q0, [sp, #512]
0xfffffff0086a6a68: stp	q0, q0, [sp, #480]
0xfffffff0086a6a6c: stp	q0, q0, [sp, #448]
0xfffffff0086a6a70: stp	q0, q0, [sp, #416]
0xfffffff0086a6a74: stp	q0, q0, [sp, #384]
0xfffffff0086a6a78: stp	q0, q0, [sp, #352]
0xfffffff0086a6a7c: stp	q0, q0, [sp, #320]
0xfffffff0086a6a80: stp	q0, q0, [sp, #288]
0xfffffff0086a6a84: stp	q0, q0, [sp, #256]
0xfffffff0086a6a88: stp	q0, q0, [sp, #224]
0xfffffff0086a6a8c: stp	q0, q0, [sp, #192]
0xfffffff0086a6a90: stp	q0, q0, [sp, #160]
0xfffffff0086a6a94: stp	q0, q0, [sp, #128]
0xfffffff0086a6a98: ldr	w9, [x8, #4]
0xfffffff0086a6a9c: add	w25, w9, #1                     ; =1
0xfffffff0086a6aa0: cmp	w25, #2                         ; =2
0xfffffff0086a6aa4: mov	w10, #2
0xfffffff0086a6aa8: csinc	w24, w10, w9, hs
0xfffffff0086a6aac: stp	q0, q0, [sp, #96]
0xfffffff0086a6ab0: cbz	w9, #40 ; -> 0xfffffff0086a6ad8 __ZN8HEVC_VPS13vps_extensionEv+0xfc
0xfffffff0086a6ab4: ldrb	w9, [x8, #1]
0xfffffff0086a6ab8: tbz	w9, #0, #32 ; -> 0xfffffff0086a6ad8 __ZN8HEVC_VPS13vps_extensionEv+0xfc
0xfffffff0086a6abc: ldr	w2, [x8, #8]
0xfffffff0086a6ac0: ldr	x3, [x19, #16]
0xfffffff0086a6ac4: add	x0, x8, #16                     ; =16
0xfffffff0086a6ac8: mov	w1, #0
0xfffffff0086a6acc: bl	#570712 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
0xfffffff0086a6ad0: cbnz	w0, #32 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6ad4: ldr	x8, [x19]
0xfffffff0086a6ad8: ldr	x0, [x19, #16]
0xfffffff0086a6adc: mov	w9, #5095
0xfffffff0086a6ae0: add	x8, x8, x9
0xfffffff0086a6ae4: ldrb	w1, [x8]
0xfffffff0086a6ae8: bl	#396180 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6aec: cbz	w0, #112 ; -> 0xfffffff0086a6b5c __ZN8HEVC_VPS13vps_extensionEv+0x180
0xfffffff0086a6af0: mov	x20, x0
0xfffffff0086a6af4: mov	w0, #193
0xfffffff0086a6af8: mov	w1, #4
0xfffffff0086a6afc: bl	#-66176 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086a6b00: cbz	w0, #596 ; -> 0xfffffff0086a6d54 __ZN8HEVC_VPS13vps_extensionEv+0x378
0xfffffff0086a6b04: mov	w0, #193
0xfffffff0086a6b08: bl	#-66116 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086a6b0c: mov	x21, x0
0xfffffff0086a6b10: bl	#418108 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086a6b14: mov	x19, x0
0xfffffff0086a6b18: mov	w0, #4
0xfffffff0086a6b1c: bl	#-66080 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086a6b20: cbz	w21, #488 ; -> 0xfffffff0086a6d08 __ZN8HEVC_VPS13vps_extensionEv+0x32c
0xfffffff0086a6b24: mov	w8, #836
0xfffffff0086a6b28: adrp	x9, #-20561920
0xfffffff0086a6b2c: add	x9, x9, #2613                   ; =2613
0xfffffff0086a6b30: stp	x8, x20, [sp, #40]
0xfffffff0086a6b34: adrp	x8, #-20561920
0xfffffff0086a6b38: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6b3c: stp	x8, x9, [sp, #24]
0xfffffff0086a6b40: str	x0, [sp, #16]
0xfffffff0086a6b44: mov	w8, #193
0xfffffff0086a6b48: adrp	x0, #-20561920
0xfffffff0086a6b4c: add	x0, x0, #2452                   ; =2452
0xfffffff0086a6b50: stp	x19, x8, [sp]
0xfffffff0086a6b54: bl	#611732 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086a6b58: b	#508 ; -> 0xfffffff0086a6d54 __ZN8HEVC_VPS13vps_extensionEv+0x378
0xfffffff0086a6b5c: mov	w27, #0
0xfffffff0086a6b60: mov	w26, #0
0xfffffff0086a6b64: add	w8, w21, w22
0xfffffff0086a6b68: add	w22, w8, #1                     ; =1
0xfffffff0086a6b6c: add	w23, w22, w23
0xfffffff0086a6b70: ldr	x8, [x19]
0xfffffff0086a6b74: ldrh	w8, [x8, #5096]
0xfffffff0086a6b78: lsr	w8, w8, w27
0xfffffff0086a6b7c: and	w21, w8, #0x1
0xfffffff0086a6b80: ldr	x0, [x19, #16]
0xfffffff0086a6b84: mov	x1, x21
0xfffffff0086a6b88: bl	#396020 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6b8c: cbnz	w0, #-156 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6b90: add	w26, w21, w26
0xfffffff0086a6b94: add	w27, w27, #1                    ; =1
0xfffffff0086a6b98: cmp	w27, #16                        ; =16
0xfffffff0086a6b9c: b.ne	#-44 ; -> 0xfffffff0086a6b70 __ZN8HEVC_VPS13vps_extensionEv+0x194
0xfffffff0086a6ba0: ldr	x8, [x19]
0xfffffff0086a6ba4: mov	w9, #5095
0xfffffff0086a6ba8: add	x9, x8, x9
0xfffffff0086a6bac: ldrb	w9, [x9]
0xfffffff0086a6bb0: sub	w10, w26, w9
0xfffffff0086a6bb4: cmp	w10, #16                        ; =16
0xfffffff0086a6bb8: b.gt	#2932 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
0xfffffff0086a6bbc: str	x23, [sp, #88]
0xfffffff0086a6bc0: cmp	w26, w9
0xfffffff0086a6bc4: b.ls	#72 ; -> 0xfffffff0086a6c0c __ZN8HEVC_VPS13vps_extensionEv+0x230
0xfffffff0086a6bc8: mov	x21, #0
0xfffffff0086a6bcc: mov	w27, #5098
0xfffffff0086a6bd0: mov	w28, #5095
0xfffffff0086a6bd4: sxtw	x23, w26
0xfffffff0086a6bd8: ldr	x0, [x19, #16]
0xfffffff0086a6bdc: add	x8, x8, x27
0xfffffff0086a6be0: ldrb	w1, [x8, x21]
0xfffffff0086a6be4: mov	w2, #3
0xfffffff0086a6be8: bl	#396584 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6bec: cbnz	w0, #-252 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6bf0: add	x21, x21, #1                    ; =1
0xfffffff0086a6bf4: ldr	x8, [x19]
0xfffffff0086a6bf8: add	x9, x8, x28
0xfffffff0086a6bfc: ldrb	w9, [x9]
0xfffffff0086a6c00: sub	x9, x23, x9
0xfffffff0086a6c04: cmp	x21, x9
0xfffffff0086a6c08: b.lt	#-48 ; -> 0xfffffff0086a6bd8 __ZN8HEVC_VPS13vps_extensionEv+0x1fc
0xfffffff0086a6c0c: ldr	x0, [x19, #16]
0xfffffff0086a6c10: mov	w9, #6138
0xfffffff0086a6c14: add	x8, x8, x9
0xfffffff0086a6c18: ldrb	w8, [x8]
0xfffffff0086a6c1c: and	w1, w8, #0x1
0xfffffff0086a6c20: bl	#395868 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6c24: cbnz	w0, #-308 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6c28: ldr	x8, [x19]
0xfffffff0086a6c2c: ldr	w9, [x8, #4]
0xfffffff0086a6c30: cmp	w9, #63                         ; =63
0xfffffff0086a6c34: b.hi	#2808 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
0xfffffff0086a6c38: cbz	w9, #344 ; -> 0xfffffff0086a6d90 __ZN8HEVC_VPS13vps_extensionEv+0x3b4
0xfffffff0086a6c3c: mov	w21, #1
0xfffffff0086a6c40: mov	w23, #6138
0xfffffff0086a6c44: mov	w27, #5114
0xfffffff0086a6c48: mov	w28, #5098
0xfffffff0086a6c4c: str	x22, [sp, #80]
0xfffffff0086a6c50: add	x9, x8, x23
0xfffffff0086a6c54: ldrb	w9, [x9]
0xfffffff0086a6c58: tbz	w9, #0, #36 ; -> 0xfffffff0086a6c7c __ZN8HEVC_VPS13vps_extensionEv+0x2a0
0xfffffff0086a6c5c: ldr	x0, [x19, #16]
0xfffffff0086a6c60: mov	w9, #6139
0xfffffff0086a6c64: add	x8, x8, x9
0xfffffff0086a6c68: ldrb	w1, [x8, x21]
0xfffffff0086a6c6c: mov	w2, #6
0xfffffff0086a6c70: bl	#396448 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6c74: cbnz	w0, #-388 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6c78: ldr	x8, [x19]
0xfffffff0086a6c7c: mov	w9, #5095
0xfffffff0086a6c80: add	x9, x8, x9
0xfffffff0086a6c84: ldrb	w9, [x9]
0xfffffff0086a6c88: cbz	w9, #24 ; -> 0xfffffff0086a6ca0 __ZN8HEVC_VPS13vps_extensionEv+0x2c4
0xfffffff0086a6c8c: ldrsw	x9, [x8, #4]
0xfffffff0086a6c90: cmp	x21, x9
0xfffffff0086a6c94: add	x21, x21, #1                    ; =1
0xfffffff0086a6c98: b.lt	#-72 ; -> 0xfffffff0086a6c50 __ZN8HEVC_VPS13vps_extensionEv+0x274
0xfffffff0086a6c9c: b	#244 ; -> 0xfffffff0086a6d90 __ZN8HEVC_VPS13vps_extensionEv+0x3b4
0xfffffff0086a6ca0: cmp	w26, #16                        ; =16
0xfffffff0086a6ca4: b.hi	#2696 ; -> 0xfffffff0086a772c __ZN8HEVC_VPS13vps_extensionEv+0xd50
0xfffffff0086a6ca8: cbz	w26, #-28 ; -> 0xfffffff0086a6c8c __ZN8HEVC_VPS13vps_extensionEv+0x2b0
0xfffffff0086a6cac: mov	x23, #0
0xfffffff0086a6cb0: mov	x22, x26
0xfffffff0086a6cb4: ldr	x0, [x19, #16]
0xfffffff0086a6cb8: ldr	x8, [x19]
0xfffffff0086a6cbc: add	x9, x8, x27
0xfffffff0086a6cc0: add	x10, x9, x21, lsl #4
0xfffffff0086a6cc4: eor	x16, x9, x10
0xfffffff0086a6cc8: tst	x16, #0xffc0000000000000
0xfffffff0086a6ccc: b.eq	#8 ; -> 0xfffffff0086a6cd4 __ZN8HEVC_VPS13vps_extensionEv+0x2f8
0xfffffff0086a6cd0: movk	x10, #51362, lsl #48
0xfffffff0086a6cd4: ldrb	w1, [x10, x23]
0xfffffff0086a6cd8: add	x8, x8, x28
0xfffffff0086a6cdc: ldrb	w8, [x8, x23]
0xfffffff0086a6ce0: add	w2, w8, #1                      ; =1
0xfffffff0086a6ce4: bl	#396332 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6ce8: cbnz	w0, #-504 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6cec: add	x23, x23, #1                    ; =1
0xfffffff0086a6cf0: subs	x22, x22, #1                    ; =1
0xfffffff0086a6cf4: b.ne	#-64 ; -> 0xfffffff0086a6cb4 __ZN8HEVC_VPS13vps_extensionEv+0x2d8
0xfffffff0086a6cf8: ldr	x8, [x19]
0xfffffff0086a6cfc: ldr	x22, [sp, #80]
0xfffffff0086a6d00: mov	w23, #6138
0xfffffff0086a6d04: b	#-120 ; -> 0xfffffff0086a6c8c __ZN8HEVC_VPS13vps_extensionEv+0x2b0
0xfffffff0086a6d08: mov	x8, x20
0xfffffff0086a6d0c: str	x8, [sp, #48]
0xfffffff0086a6d10: mov	w8, #836
0xfffffff0086a6d14: adrp	x9, #-20561920
0xfffffff0086a6d18: add	x9, x9, #2613                   ; =2613
0xfffffff0086a6d1c: stp	x9, x8, [sp, #32]
0xfffffff0086a6d20: adrp	x8, #-20561920
0xfffffff0086a6d24: add	x8, x8, #2701                   ; =2701
0xfffffff0086a6d28: stp	x0, x8, [sp, #16]
0xfffffff0086a6d2c: mov	w8, #193
0xfffffff0086a6d30: stp	x19, x8, [sp]
0xfffffff0086a6d34: adrp	x0, #-21082112
0xfffffff0086a6d38: add	x0, x0, #2064                   ; =2064
0xfffffff0086a6d3c: adrp	x1, #-8867840
0xfffffff0086a6d40: ldr	x1, [x1, #1024]
0xfffffff0086a6d44: adrp	x3, #-20213760
0xfffffff0086a6d48: add	x3, x3, #3173                   ; =3173
0xfffffff0086a6d4c: mov	w2, #0
0xfffffff0086a6d50: bl	#611000 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086a6d54: ldur	x8, [x29, #-96]
0xfffffff0086a6d58: adrp	x9, #-8867840
0xfffffff0086a6d5c: ldr	x9, [x9, #1016]
0xfffffff0086a6d60: ldr	x9, [x9]
0xfffffff0086a6d64: cmp	x9, x8
0xfffffff0086a6d68: b.ne	#2508 ; -> 0xfffffff0086a7734 __ZN8HEVC_VPS13vps_extensionEv+0xd58
0xfffffff0086a6d6c: mov	x0, x20
0xfffffff0086a6d70: add	sp, sp, #880                    ; =880
0xfffffff0086a6d74: ldp	x29, x30, [sp, #80]
0xfffffff0086a6d78: ldp	x20, x19, [sp, #64]
0xfffffff0086a6d7c: ldp	x22, x21, [sp, #48]
0xfffffff0086a6d80: ldp	x24, x23, [sp, #32]
0xfffffff0086a6d84: ldp	x26, x25, [sp, #16]
0xfffffff0086a6d88: ldp	x28, x27, [sp], #96
0xfffffff0086a6d8c: retab
0xfffffff0086a6d90: ldr	x0, [x19, #16]
0xfffffff0086a6d94: mov	w9, #6203
0xfffffff0086a6d98: add	x8, x8, x9
0xfffffff0086a6d9c: ldrb	w1, [x8]
0xfffffff0086a6da0: mov	w2, #4
0xfffffff0086a6da4: bl	#396140 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6da8: cbnz	w0, #-696 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6dac: mov	x28, x22
0xfffffff0086a6db0: ldr	x8, [x19]
0xfffffff0086a6db4: mov	w9, #6203
0xfffffff0086a6db8: add	x9, x8, x9
0xfffffff0086a6dbc: ldrb	w9, [x9]
0xfffffff0086a6dc0: cmp	w9, #0                          ; =0
0xfffffff0086a6dc4: ccmp	w25, #0, #4, ne
0xfffffff0086a6dc8: b.eq	#64 ; -> 0xfffffff0086a6e08 __ZN8HEVC_VPS13vps_extensionEv+0x42c
0xfffffff0086a6dcc: mov	x21, #0
0xfffffff0086a6dd0: mov	w23, #6204
0xfffffff0086a6dd4: mov	w22, #6203
0xfffffff0086a6dd8: ldr	x0, [x19, #16]
0xfffffff0086a6ddc: ldr	x8, [x19]
0xfffffff0086a6de0: add	x9, x8, x23
0xfffffff0086a6de4: ldrb	w1, [x9, x21]
0xfffffff0086a6de8: add	x8, x8, x22
0xfffffff0086a6dec: ldrb	w2, [x8]
0xfffffff0086a6df0: bl	#396064 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
0xfffffff0086a6df4: cbnz	w0, #-772 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6df8: add	x21, x21, #1                    ; =1
0xfffffff0086a6dfc: subs	x24, x24, #1                    ; =1
0xfffffff0086a6e00: b.ne	#-40 ; -> 0xfffffff0086a6dd8 __ZN8HEVC_VPS13vps_extensionEv+0x3fc
0xfffffff0086a6e04: ldr	x8, [x19]
0xfffffff0086a6e08: ldr	w8, [x8, #4]
0xfffffff0086a6e0c: cmp	w8, #1                          ; =1
0xfffffff0086a6e10: b.lt	#80 ; -> 0xfffffff0086a6e60 __ZN8HEVC_VPS13vps_extensionEv+0x484
0xfffffff0086a6e14: mov	w21, #1
0xfffffff0086a6e18: mov	w24, #6208
0xfffffff0086a6e1c: mov	x22, #0
0xfffffff0086a6e20: ldr	x0, [x19, #16]
0xfffffff0086a6e24: ldr	x8, [x19]
0xfffffff0086a6e28: add	x8, x8, x24
0xfffffff0086a6e2c: ldr	x8, [x8, x21, lsl #3]
0xfffffff0086a6e30: lsr	x8, x8, x22
0xfffffff0086a6e34: and	w1, w8, #0x1
0xfffffff0086a6e38: bl	#395332 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
0xfffffff0086a6e3c: cbnz	w0, #-844 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6e40: add	x22, x22, #1                    ; =1
0xfffffff0086a6e44: cmp	x21, x22
0xfffffff0086a6e48: b.ne	#-40 ; -> 0xfffffff0086a6e20 __ZN8HEVC_VPS13vps_extensionEv+0x444
0xfffffff0086a6e4c: ldr	x8, [x19]
0xfffffff0086a6e50: ldrsw	x8, [x8, #4]
0xfffffff0086a6e54: cmp	x21, x8
0xfffffff0086a6e58: add	x21, x21, #1                    ; =1
0xfffffff0086a6e5c: b.lt	#-64 ; -> 0xfffffff0086a6e1c __ZN8HEVC_VPS13vps_extensionEv+0x440
0xfffffff0086a6e60: sub	x1, x29, #160                   ; =160
0xfffffff0086a6e64: add	x2, sp, #96                     ; =96
0xfffffff0086a6e68: mov	x0, x19
0xfffffff0086a6e6c: bl	#-3776 ; -> 0xfffffff0086a5fac __ZN8HEVC_VPS24video_parameter_set_rbspEv+0x5c0
0xfffffff0086a6e70: cbnz	w0, #-896 ; -> 0xfffffff0086a6af0 __ZN8HEVC_VPS13vps_extensionEv+0x114
0xfffffff0086a6e74: ldr	x0, [x19, #16]
0xfffffff0086a6e78: ldr	x8, [x19]
0xfffffff0086a6e7c: mov	w9, #10817
