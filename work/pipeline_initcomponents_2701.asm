00000000fffffff0086f9100 <__ZN12AVE_Pipeline14InitComponentsEv>:
fffffff0086f9100: hint	#34
fffffff0086f9104: pacibsp
fffffff0086f9108: sub	sp, sp, #160                    ; =160
fffffff0086f910c: stp	x24, x23, [sp, #96]
fffffff0086f9110: stp	x22, x21, [sp, #112]
fffffff0086f9114: stp	x20, x19, [sp, #128]
fffffff0086f9118: stp	x29, x30, [sp, #144]
fffffff0086f911c: add	x29, sp, #144                   ; =144
fffffff0086f9120: mov	x19, x0
fffffff0086f9124: mov	w0, #127
fffffff0086f9128: mov	w1, #6
fffffff0086f912c: bl	#-403632	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f9130: cbz	w0, #160	 ; -> 0xfffffff0086f91d0 __ZN12AVE_Pipeline14InitComponentsEv+0xd0
fffffff0086f9134: mov	w0, #127
fffffff0086f9138: bl	#-403572	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f913c: mov	x21, x0
fffffff0086f9140: bl	#80652	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f9144: mov	x20, x0
fffffff0086f9148: mov	w0, #6
fffffff0086f914c: bl	#-403536	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f9150: ldr	x8, [x19]
fffffff0086f9154: cbz	w21, #56	 ; -> 0xfffffff0086f918c __ZN12AVE_Pipeline14InitComponentsEv+0x8c
fffffff0086f9158: stp	x19, x8, [sp, #40]
fffffff0086f915c: adrp	x8, #-21078016
fffffff0086f9160: add	x9, x8, #177                    ; =177
fffffff0086f9164: adrp	x8, #-20856832
fffffff0086f9168: add	x8, x8, #533                    ; =533
fffffff0086f916c: stp	x8, x9, [sp, #24]
fffffff0086f9170: str	x0, [sp, #16]
fffffff0086f9174: mov	w8, #127
fffffff0086f9178: adrp	x0, #-21110784
fffffff0086f917c: add	x0, x0, #1935                   ; =1935
fffffff0086f9180: stp	x20, x8, [sp]
fffffff0086f9184: bl	#274276	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f9188: b	#72	 ; -> 0xfffffff0086f91d0 __ZN12AVE_Pipeline14InitComponentsEv+0xd0
fffffff0086f918c: stp	x19, x8, [sp, #40]
fffffff0086f9190: adrp	x8, #-21078016
fffffff0086f9194: add	x9, x8, #177                    ; =177
fffffff0086f9198: adrp	x8, #-20856832
fffffff0086f919c: add	x8, x8, #533                    ; =533
fffffff0086f91a0: stp	x8, x9, [sp, #24]
fffffff0086f91a4: mov	w8, #127
fffffff0086f91a8: stp	x8, x0, [sp, #8]
fffffff0086f91ac: str	x20, [sp]
fffffff0086f91b0: adrp	x0, #-21422080
fffffff0086f91b4: add	x0, x0, #2064                   ; =2064
fffffff0086f91b8: adrp	x1, #-9207808
fffffff0086f91bc: ldr	x1, [x1, #1024]
fffffff0086f91c0: adrp	x3, #-20484096
fffffff0086f91c4: add	x3, x3, #1117                   ; =1117
fffffff0086f91c8: mov	w2, #0
fffffff0086f91cc: bl	#273980	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f91d0: ldr	x0, [x19, #8]
fffffff0086f91d4: bl	#-1484032	 ; -> 0xfffffff00858ecd4 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x2c4
fffffff0086f91d8: ldr	w8, [x19, #28]
fffffff0086f91dc: cmp	w8, #1                          ; =1
fffffff0086f91e0: b.lt	#68	 ; -> 0xfffffff0086f9224 __ZN12AVE_Pipeline14InitComponentsEv+0x124
fffffff0086f91e4: mov	x24, #0
fffffff0086f91e8: add	x21, x19, #32                   ; =32
fffffff0086f91ec: ldr	x22, [x21, x24, lsl #3]
fffffff0086f91f0: ldr	x16, [x22]
fffffff0086f91f4: mov	x17, x22
fffffff0086f91f8: movk	x17, #33523, lsl #48
fffffff0086f91fc: autda	x16, x17
fffffff0086f9200: ldr	x8, [x16, #48]!
fffffff0086f9204: mov	x0, x22
fffffff0086f9208: movk	x16, #44476, lsl #48
fffffff0086f920c: blraa	x8, x16
fffffff0086f9210: cbnz	w0, #140	 ; -> 0xfffffff0086f929c __ZN12AVE_Pipeline14InitComponentsEv+0x19c
fffffff0086f9214: add	x24, x24, #1                    ; =1
fffffff0086f9218: ldrsw	x8, [x19, #28]
fffffff0086f921c: cmp	x24, x8
fffffff0086f9220: b.lt	#-52	 ; -> 0xfffffff0086f91ec __ZN12AVE_Pipeline14InitComponentsEv+0xec
fffffff0086f9224: mov	w20, #0
fffffff0086f9228: ldr	x0, [x19, #8]
fffffff0086f922c: bl	#-1484056	 ; -> 0xfffffff00858ed14 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x304
fffffff0086f9230: mov	w0, #127
fffffff0086f9234: mov	w1, #6
fffffff0086f9238: bl	#-403900	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f923c: cbz	w0, #288	 ; -> 0xfffffff0086f935c __ZN12AVE_Pipeline14InitComponentsEv+0x25c
fffffff0086f9240: mov	w0, #127
fffffff0086f9244: bl	#-403840	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f9248: mov	x22, x0
fffffff0086f924c: bl	#80384	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f9250: mov	x21, x0
fffffff0086f9254: mov	w0, #6
fffffff0086f9258: bl	#-403804	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f925c: ldr	x8, [x19]
fffffff0086f9260: mov	x9, x20
fffffff0086f9264: cbz	w22, #180	 ; -> 0xfffffff0086f9318 __ZN12AVE_Pipeline14InitComponentsEv+0x218
fffffff0086f9268: stp	x8, x9, [sp, #48]
fffffff0086f926c: adrp	x8, #-21078016
fffffff0086f9270: add	x8, x8, #177                    ; =177
fffffff0086f9274: stp	x8, x19, [sp, #32]
fffffff0086f9278: adrp	x8, #-20856832
fffffff0086f927c: add	x8, x8, #533                    ; =533
fffffff0086f9280: stp	x0, x8, [sp, #16]
fffffff0086f9284: mov	w8, #127
fffffff0086f9288: adrp	x0, #-21110784
fffffff0086f928c: add	x0, x0, #2023                   ; =2023
fffffff0086f9290: stp	x21, x8, [sp]
fffffff0086f9294: bl	#274004	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f9298: b	#196	 ; -> 0xfffffff0086f935c __ZN12AVE_Pipeline14InitComponentsEv+0x25c
fffffff0086f929c: mov	x20, x0
fffffff0086f92a0: mov	w0, #127
fffffff0086f92a4: mov	w1, #4
fffffff0086f92a8: bl	#-404012	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f92ac: cbz	w0, #-132	 ; -> 0xfffffff0086f9228 __ZN12AVE_Pipeline14InitComponentsEv+0x128
fffffff0086f92b0: mov	w0, #127
fffffff0086f92b4: bl	#-403952	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f92b8: mov	x23, x0
fffffff0086f92bc: bl	#80272	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f92c0: mov	x21, x0
fffffff0086f92c4: mov	w0, #4
fffffff0086f92c8: bl	#-403916	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f92cc: ldr	x8, [x19]
fffffff0086f92d0: ldr	x9, [x22, #8]
fffffff0086f92d4: cbz	w23, #164	 ; -> 0xfffffff0086f9378 __ZN12AVE_Pipeline14InitComponentsEv+0x278
fffffff0086f92d8: stp	x24, x20, [sp, #80]
fffffff0086f92dc: stp	x22, x9, [sp, #64]
fffffff0086f92e0: stp	x19, x8, [sp, #48]
fffffff0086f92e4: adrp	x8, #-21106688
fffffff0086f92e8: add	x8, x8, #2322                   ; =2322
fffffff0086f92ec: mov	w9, #568
fffffff0086f92f0: stp	x9, x8, [sp, #32]
fffffff0086f92f4: adrp	x8, #-21078016
fffffff0086f92f8: add	x8, x8, #177                    ; =177
fffffff0086f92fc: stp	x0, x8, [sp, #16]
fffffff0086f9300: mov	w8, #127
fffffff0086f9304: adrp	x0, #-20860928
fffffff0086f9308: add	x0, x0, #3662                   ; =3662
fffffff0086f930c: stp	x21, x8, [sp]
fffffff0086f9310: bl	#273880	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f9314: b	#-236	 ; -> 0xfffffff0086f9228 __ZN12AVE_Pipeline14InitComponentsEv+0x128
fffffff0086f9318: stp	x8, x9, [sp, #48]
fffffff0086f931c: adrp	x8, #-21078016
fffffff0086f9320: add	x8, x8, #177                    ; =177
fffffff0086f9324: stp	x8, x19, [sp, #32]
fffffff0086f9328: adrp	x8, #-20856832
fffffff0086f932c: add	x8, x8, #533                    ; =533
fffffff0086f9330: stp	x0, x8, [sp, #16]
fffffff0086f9334: mov	w8, #127
fffffff0086f9338: stp	x21, x8, [sp]
fffffff0086f933c: adrp	x0, #-21422080
fffffff0086f9340: add	x0, x0, #2064                   ; =2064
fffffff0086f9344: adrp	x1, #-9207808
fffffff0086f9348: ldr	x1, [x1, #1024]
fffffff0086f934c: adrp	x3, #-20484096
fffffff0086f9350: add	x3, x3, #1225                   ; =1225
fffffff0086f9354: mov	w2, #0
fffffff0086f9358: bl	#273584	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f935c: mov	x0, x20
fffffff0086f9360: ldp	x29, x30, [sp, #144]
fffffff0086f9364: ldp	x20, x19, [sp, #128]
fffffff0086f9368: ldp	x22, x21, [sp, #112]
fffffff0086f936c: ldp	x24, x23, [sp, #96]
fffffff0086f9370: add	sp, sp, #160                    ; =160
fffffff0086f9374: retab
fffffff0086f9378: mov	x10, x20
fffffff0086f937c: stp	x24, x10, [sp, #80]
fffffff0086f9380: stp	x22, x9, [sp, #64]
fffffff0086f9384: stp	x19, x8, [sp, #48]
fffffff0086f9388: adrp	x8, #-21106688
fffffff0086f938c: add	x8, x8, #2322                   ; =2322
fffffff0086f9390: mov	w9, #568
fffffff0086f9394: stp	x9, x8, [sp, #32]
fffffff0086f9398: adrp	x8, #-21078016
fffffff0086f939c: add	x8, x8, #177                    ; =177
fffffff0086f93a0: stp	x0, x8, [sp, #16]
fffffff0086f93a4: mov	w8, #127
fffffff0086f93a8: adrp	x3, #-20484096
fffffff0086f93ac: add	x3, x3, #1154                   ; =1154
fffffff0086f93b0: stp	x21, x8, [sp]
fffffff0086f93b4: adrp	x0, #-21422080
fffffff0086f93b8: add	x0, x0, #2064                   ; =2064
fffffff0086f93bc: adrp	x1, #-9207808
fffffff0086f93c0: ldr	x1, [x1, #1024]
fffffff0086f93c4: mov	w2, #0
fffffff0086f93c8: bl	#273472	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f93cc: b	#-420	 ; -> 0xfffffff0086f9228 __ZN12AVE_Pipeline14InitComponentsEv+0x128

