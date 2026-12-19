0xfffffff0085dcf00: hint	#34
0xfffffff0085dcf04: pacibsp
0xfffffff0085dcf08: sub	sp, sp, #176                    ; =176
0xfffffff0085dcf0c: stp	x24, x23, [sp, #112]
0xfffffff0085dcf10: stp	x22, x21, [sp, #128]
0xfffffff0085dcf14: stp	x20, x19, [sp, #144]
0xfffffff0085dcf18: stp	x29, x30, [sp, #160]
0xfffffff0085dcf1c: add	x29, sp, #160                   ; =160
0xfffffff0085dcf20: mov	x21, x2
0xfffffff0085dcf24: mov	x20, x1
0xfffffff0085dcf28: mov	x19, x0
0xfffffff0085dcf2c: ldr	w8, [x0, #7036]
0xfffffff0085dcf30: cbz	w8, #16 ; -> 0xfffffff0085dcf40 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x40
0xfffffff0085dcf34: ldr	w9, [x21, #60]
0xfffffff0085dcf38: cmp	w8, w9
0xfffffff0085dcf3c: b.ne	#252 ; -> 0xfffffff0085dd038 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x138
0xfffffff0085dcf40: ldr	w8, [x19, #7040]
0xfffffff0085dcf44: cbz	w8, #16 ; -> 0xfffffff0085dcf54 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x54
0xfffffff0085dcf48: ldr	w9, [x21, #64]
0xfffffff0085dcf4c: cmp	w8, w9
0xfffffff0085dcf50: b.ne	#232 ; -> 0xfffffff0085dd038 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x138
0xfffffff0085dcf54: ldr	w8, [x21, #1264]
0xfffffff0085dcf58: cmp	w8, #4                          ; =4
0xfffffff0085dcf5c: b.hs	#344 ; -> 0xfffffff0085dd0b4 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1b4
0xfffffff0085dcf60: ldr	w8, [x21, #1336]
0xfffffff0085dcf64: cmp	w8, #15                         ; =15
0xfffffff0085dcf68: b.ge	#536 ; -> 0xfffffff0085dd180 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x280
0xfffffff0085dcf6c: ldr	w8, [x21, #5660]
0xfffffff0085dcf70: cmp	w8, #1                          ; =1
0xfffffff0085dcf74: b.ne	#36 ; -> 0xfffffff0085dcf98 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x98
0xfffffff0085dcf78: mov	w9, #6032
0xfffffff0085dcf7c: add	x9, x21, x9
0xfffffff0085dcf80: ldrb	w9, [x9]
0xfffffff0085dcf84: tbz	w9, #0, #20 ; -> 0xfffffff0085dcf98 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x98
0xfffffff0085dcf88: ldr	w9, [x21, #6036]
0xfffffff0085dcf8c: sub	w9, w9, #2                      ; =2
0xfffffff0085dcf90: cmp	w9, #16                         ; =16
0xfffffff0085dcf94: b.hs	#1024 ; -> 0xfffffff0085dd394 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x494
0xfffffff0085dcf98: ldr	w9, [x21, #1040]
0xfffffff0085dcf9c: lsr	w9, w9, #5
0xfffffff0085dcfa0: cmp	w9, #3125                       ; =3125
0xfffffff0085dcfa4: b.hs	#676 ; -> 0xfffffff0085dd248 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x348
0xfffffff0085dcfa8: tbz	w20, #0, #864 ; -> 0xfffffff0085dd308 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x408
0xfffffff0085dcfac: ldr	x0, [x19, #56]
0xfffffff0085dcfb0: bl	#1321060 ; -> 0xfffffff00871f814 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
0xfffffff0085dcfb4: mov	w8, #5712
0xfffffff0085dcfb8: add	x1, x21, x8
0xfffffff0085dcfbc: bl	#1198936 ; -> 0xfffffff008701b14 __ZN9AVE_SVERC5PrintEjiPKci+0x588
0xfffffff0085dcfc0: cbz	w0, #1100 ; -> 0xfffffff0085dd40c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x50c
0xfffffff0085dcfc4: mov	x22, x0
0xfffffff0085dcfc8: mov	w0, #81
0xfffffff0085dcfcc: mov	w1, #4
0xfffffff0085dcfd0: bl	#759980 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dcfd4: cbz	w0, #1460 ; -> 0xfffffff0085dd588 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x688
0xfffffff0085dcfd8: mov	w0, #81
0xfffffff0085dcfdc: bl	#760040 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dcfe0: mov	x23, x0
0xfffffff0085dcfe4: bl	#1244264 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dcfe8: mov	x21, x0
0xfffffff0085dcfec: mov	w0, #4
0xfffffff0085dcff0: bl	#760076 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dcff4: ldr	x8, [x19, #96]
0xfffffff0085dcff8: cbz	w23, #1452 ; -> 0xfffffff0085dd5a4 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x6a4
0xfffffff0085dcffc: stp	x20, x22, [sp, #64]
0xfffffff0085dd000: stp	x19, x8, [sp, #48]
0xfffffff0085dd004: adrp	x8, #-19943424
0xfffffff0085dd008: add	x8, x8, #2322                   ; =2322
0xfffffff0085dd00c: mov	w9, #820
0xfffffff0085dd010: stp	x9, x8, [sp, #32]
0xfffffff0085dd014: adrp	x8, #-19853312
0xfffffff0085dd018: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd01c: stp	x0, x8, [sp, #16]
0xfffffff0085dd020: mov	w8, #81
0xfffffff0085dd024: adrp	x0, #-19853312
0xfffffff0085dd028: add	x0, x0, #3229                   ; =3229
0xfffffff0085dd02c: stp	x21, x8, [sp]
0xfffffff0085dd030: bl	#1437880 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dd034: b	#1364 ; -> 0xfffffff0085dd588 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x688
0xfffffff0085dd038: mov	w0, #116
0xfffffff0085dd03c: mov	w1, #4
0xfffffff0085dd040: bl	#759868 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd044: cbz	w0, #1344 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd048: mov	w0, #116
0xfffffff0085dd04c: bl	#759928 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd050: mov	x23, x0
0xfffffff0085dd054: bl	#1244152 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd058: mov	x22, x0
0xfffffff0085dd05c: mov	w0, #4
0xfffffff0085dd060: bl	#759964 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd064: ldr	w8, [x19, #7036]
0xfffffff0085dd068: ldr	w9, [x19, #7040]
0xfffffff0085dd06c: ldp	w10, w11, [x21, #60]
0xfffffff0085dd070: ldr	x12, [x19, #96]
0xfffffff0085dd074: cbz	w23, #180 ; -> 0xfffffff0085dd128 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x228
0xfffffff0085dd078: stp	x12, x20, [sp, #88]
0xfffffff0085dd07c: stp	x11, x19, [sp, #72]
0xfffffff0085dd080: stp	x9, x10, [sp, #56]
0xfffffff0085dd084: str	x8, [sp, #48]
0xfffffff0085dd088: adrp	x8, #-19853312
0xfffffff0085dd08c: add	x8, x8, #1724                   ; =1724
0xfffffff0085dd090: mov	w9, #745
0xfffffff0085dd094: stp	x9, x8, [sp, #32]
0xfffffff0085dd098: adrp	x8, #-19853312
0xfffffff0085dd09c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd0a0: stp	x0, x8, [sp, #16]
0xfffffff0085dd0a4: mov	w8, #116
0xfffffff0085dd0a8: adrp	x0, #-19853312
0xfffffff0085dd0ac: add	x0, x0, #1586                   ; =1586
0xfffffff0085dd0b0: b	#1228 ; -> 0xfffffff0085dd57c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x67c
0xfffffff0085dd0b4: mov	w0, #116
0xfffffff0085dd0b8: mov	w1, #4
0xfffffff0085dd0bc: bl	#759744 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd0c0: cbz	w0, #1220 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd0c4: mov	w0, #116
0xfffffff0085dd0c8: bl	#759804 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd0cc: mov	x23, x0
0xfffffff0085dd0d0: bl	#1244028 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd0d4: mov	x22, x0
0xfffffff0085dd0d8: mov	w0, #4
0xfffffff0085dd0dc: bl	#759840 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd0e0: ldr	x8, [x19, #96]
0xfffffff0085dd0e4: ldr	w9, [x21, #1264]
0xfffffff0085dd0e8: mov	w10, #3
0xfffffff0085dd0ec: cbz	w23, #264 ; -> 0xfffffff0085dd1f4 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2f4
0xfffffff0085dd0f0: stp	x9, x10, [sp, #72]
0xfffffff0085dd0f4: stp	x8, x20, [sp, #56]
0xfffffff0085dd0f8: adrp	x8, #-19853312
0xfffffff0085dd0fc: add	x8, x8, #2026                   ; =2026
0xfffffff0085dd100: mov	w9, #754
0xfffffff0085dd104: stp	x8, x19, [sp, #40]
0xfffffff0085dd108: adrp	x8, #-19853312
0xfffffff0085dd10c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd110: stp	x8, x9, [sp, #24]
0xfffffff0085dd114: str	x0, [sp, #16]
0xfffffff0085dd118: mov	w8, #116
0xfffffff0085dd11c: adrp	x0, #-19853312
0xfffffff0085dd120: add	x0, x0, #1950                   ; =1950
0xfffffff0085dd124: b	#1112 ; -> 0xfffffff0085dd57c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x67c
0xfffffff0085dd128: stp	x12, x20, [sp, #88]
0xfffffff0085dd12c: stp	x11, x19, [sp, #72]
0xfffffff0085dd130: stp	x9, x10, [sp, #56]
0xfffffff0085dd134: str	x8, [sp, #48]
0xfffffff0085dd138: adrp	x8, #-19853312
0xfffffff0085dd13c: add	x8, x8, #1724                   ; =1724
0xfffffff0085dd140: mov	w9, #745
0xfffffff0085dd144: stp	x9, x8, [sp, #32]
0xfffffff0085dd148: adrp	x8, #-19853312
0xfffffff0085dd14c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd150: stp	x0, x8, [sp, #16]
0xfffffff0085dd154: mov	w8, #116
0xfffffff0085dd158: adrp	x3, #-19554304
0xfffffff0085dd15c: add	x3, x3, #2293                   ; =2293
0xfffffff0085dd160: stp	x22, x8, [sp]
0xfffffff0085dd164: adrp	x0, #-20258816
0xfffffff0085dd168: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd16c: adrp	x1, #-8044544
0xfffffff0085dd170: ldr	x1, [x1, #1024]
0xfffffff0085dd174: mov	w2, #0
0xfffffff0085dd178: bl	#1437328 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd17c: b	#1032 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd180: mov	w0, #116
0xfffffff0085dd184: mov	w1, #4
0xfffffff0085dd188: bl	#759540 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd18c: cbz	w0, #1016 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd190: mov	w0, #116
0xfffffff0085dd194: bl	#759600 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd198: mov	x23, x0
0xfffffff0085dd19c: bl	#1243824 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd1a0: mov	x22, x0
0xfffffff0085dd1a4: mov	w0, #4
0xfffffff0085dd1a8: bl	#759636 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd1ac: ldr	x8, [x19, #96]
0xfffffff0085dd1b0: ldr	w9, [x21, #1336]
0xfffffff0085dd1b4: mov	w10, #15
0xfffffff0085dd1b8: cbz	w23, #252 ; -> 0xfffffff0085dd2b4 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x3b4
0xfffffff0085dd1bc: stp	x9, x10, [sp, #72]
0xfffffff0085dd1c0: stp	x8, x20, [sp, #56]
0xfffffff0085dd1c4: adrp	x8, #-19853312
0xfffffff0085dd1c8: add	x8, x8, #2254                   ; =2254
0xfffffff0085dd1cc: mov	w9, #762
0xfffffff0085dd1d0: stp	x8, x19, [sp, #40]
0xfffffff0085dd1d4: adrp	x8, #-19853312
0xfffffff0085dd1d8: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd1dc: stp	x8, x9, [sp, #24]
0xfffffff0085dd1e0: str	x0, [sp, #16]
0xfffffff0085dd1e4: mov	w8, #116
0xfffffff0085dd1e8: adrp	x0, #-19853312
0xfffffff0085dd1ec: add	x0, x0, #2175                   ; =2175
0xfffffff0085dd1f0: b	#908 ; -> 0xfffffff0085dd57c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x67c
0xfffffff0085dd1f4: stp	x9, x10, [sp, #72]
0xfffffff0085dd1f8: stp	x8, x20, [sp, #56]
0xfffffff0085dd1fc: adrp	x8, #-19853312
0xfffffff0085dd200: add	x8, x8, #2026                   ; =2026
0xfffffff0085dd204: mov	w9, #754
0xfffffff0085dd208: stp	x8, x19, [sp, #40]
0xfffffff0085dd20c: adrp	x8, #-19853312
0xfffffff0085dd210: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd214: stp	x8, x9, [sp, #24]
0xfffffff0085dd218: mov	w8, #116
0xfffffff0085dd21c: adrp	x3, #-19554304
0xfffffff0085dd220: add	x3, x3, #2403                   ; =2403
0xfffffff0085dd224: stp	x8, x0, [sp, #8]
0xfffffff0085dd228: str	x22, [sp]
0xfffffff0085dd22c: adrp	x0, #-20258816
0xfffffff0085dd230: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd234: adrp	x1, #-8044544
0xfffffff0085dd238: ldr	x1, [x1, #1024]
0xfffffff0085dd23c: mov	w2, #0
0xfffffff0085dd240: bl	#1437128 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd244: b	#832 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd248: mov	w0, #116
0xfffffff0085dd24c: mov	w1, #4
0xfffffff0085dd250: bl	#759340 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd254: cbz	w0, #816 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd258: mov	w0, #116
0xfffffff0085dd25c: bl	#759400 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd260: mov	x23, x0
0xfffffff0085dd264: bl	#1243624 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd268: mov	x22, x0
0xfffffff0085dd26c: mov	w0, #4
0xfffffff0085dd270: bl	#759436 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd274: ldr	x8, [x19, #96]
0xfffffff0085dd278: ldr	w9, [x21, #1040]
0xfffffff0085dd27c: cbz	w23, #420 ; -> 0xfffffff0085dd420 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x520
0xfffffff0085dd280: stp	x20, x9, [sp, #64]
0xfffffff0085dd284: stp	x19, x8, [sp, #48]
0xfffffff0085dd288: adrp	x8, #-19853312
0xfffffff0085dd28c: add	x8, x8, #2624                   ; =2624
0xfffffff0085dd290: mov	w9, #780
0xfffffff0085dd294: stp	x9, x8, [sp, #32]
0xfffffff0085dd298: adrp	x8, #-19853312
0xfffffff0085dd29c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd2a0: stp	x0, x8, [sp, #16]
0xfffffff0085dd2a4: mov	w8, #116
0xfffffff0085dd2a8: adrp	x0, #-19853312
0xfffffff0085dd2ac: add	x0, x0, #2555                   ; =2555
0xfffffff0085dd2b0: b	#716 ; -> 0xfffffff0085dd57c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x67c
0xfffffff0085dd2b4: stp	x9, x10, [sp, #72]
0xfffffff0085dd2b8: stp	x8, x20, [sp, #56]
0xfffffff0085dd2bc: adrp	x8, #-19853312
0xfffffff0085dd2c0: add	x8, x8, #2254                   ; =2254
0xfffffff0085dd2c4: mov	w9, #762
0xfffffff0085dd2c8: stp	x8, x19, [sp, #40]
0xfffffff0085dd2cc: adrp	x8, #-19853312
0xfffffff0085dd2d0: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd2d4: stp	x8, x9, [sp, #24]
0xfffffff0085dd2d8: mov	w8, #116
0xfffffff0085dd2dc: adrp	x3, #-19554304
0xfffffff0085dd2e0: add	x3, x3, #2478                   ; =2478
0xfffffff0085dd2e4: stp	x8, x0, [sp, #8]
0xfffffff0085dd2e8: str	x22, [sp]
0xfffffff0085dd2ec: adrp	x0, #-20258816
0xfffffff0085dd2f0: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd2f4: adrp	x1, #-8044544
0xfffffff0085dd2f8: ldr	x1, [x1, #1024]
0xfffffff0085dd2fc: mov	w2, #0
0xfffffff0085dd300: bl	#1436936 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd304: b	#640 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd308: ldr	w9, [x19, #8036]
0xfffffff0085dd30c: cmp	w9, #20                         ; =20
0xfffffff0085dd310: b.ne	#352 ; -> 0xfffffff0085dd470 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x570
0xfffffff0085dd314: cmp	w8, #1                          ; =1
0xfffffff0085dd318: b.eq	#-876 ; -> 0xfffffff0085dcfac __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xac
0xfffffff0085dd31c: mov	w0, #116
0xfffffff0085dd320: mov	w1, #4
0xfffffff0085dd324: bl	#759128 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd328: cbz	w0, #604 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd32c: mov	w0, #116
0xfffffff0085dd330: bl	#759188 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd334: mov	x22, x0
0xfffffff0085dd338: bl	#1243412 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd33c: mov	x20, x0
0xfffffff0085dd340: mov	w0, #4
0xfffffff0085dd344: bl	#759224 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd348: ldr	x8, [x19, #96]
0xfffffff0085dd34c: ldr	w9, [x19, #8036]
0xfffffff0085dd350: ldr	w10, [x21, #5660]
0xfffffff0085dd354: ldr	w11, [x21, #88]
0xfffffff0085dd358: cbz	w22, #948 ; -> 0xfffffff0085dd70c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x80c
0xfffffff0085dd35c: stp	x10, x11, [sp, #80]
0xfffffff0085dd360: stp	xzr, x9, [sp, #64]
0xfffffff0085dd364: stp	x19, x8, [sp, #48]
0xfffffff0085dd368: adrp	x8, #-19853312
0xfffffff0085dd36c: add	x8, x8, #2745                   ; =2745
0xfffffff0085dd370: mov	w9, #793
0xfffffff0085dd374: stp	x9, x8, [sp, #32]
0xfffffff0085dd378: adrp	x8, #-19853312
0xfffffff0085dd37c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd380: stp	x0, x8, [sp, #16]
0xfffffff0085dd384: mov	w8, #116
0xfffffff0085dd388: adrp	x0, #-19853312
0xfffffff0085dd38c: add	x0, x0, #2661                   ; =2661
0xfffffff0085dd390: b	#720 ; -> 0xfffffff0085dd660 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x760
0xfffffff0085dd394: mov	w0, #116
0xfffffff0085dd398: mov	w1, #4
0xfffffff0085dd39c: bl	#759008 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd3a0: cbz	w0, #484 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd3a4: mov	w0, #116
0xfffffff0085dd3a8: bl	#759068 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd3ac: mov	x23, x0
0xfffffff0085dd3b0: bl	#1243292 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd3b4: mov	x22, x0
0xfffffff0085dd3b8: mov	w0, #4
0xfffffff0085dd3bc: bl	#759104 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd3c0: ldr	x8, [x19, #96]
0xfffffff0085dd3c4: ldr	w9, [x21, #6036]
0xfffffff0085dd3c8: mov	w10, #17
0xfffffff0085dd3cc: mov	w11, #2
0xfffffff0085dd3d0: cbz	w23, #664 ; -> 0xfffffff0085dd668 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x768
0xfffffff0085dd3d4: stp	x11, x10, [sp, #80]
0xfffffff0085dd3d8: stp	x20, x9, [sp, #64]
0xfffffff0085dd3dc: stp	x19, x8, [sp, #48]
0xfffffff0085dd3e0: adrp	x8, #-19853312
0xfffffff0085dd3e4: add	x8, x8, #2426                   ; =2426
0xfffffff0085dd3e8: mov	w9, #772
0xfffffff0085dd3ec: stp	x9, x8, [sp, #32]
0xfffffff0085dd3f0: adrp	x8, #-19853312
0xfffffff0085dd3f4: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd3f8: stp	x0, x8, [sp, #16]
0xfffffff0085dd3fc: mov	w8, #116
0xfffffff0085dd400: adrp	x0, #-19853312
0xfffffff0085dd404: add	x0, x0, #2344                   ; =2344
0xfffffff0085dd408: b	#372 ; -> 0xfffffff0085dd57c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x67c
0xfffffff0085dd40c: ldr	w8, [x21, #1056]
0xfffffff0085dd410: cmp	w8, #21                         ; =21
0xfffffff0085dd414: b.hs	#256 ; -> 0xfffffff0085dd514 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x614
0xfffffff0085dd418: mov	w22, #0
0xfffffff0085dd41c: b	#364 ; -> 0xfffffff0085dd588 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x688
0xfffffff0085dd420: stp	x20, x9, [sp, #64]
0xfffffff0085dd424: stp	x19, x8, [sp, #48]
0xfffffff0085dd428: adrp	x8, #-19853312
0xfffffff0085dd42c: add	x8, x8, #2624                   ; =2624
0xfffffff0085dd430: mov	w9, #780
0xfffffff0085dd434: stp	x9, x8, [sp, #32]
0xfffffff0085dd438: adrp	x8, #-19853312
0xfffffff0085dd43c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd440: stp	x0, x8, [sp, #16]
0xfffffff0085dd444: mov	w8, #116
0xfffffff0085dd448: stp	x22, x8, [sp]
0xfffffff0085dd44c: adrp	x0, #-20258816
0xfffffff0085dd450: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd454: adrp	x1, #-8044544
0xfffffff0085dd458: ldr	x1, [x1, #1024]
0xfffffff0085dd45c: adrp	x3, #-19554304
0xfffffff0085dd460: add	x3, x3, #2637                   ; =2637
0xfffffff0085dd464: mov	w2, #0
0xfffffff0085dd468: bl	#1436576 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd46c: b	#280 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd470: ldr	w9, [x21, #1060]
0xfffffff0085dd474: cbz	w9, #388 ; -> 0xfffffff0085dd5f8 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x6f8
0xfffffff0085dd478: cmp	w8, #38                         ; =38
0xfffffff0085dd47c: b.hi	#32 ; -> 0xfffffff0085dd49c __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x59c
0xfffffff0085dd480: mov	w9, #1
0xfffffff0085dd484: lsl	x8, x9, x8
0xfffffff0085dd488: mov	x9, #1
0xfffffff0085dd48c: movk	x9, #16, lsl #16
0xfffffff0085dd490: movk	x9, #96, lsl #32
0xfffffff0085dd494: tst	x8, x9
0xfffffff0085dd498: b.ne	#-1260 ; -> 0xfffffff0085dcfac __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0xac
0xfffffff0085dd49c: mov	w0, #116
0xfffffff0085dd4a0: mov	w1, #4
0xfffffff0085dd4a4: bl	#758744 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd4a8: cbz	w0, #220 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd4ac: mov	w0, #116
0xfffffff0085dd4b0: bl	#758804 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd4b4: mov	x22, x0
0xfffffff0085dd4b8: bl	#1243028 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd4bc: mov	x20, x0
0xfffffff0085dd4c0: mov	w0, #4
0xfffffff0085dd4c4: bl	#758840 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd4c8: ldr	x8, [x19, #96]
0xfffffff0085dd4cc: ldr	w9, [x21, #1060]
0xfffffff0085dd4d0: ldr	w10, [x21, #5660]
0xfffffff0085dd4d4: ldr	w11, [x21, #88]
0xfffffff0085dd4d8: cbz	w22, #728 ; -> 0xfffffff0085dd7b0 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x8b0
0xfffffff0085dd4dc: stp	x10, x11, [sp, #80]
0xfffffff0085dd4e0: stp	xzr, x9, [sp, #64]
0xfffffff0085dd4e4: stp	x19, x8, [sp, #48]
0xfffffff0085dd4e8: adrp	x8, #-19853312
0xfffffff0085dd4ec: add	x8, x8, #2999                   ; =2999
0xfffffff0085dd4f0: mov	w9, #812
0xfffffff0085dd4f4: stp	x9, x8, [sp, #32]
0xfffffff0085dd4f8: adrp	x8, #-19853312
0xfffffff0085dd4fc: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd500: stp	x0, x8, [sp, #16]
0xfffffff0085dd504: mov	w8, #116
0xfffffff0085dd508: adrp	x0, #-19853312
0xfffffff0085dd50c: add	x0, x0, #2913                   ; =2913
0xfffffff0085dd510: b	#336 ; -> 0xfffffff0085dd660 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x760
0xfffffff0085dd514: mov	w0, #116
0xfffffff0085dd518: mov	w1, #4
0xfffffff0085dd51c: bl	#758624 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd520: cbz	w0, #100 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd524: mov	w0, #116
0xfffffff0085dd528: bl	#758684 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd52c: mov	x23, x0
0xfffffff0085dd530: bl	#1242908 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd534: mov	x22, x0
0xfffffff0085dd538: mov	w0, #4
0xfffffff0085dd53c: bl	#758720 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd540: ldr	x8, [x19, #96]
0xfffffff0085dd544: ldr	w9, [x21, #1056]
0xfffffff0085dd548: cbz	w23, #372 ; -> 0xfffffff0085dd6bc __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x7bc
0xfffffff0085dd54c: stp	x20, x9, [sp, #64]
0xfffffff0085dd550: stp	x19, x8, [sp, #48]
0xfffffff0085dd554: adrp	x8, #-19853312
0xfffffff0085dd558: add	x8, x8, #3375                   ; =3375
0xfffffff0085dd55c: mov	w9, #827
0xfffffff0085dd560: stp	x9, x8, [sp, #32]
0xfffffff0085dd564: adrp	x8, #-19853312
0xfffffff0085dd568: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd56c: stp	x0, x8, [sp, #16]
0xfffffff0085dd570: mov	w8, #116
0xfffffff0085dd574: adrp	x0, #-19853312
0xfffffff0085dd578: add	x0, x0, #3295                   ; =3295
0xfffffff0085dd57c: stp	x22, x8, [sp]
0xfffffff0085dd580: bl	#1436520 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dd584: mov	w22, #-1001
0xfffffff0085dd588: mov	x0, x22
0xfffffff0085dd58c: ldp	x29, x30, [sp, #160]
0xfffffff0085dd590: ldp	x20, x19, [sp, #144]
0xfffffff0085dd594: ldp	x22, x21, [sp, #128]
0xfffffff0085dd598: ldp	x24, x23, [sp, #112]
0xfffffff0085dd59c: add	sp, sp, #176                    ; =176
0xfffffff0085dd5a0: retab
0xfffffff0085dd5a4: mov	x9, x22
0xfffffff0085dd5a8: stp	x20, x9, [sp, #64]
0xfffffff0085dd5ac: stp	x19, x8, [sp, #48]
0xfffffff0085dd5b0: adrp	x8, #-19943424
0xfffffff0085dd5b4: add	x8, x8, #2322                   ; =2322
0xfffffff0085dd5b8: mov	w9, #820
0xfffffff0085dd5bc: stp	x9, x8, [sp, #32]
0xfffffff0085dd5c0: adrp	x8, #-19853312
0xfffffff0085dd5c4: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd5c8: stp	x0, x8, [sp, #16]
0xfffffff0085dd5cc: mov	w8, #81
0xfffffff0085dd5d0: stp	x21, x8, [sp]
0xfffffff0085dd5d4: adrp	x0, #-20258816
0xfffffff0085dd5d8: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd5dc: adrp	x1, #-8044544
0xfffffff0085dd5e0: ldr	x1, [x1, #1024]
0xfffffff0085dd5e4: adrp	x3, #-19554304
0xfffffff0085dd5e8: add	x3, x3, #2923                   ; =2923
0xfffffff0085dd5ec: mov	w2, #0
0xfffffff0085dd5f0: bl	#1436184 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd5f4: b	#-108 ; -> 0xfffffff0085dd588 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x688
0xfffffff0085dd5f8: mov	w0, #116
0xfffffff0085dd5fc: mov	w1, #4
0xfffffff0085dd600: bl	#758396 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dd604: cbz	w0, #-128 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd608: mov	w0, #116
0xfffffff0085dd60c: bl	#758456 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dd610: mov	x21, x0
0xfffffff0085dd614: bl	#1242680 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dd618: mov	x20, x0
0xfffffff0085dd61c: mov	w0, #4
0xfffffff0085dd620: bl	#758492 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dd624: ldr	x8, [x19, #96]
0xfffffff0085dd628: ldr	w9, [x19, #8036]
0xfffffff0085dd62c: cbz	w21, #308 ; -> 0xfffffff0085dd760 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x860
0xfffffff0085dd630: stp	xzr, x9, [sp, #64]
0xfffffff0085dd634: stp	x19, x8, [sp, #48]
0xfffffff0085dd638: adrp	x8, #-19853312
0xfffffff0085dd63c: add	x8, x8, #2850                   ; =2850
0xfffffff0085dd640: mov	w9, #801
0xfffffff0085dd644: stp	x9, x8, [sp, #32]
0xfffffff0085dd648: adrp	x8, #-19853312
0xfffffff0085dd64c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd650: stp	x0, x8, [sp, #16]
0xfffffff0085dd654: mov	w8, #116
0xfffffff0085dd658: adrp	x0, #-19853312
0xfffffff0085dd65c: add	x0, x0, #2799                   ; =2799
0xfffffff0085dd660: stp	x20, x8, [sp]
0xfffffff0085dd664: b	#-228 ; -> 0xfffffff0085dd580 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x680
0xfffffff0085dd668: stp	x11, x10, [sp, #80]
0xfffffff0085dd66c: stp	x20, x9, [sp, #64]
0xfffffff0085dd670: stp	x19, x8, [sp, #48]
0xfffffff0085dd674: adrp	x8, #-19853312
0xfffffff0085dd678: add	x8, x8, #2426                   ; =2426
0xfffffff0085dd67c: mov	w9, #772
0xfffffff0085dd680: stp	x9, x8, [sp, #32]
0xfffffff0085dd684: adrp	x8, #-19853312
0xfffffff0085dd688: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd68c: stp	x0, x8, [sp, #16]
0xfffffff0085dd690: mov	w8, #116
0xfffffff0085dd694: adrp	x3, #-19554304
0xfffffff0085dd698: add	x3, x3, #2556                   ; =2556
0xfffffff0085dd69c: stp	x22, x8, [sp]
0xfffffff0085dd6a0: adrp	x0, #-20258816
0xfffffff0085dd6a4: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd6a8: adrp	x1, #-8044544
0xfffffff0085dd6ac: ldr	x1, [x1, #1024]
0xfffffff0085dd6b0: mov	w2, #0
0xfffffff0085dd6b4: bl	#1435988 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd6b8: b	#-308 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd6bc: stp	x20, x9, [sp, #64]
0xfffffff0085dd6c0: stp	x19, x8, [sp, #48]
0xfffffff0085dd6c4: adrp	x8, #-19853312
0xfffffff0085dd6c8: add	x8, x8, #3375                   ; =3375
0xfffffff0085dd6cc: mov	w9, #827
0xfffffff0085dd6d0: stp	x9, x8, [sp, #32]
0xfffffff0085dd6d4: adrp	x8, #-19853312
0xfffffff0085dd6d8: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd6dc: stp	x0, x8, [sp, #16]
0xfffffff0085dd6e0: mov	w8, #116
0xfffffff0085dd6e4: stp	x22, x8, [sp]
0xfffffff0085dd6e8: adrp	x0, #-20258816
0xfffffff0085dd6ec: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd6f0: adrp	x1, #-8044544
0xfffffff0085dd6f4: ldr	x1, [x1, #1024]
0xfffffff0085dd6f8: adrp	x3, #-19554304
0xfffffff0085dd6fc: add	x3, x3, #2988                   ; =2988
0xfffffff0085dd700: mov	w2, #0
0xfffffff0085dd704: bl	#1435908 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd708: b	#-388 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd70c: stp	x10, x11, [sp, #80]
0xfffffff0085dd710: stp	xzr, x9, [sp, #64]
0xfffffff0085dd714: stp	x19, x8, [sp, #48]
0xfffffff0085dd718: adrp	x8, #-19853312
0xfffffff0085dd71c: add	x8, x8, #2745                   ; =2745
0xfffffff0085dd720: mov	w9, #793
0xfffffff0085dd724: stp	x9, x8, [sp, #32]
0xfffffff0085dd728: adrp	x8, #-19853312
0xfffffff0085dd72c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd730: stp	x0, x8, [sp, #16]
0xfffffff0085dd734: mov	w8, #116
0xfffffff0085dd738: adrp	x3, #-19554304
0xfffffff0085dd73c: add	x3, x3, #2705                   ; =2705
0xfffffff0085dd740: stp	x20, x8, [sp]
0xfffffff0085dd744: adrp	x0, #-20258816
0xfffffff0085dd748: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd74c: adrp	x1, #-8044544
0xfffffff0085dd750: ldr	x1, [x1, #1024]
0xfffffff0085dd754: mov	w2, #0
0xfffffff0085dd758: bl	#1435824 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd75c: b	#-472 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd760: stp	xzr, x9, [sp, #64]
0xfffffff0085dd764: stp	x19, x8, [sp, #48]
0xfffffff0085dd768: adrp	x8, #-19853312
0xfffffff0085dd76c: add	x8, x8, #2850                   ; =2850
0xfffffff0085dd770: mov	w9, #801
0xfffffff0085dd774: stp	x9, x8, [sp, #32]
0xfffffff0085dd778: adrp	x8, #-19853312
0xfffffff0085dd77c: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd780: stp	x0, x8, [sp, #16]
0xfffffff0085dd784: mov	w8, #116
0xfffffff0085dd788: stp	x20, x8, [sp]
0xfffffff0085dd78c: adrp	x0, #-20258816
0xfffffff0085dd790: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd794: adrp	x1, #-8044544
0xfffffff0085dd798: ldr	x1, [x1, #1024]
0xfffffff0085dd79c: adrp	x3, #-19554304
0xfffffff0085dd7a0: add	x3, x3, #2788                   ; =2788
0xfffffff0085dd7a4: mov	w2, #0
0xfffffff0085dd7a8: bl	#1435744 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd7ac: b	#-552 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
0xfffffff0085dd7b0: stp	x10, x11, [sp, #80]
0xfffffff0085dd7b4: stp	xzr, x9, [sp, #64]
0xfffffff0085dd7b8: stp	x19, x8, [sp, #48]
0xfffffff0085dd7bc: adrp	x8, #-19853312
0xfffffff0085dd7c0: add	x8, x8, #2999                   ; =2999
0xfffffff0085dd7c4: mov	w9, #812
0xfffffff0085dd7c8: stp	x9, x8, [sp, #32]
0xfffffff0085dd7cc: adrp	x8, #-19853312
0xfffffff0085dd7d0: add	x8, x8, #1697                   ; =1697
0xfffffff0085dd7d4: stp	x0, x8, [sp, #16]
0xfffffff0085dd7d8: mov	w8, #116
0xfffffff0085dd7dc: adrp	x3, #-19554304
0xfffffff0085dd7e0: add	x3, x3, #2838                   ; =2838
0xfffffff0085dd7e4: stp	x20, x8, [sp]
0xfffffff0085dd7e8: adrp	x0, #-20258816
0xfffffff0085dd7ec: add	x0, x0, #2064                   ; =2064
0xfffffff0085dd7f0: adrp	x1, #-8044544
0xfffffff0085dd7f4: ldr	x1, [x1, #1024]
0xfffffff0085dd7f8: mov	w2, #0
0xfffffff0085dd7fc: bl	#1435660 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dd800: b	#-636 ; -> 0xfffffff0085dd584 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x684
