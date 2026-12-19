0xfffffff008689278: hint	#34
0xfffffff00868927c: pacibsp
0xfffffff008689280: sub	sp, sp, #208                    ; =208
0xfffffff008689284: stp	x26, x25, [sp, #128]
0xfffffff008689288: stp	x24, x23, [sp, #144]
0xfffffff00868928c: stp	x22, x21, [sp, #160]
0xfffffff008689290: stp	x20, x19, [sp, #176]
0xfffffff008689294: stp	x29, x30, [sp, #192]
0xfffffff008689298: add	x29, sp, #192                   ; =192
0xfffffff00868929c: mov	x20, x1
0xfffffff0086892a0: mov	x19, x0
0xfffffff0086892a4: mov	w0, #212
0xfffffff0086892a8: mov	w1, #7
0xfffffff0086892ac: bl	#54736 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086892b0: cbz	w0, #88 ; -> 0xfffffff008689308 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x90
0xfffffff0086892b4: mov	w0, #212
0xfffffff0086892b8: bl	#54796 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086892bc: mov	x22, x0
0xfffffff0086892c0: bl	#539020 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086892c4: mov	x21, x0
0xfffffff0086892c8: mov	w0, #7
0xfffffff0086892cc: bl	#54832 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086892d0: ldr	x8, [x19]
0xfffffff0086892d4: cbz	w22, #188 ; -> 0xfffffff008689390 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x118
0xfffffff0086892d8: stp	x8, x20, [sp, #48]
0xfffffff0086892dc: adrp	x8, #-20463616
0xfffffff0086892e0: add	x8, x8, #1559                   ; =1559
0xfffffff0086892e4: stp	x8, x19, [sp, #32]
0xfffffff0086892e8: adrp	x8, #-20459520
0xfffffff0086892ec: add	x8, x8, #473                    ; =473
0xfffffff0086892f0: stp	x0, x8, [sp, #16]
0xfffffff0086892f4: mov	w8, #212
0xfffffff0086892f8: adrp	x0, #-20652032
0xfffffff0086892fc: add	x0, x0, #3491                   ; =3491
0xfffffff008689300: stp	x21, x8, [sp]
0xfffffff008689304: bl	#732644 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689308: cbz	x20, #208 ; -> 0xfffffff0086893d8 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x160
0xfffffff00868930c: ldr	w8, [x19, #16]
0xfffffff008689310: cmp	w8, #1                          ; =1
0xfffffff008689314: b.eq	#324 ; -> 0xfffffff008689458 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1e0
0xfffffff008689318: cmp	w8, #3                          ; =3
0xfffffff00868931c: b.eq	#308 ; -> 0xfffffff008689450 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1d8
0xfffffff008689320: cmp	w8, #2                          ; =2
0xfffffff008689324: b.ne	#412 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
0xfffffff008689328: mov	x22, #0
0xfffffff00868932c: add	x23, x19, #48                   ; =48
0xfffffff008689330: mov	w21, #-1001
0xfffffff008689334: mov	w8, #1
0xfffffff008689338: mov	x25, x8
0xfffffff00868933c: ldr	x8, [x23, x22, lsl #3]
0xfffffff008689340: cbz	x8, #64 ; -> 0xfffffff008689380 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x108
0xfffffff008689344: mov	x0, x19
0xfffffff008689348: mov	x1, x22
0xfffffff00868934c: bl	#2348 ; -> 0xfffffff008689c78 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x5e0
0xfffffff008689350: mov	x24, x0
0xfffffff008689354: ldr	x0, [x23, x22, lsl #3]
0xfffffff008689358: ldr	x1, [x19, #88]
0xfffffff00868935c: ldr	x8, [x19, #40]
0xfffffff008689360: ldr	x8, [x8]
0xfffffff008689364: ldrsb	w2, [x8]
0xfffffff008689368: mov	x3, x24
0xfffffff00868936c: mov	x4, x22
0xfffffff008689370: mov	x5, x20
0xfffffff008689374: bl	#693852 ; -> 0xfffffff0087329d0 __ZN8HEVC_SPS8GenerateEP8HEVC_RPSiiiP16_S_AVE_PSContext
0xfffffff008689378: mov	x21, x0
0xfffffff00868937c: cbnz	w0, #544 ; -> 0xfffffff00868959c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x324
0xfffffff008689380: mov	w8, #0
0xfffffff008689384: mov	w22, #1
0xfffffff008689388: tbnz	w25, #0, #-80 ; -> 0xfffffff008689338 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0xc0
0xfffffff00868938c: b	#312 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
0xfffffff008689390: stp	x8, x20, [sp, #48]
0xfffffff008689394: adrp	x8, #-20463616
0xfffffff008689398: add	x8, x8, #1559                   ; =1559
0xfffffff00868939c: stp	x8, x19, [sp, #32]
0xfffffff0086893a0: adrp	x8, #-20459520
0xfffffff0086893a4: add	x8, x8, #473                    ; =473
0xfffffff0086893a8: stp	x0, x8, [sp, #16]
0xfffffff0086893ac: mov	w8, #212
0xfffffff0086893b0: stp	x21, x8, [sp]
0xfffffff0086893b4: adrp	x0, #-20963328
0xfffffff0086893b8: add	x0, x0, #2064                   ; =2064
0xfffffff0086893bc: adrp	x1, #-8749056
0xfffffff0086893c0: ldr	x1, [x1, #1024]
0xfffffff0086893c4: adrp	x3, #-20115456
0xfffffff0086893c8: add	x3, x3, #485                    ; =485
0xfffffff0086893cc: mov	w2, #0
0xfffffff0086893d0: bl	#732216 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086893d4: cbnz	x20, #-200 ; -> 0xfffffff00868930c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x94
0xfffffff0086893d8: mov	w0, #212
0xfffffff0086893dc: mov	w1, #4
0xfffffff0086893e0: bl	#54428 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086893e4: cbz	w0, #220 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
0xfffffff0086893e8: mov	w0, #212
0xfffffff0086893ec: bl	#54488 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086893f0: mov	x22, x0
0xfffffff0086893f4: bl	#538712 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086893f8: mov	x21, x0
0xfffffff0086893fc: mov	w0, #4
0xfffffff008689400: bl	#54524 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008689404: ldr	x8, [x19]
0xfffffff008689408: cbz	w22, #100 ; -> 0xfffffff00868946c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x1f4
0xfffffff00868940c: adrp	x9, #-20639744
0xfffffff008689410: add	x9, x9, #1622                   ; =1622
0xfffffff008689414: stp	x8, xzr, [sp, #64]
0xfffffff008689418: stp	x9, x19, [sp, #48]
0xfffffff00868941c: mov	w8, #479
0xfffffff008689420: adrp	x9, #-20463616
0xfffffff008689424: add	x9, x9, #1559                   ; =1559
0xfffffff008689428: stp	x9, x8, [sp, #32]
0xfffffff00868942c: adrp	x8, #-20459520
0xfffffff008689430: add	x8, x8, #473                    ; =473
0xfffffff008689434: stp	x0, x8, [sp, #16]
0xfffffff008689438: mov	w8, #212
0xfffffff00868943c: adrp	x0, #-20652032
0xfffffff008689440: add	x0, x0, #2901                   ; =2901
0xfffffff008689444: stp	x21, x8, [sp]
0xfffffff008689448: bl	#732320 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00868944c: b	#116 ; -> 0xfffffff0086894c0 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x248
0xfffffff008689450: mov	w21, #0
0xfffffff008689454: b	#112 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
0xfffffff008689458: ldr	x0, [x19, #40]
0xfffffff00868945c: mov	x1, x20
0xfffffff008689460: bl	#-255020 ; -> 0xfffffff00864b034 __ZN11AVE_AVC_SPS8GenerateEP16_S_AVE_PSContext
0xfffffff008689464: mov	x21, x0
0xfffffff008689468: b	#92 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
0xfffffff00868946c: stp	x8, xzr, [sp, #64]
0xfffffff008689470: adrp	x8, #-20639744
0xfffffff008689474: add	x8, x8, #1622                   ; =1622
0xfffffff008689478: stp	x8, x19, [sp, #48]
0xfffffff00868947c: mov	w8, #479
0xfffffff008689480: adrp	x9, #-20463616
0xfffffff008689484: add	x9, x9, #1559                   ; =1559
0xfffffff008689488: stp	x9, x8, [sp, #32]
0xfffffff00868948c: adrp	x8, #-20459520
0xfffffff008689490: add	x8, x8, #473                    ; =473
0xfffffff008689494: stp	x0, x8, [sp, #16]
0xfffffff008689498: mov	w8, #212
0xfffffff00868949c: stp	x21, x8, [sp]
0xfffffff0086894a0: adrp	x0, #-20963328
0xfffffff0086894a4: add	x0, x0, #2064                   ; =2064
0xfffffff0086894a8: adrp	x1, #-8749056
0xfffffff0086894ac: ldr	x1, [x1, #1024]
0xfffffff0086894b0: adrp	x3, #-20115456
0xfffffff0086894b4: add	x3, x3, #525                    ; =525
0xfffffff0086894b8: mov	w2, #0
0xfffffff0086894bc: bl	#731980 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086894c0: mov	w21, #-1001
0xfffffff0086894c4: mov	w0, #212
0xfffffff0086894c8: mov	w1, #7
0xfffffff0086894cc: bl	#54192 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086894d0: cbz	w0, #172 ; -> 0xfffffff00868957c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x304
0xfffffff0086894d4: mov	w0, #212
0xfffffff0086894d8: bl	#54252 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086894dc: mov	x23, x0
0xfffffff0086894e0: bl	#538476 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086894e4: mov	x22, x0
0xfffffff0086894e8: mov	w0, #7
0xfffffff0086894ec: bl	#54288 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086894f0: ldr	x8, [x19]
0xfffffff0086894f4: mov	x9, x21
0xfffffff0086894f8: cbz	w23, #60 ; -> 0xfffffff008689534 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x2bc
0xfffffff0086894fc: stp	x20, x9, [sp, #56]
0xfffffff008689500: stp	x19, x8, [sp, #40]
0xfffffff008689504: adrp	x8, #-20463616
0xfffffff008689508: add	x9, x8, #1559                   ; =1559
0xfffffff00868950c: adrp	x8, #-20459520
0xfffffff008689510: add	x8, x8, #473                    ; =473
0xfffffff008689514: stp	x8, x9, [sp, #24]
0xfffffff008689518: str	x0, [sp, #16]
0xfffffff00868951c: mov	w8, #212
0xfffffff008689520: adrp	x0, #-20623360
0xfffffff008689524: add	x0, x0, #2437                   ; =2437
0xfffffff008689528: stp	x22, x8, [sp]
0xfffffff00868952c: bl	#732092 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689530: b	#76 ; -> 0xfffffff00868957c __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x304
0xfffffff008689534: stp	x20, x9, [sp, #56]
0xfffffff008689538: stp	x19, x8, [sp, #40]
0xfffffff00868953c: adrp	x8, #-20463616
0xfffffff008689540: add	x9, x8, #1559                   ; =1559
0xfffffff008689544: adrp	x8, #-20459520
0xfffffff008689548: add	x8, x8, #473                    ; =473
0xfffffff00868954c: stp	x8, x9, [sp, #24]
0xfffffff008689550: mov	w8, #212
0xfffffff008689554: stp	x8, x0, [sp, #8]
0xfffffff008689558: str	x22, [sp]
0xfffffff00868955c: adrp	x0, #-20963328
0xfffffff008689560: add	x0, x0, #2064                   ; =2064
0xfffffff008689564: adrp	x1, #-8749056
0xfffffff008689568: ldr	x1, [x1, #1024]
0xfffffff00868956c: adrp	x3, #-20115456
0xfffffff008689570: add	x3, x3, #664                    ; =664
0xfffffff008689574: mov	w2, #0
0xfffffff008689578: bl	#731792 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00868957c: mov	x0, x21
0xfffffff008689580: ldp	x29, x30, [sp, #192]
0xfffffff008689584: ldp	x20, x19, [sp, #176]
0xfffffff008689588: ldp	x22, x21, [sp, #160]
0xfffffff00868958c: ldp	x24, x23, [sp, #144]
0xfffffff008689590: ldp	x26, x25, [sp, #128]
0xfffffff008689594: add	sp, sp, #208                    ; =208
0xfffffff008689598: retab
0xfffffff00868959c: mov	w0, #212
0xfffffff0086895a0: mov	w1, #4
0xfffffff0086895a4: bl	#53976 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086895a8: cbz	w0, #-228 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
0xfffffff0086895ac: mov	w0, #212
0xfffffff0086895b0: bl	#54036 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086895b4: mov	x25, x0
0xfffffff0086895b8: bl	#538260 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086895bc: mov	x23, x0
0xfffffff0086895c0: mov	w0, #4
0xfffffff0086895c4: bl	#54072 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086895c8: ldr	x8, [x19]
0xfffffff0086895cc: ldr	x9, [x19, #88]
0xfffffff0086895d0: ldr	x10, [x19, #40]
0xfffffff0086895d4: ldr	x10, [x10]
0xfffffff0086895d8: ldrsb	w10, [x10]
0xfffffff0086895dc: cbz	w25, #84 ; -> 0xfffffff008689630 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x3b8
0xfffffff0086895e0: stp	x20, x21, [sp, #104]
0xfffffff0086895e4: stp	x24, x22, [sp, #88]
0xfffffff0086895e8: stp	x9, x10, [sp, #72]
0xfffffff0086895ec: adrp	x10, #-20647936
0xfffffff0086895f0: add	x10, x10, #2322                 ; =2322
0xfffffff0086895f4: stp	x19, x8, [sp, #56]
0xfffffff0086895f8: mov	w8, #501
0xfffffff0086895fc: adrp	x9, #-20463616
0xfffffff008689600: add	x9, x9, #1559                   ; =1559
0xfffffff008689604: stp	x8, x10, [sp, #40]
0xfffffff008689608: adrp	x8, #-20459520
0xfffffff00868960c: add	x8, x8, #473                    ; =473
0xfffffff008689610: stp	x8, x9, [sp, #24]
0xfffffff008689614: str	x0, [sp, #16]
0xfffffff008689618: mov	w8, #212
0xfffffff00868961c: adrp	x0, #-20463616
0xfffffff008689620: add	x0, x0, #1571                   ; =1571
0xfffffff008689624: stp	x23, x8, [sp]
0xfffffff008689628: bl	#731840 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00868962c: b	#-360 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
0xfffffff008689630: mov	x11, x21
0xfffffff008689634: stp	x20, x11, [sp, #104]
0xfffffff008689638: stp	x24, x22, [sp, #88]
0xfffffff00868963c: stp	x9, x10, [sp, #72]
0xfffffff008689640: stp	x19, x8, [sp, #56]
0xfffffff008689644: adrp	x8, #-20647936
0xfffffff008689648: add	x10, x8, #2322                  ; =2322
0xfffffff00868964c: mov	w8, #501
0xfffffff008689650: adrp	x9, #-20463616
0xfffffff008689654: add	x9, x9, #1559                   ; =1559
0xfffffff008689658: stp	x8, x10, [sp, #40]
0xfffffff00868965c: adrp	x8, #-20459520
0xfffffff008689660: add	x8, x8, #473                    ; =473
0xfffffff008689664: stp	x8, x9, [sp, #24]
0xfffffff008689668: mov	w8, #212
0xfffffff00868966c: adrp	x3, #-20115456
0xfffffff008689670: add	x3, x3, #584                    ; =584
0xfffffff008689674: stp	x8, x0, [sp, #8]
0xfffffff008689678: str	x23, [sp]
0xfffffff00868967c: adrp	x0, #-20963328
0xfffffff008689680: add	x0, x0, #2064                   ; =2064
0xfffffff008689684: adrp	x1, #-8749056
0xfffffff008689688: ldr	x1, [x1, #1024]
0xfffffff00868968c: mov	w2, #0
0xfffffff008689690: bl	#731512 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689694: b	#-464 ; -> 0xfffffff0086894c4 __ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext+0x24c
