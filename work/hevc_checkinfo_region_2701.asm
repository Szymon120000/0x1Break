fffffff0085ddb14: hint	#34
fffffff0085ddb18: pacibsp
fffffff0085ddb1c: sub	sp, sp, #208                    ; =208
fffffff0085ddb20: stp	x28, x27, [sp, #112]
fffffff0085ddb24: stp	x26, x25, [sp, #128]
fffffff0085ddb28: stp	x24, x23, [sp, #144]
fffffff0085ddb2c: stp	x22, x21, [sp, #160]
fffffff0085ddb30: stp	x20, x19, [sp, #176]
fffffff0085ddb34: stp	x29, x30, [sp, #192]
fffffff0085ddb38: add	x29, sp, #192                   ; =192
fffffff0085ddb3c: mov	x22, x3
fffffff0085ddb40: mov	x20, x1
fffffff0085ddb44: ldr	w8, [x3, #104]
fffffff0085ddb48: sub	w8, w8, #1                      ; =1
fffffff0085ddb4c: cmp	w8, #1                          ; =1
fffffff0085ddb50: b.hi	#200	 ; -> 0xfffffff0085ddc18 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x414
fffffff0085ddb54: mov	x23, x2
fffffff0085ddb58: mov	x21, x0
fffffff0085ddb5c: mov	x24, #0
fffffff0085ddb60: mov	w8, #17224
fffffff0085ddb64: add	x25, x22, x8
fffffff0085ddb68: mov	w27, #7284
fffffff0085ddb6c: mov	x28, #448
fffffff0085ddb70: madd	x26, x24, x27, x28
fffffff0085ddb74: ldr	w0, [x25, x26]
fffffff0085ddb78: bl	#1307860	 ; -> 0xfffffff00871d04c __Z25AVE_Prop_PFCfg_LRME_PrintP22_S_AVE_Prop_PFCfg_LRMEjiPKci+0xacc
fffffff0085ddb7c: cbnz	w0, #272	 ; -> 0xfffffff0085ddc8c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x488
fffffff0085ddb80: add	x24, x24, #1                    ; =1
fffffff0085ddb84: ldrsw	x8, [x22, #104]
fffffff0085ddb88: cmp	x24, x8
fffffff0085ddb8c: b.lt	#-28	 ; -> 0xfffffff0085ddb70 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x36c
fffffff0085ddb90: ldp	w3, w4, [x22, #60]
fffffff0085ddb94: mov	x0, x20
fffffff0085ddb98: mov	w1, #4
fffffff0085ddb9c: mov	w2, #2
fffffff0085ddba0: mov	w5, #1
fffffff0085ddba4: bl	#76136	 ; -> 0xfffffff0085f050c __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x38c
fffffff0085ddba8: cbz	w0, #460	 ; -> 0xfffffff0085ddd74 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x570
fffffff0085ddbac: mov	x19, x0
fffffff0085ddbb0: mov	w0, #116
fffffff0085ddbb4: mov	w1, #4
fffffff0085ddbb8: bl	#756932	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085ddbbc: cbz	w0, #404	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085ddbc0: mov	w0, #116
fffffff0085ddbc4: bl	#756992	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085ddbc8: mov	x23, x0
fffffff0085ddbcc: bl	#1241216	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085ddbd0: mov	x21, x0
fffffff0085ddbd4: mov	w0, #4
fffffff0085ddbd8: bl	#757028	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085ddbdc: ldp	w8, w9, [x22, #60]
fffffff0085ddbe0: cbz	w23, #784	 ; -> 0xfffffff0085ddef0 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x6ec
fffffff0085ddbe4: stp	x8, x9, [sp, #56]
fffffff0085ddbe8: adrp	x8, #-19943424
fffffff0085ddbec: add	x8, x8, #2322                   ; =2322
fffffff0085ddbf0: mov	w9, #910
fffffff0085ddbf4: stp	x8, x20, [sp, #40]
fffffff0085ddbf8: adrp	x8, #-19853312
fffffff0085ddbfc: add	x8, x8, #3695                   ; =3695
fffffff0085ddc00: stp	x8, x9, [sp, #24]
fffffff0085ddc04: str	x0, [sp, #16]
fffffff0085ddc08: mov	w8, #116
fffffff0085ddc0c: adrp	x0, #-19853312
fffffff0085ddc10: add	x0, x0, #732                    ; =732
fffffff0085ddc14: b	#224	 ; -> 0xfffffff0085ddcf4 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4f0
fffffff0085ddc18: mov	w0, #116
fffffff0085ddc1c: mov	w1, #4
fffffff0085ddc20: bl	#756828	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085ddc24: cbz	w0, #296	 ; -> 0xfffffff0085ddd4c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x548
fffffff0085ddc28: mov	w0, #116
fffffff0085ddc2c: bl	#756888	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085ddc30: mov	x21, x0
fffffff0085ddc34: bl	#1241112	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085ddc38: mov	x19, x0
fffffff0085ddc3c: mov	w0, #4
fffffff0085ddc40: bl	#756924	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085ddc44: ldr	w8, [x22, #104]
fffffff0085ddc48: mov	w9, #2
fffffff0085ddc4c: cbz	w21, #180	 ; -> 0xfffffff0085ddd00 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4fc
fffffff0085ddc50: stp	xzr, x9, [sp, #64]
fffffff0085ddc54: stp	x20, x8, [sp, #48]
fffffff0085ddc58: adrp	x8, #-19853312
fffffff0085ddc5c: add	x8, x8, #555                    ; =555
fffffff0085ddc60: mov	w9, #896
fffffff0085ddc64: stp	x9, x8, [sp, #32]
fffffff0085ddc68: adrp	x8, #-19853312
fffffff0085ddc6c: add	x8, x8, #3695                   ; =3695
fffffff0085ddc70: stp	x0, x8, [sp, #16]
fffffff0085ddc74: mov	w8, #116
fffffff0085ddc78: adrp	x0, #-19853312
fffffff0085ddc7c: add	x0, x0, #483                    ; =483
fffffff0085ddc80: stp	x19, x8, [sp]
fffffff0085ddc84: bl	#1434724	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085ddc88: b	#196	 ; -> 0xfffffff0085ddd4c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x548
fffffff0085ddc8c: mov	x19, x0
fffffff0085ddc90: mov	w0, #116
fffffff0085ddc94: mov	w1, #4
fffffff0085ddc98: bl	#756708	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085ddc9c: cbz	w0, #180	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085ddca0: mov	w0, #116
fffffff0085ddca4: bl	#756768	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085ddca8: mov	x22, x0
fffffff0085ddcac: bl	#1240992	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085ddcb0: mov	x21, x0
fffffff0085ddcb4: mov	w0, #4
fffffff0085ddcb8: bl	#756804	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085ddcbc: ldr	w8, [x25, x26]
fffffff0085ddcc0: cbz	w22, #356	 ; -> 0xfffffff0085dde24 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x620
fffffff0085ddcc4: stp	x24, x8, [sp, #56]
fffffff0085ddcc8: adrp	x8, #-19943424
fffffff0085ddccc: add	x8, x8, #2322                   ; =2322
fffffff0085ddcd0: mov	w9, #903
fffffff0085ddcd4: stp	x8, x20, [sp, #40]
fffffff0085ddcd8: adrp	x8, #-19853312
fffffff0085ddcdc: add	x8, x8, #3695                   ; =3695
fffffff0085ddce0: stp	x8, x9, [sp, #24]
fffffff0085ddce4: str	x0, [sp, #16]
fffffff0085ddce8: mov	w8, #116
fffffff0085ddcec: adrp	x0, #-19853312
fffffff0085ddcf0: add	x0, x0, #945                    ; =945
fffffff0085ddcf4: stp	x21, x8, [sp]
fffffff0085ddcf8: bl	#1434608	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085ddcfc: b	#84	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085ddd00: stp	xzr, x9, [sp, #64]
fffffff0085ddd04: stp	x20, x8, [sp, #48]
fffffff0085ddd08: adrp	x8, #-19853312
fffffff0085ddd0c: add	x8, x8, #555                    ; =555
fffffff0085ddd10: mov	w9, #896
fffffff0085ddd14: stp	x9, x8, [sp, #32]
fffffff0085ddd18: adrp	x8, #-19853312
fffffff0085ddd1c: add	x8, x8, #3695                   ; =3695
fffffff0085ddd20: stp	x0, x8, [sp, #16]
fffffff0085ddd24: mov	w8, #116
fffffff0085ddd28: stp	x19, x8, [sp]
fffffff0085ddd2c: adrp	x0, #-20258816
fffffff0085ddd30: add	x0, x0, #2064                   ; =2064
fffffff0085ddd34: adrp	x1, #-8044544
fffffff0085ddd38: ldr	x1, [x1, #1024]
fffffff0085ddd3c: adrp	x3, #-19554304
fffffff0085ddd40: add	x3, x3, #3315                   ; =3315
fffffff0085ddd44: mov	w2, #0
fffffff0085ddd48: bl	#1434304	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085ddd4c: mov	w19, #-1001
fffffff0085ddd50: mov	x0, x19
fffffff0085ddd54: ldp	x29, x30, [sp, #192]
fffffff0085ddd58: ldp	x20, x19, [sp, #176]
fffffff0085ddd5c: ldp	x22, x21, [sp, #160]
fffffff0085ddd60: ldp	x24, x23, [sp, #144]
fffffff0085ddd64: ldp	x26, x25, [sp, #128]
fffffff0085ddd68: ldp	x28, x27, [sp, #112]
fffffff0085ddd6c: add	sp, sp, #208                    ; =208
fffffff0085ddd70: retab
fffffff0085ddd74: ldr	w8, [x21, #7036]
fffffff0085ddd78: cbz	w8, #16	 ; -> 0xfffffff0085ddd88 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x584
fffffff0085ddd7c: ldr	w9, [x22, #60]
fffffff0085ddd80: cmp	w8, w9
fffffff0085ddd84: b.ne	#240	 ; -> 0xfffffff0085dde74 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x670
fffffff0085ddd88: ldr	w8, [x21, #7040]
fffffff0085ddd8c: cbz	w8, #16	 ; -> 0xfffffff0085ddd9c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x598
fffffff0085ddd90: ldr	w9, [x22, #64]
fffffff0085ddd94: cmp	w8, w9
fffffff0085ddd98: b.ne	#220	 ; -> 0xfffffff0085dde74 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x670
fffffff0085ddd9c: ldr	x0, [x21, #56]
fffffff0085ddda0: bl	#1317492	 ; -> 0xfffffff00871f814 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
fffffff0085ddda4: mov	w8, #5712
fffffff0085ddda8: add	x1, x22, x8
fffffff0085dddac: bl	#1195368	 ; -> 0xfffffff008701b14 __ZN9AVE_SVERC5PrintEjiPKci+0x588
fffffff0085dddb0: mov	x19, x0
fffffff0085dddb4: cbz	w0, #-100	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085dddb8: mov	w0, #116
fffffff0085dddbc: mov	w1, #4
fffffff0085dddc0: bl	#756412	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085dddc4: cbz	w0, #-116	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085dddc8: mov	w0, #116
fffffff0085dddcc: bl	#756472	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085dddd0: mov	x22, x0
fffffff0085dddd4: bl	#1240696	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085dddd8: mov	x20, x0
fffffff0085ddddc: mov	w0, #4
fffffff0085ddde0: bl	#756508	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085ddde4: ldr	x8, [x21, #96]
fffffff0085ddde8: cbz	w22, #432	 ; -> 0xfffffff0085ddf98 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x794
fffffff0085dddec: stp	x8, x23, [sp, #56]
fffffff0085dddf0: adrp	x8, #-19943424
fffffff0085dddf4: add	x8, x8, #2322                   ; =2322
fffffff0085dddf8: mov	w9, #925
fffffff0085dddfc: stp	x8, x21, [sp, #40]
fffffff0085dde00: adrp	x8, #-19853312
fffffff0085dde04: add	x8, x8, #3695                   ; =3695
fffffff0085dde08: stp	x8, x9, [sp, #24]
fffffff0085dde0c: str	x0, [sp, #16]
fffffff0085dde10: mov	w8, #116
fffffff0085dde14: adrp	x0, #-19853312
fffffff0085dde18: add	x0, x0, #3632                   ; =3632
fffffff0085dde1c: stp	x20, x8, [sp]
fffffff0085dde20: b	#-296	 ; -> 0xfffffff0085ddcf8 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4f4
fffffff0085dde24: stp	x24, x8, [sp, #56]
fffffff0085dde28: adrp	x8, #-19943424
fffffff0085dde2c: add	x8, x8, #2322                   ; =2322
fffffff0085dde30: mov	w9, #903
fffffff0085dde34: stp	x8, x20, [sp, #40]
fffffff0085dde38: adrp	x8, #-19853312
fffffff0085dde3c: add	x8, x8, #3695                   ; =3695
fffffff0085dde40: stp	x8, x9, [sp, #24]
fffffff0085dde44: mov	w8, #116
fffffff0085dde48: stp	x8, x0, [sp, #8]
fffffff0085dde4c: str	x21, [sp]
fffffff0085dde50: adrp	x0, #-20258816
fffffff0085dde54: add	x0, x0, #2064                   ; =2064
fffffff0085dde58: adrp	x1, #-8044544
fffffff0085dde5c: ldr	x1, [x1, #1024]
fffffff0085dde60: adrp	x3, #-19554304
fffffff0085dde64: add	x3, x3, #3386                   ; =3386
fffffff0085dde68: mov	w2, #0
fffffff0085dde6c: bl	#1434012	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085dde70: b	#-288	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085dde74: mov	w0, #116
fffffff0085dde78: mov	w1, #4
fffffff0085dde7c: bl	#756224	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085dde80: cbz	w0, #-308	 ; -> 0xfffffff0085ddd4c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x548
fffffff0085dde84: mov	w0, #116
fffffff0085dde88: bl	#756284	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085dde8c: mov	x20, x0
fffffff0085dde90: bl	#1240508	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085dde94: mov	x19, x0
fffffff0085dde98: mov	w0, #4
fffffff0085dde9c: bl	#756320	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085ddea0: ldr	w8, [x21, #7036]
fffffff0085ddea4: ldr	w9, [x21, #7040]
fffffff0085ddea8: ldp	w10, w11, [x22, #60]
fffffff0085ddeac: ldr	x12, [x21, #96]
fffffff0085ddeb0: cbz	w20, #144	 ; -> 0xfffffff0085ddf40 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x73c
fffffff0085ddeb4: stp	x12, x23, [sp, #88]
fffffff0085ddeb8: stp	x11, x21, [sp, #72]
fffffff0085ddebc: stp	x9, x10, [sp, #56]
fffffff0085ddec0: str	x8, [sp, #48]
fffffff0085ddec4: adrp	x8, #-19853312
fffffff0085ddec8: add	x8, x8, #1724                   ; =1724
fffffff0085ddecc: mov	w9, #921
fffffff0085dded0: stp	x9, x8, [sp, #32]
fffffff0085dded4: adrp	x8, #-19853312
fffffff0085dded8: add	x8, x8, #3695                   ; =3695
fffffff0085ddedc: stp	x0, x8, [sp, #16]
fffffff0085ddee0: mov	w8, #116
fffffff0085ddee4: adrp	x0, #-19853312
fffffff0085ddee8: add	x0, x0, #1586                   ; =1586
fffffff0085ddeec: b	#-620	 ; -> 0xfffffff0085ddc80 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x47c
fffffff0085ddef0: stp	x8, x9, [sp, #56]
fffffff0085ddef4: adrp	x8, #-19943424
fffffff0085ddef8: add	x8, x8, #2322                   ; =2322
fffffff0085ddefc: mov	w9, #910
fffffff0085ddf00: stp	x8, x20, [sp, #40]
fffffff0085ddf04: adrp	x8, #-19853312
fffffff0085ddf08: add	x8, x8, #3695                   ; =3695
fffffff0085ddf0c: stp	x8, x9, [sp, #24]
fffffff0085ddf10: mov	w8, #116
fffffff0085ddf14: stp	x8, x0, [sp, #8]
fffffff0085ddf18: str	x21, [sp]
fffffff0085ddf1c: adrp	x0, #-20258816
fffffff0085ddf20: add	x0, x0, #2064                   ; =2064
fffffff0085ddf24: adrp	x1, #-8044544
fffffff0085ddf28: ldr	x1, [x1, #1024]
fffffff0085ddf2c: adrp	x3, #-19554304
fffffff0085ddf30: add	x3, x3, #3449                   ; =3449
fffffff0085ddf34: mov	w2, #0
fffffff0085ddf38: bl	#1433808	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085ddf3c: b	#-492	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085ddf40: stp	x12, x23, [sp, #88]
fffffff0085ddf44: stp	x11, x21, [sp, #72]
fffffff0085ddf48: stp	x9, x10, [sp, #56]
fffffff0085ddf4c: str	x8, [sp, #48]
fffffff0085ddf50: adrp	x8, #-19853312
fffffff0085ddf54: add	x8, x8, #1724                   ; =1724
fffffff0085ddf58: mov	w9, #921
fffffff0085ddf5c: stp	x9, x8, [sp, #32]
fffffff0085ddf60: adrp	x8, #-19853312
fffffff0085ddf64: add	x8, x8, #3695                   ; =3695
fffffff0085ddf68: stp	x0, x8, [sp, #16]
fffffff0085ddf6c: mov	w8, #116
fffffff0085ddf70: adrp	x3, #-19554304
fffffff0085ddf74: add	x3, x3, #3517                   ; =3517
fffffff0085ddf78: stp	x19, x8, [sp]
fffffff0085ddf7c: adrp	x0, #-20258816
fffffff0085ddf80: add	x0, x0, #2064                   ; =2064
fffffff0085ddf84: adrp	x1, #-8044544
fffffff0085ddf88: ldr	x1, [x1, #1024]
fffffff0085ddf8c: mov	w2, #0
fffffff0085ddf90: bl	#1433720	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085ddf94: b	#-584	 ; -> 0xfffffff0085ddd4c __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x548
fffffff0085ddf98: stp	x8, x23, [sp, #56]
fffffff0085ddf9c: adrp	x8, #-19943424
fffffff0085ddfa0: add	x8, x8, #2322                   ; =2322
fffffff0085ddfa4: mov	w9, #925
fffffff0085ddfa8: stp	x8, x21, [sp, #40]
fffffff0085ddfac: adrp	x8, #-19853312
fffffff0085ddfb0: add	x8, x8, #3695                   ; =3695
fffffff0085ddfb4: stp	x8, x9, [sp, #24]
fffffff0085ddfb8: mov	w8, #116
fffffff0085ddfbc: stp	x8, x0, [sp, #8]
fffffff0085ddfc0: str	x20, [sp]
fffffff0085ddfc4: adrp	x0, #-20258816
fffffff0085ddfc8: add	x0, x0, #2064                   ; =2064
fffffff0085ddfcc: adrp	x1, #-8044544
fffffff0085ddfd0: ldr	x1, [x1, #1024]
fffffff0085ddfd4: adrp	x3, #-19554304
fffffff0085ddfd8: add	x3, x3, #3627                   ; =3627
fffffff0085ddfdc: mov	w2, #0
fffffff0085ddfe0: bl	#1433640	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085ddfe4: b	#-660	 ; -> 0xfffffff0085ddd50 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x54c
