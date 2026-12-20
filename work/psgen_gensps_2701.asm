00000000fffffff008689278 <__ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext>:
fffffff008689278: hint	#34
fffffff00868927c: pacibsp
fffffff008689280: sub	sp, sp, #208                    ; =208
fffffff008689284: stp	x26, x25, [sp, #128]
fffffff008689288: stp	x24, x23, [sp, #144]
fffffff00868928c: stp	x22, x21, [sp, #160]
fffffff008689290: stp	x20, x19, [sp, #176]
fffffff008689294: stp	x29, x30, [sp, #192]
fffffff008689298: add	x29, sp, #192                   ; =192
fffffff00868929c: mov	x20, x1
fffffff0086892a0: mov	x19, x0
fffffff0086892a4: mov	w0, #212
fffffff0086892a8: mov	w1, #7
fffffff0086892ac: bl	#54736	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086892b0: cbz	w0, #88	 ; -> 0xfffffff008689308 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x90
fffffff0086892b4: mov	w0, #212
fffffff0086892b8: bl	#54796	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086892bc: mov	x22, x0
fffffff0086892c0: bl	#539020	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086892c4: mov	x21, x0
fffffff0086892c8: mov	w0, #7
fffffff0086892cc: bl	#54832	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086892d0: ldr	x8, [x19]
fffffff0086892d4: cbz	w22, #188	 ; -> 0xfffffff008689390 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x118
fffffff0086892d8: stp	x8, x20, [sp, #48]
fffffff0086892dc: adrp	x8, #-20463616
fffffff0086892e0: add	x8, x8, #1559                   ; =1559
fffffff0086892e4: stp	x8, x19, [sp, #32]
fffffff0086892e8: adrp	x8, #-20459520
fffffff0086892ec: add	x8, x8, #473                    ; =473
fffffff0086892f0: stp	x0, x8, [sp, #16]
fffffff0086892f4: mov	w8, #212
fffffff0086892f8: adrp	x0, #-20652032
fffffff0086892fc: add	x0, x0, #3491                   ; =3491
fffffff008689300: stp	x21, x8, [sp]
fffffff008689304: bl	#732644	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008689308: cbz	x20, #208	 ; -> 0xfffffff0086893d8 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x160
fffffff00868930c: ldr	w8, [x19, #16]
fffffff008689310: cmp	w8, #1                          ; =1
fffffff008689314: b.eq	#324	 ; -> 0xfffffff008689458 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1e0
fffffff008689318: cmp	w8, #3                          ; =3
fffffff00868931c: b.eq	#308	 ; -> 0xfffffff008689450 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1d8
fffffff008689320: cmp	w8, #2                          ; =2
fffffff008689324: b.ne	#412	 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
fffffff008689328: mov	x22, #0
fffffff00868932c: add	x23, x19, #48                   ; =48
fffffff008689330: mov	w21, #-1001
fffffff008689334: mov	w8, #1
fffffff008689338: mov	x25, x8
fffffff00868933c: ldr	x8, [x23, x22, lsl #3]
fffffff008689340: cbz	x8, #64	 ; -> 0xfffffff008689380 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x108
fffffff008689344: mov	x0, x19
fffffff008689348: mov	x1, x22
fffffff00868934c: bl	#2348	 ; -> 0xfffffff008689c78 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x5e0
fffffff008689350: mov	x24, x0
fffffff008689354: ldr	x0, [x23, x22, lsl #3]
fffffff008689358: ldr	x1, [x19, #88]
fffffff00868935c: ldr	x8, [x19, #40]
fffffff008689360: ldr	x8, [x8]
fffffff008689364: ldrsb	w2, [x8]
fffffff008689368: mov	x3, x24
fffffff00868936c: mov	x4, x22
fffffff008689370: mov	x5, x20
fffffff008689374: bl	#693852	 ; -> 0xfffffff0087329d0 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext
fffffff008689378: mov	x21, x0
fffffff00868937c: cbnz	w0, #544	 ; -> 0xfffffff00868959c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x324
fffffff008689380: mov	w8, #0
fffffff008689384: mov	w22, #1
fffffff008689388: tbnz	w25, #0, #-80	 ; -> 0xfffffff008689338 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0xc0
fffffff00868938c: b	#312	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
fffffff008689390: stp	x8, x20, [sp, #48]
fffffff008689394: adrp	x8, #-20463616
fffffff008689398: add	x8, x8, #1559                   ; =1559
fffffff00868939c: stp	x8, x19, [sp, #32]
fffffff0086893a0: adrp	x8, #-20459520
fffffff0086893a4: add	x8, x8, #473                    ; =473
fffffff0086893a8: stp	x0, x8, [sp, #16]
fffffff0086893ac: mov	w8, #212
fffffff0086893b0: stp	x21, x8, [sp]
fffffff0086893b4: adrp	x0, #-20963328
fffffff0086893b8: add	x0, x0, #2064                   ; =2064
fffffff0086893bc: adrp	x1, #-8749056
fffffff0086893c0: ldr	x1, [x1, #1024]
fffffff0086893c4: adrp	x3, #-20115456
fffffff0086893c8: add	x3, x3, #485                    ; =485
fffffff0086893cc: mov	w2, #0
fffffff0086893d0: bl	#732216	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086893d4: cbnz	x20, #-200	 ; -> 0xfffffff00868930c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x94
fffffff0086893d8: mov	w0, #212
fffffff0086893dc: mov	w1, #4
fffffff0086893e0: bl	#54428	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086893e4: cbz	w0, #220	 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
fffffff0086893e8: mov	w0, #212
fffffff0086893ec: bl	#54488	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086893f0: mov	x22, x0
fffffff0086893f4: bl	#538712	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086893f8: mov	x21, x0
fffffff0086893fc: mov	w0, #4
fffffff008689400: bl	#54524	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008689404: ldr	x8, [x19]
fffffff008689408: cbz	w22, #100	 ; -> 0xfffffff00868946c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1f4
fffffff00868940c: adrp	x9, #-20639744
fffffff008689410: add	x9, x9, #1622                   ; =1622
fffffff008689414: stp	x8, xzr, [sp, #64]
fffffff008689418: stp	x9, x19, [sp, #48]
fffffff00868941c: mov	w8, #479
fffffff008689420: adrp	x9, #-20463616
fffffff008689424: add	x9, x9, #1559                   ; =1559
fffffff008689428: stp	x9, x8, [sp, #32]
fffffff00868942c: adrp	x8, #-20459520
fffffff008689430: add	x8, x8, #473                    ; =473
fffffff008689434: stp	x0, x8, [sp, #16]
fffffff008689438: mov	w8, #212
fffffff00868943c: adrp	x0, #-20652032
fffffff008689440: add	x0, x0, #2901                   ; =2901
fffffff008689444: stp	x21, x8, [sp]
fffffff008689448: bl	#732320	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff00868944c: b	#116	 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
fffffff008689450: mov	w21, #0
fffffff008689454: b	#112	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
fffffff008689458: ldr	x0, [x19, #40]
fffffff00868945c: mov	x1, x20
fffffff008689460: bl	#-255020	 ; -> 0xfffffff00864b034 __ZN11AVE_AVC_SPS8GenerateEP16_S_AVE_PSContext
fffffff008689464: mov	x21, x0
fffffff008689468: b	#92	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
fffffff00868946c: stp	x8, xzr, [sp, #64]
fffffff008689470: adrp	x8, #-20639744
fffffff008689474: add	x8, x8, #1622                   ; =1622
fffffff008689478: stp	x8, x19, [sp, #48]
fffffff00868947c: mov	w8, #479
fffffff008689480: adrp	x9, #-20463616
fffffff008689484: add	x9, x9, #1559                   ; =1559
fffffff008689488: stp	x9, x8, [sp, #32]
fffffff00868948c: adrp	x8, #-20459520
fffffff008689490: add	x8, x8, #473                    ; =473
fffffff008689494: stp	x0, x8, [sp, #16]
fffffff008689498: mov	w8, #212
fffffff00868949c: stp	x21, x8, [sp]
fffffff0086894a0: adrp	x0, #-20963328
fffffff0086894a4: add	x0, x0, #2064                   ; =2064
fffffff0086894a8: adrp	x1, #-8749056
fffffff0086894ac: ldr	x1, [x1, #1024]
fffffff0086894b0: adrp	x3, #-20115456
fffffff0086894b4: add	x3, x3, #525                    ; =525
fffffff0086894b8: mov	w2, #0
fffffff0086894bc: bl	#731980	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086894c0: mov	w21, #-1001
fffffff0086894c4: mov	w0, #212
fffffff0086894c8: mov	w1, #7
fffffff0086894cc: bl	#54192	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086894d0: cbz	w0, #172	 ; -> 0xfffffff00868957c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x304
fffffff0086894d4: mov	w0, #212
fffffff0086894d8: bl	#54252	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086894dc: mov	x23, x0
fffffff0086894e0: bl	#538476	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086894e4: mov	x22, x0
fffffff0086894e8: mov	w0, #7
fffffff0086894ec: bl	#54288	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086894f0: ldr	x8, [x19]
fffffff0086894f4: mov	x9, x21
fffffff0086894f8: cbz	w23, #60	 ; -> 0xfffffff008689534 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x2bc
fffffff0086894fc: stp	x20, x9, [sp, #56]
fffffff008689500: stp	x19, x8, [sp, #40]
fffffff008689504: adrp	x8, #-20463616
fffffff008689508: add	x9, x8, #1559                   ; =1559
fffffff00868950c: adrp	x8, #-20459520
fffffff008689510: add	x8, x8, #473                    ; =473
fffffff008689514: stp	x8, x9, [sp, #24]
fffffff008689518: str	x0, [sp, #16]
fffffff00868951c: mov	w8, #212
fffffff008689520: adrp	x0, #-20623360
fffffff008689524: add	x0, x0, #2437                   ; =2437
fffffff008689528: stp	x22, x8, [sp]
fffffff00868952c: bl	#732092	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008689530: b	#76	 ; -> 0xfffffff00868957c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x304
fffffff008689534: stp	x20, x9, [sp, #56]
fffffff008689538: stp	x19, x8, [sp, #40]
fffffff00868953c: adrp	x8, #-20463616
fffffff008689540: add	x9, x8, #1559                   ; =1559
fffffff008689544: adrp	x8, #-20459520
fffffff008689548: add	x8, x8, #473                    ; =473
fffffff00868954c: stp	x8, x9, [sp, #24]
fffffff008689550: mov	w8, #212
fffffff008689554: stp	x8, x0, [sp, #8]
fffffff008689558: str	x22, [sp]
fffffff00868955c: adrp	x0, #-20963328
fffffff008689560: add	x0, x0, #2064                   ; =2064
fffffff008689564: adrp	x1, #-8749056
fffffff008689568: ldr	x1, [x1, #1024]
fffffff00868956c: adrp	x3, #-20115456
fffffff008689570: add	x3, x3, #664                    ; =664
fffffff008689574: mov	w2, #0
fffffff008689578: bl	#731792	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff00868957c: mov	x0, x21
fffffff008689580: ldp	x29, x30, [sp, #192]
fffffff008689584: ldp	x20, x19, [sp, #176]
fffffff008689588: ldp	x22, x21, [sp, #160]
fffffff00868958c: ldp	x24, x23, [sp, #144]
fffffff008689590: ldp	x26, x25, [sp, #128]
fffffff008689594: add	sp, sp, #208                    ; =208
fffffff008689598: retab
fffffff00868959c: mov	w0, #212
fffffff0086895a0: mov	w1, #4
fffffff0086895a4: bl	#53976	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086895a8: cbz	w0, #-228	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
fffffff0086895ac: mov	w0, #212
fffffff0086895b0: bl	#54036	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086895b4: mov	x25, x0
fffffff0086895b8: bl	#538260	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086895bc: mov	x23, x0
fffffff0086895c0: mov	w0, #4
fffffff0086895c4: bl	#54072	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086895c8: ldr	x8, [x19]
fffffff0086895cc: ldr	x9, [x19, #88]
fffffff0086895d0: ldr	x10, [x19, #40]
fffffff0086895d4: ldr	x10, [x10]
fffffff0086895d8: ldrsb	w10, [x10]
fffffff0086895dc: cbz	w25, #84	 ; -> 0xfffffff008689630 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x3b8
fffffff0086895e0: stp	x20, x21, [sp, #104]
fffffff0086895e4: stp	x24, x22, [sp, #88]
fffffff0086895e8: stp	x9, x10, [sp, #72]
fffffff0086895ec: adrp	x10, #-20647936
fffffff0086895f0: add	x10, x10, #2322                 ; =2322
fffffff0086895f4: stp	x19, x8, [sp, #56]
fffffff0086895f8: mov	w8, #501
fffffff0086895fc: adrp	x9, #-20463616
fffffff008689600: add	x9, x9, #1559                   ; =1559
fffffff008689604: stp	x8, x10, [sp, #40]
fffffff008689608: adrp	x8, #-20459520
fffffff00868960c: add	x8, x8, #473                    ; =473
fffffff008689610: stp	x8, x9, [sp, #24]
fffffff008689614: str	x0, [sp, #16]
fffffff008689618: mov	w8, #212
fffffff00868961c: adrp	x0, #-20463616
fffffff008689620: add	x0, x0, #1571                   ; =1571
fffffff008689624: stp	x23, x8, [sp]
fffffff008689628: bl	#731840	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff00868962c: b	#-360	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
fffffff008689630: mov	x11, x21
fffffff008689634: stp	x20, x11, [sp, #104]
fffffff008689638: stp	x24, x22, [sp, #88]
fffffff00868963c: stp	x9, x10, [sp, #72]
fffffff008689640: stp	x19, x8, [sp, #56]
fffffff008689644: adrp	x8, #-20647936
fffffff008689648: add	x10, x8, #2322                  ; =2322
fffffff00868964c: mov	w8, #501
fffffff008689650: adrp	x9, #-20463616
fffffff008689654: add	x9, x9, #1559                   ; =1559
fffffff008689658: stp	x8, x10, [sp, #40]
fffffff00868965c: adrp	x8, #-20459520
fffffff008689660: add	x8, x8, #473                    ; =473
fffffff008689664: stp	x8, x9, [sp, #24]
fffffff008689668: mov	w8, #212
fffffff00868966c: adrp	x3, #-20115456
fffffff008689670: add	x3, x3, #584                    ; =584
fffffff008689674: stp	x8, x0, [sp, #8]
fffffff008689678: str	x23, [sp]
fffffff00868967c: adrp	x0, #-20963328
fffffff008689680: add	x0, x0, #2064                   ; =2064
fffffff008689684: adrp	x1, #-8749056
fffffff008689688: ldr	x1, [x1, #1024]
fffffff00868968c: mov	w2, #0
fffffff008689690: bl	#731512	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008689694: b	#-464	 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c

00000000fffffff008689698 <__ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext>:
fffffff008689698: hint	#34
fffffff00868969c: pacibsp
fffffff0086896a0: sub	sp, sp, #240                    ; =240
fffffff0086896a4: stp	x28, x27, [sp, #144]
fffffff0086896a8: stp	x26, x25, [sp, #160]
fffffff0086896ac: stp	x24, x23, [sp, #176]
fffffff0086896b0: stp	x22, x21, [sp, #192]
fffffff0086896b4: stp	x20, x19, [sp, #208]
fffffff0086896b8: stp	x29, x30, [sp, #224]
fffffff0086896bc: add	x29, sp, #224                   ; =224
fffffff0086896c0: mov	x19, x1
fffffff0086896c4: mov	x28, x0
fffffff0086896c8: mov	w0, #212
fffffff0086896cc: mov	w1, #7
fffffff0086896d0: bl	#53676	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086896d4: cbz	w0, #160	 ; -> 0xfffffff008689774 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0xdc
fffffff0086896d8: mov	w0, #212
fffffff0086896dc: bl	#53736	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086896e0: mov	x22, x0
fffffff0086896e4: bl	#537960	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086896e8: mov	x21, x0
fffffff0086896ec: mov	w0, #7
fffffff0086896f0: bl	#53772	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086896f4: ldr	x8, [x28]
fffffff0086896f8: cbz	w22, #56	 ; -> 0xfffffff008689730 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x98
fffffff0086896fc: stp	x8, x19, [sp, #48]
fffffff008689700: adrp	x8, #-20463616
fffffff008689704: add	x8, x8, #1652                   ; =1652
fffffff008689708: stp	x8, x28, [sp, #32]
fffffff00868970c: adrp	x8, #-20459520
fffffff008689710: add	x8, x8, #473                    ; =473
fffffff008689714: stp	x0, x8, [sp, #16]
fffffff008689718: mov	w8, #212
fffffff00868971c: adrp	x0, #-20652032
fffffff008689720: add	x0, x0, #3491                   ; =3491
fffffff008689724: stp	x21, x8, [sp]
fffffff008689728: bl	#731584	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff00868972c: b	#72	 ; -> 0xfffffff008689774 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0xdc
fffffff008689730: stp	x8, x19, [sp, #48]
fffffff008689734: adrp	x8, #-20463616
fffffff008689738: add	x8, x8, #1652                   ; =1652
fffffff00868973c: stp	x8, x28, [sp, #32]
fffffff008689740: adrp	x8, #-20459520
fffffff008689744: add	x8, x8, #473                    ; =473
fffffff008689748: stp	x0, x8, [sp, #16]
fffffff00868974c: mov	w8, #212
fffffff008689750: stp	x21, x8, [sp]
fffffff008689754: adrp	x0, #-20963328
fffffff008689758: add	x0, x0, #2064                   ; =2064
fffffff00868975c: adrp	x1, #-8749056
fffffff008689760: ldr	x1, [x1, #1024]
fffffff008689764: adrp	x3, #-20115456
fffffff008689768: add	x3, x3, #706                    ; =706
fffffff00868976c: mov	w2, #0
fffffff008689770: bl	#731288	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008689774: stur	x19, [x29, #-88]
fffffff008689778: cbz	x19, #172	 ; -> 0xfffffff008689824 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x18c
fffffff00868977c: ldr	w8, [x28, #16]
fffffff008689780: cmp	w8, #1                          ; =1
fffffff008689784: b.eq	#288	 ; -> 0xfffffff0086898a4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x20c
fffffff008689788: cmp	w8, #3                          ; =3
fffffff00868978c: b.eq	#272	 ; -> 0xfffffff00868989c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x204
fffffff008689790: cmp	w8, #2                          ; =2
fffffff008689794: b.ne	#540	 ; -> 0xfffffff0086899b0 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x318
fffffff008689798: mov	x22, #0
fffffff00868979c: add	x23, x28, #64                   ; =64
fffffff0086897a0: add	x25, x28, #48                   ; =48
fffffff0086897a4: mov	w21, #-1001
fffffff0086897a8: mov	w8, #1
fffffff0086897ac: mov	w26, #39696
fffffff0086897b0: mov	w27, #8576
fffffff0086897b4: mov	w20, #9432
fffffff0086897b8: mov	x24, x8
fffffff0086897bc: ldr	x0, [x23, x22, lsl #3]
fffffff0086897c0: cbz	x0, #84	 ; -> 0xfffffff008689814 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x17c
fffffff0086897c4: mov	x19, x28
