00000000fffffff008688edc <__ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext>:
fffffff008688edc: hint	#34
fffffff008688ee0: pacibsp
fffffff008688ee4: sub	sp, sp, #160                    ; =160
fffffff008688ee8: stp	x24, x23, [sp, #96]
fffffff008688eec: stp	x22, x21, [sp, #112]
fffffff008688ef0: stp	x20, x19, [sp, #128]
fffffff008688ef4: stp	x29, x30, [sp, #144]
fffffff008688ef8: add	x29, sp, #144                   ; =144
fffffff008688efc: mov	x20, x1
fffffff008688f00: mov	x19, x0
fffffff008688f04: mov	w0, #212
fffffff008688f08: mov	w1, #7
fffffff008688f0c: bl	#55664	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008688f10: cbz	w0, #88	 ; -> 0xfffffff008688f68 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x8c
fffffff008688f14: mov	w0, #212
fffffff008688f18: bl	#55724	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688f1c: mov	x22, x0
fffffff008688f20: bl	#539948	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688f24: mov	x21, x0
fffffff008688f28: mov	w0, #7
fffffff008688f2c: bl	#55760	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688f30: ldr	x8, [x19]
fffffff008688f34: cbz	w22, #248	 ; -> 0xfffffff00868902c __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x150
fffffff008688f38: stp	x8, x20, [sp, #48]
fffffff008688f3c: adrp	x8, #-20459520
fffffff008688f40: add	x8, x8, #1475                   ; =1475
fffffff008688f44: stp	x8, x19, [sp, #32]
fffffff008688f48: adrp	x8, #-20455424
fffffff008688f4c: add	x8, x8, #473                    ; =473
fffffff008688f50: stp	x0, x8, [sp, #16]
fffffff008688f54: mov	w8, #212
fffffff008688f58: adrp	x0, #-20647936
fffffff008688f5c: add	x0, x0, #3491                   ; =3491
fffffff008688f60: stp	x21, x8, [sp]
fffffff008688f64: bl	#733572	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008688f68: cbz	x20, #268	 ; -> 0xfffffff008689074 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x198
fffffff008688f6c: ldr	w8, [x19, #16]
fffffff008688f70: cmp	w8, #1                          ; =1
fffffff008688f74: ccmp	w8, #3, #4, ne
fffffff008688f78: b.ne	#12	 ; -> 0xfffffff008688f84 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0xa8
fffffff008688f7c: mov	w21, #0
fffffff008688f80: b	#452	 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
fffffff008688f84: cmp	w8, #2                          ; =2
fffffff008688f88: b.ne	#440	 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
fffffff008688f8c: mov	x0, x19
fffffff008688f90: bl	#3212	 ; -> 0xfffffff008689c1c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x584
fffffff008688f94: mov	x23, x0
fffffff008688f98: ldr	x0, [x19, #40]
fffffff008688f9c: mov	x1, x23
fffffff008688fa0: mov	x2, x20
fffffff008688fa4: bl	#116252	 ; -> 0xfffffff0086a55c0 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext
fffffff008688fa8: mov	x21, x0
fffffff008688fac: cbz	w0, #408	 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
fffffff008688fb0: mov	w0, #212
fffffff008688fb4: mov	w1, #4
fffffff008688fb8: bl	#55492	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008688fbc: cbz	w0, #392	 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
fffffff008688fc0: mov	w0, #212
fffffff008688fc4: bl	#55552	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008688fc8: mov	x24, x0
fffffff008688fcc: bl	#539776	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008688fd0: mov	x22, x0
fffffff008688fd4: mov	w0, #4
fffffff008688fd8: bl	#55588	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008688fdc: ldr	x8, [x19]
fffffff008688fe0: cbz	w24, #568	 ; -> 0xfffffff008689218 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x33c
fffffff008688fe4: stp	x20, x21, [sp, #80]
fffffff008688fe8: adrp	x9, #-20643840
fffffff008688fec: add	x9, x9, #2322                   ; =2322
fffffff008688ff0: stp	x8, x23, [sp, #64]
fffffff008688ff4: stp	x9, x19, [sp, #48]
fffffff008688ff8: mov	w8, #444
fffffff008688ffc: adrp	x9, #-20459520
fffffff008689000: add	x9, x9, #1475                   ; =1475
fffffff008689004: stp	x9, x8, [sp, #32]
fffffff008689008: adrp	x8, #-20459520
fffffff00868900c: add	x8, x8, #473                    ; =473
fffffff008689010: stp	x0, x8, [sp, #16]
fffffff008689014: mov	w8, #212
fffffff008689018: adrp	x0, #-20463616
fffffff00868901c: add	x0, x0, #1487                   ; =1487
fffffff008689020: stp	x22, x8, [sp]
fffffff008689024: bl	#733380	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008689028: b	#284	 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
fffffff00868902c: stp	x8, x20, [sp, #48]
fffffff008689030: adrp	x8, #-20463616
fffffff008689034: add	x8, x8, #1475                   ; =1475
fffffff008689038: stp	x8, x19, [sp, #32]
fffffff00868903c: adrp	x8, #-20459520
fffffff008689040: add	x8, x8, #473                    ; =473
fffffff008689044: stp	x0, x8, [sp, #16]
fffffff008689048: mov	w8, #212
fffffff00868904c: stp	x21, x8, [sp]
fffffff008689050: adrp	x0, #-20963328
fffffff008689054: add	x0, x0, #2064                   ; =2064
fffffff008689058: adrp	x1, #-8749056
fffffff00868905c: ldr	x1, [x1, #1024]
fffffff008689060: adrp	x3, #-20115456
fffffff008689064: add	x3, x3, #273                    ; =273
fffffff008689068: mov	w2, #0
fffffff00868906c: bl	#733084	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008689070: cbnz	x20, #-260	 ; -> 0xfffffff008688f6c __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x90
fffffff008689074: mov	w0, #212
fffffff008689078: mov	w1, #4
fffffff00868907c: bl	#55296	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008689080: cbz	w0, #192	 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
fffffff008689084: mov	w0, #212
fffffff008689088: bl	#55356	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff00868908c: mov	x22, x0
fffffff008689090: bl	#539580	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008689094: mov	x21, x0
fffffff008689098: mov	w0, #4
fffffff00868909c: bl	#55392	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086890a0: ldr	x8, [x19]
fffffff0086890a4: cbz	w22, #72	 ; -> 0xfffffff0086890ec __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x210
fffffff0086890a8: adrp	x9, #-20639744
fffffff0086890ac: add	x9, x9, #1622                   ; =1622
fffffff0086890b0: stp	x8, xzr, [sp, #64]
fffffff0086890b4: stp	x9, x19, [sp, #48]
fffffff0086890b8: mov	w8, #431
fffffff0086890bc: adrp	x9, #-20463616
fffffff0086890c0: add	x9, x9, #1475                   ; =1475
fffffff0086890c4: stp	x9, x8, [sp, #32]
fffffff0086890c8: adrp	x8, #-20459520
fffffff0086890cc: add	x8, x8, #473                    ; =473
fffffff0086890d0: stp	x0, x8, [sp, #16]
fffffff0086890d4: mov	w8, #212
fffffff0086890d8: adrp	x0, #-20652032
fffffff0086890dc: add	x0, x0, #2901                   ; =2901
fffffff0086890e0: stp	x21, x8, [sp]
fffffff0086890e4: bl	#733188	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086890e8: b	#88	 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
fffffff0086890ec: stp	x8, xzr, [sp, #64]
fffffff0086890f0: adrp	x8, #-20639744
fffffff0086890f4: add	x8, x8, #1622                   ; =1622
fffffff0086890f8: stp	x8, x19, [sp, #48]
fffffff0086890fc: mov	w8, #431
fffffff008689100: adrp	x9, #-20463616
fffffff008689104: add	x9, x9, #1475                   ; =1475
fffffff008689108: stp	x9, x8, [sp, #32]
fffffff00868910c: adrp	x8, #-20459520
fffffff008689110: add	x8, x8, #473                    ; =473
fffffff008689114: stp	x0, x8, [sp, #16]
fffffff008689118: mov	w8, #212
fffffff00868911c: stp	x21, x8, [sp]
fffffff008689120: adrp	x0, #-20963328
fffffff008689124: add	x0, x0, #2064                   ; =2064
fffffff008689128: adrp	x1, #-8749056
fffffff00868912c: ldr	x1, [x1, #1024]
fffffff008689130: adrp	x3, #-20115456
fffffff008689134: add	x3, x3, #313                    ; =313
fffffff008689138: mov	w2, #0
fffffff00868913c: bl	#732876	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008689140: mov	w21, #-1001
fffffff008689144: mov	w0, #212
fffffff008689148: mov	w1, #7
fffffff00868914c: bl	#55088	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008689150: cbz	w0, #172	 ; -> 0xfffffff0086891fc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x320
fffffff008689154: mov	w0, #212
fffffff008689158: bl	#55148	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff00868915c: mov	x23, x0
fffffff008689160: bl	#539372	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008689164: mov	x22, x0
fffffff008689168: mov	w0, #7
fffffff00868916c: bl	#55184	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008689170: ldr	x8, [x19]
fffffff008689174: mov	x9, x21
fffffff008689178: cbz	w23, #60	 ; -> 0xfffffff0086891b4 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x2d8
fffffff00868917c: stp	x20, x9, [sp, #56]
fffffff008689180: stp	x19, x8, [sp, #40]
fffffff008689184: adrp	x8, #-20463616
fffffff008689188: add	x9, x8, #1475                   ; =1475
fffffff00868918c: adrp	x8, #-20459520
fffffff008689190: add	x8, x8, #473                    ; =473
fffffff008689194: stp	x8, x9, [sp, #24]
fffffff008689198: str	x0, [sp, #16]
fffffff00868919c: mov	w8, #212
fffffff0086891a0: adrp	x0, #-20623360
fffffff0086891a4: add	x0, x0, #2437                   ; =2437
fffffff0086891a8: stp	x22, x8, [sp]
fffffff0086891ac: bl	#732988	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086891b0: b	#76	 ; -> 0xfffffff0086891fc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x320
fffffff0086891b4: stp	x20, x9, [sp, #56]
fffffff0086891b8: stp	x19, x8, [sp, #40]
fffffff0086891bc: adrp	x8, #-20463616
fffffff0086891c0: add	x9, x8, #1475                   ; =1475
fffffff0086891c4: adrp	x8, #-20459520
fffffff0086891c8: add	x8, x8, #473                    ; =473
fffffff0086891cc: stp	x8, x9, [sp, #24]
fffffff0086891d0: mov	w8, #212
fffffff0086891d4: stp	x8, x0, [sp, #8]
fffffff0086891d8: str	x22, [sp]
fffffff0086891dc: adrp	x0, #-20963328
fffffff0086891e0: add	x0, x0, #2064                   ; =2064
fffffff0086891e4: adrp	x1, #-8749056
fffffff0086891e8: ldr	x1, [x1, #1024]
fffffff0086891ec: adrp	x3, #-20115456
fffffff0086891f0: add	x3, x3, #443                    ; =443
fffffff0086891f4: mov	w2, #0
fffffff0086891f8: bl	#732688	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086891fc: mov	x0, x21
fffffff008689200: ldp	x29, x30, [sp, #144]
fffffff008689204: ldp	x20, x19, [sp, #128]
fffffff008689208: ldp	x22, x21, [sp, #112]
fffffff00868920c: ldp	x24, x23, [sp, #96]
fffffff008689210: add	sp, sp, #160                    ; =160
fffffff008689214: retab
fffffff008689218: mov	x9, x21
fffffff00868921c: stp	x20, x9, [sp, #80]
fffffff008689220: stp	x8, x23, [sp, #64]
fffffff008689224: adrp	x8, #-20647936
fffffff008689228: add	x8, x8, #2322                   ; =2322
fffffff00868922c: stp	x8, x19, [sp, #48]
fffffff008689230: mov	w8, #444
fffffff008689234: adrp	x9, #-20463616
fffffff008689238: add	x9, x9, #1475                   ; =1475
fffffff00868923c: stp	x9, x8, [sp, #32]
fffffff008689240: adrp	x8, #-20459520
fffffff008689244: add	x8, x8, #473                    ; =473
fffffff008689248: stp	x0, x8, [sp, #16]
fffffff00868924c: mov	w8, #212
fffffff008689250: adrp	x3, #-20115456
fffffff008689254: add	x3, x3, #372                    ; =372
fffffff008689258: stp	x22, x8, [sp]
fffffff00868925c: adrp	x0, #-20963328
fffffff008689260: add	x0, x0, #2064                   ; =2064
fffffff008689264: adrp	x1, #-8749056
fffffff008689268: ldr	x1, [x1, #1024]
fffffff00868926c: mov	w2, #0
fffffff008689270: bl	#732568	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008689274: b	#-304	 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268

00000000fffffff008689278 <__ZN9AVE_PSGen11GenerateSPSEP16_S_AVE_PSContext>:
fffffff008689278: hint	#34
fffffff00868927c: pacibsp
