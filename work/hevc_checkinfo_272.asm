0xfffffff00860e114: hint	#34
0xfffffff00860e118: pacibsp
0xfffffff00860e11c: sub	sp, sp, #224                    ; =224
0xfffffff00860e120: stp	x28, x27, [sp, #128]
0xfffffff00860e124: stp	x26, x25, [sp, #144]
0xfffffff00860e128: stp	x24, x23, [sp, #160]
0xfffffff00860e12c: stp	x22, x21, [sp, #176]
0xfffffff00860e130: stp	x20, x19, [sp, #192]
0xfffffff00860e134: stp	x29, x30, [sp, #208]
0xfffffff00860e138: add	x29, sp, #208                   ; =208
0xfffffff00860e13c: mov	x20, x1
0xfffffff00860e140: mov	x19, x0
0xfffffff00860e144: ldr	w8, [x1, #100]
0xfffffff00860e148: sub	w8, w8, #1                      ; =1
0xfffffff00860e14c: cmp	w8, #2                          ; =2
0xfffffff00860e150: b.hs	#148 ; -> 0xfffffff00860e1e4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xd0
0xfffffff00860e154: ldr	w8, [x20, #104]
0xfffffff00860e158: sub	w8, w8, #1                      ; =1
0xfffffff00860e15c: cmp	w8, #1                          ; =1
0xfffffff00860e160: b.hi	#240 ; -> 0xfffffff00860e250 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x13c
0xfffffff00860e164: mov	x24, #0
0xfffffff00860e168: add	x8, x20, #18, lsl #12           ; =73728
0xfffffff00860e16c: add	x9, x8, #1836                   ; =1836
0xfffffff00860e170: mov	w8, #51968
0xfffffff00860e174: add	x8, x20, x8
0xfffffff00860e178: stp	x9, x8, [sp, #96]
0xfffffff00860e17c: mov	w8, #17095
0xfffffff00860e180: add	x8, x20, x8
0xfffffff00860e184: stur	x8, [x29, #-88]
0xfffffff00860e188: mov	w8, #12992
0xfffffff00860e18c: add	x8, x20, x8
0xfffffff00860e190: stur	x8, [x29, #-96]
0xfffffff00860e194: ldp	w22, w23, [x20, #60]
0xfffffff00860e198: mov	w8, #17232
0xfffffff00860e19c: add	x26, x20, x8
0xfffffff00860e1a0: mov	w28, #7284
0xfffffff00860e1a4: mov	x27, #448
0xfffffff00860e1a8: madd	x25, x24, x28, x27
0xfffffff00860e1ac: ldr	w0, [x26, x25]
0xfffffff00860e1b0: bl	#1328120 ; -> 0xfffffff0087525a8 __Z25AVE_Prop_PFCfg_LRME_PrintP22_S_AVE_Prop_PFCfg_LRMEjiPKci+0xacc
0xfffffff00860e1b4: cbnz	w0, #272 ; -> 0xfffffff00860e2c4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1b0
0xfffffff00860e1b8: add	x24, x24, #1                    ; =1
0xfffffff00860e1bc: ldrsw	x8, [x20, #104]
0xfffffff00860e1c0: cmp	x24, x8
0xfffffff00860e1c4: b.lt	#-28 ; -> 0xfffffff00860e1a8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x94
0xfffffff00860e1c8: ldr	w8, [x20, #1272]
0xfffffff00860e1cc: cmp	w8, #1                          ; =1
0xfffffff00860e1d0: b.ne	#552 ; -> 0xfffffff00860e3f8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2e4
0xfffffff00860e1d4: ldr	w8, [x20, #100]
0xfffffff00860e1d8: cmp	w8, #1                          ; =1
0xfffffff00860e1dc: cset	w5, ne
0xfffffff00860e1e0: b	#540 ; -> 0xfffffff00860e3fc __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2e8
0xfffffff00860e1e4: mov	w0, #116
0xfffffff00860e1e8: mov	w1, #4
0xfffffff00860e1ec: bl	#775932 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e1f0: cbz	w0, #480 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e1f4: mov	w0, #116
0xfffffff00860e1f8: bl	#775992 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e1fc: mov	x22, x0
0xfffffff00860e200: bl	#1261480 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e204: mov	x21, x0
0xfffffff00860e208: mov	w0, #4
0xfffffff00860e20c: bl	#776028 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e210: ldr	w8, [x20, #100]
0xfffffff00860e214: mov	w9, #2
0xfffffff00860e218: cbz	w22, #284 ; -> 0xfffffff00860e334 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x220
0xfffffff00860e21c: stp	xzr, x9, [sp, #64]
0xfffffff00860e220: stp	x19, x8, [sp, #48]
0xfffffff00860e224: adrp	x8, #-20037632
0xfffffff00860e228: add	x8, x8, #3853                   ; =3853
0xfffffff00860e22c: mov	w9, #608
0xfffffff00860e230: stp	x9, x8, [sp, #32]
0xfffffff00860e234: adrp	x8, #-20033536
0xfffffff00860e238: add	x8, x8, #1079                   ; =1079
0xfffffff00860e23c: stp	x0, x8, [sp, #16]
0xfffffff00860e240: mov	w8, #116
0xfffffff00860e244: adrp	x0, #-20037632
0xfffffff00860e248: add	x0, x0, #3764                   ; =3764
0xfffffff00860e24c: b	#108 ; -> 0xfffffff00860e2b8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00860e250: mov	w0, #116
0xfffffff00860e254: mov	w1, #4
0xfffffff00860e258: bl	#775824 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e25c: cbz	w0, #372 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e260: mov	w0, #116
0xfffffff00860e264: bl	#775884 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e268: mov	x22, x0
0xfffffff00860e26c: bl	#1261372 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e270: mov	x21, x0
0xfffffff00860e274: mov	w0, #4
0xfffffff00860e278: bl	#775920 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e27c: ldr	w8, [x20, #104]
0xfffffff00860e280: mov	w9, #2
0xfffffff00860e284: cbz	w22, #256 ; -> 0xfffffff00860e384 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x270
0xfffffff00860e288: stp	xzr, x9, [sp, #64]
0xfffffff00860e28c: stp	x19, x8, [sp, #48]
0xfffffff00860e290: adrp	x8, #-20037632
0xfffffff00860e294: add	x8, x8, #4039                   ; =4039
0xfffffff00860e298: mov	w9, #613
0xfffffff00860e29c: stp	x9, x8, [sp, #32]
0xfffffff00860e2a0: adrp	x8, #-20033536
0xfffffff00860e2a4: add	x8, x8, #1079                   ; =1079
0xfffffff00860e2a8: stp	x0, x8, [sp, #16]
0xfffffff00860e2ac: mov	w8, #116
0xfffffff00860e2b0: adrp	x0, #-20037632
0xfffffff00860e2b4: add	x0, x0, #3967                   ; =3967
0xfffffff00860e2b8: stp	x21, x8, [sp]
0xfffffff00860e2bc: bl	#1455004 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00860e2c0: b	#272 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e2c4: mov	x21, x0
0xfffffff00860e2c8: mov	w0, #116
0xfffffff00860e2cc: mov	w1, #4
0xfffffff00860e2d0: bl	#775704 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e2d4: cbz	w0, #256 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e2d8: mov	w0, #116
0xfffffff00860e2dc: bl	#775764 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e2e0: mov	x22, x0
0xfffffff00860e2e4: bl	#1261252 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e2e8: mov	x20, x0
0xfffffff00860e2ec: mov	w0, #4
0xfffffff00860e2f0: bl	#775800 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e2f4: ldr	w8, [x26, x25]
0xfffffff00860e2f8: cbz	w22, #720 ; -> 0xfffffff00860e5c8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x4b4
0xfffffff00860e2fc: stp	x24, x8, [sp, #56]
0xfffffff00860e300: adrp	x8, #-20123648
0xfffffff00860e304: add	x8, x8, #1442                   ; =1442
0xfffffff00860e308: mov	w9, #620
0xfffffff00860e30c: stp	x8, x19, [sp, #40]
0xfffffff00860e310: adrp	x8, #-20033536
0xfffffff00860e314: add	x8, x8, #1079                   ; =1079
0xfffffff00860e318: stp	x8, x9, [sp, #24]
0xfffffff00860e31c: str	x0, [sp, #16]
0xfffffff00860e320: mov	w8, #116
0xfffffff00860e324: adrp	x0, #-20033536
0xfffffff00860e328: add	x0, x0, #1098                   ; =1098
0xfffffff00860e32c: stp	x20, x8, [sp]
0xfffffff00860e330: b	#340 ; -> 0xfffffff00860e484 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x370
0xfffffff00860e334: stp	xzr, x9, [sp, #64]
0xfffffff00860e338: stp	x19, x8, [sp, #48]
0xfffffff00860e33c: adrp	x8, #-20037632
0xfffffff00860e340: add	x8, x8, #3853                   ; =3853
0xfffffff00860e344: mov	w9, #608
0xfffffff00860e348: stp	x9, x8, [sp, #32]
0xfffffff00860e34c: adrp	x8, #-20033536
0xfffffff00860e350: add	x8, x8, #1079                   ; =1079
0xfffffff00860e354: stp	x0, x8, [sp, #16]
0xfffffff00860e358: mov	w8, #116
0xfffffff00860e35c: stp	x21, x8, [sp]
0xfffffff00860e360: adrp	x0, #-20439040
0xfffffff00860e364: add	x0, x0, #1232                   ; =1232
0xfffffff00860e368: adrp	x1, #-8179712
0xfffffff00860e36c: ldr	x1, [x1, #3800]
0xfffffff00860e370: adrp	x3, #-19730432
0xfffffff00860e374: add	x3, x3, #1749                   ; =1749
0xfffffff00860e378: mov	w2, #0
0xfffffff00860e37c: bl	#1454588 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e380: b	#80 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e384: stp	xzr, x9, [sp, #64]
0xfffffff00860e388: stp	x19, x8, [sp, #48]
0xfffffff00860e38c: adrp	x8, #-20037632
0xfffffff00860e390: add	x8, x8, #4039                   ; =4039
0xfffffff00860e394: mov	w9, #613
0xfffffff00860e398: stp	x9, x8, [sp, #32]
0xfffffff00860e39c: adrp	x8, #-20033536
0xfffffff00860e3a0: add	x8, x8, #1079                   ; =1079
0xfffffff00860e3a4: stp	x0, x8, [sp, #16]
0xfffffff00860e3a8: mov	w8, #116
0xfffffff00860e3ac: stp	x21, x8, [sp]
0xfffffff00860e3b0: adrp	x0, #-20439040
0xfffffff00860e3b4: add	x0, x0, #1232                   ; =1232
0xfffffff00860e3b8: adrp	x1, #-8179712
0xfffffff00860e3bc: ldr	x1, [x1, #3800]
0xfffffff00860e3c0: adrp	x3, #-19730432
0xfffffff00860e3c4: add	x3, x3, #1819                   ; =1819
0xfffffff00860e3c8: mov	w2, #0
0xfffffff00860e3cc: bl	#1454508 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e3d0: mov	w21, #-1001
0xfffffff00860e3d4: mov	x0, x21
0xfffffff00860e3d8: ldp	x29, x30, [sp, #208]
0xfffffff00860e3dc: ldp	x20, x19, [sp, #192]
0xfffffff00860e3e0: ldp	x22, x21, [sp, #176]
0xfffffff00860e3e4: ldp	x24, x23, [sp, #160]
0xfffffff00860e3e8: ldp	x26, x25, [sp, #144]
0xfffffff00860e3ec: ldp	x28, x27, [sp, #128]
0xfffffff00860e3f0: add	sp, sp, #224                    ; =224
0xfffffff00860e3f4: retab
0xfffffff00860e3f8: mov	w5, #1
0xfffffff00860e3fc: mov	x0, x19
0xfffffff00860e400: mov	w1, #1
0xfffffff00860e404: mov	w2, #2
0xfffffff00860e408: mov	x3, x22
0xfffffff00860e40c: mov	x4, x23
0xfffffff00860e410: bl	#94172 ; -> 0xfffffff0086253ec __Z17AVE_CmdList_PrintP13_S_AVE_DLListjjiPKc+0x38c
0xfffffff00860e414: cbz	w0, #120 ; -> 0xfffffff00860e48c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x378
0xfffffff00860e418: mov	x21, x0
0xfffffff00860e41c: mov	w0, #116
0xfffffff00860e420: mov	w1, #4
0xfffffff00860e424: bl	#775364 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e428: cbz	w0, #-84 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e42c: mov	w0, #116
0xfffffff00860e430: bl	#775424 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e434: mov	x25, x0
0xfffffff00860e438: bl	#1260912 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e43c: mov	x24, x0
0xfffffff00860e440: mov	w0, #4
0xfffffff00860e444: bl	#775460 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e448: ldr	w8, [x20, #1272]
0xfffffff00860e44c: cbz	w25, #460 ; -> 0xfffffff00860e618 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x504
0xfffffff00860e450: stp	x23, x8, [sp, #64]
0xfffffff00860e454: stp	x19, x22, [sp, #48]
0xfffffff00860e458: adrp	x8, #-20123648
0xfffffff00860e45c: add	x8, x8, #1442                   ; =1442
0xfffffff00860e460: mov	w9, #630
0xfffffff00860e464: stp	x9, x8, [sp, #32]
0xfffffff00860e468: adrp	x8, #-20033536
0xfffffff00860e46c: add	x8, x8, #1079                   ; =1079
0xfffffff00860e470: stp	x0, x8, [sp, #16]
0xfffffff00860e474: mov	w8, #116
0xfffffff00860e478: adrp	x0, #-20033536
0xfffffff00860e47c: add	x0, x0, #1162                   ; =1162
0xfffffff00860e480: stp	x24, x8, [sp]
0xfffffff00860e484: bl	#1454548 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00860e488: b	#-180 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e48c: ldr	w8, [x20, #104]
0xfffffff00860e490: cmp	w8, #1                          ; =1
0xfffffff00860e494: b.lt	#80 ; -> 0xfffffff00860e4e4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x3d0
0xfffffff00860e498: mov	x22, #0
0xfffffff00860e49c: mov	w9, #7284
0xfffffff00860e4a0: mov	x10, #452
0xfffffff00860e4a4: madd	x23, x22, x9, x10
0xfffffff00860e4a8: ldr	w11, [x26, x23]
0xfffffff00860e4ac: cbnz	w11, #444 ; -> 0xfffffff00860e668 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x554
0xfffffff00860e4b0: add	x22, x22, #1                    ; =1
0xfffffff00860e4b4: cmp	x8, x22
0xfffffff00860e4b8: b.ne	#-20 ; -> 0xfffffff00860e4a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x390
0xfffffff00860e4bc: mov	x22, #0
0xfffffff00860e4c0: mov	w9, #7284
0xfffffff00860e4c4: mov	x10, #500
0xfffffff00860e4c8: madd	x23, x22, x9, x10
0xfffffff00860e4cc: ldr	w11, [x26, x23]
0xfffffff00860e4d0: cmp	w11, #13                        ; =13
0xfffffff00860e4d4: b.hs	#616 ; -> 0xfffffff00860e73c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x628
0xfffffff00860e4d8: add	x22, x22, #1                    ; =1
0xfffffff00860e4dc: cmp	x8, x22
0xfffffff00860e4e0: b.ne	#-24 ; -> 0xfffffff00860e4c8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x3b4
0xfffffff00860e4e4: ldr	w8, [x20, #1296]
0xfffffff00860e4e8: sub	w8, w8, #1                      ; =1
0xfffffff00860e4ec: cmp	w8, #7                          ; =7
0xfffffff00860e4f0: b.hs	#480 ; -> 0xfffffff00860e6d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x5bc
0xfffffff00860e4f4: ldr	w8, [x20, #1896]
0xfffffff00860e4f8: cmp	w8, #8                          ; =8
0xfffffff00860e4fc: b.hs	#688 ; -> 0xfffffff00860e7ac __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x698
0xfffffff00860e500: ldr	w8, [x20, #6280]
0xfffffff00860e504: cmp	w8, #6                          ; =6
0xfffffff00860e508: b.hi	#784 ; -> 0xfffffff00860e818 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x704
0xfffffff00860e50c: ldr	w8, [x20, #10232]
0xfffffff00860e510: cmp	w8, #15                         ; =15
0xfffffff00860e514: b.hi	#772 ; -> 0xfffffff00860e818 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x704
0xfffffff00860e518: ldr	w8, [x20, #11280]
0xfffffff00860e51c: cmp	w8, #16                         ; =16
0xfffffff00860e520: b.hi	#760 ; -> 0xfffffff00860e818 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x704
0xfffffff00860e524: ldur	x8, [x29, #-88]
0xfffffff00860e528: ldrb	w8, [x8]
0xfffffff00860e52c: cmp	w8, #1                          ; =1
0xfffffff00860e530: b.hi	#744 ; -> 0xfffffff00860e818 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x704
0xfffffff00860e534: ldr	w8, [x20, #10228]
0xfffffff00860e538: cmp	w8, #63                         ; =63
0xfffffff00860e53c: b.hs	#732 ; -> 0xfffffff00860e818 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x704
0xfffffff00860e540: ldur	x22, [x29, #-96]
0xfffffff00860e544: ldrb	w8, [x22]
0xfffffff00860e548: cmp	w8, #65                         ; =65
0xfffffff00860e54c: b.hs	#1248 ; -> 0xfffffff00860ea2c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x918
0xfffffff00860e550: mov	w8, #6272
0xfffffff00860e554: add	x1, x20, x8
0xfffffff00860e558: mov	x0, x19
0xfffffff00860e55c: bl	#2476 ; -> 0xfffffff00860ef08 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS
0xfffffff00860e560: cbz	w0, #1336 ; -> 0xfffffff00860ea98 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x984
0xfffffff00860e564: mov	x21, x0
0xfffffff00860e568: mov	w0, #116
0xfffffff00860e56c: mov	w1, #4
0xfffffff00860e570: bl	#775032 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e574: cbz	w0, #-416 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e578: mov	w0, #116
0xfffffff00860e57c: bl	#775092 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e580: mov	x22, x0
0xfffffff00860e584: bl	#1260580 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e588: mov	x20, x0
0xfffffff00860e58c: mov	w0, #4
0xfffffff00860e590: bl	#775128 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e594: cbz	w22, #1680 ; -> 0xfffffff00860ec24 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb10
0xfffffff00860e598: adrp	x8, #-20123648
0xfffffff00860e59c: add	x8, x8, #1442                   ; =1442
0xfffffff00860e5a0: mov	w9, #701
0xfffffff00860e5a4: stp	x8, x19, [sp, #40]
0xfffffff00860e5a8: adrp	x8, #-20033536
0xfffffff00860e5ac: add	x8, x8, #1079                   ; =1079
0xfffffff00860e5b0: stp	x8, x9, [sp, #24]
0xfffffff00860e5b4: str	x0, [sp, #16]
0xfffffff00860e5b8: mov	w8, #116
0xfffffff00860e5bc: adrp	x0, #-20033536
0xfffffff00860e5c0: add	x0, x0, #2370                   ; =2370
0xfffffff00860e5c4: b	#-664 ; -> 0xfffffff00860e32c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x218
0xfffffff00860e5c8: stp	x24, x8, [sp, #56]
0xfffffff00860e5cc: adrp	x8, #-20123648
0xfffffff00860e5d0: add	x8, x8, #1442                   ; =1442
0xfffffff00860e5d4: mov	w9, #620
0xfffffff00860e5d8: stp	x8, x19, [sp, #40]
0xfffffff00860e5dc: adrp	x8, #-20033536
0xfffffff00860e5e0: add	x8, x8, #1079                   ; =1079
0xfffffff00860e5e4: stp	x8, x9, [sp, #24]
0xfffffff00860e5e8: mov	w8, #116
0xfffffff00860e5ec: stp	x8, x0, [sp, #8]
0xfffffff00860e5f0: str	x20, [sp]
0xfffffff00860e5f4: adrp	x0, #-20439040
0xfffffff00860e5f8: add	x0, x0, #1232                   ; =1232
0xfffffff00860e5fc: adrp	x1, #-8179712
0xfffffff00860e600: ldr	x1, [x1, #3800]
0xfffffff00860e604: adrp	x3, #-19730432
0xfffffff00860e608: add	x3, x3, #1890                   ; =1890
0xfffffff00860e60c: mov	w2, #0
0xfffffff00860e610: bl	#1453928 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e614: b	#-576 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e618: stp	x23, x8, [sp, #64]
0xfffffff00860e61c: stp	x19, x22, [sp, #48]
0xfffffff00860e620: adrp	x8, #-20123648
0xfffffff00860e624: add	x8, x8, #1442                   ; =1442
0xfffffff00860e628: mov	w9, #630
0xfffffff00860e62c: stp	x9, x8, [sp, #32]
0xfffffff00860e630: adrp	x8, #-20033536
0xfffffff00860e634: add	x8, x8, #1079                   ; =1079
0xfffffff00860e638: stp	x0, x8, [sp, #16]
0xfffffff00860e63c: mov	w8, #116
0xfffffff00860e640: stp	x24, x8, [sp]
0xfffffff00860e644: adrp	x0, #-20439040
0xfffffff00860e648: add	x0, x0, #1232                   ; =1232
0xfffffff00860e64c: adrp	x1, #-8179712
0xfffffff00860e650: ldr	x1, [x1, #3800]
0xfffffff00860e654: adrp	x3, #-19730432
0xfffffff00860e658: add	x3, x3, #1953                   ; =1953
0xfffffff00860e65c: mov	w2, #0
0xfffffff00860e660: bl	#1453848 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e664: b	#-656 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860e668: mov	w0, #116
0xfffffff00860e66c: mov	w1, #4
0xfffffff00860e670: bl	#774776 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e674: cbz	w0, #-676 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e678: mov	w0, #116
0xfffffff00860e67c: bl	#774836 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e680: mov	x21, x0
0xfffffff00860e684: bl	#1260324 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e688: mov	x20, x0
0xfffffff00860e68c: mov	w0, #4
0xfffffff00860e690: bl	#774872 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e694: ldr	w8, [x26, x23]
0xfffffff00860e698: cbz	w21, #512 ; -> 0xfffffff00860e898 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x784
0xfffffff00860e69c: stp	x22, x8, [sp, #56]
0xfffffff00860e6a0: adrp	x8, #-20033536
0xfffffff00860e6a4: add	x8, x8, #1311                   ; =1311
0xfffffff00860e6a8: mov	w9, #637
0xfffffff00860e6ac: stp	x8, x19, [sp, #40]
0xfffffff00860e6b0: adrp	x8, #-20033536
0xfffffff00860e6b4: add	x8, x8, #1079                   ; =1079
0xfffffff00860e6b8: stp	x8, x9, [sp, #24]
0xfffffff00860e6bc: str	x0, [sp, #16]
0xfffffff00860e6c0: mov	w8, #116
0xfffffff00860e6c4: adrp	x0, #-20033536
0xfffffff00860e6c8: add	x0, x0, #1234                   ; =1234
0xfffffff00860e6cc: b	#216 ; -> 0xfffffff00860e7a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x690
0xfffffff00860e6d0: mov	w0, #116
0xfffffff00860e6d4: mov	w1, #4
0xfffffff00860e6d8: bl	#774672 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e6dc: cbz	w0, #-780 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e6e0: mov	w0, #116
0xfffffff00860e6e4: bl	#774732 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e6e8: mov	x22, x0
0xfffffff00860e6ec: bl	#1260220 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e6f0: mov	x21, x0
0xfffffff00860e6f4: mov	w0, #4
0xfffffff00860e6f8: bl	#774768 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e6fc: ldr	w8, [x20, #1296]
0xfffffff00860e700: mov	w9, #7
0xfffffff00860e704: cbz	w22, #484 ; -> 0xfffffff00860e8e8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x7d4
0xfffffff00860e708: stp	x8, x9, [sp, #56]
0xfffffff00860e70c: adrp	x8, #-20033536
0xfffffff00860e710: add	x8, x8, #1599                   ; =1599
0xfffffff00860e714: mov	w9, #660
0xfffffff00860e718: stp	x8, x19, [sp, #40]
0xfffffff00860e71c: adrp	x8, #-20033536
0xfffffff00860e720: add	x8, x8, #1079                   ; =1079
0xfffffff00860e724: stp	x8, x9, [sp, #24]
0xfffffff00860e728: str	x0, [sp, #16]
0xfffffff00860e72c: mov	w8, #116
0xfffffff00860e730: adrp	x0, #-20033536
0xfffffff00860e734: add	x0, x0, #1526                   ; =1526
0xfffffff00860e738: b	#-1152 ; -> 0xfffffff00860e2b8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00860e73c: mov	w0, #116
0xfffffff00860e740: mov	w1, #4
0xfffffff00860e744: bl	#774564 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e748: cbz	w0, #-888 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e74c: mov	w0, #116
0xfffffff00860e750: bl	#774624 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e754: mov	x21, x0
0xfffffff00860e758: bl	#1260112 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e75c: mov	x20, x0
0xfffffff00860e760: mov	w0, #4
0xfffffff00860e764: bl	#774660 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e768: ldr	w8, [x26, x23]
0xfffffff00860e76c: mov	w9, #12
0xfffffff00860e770: cbz	w21, #456 ; -> 0xfffffff00860e938 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x824
0xfffffff00860e774: stp	x8, x9, [sp, #64]
0xfffffff00860e778: stp	x19, x22, [sp, #48]
0xfffffff00860e77c: adrp	x8, #-20033536
0xfffffff00860e780: add	x8, x8, #1465                   ; =1465
0xfffffff00860e784: mov	w9, #649
0xfffffff00860e788: stp	x9, x8, [sp, #32]
0xfffffff00860e78c: adrp	x8, #-20033536
0xfffffff00860e790: add	x8, x8, #1079                   ; =1079
0xfffffff00860e794: stp	x0, x8, [sp, #16]
0xfffffff00860e798: mov	w8, #116
0xfffffff00860e79c: adrp	x0, #-20033536
0xfffffff00860e7a0: add	x0, x0, #1364                   ; =1364
0xfffffff00860e7a4: stp	x20, x8, [sp]
0xfffffff00860e7a8: b	#-1260 ; -> 0xfffffff00860e2bc __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a8
0xfffffff00860e7ac: mov	w0, #116
0xfffffff00860e7b0: mov	w1, #4
0xfffffff00860e7b4: bl	#774452 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e7b8: cbz	w0, #-1000 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e7bc: mov	w0, #116
0xfffffff00860e7c0: bl	#774512 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e7c4: mov	x22, x0
0xfffffff00860e7c8: bl	#1260000 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e7cc: mov	x21, x0
0xfffffff00860e7d0: mov	w0, #4
0xfffffff00860e7d4: bl	#774548 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e7d8: ldr	w8, [x20, #1896]
0xfffffff00860e7dc: mov	w9, #7
0xfffffff00860e7e0: cbz	w22, #424 ; -> 0xfffffff00860e988 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x874
0xfffffff00860e7e4: stp	x8, x9, [sp, #56]
0xfffffff00860e7e8: adrp	x8, #-20033536
0xfffffff00860e7ec: add	x8, x8, #1813                   ; =1813
0xfffffff00860e7f0: mov	w9, #671
0xfffffff00860e7f4: stp	x8, x19, [sp, #40]
0xfffffff00860e7f8: adrp	x8, #-20033536
0xfffffff00860e7fc: add	x8, x8, #1079                   ; =1079
0xfffffff00860e800: stp	x8, x9, [sp, #24]
0xfffffff00860e804: str	x0, [sp, #16]
0xfffffff00860e808: mov	w8, #116
0xfffffff00860e80c: adrp	x0, #-20033536
0xfffffff00860e810: add	x0, x0, #1727                   ; =1727
0xfffffff00860e814: b	#-1372 ; -> 0xfffffff00860e2b8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00860e818: mov	w0, #116
0xfffffff00860e81c: mov	w1, #4
0xfffffff00860e820: bl	#774344 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860e824: cbz	w0, #-1108 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e828: mov	w0, #116
0xfffffff00860e82c: bl	#774404 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860e830: mov	x22, x0
0xfffffff00860e834: bl	#1259892 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860e838: mov	x21, x0
0xfffffff00860e83c: mov	w0, #4
0xfffffff00860e840: bl	#774440 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860e844: ldr	w8, [x20, #6280]
0xfffffff00860e848: ldr	w9, [x20, #10232]
0xfffffff00860e84c: ldr	w10, [x20, #11280]
0xfffffff00860e850: ldur	x11, [x29, #-88]
0xfffffff00860e854: ldrb	w11, [x11]
0xfffffff00860e858: ldr	w12, [x20, #10228]
0xfffffff00860e85c: cbz	w22, #380 ; -> 0xfffffff00860e9d8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x8c4
0xfffffff00860e860: stp	x11, x12, [sp, #80]
0xfffffff00860e864: stp	x9, x10, [sp, #64]
0xfffffff00860e868: stp	x19, x8, [sp, #48]
0xfffffff00860e86c: adrp	x8, #-20033536
0xfffffff00860e870: add	x8, x8, #1995                   ; =1995
0xfffffff00860e874: mov	w9, #688
0xfffffff00860e878: stp	x9, x8, [sp, #32]
0xfffffff00860e87c: adrp	x8, #-20033536
0xfffffff00860e880: add	x8, x8, #1079                   ; =1079
0xfffffff00860e884: stp	x0, x8, [sp, #16]
0xfffffff00860e888: mov	w8, #116
0xfffffff00860e88c: adrp	x0, #-20033536
0xfffffff00860e890: add	x0, x0, #1918                   ; =1918
0xfffffff00860e894: b	#-1500 ; -> 0xfffffff00860e2b8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00860e898: stp	x22, x8, [sp, #56]
0xfffffff00860e89c: adrp	x8, #-20033536
0xfffffff00860e8a0: add	x8, x8, #1311                   ; =1311
0xfffffff00860e8a4: mov	w9, #637
0xfffffff00860e8a8: stp	x8, x19, [sp, #40]
0xfffffff00860e8ac: adrp	x8, #-20033536
0xfffffff00860e8b0: add	x8, x8, #1079                   ; =1079
0xfffffff00860e8b4: stp	x8, x9, [sp, #24]
0xfffffff00860e8b8: mov	w8, #116
0xfffffff00860e8bc: stp	x8, x0, [sp, #8]
0xfffffff00860e8c0: str	x20, [sp]
0xfffffff00860e8c4: adrp	x0, #-20439040
0xfffffff00860e8c8: add	x0, x0, #1232                   ; =1232
0xfffffff00860e8cc: adrp	x1, #-8179712
0xfffffff00860e8d0: ldr	x1, [x1, #3800]
0xfffffff00860e8d4: adrp	x3, #-19730432
0xfffffff00860e8d8: add	x3, x3, #2024                   ; =2024
0xfffffff00860e8dc: mov	w2, #0
0xfffffff00860e8e0: bl	#1453208 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e8e4: b	#-1300 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e8e8: stp	x8, x9, [sp, #56]
0xfffffff00860e8ec: adrp	x8, #-20033536
0xfffffff00860e8f0: add	x8, x8, #1599                   ; =1599
0xfffffff00860e8f4: mov	w9, #660
0xfffffff00860e8f8: stp	x8, x19, [sp, #40]
0xfffffff00860e8fc: adrp	x8, #-20033536
0xfffffff00860e900: add	x8, x8, #1079                   ; =1079
0xfffffff00860e904: stp	x8, x9, [sp, #24]
0xfffffff00860e908: mov	w8, #116
0xfffffff00860e90c: stp	x8, x0, [sp, #8]
0xfffffff00860e910: str	x21, [sp]
0xfffffff00860e914: adrp	x0, #-20439040
0xfffffff00860e918: add	x0, x0, #1232                   ; =1232
0xfffffff00860e91c: adrp	x1, #-8179712
0xfffffff00860e920: ldr	x1, [x1, #3800]
0xfffffff00860e924: adrp	x3, #-19730432
0xfffffff00860e928: add	x3, x3, #2200                   ; =2200
0xfffffff00860e92c: mov	w2, #0
0xfffffff00860e930: bl	#1453128 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e934: b	#-1380 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e938: stp	x8, x9, [sp, #64]
0xfffffff00860e93c: stp	x19, x22, [sp, #48]
0xfffffff00860e940: adrp	x8, #-20033536
0xfffffff00860e944: add	x8, x8, #1465                   ; =1465
0xfffffff00860e948: mov	w9, #649
0xfffffff00860e94c: stp	x9, x8, [sp, #32]
0xfffffff00860e950: adrp	x8, #-20033536
0xfffffff00860e954: add	x8, x8, #1079                   ; =1079
0xfffffff00860e958: stp	x0, x8, [sp, #16]
0xfffffff00860e95c: mov	w8, #116
0xfffffff00860e960: stp	x20, x8, [sp]
0xfffffff00860e964: adrp	x0, #-20439040
0xfffffff00860e968: add	x0, x0, #1232                   ; =1232
0xfffffff00860e96c: adrp	x1, #-8179712
0xfffffff00860e970: ldr	x1, [x1, #3800]
0xfffffff00860e974: adrp	x3, #-19730432
0xfffffff00860e978: add	x3, x3, #2100                   ; =2100
0xfffffff00860e97c: mov	w2, #0
0xfffffff00860e980: bl	#1453048 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e984: b	#-1460 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e988: stp	x8, x9, [sp, #56]
0xfffffff00860e98c: adrp	x8, #-20033536
0xfffffff00860e990: add	x8, x8, #1813                   ; =1813
0xfffffff00860e994: mov	w9, #671
0xfffffff00860e998: stp	x8, x19, [sp, #40]
0xfffffff00860e99c: adrp	x8, #-20033536
0xfffffff00860e9a0: add	x8, x8, #1079                   ; =1079
0xfffffff00860e9a4: stp	x8, x9, [sp, #24]
0xfffffff00860e9a8: mov	w8, #116
0xfffffff00860e9ac: stp	x8, x0, [sp, #8]
0xfffffff00860e9b0: str	x21, [sp]
0xfffffff00860e9b4: adrp	x0, #-20439040
0xfffffff00860e9b8: add	x0, x0, #1232                   ; =1232
0xfffffff00860e9bc: adrp	x1, #-8179712
0xfffffff00860e9c0: ldr	x1, [x1, #3800]
0xfffffff00860e9c4: adrp	x3, #-19730432
0xfffffff00860e9c8: add	x3, x3, #2272                   ; =2272
0xfffffff00860e9cc: mov	w2, #0
0xfffffff00860e9d0: bl	#1452968 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860e9d4: b	#-1540 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860e9d8: stp	x11, x12, [sp, #80]
0xfffffff00860e9dc: stp	x9, x10, [sp, #64]
0xfffffff00860e9e0: stp	x19, x8, [sp, #48]
0xfffffff00860e9e4: adrp	x8, #-20033536
0xfffffff00860e9e8: add	x8, x8, #1995                   ; =1995
0xfffffff00860e9ec: mov	w9, #688
0xfffffff00860e9f0: stp	x9, x8, [sp, #32]
0xfffffff00860e9f4: adrp	x8, #-20033536
0xfffffff00860e9f8: add	x8, x8, #1079                   ; =1079
0xfffffff00860e9fc: stp	x0, x8, [sp, #16]
0xfffffff00860ea00: mov	w8, #116
0xfffffff00860ea04: adrp	x3, #-19730432
0xfffffff00860ea08: add	x3, x3, #2357                   ; =2357
0xfffffff00860ea0c: stp	x21, x8, [sp]
0xfffffff00860ea10: adrp	x0, #-20439040
0xfffffff00860ea14: add	x0, x0, #1232                   ; =1232
0xfffffff00860ea18: adrp	x1, #-8179712
0xfffffff00860ea1c: ldr	x1, [x1, #3800]
0xfffffff00860ea20: mov	w2, #0
0xfffffff00860ea24: bl	#1452884 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ea28: b	#-1624 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ea2c: mov	w0, #116
0xfffffff00860ea30: mov	w1, #4
0xfffffff00860ea34: bl	#773812 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860ea38: cbz	w0, #-1640 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ea3c: mov	w0, #116
0xfffffff00860ea40: bl	#773872 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860ea44: mov	x21, x0
0xfffffff00860ea48: bl	#1259360 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860ea4c: mov	x20, x0
0xfffffff00860ea50: mov	w0, #4
0xfffffff00860ea54: bl	#773908 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860ea58: ldrb	w8, [x22]
0xfffffff00860ea5c: mov	w9, #64
0xfffffff00860ea60: cbz	w21, #372 ; -> 0xfffffff00860ebd4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xac0
0xfffffff00860ea64: stp	x8, x9, [sp, #56]
0xfffffff00860ea68: adrp	x8, #-20033536
0xfffffff00860ea6c: add	x8, x8, #2322                   ; =2322
0xfffffff00860ea70: mov	w9, #695
0xfffffff00860ea74: stp	x8, x19, [sp, #40]
0xfffffff00860ea78: adrp	x8, #-20033536
0xfffffff00860ea7c: add	x8, x8, #1079                   ; =1079
0xfffffff00860ea80: stp	x8, x9, [sp, #24]
0xfffffff00860ea84: str	x0, [sp, #16]
0xfffffff00860ea88: mov	w8, #116
0xfffffff00860ea8c: adrp	x0, #-20033536
0xfffffff00860ea90: add	x0, x0, #2241                   ; =2241
0xfffffff00860ea94: b	#-752 ; -> 0xfffffff00860e7a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x690
0xfffffff00860ea98: mov	x22, #0
0xfffffff00860ea9c: mov	w10, #1
0xfffffff00860eaa0: mov	w8, #7284
0xfffffff00860eaa4: mov	x9, x10
0xfffffff00860eaa8: mul	x10, x22, x8
0xfffffff00860eaac: add	x23, x26, x10
0xfffffff00860eab0: ldr	w10, [x23, #8]
0xfffffff00860eab4: cmp	w10, #6                         ; =6
0xfffffff00860eab8: b.hi	#168 ; -> 0xfffffff00860eb60 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xa4c
0xfffffff00860eabc: ldr	w10, [x23, #6956]
0xfffffff00860eac0: cmp	w10, #17                        ; =17
0xfffffff00860eac4: b.hs	#156 ; -> 0xfffffff00860eb60 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xa4c
0xfffffff00860eac8: mov	w10, #0
0xfffffff00860eacc: mov	w22, #1
0xfffffff00860ead0: tbnz	w9, #0, #-44 ; -> 0xfffffff00860eaa4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x990
0xfffffff00860ead4: mov	x22, #0
0xfffffff00860ead8: mov	w8, #31800
0xfffffff00860eadc: add	x8, x20, x8
0xfffffff00860eae0: mov	w11, #1
0xfffffff00860eae4: mov	w9, #8576
0xfffffff00860eae8: mov	x10, x11
0xfffffff00860eaec: mul	x11, x22, x9
0xfffffff00860eaf0: add	x23, x8, x11
0xfffffff00860eaf4: ldr	w11, [x23, #104]
0xfffffff00860eaf8: cmp	w11, #256                       ; =256
0xfffffff00860eafc: b.hi	#372 ; -> 0xfffffff00860ec70 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb5c
0xfffffff00860eb00: ldr	w11, [x23, #108]
0xfffffff00860eb04: cmp	w11, #256                       ; =256
0xfffffff00860eb08: b.hi	#360 ; -> 0xfffffff00860ec70 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb5c
0xfffffff00860eb0c: ldr	w11, [x23, #8508]
0xfffffff00860eb10: cmp	w11, #5                         ; =5
0xfffffff00860eb14: b.hi	#348 ; -> 0xfffffff00860ec70 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb5c
0xfffffff00860eb18: ldr	w11, [x23, #12]
0xfffffff00860eb1c: cbnz	w11, #340 ; -> 0xfffffff00860ec70 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb5c
0xfffffff00860eb20: mov	w22, #1
0xfffffff00860eb24: tbnz	w10, #0, #-60 ; -> 0xfffffff00860eae8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x9d4
0xfffffff00860eb28: ldr	x8, [sp, #104]
0xfffffff00860eb2c: ldr	w8, [x8]
0xfffffff00860eb30: cmp	w8, #64                         ; =64
0xfffffff00860eb34: b.gt	#600 ; -> 0xfffffff00860ed8c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xc78
0xfffffff00860eb38: ldr	x9, [sp, #96]
0xfffffff00860eb3c: ldp	w8, w9, [x9]
0xfffffff00860eb40: add	w8, w9, w8
0xfffffff00860eb44: cmp	w8, #17                         ; =17
0xfffffff00860eb48: b.ge	#580 ; -> 0xfffffff00860ed8c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xc78
0xfffffff00860eb4c: ldr	w8, [x20, #5244]
0xfffffff00860eb50: cmp	w8, #3                          ; =3
0xfffffff00860eb54: b.hs	#760 ; -> 0xfffffff00860ee4c __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xd38
0xfffffff00860eb58: mov	w21, #0
0xfffffff00860eb5c: b	#-1928 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860eb60: mov	w0, #116
0xfffffff00860eb64: mov	w1, #4
0xfffffff00860eb68: bl	#773504 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860eb6c: cbz	w0, #-1948 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860eb70: mov	w0, #116
0xfffffff00860eb74: bl	#773564 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860eb78: mov	x21, x0
0xfffffff00860eb7c: bl	#1259052 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860eb80: mov	x20, x0
0xfffffff00860eb84: mov	w0, #4
0xfffffff00860eb88: bl	#773600 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860eb8c: ldr	w8, [x23, #8]
0xfffffff00860eb90: ldr	w9, [x23, #6956]
0xfffffff00860eb94: mov	w10, #7
0xfffffff00860eb98: cbz	w21, #332 ; -> 0xfffffff00860ece4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xbd0
0xfffffff00860eb9c: stp	x9, x10, [sp, #72]
0xfffffff00860eba0: stp	x22, x8, [sp, #56]
0xfffffff00860eba4: adrp	x8, #-20033536
0xfffffff00860eba8: add	x8, x8, #2528                   ; =2528
0xfffffff00860ebac: mov	w9, #712
0xfffffff00860ebb0: stp	x8, x19, [sp, #40]
0xfffffff00860ebb4: adrp	x8, #-20033536
0xfffffff00860ebb8: add	x8, x8, #1079                   ; =1079
0xfffffff00860ebbc: stp	x8, x9, [sp, #24]
0xfffffff00860ebc0: str	x0, [sp, #16]
0xfffffff00860ebc4: mov	w8, #116
0xfffffff00860ebc8: adrp	x0, #-20033536
0xfffffff00860ebcc: add	x0, x0, #2454                   ; =2454
0xfffffff00860ebd0: b	#-1068 ; -> 0xfffffff00860e7a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x690
0xfffffff00860ebd4: stp	x8, x9, [sp, #56]
0xfffffff00860ebd8: adrp	x8, #-20033536
0xfffffff00860ebdc: add	x8, x8, #2322                   ; =2322
0xfffffff00860ebe0: mov	w9, #695
0xfffffff00860ebe4: stp	x8, x19, [sp, #40]
0xfffffff00860ebe8: adrp	x8, #-20033536
0xfffffff00860ebec: add	x8, x8, #1079                   ; =1079
0xfffffff00860ebf0: stp	x8, x9, [sp, #24]
0xfffffff00860ebf4: mov	w8, #116
0xfffffff00860ebf8: stp	x8, x0, [sp, #8]
0xfffffff00860ebfc: str	x20, [sp]
0xfffffff00860ec00: adrp	x0, #-20439040
0xfffffff00860ec04: add	x0, x0, #1232                   ; =1232
0xfffffff00860ec08: adrp	x1, #-8179712
0xfffffff00860ec0c: ldr	x1, [x1, #3800]
0xfffffff00860ec10: adrp	x3, #-19730432
0xfffffff00860ec14: add	x3, x3, #2433                   ; =2433
0xfffffff00860ec18: mov	w2, #0
0xfffffff00860ec1c: bl	#1452380 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ec20: b	#-2128 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ec24: adrp	x8, #-20123648
0xfffffff00860ec28: add	x8, x8, #1442                   ; =1442
0xfffffff00860ec2c: mov	w9, #701
0xfffffff00860ec30: stp	x8, x19, [sp, #40]
0xfffffff00860ec34: adrp	x8, #-20033536
0xfffffff00860ec38: add	x8, x8, #1079                   ; =1079
0xfffffff00860ec3c: stp	x8, x9, [sp, #24]
0xfffffff00860ec40: mov	w8, #116
0xfffffff00860ec44: stp	x8, x0, [sp, #8]
0xfffffff00860ec48: str	x20, [sp]
0xfffffff00860ec4c: adrp	x0, #-20439040
0xfffffff00860ec50: add	x0, x0, #1232                   ; =1232
0xfffffff00860ec54: adrp	x1, #-8179712
0xfffffff00860ec58: ldr	x1, [x1, #3800]
0xfffffff00860ec5c: adrp	x3, #-19730432
0xfffffff00860ec60: add	x3, x3, #2513                   ; =2513
0xfffffff00860ec64: mov	w2, #0
0xfffffff00860ec68: bl	#1452304 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ec6c: b	#-2200 ; -> 0xfffffff00860e3d4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2c0
0xfffffff00860ec70: mov	w0, #116
0xfffffff00860ec74: mov	w1, #4
0xfffffff00860ec78: bl	#773232 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860ec7c: cbz	w0, #-2220 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ec80: mov	w0, #116
0xfffffff00860ec84: bl	#773292 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860ec88: mov	x21, x0
0xfffffff00860ec8c: bl	#1258780 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860ec90: mov	x20, x0
0xfffffff00860ec94: mov	w0, #4
0xfffffff00860ec98: bl	#773328 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860ec9c: ldp	w8, w9, [x23, #104]
0xfffffff00860eca0: ldr	w10, [x23, #8508]
0xfffffff00860eca4: ldr	w11, [x23, #12]
0xfffffff00860eca8: cbz	w21, #144 ; -> 0xfffffff00860ed38 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xc24
0xfffffff00860ecac: stp	x10, x11, [sp, #80]
0xfffffff00860ecb0: stp	x8, x9, [sp, #64]
0xfffffff00860ecb4: stp	x19, x22, [sp, #48]
0xfffffff00860ecb8: adrp	x8, #-20033536
0xfffffff00860ecbc: add	x8, x8, #2713                   ; =2713
0xfffffff00860ecc0: mov	w9, #728
0xfffffff00860ecc4: stp	x9, x8, [sp, #32]
0xfffffff00860ecc8: adrp	x8, #-20033536
0xfffffff00860eccc: add	x8, x8, #1079                   ; =1079
0xfffffff00860ecd0: stp	x0, x8, [sp, #16]
0xfffffff00860ecd4: mov	w8, #116
0xfffffff00860ecd8: adrp	x0, #-20033536
0xfffffff00860ecdc: add	x0, x0, #2636                   ; =2636
0xfffffff00860ece0: b	#-1340 ; -> 0xfffffff00860e7a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x690
0xfffffff00860ece4: stp	x9, x10, [sp, #72]
0xfffffff00860ece8: stp	x22, x8, [sp, #56]
0xfffffff00860ecec: adrp	x8, #-20033536
0xfffffff00860ecf0: add	x8, x8, #2528                   ; =2528
0xfffffff00860ecf4: mov	w9, #712
0xfffffff00860ecf8: stp	x8, x19, [sp, #40]
0xfffffff00860ecfc: adrp	x8, #-20033536
0xfffffff00860ed00: add	x8, x8, #1079                   ; =1079
0xfffffff00860ed04: stp	x8, x9, [sp, #24]
0xfffffff00860ed08: mov	w8, #116
0xfffffff00860ed0c: adrp	x3, #-19730432
0xfffffff00860ed10: add	x3, x3, #2596                   ; =2596
0xfffffff00860ed14: stp	x8, x0, [sp, #8]
0xfffffff00860ed18: str	x20, [sp]
0xfffffff00860ed1c: adrp	x0, #-20439040
0xfffffff00860ed20: add	x0, x0, #1232                   ; =1232
0xfffffff00860ed24: adrp	x1, #-8179712
0xfffffff00860ed28: ldr	x1, [x1, #3800]
0xfffffff00860ed2c: mov	w2, #0
0xfffffff00860ed30: bl	#1452104 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ed34: b	#-2404 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ed38: stp	x10, x11, [sp, #80]
0xfffffff00860ed3c: stp	x8, x9, [sp, #64]
0xfffffff00860ed40: stp	x19, x22, [sp, #48]
0xfffffff00860ed44: adrp	x8, #-20033536
0xfffffff00860ed48: add	x8, x8, #2713                   ; =2713
0xfffffff00860ed4c: mov	w9, #728
0xfffffff00860ed50: stp	x9, x8, [sp, #32]
0xfffffff00860ed54: adrp	x8, #-20033536
0xfffffff00860ed58: add	x8, x8, #1079                   ; =1079
0xfffffff00860ed5c: stp	x0, x8, [sp, #16]
0xfffffff00860ed60: mov	w8, #116
0xfffffff00860ed64: adrp	x3, #-19730432
0xfffffff00860ed68: add	x3, x3, #2669                   ; =2669
0xfffffff00860ed6c: stp	x20, x8, [sp]
0xfffffff00860ed70: adrp	x0, #-20439040
0xfffffff00860ed74: add	x0, x0, #1232                   ; =1232
0xfffffff00860ed78: adrp	x1, #-8179712
0xfffffff00860ed7c: ldr	x1, [x1, #3800]
0xfffffff00860ed80: mov	w2, #0
0xfffffff00860ed84: bl	#1452020 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ed88: b	#-2488 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ed8c: mov	w0, #116
0xfffffff00860ed90: mov	w1, #4
0xfffffff00860ed94: bl	#772948 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860ed98: cbz	w0, #-2504 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ed9c: mov	w0, #116
0xfffffff00860eda0: bl	#773008 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860eda4: mov	x21, x0
0xfffffff00860eda8: bl	#1258496 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860edac: mov	x20, x0
0xfffffff00860edb0: mov	w0, #4
0xfffffff00860edb4: bl	#773044 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860edb8: ldp	x10, x8, [sp, #96]
0xfffffff00860edbc: ldr	w8, [x8]
0xfffffff00860edc0: ldp	w9, w10, [x10]
0xfffffff00860edc4: cbz	w21, #56 ; -> 0xfffffff00860edfc __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xce8
0xfffffff00860edc8: stp	x9, x10, [sp, #64]
0xfffffff00860edcc: stp	x19, x8, [sp, #48]
0xfffffff00860edd0: adrp	x8, #-20033536
0xfffffff00860edd4: add	x8, x8, #3007                   ; =3007
0xfffffff00860edd8: mov	w9, #739
0xfffffff00860eddc: stp	x9, x8, [sp, #32]
0xfffffff00860ede0: adrp	x8, #-20033536
0xfffffff00860ede4: add	x8, x8, #1079                   ; =1079
0xfffffff00860ede8: stp	x0, x8, [sp, #16]
0xfffffff00860edec: mov	w8, #116
0xfffffff00860edf0: adrp	x0, #-20033536
0xfffffff00860edf4: add	x0, x0, #2936                   ; =2936
0xfffffff00860edf8: b	#-1620 ; -> 0xfffffff00860e7a4 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x690
0xfffffff00860edfc: stp	x9, x10, [sp, #64]
0xfffffff00860ee00: stp	x19, x8, [sp, #48]
0xfffffff00860ee04: adrp	x8, #-20033536
0xfffffff00860ee08: add	x8, x8, #3007                   ; =3007
0xfffffff00860ee0c: mov	w9, #739
0xfffffff00860ee10: stp	x9, x8, [sp, #32]
0xfffffff00860ee14: adrp	x8, #-20033536
0xfffffff00860ee18: add	x8, x8, #1079                   ; =1079
0xfffffff00860ee1c: stp	x0, x8, [sp, #16]
0xfffffff00860ee20: mov	w8, #116
0xfffffff00860ee24: stp	x20, x8, [sp]
0xfffffff00860ee28: adrp	x0, #-20439040
0xfffffff00860ee2c: add	x0, x0, #1232                   ; =1232
0xfffffff00860ee30: adrp	x1, #-8179712
0xfffffff00860ee34: ldr	x1, [x1, #3800]
0xfffffff00860ee38: adrp	x3, #-19730432
0xfffffff00860ee3c: add	x3, x3, #2745                   ; =2745
0xfffffff00860ee40: mov	w2, #0
0xfffffff00860ee44: bl	#1451828 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ee48: b	#-2680 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ee4c: mov	w0, #116
0xfffffff00860ee50: mov	w1, #4
0xfffffff00860ee54: bl	#772756 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860ee58: cbz	w0, #-2696 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
0xfffffff00860ee5c: mov	w0, #116
0xfffffff00860ee60: bl	#772816 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860ee64: mov	x22, x0
0xfffffff00860ee68: bl	#1258304 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860ee6c: mov	x21, x0
0xfffffff00860ee70: mov	w0, #4
0xfffffff00860ee74: bl	#772852 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860ee78: ldr	w8, [x20, #5244]
0xfffffff00860ee7c: mov	w9, #2
0xfffffff00860ee80: cbz	w22, #56 ; -> 0xfffffff00860eeb8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xda4
0xfffffff00860ee84: stp	x8, x9, [sp, #56]
0xfffffff00860ee88: adrp	x8, #-20033536
0xfffffff00860ee8c: add	x8, x8, #3250                   ; =3250
0xfffffff00860ee90: mov	w9, #748
0xfffffff00860ee94: stp	x8, x19, [sp, #40]
0xfffffff00860ee98: adrp	x8, #-20033536
0xfffffff00860ee9c: add	x8, x8, #1079                   ; =1079
0xfffffff00860eea0: stp	x8, x9, [sp, #24]
0xfffffff00860eea4: str	x0, [sp, #16]
0xfffffff00860eea8: mov	w8, #116
0xfffffff00860eeac: adrp	x0, #-20033536
0xfffffff00860eeb0: add	x0, x0, #3171                   ; =3171
0xfffffff00860eeb4: b	#-3068 ; -> 0xfffffff00860e2b8 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x1a4
0xfffffff00860eeb8: stp	x8, x9, [sp, #56]
0xfffffff00860eebc: adrp	x8, #-20033536
0xfffffff00860eec0: add	x8, x8, #3250                   ; =3250
0xfffffff00860eec4: mov	w9, #748
0xfffffff00860eec8: stp	x8, x19, [sp, #40]
0xfffffff00860eecc: adrp	x8, #-20033536
0xfffffff00860eed0: add	x8, x8, #1079                   ; =1079
0xfffffff00860eed4: stp	x8, x9, [sp, #24]
0xfffffff00860eed8: mov	w8, #116
0xfffffff00860eedc: stp	x8, x0, [sp, #8]
0xfffffff00860eee0: str	x21, [sp]
0xfffffff00860eee4: adrp	x0, #-20439040
0xfffffff00860eee8: add	x0, x0, #1232                   ; =1232
0xfffffff00860eeec: adrp	x1, #-8179712
0xfffffff00860eef0: ldr	x1, [x1, #3800]
0xfffffff00860eef4: adrp	x3, #-19730432
0xfffffff00860eef8: add	x3, x3, #2815                   ; =2815
0xfffffff00860eefc: mov	w2, #0
0xfffffff00860ef00: bl	#1451640 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860ef04: b	#-2868 ; -> 0xfffffff00860e3d0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x2bc
