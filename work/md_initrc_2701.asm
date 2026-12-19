0xfffffff0086e314c: hint	#34
0xfffffff0086e3150: pacibsp
0xfffffff0086e3154: sub	sp, sp, #160                    ; =160
0xfffffff0086e3158: stp	x22, x21, [sp, #112]
0xfffffff0086e315c: stp	x20, x19, [sp, #128]
0xfffffff0086e3160: stp	x29, x30, [sp, #144]
0xfffffff0086e3164: add	x29, sp, #144                   ; =144
0xfffffff0086e3168: mov	x19, x0
0xfffffff0086e316c: mov	w0, #96
0xfffffff0086e3170: mov	w1, #6
0xfffffff0086e3174: bl	#-313592 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3178: cbz	w0, #160 ; -> 0xfffffff0086e3218 __ZN10AVE_MD_SVE14InitComponentsEv+0xcc
0xfffffff0086e317c: mov	w0, #96
0xfffffff0086e3180: bl	#-313532 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3184: mov	x21, x0
0xfffffff0086e3188: bl	#170692 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e318c: mov	x20, x0
0xfffffff0086e3190: mov	w0, #6
0xfffffff0086e3194: bl	#-313496 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3198: ldr	x8, [x19, #8]
0xfffffff0086e319c: cbz	w21, #56 ; -> 0xfffffff0086e31d4 __ZN10AVE_MD_SVE14InitComponentsEv+0x88
0xfffffff0086e31a0: stp	x19, x8, [sp, #40]
0xfffffff0086e31a4: adrp	x8, #-20987904
0xfffffff0086e31a8: add	x9, x8, #177                    ; =177
0xfffffff0086e31ac: adrp	x8, #-20779008
0xfffffff0086e31b0: add	x8, x8, #863                    ; =863
0xfffffff0086e31b4: stp	x8, x9, [sp, #24]
0xfffffff0086e31b8: str	x0, [sp, #16]
0xfffffff0086e31bc: mov	w8, #96
0xfffffff0086e31c0: adrp	x0, #-21020672
0xfffffff0086e31c4: add	x0, x0, #1935                   ; =1935
0xfffffff0086e31c8: stp	x20, x8, [sp]
0xfffffff0086e31cc: bl	#364316 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e31d0: b	#72 ; -> 0xfffffff0086e3218 __ZN10AVE_MD_SVE14InitComponentsEv+0xcc
0xfffffff0086e31d4: stp	x19, x8, [sp, #40]
0xfffffff0086e31d8: adrp	x8, #-20987904
0xfffffff0086e31dc: add	x9, x8, #177                    ; =177
0xfffffff0086e31e0: adrp	x8, #-20779008
0xfffffff0086e31e4: add	x8, x8, #863                    ; =863
0xfffffff0086e31e8: stp	x8, x9, [sp, #24]
0xfffffff0086e31ec: mov	w8, #96
0xfffffff0086e31f0: stp	x8, x0, [sp, #8]
0xfffffff0086e31f4: str	x20, [sp]
0xfffffff0086e31f8: adrp	x0, #-21331968
0xfffffff0086e31fc: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3200: adrp	x1, #-9117696
0xfffffff0086e3204: ldr	x1, [x1, #1024]
0xfffffff0086e3208: adrp	x3, #-20414464
0xfffffff0086e320c: add	x3, x3, #2643                   ; =2643
0xfffffff0086e3210: mov	w2, #0
0xfffffff0086e3214: bl	#364020 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3218: mov	x0, x19
0xfffffff0086e321c: bl	#1028 ; -> 0xfffffff0086e3620 __ZN10AVE_MD_SVE6InitRCEv
0xfffffff0086e3220: cbz	w0, #128 ; -> 0xfffffff0086e32a0 __ZN10AVE_MD_SVE14InitComponentsEv+0x154
0xfffffff0086e3224: mov	x20, x0
0xfffffff0086e3228: mov	w0, #96
0xfffffff0086e322c: mov	w1, #4
0xfffffff0086e3230: bl	#-313780 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3234: cbz	w0, #760 ; -> 0xfffffff0086e352c __ZN10AVE_MD_SVE14InitComponentsEv+0x3e0
0xfffffff0086e3238: mov	w0, #96
0xfffffff0086e323c: bl	#-313720 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3240: mov	x22, x0
0xfffffff0086e3244: bl	#170504 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3248: mov	x21, x0
0xfffffff0086e324c: mov	w0, #4
0xfffffff0086e3250: bl	#-313684 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3254: ldr	x8, [x19, #8]
0xfffffff0086e3258: cbz	w22, #144 ; -> 0xfffffff0086e32e8 __ZN10AVE_MD_SVE14InitComponentsEv+0x19c
0xfffffff0086e325c: adrp	x9, #-21016576
0xfffffff0086e3260: add	x9, x9, #2322                   ; =2322
0xfffffff0086e3264: stp	x8, x20, [sp, #64]
0xfffffff0086e3268: stp	x9, x19, [sp, #48]
0xfffffff0086e326c: mov	w8, #309
0xfffffff0086e3270: adrp	x9, #-20987904
0xfffffff0086e3274: add	x9, x9, #177                    ; =177
0xfffffff0086e3278: stp	x9, x8, [sp, #32]
0xfffffff0086e327c: adrp	x8, #-20779008
0xfffffff0086e3280: add	x8, x8, #863                    ; =863
0xfffffff0086e3284: stp	x0, x8, [sp, #16]
0xfffffff0086e3288: mov	w8, #96
0xfffffff0086e328c: adrp	x0, #-20787200
0xfffffff0086e3290: add	x0, x0, #1286                   ; =1286
0xfffffff0086e3294: stp	x21, x8, [sp]
0xfffffff0086e3298: bl	#364112 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e329c: b	#656 ; -> 0xfffffff0086e352c __ZN10AVE_MD_SVE14InitComponentsEv+0x3e0
0xfffffff0086e32a0: adrp	x0, #-9129984
0xfffffff0086e32a4: add	x0, x0, #1840                   ; =1840
0xfffffff0086e32a8: bl	#362400 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
0xfffffff0086e32ac: bl	#-376360 ; -> 0xfffffff008687484 __Z26AVE_IOP_GetCurrTime_TethysP7AVE_Reg+0x714
0xfffffff0086e32b0: add	x8, x19, #28, lsl #12           ; =114688
0xfffffff0086e32b4: add	x22, x8, #448                   ; =448
0xfffffff0086e32b8: str	x0, [x22]
0xfffffff0086e32bc: cbz	x0, #136 ; -> 0xfffffff0086e3344 __ZN10AVE_MD_SVE14InitComponentsEv+0x1f8
0xfffffff0086e32c0: ldr	x8, [x19, #32]
0xfffffff0086e32c4: ldr	x0, [x8, #56]
0xfffffff0086e32c8: bl	#247116 ; -> 0xfffffff00871f814 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x3bc
0xfffffff0086e32cc: ldr	x8, [x19, #32]
0xfffffff0086e32d0: ldr	w1, [x8, #616]
0xfffffff0086e32d4: ldr	w2, [x8, #624]
0xfffffff0086e32d8: bl	#-973924 ; -> 0xfffffff0085f5674 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x50c
0xfffffff0086e32dc: cbz	x0, #228 ; -> 0xfffffff0086e33c0 __ZN10AVE_MD_SVE14InitComponentsEv+0x274
0xfffffff0086e32e0: ldr	w4, [x0, #20]
0xfffffff0086e32e4: b	#224 ; -> 0xfffffff0086e33c4 __ZN10AVE_MD_SVE14InitComponentsEv+0x278
0xfffffff0086e32e8: mov	x9, x20
0xfffffff0086e32ec: stp	x8, x9, [sp, #64]
0xfffffff0086e32f0: adrp	x8, #-21016576
0xfffffff0086e32f4: add	x8, x8, #2322                   ; =2322
0xfffffff0086e32f8: stp	x8, x19, [sp, #48]
0xfffffff0086e32fc: mov	w8, #309
0xfffffff0086e3300: adrp	x9, #-20987904
0xfffffff0086e3304: add	x9, x9, #177                    ; =177
0xfffffff0086e3308: stp	x9, x8, [sp, #32]
0xfffffff0086e330c: adrp	x8, #-20779008
0xfffffff0086e3310: add	x8, x8, #863                    ; =863
0xfffffff0086e3314: stp	x0, x8, [sp, #16]
0xfffffff0086e3318: mov	w8, #96
0xfffffff0086e331c: stp	x21, x8, [sp]
0xfffffff0086e3320: adrp	x0, #-21331968
0xfffffff0086e3324: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3328: adrp	x1, #-9117696
0xfffffff0086e332c: ldr	x1, [x1, #1024]
0xfffffff0086e3330: adrp	x3, #-20414464
0xfffffff0086e3334: add	x3, x3, #2680                   ; =2680
0xfffffff0086e3338: mov	w2, #0
0xfffffff0086e333c: bl	#363724 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3340: b	#492 ; -> 0xfffffff0086e352c __ZN10AVE_MD_SVE14InitComponentsEv+0x3e0
0xfffffff0086e3344: mov	w0, #96
0xfffffff0086e3348: mov	w1, #4
0xfffffff0086e334c: bl	#-314064 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3350: cbz	w0, #472 ; -> 0xfffffff0086e3528 __ZN10AVE_MD_SVE14InitComponentsEv+0x3dc
0xfffffff0086e3354: mov	w0, #96
0xfffffff0086e3358: bl	#-314004 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e335c: mov	x21, x0
0xfffffff0086e3360: bl	#170220 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3364: mov	x20, x0
0xfffffff0086e3368: mov	w0, #4
0xfffffff0086e336c: bl	#-313968 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3370: ldr	x8, [x19, #8]
0xfffffff0086e3374: ldr	x9, [x22]
0xfffffff0086e3378: cbz	w21, #348 ; -> 0xfffffff0086e34d4 __ZN10AVE_MD_SVE14InitComponentsEv+0x388
0xfffffff0086e337c: adrp	x10, #-20787200
0xfffffff0086e3380: add	x10, x10, #1413                 ; =1413
0xfffffff0086e3384: stp	x8, x9, [sp, #64]
0xfffffff0086e3388: stp	x10, x19, [sp, #48]
0xfffffff0086e338c: mov	w8, #314
0xfffffff0086e3390: adrp	x9, #-20987904
0xfffffff0086e3394: add	x9, x9, #177                    ; =177
0xfffffff0086e3398: stp	x9, x8, [sp, #32]
0xfffffff0086e339c: adrp	x8, #-20779008
0xfffffff0086e33a0: add	x8, x8, #863                    ; =863
0xfffffff0086e33a4: stp	x0, x8, [sp, #16]
0xfffffff0086e33a8: mov	w8, #96
0xfffffff0086e33ac: adrp	x0, #-20787200
0xfffffff0086e33b0: add	x0, x0, #1347                   ; =1347
0xfffffff0086e33b4: stp	x20, x8, [sp]
0xfffffff0086e33b8: bl	#363824 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e33bc: b	#364 ; -> 0xfffffff0086e3528 __ZN10AVE_MD_SVE14InitComponentsEv+0x3dc
0xfffffff0086e33c0: mov	w4, #0
0xfffffff0086e33c4: ldr	x0, [x22]
0xfffffff0086e33c8: ldr	x1, [x19, #8]
0xfffffff0086e33cc: ldr	x2, [x19, #32]
0xfffffff0086e33d0: ldr	w3, [x2, #624]
0xfffffff0086e33d4: ldr	x8, [x19, #48]
0xfffffff0086e33d8: ldr	w5, [x8, #20]
0xfffffff0086e33dc: bl	#-375784 ; -> 0xfffffff0086877f4 __ZN9AVE_PSGen4InitEyPv14_E_AVE_EncTypeii
0xfffffff0086e33e0: mov	x20, x0
0xfffffff0086e33e4: cbz	w0, #372 ; -> 0xfffffff0086e3558 __ZN10AVE_MD_SVE14InitComponentsEv+0x40c
0xfffffff0086e33e8: mov	w0, #96
0xfffffff0086e33ec: mov	w1, #4
0xfffffff0086e33f0: bl	#-314228 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e33f4: cbz	w0, #312 ; -> 0xfffffff0086e352c __ZN10AVE_MD_SVE14InitComponentsEv+0x3e0
0xfffffff0086e33f8: mov	w0, #96
0xfffffff0086e33fc: bl	#-314168 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3400: mov	x22, x0
0xfffffff0086e3404: bl	#170056 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3408: mov	x21, x0
0xfffffff0086e340c: mov	w0, #4
0xfffffff0086e3410: bl	#-314132 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3414: ldr	x8, [x19, #8]
0xfffffff0086e3418: ldr	x9, [x19, #32]
0xfffffff0086e341c: ldr	w10, [x9, #624]
0xfffffff0086e3420: ldr	x11, [x19, #48]
0xfffffff0086e3424: ldr	w11, [x11, #20]
0xfffffff0086e3428: mov	x12, x20
0xfffffff0086e342c: cbz	w22, #72 ; -> 0xfffffff0086e3474 __ZN10AVE_MD_SVE14InitComponentsEv+0x328
0xfffffff0086e3430: stp	x11, x12, [sp, #88]
0xfffffff0086e3434: stp	x9, x10, [sp, #72]
0xfffffff0086e3438: adrp	x10, #-21016576
0xfffffff0086e343c: add	x10, x10, #2322                 ; =2322
0xfffffff0086e3440: stp	x19, x8, [sp, #56]
0xfffffff0086e3444: mov	w8, #331
0xfffffff0086e3448: adrp	x9, #-20987904
0xfffffff0086e344c: add	x9, x9, #177                    ; =177
0xfffffff0086e3450: stp	x8, x10, [sp, #40]
0xfffffff0086e3454: adrp	x8, #-20779008
0xfffffff0086e3458: add	x8, x8, #863                    ; =863
0xfffffff0086e345c: stp	x8, x9, [sp, #24]
0xfffffff0086e3460: str	x0, [sp, #16]
0xfffffff0086e3464: mov	w8, #96
0xfffffff0086e3468: adrp	x0, #-20787200
0xfffffff0086e346c: add	x0, x0, #1434                   ; =1434
0xfffffff0086e3470: b	#-476 ; -> 0xfffffff0086e3294 __ZN10AVE_MD_SVE14InitComponentsEv+0x148
0xfffffff0086e3474: stp	x11, x12, [sp, #88]
0xfffffff0086e3478: stp	x9, x10, [sp, #72]
0xfffffff0086e347c: stp	x19, x8, [sp, #56]
0xfffffff0086e3480: adrp	x8, #-21016576
0xfffffff0086e3484: add	x10, x8, #2322                  ; =2322
0xfffffff0086e3488: mov	w8, #331
0xfffffff0086e348c: adrp	x9, #-20987904
0xfffffff0086e3490: add	x9, x9, #177                    ; =177
0xfffffff0086e3494: stp	x8, x10, [sp, #40]
0xfffffff0086e3498: adrp	x8, #-20779008
0xfffffff0086e349c: add	x8, x8, #863                    ; =863
0xfffffff0086e34a0: stp	x8, x9, [sp, #24]
0xfffffff0086e34a4: mov	w8, #96
0xfffffff0086e34a8: adrp	x3, #-20414464
0xfffffff0086e34ac: add	x3, x3, #2805                   ; =2805
0xfffffff0086e34b0: stp	x8, x0, [sp, #8]
0xfffffff0086e34b4: str	x21, [sp]
0xfffffff0086e34b8: adrp	x0, #-21331968
0xfffffff0086e34bc: add	x0, x0, #2064                   ; =2064
0xfffffff0086e34c0: adrp	x1, #-9117696
0xfffffff0086e34c4: ldr	x1, [x1, #1024]
0xfffffff0086e34c8: mov	w2, #0
0xfffffff0086e34cc: bl	#363324 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e34d0: b	#92 ; -> 0xfffffff0086e352c __ZN10AVE_MD_SVE14InitComponentsEv+0x3e0
0xfffffff0086e34d4: stp	x8, x9, [sp, #64]
0xfffffff0086e34d8: adrp	x8, #-20787200
0xfffffff0086e34dc: add	x8, x8, #1413                   ; =1413
0xfffffff0086e34e0: stp	x8, x19, [sp, #48]
0xfffffff0086e34e4: mov	w8, #314
0xfffffff0086e34e8: adrp	x9, #-20987904
0xfffffff0086e34ec: add	x9, x9, #177                    ; =177
0xfffffff0086e34f0: stp	x9, x8, [sp, #32]
0xfffffff0086e34f4: adrp	x8, #-20779008
0xfffffff0086e34f8: add	x8, x8, #863                    ; =863
0xfffffff0086e34fc: stp	x0, x8, [sp, #16]
0xfffffff0086e3500: mov	w8, #96
0xfffffff0086e3504: stp	x20, x8, [sp]
0xfffffff0086e3508: adrp	x0, #-21331968
0xfffffff0086e350c: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3510: adrp	x1, #-9117696
0xfffffff0086e3514: ldr	x1, [x1, #1024]
0xfffffff0086e3518: adrp	x3, #-20414464
0xfffffff0086e351c: add	x3, x3, #2740                   ; =2740
0xfffffff0086e3520: mov	w2, #0
0xfffffff0086e3524: bl	#363236 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3528: mov	w20, #-1003
0xfffffff0086e352c: add	x8, x19, #28, lsl #12           ; =114688
0xfffffff0086e3530: add	x22, x8, #448                   ; =448
0xfffffff0086e3534: ldr	x21, [x22]
0xfffffff0086e3538: cbz	x21, #32 ; -> 0xfffffff0086e3558 __ZN10AVE_MD_SVE14InitComponentsEv+0x40c
0xfffffff0086e353c: mov	x0, x21
0xfffffff0086e3540: bl	#-376184 ; -> 0xfffffff0086877c8 __Z26AVE_IOP_GetCurrTime_TethysP7AVE_Reg+0xa58
0xfffffff0086e3544: adrp	x0, #-9129984
0xfffffff0086e3548: add	x0, x0, #1904                   ; =1904
0xfffffff0086e354c: mov	x1, x21
0xfffffff0086e3550: bl	#361624 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e3554: str	xzr, [x22]
0xfffffff0086e3558: mov	w0, #96
0xfffffff0086e355c: mov	w1, #6
0xfffffff0086e3560: bl	#-314596 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3564: cbz	w0, #164 ; -> 0xfffffff0086e3608 __ZN10AVE_MD_SVE14InitComponentsEv+0x4bc
0xfffffff0086e3568: mov	w0, #96
0xfffffff0086e356c: bl	#-314536 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3570: mov	x22, x0
0xfffffff0086e3574: bl	#169688 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3578: mov	x21, x0
0xfffffff0086e357c: mov	w0, #6
0xfffffff0086e3580: bl	#-314500 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3584: ldr	x8, [x19, #8]
0xfffffff0086e3588: mov	x9, x20
0xfffffff0086e358c: cbz	w22, #56 ; -> 0xfffffff0086e35c4 __ZN10AVE_MD_SVE14InitComponentsEv+0x478
0xfffffff0086e3590: stp	x8, x9, [sp, #48]
0xfffffff0086e3594: adrp	x8, #-20987904
0xfffffff0086e3598: add	x8, x8, #177                    ; =177
0xfffffff0086e359c: stp	x8, x19, [sp, #32]
0xfffffff0086e35a0: adrp	x8, #-20779008
0xfffffff0086e35a4: add	x8, x8, #863                    ; =863
0xfffffff0086e35a8: stp	x0, x8, [sp, #16]
0xfffffff0086e35ac: mov	w8, #96
0xfffffff0086e35b0: adrp	x0, #-21020672
0xfffffff0086e35b4: add	x0, x0, #2023                   ; =2023
0xfffffff0086e35b8: stp	x21, x8, [sp]
0xfffffff0086e35bc: bl	#363308 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e35c0: b	#72 ; -> 0xfffffff0086e3608 __ZN10AVE_MD_SVE14InitComponentsEv+0x4bc
0xfffffff0086e35c4: stp	x8, x9, [sp, #48]
0xfffffff0086e35c8: adrp	x8, #-20987904
0xfffffff0086e35cc: add	x8, x8, #177                    ; =177
0xfffffff0086e35d0: stp	x8, x19, [sp, #32]
0xfffffff0086e35d4: adrp	x8, #-20779008
0xfffffff0086e35d8: add	x8, x8, #863                    ; =863
0xfffffff0086e35dc: stp	x0, x8, [sp, #16]
0xfffffff0086e35e0: mov	w8, #96
0xfffffff0086e35e4: stp	x21, x8, [sp]
0xfffffff0086e35e8: adrp	x0, #-21331968
0xfffffff0086e35ec: add	x0, x0, #2064                   ; =2064
0xfffffff0086e35f0: adrp	x1, #-9117696
0xfffffff0086e35f4: ldr	x1, [x1, #1024]
0xfffffff0086e35f8: adrp	x3, #-20414464
0xfffffff0086e35fc: add	x3, x3, #2875                   ; =2875
0xfffffff0086e3600: mov	w2, #0
0xfffffff0086e3604: bl	#363012 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3608: mov	x0, x20
0xfffffff0086e360c: ldp	x29, x30, [sp, #144]
0xfffffff0086e3610: ldp	x20, x19, [sp, #128]
0xfffffff0086e3614: ldp	x22, x21, [sp, #112]
0xfffffff0086e3618: add	sp, sp, #160                    ; =160
0xfffffff0086e361c: retab
0xfffffff0086e3620: hint	#34
0xfffffff0086e3624: pacibsp
0xfffffff0086e3628: sub	sp, sp, #112                    ; =112
0xfffffff0086e362c: stp	x22, x21, [sp, #64]
0xfffffff0086e3630: stp	x20, x19, [sp, #80]
0xfffffff0086e3634: stp	x29, x30, [sp, #96]
0xfffffff0086e3638: add	x29, sp, #96                    ; =96
0xfffffff0086e363c: mov	x19, x0
0xfffffff0086e3640: mov	w0, #96
0xfffffff0086e3644: mov	w1, #6
0xfffffff0086e3648: bl	#-314828 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e364c: cbz	w0, #160 ; -> 0xfffffff0086e36ec __ZN10AVE_MD_SVE6InitRCEv+0xcc
0xfffffff0086e3650: mov	w0, #96
0xfffffff0086e3654: bl	#-314768 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3658: mov	x21, x0
0xfffffff0086e365c: bl	#169456 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3660: mov	x20, x0
0xfffffff0086e3664: mov	w0, #6
0xfffffff0086e3668: bl	#-314732 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e366c: ldr	x8, [x19, #8]
0xfffffff0086e3670: cbz	w21, #56 ; -> 0xfffffff0086e36a8 __ZN10AVE_MD_SVE6InitRCEv+0x88
0xfffffff0086e3674: stp	x19, x8, [sp, #40]
0xfffffff0086e3678: adrp	x8, #-20787200
0xfffffff0086e367c: add	x9, x8, #2875                   ; =2875
0xfffffff0086e3680: adrp	x8, #-20779008
0xfffffff0086e3684: add	x8, x8, #863                    ; =863
0xfffffff0086e3688: stp	x8, x9, [sp, #24]
0xfffffff0086e368c: str	x0, [sp, #16]
0xfffffff0086e3690: mov	w8, #96
0xfffffff0086e3694: adrp	x0, #-21020672
0xfffffff0086e3698: add	x0, x0, #1935                   ; =1935
0xfffffff0086e369c: stp	x20, x8, [sp]
0xfffffff0086e36a0: bl	#363080 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e36a4: b	#72 ; -> 0xfffffff0086e36ec __ZN10AVE_MD_SVE6InitRCEv+0xcc
0xfffffff0086e36a8: stp	x19, x8, [sp, #40]
0xfffffff0086e36ac: adrp	x8, #-20787200
0xfffffff0086e36b0: add	x9, x8, #2875                   ; =2875
0xfffffff0086e36b4: adrp	x8, #-20779008
0xfffffff0086e36b8: add	x8, x8, #863                    ; =863
0xfffffff0086e36bc: stp	x8, x9, [sp, #24]
0xfffffff0086e36c0: mov	w8, #96
0xfffffff0086e36c4: stp	x8, x0, [sp, #8]
0xfffffff0086e36c8: str	x20, [sp]
0xfffffff0086e36cc: adrp	x0, #-21331968
0xfffffff0086e36d0: add	x0, x0, #2064                   ; =2064
0xfffffff0086e36d4: adrp	x1, #-9117696
0xfffffff0086e36d8: ldr	x1, [x1, #1024]
0xfffffff0086e36dc: adrp	x3, #-20410368
0xfffffff0086e36e0: add	x3, x3, #963                    ; =963
0xfffffff0086e36e4: mov	w2, #0
0xfffffff0086e36e8: bl	#362784 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e36ec: ldr	x8, [x19, #48]
0xfffffff0086e36f0: ldr	w8, [x8, #20]
0xfffffff0086e36f4: cbz	w8, #16 ; -> 0xfffffff0086e3704 __ZN10AVE_MD_SVE6InitRCEv+0xe4
0xfffffff0086e36f8: mov	x0, x19
0xfffffff0086e36fc: bl	#4576 ; -> 0xfffffff0086e48dc __ZN10AVE_MD_SVE17InitSVEParallelRCEv
0xfffffff0086e3700: b	#12 ; -> 0xfffffff0086e370c __ZN10AVE_MD_SVE6InitRCEv+0xec
0xfffffff0086e3704: mov	x0, x19
0xfffffff0086e3708: bl	#1092 ; -> 0xfffffff0086e3b4c __ZN10AVE_MD_SVE19InitSVESequentialRCEv
0xfffffff0086e370c: mov	x20, x0
0xfffffff0086e3710: mov	w0, #96
0xfffffff0086e3714: mov	w1, #6
0xfffffff0086e3718: bl	#-315036 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e371c: cbz	w0, #164 ; -> 0xfffffff0086e37c0 __ZN10AVE_MD_SVE6InitRCEv+0x1a0
0xfffffff0086e3720: mov	w0, #96
0xfffffff0086e3724: bl	#-314976 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3728: mov	x22, x0
0xfffffff0086e372c: bl	#169248 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3730: mov	x21, x0
0xfffffff0086e3734: mov	w0, #6
0xfffffff0086e3738: bl	#-314940 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e373c: ldr	x8, [x19, #8]
0xfffffff0086e3740: cbz	w22, #56 ; -> 0xfffffff0086e3778 __ZN10AVE_MD_SVE6InitRCEv+0x158
0xfffffff0086e3744: stp	x8, x20, [sp, #48]
0xfffffff0086e3748: adrp	x8, #-20787200
0xfffffff0086e374c: add	x8, x8, #2875                   ; =2875
0xfffffff0086e3750: stp	x8, x19, [sp, #32]
0xfffffff0086e3754: adrp	x8, #-20779008
0xfffffff0086e3758: add	x8, x8, #863                    ; =863
0xfffffff0086e375c: stp	x0, x8, [sp, #16]
0xfffffff0086e3760: mov	w8, #96
0xfffffff0086e3764: adrp	x0, #-21020672
0xfffffff0086e3768: add	x0, x0, #2023                   ; =2023
0xfffffff0086e376c: stp	x21, x8, [sp]
0xfffffff0086e3770: bl	#362872 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3774: b	#76 ; -> 0xfffffff0086e37c0 __ZN10AVE_MD_SVE6InitRCEv+0x1a0
0xfffffff0086e3778: mov	x9, x20
0xfffffff0086e377c: stp	x8, x9, [sp, #48]
0xfffffff0086e3780: adrp	x8, #-20787200
0xfffffff0086e3784: add	x8, x8, #2875                   ; =2875
0xfffffff0086e3788: stp	x8, x19, [sp, #32]
0xfffffff0086e378c: adrp	x8, #-20779008
0xfffffff0086e3790: add	x8, x8, #863                    ; =863
0xfffffff0086e3794: stp	x0, x8, [sp, #16]
0xfffffff0086e3798: mov	w8, #96
0xfffffff0086e379c: stp	x21, x8, [sp]
0xfffffff0086e37a0: adrp	x0, #-21331968
0xfffffff0086e37a4: add	x0, x0, #2064                   ; =2064
0xfffffff0086e37a8: adrp	x1, #-9117696
0xfffffff0086e37ac: ldr	x1, [x1, #1024]
0xfffffff0086e37b0: adrp	x3, #-20410368
0xfffffff0086e37b4: add	x3, x3, #1000                   ; =1000
0xfffffff0086e37b8: mov	w2, #0
0xfffffff0086e37bc: bl	#362572 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e37c0: mov	x0, x20
0xfffffff0086e37c4: ldp	x29, x30, [sp, #96]
0xfffffff0086e37c8: ldp	x20, x19, [sp, #80]
0xfffffff0086e37cc: ldp	x22, x21, [sp, #64]
0xfffffff0086e37d0: add	sp, sp, #112                    ; =112
0xfffffff0086e37d4: retab
0xfffffff0086e37d8: hint	#34
0xfffffff0086e37dc: pacibsp
0xfffffff0086e37e0: sub	sp, sp, #112                    ; =112
0xfffffff0086e37e4: stp	x22, x21, [sp, #64]
0xfffffff0086e37e8: stp	x20, x19, [sp, #80]
0xfffffff0086e37ec: stp	x29, x30, [sp, #96]
0xfffffff0086e37f0: add	x29, sp, #96                    ; =96
0xfffffff0086e37f4: mov	x19, x0
0xfffffff0086e37f8: mov	w0, #96
0xfffffff0086e37fc: mov	w1, #6
0xfffffff0086e3800: bl	#-315268 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3804: cbz	w0, #160 ; -> 0xfffffff0086e38a4 __ZN10AVE_MD_SVE6InitRCEv+0x284
0xfffffff0086e3808: mov	w0, #96
0xfffffff0086e380c: bl	#-315208 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3810: mov	x21, x0
0xfffffff0086e3814: bl	#169016 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3818: mov	x20, x0
0xfffffff0086e381c: mov	w0, #6
0xfffffff0086e3820: bl	#-315172 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3824: ldr	x8, [x19, #8]
0xfffffff0086e3828: cbz	w21, #56 ; -> 0xfffffff0086e3860 __ZN10AVE_MD_SVE6InitRCEv+0x240
0xfffffff0086e382c: stp	x19, x8, [sp, #40]
0xfffffff0086e3830: adrp	x8, #-20987904
0xfffffff0086e3834: add	x9, x8, #192                    ; =192
0xfffffff0086e3838: adrp	x8, #-20779008
0xfffffff0086e383c: add	x8, x8, #863                    ; =863
0xfffffff0086e3840: stp	x8, x9, [sp, #24]
0xfffffff0086e3844: str	x0, [sp, #16]
0xfffffff0086e3848: mov	w8, #96
0xfffffff0086e384c: adrp	x0, #-21020672
0xfffffff0086e3850: add	x0, x0, #1935                   ; =1935
0xfffffff0086e3854: stp	x20, x8, [sp]
0xfffffff0086e3858: bl	#362640 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e385c: b	#72 ; -> 0xfffffff0086e38a4 __ZN10AVE_MD_SVE6InitRCEv+0x284
0xfffffff0086e3860: stp	x19, x8, [sp, #40]
0xfffffff0086e3864: adrp	x8, #-20987904
0xfffffff0086e3868: add	x9, x8, #192                    ; =192
0xfffffff0086e386c: adrp	x8, #-20779008
0xfffffff0086e3870: add	x8, x8, #863                    ; =863
0xfffffff0086e3874: stp	x8, x9, [sp, #24]
0xfffffff0086e3878: mov	w8, #96
0xfffffff0086e387c: stp	x8, x0, [sp, #8]
0xfffffff0086e3880: str	x20, [sp]
0xfffffff0086e3884: adrp	x0, #-21331968
0xfffffff0086e3888: add	x0, x0, #2064                   ; =2064
0xfffffff0086e388c: adrp	x1, #-9117696
0xfffffff0086e3890: ldr	x1, [x1, #1024]
0xfffffff0086e3894: adrp	x3, #-20414464
0xfffffff0086e3898: add	x3, x3, #2914                   ; =2914
0xfffffff0086e389c: mov	w2, #0
0xfffffff0086e38a0: bl	#362344 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e38a4: mov	x0, x19
0xfffffff0086e38a8: bl	#244 ; -> 0xfffffff0086e399c __ZN10AVE_MD_SVE6InitRCEv+0x37c
0xfffffff0086e38ac: add	x8, x19, #28, lsl #12           ; =114688
0xfffffff0086e38b0: add	x21, x8, #448                   ; =448
0xfffffff0086e38b4: ldr	x20, [x21]
0xfffffff0086e38b8: cbz	x20, #32 ; -> 0xfffffff0086e38d8 __ZN10AVE_MD_SVE6InitRCEv+0x2b8
0xfffffff0086e38bc: mov	x0, x20
0xfffffff0086e38c0: bl	#-377080 ; -> 0xfffffff0086877c8 __Z26AVE_IOP_GetCurrTime_TethysP7AVE_Reg+0xa58
0xfffffff0086e38c4: adrp	x0, #-9129984
0xfffffff0086e38c8: add	x0, x0, #1904                   ; =1904
0xfffffff0086e38cc: mov	x1, x20
0xfffffff0086e38d0: bl	#360728 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
0xfffffff0086e38d4: str	xzr, [x21]
0xfffffff0086e38d8: mov	w0, #96
0xfffffff0086e38dc: mov	w1, #6
0xfffffff0086e38e0: bl	#-315492 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e38e4: cbz	w0, #160 ; -> 0xfffffff0086e3984 __ZN10AVE_MD_SVE6InitRCEv+0x364
0xfffffff0086e38e8: mov	w0, #96
0xfffffff0086e38ec: bl	#-315432 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e38f0: mov	x21, x0
0xfffffff0086e38f4: bl	#168792 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e38f8: mov	x20, x0
0xfffffff0086e38fc: mov	w0, #6
0xfffffff0086e3900: bl	#-315396 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3904: ldr	x8, [x19, #8]
0xfffffff0086e3908: cbz	w21, #56 ; -> 0xfffffff0086e3940 __ZN10AVE_MD_SVE6InitRCEv+0x320
0xfffffff0086e390c: stp	x8, xzr, [sp, #48]
0xfffffff0086e3910: adrp	x8, #-20987904
0xfffffff0086e3914: add	x8, x8, #192                    ; =192
0xfffffff0086e3918: stp	x8, x19, [sp, #32]
0xfffffff0086e391c: adrp	x8, #-20779008
0xfffffff0086e3920: add	x8, x8, #863                    ; =863
0xfffffff0086e3924: stp	x0, x8, [sp, #16]
0xfffffff0086e3928: mov	w8, #96
0xfffffff0086e392c: adrp	x0, #-21020672
0xfffffff0086e3930: add	x0, x0, #2023                   ; =2023
0xfffffff0086e3934: stp	x20, x8, [sp]
0xfffffff0086e3938: bl	#362416 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e393c: b	#72 ; -> 0xfffffff0086e3984 __ZN10AVE_MD_SVE6InitRCEv+0x364
0xfffffff0086e3940: stp	x8, xzr, [sp, #48]
0xfffffff0086e3944: adrp	x8, #-20987904
0xfffffff0086e3948: add	x8, x8, #192                    ; =192
0xfffffff0086e394c: stp	x8, x19, [sp, #32]
0xfffffff0086e3950: adrp	x8, #-20779008
0xfffffff0086e3954: add	x8, x8, #863                    ; =863
0xfffffff0086e3958: stp	x0, x8, [sp, #16]
0xfffffff0086e395c: mov	w8, #96
0xfffffff0086e3960: stp	x20, x8, [sp]
0xfffffff0086e3964: adrp	x0, #-21331968
0xfffffff0086e3968: add	x0, x0, #2064                   ; =2064
0xfffffff0086e396c: adrp	x1, #-9117696
0xfffffff0086e3970: ldr	x1, [x1, #1024]
0xfffffff0086e3974: adrp	x3, #-20414464
0xfffffff0086e3978: add	x3, x3, #2951                   ; =2951
0xfffffff0086e397c: mov	w2, #0
0xfffffff0086e3980: bl	#362120 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3984: mov	w0, #0
0xfffffff0086e3988: ldp	x29, x30, [sp, #96]
0xfffffff0086e398c: ldp	x20, x19, [sp, #80]
0xfffffff0086e3990: ldp	x22, x21, [sp, #64]
0xfffffff0086e3994: add	sp, sp, #112                    ; =112
0xfffffff0086e3998: retab
0xfffffff0086e399c: hint	#34
0xfffffff0086e39a0: pacibsp
0xfffffff0086e39a4: sub	sp, sp, #112                    ; =112
0xfffffff0086e39a8: stp	x22, x21, [sp, #64]
0xfffffff0086e39ac: stp	x20, x19, [sp, #80]
0xfffffff0086e39b0: stp	x29, x30, [sp, #96]
0xfffffff0086e39b4: add	x29, sp, #96                    ; =96
0xfffffff0086e39b8: mov	x19, x0
0xfffffff0086e39bc: mov	w0, #96
0xfffffff0086e39c0: mov	w1, #6
0xfffffff0086e39c4: bl	#-315720 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e39c8: cbz	w0, #160 ; -> 0xfffffff0086e3a68 __ZN10AVE_MD_SVE6InitRCEv+0x448
0xfffffff0086e39cc: mov	w0, #96
0xfffffff0086e39d0: bl	#-315660 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e39d4: mov	x21, x0
0xfffffff0086e39d8: bl	#168564 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e39dc: mov	x20, x0
0xfffffff0086e39e0: mov	w0, #6
0xfffffff0086e39e4: bl	#-315624 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e39e8: ldr	x8, [x19, #8]
0xfffffff0086e39ec: cbz	w21, #56 ; -> 0xfffffff0086e3a24 __ZN10AVE_MD_SVE6InitRCEv+0x404
0xfffffff0086e39f0: stp	x19, x8, [sp, #40]
0xfffffff0086e39f4: adrp	x8, #-20787200
0xfffffff0086e39f8: add	x9, x8, #2898                   ; =2898
0xfffffff0086e39fc: adrp	x8, #-20779008
0xfffffff0086e3a00: add	x8, x8, #863                    ; =863
0xfffffff0086e3a04: stp	x8, x9, [sp, #24]
0xfffffff0086e3a08: str	x0, [sp, #16]
0xfffffff0086e3a0c: mov	w8, #96
0xfffffff0086e3a10: adrp	x0, #-21020672
0xfffffff0086e3a14: add	x0, x0, #1935                   ; =1935
0xfffffff0086e3a18: stp	x20, x8, [sp]
0xfffffff0086e3a1c: bl	#362188 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3a20: b	#72 ; -> 0xfffffff0086e3a68 __ZN10AVE_MD_SVE6InitRCEv+0x448
0xfffffff0086e3a24: stp	x19, x8, [sp, #40]
0xfffffff0086e3a28: adrp	x8, #-20787200
0xfffffff0086e3a2c: add	x9, x8, #2898                   ; =2898
0xfffffff0086e3a30: adrp	x8, #-20779008
0xfffffff0086e3a34: add	x8, x8, #863                    ; =863
0xfffffff0086e3a38: stp	x8, x9, [sp, #24]
0xfffffff0086e3a3c: mov	w8, #96
0xfffffff0086e3a40: stp	x8, x0, [sp, #8]
0xfffffff0086e3a44: str	x20, [sp]
0xfffffff0086e3a48: adrp	x0, #-21331968
0xfffffff0086e3a4c: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3a50: adrp	x1, #-9117696
0xfffffff0086e3a54: ldr	x1, [x1, #1024]
0xfffffff0086e3a58: adrp	x3, #-20410368
0xfffffff0086e3a5c: add	x3, x3, #1191                   ; =1191
0xfffffff0086e3a60: mov	w2, #0
0xfffffff0086e3a64: bl	#361892 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3a68: ldr	x8, [x19, #48]
0xfffffff0086e3a6c: ldr	w8, [x8, #20]
0xfffffff0086e3a70: cbz	w8, #16 ; -> 0xfffffff0086e3a80 __ZN10AVE_MD_SVE6InitRCEv+0x460
0xfffffff0086e3a74: mov	x0, x19
0xfffffff0086e3a78: bl	#9768 ; -> 0xfffffff0086e60a0 __ZN10AVE_MD_SVE18ResetSVEParallelRCEv+0x674
0xfffffff0086e3a7c: b	#12 ; -> 0xfffffff0086e3a88 __ZN10AVE_MD_SVE6InitRCEv+0x468
0xfffffff0086e3a80: mov	x0, x19
0xfffffff0086e3a84: bl	#3196 ; -> 0xfffffff0086e4700 __ZN10AVE_MD_SVE19InitSVESequentialRCEv+0xbb4
0xfffffff0086e3a88: mov	w0, #96
0xfffffff0086e3a8c: mov	w1, #6
0xfffffff0086e3a90: bl	#-315924 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0086e3a94: cbz	w0, #160 ; -> 0xfffffff0086e3b34 __ZN10AVE_MD_SVE6InitRCEv+0x514
0xfffffff0086e3a98: mov	w0, #96
0xfffffff0086e3a9c: bl	#-315864 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0086e3aa0: mov	x21, x0
0xfffffff0086e3aa4: bl	#168360 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0086e3aa8: mov	x20, x0
0xfffffff0086e3aac: mov	w0, #6
0xfffffff0086e3ab0: bl	#-315828 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0086e3ab4: ldr	x8, [x19, #8]
0xfffffff0086e3ab8: cbz	w21, #56 ; -> 0xfffffff0086e3af0 __ZN10AVE_MD_SVE6InitRCEv+0x4d0
0xfffffff0086e3abc: stp	x8, xzr, [sp, #48]
0xfffffff0086e3ac0: adrp	x8, #-20787200
0xfffffff0086e3ac4: add	x8, x8, #2898                   ; =2898
0xfffffff0086e3ac8: stp	x8, x19, [sp, #32]
0xfffffff0086e3acc: adrp	x8, #-20779008
0xfffffff0086e3ad0: add	x8, x8, #863                    ; =863
0xfffffff0086e3ad4: stp	x0, x8, [sp, #16]
0xfffffff0086e3ad8: mov	w8, #96
0xfffffff0086e3adc: adrp	x0, #-21020672
0xfffffff0086e3ae0: add	x0, x0, #2023                   ; =2023
0xfffffff0086e3ae4: stp	x20, x8, [sp]
0xfffffff0086e3ae8: bl	#361984 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0086e3aec: b	#72 ; -> 0xfffffff0086e3b34 __ZN10AVE_MD_SVE6InitRCEv+0x514
0xfffffff0086e3af0: stp	x8, xzr, [sp, #48]
0xfffffff0086e3af4: adrp	x8, #-20787200
0xfffffff0086e3af8: add	x8, x8, #2898                   ; =2898
0xfffffff0086e3afc: stp	x8, x19, [sp, #32]
0xfffffff0086e3b00: adrp	x8, #-20779008
0xfffffff0086e3b04: add	x8, x8, #863                    ; =863
0xfffffff0086e3b08: stp	x0, x8, [sp, #16]
0xfffffff0086e3b0c: mov	w8, #96
0xfffffff0086e3b10: stp	x20, x8, [sp]
0xfffffff0086e3b14: adrp	x0, #-21331968
0xfffffff0086e3b18: add	x0, x0, #2064                   ; =2064
0xfffffff0086e3b1c: adrp	x1, #-9117696
0xfffffff0086e3b20: ldr	x1, [x1, #1024]
0xfffffff0086e3b24: adrp	x3, #-20410368
0xfffffff0086e3b28: add	x3, x3, #1228                   ; =1228
0xfffffff0086e3b2c: mov	w2, #0
0xfffffff0086e3b30: bl	#361688 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0086e3b34: mov	w0, #0
0xfffffff0086e3b38: ldp	x29, x30, [sp, #96]
0xfffffff0086e3b3c: ldp	x20, x19, [sp, #80]
0xfffffff0086e3b40: ldp	x22, x21, [sp, #64]
0xfffffff0086e3b44: add	sp, sp, #112                    ; =112
0xfffffff0086e3b48: retab
