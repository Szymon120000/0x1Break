0xfffffff0086118cc: hint	#34
0xfffffff0086118d0: pacibsp
0xfffffff0086118d4: sub	sp, sp, #192                    ; =192
0xfffffff0086118d8: stp	x26, x25, [sp, #112]
0xfffffff0086118dc: stp	x24, x23, [sp, #128]
0xfffffff0086118e0: stp	x22, x21, [sp, #144]
0xfffffff0086118e4: stp	x20, x19, [sp, #160]
0xfffffff0086118e8: stp	x29, x30, [sp, #176]
0xfffffff0086118ec: add	x29, sp, #176                   ; =176
0xfffffff0086118f0: mov	x21, x3
0xfffffff0086118f4: mov	x19, x1
0xfffffff0086118f8: ldr	w8, [x3, #104]
0xfffffff0086118fc: sub	w8, w8, #1                      ; =1
0xfffffff008611900: cmp	w8, #2                          ; =2
0xfffffff008611904: b.hs	#252 ; -> 0xfffffff008611a00 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x134
0xfffffff008611908: ldr	w8, [x21, #1296]
0xfffffff00861190c: cmp	w8, #8                          ; =8
0xfffffff008611910: b.hs	#348 ; -> 0xfffffff008611a6c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x1a0
0xfffffff008611914: ldr	w8, [x21, #1896]
0xfffffff008611918: cmp	w8, #8                          ; =8
0xfffffff00861191c: b.hs	#444 ; -> 0xfffffff008611ad8 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x20c
0xfffffff008611920: mov	w8, #17095
0xfffffff008611924: add	x24, x21, x8
0xfffffff008611928: ldr	w8, [x21, #6280]
0xfffffff00861192c: cmp	w8, #6                          ; =6
0xfffffff008611930: b.hi	#612 ; -> 0xfffffff008611b94 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2c8
0xfffffff008611934: ldr	w8, [x21, #10232]
0xfffffff008611938: cmp	w8, #15                         ; =15
0xfffffff00861193c: b.hi	#600 ; -> 0xfffffff008611b94 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2c8
0xfffffff008611940: ldr	w8, [x21, #11280]
0xfffffff008611944: cmp	w8, #16                         ; =16
0xfffffff008611948: b.hi	#588 ; -> 0xfffffff008611b94 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2c8
0xfffffff00861194c: ldrb	w8, [x24]
0xfffffff008611950: cmp	w8, #1                          ; =1
0xfffffff008611954: b.hi	#576 ; -> 0xfffffff008611b94 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2c8
0xfffffff008611958: ldr	w8, [x21, #10228]
0xfffffff00861195c: cmp	w8, #63                         ; =63
0xfffffff008611960: b.hs	#564 ; -> 0xfffffff008611b94 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x2c8
0xfffffff008611964: mov	w8, #12992
0xfffffff008611968: add	x24, x21, x8
0xfffffff00861196c: ldrb	w8, [x24]
0xfffffff008611970: cmp	w8, #65                         ; =65
0xfffffff008611974: b.hs	#952 ; -> 0xfffffff008611d2c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x460
0xfffffff008611978: mov	x23, x2
0xfffffff00861197c: mov	x22, x0
0xfffffff008611980: mov	w8, #6272
0xfffffff008611984: add	x1, x21, x8
0xfffffff008611988: mov	x0, x19
0xfffffff00861198c: bl	#-10884 ; -> 0xfffffff00860ef08 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS
0xfffffff008611990: cbz	w0, #1032 ; -> 0xfffffff008611d98 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4cc
0xfffffff008611994: mov	x20, x0
0xfffffff008611998: mov	w0, #116
0xfffffff00861199c: mov	w1, #4
0xfffffff0086119a0: bl	#761672 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086119a4: cbz	w0, #872 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff0086119a8: mov	w0, #116
0xfffffff0086119ac: bl	#761732 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086119b0: mov	x22, x0
0xfffffff0086119b4: bl	#1247220 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086119b8: mov	x21, x0
0xfffffff0086119bc: mov	w0, #4
0xfffffff0086119c0: bl	#761768 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086119c4: cbz	w22, #1408 ; -> 0xfffffff008611f44 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x678
0xfffffff0086119c8: adrp	x8, #-20135936
0xfffffff0086119cc: add	x8, x8, #1442                   ; =1442
0xfffffff0086119d0: mov	w9, #1295
0xfffffff0086119d4: stp	x8, x19, [sp, #40]
0xfffffff0086119d8: adrp	x8, #-20041728
0xfffffff0086119dc: add	x8, x8, #1857                   ; =1857
0xfffffff0086119e0: stp	x8, x9, [sp, #24]
0xfffffff0086119e4: str	x0, [sp, #16]
0xfffffff0086119e8: mov	w8, #116
0xfffffff0086119ec: adrp	x0, #-20045824
0xfffffff0086119f0: add	x0, x0, #2370                   ; =2370
0xfffffff0086119f4: stp	x21, x8, [sp]
0xfffffff0086119f8: bl	#1440864 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086119fc: b	#784 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008611a00: mov	w0, #116
0xfffffff008611a04: mov	w1, #4
0xfffffff008611a08: bl	#761568 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611a0c: cbz	w0, #764 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611a10: mov	w0, #116
0xfffffff008611a14: bl	#761628 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611a18: mov	x22, x0
0xfffffff008611a1c: bl	#1247116 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611a20: mov	x20, x0
0xfffffff008611a24: mov	w0, #4
0xfffffff008611a28: bl	#761664 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611a2c: ldr	w8, [x21, #104]
0xfffffff008611a30: mov	w9, #2
0xfffffff008611a34: cbz	w22, #272 ; -> 0xfffffff008611b44 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x278
0xfffffff008611a38: stp	xzr, x9, [sp, #64]
0xfffffff008611a3c: stp	x19, x8, [sp, #48]
0xfffffff008611a40: adrp	x8, #-20049920
0xfffffff008611a44: add	x8, x8, #4039                   ; =4039
0xfffffff008611a48: mov	w9, #1251
0xfffffff008611a4c: stp	x9, x8, [sp, #32]
0xfffffff008611a50: adrp	x8, #-20041728
0xfffffff008611a54: add	x8, x8, #1857                   ; =1857
0xfffffff008611a58: stp	x0, x8, [sp, #16]
0xfffffff008611a5c: mov	w8, #116
0xfffffff008611a60: adrp	x0, #-20049920
0xfffffff008611a64: add	x0, x0, #3967                   ; =3967
0xfffffff008611a68: b	#420 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611a6c: mov	w0, #116
0xfffffff008611a70: mov	w1, #4
0xfffffff008611a74: bl	#761460 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611a78: cbz	w0, #656 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611a7c: mov	w0, #116
0xfffffff008611a80: bl	#761520 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611a84: mov	x22, x0
0xfffffff008611a88: bl	#1247008 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611a8c: mov	x20, x0
0xfffffff008611a90: mov	w0, #4
0xfffffff008611a94: bl	#761556 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611a98: ldr	w8, [x21, #1296]
0xfffffff008611a9c: mov	w9, #7
0xfffffff008611aa0: cbz	w22, #376 ; -> 0xfffffff008611c18 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x34c
0xfffffff008611aa4: stp	x8, x9, [sp, #56]
0xfffffff008611aa8: adrp	x8, #-20041728
0xfffffff008611aac: add	x8, x8, #1564                   ; =1564
0xfffffff008611ab0: mov	w9, #1259
0xfffffff008611ab4: stp	x8, x19, [sp, #40]
0xfffffff008611ab8: adrp	x8, #-20041728
0xfffffff008611abc: add	x8, x8, #1857                   ; =1857
0xfffffff008611ac0: stp	x8, x9, [sp, #24]
0xfffffff008611ac4: str	x0, [sp, #16]
0xfffffff008611ac8: mov	w8, #116
0xfffffff008611acc: adrp	x0, #-20045824
0xfffffff008611ad0: add	x0, x0, #1526                   ; =1526
0xfffffff008611ad4: b	#312 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611ad8: mov	w0, #116
0xfffffff008611adc: mov	w1, #4
0xfffffff008611ae0: bl	#761352 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611ae4: cbz	w0, #548 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611ae8: mov	w0, #116
0xfffffff008611aec: bl	#761412 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611af0: mov	x22, x0
0xfffffff008611af4: bl	#1246900 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611af8: mov	x20, x0
0xfffffff008611afc: mov	w0, #4
0xfffffff008611b00: bl	#761448 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611b04: ldr	w8, [x21, #1896]
0xfffffff008611b08: mov	w9, #7
0xfffffff008611b0c: cbz	w22, #348 ; -> 0xfffffff008611c68 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x39c
0xfffffff008611b10: stp	x8, x9, [sp, #56]
0xfffffff008611b14: adrp	x8, #-20045824
0xfffffff008611b18: add	x8, x8, #1813                   ; =1813
0xfffffff008611b1c: mov	w9, #1269
0xfffffff008611b20: stp	x8, x19, [sp, #40]
0xfffffff008611b24: adrp	x8, #-20041728
0xfffffff008611b28: add	x8, x8, #1857                   ; =1857
0xfffffff008611b2c: stp	x8, x9, [sp, #24]
0xfffffff008611b30: str	x0, [sp, #16]
0xfffffff008611b34: mov	w8, #116
0xfffffff008611b38: adrp	x0, #-20045824
0xfffffff008611b3c: add	x0, x0, #1727                   ; =1727
0xfffffff008611b40: b	#204 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611b44: stp	xzr, x9, [sp, #64]
0xfffffff008611b48: stp	x19, x8, [sp, #48]
0xfffffff008611b4c: adrp	x8, #-20049920
0xfffffff008611b50: add	x8, x8, #4039                   ; =4039
0xfffffff008611b54: mov	w9, #1251
0xfffffff008611b58: stp	x9, x8, [sp, #32]
0xfffffff008611b5c: adrp	x8, #-20041728
0xfffffff008611b60: add	x8, x8, #1857                   ; =1857
0xfffffff008611b64: stp	x0, x8, [sp, #16]
0xfffffff008611b68: mov	w8, #116
0xfffffff008611b6c: stp	x20, x8, [sp]
0xfffffff008611b70: adrp	x0, #-20451328
0xfffffff008611b74: add	x0, x0, #1232                   ; =1232
0xfffffff008611b78: adrp	x1, #-8192000
0xfffffff008611b7c: ldr	x1, [x1, #3800]
0xfffffff008611b80: adrp	x3, #-19738624
0xfffffff008611b84: add	x3, x3, #1895                   ; =1895
0xfffffff008611b88: mov	w2, #0
0xfffffff008611b8c: bl	#1440236 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611b90: b	#376 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611b94: mov	w0, #116
0xfffffff008611b98: mov	w1, #4
0xfffffff008611b9c: bl	#761164 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611ba0: cbz	w0, #360 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611ba4: mov	w0, #116
0xfffffff008611ba8: bl	#761224 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611bac: mov	x22, x0
0xfffffff008611bb0: bl	#1246712 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611bb4: mov	x20, x0
0xfffffff008611bb8: mov	w0, #4
0xfffffff008611bbc: bl	#761260 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611bc0: ldr	w8, [x21, #6280]
0xfffffff008611bc4: ldr	w9, [x21, #10232]
0xfffffff008611bc8: ldr	w10, [x21, #11280]
0xfffffff008611bcc: ldrb	w11, [x24]
0xfffffff008611bd0: ldr	w12, [x21, #10228]
0xfffffff008611bd4: cbz	w22, #228 ; -> 0xfffffff008611cb8 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x3ec
0xfffffff008611bd8: stp	x11, x12, [sp, #80]
0xfffffff008611bdc: stp	x9, x10, [sp, #64]
0xfffffff008611be0: stp	x19, x8, [sp, #48]
0xfffffff008611be4: adrp	x8, #-20045824
0xfffffff008611be8: add	x8, x8, #1995                   ; =1995
0xfffffff008611bec: mov	w9, #1284
0xfffffff008611bf0: stp	x9, x8, [sp, #32]
0xfffffff008611bf4: adrp	x8, #-20041728
0xfffffff008611bf8: add	x8, x8, #1857                   ; =1857
0xfffffff008611bfc: stp	x0, x8, [sp, #16]
0xfffffff008611c00: mov	w8, #116
0xfffffff008611c04: adrp	x0, #-20045824
0xfffffff008611c08: add	x0, x0, #1918                   ; =1918
0xfffffff008611c0c: stp	x20, x8, [sp]
0xfffffff008611c10: bl	#1440328 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008611c14: b	#244 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611c18: stp	x8, x9, [sp, #56]
0xfffffff008611c1c: adrp	x8, #-20041728
0xfffffff008611c20: add	x8, x8, #1564                   ; =1564
0xfffffff008611c24: mov	w9, #1259
0xfffffff008611c28: stp	x8, x19, [sp, #40]
0xfffffff008611c2c: adrp	x8, #-20041728
0xfffffff008611c30: add	x8, x8, #1857                   ; =1857
0xfffffff008611c34: stp	x8, x9, [sp, #24]
0xfffffff008611c38: mov	w8, #116
0xfffffff008611c3c: stp	x8, x0, [sp, #8]
0xfffffff008611c40: str	x20, [sp]
0xfffffff008611c44: adrp	x0, #-20451328
0xfffffff008611c48: add	x0, x0, #1232                   ; =1232
0xfffffff008611c4c: adrp	x1, #-8192000
0xfffffff008611c50: ldr	x1, [x1, #3800]
0xfffffff008611c54: adrp	x3, #-19738624
0xfffffff008611c58: add	x3, x3, #1966                   ; =1966
0xfffffff008611c5c: mov	w2, #0
0xfffffff008611c60: bl	#1440024 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611c64: b	#164 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611c68: stp	x8, x9, [sp, #56]
0xfffffff008611c6c: adrp	x8, #-20045824
0xfffffff008611c70: add	x8, x8, #1813                   ; =1813
0xfffffff008611c74: mov	w9, #1269
0xfffffff008611c78: stp	x8, x19, [sp, #40]
0xfffffff008611c7c: adrp	x8, #-20041728
0xfffffff008611c80: add	x8, x8, #1857                   ; =1857
0xfffffff008611c84: stp	x8, x9, [sp, #24]
0xfffffff008611c88: mov	w8, #116
0xfffffff008611c8c: stp	x8, x0, [sp, #8]
0xfffffff008611c90: str	x20, [sp]
0xfffffff008611c94: adrp	x0, #-20451328
0xfffffff008611c98: add	x0, x0, #1232                   ; =1232
0xfffffff008611c9c: adrp	x1, #-8192000
0xfffffff008611ca0: ldr	x1, [x1, #3800]
0xfffffff008611ca4: adrp	x3, #-19738624
0xfffffff008611ca8: add	x3, x3, #2038                   ; =2038
0xfffffff008611cac: mov	w2, #0
0xfffffff008611cb0: bl	#1439944 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611cb4: b	#84 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611cb8: stp	x11, x12, [sp, #80]
0xfffffff008611cbc: stp	x9, x10, [sp, #64]
0xfffffff008611cc0: stp	x19, x8, [sp, #48]
0xfffffff008611cc4: adrp	x8, #-20045824
0xfffffff008611cc8: add	x8, x8, #1995                   ; =1995
0xfffffff008611ccc: mov	w9, #1284
0xfffffff008611cd0: stp	x9, x8, [sp, #32]
0xfffffff008611cd4: adrp	x8, #-20041728
0xfffffff008611cd8: add	x8, x8, #1857                   ; =1857
0xfffffff008611cdc: stp	x0, x8, [sp, #16]
0xfffffff008611ce0: mov	w8, #116
0xfffffff008611ce4: adrp	x3, #-19738624
0xfffffff008611ce8: add	x3, x3, #2123                   ; =2123
0xfffffff008611cec: stp	x20, x8, [sp]
0xfffffff008611cf0: adrp	x0, #-20451328
0xfffffff008611cf4: add	x0, x0, #1232                   ; =1232
0xfffffff008611cf8: adrp	x1, #-8192000
0xfffffff008611cfc: ldr	x1, [x1, #3800]
0xfffffff008611d00: mov	w2, #0
0xfffffff008611d04: bl	#1439860 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611d08: mov	w20, #-1001
0xfffffff008611d0c: mov	x0, x20
0xfffffff008611d10: ldp	x29, x30, [sp, #176]
0xfffffff008611d14: ldp	x20, x19, [sp, #160]
0xfffffff008611d18: ldp	x22, x21, [sp, #144]
0xfffffff008611d1c: ldp	x24, x23, [sp, #128]
0xfffffff008611d20: ldp	x26, x25, [sp, #112]
0xfffffff008611d24: add	sp, sp, #192                    ; =192
0xfffffff008611d28: retab
0xfffffff008611d2c: mov	w0, #116
0xfffffff008611d30: mov	w1, #4
0xfffffff008611d34: bl	#760756 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611d38: cbz	w0, #-48 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611d3c: mov	w0, #116
0xfffffff008611d40: bl	#760816 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611d44: mov	x21, x0
0xfffffff008611d48: bl	#1246304 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611d4c: mov	x20, x0
0xfffffff008611d50: mov	w0, #4
0xfffffff008611d54: bl	#760852 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611d58: ldrb	w8, [x24]
0xfffffff008611d5c: mov	w9, #64
0xfffffff008611d60: cbz	w21, #288 ; -> 0xfffffff008611e80 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x5b4
0xfffffff008611d64: stp	x8, x9, [sp, #56]
0xfffffff008611d68: adrp	x8, #-20045824
0xfffffff008611d6c: add	x8, x8, #2322                   ; =2322
0xfffffff008611d70: mov	w9, #1289
0xfffffff008611d74: stp	x8, x19, [sp, #40]
0xfffffff008611d78: adrp	x8, #-20041728
0xfffffff008611d7c: add	x8, x8, #1857                   ; =1857
0xfffffff008611d80: stp	x8, x9, [sp, #24]
0xfffffff008611d84: str	x0, [sp, #16]
0xfffffff008611d88: mov	w8, #116
0xfffffff008611d8c: adrp	x0, #-20045824
0xfffffff008611d90: add	x0, x0, #2241                   ; =2241
0xfffffff008611d94: b	#-392 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611d98: mov	x24, #0
0xfffffff008611d9c: mov	w8, #17232
0xfffffff008611da0: add	x8, x21, x8
0xfffffff008611da4: mov	w11, #1
0xfffffff008611da8: mov	w9, #7284
0xfffffff008611dac: mov	x10, x11
0xfffffff008611db0: mul	x11, x24, x9
0xfffffff008611db4: add	x25, x8, x11
0xfffffff008611db8: ldr	w11, [x25, #8]
0xfffffff008611dbc: cmp	w11, #6                         ; =6
0xfffffff008611dc0: b.hi	#272 ; -> 0xfffffff008611ed0 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x604
0xfffffff008611dc4: ldr	w11, [x25, #6956]
0xfffffff008611dc8: cmp	w11, #17                        ; =17
0xfffffff008611dcc: b.hs	#260 ; -> 0xfffffff008611ed0 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x604
0xfffffff008611dd0: ldr	w11, [x25, #500]
0xfffffff008611dd4: cmp	w11, #13                        ; =13
0xfffffff008611dd8: b.hs	#440 ; -> 0xfffffff008611f90 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x6c4
0xfffffff008611ddc: mov	w11, #0
0xfffffff008611de0: mov	w24, #1
0xfffffff008611de4: tbnz	w10, #0, #-56 ; -> 0xfffffff008611dac __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x4e0
0xfffffff008611de8: ldr	w8, [x21, #1504]
0xfffffff008611dec: cmp	w8, #3                          ; =3
0xfffffff008611df0: b.hs	#608 ; -> 0xfffffff008612050 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x784
0xfffffff008611df4: ldp	w3, w4, [x21, #60]
0xfffffff008611df8: mov	x0, x19
0xfffffff008611dfc: mov	w1, #3
0xfffffff008611e00: mov	w2, #0
0xfffffff008611e04: mov	w5, #1
0xfffffff008611e08: bl	#79332 ; -> 0xfffffff0086253ec __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x38c
0xfffffff008611e0c: cbz	w0, #776 ; -> 0xfffffff008612114 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x848
0xfffffff008611e10: mov	x20, x0
0xfffffff008611e14: mov	w0, #116
0xfffffff008611e18: mov	w1, #4
0xfffffff008611e1c: bl	#760524 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611e20: cbz	w0, #-276 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008611e24: mov	w0, #116
0xfffffff008611e28: bl	#760584 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611e2c: mov	x23, x0
0xfffffff008611e30: bl	#1246072 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611e34: mov	x22, x0
0xfffffff008611e38: mov	w0, #4
0xfffffff008611e3c: bl	#760620 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611e40: ldp	w8, w9, [x21, #60]
0xfffffff008611e44: cbz	w23, #1096 ; -> 0xfffffff00861228c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x9c0
0xfffffff008611e48: stp	x8, x9, [sp, #56]
0xfffffff008611e4c: adrp	x8, #-20135936
0xfffffff008611e50: add	x8, x8, #1442                   ; =1442
0xfffffff008611e54: mov	w9, #1331
0xfffffff008611e58: stp	x8, x19, [sp, #40]
0xfffffff008611e5c: adrp	x8, #-20041728
0xfffffff008611e60: add	x8, x8, #1857                   ; =1857
0xfffffff008611e64: stp	x8, x9, [sp, #24]
0xfffffff008611e68: str	x0, [sp, #16]
0xfffffff008611e6c: mov	w8, #116
0xfffffff008611e70: adrp	x0, #-20045824
0xfffffff008611e74: add	x0, x0, #273                    ; =273
0xfffffff008611e78: stp	x22, x8, [sp]
0xfffffff008611e7c: b	#-1156 ; -> 0xfffffff0086119f8 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x12c
0xfffffff008611e80: stp	x8, x9, [sp, #56]
0xfffffff008611e84: adrp	x8, #-20045824
0xfffffff008611e88: add	x8, x8, #2322                   ; =2322
0xfffffff008611e8c: mov	w9, #1289
0xfffffff008611e90: stp	x8, x19, [sp, #40]
0xfffffff008611e94: adrp	x8, #-20041728
0xfffffff008611e98: add	x8, x8, #1857                   ; =1857
0xfffffff008611e9c: stp	x8, x9, [sp, #24]
0xfffffff008611ea0: mov	w8, #116
0xfffffff008611ea4: stp	x8, x0, [sp, #8]
0xfffffff008611ea8: str	x20, [sp]
0xfffffff008611eac: adrp	x0, #-20451328
0xfffffff008611eb0: add	x0, x0, #1232                   ; =1232
0xfffffff008611eb4: adrp	x1, #-8192000
0xfffffff008611eb8: ldr	x1, [x1, #3800]
0xfffffff008611ebc: adrp	x3, #-19738624
0xfffffff008611ec0: add	x3, x3, #2199                   ; =2199
0xfffffff008611ec4: mov	w2, #0
0xfffffff008611ec8: bl	#1439408 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611ecc: b	#-452 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611ed0: mov	w0, #116
0xfffffff008611ed4: mov	w1, #4
0xfffffff008611ed8: bl	#760336 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611edc: cbz	w0, #-468 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611ee0: mov	w0, #116
0xfffffff008611ee4: bl	#760396 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611ee8: mov	x21, x0
0xfffffff008611eec: bl	#1245884 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611ef0: mov	x20, x0
0xfffffff008611ef4: mov	w0, #4
0xfffffff008611ef8: bl	#760432 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611efc: ldr	w8, [x25, #8]
0xfffffff008611f00: ldr	w9, [x25, #6956]
0xfffffff008611f04: mov	w10, #7
0xfffffff008611f08: cbz	w21, #244 ; -> 0xfffffff008611ffc __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x730
0xfffffff008611f0c: stp	x9, x10, [sp, #72]
0xfffffff008611f10: stp	x24, x8, [sp, #56]
0xfffffff008611f14: adrp	x8, #-20045824
0xfffffff008611f18: add	x8, x8, #2528                   ; =2528
0xfffffff008611f1c: mov	w9, #1306
0xfffffff008611f20: stp	x8, x19, [sp, #40]
0xfffffff008611f24: adrp	x8, #-20041728
0xfffffff008611f28: add	x8, x8, #1857                   ; =1857
0xfffffff008611f2c: stp	x8, x9, [sp, #24]
0xfffffff008611f30: str	x0, [sp, #16]
0xfffffff008611f34: mov	w8, #116
0xfffffff008611f38: adrp	x0, #-20045824
0xfffffff008611f3c: add	x0, x0, #2454                   ; =2454
0xfffffff008611f40: b	#-820 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611f44: adrp	x8, #-20135936
0xfffffff008611f48: add	x8, x8, #1442                   ; =1442
0xfffffff008611f4c: mov	w9, #1295
0xfffffff008611f50: stp	x8, x19, [sp, #40]
0xfffffff008611f54: adrp	x8, #-20041728
0xfffffff008611f58: add	x8, x8, #1857                   ; =1857
0xfffffff008611f5c: stp	x8, x9, [sp, #24]
0xfffffff008611f60: mov	w8, #116
0xfffffff008611f64: stp	x8, x0, [sp, #8]
0xfffffff008611f68: str	x21, [sp]
0xfffffff008611f6c: adrp	x0, #-20451328
0xfffffff008611f70: add	x0, x0, #1232                   ; =1232
0xfffffff008611f74: adrp	x1, #-8192000
0xfffffff008611f78: ldr	x1, [x1, #3800]
0xfffffff008611f7c: adrp	x3, #-19738624
0xfffffff008611f80: add	x3, x3, #2279                   ; =2279
0xfffffff008611f84: mov	w2, #0
0xfffffff008611f88: bl	#1439216 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008611f8c: b	#-640 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008611f90: mov	w0, #116
0xfffffff008611f94: mov	w1, #4
0xfffffff008611f98: bl	#760144 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008611f9c: cbz	w0, #-660 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008611fa0: mov	w0, #116
0xfffffff008611fa4: bl	#760204 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008611fa8: mov	x21, x0
0xfffffff008611fac: bl	#1245692 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008611fb0: mov	x20, x0
0xfffffff008611fb4: mov	w0, #4
0xfffffff008611fb8: bl	#760240 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008611fbc: ldr	w8, [x25, #500]
0xfffffff008611fc0: mov	w9, #12
0xfffffff008611fc4: cbz	w21, #256 ; -> 0xfffffff0086120c4 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x7f8
0xfffffff008611fc8: stp	x8, x9, [sp, #64]
0xfffffff008611fcc: stp	x19, x24, [sp, #48]
0xfffffff008611fd0: adrp	x8, #-20045824
0xfffffff008611fd4: add	x8, x8, #1465                   ; =1465
0xfffffff008611fd8: mov	w9, #1315
0xfffffff008611fdc: stp	x9, x8, [sp, #32]
0xfffffff008611fe0: adrp	x8, #-20041728
0xfffffff008611fe4: add	x8, x8, #1857                   ; =1857
0xfffffff008611fe8: stp	x0, x8, [sp, #16]
0xfffffff008611fec: mov	w8, #116
0xfffffff008611ff0: adrp	x0, #-20045824
0xfffffff008611ff4: add	x0, x0, #1364                   ; =1364
0xfffffff008611ff8: b	#-1004 ; -> 0xfffffff008611c0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x340
0xfffffff008611ffc: stp	x9, x10, [sp, #72]
0xfffffff008612000: stp	x24, x8, [sp, #56]
0xfffffff008612004: adrp	x8, #-20049920
0xfffffff008612008: add	x8, x8, #2528                   ; =2528
0xfffffff00861200c: mov	w9, #1306
0xfffffff008612010: stp	x8, x19, [sp, #40]
0xfffffff008612014: adrp	x8, #-20045824
0xfffffff008612018: add	x8, x8, #1857                   ; =1857
0xfffffff00861201c: stp	x8, x9, [sp, #24]
0xfffffff008612020: mov	w8, #116
0xfffffff008612024: adrp	x3, #-19742720
0xfffffff008612028: add	x3, x3, #2362                   ; =2362
0xfffffff00861202c: stp	x8, x0, [sp, #8]
0xfffffff008612030: str	x20, [sp]
0xfffffff008612034: adrp	x0, #-20455424
0xfffffff008612038: add	x0, x0, #1232                   ; =1232
0xfffffff00861203c: adrp	x1, #-8196096
0xfffffff008612040: ldr	x1, [x1, #3800]
0xfffffff008612044: mov	w2, #0
0xfffffff008612048: bl	#1439024 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00861204c: b	#-836 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612050: mov	w0, #116
0xfffffff008612054: mov	w1, #4
0xfffffff008612058: bl	#759952 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00861205c: cbz	w0, #-852 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612060: mov	w0, #116
0xfffffff008612064: bl	#760012 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612068: mov	x20, x0
0xfffffff00861206c: bl	#1245500 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612070: mov	x19, x0
0xfffffff008612074: mov	w0, #4
0xfffffff008612078: bl	#760048 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00861207c: ldr	x8, [x22, #96]
0xfffffff008612080: ldr	w9, [x21, #1504]
0xfffffff008612084: mov	w10, #2
0xfffffff008612088: cbz	w20, #328 ; -> 0xfffffff0086121d0 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x904
0xfffffff00861208c: stp	x9, x10, [sp, #64]
0xfffffff008612090: stp	x22, x8, [sp, #48]
0xfffffff008612094: adrp	x8, #-20045824
0xfffffff008612098: add	x8, x8, #1961                   ; =1961
0xfffffff00861209c: mov	w9, #1325
0xfffffff0086120a0: stp	x9, x8, [sp, #32]
0xfffffff0086120a4: adrp	x8, #-20045824
0xfffffff0086120a8: add	x8, x8, #1857                   ; =1857
0xfffffff0086120ac: stp	x0, x8, [sp, #16]
0xfffffff0086120b0: mov	w8, #116
0xfffffff0086120b4: adrp	x0, #-20045824
0xfffffff0086120b8: add	x0, x0, #1882                   ; =1882
0xfffffff0086120bc: stp	x19, x8, [sp]
0xfffffff0086120c0: b	#-1200 ; -> 0xfffffff008611c10 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x344
0xfffffff0086120c4: stp	x8, x9, [sp, #64]
0xfffffff0086120c8: stp	x19, x24, [sp, #48]
0xfffffff0086120cc: adrp	x8, #-20049920
0xfffffff0086120d0: add	x8, x8, #1465                   ; =1465
0xfffffff0086120d4: mov	w9, #1315
0xfffffff0086120d8: stp	x9, x8, [sp, #32]
0xfffffff0086120dc: adrp	x8, #-20045824
0xfffffff0086120e0: add	x8, x8, #1857                   ; =1857
0xfffffff0086120e4: stp	x0, x8, [sp, #16]
0xfffffff0086120e8: mov	w8, #116
0xfffffff0086120ec: stp	x20, x8, [sp]
0xfffffff0086120f0: adrp	x0, #-20455424
0xfffffff0086120f4: add	x0, x0, #1232                   ; =1232
0xfffffff0086120f8: adrp	x1, #-8196096
0xfffffff0086120fc: ldr	x1, [x1, #3800]
0xfffffff008612100: adrp	x3, #-19742720
0xfffffff008612104: add	x3, x3, #2435                   ; =2435
0xfffffff008612108: mov	w2, #0
0xfffffff00861210c: bl	#1438828 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008612110: b	#-1032 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612114: ldr	w8, [x21, #1056]
0xfffffff008612118: cmp	w8, #21                         ; =21
0xfffffff00861211c: b.hs	#260 ; -> 0xfffffff008612220 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x954
0xfffffff008612120: ldr	w8, [x22, #7044]
0xfffffff008612124: cbz	w8, #16 ; -> 0xfffffff008612134 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x868
0xfffffff008612128: ldr	w9, [x21, #60]
0xfffffff00861212c: cmp	w8, w9
0xfffffff008612130: b.ne	#428 ; -> 0xfffffff0086122dc __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0xa10
0xfffffff008612134: ldr	w8, [x22, #7048]
0xfffffff008612138: cbz	w8, #16 ; -> 0xfffffff008612148 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x87c
0xfffffff00861213c: ldr	w9, [x21, #64]
0xfffffff008612140: cmp	w8, w9
0xfffffff008612144: b.ne	#408 ; -> 0xfffffff0086122dc __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0xa10
0xfffffff008612148: ldr	x0, [x22, #56]
0xfffffff00861214c: bl	#1322020 ; -> 0xfffffff008754d70 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
0xfffffff008612150: mov	w8, #5720
0xfffffff008612154: add	x1, x21, x8
0xfffffff008612158: bl	#1199896 ; -> 0xfffffff008737070 __ZN9AVE_SVERC5PrintEjiPKci+0x588
0xfffffff00861215c: mov	x20, x0
0xfffffff008612160: cbz	w0, #-1108 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612164: mov	w0, #116
0xfffffff008612168: mov	w1, #4
0xfffffff00861216c: bl	#759676 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008612170: cbz	w0, #-1124 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff008612174: mov	w0, #116
0xfffffff008612178: bl	#759736 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00861217c: mov	x21, x0
0xfffffff008612180: bl	#1245224 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612184: mov	x19, x0
0xfffffff008612188: mov	w0, #4
0xfffffff00861218c: bl	#759772 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612190: ldr	x8, [x22, #96]
0xfffffff008612194: cbz	w21, #620 ; -> 0xfffffff008612400 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0xb34
0xfffffff008612198: stp	x8, x23, [sp, #56]
0xfffffff00861219c: adrp	x8, #-20140032
0xfffffff0086121a0: add	x8, x8, #1442                   ; =1442
0xfffffff0086121a4: mov	w9, #1358
0xfffffff0086121a8: stp	x8, x22, [sp, #40]
0xfffffff0086121ac: adrp	x8, #-20045824
0xfffffff0086121b0: add	x8, x8, #1857                   ; =1857
0xfffffff0086121b4: stp	x8, x9, [sp, #24]
0xfffffff0086121b8: str	x0, [sp, #16]
0xfffffff0086121bc: mov	w8, #116
0xfffffff0086121c0: adrp	x0, #-20045824
0xfffffff0086121c4: add	x0, x0, #1770                   ; =1770
0xfffffff0086121c8: stp	x19, x8, [sp]
0xfffffff0086121cc: b	#-2004 ; -> 0xfffffff0086119f8 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x12c
0xfffffff0086121d0: stp	x9, x10, [sp, #64]
0xfffffff0086121d4: stp	x22, x8, [sp, #48]
0xfffffff0086121d8: adrp	x8, #-20045824
0xfffffff0086121dc: add	x8, x8, #1961                   ; =1961
0xfffffff0086121e0: mov	w9, #1325
0xfffffff0086121e4: stp	x9, x8, [sp, #32]
0xfffffff0086121e8: adrp	x8, #-20045824
0xfffffff0086121ec: add	x8, x8, #1857                   ; =1857
0xfffffff0086121f0: stp	x0, x8, [sp, #16]
0xfffffff0086121f4: mov	w8, #116
0xfffffff0086121f8: stp	x19, x8, [sp]
0xfffffff0086121fc: adrp	x0, #-20455424
0xfffffff008612200: add	x0, x0, #1232                   ; =1232
0xfffffff008612204: adrp	x1, #-8196096
0xfffffff008612208: ldr	x1, [x1, #3800]
0xfffffff00861220c: adrp	x3, #-19742720
0xfffffff008612210: add	x3, x3, #2535                   ; =2535
0xfffffff008612214: mov	w2, #0
0xfffffff008612218: bl	#1438560 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00861221c: b	#-1300 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612220: mov	w0, #116
0xfffffff008612224: mov	w1, #4
0xfffffff008612228: bl	#759488 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00861222c: cbz	w0, #-1316 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612230: mov	w0, #116
0xfffffff008612234: bl	#759548 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008612238: mov	x20, x0
0xfffffff00861223c: bl	#1245036 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008612240: mov	x19, x0
0xfffffff008612244: mov	w0, #4
0xfffffff008612248: bl	#759584 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00861224c: ldr	x8, [x22, #96]
0xfffffff008612250: ldr	w9, [x21, #1056]
0xfffffff008612254: cbz	w20, #260 ; -> 0xfffffff008612358 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0xa8c
0xfffffff008612258: stp	x23, x9, [sp, #64]
0xfffffff00861225c: stp	x22, x8, [sp, #48]
0xfffffff008612260: adrp	x8, #-20045824
0xfffffff008612264: add	x8, x8, #1384                   ; =1384
0xfffffff008612268: mov	w9, #1343
0xfffffff00861226c: stp	x9, x8, [sp, #32]
0xfffffff008612270: adrp	x8, #-20045824
0xfffffff008612274: add	x8, x8, #1857                   ; =1857
0xfffffff008612278: stp	x0, x8, [sp, #16]
0xfffffff00861227c: mov	w8, #116
0xfffffff008612280: adrp	x0, #-20045824
0xfffffff008612284: add	x0, x0, #1304                   ; =1304
0xfffffff008612288: b	#-460 ; -> 0xfffffff0086120bc __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x7f0
0xfffffff00861228c: stp	x8, x9, [sp, #56]
0xfffffff008612290: adrp	x8, #-20140032
0xfffffff008612294: add	x8, x8, #1442                   ; =1442
0xfffffff008612298: mov	w9, #1331
0xfffffff00861229c: stp	x8, x19, [sp, #40]
0xfffffff0086122a0: adrp	x8, #-20045824
0xfffffff0086122a4: add	x8, x8, #1857                   ; =1857
0xfffffff0086122a8: stp	x8, x9, [sp, #24]
0xfffffff0086122ac: mov	w8, #116
0xfffffff0086122b0: stp	x8, x0, [sp, #8]
0xfffffff0086122b4: str	x22, [sp]
0xfffffff0086122b8: adrp	x0, #-20455424
0xfffffff0086122bc: add	x0, x0, #1232                   ; =1232
0xfffffff0086122c0: adrp	x1, #-8196096
0xfffffff0086122c4: ldr	x1, [x1, #3800]
0xfffffff0086122c8: adrp	x3, #-19742720
0xfffffff0086122cc: add	x3, x3, #2613                   ; =2613
0xfffffff0086122d0: mov	w2, #0
0xfffffff0086122d4: bl	#1438372 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086122d8: b	#-1484 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
0xfffffff0086122dc: mov	w0, #116
0xfffffff0086122e0: mov	w1, #4
0xfffffff0086122e4: bl	#759300 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086122e8: cbz	w0, #-1504 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff0086122ec: mov	w0, #116
0xfffffff0086122f0: bl	#759360 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086122f4: mov	x20, x0
0xfffffff0086122f8: bl	#1244848 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086122fc: mov	x19, x0
0xfffffff008612300: mov	w0, #4
0xfffffff008612304: bl	#759396 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008612308: ldr	w8, [x22, #7044]
0xfffffff00861230c: ldr	w9, [x22, #7048]
0xfffffff008612310: ldp	w10, w11, [x21, #60]
0xfffffff008612314: ldr	x12, [x22, #96]
0xfffffff008612318: cbz	w20, #144 ; -> 0xfffffff0086123a8 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0xadc
0xfffffff00861231c: stp	x12, x23, [sp, #88]
0xfffffff008612320: stp	x11, x22, [sp, #72]
0xfffffff008612324: stp	x9, x10, [sp, #56]
0xfffffff008612328: str	x8, [sp, #48]
0xfffffff00861232c: adrp	x8, #-20049920
0xfffffff008612330: add	x8, x8, #3829                   ; =3829
0xfffffff008612334: mov	w9, #1354
0xfffffff008612338: stp	x9, x8, [sp, #32]
0xfffffff00861233c: adrp	x8, #-20045824
0xfffffff008612340: add	x8, x8, #1857                   ; =1857
0xfffffff008612344: stp	x0, x8, [sp, #16]
0xfffffff008612348: mov	w8, #116
0xfffffff00861234c: adrp	x0, #-20049920
0xfffffff008612350: add	x0, x0, #3691                   ; =3691
0xfffffff008612354: b	#-664 ; -> 0xfffffff0086120bc __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x7f0
0xfffffff008612358: stp	x23, x9, [sp, #64]
0xfffffff00861235c: stp	x22, x8, [sp, #48]
0xfffffff008612360: adrp	x8, #-20045824
0xfffffff008612364: add	x8, x8, #1384                   ; =1384
0xfffffff008612368: mov	w9, #1343
0xfffffff00861236c: stp	x9, x8, [sp, #32]
0xfffffff008612370: adrp	x8, #-20045824
0xfffffff008612374: add	x8, x8, #1857                   ; =1857
0xfffffff008612378: stp	x0, x8, [sp, #16]
0xfffffff00861237c: mov	w8, #116
0xfffffff008612380: stp	x19, x8, [sp]
0xfffffff008612384: adrp	x0, #-20455424
0xfffffff008612388: add	x0, x0, #1232                   ; =1232
0xfffffff00861238c: adrp	x1, #-8196096
0xfffffff008612390: ldr	x1, [x1, #3800]
0xfffffff008612394: adrp	x3, #-19742720
0xfffffff008612398: add	x3, x3, #2681                   ; =2681
0xfffffff00861239c: mov	w2, #0
0xfffffff0086123a0: bl	#1438168 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086123a4: b	#-1692 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff0086123a8: stp	x12, x23, [sp, #88]
0xfffffff0086123ac: stp	x11, x22, [sp, #72]
0xfffffff0086123b0: stp	x9, x10, [sp, #56]
0xfffffff0086123b4: str	x8, [sp, #48]
0xfffffff0086123b8: adrp	x8, #-20049920
0xfffffff0086123bc: add	x8, x8, #3829                   ; =3829
0xfffffff0086123c0: mov	w9, #1354
0xfffffff0086123c4: stp	x9, x8, [sp, #32]
0xfffffff0086123c8: adrp	x8, #-20045824
0xfffffff0086123cc: add	x8, x8, #1857                   ; =1857
0xfffffff0086123d0: stp	x0, x8, [sp, #16]
0xfffffff0086123d4: mov	w8, #116
0xfffffff0086123d8: adrp	x3, #-19742720
0xfffffff0086123dc: add	x3, x3, #2760                   ; =2760
0xfffffff0086123e0: stp	x19, x8, [sp]
0xfffffff0086123e4: adrp	x0, #-20455424
0xfffffff0086123e8: add	x0, x0, #1232                   ; =1232
0xfffffff0086123ec: adrp	x1, #-8196096
0xfffffff0086123f0: ldr	x1, [x1, #3800]
0xfffffff0086123f4: mov	w2, #0
0xfffffff0086123f8: bl	#1438080 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086123fc: b	#-1780 ; -> 0xfffffff008611d08 __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x43c
0xfffffff008612400: stp	x8, x23, [sp, #56]
0xfffffff008612404: adrp	x8, #-20140032
0xfffffff008612408: add	x8, x8, #1442                   ; =1442
0xfffffff00861240c: mov	w9, #1358
0xfffffff008612410: stp	x8, x22, [sp, #40]
0xfffffff008612414: adrp	x8, #-20045824
0xfffffff008612418: add	x8, x8, #1857                   ; =1857
0xfffffff00861241c: stp	x8, x9, [sp, #24]
0xfffffff008612420: mov	w8, #116
0xfffffff008612424: stp	x8, x0, [sp, #8]
0xfffffff008612428: str	x19, [sp]
0xfffffff00861242c: adrp	x0, #-20455424
0xfffffff008612430: add	x0, x0, #1232                   ; =1232
0xfffffff008612434: adrp	x1, #-8196096
0xfffffff008612438: ldr	x1, [x1, #3800]
0xfffffff00861243c: adrp	x3, #-19742720
0xfffffff008612440: add	x3, x3, #2870                   ; =2870
0xfffffff008612444: mov	w2, #0
0xfffffff008612448: bl	#1438000 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00861244c: b	#-1856 ; -> 0xfffffff008611d0c __Z24AVE_Client_CheckMCTFInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x440
