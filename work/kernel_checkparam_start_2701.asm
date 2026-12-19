0xfffffff00871df68: hint	#34
0xfffffff00871df6c: pacibsp
0xfffffff00871df70: sub	sp, sp, #160                    ; =160
0xfffffff00871df74: stp	x24, x23, [sp, #96]
0xfffffff00871df78: stp	x22, x21, [sp, #112]
0xfffffff00871df7c: stp	x20, x19, [sp, #128]
0xfffffff00871df80: stp	x29, x30, [sp, #144]
0xfffffff00871df84: add	x29, sp, #144                   ; =144
0xfffffff00871df88: mov	x20, x1
0xfffffff00871df8c: mov	x19, x0
0xfffffff00871df90: cbz	x2, #144 ; -> 0xfffffff00871e020 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0xb8
0xfffffff00871df94: mov	x21, x2
0xfffffff00871df98: mov	x0, x19
0xfffffff00871df9c: mov	x1, x20
0xfffffff00871dfa0: bl	#-3804 ; -> 0xfffffff00871d0c4 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam
0xfffffff00871dfa4: cbz	w0, #232 ; -> 0xfffffff00871e08c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x124
0xfffffff00871dfa8: mov	x22, x0
0xfffffff00871dfac: mov	w0, #81
0xfffffff00871dfb0: mov	w1, #4
0xfffffff00871dfb4: bl	#-554808 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871dfb8: cbz	w0, #728 ; -> 0xfffffff00871e290 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x328
0xfffffff00871dfbc: mov	w0, #81
0xfffffff00871dfc0: bl	#-554748 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871dfc4: mov	x24, x0
0xfffffff00871dfc8: bl	#-70524 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871dfcc: mov	x23, x0
0xfffffff00871dfd0: mov	w0, #4
0xfffffff00871dfd4: bl	#-554712 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871dfd8: ldr	x8, [x21]
0xfffffff00871dfdc: cbz	w24, #324 ; -> 0xfffffff00871e120 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x1b8
0xfffffff00871dfe0: stp	x8, x22, [sp, #72]
0xfffffff00871dfe4: stp	x20, x21, [sp, #56]
0xfffffff00871dfe8: adrp	x8, #-21254144
0xfffffff00871dfec: add	x8, x8, #2322                   ; =2322
0xfffffff00871dff0: mov	w9, #217
0xfffffff00871dff4: stp	x8, x19, [sp, #40]
0xfffffff00871dff8: adrp	x8, #-20979712
0xfffffff00871dffc: add	x8, x8, #3579                   ; =3579
0xfffffff00871e000: stp	x8, x9, [sp, #24]
0xfffffff00871e004: str	x0, [sp, #16]
0xfffffff00871e008: mov	w8, #81
0xfffffff00871e00c: adrp	x0, #-20983808
0xfffffff00871e010: add	x0, x0, #2878                   ; =2878
0xfffffff00871e014: stp	x23, x8, [sp]
0xfffffff00871e018: bl	#123088 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00871e01c: b	#628 ; -> 0xfffffff00871e290 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x328
0xfffffff00871e020: mov	w0, #81
0xfffffff00871e024: mov	w1, #4
0xfffffff00871e028: bl	#-554924 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871e02c: cbz	w0, #608 ; -> 0xfffffff00871e28c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x324
0xfffffff00871e030: mov	w0, #81
0xfffffff00871e034: bl	#-554864 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871e038: mov	x22, x0
0xfffffff00871e03c: bl	#-70640 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871e040: mov	x21, x0
0xfffffff00871e044: mov	w0, #4
0xfffffff00871e048: bl	#-554828 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871e04c: cbz	w22, #300 ; -> 0xfffffff00871e178 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x210
0xfffffff00871e050: stp	x20, xzr, [sp, #56]
0xfffffff00871e054: adrp	x8, #-21037056
0xfffffff00871e058: add	x8, x8, #1151                   ; =1151
0xfffffff00871e05c: mov	w9, #212
0xfffffff00871e060: stp	x8, x19, [sp, #40]
0xfffffff00871e064: adrp	x8, #-20983808
0xfffffff00871e068: add	x8, x8, #3579                   ; =3579
0xfffffff00871e06c: stp	x8, x9, [sp, #24]
0xfffffff00871e070: str	x0, [sp, #16]
0xfffffff00871e074: mov	w8, #81
0xfffffff00871e078: adrp	x0, #-21106688
0xfffffff00871e07c: add	x0, x0, #1424                   ; =1424
0xfffffff00871e080: stp	x21, x8, [sp]
0xfffffff00871e084: bl	#122980 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00871e088: b	#516 ; -> 0xfffffff00871e28c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x324
0xfffffff00871e08c: ldr	w8, [x21, #40]
0xfffffff00871e090: cbz	w8, #312 ; -> 0xfffffff00871e1c8 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x260
0xfffffff00871e094: add	x8, x21, #18, lsl #12           ; =73728
0xfffffff00871e098: add	x24, x8, #3088                  ; =3088
0xfffffff00871e09c: ldr	w8, [x24]
0xfffffff00871e0a0: tbz	w8, #31, #120 ; -> 0xfffffff00871e118 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x1b0
0xfffffff00871e0a4: mov	w0, #81
0xfffffff00871e0a8: mov	w1, #4
0xfffffff00871e0ac: bl	#-555056 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871e0b0: cbz	w0, #104 ; -> 0xfffffff00871e118 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x1b0
0xfffffff00871e0b4: mov	w0, #81
0xfffffff00871e0b8: bl	#-554996 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871e0bc: mov	x23, x0
0xfffffff00871e0c0: bl	#-70772 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871e0c4: mov	x22, x0
0xfffffff00871e0c8: mov	w0, #4
0xfffffff00871e0cc: bl	#-554960 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871e0d0: ldr	x8, [x21]
0xfffffff00871e0d4: ldr	w9, [x24]
0xfffffff00871e0d8: cbz	w23, #468 ; -> 0xfffffff00871e2ac __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x344
0xfffffff00871e0dc: stp	x9, xzr, [sp, #80]
0xfffffff00871e0e0: stp	x21, x8, [sp, #64]
0xfffffff00871e0e4: stp	x19, x20, [sp, #48]
0xfffffff00871e0e8: adrp	x8, #-20983808
0xfffffff00871e0ec: add	x8, x8, #3761                   ; =3761
0xfffffff00871e0f0: mov	w9, #226
0xfffffff00871e0f4: stp	x9, x8, [sp, #32]
0xfffffff00871e0f8: adrp	x8, #-20983808
0xfffffff00871e0fc: add	x8, x8, #3579                   ; =3579
0xfffffff00871e100: stp	x0, x8, [sp, #16]
0xfffffff00871e104: mov	w8, #81
0xfffffff00871e108: adrp	x0, #-20983808
0xfffffff00871e10c: add	x0, x0, #3693                   ; =3693
0xfffffff00871e110: stp	x22, x8, [sp]
0xfffffff00871e114: bl	#122836 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00871e118: mov	w22, #0
0xfffffff00871e11c: b	#372 ; -> 0xfffffff00871e290 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x328
0xfffffff00871e120: mov	x9, x22
0xfffffff00871e124: stp	x8, x9, [sp, #72]
0xfffffff00871e128: stp	x20, x21, [sp, #56]
0xfffffff00871e12c: adrp	x8, #-21258240
0xfffffff00871e130: add	x8, x8, #2322                   ; =2322
0xfffffff00871e134: mov	w9, #217
0xfffffff00871e138: stp	x8, x19, [sp, #40]
0xfffffff00871e13c: adrp	x8, #-20983808
0xfffffff00871e140: add	x8, x8, #3579                   ; =3579
0xfffffff00871e144: stp	x8, x9, [sp, #24]
0xfffffff00871e148: mov	w8, #81
0xfffffff00871e14c: adrp	x3, #-20606976
0xfffffff00871e150: add	x3, x3, #391                    ; =391
0xfffffff00871e154: stp	x8, x0, [sp, #8]
0xfffffff00871e158: str	x23, [sp]
0xfffffff00871e15c: adrp	x0, #-21573632
0xfffffff00871e160: add	x0, x0, #2064                   ; =2064
0xfffffff00871e164: adrp	x1, #-9359360
0xfffffff00871e168: ldr	x1, [x1, #1024]
0xfffffff00871e16c: mov	w2, #0
0xfffffff00871e170: bl	#122520 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871e174: b	#284 ; -> 0xfffffff00871e290 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x328
0xfffffff00871e178: stp	x20, xzr, [sp, #56]
0xfffffff00871e17c: adrp	x8, #-21037056
0xfffffff00871e180: add	x8, x8, #1151                   ; =1151
0xfffffff00871e184: mov	w9, #212
0xfffffff00871e188: stp	x8, x19, [sp, #40]
0xfffffff00871e18c: adrp	x8, #-20983808
0xfffffff00871e190: add	x8, x8, #3579                   ; =3579
0xfffffff00871e194: stp	x8, x9, [sp, #24]
0xfffffff00871e198: mov	w8, #81
0xfffffff00871e19c: stp	x8, x0, [sp, #8]
0xfffffff00871e1a0: str	x21, [sp]
0xfffffff00871e1a4: adrp	x0, #-21573632
0xfffffff00871e1a8: add	x0, x0, #2064                   ; =2064
0xfffffff00871e1ac: adrp	x1, #-9359360
0xfffffff00871e1b0: ldr	x1, [x1, #1024]
0xfffffff00871e1b4: adrp	x3, #-20606976
0xfffffff00871e1b8: add	x3, x3, #339                    ; =339
0xfffffff00871e1bc: mov	w2, #0
0xfffffff00871e1c0: bl	#122440 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871e1c4: b	#200 ; -> 0xfffffff00871e28c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x324
0xfffffff00871e1c8: mov	w0, #81
0xfffffff00871e1cc: mov	w1, #4
0xfffffff00871e1d0: bl	#-555348 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871e1d4: cbz	w0, #184 ; -> 0xfffffff00871e28c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x324
0xfffffff00871e1d8: mov	w0, #81
0xfffffff00871e1dc: bl	#-555288 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871e1e0: mov	x23, x0
0xfffffff00871e1e4: bl	#-71064 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871e1e8: mov	x22, x0
0xfffffff00871e1ec: mov	w0, #4
0xfffffff00871e1f0: bl	#-555252 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871e1f4: ldr	x8, [x21]
0xfffffff00871e1f8: ldr	w9, [x21, #40]
0xfffffff00871e1fc: cbz	w23, #64 ; -> 0xfffffff00871e23c __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x2d4
0xfffffff00871e200: stp	x8, x9, [sp, #72]
0xfffffff00871e204: stp	x20, x21, [sp, #56]
0xfffffff00871e208: adrp	x8, #-20983808
0xfffffff00871e20c: add	x8, x8, #3673                   ; =3673
0xfffffff00871e210: mov	w9, #222
0xfffffff00871e214: stp	x8, x19, [sp, #40]
0xfffffff00871e218: adrp	x8, #-20983808
0xfffffff00871e21c: add	x8, x8, #3579                   ; =3579
0xfffffff00871e220: stp	x8, x9, [sp, #24]
0xfffffff00871e224: str	x0, [sp, #16]
0xfffffff00871e228: mov	w8, #81
0xfffffff00871e22c: adrp	x0, #-20983808
0xfffffff00871e230: add	x0, x0, #3606                   ; =3606
0xfffffff00871e234: stp	x22, x8, [sp]
0xfffffff00871e238: b	#-436 ; -> 0xfffffff00871e084 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x11c
0xfffffff00871e23c: stp	x8, x9, [sp, #72]
0xfffffff00871e240: stp	x20, x21, [sp, #56]
0xfffffff00871e244: adrp	x8, #-20983808
0xfffffff00871e248: add	x8, x8, #3673                   ; =3673
0xfffffff00871e24c: mov	w9, #222
0xfffffff00871e250: stp	x8, x19, [sp, #40]
0xfffffff00871e254: adrp	x8, #-20983808
0xfffffff00871e258: add	x8, x8, #3579                   ; =3579
0xfffffff00871e25c: stp	x8, x9, [sp, #24]
0xfffffff00871e260: mov	w8, #81
0xfffffff00871e264: adrp	x3, #-20606976
0xfffffff00871e268: add	x3, x3, #459                    ; =459
0xfffffff00871e26c: stp	x8, x0, [sp, #8]
0xfffffff00871e270: str	x22, [sp]
0xfffffff00871e274: adrp	x0, #-21573632
0xfffffff00871e278: add	x0, x0, #2064                   ; =2064
0xfffffff00871e27c: adrp	x1, #-9359360
0xfffffff00871e280: ldr	x1, [x1, #1024]
0xfffffff00871e284: mov	w2, #0
0xfffffff00871e288: bl	#122240 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871e28c: mov	w22, #-1001
0xfffffff00871e290: mov	x0, x22
0xfffffff00871e294: ldp	x29, x30, [sp, #144]
0xfffffff00871e298: ldp	x20, x19, [sp, #128]
0xfffffff00871e29c: ldp	x22, x21, [sp, #112]
0xfffffff00871e2a0: ldp	x24, x23, [sp, #96]
0xfffffff00871e2a4: add	sp, sp, #160                    ; =160
0xfffffff00871e2a8: retab
0xfffffff00871e2ac: stp	x9, xzr, [sp, #80]
0xfffffff00871e2b0: stp	x21, x8, [sp, #64]
0xfffffff00871e2b4: stp	x19, x20, [sp, #48]
0xfffffff00871e2b8: adrp	x8, #-20983808
0xfffffff00871e2bc: add	x8, x8, #3761                   ; =3761
0xfffffff00871e2c0: mov	w9, #226
0xfffffff00871e2c4: stp	x9, x8, [sp, #32]
0xfffffff00871e2c8: adrp	x8, #-20983808
0xfffffff00871e2cc: add	x8, x8, #3579                   ; =3579
0xfffffff00871e2d0: stp	x0, x8, [sp, #16]
0xfffffff00871e2d4: mov	w8, #81
0xfffffff00871e2d8: adrp	x3, #-20606976
0xfffffff00871e2dc: add	x3, x3, #525                    ; =525
0xfffffff00871e2e0: stp	x22, x8, [sp]
0xfffffff00871e2e4: adrp	x0, #-21573632
0xfffffff00871e2e8: add	x0, x0, #2064                   ; =2064
0xfffffff00871e2ec: adrp	x1, #-9359360
0xfffffff00871e2f0: ldr	x1, [x1, #1024]
0xfffffff00871e2f4: mov	w2, #0
0xfffffff00871e2f8: bl	#122128 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871e2fc: mov	w22, #0
0xfffffff00871e300: b	#-112 ; -> 0xfffffff00871e290 __Z26AVE_UCCmd_CheckParam_Start12_E_AVE_DevID17_E_AVE_ClientTypeP21S_AVE_UCInParam_Start+0x328
