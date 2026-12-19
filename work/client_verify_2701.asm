0xfffffff0085de7ec: hint	#34
0xfffffff0085de7f0: pacibsp
0xfffffff0085de7f4: sub	sp, sp, #144                    ; =144
0xfffffff0085de7f8: stp	x24, x23, [sp, #80]
0xfffffff0085de7fc: stp	x22, x21, [sp, #96]
0xfffffff0085de800: stp	x20, x19, [sp, #112]
0xfffffff0085de804: stp	x29, x30, [sp, #128]
0xfffffff0085de808: add	x29, sp, #128                   ; =128
0xfffffff0085de80c: mov	x21, x2
0xfffffff0085de810: mov	x22, x1
0xfffffff0085de814: mov	x20, x0
0xfffffff0085de818: bl	#-2096 ; -> 0xfffffff0085ddfe8 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data
0xfffffff0085de81c: mov	x19, x0
0xfffffff0085de820: cbz	w0, #112 ; -> 0xfffffff0085de890 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xa4
0xfffffff0085de824: mov	w0, #116
0xfffffff0085de828: mov	w1, #4
0xfffffff0085de82c: bl	#753744 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085de830: cbz	w0, #656 ; -> 0xfffffff0085deac0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d4
0xfffffff0085de834: mov	w0, #116
0xfffffff0085de838: bl	#753804 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085de83c: mov	x23, x0
0xfffffff0085de840: bl	#1238028 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085de844: mov	x21, x0
0xfffffff0085de848: mov	w0, #4
0xfffffff0085de84c: bl	#753840 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085de850: cbz	w23, #264 ; -> 0xfffffff0085de958 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x16c
0xfffffff0085de854: stp	x22, x19, [sp, #56]
0xfffffff0085de858: adrp	x8, #-19947520
0xfffffff0085de85c: add	x8, x8, #2322                   ; =2322
0xfffffff0085de860: mov	w9, #1036
0xfffffff0085de864: stp	x8, x20, [sp, #40]
0xfffffff0085de868: adrp	x8, #-19853312
0xfffffff0085de86c: add	x8, x8, #625                    ; =625
0xfffffff0085de870: stp	x8, x9, [sp, #24]
0xfffffff0085de874: str	x0, [sp, #16]
0xfffffff0085de878: mov	w8, #116
0xfffffff0085de87c: adrp	x0, #-19853312
0xfffffff0085de880: add	x0, x0, #566                    ; =566
0xfffffff0085de884: stp	x21, x8, [sp]
0xfffffff0085de888: bl	#1431648 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085de88c: b	#564 ; -> 0xfffffff0085deac0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d4
0xfffffff0085de890: mov	w8, #6976
0xfffffff0085de894: add	x0, x20, x8
0xfffffff0085de898: mov	x1, x21
0xfffffff0085de89c: mov	w2, #1472
0xfffffff0085de8a0: bl	#1431576 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de8a4: mov	w8, #8448
0xfffffff0085de8a8: mov	w9, #5280
0xfffffff0085de8ac: add	x0, x20, x8
0xfffffff0085de8b0: add	x1, x21, x9
0xfffffff0085de8b4: mov	w2, #276
0xfffffff0085de8b8: bl	#1431552 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de8bc: mov	w8, #8724
0xfffffff0085de8c0: mov	w9, #5556
0xfffffff0085de8c4: add	x0, x20, x8
0xfffffff0085de8c8: add	x1, x21, x9
0xfffffff0085de8cc: mov	w2, #708
0xfffffff0085de8d0: bl	#1431528 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de8d4: ldr	w8, [x20, #8016]
0xfffffff0085de8d8: cmp	w8, #0                          ; =0
0xfffffff0085de8dc: b.gt	#12 ; -> 0xfffffff0085de8e8 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xfc
0xfffffff0085de8e0: mov	w8, #30
0xfffffff0085de8e4: str	w8, [x20, #8016]
0xfffffff0085de8e8: ldr	w8, [x20, #624]
0xfffffff0085de8ec: cmp	w8, #3                          ; =3
0xfffffff0085de8f0: b.eq	#312 ; -> 0xfffffff0085dea28 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x23c
0xfffffff0085de8f4: cmp	w8, #2                          ; =2
0xfffffff0085de8f8: b.eq	#180 ; -> 0xfffffff0085de9ac __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1c0
0xfffffff0085de8fc: cmp	w8, #1                          ; =1
0xfffffff0085de900: b.ne	#404 ; -> 0xfffffff0085dea94 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2a8
0xfffffff0085de904: mov	w8, #11820
0xfffffff0085de908: mov	w9, #6264
0xfffffff0085de90c: add	x9, x21, x9
0xfffffff0085de910: ldp	q0, q1, [x9]
0xfffffff0085de914: add	x8, x20, x8
0xfffffff0085de918: ldp	q2, q3, [x9, #32]
0xfffffff0085de91c: ldp	q4, q5, [x9, #64]
0xfffffff0085de920: ldp	q6, q7, [x9, #96]
0xfffffff0085de924: stp	q6, q7, [x8, #96]
0xfffffff0085de928: stp	q4, q5, [x8, #64]
0xfffffff0085de92c: stp	q2, q3, [x8, #32]
0xfffffff0085de930: mov	w9, #13108
0xfffffff0085de934: stp	q0, q1, [x8]
0xfffffff0085de938: add	x0, x20, x9
0xfffffff0085de93c: mov	w1, #1056
0xfffffff0085de940: bl	#1431304 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0085de944: mov	w8, #11948
0xfffffff0085de948: add	x0, x20, x8
0xfffffff0085de94c: mov	w1, #1032
0xfffffff0085de950: bl	#1431288 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0085de954: b	#320 ; -> 0xfffffff0085dea94 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2a8
0xfffffff0085de958: mov	x8, x19
0xfffffff0085de95c: stp	x22, x8, [sp, #56]
0xfffffff0085de960: adrp	x8, #-19947520
0xfffffff0085de964: add	x8, x8, #2322                   ; =2322
0xfffffff0085de968: mov	w9, #1036
0xfffffff0085de96c: stp	x8, x20, [sp, #40]
0xfffffff0085de970: adrp	x8, #-19853312
0xfffffff0085de974: add	x8, x8, #625                    ; =625
0xfffffff0085de978: stp	x8, x9, [sp, #24]
0xfffffff0085de97c: mov	w8, #116
0xfffffff0085de980: stp	x8, x0, [sp, #8]
0xfffffff0085de984: str	x21, [sp]
0xfffffff0085de988: adrp	x0, #-20262912
0xfffffff0085de98c: add	x0, x0, #2064                   ; =2064
0xfffffff0085de990: adrp	x1, #-8048640
0xfffffff0085de994: ldr	x1, [x1, #1024]
0xfffffff0085de998: adrp	x3, #-19554304
0xfffffff0085de99c: add	x3, x3, #203                    ; =203
0xfffffff0085de9a0: mov	w2, #0
0xfffffff0085de9a4: bl	#1431140 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085de9a8: b	#280 ; -> 0xfffffff0085deac0 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2d4
0xfffffff0085de9ac: mov	w8, #14168
0xfffffff0085de9b0: mov	w9, #6264
0xfffffff0085de9b4: add	x0, x20, x8
0xfffffff0085de9b8: add	x1, x21, x9
0xfffffff0085de9bc: mov	w2, #10960
0xfffffff0085de9c0: bl	#1431288 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de9c4: mov	w8, #25128
0xfffffff0085de9c8: mov	w9, #17224
0xfffffff0085de9cc: add	x0, x20, x8
0xfffffff0085de9d0: add	x1, x21, x9
0xfffffff0085de9d4: mov	w2, #14568
0xfffffff0085de9d8: bl	#1431264 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de9dc: mov	w8, #39696
0xfffffff0085de9e0: mov	w9, #31792
0xfffffff0085de9e4: add	x0, x20, x8
0xfffffff0085de9e8: add	x1, x21, x9
0xfffffff0085de9ec: mov	w2, #17152
0xfffffff0085de9f0: bl	#1431240 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085de9f4: mov	w8, #56848
0xfffffff0085de9f8: mov	w9, #48944
0xfffffff0085de9fc: add	x0, x20, x8
0xfffffff0085dea00: add	x1, x21, x9
0xfffffff0085dea04: mov	w2, #3016
0xfffffff0085dea08: bl	#1431216 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085dea0c: mov	w8, #59864
0xfffffff0085dea10: mov	w9, #51960
0xfffffff0085dea14: add	x0, x20, x8
0xfffffff0085dea18: add	x1, x21, x9
0xfffffff0085dea1c: mov	w2, #24024
0xfffffff0085dea20: bl	#1431192 ; -> 0xfffffff00873c0b8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x710
0xfffffff0085dea24: b	#112 ; -> 0xfffffff0085dea94 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2a8
0xfffffff0085dea28: mov	w8, #11820
0xfffffff0085dea2c: mov	w9, #6264
0xfffffff0085dea30: add	x9, x21, x9
0xfffffff0085dea34: ldp	q0, q1, [x9]
0xfffffff0085dea38: add	x8, x20, x8
0xfffffff0085dea3c: ldr	x9, [x21, #6296]
0xfffffff0085dea40: str	x9, [x8, #32]
0xfffffff0085dea44: stp	q0, q1, [x8]
0xfffffff0085dea48: mov	w8, #11948
0xfffffff0085dea4c: add	x8, x20, x8
0xfffffff0085dea50: movi	v0.2d, #0000000000000000
0xfffffff0085dea54: stp	q0, q0, [x8]
0xfffffff0085dea58: stp	q0, q0, [x8, #32]
0xfffffff0085dea5c: stp	q0, q0, [x8, #64]
0xfffffff0085dea60: stp	q0, q0, [x8, #96]
0xfffffff0085dea64: stp	q0, q0, [x8, #128]
0xfffffff0085dea68: stp	q0, q0, [x8, #160]
0xfffffff0085dea6c: stp	q0, q0, [x8, #192]
0xfffffff0085dea70: stp	q0, q0, [x8, #224]
0xfffffff0085dea74: stp	q0, q0, [x8, #256]
0xfffffff0085dea78: stp	q0, q0, [x8, #288]
0xfffffff0085dea7c: stp	q0, q0, [x8, #320]
0xfffffff0085dea80: stp	q0, q0, [x8, #352]
0xfffffff0085dea84: stp	q0, q0, [x8, #384]
0xfffffff0085dea88: stp	q0, q0, [x8, #416]
0xfffffff0085dea8c: stp	q0, q0, [x8, #448]
0xfffffff0085dea90: str	wzr, [x20, #12428]
0xfffffff0085dea94: add	x0, x20, #3160                  ; =3160
0xfffffff0085dea98: add	x1, x21, #1472                  ; =1472
0xfffffff0085dea9c: mov	w2, #3808
0xfffffff0085deaa0: bl	#1431048 ; -> 0xfffffff00873c0a8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x700
0xfffffff0085deaa4: ldr	w8, [x20, #616]
0xfffffff0085deaa8: cmp	w8, #1                          ; =1
0xfffffff0085deaac: b.ne	#12 ; -> 0xfffffff0085deab8 __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2cc
0xfffffff0085deab0: ldr	w8, [x20, #7068]
0xfffffff0085deab4: str	w8, [x20, #620]
0xfffffff0085deab8: ldr	w8, [x20, #7000]
0xfffffff0085deabc: str	w8, [x20, #636]
0xfffffff0085deac0: mov	x0, x19
0xfffffff0085deac4: ldp	x29, x30, [sp, #128]
0xfffffff0085deac8: ldp	x20, x19, [sp, #112]
0xfffffff0085deacc: ldp	x22, x21, [sp, #96]
0xfffffff0085dead0: ldp	x24, x23, [sp, #80]
0xfffffff0085dead4: add	sp, sp, #144                    ; =144
0xfffffff0085dead8: retab
