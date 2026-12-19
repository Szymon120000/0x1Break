0xfffffff008688edc: hint	#34
0xfffffff008688ee0: pacibsp
0xfffffff008688ee4: sub	sp, sp, #160                    ; =160
0xfffffff008688ee8: stp	x24, x23, [sp, #96]
0xfffffff008688eec: stp	x22, x21, [sp, #112]
0xfffffff008688ef0: stp	x20, x19, [sp, #128]
0xfffffff008688ef4: stp	x29, x30, [sp, #144]
0xfffffff008688ef8: add	x29, sp, #144                   ; =144
0xfffffff008688efc: mov	x20, x1
0xfffffff008688f00: mov	x19, x0
0xfffffff008688f04: mov	w0, #212
0xfffffff008688f08: mov	w1, #7
0xfffffff008688f0c: bl	#55664 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008688f10: cbz	w0, #88 ; -> 0xfffffff008688f68 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x8c
0xfffffff008688f14: mov	w0, #212
0xfffffff008688f18: bl	#55724 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008688f1c: mov	x22, x0
0xfffffff008688f20: bl	#539948 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008688f24: mov	x21, x0
0xfffffff008688f28: mov	w0, #7
0xfffffff008688f2c: bl	#55760 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008688f30: ldr	x8, [x19]
0xfffffff008688f34: cbz	w22, #248 ; -> 0xfffffff00868902c __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x150
0xfffffff008688f38: stp	x8, x20, [sp, #48]
0xfffffff008688f3c: adrp	x8, #-20459520
0xfffffff008688f40: add	x8, x8, #1475                   ; =1475
0xfffffff008688f44: stp	x8, x19, [sp, #32]
0xfffffff008688f48: adrp	x8, #-20455424
0xfffffff008688f4c: add	x8, x8, #473                    ; =473
0xfffffff008688f50: stp	x0, x8, [sp, #16]
0xfffffff008688f54: mov	w8, #212
0xfffffff008688f58: adrp	x0, #-20647936
0xfffffff008688f5c: add	x0, x0, #3491                   ; =3491
0xfffffff008688f60: stp	x21, x8, [sp]
0xfffffff008688f64: bl	#733572 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008688f68: cbz	x20, #268 ; -> 0xfffffff008689074 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x198
0xfffffff008688f6c: ldr	w8, [x19, #16]
0xfffffff008688f70: cmp	w8, #1                          ; =1
0xfffffff008688f74: ccmp	w8, #3, #4, ne
0xfffffff008688f78: b.ne	#12 ; -> 0xfffffff008688f84 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0xa8
0xfffffff008688f7c: mov	w21, #0
0xfffffff008688f80: b	#452 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
0xfffffff008688f84: cmp	w8, #2                          ; =2
0xfffffff008688f88: b.ne	#440 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
0xfffffff008688f8c: mov	x0, x19
0xfffffff008688f90: bl	#3212 ; -> 0xfffffff008689c1c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x584
0xfffffff008688f94: mov	x23, x0
0xfffffff008688f98: ldr	x0, [x19, #40]
0xfffffff008688f9c: mov	x1, x23
0xfffffff008688fa0: mov	x2, x20
0xfffffff008688fa4: bl	#116252 ; -> 0xfffffff0086a55c0 __ZN8HEVC_VPS8GenerateEiP16_S_AVE_PSContext
0xfffffff008688fa8: mov	x21, x0
0xfffffff008688fac: cbz	w0, #408 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
0xfffffff008688fb0: mov	w0, #212
0xfffffff008688fb4: mov	w1, #4
0xfffffff008688fb8: bl	#55492 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008688fbc: cbz	w0, #392 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
0xfffffff008688fc0: mov	w0, #212
0xfffffff008688fc4: bl	#55552 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008688fc8: mov	x24, x0
0xfffffff008688fcc: bl	#539776 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008688fd0: mov	x22, x0
0xfffffff008688fd4: mov	w0, #4
0xfffffff008688fd8: bl	#55588 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008688fdc: ldr	x8, [x19]
0xfffffff008688fe0: cbz	w24, #568 ; -> 0xfffffff008689218 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x33c
0xfffffff008688fe4: stp	x20, x21, [sp, #80]
0xfffffff008688fe8: adrp	x9, #-20643840
0xfffffff008688fec: add	x9, x9, #2322                   ; =2322
0xfffffff008688ff0: stp	x8, x23, [sp, #64]
0xfffffff008688ff4: stp	x9, x19, [sp, #48]
0xfffffff008688ff8: mov	w8, #444
0xfffffff008688ffc: adrp	x9, #-20459520
0xfffffff008689000: add	x9, x9, #1475                   ; =1475
0xfffffff008689004: stp	x9, x8, [sp, #32]
0xfffffff008689008: adrp	x8, #-20459520
0xfffffff00868900c: add	x8, x8, #473                    ; =473
0xfffffff008689010: stp	x0, x8, [sp, #16]
0xfffffff008689014: mov	w8, #212
0xfffffff008689018: adrp	x0, #-20463616
0xfffffff00868901c: add	x0, x0, #1487                   ; =1487
0xfffffff008689020: stp	x22, x8, [sp]
0xfffffff008689024: bl	#733380 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689028: b	#284 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
0xfffffff00868902c: stp	x8, x20, [sp, #48]
0xfffffff008689030: adrp	x8, #-20463616
0xfffffff008689034: add	x8, x8, #1475                   ; =1475
0xfffffff008689038: stp	x8, x19, [sp, #32]
0xfffffff00868903c: adrp	x8, #-20459520
0xfffffff008689040: add	x8, x8, #473                    ; =473
0xfffffff008689044: stp	x0, x8, [sp, #16]
0xfffffff008689048: mov	w8, #212
0xfffffff00868904c: stp	x21, x8, [sp]
0xfffffff008689050: adrp	x0, #-20963328
0xfffffff008689054: add	x0, x0, #2064                   ; =2064
0xfffffff008689058: adrp	x1, #-8749056
0xfffffff00868905c: ldr	x1, [x1, #1024]
0xfffffff008689060: adrp	x3, #-20115456
0xfffffff008689064: add	x3, x3, #273                    ; =273
0xfffffff008689068: mov	w2, #0
0xfffffff00868906c: bl	#733084 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689070: cbnz	x20, #-260 ; -> 0xfffffff008688f6c __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x90
0xfffffff008689074: mov	w0, #212
0xfffffff008689078: mov	w1, #4
0xfffffff00868907c: bl	#55296 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008689080: cbz	w0, #192 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
0xfffffff008689084: mov	w0, #212
0xfffffff008689088: bl	#55356 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00868908c: mov	x22, x0
0xfffffff008689090: bl	#539580 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008689094: mov	x21, x0
0xfffffff008689098: mov	w0, #4
0xfffffff00868909c: bl	#55392 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086890a0: ldr	x8, [x19]
0xfffffff0086890a4: cbz	w22, #72 ; -> 0xfffffff0086890ec __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x210
0xfffffff0086890a8: adrp	x9, #-20639744
0xfffffff0086890ac: add	x9, x9, #1622                   ; =1622
0xfffffff0086890b0: stp	x8, xzr, [sp, #64]
0xfffffff0086890b4: stp	x9, x19, [sp, #48]
0xfffffff0086890b8: mov	w8, #431
0xfffffff0086890bc: adrp	x9, #-20463616
0xfffffff0086890c0: add	x9, x9, #1475                   ; =1475
0xfffffff0086890c4: stp	x9, x8, [sp, #32]
0xfffffff0086890c8: adrp	x8, #-20459520
0xfffffff0086890cc: add	x8, x8, #473                    ; =473
0xfffffff0086890d0: stp	x0, x8, [sp, #16]
0xfffffff0086890d4: mov	w8, #212
0xfffffff0086890d8: adrp	x0, #-20652032
0xfffffff0086890dc: add	x0, x0, #2901                   ; =2901
0xfffffff0086890e0: stp	x21, x8, [sp]
0xfffffff0086890e4: bl	#733188 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086890e8: b	#88 ; -> 0xfffffff008689140 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x264
0xfffffff0086890ec: stp	x8, xzr, [sp, #64]
0xfffffff0086890f0: adrp	x8, #-20639744
0xfffffff0086890f4: add	x8, x8, #1622                   ; =1622
0xfffffff0086890f8: stp	x8, x19, [sp, #48]
0xfffffff0086890fc: mov	w8, #431
0xfffffff008689100: adrp	x9, #-20463616
0xfffffff008689104: add	x9, x9, #1475                   ; =1475
0xfffffff008689108: stp	x9, x8, [sp, #32]
0xfffffff00868910c: adrp	x8, #-20459520
0xfffffff008689110: add	x8, x8, #473                    ; =473
0xfffffff008689114: stp	x0, x8, [sp, #16]
0xfffffff008689118: mov	w8, #212
0xfffffff00868911c: stp	x21, x8, [sp]
0xfffffff008689120: adrp	x0, #-20963328
0xfffffff008689124: add	x0, x0, #2064                   ; =2064
0xfffffff008689128: adrp	x1, #-8749056
0xfffffff00868912c: ldr	x1, [x1, #1024]
0xfffffff008689130: adrp	x3, #-20115456
0xfffffff008689134: add	x3, x3, #313                    ; =313
0xfffffff008689138: mov	w2, #0
0xfffffff00868913c: bl	#732876 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689140: mov	w21, #-1001
0xfffffff008689144: mov	w0, #212
0xfffffff008689148: mov	w1, #7
0xfffffff00868914c: bl	#55088 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008689150: cbz	w0, #172 ; -> 0xfffffff0086891fc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x320
0xfffffff008689154: mov	w0, #212
0xfffffff008689158: bl	#55148 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00868915c: mov	x23, x0
0xfffffff008689160: bl	#539372 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008689164: mov	x22, x0
0xfffffff008689168: mov	w0, #7
0xfffffff00868916c: bl	#55184 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008689170: ldr	x8, [x19]
0xfffffff008689174: mov	x9, x21
0xfffffff008689178: cbz	w23, #60 ; -> 0xfffffff0086891b4 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x2d8
0xfffffff00868917c: stp	x20, x9, [sp, #56]
0xfffffff008689180: stp	x19, x8, [sp, #40]
0xfffffff008689184: adrp	x8, #-20463616
0xfffffff008689188: add	x9, x8, #1475                   ; =1475
0xfffffff00868918c: adrp	x8, #-20459520
0xfffffff008689190: add	x8, x8, #473                    ; =473
0xfffffff008689194: stp	x8, x9, [sp, #24]
0xfffffff008689198: str	x0, [sp, #16]
0xfffffff00868919c: mov	w8, #212
0xfffffff0086891a0: adrp	x0, #-20623360
0xfffffff0086891a4: add	x0, x0, #2437                   ; =2437
0xfffffff0086891a8: stp	x22, x8, [sp]
0xfffffff0086891ac: bl	#732988 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086891b0: b	#76 ; -> 0xfffffff0086891fc __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x320
0xfffffff0086891b4: stp	x20, x9, [sp, #56]
0xfffffff0086891b8: stp	x19, x8, [sp, #40]
0xfffffff0086891bc: adrp	x8, #-20463616
0xfffffff0086891c0: add	x9, x8, #1475                   ; =1475
0xfffffff0086891c4: adrp	x8, #-20459520
0xfffffff0086891c8: add	x8, x8, #473                    ; =473
0xfffffff0086891cc: stp	x8, x9, [sp, #24]
0xfffffff0086891d0: mov	w8, #212
0xfffffff0086891d4: stp	x8, x0, [sp, #8]
0xfffffff0086891d8: str	x22, [sp]
0xfffffff0086891dc: adrp	x0, #-20963328
0xfffffff0086891e0: add	x0, x0, #2064                   ; =2064
0xfffffff0086891e4: adrp	x1, #-8749056
0xfffffff0086891e8: ldr	x1, [x1, #1024]
0xfffffff0086891ec: adrp	x3, #-20115456
0xfffffff0086891f0: add	x3, x3, #443                    ; =443
0xfffffff0086891f4: mov	w2, #0
0xfffffff0086891f8: bl	#732688 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086891fc: mov	x0, x21
0xfffffff008689200: ldp	x29, x30, [sp, #144]
0xfffffff008689204: ldp	x20, x19, [sp, #128]
0xfffffff008689208: ldp	x22, x21, [sp, #112]
0xfffffff00868920c: ldp	x24, x23, [sp, #96]
0xfffffff008689210: add	sp, sp, #160                    ; =160
0xfffffff008689214: retab
0xfffffff008689218: mov	x9, x21
0xfffffff00868921c: stp	x20, x9, [sp, #80]
0xfffffff008689220: stp	x8, x23, [sp, #64]
0xfffffff008689224: adrp	x8, #-20647936
0xfffffff008689228: add	x8, x8, #2322                   ; =2322
0xfffffff00868922c: stp	x8, x19, [sp, #48]
0xfffffff008689230: mov	w8, #444
0xfffffff008689234: adrp	x9, #-20463616
0xfffffff008689238: add	x9, x9, #1475                   ; =1475
0xfffffff00868923c: stp	x9, x8, [sp, #32]
0xfffffff008689240: adrp	x8, #-20459520
0xfffffff008689244: add	x8, x8, #473                    ; =473
0xfffffff008689248: stp	x0, x8, [sp, #16]
0xfffffff00868924c: mov	w8, #212
0xfffffff008689250: adrp	x3, #-20115456
0xfffffff008689254: add	x3, x3, #372                    ; =372
0xfffffff008689258: stp	x22, x8, [sp]
0xfffffff00868925c: adrp	x0, #-20963328
0xfffffff008689260: add	x0, x0, #2064                   ; =2064
0xfffffff008689264: adrp	x1, #-8749056
0xfffffff008689268: ldr	x1, [x1, #1024]
0xfffffff00868926c: mov	w2, #0
0xfffffff008689270: bl	#732568 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689274: b	#-304 ; -> 0xfffffff008689144 __ZN9AVE_PSGen11GenerateVPSEP16_S_AVE_PSContext+0x268
