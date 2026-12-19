0xfffffff008689698: hint	#34
0xfffffff00868969c: pacibsp
0xfffffff0086896a0: sub	sp, sp, #240                    ; =240
0xfffffff0086896a4: stp	x28, x27, [sp, #144]
0xfffffff0086896a8: stp	x26, x25, [sp, #160]
0xfffffff0086896ac: stp	x24, x23, [sp, #176]
0xfffffff0086896b0: stp	x22, x21, [sp, #192]
0xfffffff0086896b4: stp	x20, x19, [sp, #208]
0xfffffff0086896b8: stp	x29, x30, [sp, #224]
0xfffffff0086896bc: add	x29, sp, #224                   ; =224
0xfffffff0086896c0: mov	x19, x1
0xfffffff0086896c4: mov	x28, x0
0xfffffff0086896c8: mov	w0, #212
0xfffffff0086896cc: mov	w1, #7
0xfffffff0086896d0: bl	#53676 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086896d4: cbz	w0, #160 ; -> 0xfffffff008689774 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0xdc
0xfffffff0086896d8: mov	w0, #212
0xfffffff0086896dc: bl	#53736 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086896e0: mov	x22, x0
0xfffffff0086896e4: bl	#537960 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086896e8: mov	x21, x0
0xfffffff0086896ec: mov	w0, #7
0xfffffff0086896f0: bl	#53772 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086896f4: ldr	x8, [x28]
0xfffffff0086896f8: cbz	w22, #56 ; -> 0xfffffff008689730 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x98
0xfffffff0086896fc: stp	x8, x19, [sp, #48]
0xfffffff008689700: adrp	x8, #-20463616
0xfffffff008689704: add	x8, x8, #1652                   ; =1652
0xfffffff008689708: stp	x8, x28, [sp, #32]
0xfffffff00868970c: adrp	x8, #-20459520
0xfffffff008689710: add	x8, x8, #473                    ; =473
0xfffffff008689714: stp	x0, x8, [sp, #16]
0xfffffff008689718: mov	w8, #212
0xfffffff00868971c: adrp	x0, #-20652032
0xfffffff008689720: add	x0, x0, #3491                   ; =3491
0xfffffff008689724: stp	x21, x8, [sp]
0xfffffff008689728: bl	#731584 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00868972c: b	#72 ; -> 0xfffffff008689774 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0xdc
0xfffffff008689730: stp	x8, x19, [sp, #48]
0xfffffff008689734: adrp	x8, #-20463616
0xfffffff008689738: add	x8, x8, #1652                   ; =1652
0xfffffff00868973c: stp	x8, x28, [sp, #32]
0xfffffff008689740: adrp	x8, #-20459520
0xfffffff008689744: add	x8, x8, #473                    ; =473
0xfffffff008689748: stp	x0, x8, [sp, #16]
0xfffffff00868974c: mov	w8, #212
0xfffffff008689750: stp	x21, x8, [sp]
0xfffffff008689754: adrp	x0, #-20963328
0xfffffff008689758: add	x0, x0, #2064                   ; =2064
0xfffffff00868975c: adrp	x1, #-8749056
0xfffffff008689760: ldr	x1, [x1, #1024]
0xfffffff008689764: adrp	x3, #-20115456
0xfffffff008689768: add	x3, x3, #706                    ; =706
0xfffffff00868976c: mov	w2, #0
0xfffffff008689770: bl	#731288 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689774: stur	x19, [x29, #-88]
0xfffffff008689778: cbz	x19, #172 ; -> 0xfffffff008689824 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x18c
0xfffffff00868977c: ldr	w8, [x28, #16]
0xfffffff008689780: cmp	w8, #1                          ; =1
0xfffffff008689784: b.eq	#288 ; -> 0xfffffff0086898a4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x20c
0xfffffff008689788: cmp	w8, #3                          ; =3
0xfffffff00868978c: b.eq	#272 ; -> 0xfffffff00868989c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x204
0xfffffff008689790: cmp	w8, #2                          ; =2
0xfffffff008689794: b.ne	#540 ; -> 0xfffffff0086899b0 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x318
0xfffffff008689798: mov	x22, #0
0xfffffff00868979c: add	x23, x28, #64                   ; =64
0xfffffff0086897a0: add	x25, x28, #48                   ; =48
0xfffffff0086897a4: mov	w21, #-1001
0xfffffff0086897a8: mov	w8, #1
0xfffffff0086897ac: mov	w26, #39696
0xfffffff0086897b0: mov	w27, #8576
0xfffffff0086897b4: mov	w20, #9432
0xfffffff0086897b8: mov	x24, x8
0xfffffff0086897bc: ldr	x0, [x23, x22, lsl #3]
0xfffffff0086897c0: cbz	x0, #84 ; -> 0xfffffff008689814 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x17c
0xfffffff0086897c4: mov	x19, x28
0xfffffff0086897c8: ldr	x8, [x28, #8]
0xfffffff0086897cc: ldr	w2, [x8, #8496]
0xfffffff0086897d0: ldr	x9, [x25, x22, lsl #3]
0xfffffff0086897d4: ldrsb	w3, [x9, #444]
0xfffffff0086897d8: add	x9, x8, x26
0xfffffff0086897dc: mul	x10, x22, x27
0xfffffff0086897e0: orr	x28, x10, #0x6
0xfffffff0086897e4: ldrsb	w4, [x9, x28]
0xfffffff0086897e8: ldr	w6, [x8, #620]
0xfffffff0086897ec: ldur	x9, [x29, #-88]
0xfffffff0086897f0: str	x9, [sp]
0xfffffff0086897f4: mov	w9, #8476
0xfffffff0086897f8: add	x1, x8, x9
0xfffffff0086897fc: add	x7, x8, x20
0xfffffff008689800: mov	x5, x22
0xfffffff008689804: bl	#701740 ; -> 0xfffffff008734d30 __ZN8HEVC_PPS11GenerateAllEPKsiiii14_E_AVE_EncModePK16_S_AVE_PSContextPS3_
0xfffffff008689808: mov	x21, x0
0xfffffff00868980c: cbnz	w0, #652 ; -> 0xfffffff008689a98 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x400
0xfffffff008689810: mov	x28, x19
0xfffffff008689814: mov	w8, #0
0xfffffff008689818: mov	w22, #1
0xfffffff00868981c: tbnz	w24, #0, #-100 ; -> 0xfffffff0086897b8 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x120
0xfffffff008689820: b	#404 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff008689824: mov	w0, #212
0xfffffff008689828: mov	w1, #4
0xfffffff00868982c: bl	#53328 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008689830: cbz	w0, #384 ; -> 0xfffffff0086899b0 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x318
0xfffffff008689834: mov	w0, #212
0xfffffff008689838: bl	#53388 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00868983c: mov	x22, x0
0xfffffff008689840: bl	#537612 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008689844: mov	x21, x0
0xfffffff008689848: mov	w0, #4
0xfffffff00868984c: bl	#53424 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008689850: ldr	x8, [x28]
0xfffffff008689854: cbz	w22, #264 ; -> 0xfffffff00868995c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x2c4
0xfffffff008689858: adrp	x9, #-20639744
0xfffffff00868985c: add	x9, x9, #1622                   ; =1622
0xfffffff008689860: stp	x8, xzr, [sp, #64]
0xfffffff008689864: stp	x9, x28, [sp, #48]
0xfffffff008689868: mov	w8, #536
0xfffffff00868986c: adrp	x9, #-20463616
0xfffffff008689870: add	x9, x9, #1652                   ; =1652
0xfffffff008689874: stp	x9, x8, [sp, #32]
0xfffffff008689878: adrp	x8, #-20459520
0xfffffff00868987c: add	x8, x8, #473                    ; =473
0xfffffff008689880: stp	x0, x8, [sp, #16]
0xfffffff008689884: mov	w8, #212
0xfffffff008689888: adrp	x0, #-20652032
0xfffffff00868988c: add	x0, x0, #2901                   ; =2901
0xfffffff008689890: stp	x21, x8, [sp]
0xfffffff008689894: bl	#731220 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689898: b	#280 ; -> 0xfffffff0086899b0 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x318
0xfffffff00868989c: mov	w21, #0
0xfffffff0086898a0: b	#276 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff0086898a4: ldr	x0, [x28, #48]
0xfffffff0086898a8: ldr	x8, [x28, #8]
0xfffffff0086898ac: mov	w9, #8476
0xfffffff0086898b0: ldr	w2, [x8, #8496]
0xfffffff0086898b4: ldr	w3, [x8, #11836]
0xfffffff0086898b8: add	x1, x8, x9
0xfffffff0086898bc: mov	x4, x19
0xfffffff0086898c0: bl	#511724 ; -> 0xfffffff0087067ac __ZN11AVE_AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext
0xfffffff0086898c4: mov	x21, x0
0xfffffff0086898c8: cbz	w0, #236 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff0086898cc: mov	w0, #212
0xfffffff0086898d0: mov	w1, #4
0xfffffff0086898d4: bl	#53160 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086898d8: cbz	w0, #220 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff0086898dc: mov	w0, #212
0xfffffff0086898e0: bl	#53220 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086898e4: mov	x23, x0
0xfffffff0086898e8: bl	#537444 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086898ec: mov	x22, x0
0xfffffff0086898f0: mov	w0, #4
0xfffffff0086898f4: bl	#53256 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086898f8: ldp	x8, x11, [x28]
0xfffffff0086898fc: mov	w9, #8476
0xfffffff008689900: add	x9, x11, x9
0xfffffff008689904: ldr	w10, [x11, #8496]
0xfffffff008689908: ldr	w11, [x11, #11836]
0xfffffff00868990c: cbz	w23, #576 ; -> 0xfffffff008689b4c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x4b4
0xfffffff008689910: stp	x19, x21, [sp, #96]
0xfffffff008689914: stp	x10, x11, [sp, #80]
0xfffffff008689918: adrp	x10, #-20647936
0xfffffff00868991c: add	x10, x10, #2322                 ; =2322
0xfffffff008689920: stp	x8, x9, [sp, #64]
0xfffffff008689924: stp	x10, x28, [sp, #48]
0xfffffff008689928: mov	w8, #546
0xfffffff00868992c: adrp	x9, #-20463616
0xfffffff008689930: add	x9, x9, #1652                   ; =1652
0xfffffff008689934: stp	x9, x8, [sp, #32]
0xfffffff008689938: adrp	x8, #-20459520
0xfffffff00868993c: add	x8, x8, #473                    ; =473
0xfffffff008689940: stp	x0, x8, [sp, #16]
0xfffffff008689944: mov	w8, #212
0xfffffff008689948: adrp	x0, #-20463616
0xfffffff00868994c: add	x0, x0, #1664                   ; =1664
0xfffffff008689950: stp	x22, x8, [sp]
0xfffffff008689954: bl	#731028 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689958: b	#92 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff00868995c: stp	x8, xzr, [sp, #64]
0xfffffff008689960: adrp	x8, #-20639744
0xfffffff008689964: add	x8, x8, #1622                   ; =1622
0xfffffff008689968: stp	x8, x28, [sp, #48]
0xfffffff00868996c: mov	w8, #536
0xfffffff008689970: adrp	x9, #-20463616
0xfffffff008689974: add	x9, x9, #1652                   ; =1652
0xfffffff008689978: stp	x9, x8, [sp, #32]
0xfffffff00868997c: adrp	x8, #-20459520
0xfffffff008689980: add	x8, x8, #473                    ; =473
0xfffffff008689984: stp	x0, x8, [sp, #16]
0xfffffff008689988: mov	w8, #212
0xfffffff00868998c: stp	x21, x8, [sp]
0xfffffff008689990: adrp	x0, #-20963328
0xfffffff008689994: add	x0, x0, #2064                   ; =2064
0xfffffff008689998: adrp	x1, #-8749056
0xfffffff00868999c: ldr	x1, [x1, #1024]
0xfffffff0086899a0: adrp	x3, #-20115456
0xfffffff0086899a4: add	x3, x3, #746                    ; =746
0xfffffff0086899a8: mov	w2, #0
0xfffffff0086899ac: bl	#730716 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086899b0: mov	w21, #-1001
0xfffffff0086899b4: mov	w0, #212
0xfffffff0086899b8: mov	w1, #7
0xfffffff0086899bc: bl	#52928 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086899c0: cbz	w0, #180 ; -> 0xfffffff008689a74 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x3dc
0xfffffff0086899c4: mov	w0, #212
0xfffffff0086899c8: bl	#52988 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086899cc: mov	x23, x0
0xfffffff0086899d0: bl	#537212 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086899d4: mov	x22, x0
0xfffffff0086899d8: mov	w0, #7
0xfffffff0086899dc: bl	#53024 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086899e0: ldr	x8, [x28]
0xfffffff0086899e4: mov	x9, x21
0xfffffff0086899e8: cbz	w23, #64 ; -> 0xfffffff008689a28 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x390
0xfffffff0086899ec: str	x9, [sp, #64]
0xfffffff0086899f0: ldur	x9, [x29, #-88]
0xfffffff0086899f4: stp	x8, x9, [sp, #48]
0xfffffff0086899f8: adrp	x8, #-20463616
0xfffffff0086899fc: add	x8, x8, #1652                   ; =1652
0xfffffff008689a00: stp	x8, x28, [sp, #32]
0xfffffff008689a04: adrp	x8, #-20459520
0xfffffff008689a08: add	x8, x8, #473                    ; =473
0xfffffff008689a0c: stp	x0, x8, [sp, #16]
0xfffffff008689a10: mov	w8, #212
0xfffffff008689a14: adrp	x0, #-20623360
0xfffffff008689a18: add	x0, x0, #2437                   ; =2437
0xfffffff008689a1c: stp	x22, x8, [sp]
0xfffffff008689a20: bl	#730824 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689a24: b	#80 ; -> 0xfffffff008689a74 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x3dc
0xfffffff008689a28: str	x9, [sp, #64]
0xfffffff008689a2c: ldur	x9, [x29, #-88]
0xfffffff008689a30: stp	x8, x9, [sp, #48]
0xfffffff008689a34: adrp	x8, #-20463616
0xfffffff008689a38: add	x8, x8, #1652                   ; =1652
0xfffffff008689a3c: stp	x8, x28, [sp, #32]
0xfffffff008689a40: adrp	x8, #-20459520
0xfffffff008689a44: add	x8, x8, #473                    ; =473
0xfffffff008689a48: stp	x0, x8, [sp, #16]
0xfffffff008689a4c: mov	w8, #212
0xfffffff008689a50: stp	x22, x8, [sp]
0xfffffff008689a54: adrp	x0, #-20963328
0xfffffff008689a58: add	x0, x0, #2064                   ; =2064
0xfffffff008689a5c: adrp	x1, #-8749056
0xfffffff008689a60: ldr	x1, [x1, #1024]
0xfffffff008689a64: adrp	x3, #-20115456
0xfffffff008689a68: add	x3, x3, #968                    ; =968
0xfffffff008689a6c: mov	w2, #0
0xfffffff008689a70: bl	#730520 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689a74: mov	x0, x21
0xfffffff008689a78: ldp	x29, x30, [sp, #224]
0xfffffff008689a7c: ldp	x20, x19, [sp, #208]
0xfffffff008689a80: ldp	x22, x21, [sp, #192]
0xfffffff008689a84: ldp	x24, x23, [sp, #176]
0xfffffff008689a88: ldp	x26, x25, [sp, #160]
0xfffffff008689a8c: ldp	x28, x27, [sp, #144]
0xfffffff008689a90: add	sp, sp, #240                    ; =240
0xfffffff008689a94: retab
0xfffffff008689a98: mov	w0, #212
0xfffffff008689a9c: mov	w1, #4
0xfffffff008689aa0: bl	#52700 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008689aa4: cbz	w0, #368 ; -> 0xfffffff008689c14 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x57c
0xfffffff008689aa8: mov	w0, #212
0xfffffff008689aac: bl	#52760 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008689ab0: mov	x24, x0
0xfffffff008689ab4: bl	#536984 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008689ab8: mov	x23, x0
0xfffffff008689abc: mov	w0, #4
0xfffffff008689ac0: bl	#52796 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008689ac4: ldp	x8, x13, [x19]
0xfffffff008689ac8: mov	w9, #8476
0xfffffff008689acc: add	x9, x13, x9
0xfffffff008689ad0: ldr	w10, [x13, #8496]
0xfffffff008689ad4: ldr	x11, [x25, x22, lsl #3]
0xfffffff008689ad8: ldrsb	w11, [x11, #444]
0xfffffff008689adc: mov	w12, #39696
0xfffffff008689ae0: add	x12, x13, x12
0xfffffff008689ae4: ldrsb	w12, [x12, x28]
0xfffffff008689ae8: ldr	w13, [x13, #620]
0xfffffff008689aec: ldur	x15, [x29, #-88]
0xfffffff008689af0: mov	x14, x21
0xfffffff008689af4: cbz	w24, #188 ; -> 0xfffffff008689bb0 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x518
0xfffffff008689af8: stp	x15, x14, [sp, #120]
0xfffffff008689afc: stp	x22, x13, [sp, #104]
0xfffffff008689b00: stp	x11, x12, [sp, #88]
0xfffffff008689b04: stp	x9, x10, [sp, #72]
0xfffffff008689b08: adrp	x10, #-20647936
0xfffffff008689b0c: add	x10, x10, #2322                 ; =2322
0xfffffff008689b10: stp	x19, x8, [sp, #56]
0xfffffff008689b14: mov	w8, #568
0xfffffff008689b18: adrp	x9, #-20463616
0xfffffff008689b1c: add	x9, x9, #1652                   ; =1652
0xfffffff008689b20: stp	x8, x10, [sp, #40]
0xfffffff008689b24: adrp	x8, #-20459520
0xfffffff008689b28: add	x8, x8, #473                    ; =473
0xfffffff008689b2c: stp	x8, x9, [sp, #24]
0xfffffff008689b30: str	x0, [sp, #16]
0xfffffff008689b34: mov	w8, #212
0xfffffff008689b38: adrp	x0, #-20463616
0xfffffff008689b3c: add	x0, x0, #1742                   ; =1742
0xfffffff008689b40: stp	x23, x8, [sp]
0xfffffff008689b44: bl	#730532 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008689b48: b	#204 ; -> 0xfffffff008689c14 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x57c
0xfffffff008689b4c: mov	x12, x21
0xfffffff008689b50: stp	x19, x12, [sp, #96]
0xfffffff008689b54: stp	x10, x11, [sp, #80]
0xfffffff008689b58: stp	x8, x9, [sp, #64]
0xfffffff008689b5c: adrp	x8, #-20647936
0xfffffff008689b60: add	x8, x8, #2322                   ; =2322
0xfffffff008689b64: stp	x8, x28, [sp, #48]
0xfffffff008689b68: mov	w8, #546
0xfffffff008689b6c: adrp	x9, #-20463616
0xfffffff008689b70: add	x9, x9, #1652                   ; =1652
0xfffffff008689b74: stp	x9, x8, [sp, #32]
0xfffffff008689b78: adrp	x8, #-20459520
0xfffffff008689b7c: add	x8, x8, #473                    ; =473
0xfffffff008689b80: stp	x0, x8, [sp, #16]
0xfffffff008689b84: mov	w8, #212
0xfffffff008689b88: adrp	x3, #-20115456
0xfffffff008689b8c: add	x3, x3, #805                    ; =805
0xfffffff008689b90: stp	x22, x8, [sp]
0xfffffff008689b94: adrp	x0, #-20963328
0xfffffff008689b98: add	x0, x0, #2064                   ; =2064
0xfffffff008689b9c: adrp	x1, #-8749056
0xfffffff008689ba0: ldr	x1, [x1, #1024]
0xfffffff008689ba4: mov	w2, #0
0xfffffff008689ba8: bl	#730208 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689bac: b	#-504 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff008689bb0: stp	x15, x14, [sp, #120]
0xfffffff008689bb4: stp	x22, x13, [sp, #104]
0xfffffff008689bb8: stp	x11, x12, [sp, #88]
0xfffffff008689bbc: stp	x9, x10, [sp, #72]
0xfffffff008689bc0: stp	x19, x8, [sp, #56]
0xfffffff008689bc4: adrp	x8, #-20647936
0xfffffff008689bc8: add	x10, x8, #2322                  ; =2322
0xfffffff008689bcc: mov	w8, #568
0xfffffff008689bd0: adrp	x9, #-20463616
0xfffffff008689bd4: add	x9, x9, #1652                   ; =1652
0xfffffff008689bd8: stp	x8, x10, [sp, #40]
0xfffffff008689bdc: adrp	x8, #-20459520
0xfffffff008689be0: add	x8, x8, #473                    ; =473
0xfffffff008689be4: stp	x8, x9, [sp, #24]
0xfffffff008689be8: mov	w8, #212
0xfffffff008689bec: adrp	x3, #-20115456
0xfffffff008689bf0: add	x3, x3, #882                    ; =882
0xfffffff008689bf4: stp	x8, x0, [sp, #8]
0xfffffff008689bf8: str	x23, [sp]
0xfffffff008689bfc: adrp	x0, #-20963328
0xfffffff008689c00: add	x0, x0, #2064                   ; =2064
0xfffffff008689c04: adrp	x1, #-8749056
0xfffffff008689c08: ldr	x1, [x1, #1024]
0xfffffff008689c0c: mov	w2, #0
0xfffffff008689c10: bl	#730104 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008689c14: mov	x28, x19
0xfffffff008689c18: b	#-612 ; -> 0xfffffff0086899b4 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x31c
0xfffffff008689c1c: hint	#34
0xfffffff008689c20: pacibsp
0xfffffff008689c24: stp	x20, x19, [sp, #-32]!
0xfffffff008689c28: stp	x29, x30, [sp, #16]
0xfffffff008689c2c: add	x29, sp, #16                    ; =16
0xfffffff008689c30: ldr	x8, [x0, #8]
0xfffffff008689c34: ldr	w9, [x8, #620]
0xfffffff008689c38: cmp	w9, #2                          ; =2
0xfffffff008689c3c: b.ne	#44 ; -> 0xfffffff008689c68 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x5d0
0xfffffff008689c40: mov	x19, x0
0xfffffff008689c44: ldr	x0, [x8, #1512]
0xfffffff008689c48: bl	#-1127308 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff008689c4c: cmp	w0, #1                          ; =1
0xfffffff008689c50: b.ne	#24 ; -> 0xfffffff008689c68 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x5d0
0xfffffff008689c54: ldr	x8, [x19, #8]
0xfffffff008689c58: ldr	w8, [x8, #7076]
0xfffffff008689c5c: cmp	w8, #1                          ; =1
0xfffffff008689c60: csetm	w0, ne
0xfffffff008689c64: b	#8 ; -> 0xfffffff008689c6c __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x5d4
0xfffffff008689c68: mov	w0, #-1
0xfffffff008689c6c: ldp	x29, x30, [sp, #16]
0xfffffff008689c70: ldp	x20, x19, [sp], #32
0xfffffff008689c74: retab
0xfffffff008689c78: hint	#34
0xfffffff008689c7c: pacibsp
0xfffffff008689c80: stp	x20, x19, [sp, #-32]!
0xfffffff008689c84: stp	x29, x30, [sp, #16]
0xfffffff008689c88: add	x29, sp, #16                    ; =16
0xfffffff008689c8c: mov	x19, x1
0xfffffff008689c90: ldr	x8, [x0, #8]
0xfffffff008689c94: ldr	w9, [x8, #620]
0xfffffff008689c98: cmp	w9, #2                          ; =2
0xfffffff008689c9c: b.ne	#48 ; -> 0xfffffff008689ccc __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x634
0xfffffff008689ca0: mov	x20, x0
0xfffffff008689ca4: ldr	x0, [x8, #1512]
0xfffffff008689ca8: bl	#-1127404 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff008689cac: ldr	x8, [x20, #8]
0xfffffff008689cb0: cmp	w0, #1                          ; =1
0xfffffff008689cb4: b.ne	#24 ; -> 0xfffffff008689ccc __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x634
0xfffffff008689cb8: ldr	w9, [x8, #7076]
0xfffffff008689cbc: cmp	w9, #1                          ; =1
0xfffffff008689cc0: b.ne	#12 ; -> 0xfffffff008689ccc __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x634
0xfffffff008689cc4: mov	w0, #0
0xfffffff008689cc8: b	#60 ; -> 0xfffffff008689d04 __ZN9AVE_PSGen11GeneratePPSEP16_S_AVE_PSContext+0x66c
0xfffffff008689ccc: mov	w9, #25128
0xfffffff008689cd0: add	x8, x8, x9
0xfffffff008689cd4: mov	w9, #7284
0xfffffff008689cd8: smull	x9, w19, w9
0xfffffff008689cdc: add	x9, x9, #444                    ; =444
0xfffffff008689ce0: cmp	x9, w9, sxtw
0xfffffff008689ce4: add	x10, x8, w9, sxtw
0xfffffff008689ce8: add	x16, x8, x9
0xfffffff008689cec: movk	x16, #11181, lsl #48
0xfffffff008689cf0: csel	x10, x10, x16, eq
0xfffffff008689cf4: ldrb	w8, [x10]
0xfffffff008689cf8: cmp	w8, #0                          ; =0
0xfffffff008689cfc: csinv	w8, w8, wzr, ne
0xfffffff008689d00: sxtb	w0, w8
0xfffffff008689d04: ldp	x29, x30, [sp, #16]
0xfffffff008689d08: ldp	x20, x19, [sp], #32
0xfffffff008689d0c: retab
