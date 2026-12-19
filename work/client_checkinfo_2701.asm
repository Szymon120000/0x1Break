00000000fffffff0085ddfe8 <__Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data>:
fffffff0085ddfe8: hint	#34
fffffff0085ddfec: pacibsp
fffffff0085ddff0: sub	sp, sp, #176                    ; =176
fffffff0085ddff4: stp	x26, x25, [sp, #96]
fffffff0085ddff8: stp	x24, x23, [sp, #112]
fffffff0085ddffc: stp	x22, x21, [sp, #128]
fffffff0085de000: stp	x20, x19, [sp, #144]
fffffff0085de004: stp	x29, x30, [sp, #160]
fffffff0085de008: add	x29, sp, #160                   ; =160
fffffff0085de00c: mov	x22, x2
fffffff0085de010: mov	x21, x1
fffffff0085de014: mov	x19, x0
fffffff0085de018: ldr	x0, [x0, #56]
fffffff0085de01c: bl	#1316856	 ; -> 0xfffffff00871f814 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
fffffff0085de020: ldr	w8, [x19, #616]
fffffff0085de024: sub	w9, w8, #1                      ; =1
fffffff0085de028: cmp	w9, #5                          ; =5
fffffff0085de02c: b.hs	#216	 ; -> 0xfffffff0085de104 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x11c
fffffff0085de030: ldr	w9, [x22, #24]
fffffff0085de034: add	w9, w9, #100                    ; =100
fffffff0085de038: cmp	w9, #301                        ; =301
fffffff0085de03c: b.hs	#304	 ; -> 0xfffffff0085de16c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x184
fffffff0085de040: ldpsw	x23, x24, [x22, #60]
fffffff0085de044: smull	x25, w24, w23
fffffff0085de048: tbnz	w23, #31, #396	 ; -> 0xfffffff0085de1d4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1ec
fffffff0085de04c: tbnz	w24, #31, #392	 ; -> 0xfffffff0085de1d4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1ec
fffffff0085de050: mov	w9, #-2147483648
fffffff0085de054: cmp	x25, x9
fffffff0085de058: b.ge	#380	 ; -> 0xfffffff0085de1d4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x1ec
fffffff0085de05c: ldr	w9, [x22, #168]
fffffff0085de060: cmp	w9, #33                         ; =33
fffffff0085de064: b.hs	#640	 ; -> 0xfffffff0085de2e4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2fc
fffffff0085de068: mov	x1, x0
fffffff0085de06c: cmp	w8, #1                          ; =1
fffffff0085de070: b.eq	#996	 ; -> 0xfffffff0085de454 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x46c
fffffff0085de074: cmp	w8, #4                          ; =4
fffffff0085de078: b.eq	#860	 ; -> 0xfffffff0085de3d4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x3ec
fffffff0085de07c: cmp	w8, #5                          ; =5
fffffff0085de080: b.ne	#1204	 ; -> 0xfffffff0085de534 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x54c
fffffff0085de084: mov	x0, x19
fffffff0085de088: mov	x2, x21
fffffff0085de08c: mov	x3, x22
fffffff0085de090: bl	#-2188	 ; -> 0xfffffff0085dd804 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data
fffffff0085de094: mov	x20, x0
fffffff0085de098: cbz	w0, #712	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de09c: mov	w0, #116
fffffff0085de0a0: mov	w1, #4
fffffff0085de0a4: bl	#755672	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de0a8: cbz	w0, #696	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de0ac: mov	w0, #116
fffffff0085de0b0: bl	#755732	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de0b4: mov	x23, x0
fffffff0085de0b8: bl	#1239956	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de0bc: mov	x22, x0
fffffff0085de0c0: mov	w0, #4
fffffff0085de0c4: bl	#755768	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de0c8: ldr	x8, [x19, #96]
fffffff0085de0cc: cbz	w23, #1472	 ; -> 0xfffffff0085de68c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x6a4
fffffff0085de0d0: stp	x8, x21, [sp, #56]
fffffff0085de0d4: adrp	x8, #-19947520
fffffff0085de0d8: add	x8, x8, #2322                   ; =2322
fffffff0085de0dc: mov	w9, #980
fffffff0085de0e0: stp	x8, x19, [sp, #40]
fffffff0085de0e4: adrp	x8, #-19857408
fffffff0085de0e8: add	x8, x8, #3781                   ; =3781
fffffff0085de0ec: stp	x8, x9, [sp, #24]
fffffff0085de0f0: str	x0, [sp, #16]
fffffff0085de0f4: mov	w8, #116
fffffff0085de0f8: adrp	x0, #-19853312
fffffff0085de0fc: add	x0, x0, #177                    ; =177
fffffff0085de100: b	#1328	 ; -> 0xfffffff0085de630 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x648
fffffff0085de104: mov	w0, #116
fffffff0085de108: mov	w1, #4
fffffff0085de10c: bl	#755568	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de110: cbz	w0, #588	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de114: mov	w0, #116
fffffff0085de118: bl	#755628	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de11c: mov	x22, x0
fffffff0085de120: bl	#1239852	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de124: mov	x20, x0
fffffff0085de128: mov	w0, #4
fffffff0085de12c: bl	#755664	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de130: ldr	x8, [x19, #96]
fffffff0085de134: cbz	w22, #272	 ; -> 0xfffffff0085de244 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x25c
fffffff0085de138: stp	x8, x21, [sp, #56]
fffffff0085de13c: adrp	x8, #-19857408
fffffff0085de140: add	x8, x8, #3802                   ; =3802
fffffff0085de144: mov	w9, #950
fffffff0085de148: stp	x8, x19, [sp, #40]
fffffff0085de14c: adrp	x8, #-19857408
fffffff0085de150: add	x8, x8, #3781                   ; =3781
fffffff0085de154: stp	x8, x9, [sp, #24]
fffffff0085de158: str	x0, [sp, #16]
fffffff0085de15c: mov	w8, #116
fffffff0085de160: adrp	x0, #-19857408
fffffff0085de164: add	x0, x0, #3719                   ; =3719
fffffff0085de168: b	#492	 ; -> 0xfffffff0085de354 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x36c
fffffff0085de16c: mov	w0, #116
fffffff0085de170: mov	w1, #4
fffffff0085de174: bl	#755464	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de178: cbz	w0, #484	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de17c: mov	w0, #116
fffffff0085de180: bl	#755524	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de184: mov	x22, x0
fffffff0085de188: bl	#1239748	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de18c: mov	x20, x0
fffffff0085de190: mov	w0, #4
fffffff0085de194: bl	#755560	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de198: ldr	x8, [x19, #96]
fffffff0085de19c: cbz	w22, #248	 ; -> 0xfffffff0085de294 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x2ac
fffffff0085de1a0: stp	x8, x21, [sp, #56]
fffffff0085de1a4: adrp	x8, #-19947520
fffffff0085de1a8: add	x8, x8, #2322                   ; =2322
fffffff0085de1ac: mov	w9, #954
fffffff0085de1b0: stp	x8, x19, [sp, #40]
fffffff0085de1b4: adrp	x8, #-19857408
fffffff0085de1b8: add	x8, x8, #3781                   ; =3781
fffffff0085de1bc: stp	x8, x9, [sp, #24]
fffffff0085de1c0: str	x0, [sp, #16]
fffffff0085de1c4: mov	w8, #116
fffffff0085de1c8: adrp	x0, #-19857408
fffffff0085de1cc: add	x0, x0, #3878                   ; =3878
fffffff0085de1d0: b	#388	 ; -> 0xfffffff0085de354 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x36c
fffffff0085de1d4: mov	w0, #116
fffffff0085de1d8: mov	w1, #4
fffffff0085de1dc: bl	#755360	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de1e0: cbz	w0, #380	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de1e4: mov	w0, #116
fffffff0085de1e8: bl	#755420	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de1ec: mov	x21, x0
fffffff0085de1f0: bl	#1239644	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de1f4: mov	x20, x0
fffffff0085de1f8: mov	w0, #4
fffffff0085de1fc: bl	#755456	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de200: ldr	x8, [x19, #96]
fffffff0085de204: ldr	w9, [x19, #616]
fffffff0085de208: cbz	w21, #376	 ; -> 0xfffffff0085de380 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x398
fffffff0085de20c: stp	x24, x25, [sp, #80]
fffffff0085de210: stp	x9, x23, [sp, #64]
fffffff0085de214: stp	x19, x8, [sp, #48]
fffffff0085de218: adrp	x8, #-19857408
fffffff0085de21c: add	x8, x8, #4018                   ; =4018
fffffff0085de220: mov	w9, #966
fffffff0085de224: stp	x9, x8, [sp, #32]
fffffff0085de228: adrp	x8, #-19857408
fffffff0085de22c: add	x8, x8, #3781                   ; =3781
fffffff0085de230: stp	x0, x8, [sp, #16]
fffffff0085de234: mov	w8, #116
fffffff0085de238: adrp	x0, #-19857408
fffffff0085de23c: add	x0, x0, #3939                   ; =3939
fffffff0085de240: b	#276	 ; -> 0xfffffff0085de354 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x36c
fffffff0085de244: stp	x8, x21, [sp, #56]
fffffff0085de248: adrp	x8, #-19857408
fffffff0085de24c: add	x8, x8, #3802                   ; =3802
fffffff0085de250: mov	w9, #950
fffffff0085de254: stp	x8, x19, [sp, #40]
fffffff0085de258: adrp	x8, #-19857408
fffffff0085de25c: add	x8, x8, #3781                   ; =3781
fffffff0085de260: stp	x8, x9, [sp, #24]
fffffff0085de264: mov	w8, #116
fffffff0085de268: stp	x8, x0, [sp, #8]
fffffff0085de26c: str	x20, [sp]
fffffff0085de270: adrp	x0, #-20262912
fffffff0085de274: add	x0, x0, #2064                   ; =2064
fffffff0085de278: adrp	x1, #-8048640
fffffff0085de27c: ldr	x1, [x1, #1024]
fffffff0085de280: adrp	x3, #-19558400
fffffff0085de284: add	x3, x3, #3689                   ; =3689
fffffff0085de288: mov	w2, #0
fffffff0085de28c: bl	#1432956	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de290: b	#204	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de294: stp	x8, x21, [sp, #56]
fffffff0085de298: adrp	x8, #-19947520
fffffff0085de29c: add	x8, x8, #2322                   ; =2322
fffffff0085de2a0: mov	w9, #954
fffffff0085de2a4: stp	x8, x19, [sp, #40]
fffffff0085de2a8: adrp	x8, #-19857408
fffffff0085de2ac: add	x8, x8, #3781                   ; =3781
fffffff0085de2b0: stp	x8, x9, [sp, #24]
fffffff0085de2b4: mov	w8, #116
fffffff0085de2b8: stp	x8, x0, [sp, #8]
fffffff0085de2bc: str	x20, [sp]
fffffff0085de2c0: adrp	x0, #-20262912
fffffff0085de2c4: add	x0, x0, #2064                   ; =2064
fffffff0085de2c8: adrp	x1, #-8048640
fffffff0085de2cc: ldr	x1, [x1, #1024]
fffffff0085de2d0: adrp	x3, #-19558400
fffffff0085de2d4: add	x3, x3, #3750                   ; =3750
fffffff0085de2d8: mov	w2, #0
fffffff0085de2dc: bl	#1432876	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de2e0: b	#124	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de2e4: mov	w0, #116
fffffff0085de2e8: mov	w1, #4
fffffff0085de2ec: bl	#755088	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de2f0: cbz	w0, #108	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de2f4: mov	w0, #116
fffffff0085de2f8: bl	#755148	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de2fc: mov	x23, x0
fffffff0085de300: bl	#1239372	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de304: mov	x20, x0
fffffff0085de308: mov	w0, #4
fffffff0085de30c: bl	#755184	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de310: ldr	x8, [x19, #96]
fffffff0085de314: ldr	w9, [x22, #168]
fffffff0085de318: mov	w10, #32
fffffff0085de31c: cbz	w23, #452	 ; -> 0xfffffff0085de4e0 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x4f8
fffffff0085de320: stp	xzr, x10, [sp, #80]
fffffff0085de324: stp	x21, x9, [sp, #64]
fffffff0085de328: stp	x19, x8, [sp, #48]
fffffff0085de32c: adrp	x8, #-19853312
fffffff0085de330: add	x8, x8, #58                     ; =58
fffffff0085de334: mov	w9, #974
fffffff0085de338: stp	x9, x8, [sp, #32]
fffffff0085de33c: adrp	x8, #-19857408
fffffff0085de340: add	x8, x8, #3781                   ; =3781
fffffff0085de344: stp	x0, x8, [sp, #16]
fffffff0085de348: mov	w8, #116
fffffff0085de34c: adrp	x0, #-19857408
fffffff0085de350: add	x0, x0, #4075                   ; =4075
fffffff0085de354: stp	x20, x8, [sp]
fffffff0085de358: bl	#1432976	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085de35c: mov	w20, #-1001
fffffff0085de360: mov	x0, x20
fffffff0085de364: ldp	x29, x30, [sp, #160]
fffffff0085de368: ldp	x20, x19, [sp, #144]
fffffff0085de36c: ldp	x22, x21, [sp, #128]
fffffff0085de370: ldp	x24, x23, [sp, #112]
fffffff0085de374: ldp	x26, x25, [sp, #96]
fffffff0085de378: add	sp, sp, #176                    ; =176
fffffff0085de37c: retab
fffffff0085de380: stp	x24, x25, [sp, #80]
fffffff0085de384: stp	x9, x23, [sp, #64]
fffffff0085de388: stp	x19, x8, [sp, #48]
fffffff0085de38c: adrp	x8, #-19857408
fffffff0085de390: add	x8, x8, #4018                   ; =4018
fffffff0085de394: mov	w9, #966
fffffff0085de398: stp	x9, x8, [sp, #32]
fffffff0085de39c: adrp	x8, #-19857408
fffffff0085de3a0: add	x8, x8, #3781                   ; =3781
fffffff0085de3a4: stp	x0, x8, [sp, #16]
fffffff0085de3a8: mov	w8, #116
fffffff0085de3ac: adrp	x3, #-19558400
fffffff0085de3b0: add	x3, x3, #3810                   ; =3810
fffffff0085de3b4: stp	x20, x8, [sp]
fffffff0085de3b8: adrp	x0, #-20262912
fffffff0085de3bc: add	x0, x0, #2064                   ; =2064
fffffff0085de3c0: adrp	x1, #-8048640
fffffff0085de3c4: ldr	x1, [x1, #1024]
fffffff0085de3c8: mov	w2, #0
fffffff0085de3cc: bl	#1432636	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de3d0: b	#-116	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de3d4: mov	x0, x19
fffffff0085de3d8: mov	x2, x21
fffffff0085de3dc: mov	x3, x22
fffffff0085de3e0: bl	#-2252	 ; -> 0xfffffff0085ddb14 __Z23AVE_Client_CheckDMVInfoP13_S_AVE_Client12_E_AVE_DevIDbP35AVE_SessionSettings_UserKernel_Data+0x310
fffffff0085de3e4: mov	x20, x0
fffffff0085de3e8: cbz	w0, #-136	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de3ec: mov	w0, #116
fffffff0085de3f0: mov	w1, #4
fffffff0085de3f4: bl	#754824	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de3f8: cbz	w0, #-152	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de3fc: mov	w0, #116
fffffff0085de400: bl	#754884	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de404: mov	x23, x0
fffffff0085de408: bl	#1239108	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de40c: mov	x22, x0
fffffff0085de410: mov	w0, #4
fffffff0085de414: bl	#754920	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de418: ldr	x8, [x19, #96]
fffffff0085de41c: cbz	w23, #544	 ; -> 0xfffffff0085de63c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x654
fffffff0085de420: stp	x8, x21, [sp, #56]
fffffff0085de424: adrp	x8, #-19947520
fffffff0085de428: add	x8, x8, #2322                   ; =2322
fffffff0085de42c: mov	w9, #1001
fffffff0085de430: stp	x8, x19, [sp, #40]
fffffff0085de434: adrp	x8, #-19857408
fffffff0085de438: add	x8, x8, #3781                   ; =3781
fffffff0085de43c: stp	x8, x9, [sp, #24]
fffffff0085de440: str	x0, [sp, #16]
fffffff0085de444: mov	w8, #116
fffffff0085de448: adrp	x0, #-19853312
fffffff0085de44c: add	x0, x0, #503                    ; =503
fffffff0085de450: b	#480	 ; -> 0xfffffff0085de630 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x648
fffffff0085de454: ldr	w8, [x22, #88]
fffffff0085de458: ldr	w9, [x19, #624]
fffffff0085de45c: cmp	w8, w9
fffffff0085de460: b.ne	#220	 ; -> 0xfffffff0085de53c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x554
fffffff0085de464: mov	x0, x1
fffffff0085de468: mov	x1, x22
fffffff0085de46c: bl	#-5848	 ; -> 0xfffffff0085dcd94 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data
fffffff0085de470: cbz	w0, #324	 ; -> 0xfffffff0085de5b4 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x5cc
fffffff0085de474: mov	x20, x0
fffffff0085de478: mov	w0, #116
fffffff0085de47c: mov	w1, #4
fffffff0085de480: bl	#754684	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de484: cbz	w0, #-292	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de488: mov	w0, #116
fffffff0085de48c: bl	#754744	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de490: mov	x23, x0
fffffff0085de494: bl	#1238968	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de498: mov	x22, x0
fffffff0085de49c: mov	w0, #4
fffffff0085de4a0: bl	#754780	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de4a4: ldr	x8, [x19, #96]
fffffff0085de4a8: cbz	w23, #648	 ; -> 0xfffffff0085de730 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x748
fffffff0085de4ac: stp	x8, x21, [sp, #56]
fffffff0085de4b0: adrp	x8, #-19947520
fffffff0085de4b4: add	x8, x8, #2322                   ; =2322
fffffff0085de4b8: mov	w9, #992
fffffff0085de4bc: stp	x8, x19, [sp, #40]
fffffff0085de4c0: adrp	x8, #-19857408
fffffff0085de4c4: add	x8, x8, #3781                   ; =3781
fffffff0085de4c8: stp	x8, x9, [sp, #24]
fffffff0085de4cc: str	x0, [sp, #16]
fffffff0085de4d0: mov	w8, #116
fffffff0085de4d4: adrp	x0, #-19853312
fffffff0085de4d8: add	x0, x0, #366                    ; =366
fffffff0085de4dc: b	#340	 ; -> 0xfffffff0085de630 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x648
fffffff0085de4e0: stp	xzr, x10, [sp, #80]
fffffff0085de4e4: stp	x21, x9, [sp, #64]
fffffff0085de4e8: stp	x19, x8, [sp, #48]
fffffff0085de4ec: adrp	x8, #-19853312
fffffff0085de4f0: add	x8, x8, #58                     ; =58
fffffff0085de4f4: mov	w9, #974
fffffff0085de4f8: stp	x9, x8, [sp, #32]
fffffff0085de4fc: adrp	x8, #-19857408
fffffff0085de500: add	x8, x8, #3781                   ; =3781
fffffff0085de504: stp	x0, x8, [sp, #16]
fffffff0085de508: mov	w8, #116
fffffff0085de50c: adrp	x3, #-19558400
fffffff0085de510: add	x3, x3, #3888                   ; =3888
fffffff0085de514: stp	x20, x8, [sp]
fffffff0085de518: adrp	x0, #-20262912
fffffff0085de51c: add	x0, x0, #2064                   ; =2064
fffffff0085de520: adrp	x1, #-8048640
fffffff0085de524: ldr	x1, [x1, #1024]
fffffff0085de528: mov	w2, #0
fffffff0085de52c: bl	#1432284	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de530: b	#-468	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de534: mov	w20, #0
fffffff0085de538: b	#-472	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de53c: mov	w0, #116
fffffff0085de540: mov	w1, #4
fffffff0085de544: bl	#754488	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de548: cbz	w0, #-492	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de54c: mov	w0, #116
fffffff0085de550: bl	#754548	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de554: mov	x21, x0
fffffff0085de558: bl	#1238772	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de55c: mov	x20, x0
fffffff0085de560: mov	w0, #4
fffffff0085de564: bl	#754584	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de568: ldr	x8, [x19, #96]
fffffff0085de56c: ldr	w9, [x19, #616]
fffffff0085de570: ldr	w10, [x22, #88]
fffffff0085de574: ldr	w11, [x19, #624]
fffffff0085de578: cbz	w21, #356	 ; -> 0xfffffff0085de6dc __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x6f4
fffffff0085de57c: stp	x10, x11, [sp, #72]
fffffff0085de580: stp	x8, x9, [sp, #56]
fffffff0085de584: adrp	x8, #-19853312
fffffff0085de588: add	x8, x8, #315                    ; =315
fffffff0085de58c: mov	w9, #989
fffffff0085de590: stp	x8, x19, [sp, #40]
fffffff0085de594: adrp	x8, #-19857408
fffffff0085de598: add	x8, x8, #3781                   ; =3781
fffffff0085de59c: stp	x8, x9, [sp, #24]
fffffff0085de5a0: str	x0, [sp, #16]
fffffff0085de5a4: mov	w8, #116
fffffff0085de5a8: adrp	x0, #-19853312
fffffff0085de5ac: add	x0, x0, #240                    ; =240
fffffff0085de5b0: b	#-604	 ; -> 0xfffffff0085de354 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x36c
fffffff0085de5b4: mov	x0, x19
fffffff0085de5b8: mov	x1, x21
fffffff0085de5bc: mov	x2, x22
fffffff0085de5c0: bl	#-5824	 ; -> 0xfffffff0085dcf00 __Z26AVE_Client_CheckCommonInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data
fffffff0085de5c4: mov	x20, x0
fffffff0085de5c8: cbz	w0, #-616	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de5cc: mov	w0, #116
fffffff0085de5d0: mov	w1, #4
fffffff0085de5d4: bl	#754344	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085de5d8: cbz	w0, #-632	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de5dc: mov	w0, #116
fffffff0085de5e0: bl	#754404	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085de5e4: mov	x23, x0
fffffff0085de5e8: bl	#1238628	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085de5ec: mov	x22, x0
fffffff0085de5f0: mov	w0, #4
fffffff0085de5f4: bl	#754440	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085de5f8: ldr	x8, [x19, #96]
fffffff0085de5fc: cbz	w23, #388	 ; -> 0xfffffff0085de780 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x798
fffffff0085de600: stp	x8, x21, [sp, #56]
fffffff0085de604: adrp	x8, #-19947520
fffffff0085de608: add	x8, x8, #2322                   ; =2322
fffffff0085de60c: mov	w9, #995
fffffff0085de610: stp	x8, x19, [sp, #40]
fffffff0085de614: adrp	x8, #-19857408
fffffff0085de618: add	x8, x8, #3781                   ; =3781
fffffff0085de61c: stp	x8, x9, [sp, #24]
fffffff0085de620: str	x0, [sp, #16]
fffffff0085de624: mov	w8, #116
fffffff0085de628: adrp	x0, #-19853312
fffffff0085de62c: add	x0, x0, #431                    ; =431
fffffff0085de630: stp	x22, x8, [sp]
fffffff0085de634: bl	#1432244	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085de638: b	#-728	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de63c: stp	x8, x21, [sp, #56]
fffffff0085de640: adrp	x8, #-19947520
fffffff0085de644: add	x8, x8, #2322                   ; =2322
fffffff0085de648: mov	w9, #1001
fffffff0085de64c: stp	x8, x19, [sp, #40]
fffffff0085de650: adrp	x8, #-19857408
fffffff0085de654: add	x8, x8, #3781                   ; =3781
fffffff0085de658: stp	x8, x9, [sp, #24]
fffffff0085de65c: mov	w8, #116
fffffff0085de660: stp	x8, x0, [sp, #8]
fffffff0085de664: str	x22, [sp]
fffffff0085de668: adrp	x0, #-20262912
fffffff0085de66c: add	x0, x0, #2064                   ; =2064
fffffff0085de670: adrp	x1, #-8048640
fffffff0085de674: ldr	x1, [x1, #1024]
fffffff0085de678: adrp	x3, #-19554304
fffffff0085de67c: add	x3, x3, #141                    ; =141
fffffff0085de680: mov	w2, #0
fffffff0085de684: bl	#1431940	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de688: b	#-808	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de68c: stp	x8, x21, [sp, #56]
fffffff0085de690: adrp	x8, #-19947520
fffffff0085de694: add	x8, x8, #2322                   ; =2322
fffffff0085de698: mov	w9, #980
fffffff0085de69c: stp	x8, x19, [sp, #40]
fffffff0085de6a0: adrp	x8, #-19857408
fffffff0085de6a4: add	x8, x8, #3781                   ; =3781
fffffff0085de6a8: stp	x8, x9, [sp, #24]
fffffff0085de6ac: mov	w8, #116
fffffff0085de6b0: stp	x8, x0, [sp, #8]
fffffff0085de6b4: str	x22, [sp]
fffffff0085de6b8: adrp	x0, #-20262912
fffffff0085de6bc: add	x0, x0, #2064                   ; =2064
fffffff0085de6c0: adrp	x1, #-8048640
fffffff0085de6c4: ldr	x1, [x1, #1024]
fffffff0085de6c8: adrp	x3, #-19558400
fffffff0085de6cc: add	x3, x3, #3966                   ; =3966
fffffff0085de6d0: mov	w2, #0
fffffff0085de6d4: bl	#1431860	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de6d8: b	#-888	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de6dc: stp	x10, x11, [sp, #72]
fffffff0085de6e0: stp	x8, x9, [sp, #56]
fffffff0085de6e4: adrp	x8, #-19853312
fffffff0085de6e8: add	x8, x8, #315                    ; =315
fffffff0085de6ec: mov	w9, #989
fffffff0085de6f0: stp	x8, x19, [sp, #40]
fffffff0085de6f4: adrp	x8, #-19857408
fffffff0085de6f8: add	x8, x8, #3781                   ; =3781
fffffff0085de6fc: stp	x8, x9, [sp, #24]
fffffff0085de700: mov	w8, #116
fffffff0085de704: adrp	x3, #-19558400
fffffff0085de708: add	x3, x3, #4028                   ; =4028
fffffff0085de70c: stp	x8, x0, [sp, #8]
fffffff0085de710: str	x20, [sp]
fffffff0085de714: adrp	x0, #-20262912
fffffff0085de718: add	x0, x0, #2064                   ; =2064
fffffff0085de71c: adrp	x1, #-8048640
fffffff0085de720: ldr	x1, [x1, #1024]
fffffff0085de724: mov	w2, #0
fffffff0085de728: bl	#1431776	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de72c: b	#-976	 ; -> 0xfffffff0085de35c __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x374
fffffff0085de730: stp	x8, x21, [sp, #56]
fffffff0085de734: adrp	x8, #-19947520
fffffff0085de738: add	x8, x8, #2322                   ; =2322
fffffff0085de73c: mov	w9, #992
fffffff0085de740: stp	x8, x19, [sp, #40]
fffffff0085de744: adrp	x8, #-19857408
fffffff0085de748: add	x8, x8, #3781                   ; =3781
fffffff0085de74c: stp	x8, x9, [sp, #24]
fffffff0085de750: mov	w8, #116
fffffff0085de754: stp	x8, x0, [sp, #8]
fffffff0085de758: str	x22, [sp]
fffffff0085de75c: adrp	x0, #-20262912
fffffff0085de760: add	x0, x0, #2064                   ; =2064
fffffff0085de764: adrp	x1, #-8048640
fffffff0085de768: ldr	x1, [x1, #1024]
fffffff0085de76c: adrp	x3, #-19554304
fffffff0085de770: add	x3, x3, #6                      ; =6
fffffff0085de774: mov	w2, #0
fffffff0085de778: bl	#1431696	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de77c: b	#-1052	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de780: stp	x8, x21, [sp, #56]
fffffff0085de784: adrp	x8, #-19947520
fffffff0085de788: add	x8, x8, #2322                   ; =2322
fffffff0085de78c: mov	w9, #995
fffffff0085de790: stp	x8, x19, [sp, #40]
fffffff0085de794: adrp	x8, #-19857408
fffffff0085de798: add	x8, x8, #3781                   ; =3781
fffffff0085de79c: stp	x8, x9, [sp, #24]
fffffff0085de7a0: mov	w8, #116
fffffff0085de7a4: stp	x8, x0, [sp, #8]
fffffff0085de7a8: str	x22, [sp]
fffffff0085de7ac: adrp	x0, #-20262912
fffffff0085de7b0: add	x0, x0, #2064                   ; =2064
fffffff0085de7b4: adrp	x1, #-8048640
fffffff0085de7b8: ldr	x1, [x1, #1024]
fffffff0085de7bc: adrp	x3, #-19554304
fffffff0085de7c0: add	x3, x3, #70                     ; =70
fffffff0085de7c4: mov	w2, #0
fffffff0085de7c8: bl	#1431616	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085de7cc: b	#-1132	 ; -> 0xfffffff0085de360 __Z20AVE_Client_CheckInfoP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data+0x378
fffffff0085de7d0: hint	#34
fffffff0085de7d4: ldr	w8, [x0, #24]
fffffff0085de7d8: add	w8, w8, #100                    ; =100
fffffff0085de7dc: cmp	w8, #301                        ; =301
fffffff0085de7e0: mov	w8, #-1001
fffffff0085de7e4: csel	w0, wzr, w8, lo
fffffff0085de7e8: ret

