fffffff0096a3400: bl	0xfffffff0096a2db0                                    ; _OUTLINED_FUNCTION_0
fffffff0096a3404: bti	c
fffffff0096a3408: pacibsp
fffffff0096a340c: sub	sp, sp, #0x50
fffffff0096a3410: stp	x20, x19, [sp, #48]
fffffff0096a3414: stp	x29, x30, [sp, #64]
fffffff0096a3418: add	x29, sp, #0x40
fffffff0096a341c: mov	x19, x2
fffffff0096a3420: ldr	x20, [x0, #3120]
fffffff0096a3424: ldr	x16, [x0]
fffffff0096a3428: autda	x16, x1
fffffff0096a342c: mov	x17, #0x570                 	// #1392
fffffff0096a3430: add	x16, x16, x17
fffffff0096a3434: ldr	x8, [x16]
fffffff0096a3438: mov	x1, x2
fffffff0096a343c: movk	x16, #0x15fd, lsl #48
fffffff0096a3440: blraa	x8, x16
fffffff0096a3444: mov	x1, x30
fffffff0096a3448: bl	0xfffffff0096a2e1c                                    ; _OUTLINED_FUNCTION_2
fffffff0096a344c: mov	x30, x1
fffffff0096a3450: mov	w9, #0x46f                 	// #1135
fffffff0096a3454: bl	0xfffffff0096a2db0                                    ; _OUTLINED_FUNCTION_0
fffffff0096a3458: bti	c
fffffff0096a345c: pacibsp
fffffff0096a3460: sub	sp, sp, #0x50
fffffff0096a3464: stp	x20, x19, [sp, #48]
fffffff0096a3468: stp	x29, x30, [sp, #64]
fffffff0096a346c: add	x29, sp, #0x40
fffffff0096a3470: mov	x19, x2
fffffff0096a3474: ldr	x20, [x0, #3120]
fffffff0096a3478: ldr	x16, [x0]
fffffff0096a347c: autda	x16, x1
fffffff0096a3480: mov	x17, #0x570                 	// #1392
fffffff0096a3484: add	x16, x16, x17
fffffff0096a3488: ldr	x8, [x16]
fffffff0096a348c: mov	x1, x2
fffffff0096a3490: movk	x16, #0x15fd, lsl #48
fffffff0096a3494: blraa	x8, x16
fffffff0096a3498: mov	x1, x30
fffffff0096a349c: bl	0xfffffff0096a2e1c                                    ; _OUTLINED_FUNCTION_2
fffffff0096a34a0: mov	x30, x1
fffffff0096a34a4: mov	w9, #0x49c                 	// #1180
fffffff0096a34a8: bl	0xfffffff0096a2db0                                    ; _OUTLINED_FUNCTION_0
fffffff0096a34ac: bti	c
fffffff0096a34b0: pacibsp
fffffff0096a34b4: sub	sp, sp, #0x50
fffffff0096a34b8: stp	x20, x19, [sp, #48]
fffffff0096a34bc: stp	x29, x30, [sp, #64]
fffffff0096a34c0: add	x29, sp, #0x40
fffffff0096a34c4: mov	x19, x0
fffffff0096a34c8: ldr	x20, [x0, #3120]
fffffff0096a34cc: ldr	x16, [x1]
fffffff0096a34d0: mov	x17, x1
fffffff0096a34d4: movk	x17, #0xcda1, lsl #48
fffffff0096a34d8: autda	x16, x17
fffffff0096a34dc: ldr	x8, [x16, #232]!
fffffff0096a34e0: mov	x0, x1
fffffff0096a34e4: movk	x16, #0x529a, lsl #48
fffffff0096a34e8: blraa	x8, x16
fffffff0096a34ec: mov	w8, #0xc22                 	// #3106
fffffff0096a34f0: str	x8, [sp, #32]
fffffff0096a34f4: adrp	x8, 0xfffffff0077b3000
fffffff0096a34f8: add	x8, x8, #0x61                                        ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a34fc: stp	x0, x8, [sp, #16]
fffffff0096a3500: stp	x20, x19, [sp]
fffffff0096a3504: adrp	x0, 0xfffffff0077b4000
fffffff0096a3508: add	x0, x0, #0x16e                                       ; STR ""%s (%p): Max spurious DART interrupts: interrupt index %d" @%s:%d" @0xfffffff0077b416e
fffffff0096a350c: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff0096a3510: adrp	x17, 0xfffffff008099000
fffffff0096a3514: add	x17, x17, #0x468                                     ; ADDR 0xfffffff008099468
fffffff0096a3518: ldr	x16, [x17]
fffffff0096a351c: braa	x16, x17
fffffff0096a3520: adrp	x17, 0xfffffff008099000
fffffff0096a3524: add	x17, x17, #0x470                                     ; ADDR 0xfffffff008099470
fffffff0096a3528: ldr	x16, [x17]
fffffff0096a352c: braa	x16, x17
fffffff0096a3530: adrp	x17, 0xfffffff008099000
fffffff0096a3534: add	x17, x17, #0x478                                     ; ADDR 0xfffffff008099478
fffffff0096a3538: ldr	x16, [x17]
fffffff0096a353c: braa	x16, x17
fffffff0096a3540: adrp	x17, 0xfffffff008099000
fffffff0096a3544: add	x17, x17, #0x480                                     ; ADDR 0xfffffff008099480
fffffff0096a3548: ldr	x16, [x17]
fffffff0096a354c: braa	x16, x17
fffffff0096a3550: adrp	x17, 0xfffffff008099000
fffffff0096a3554: add	x17, x17, #0x488                                     ; ADDR 0xfffffff008099488
fffffff0096a3558: ldr	x16, [x17]
fffffff0096a355c: braa	x16, x17
fffffff0096a3560: adrp	x17, 0xfffffff008099000
fffffff0096a3564: add	x17, x17, #0x490                                     ; ADDR 0xfffffff008099490
fffffff0096a3568: ldr	x16, [x17]
fffffff0096a356c: braa	x16, x17
fffffff0096a3570: adrp	x17, 0xfffffff008099000
fffffff0096a3574: add	x17, x17, #0x498                                     ; ADDR 0xfffffff008099498
fffffff0096a3578: ldr	x16, [x17]
fffffff0096a357c: braa	x16, x17
fffffff0096a3580: adrp	x17, 0xfffffff008099000
fffffff0096a3584: add	x17, x17, #0x4a0                                     ; ADDR 0xfffffff0080994a0
fffffff0096a3588: ldr	x16, [x17]
fffffff0096a358c: braa	x16, x17
fffffff0096a3590: adrp	x17, 0xfffffff008099000
fffffff0096a3594: add	x17, x17, #0x4a8                                     ; ADDR 0xfffffff0080994a8
fffffff0096a3598: ldr	x16, [x17]
fffffff0096a359c: braa	x16, x17
fffffff0096a35a0: adrp	x17, 0xfffffff008099000
fffffff0096a35a4: add	x17, x17, #0x4b0                                     ; ADDR 0xfffffff0080994b0
fffffff0096a35a8: ldr	x16, [x17]
fffffff0096a35ac: braa	x16, x17
fffffff0096a35b0: adrp	x17, 0xfffffff008099000
fffffff0096a35b4: add	x17, x17, #0x4b8                                     ; ADDR 0xfffffff0080994b8
fffffff0096a35b8: ldr	x16, [x17]
fffffff0096a35bc: braa	x16, x17
fffffff0096a35c0: adrp	x17, 0xfffffff008099000
fffffff0096a35c4: add	x17, x17, #0x4c0                                     ; ADDR 0xfffffff0080994c0
fffffff0096a35c8: ldr	x16, [x17]
fffffff0096a35cc: braa	x16, x17
fffffff0096a35d0: adrp	x17, 0xfffffff008099000
fffffff0096a35d4: add	x17, x17, #0x4c8                                     ; ADDR 0xfffffff0080994c8
fffffff0096a35d8: ldr	x16, [x17]
fffffff0096a35dc: braa	x16, x17
fffffff0096a35e0: adrp	x17, 0xfffffff008099000
fffffff0096a35e4: add	x17, x17, #0x4d0                                     ; ADDR 0xfffffff0080994d0
fffffff0096a35e8: ldr	x16, [x17]
fffffff0096a35ec: braa	x16, x17
fffffff0096a35f0: adrp	x17, 0xfffffff008099000
fffffff0096a35f4: add	x17, x17, #0x4d8                                     ; ADDR 0xfffffff0080994d8
fffffff0096a35f8: ldr	x16, [x17]
fffffff0096a35fc: braa	x16, x17
fffffff0096a3600: adrp	x17, 0xfffffff008099000
fffffff0096a3604: add	x17, x17, #0x4e0                                     ; ADDR 0xfffffff0080994e0
fffffff0096a3608: ldr	x16, [x17]
fffffff0096a360c: braa	x16, x17
fffffff0096a3610: adrp	x17, 0xfffffff008099000
fffffff0096a3614: add	x17, x17, #0x4e8                                     ; ADDR 0xfffffff0080994e8
fffffff0096a3618: ldr	x16, [x17]
fffffff0096a361c: braa	x16, x17
fffffff0096a3620: adrp	x17, 0xfffffff008099000
fffffff0096a3624: add	x17, x17, #0x4f0                                     ; ADDR 0xfffffff0080994f0
fffffff0096a3628: ldr	x16, [x17]
fffffff0096a362c: braa	x16, x17
fffffff0096a3630: adrp	x17, 0xfffffff008099000
fffffff0096a3634: add	x17, x17, #0x4f8                                     ; ADDR 0xfffffff0080994f8
fffffff0096a3638: ldr	x16, [x17]
fffffff0096a363c: braa	x16, x17
fffffff0096a3640: adrp	x17, 0xfffffff008099000
fffffff0096a3644: add	x17, x17, #0x500                                     ; ADDR 0xfffffff008099500
fffffff0096a3648: ldr	x16, [x17]
fffffff0096a364c: braa	x16, x17
fffffff0096a3650: adrp	x17, 0xfffffff008099000
fffffff0096a3654: add	x17, x17, #0x508                                     ; ADDR 0xfffffff008099508
fffffff0096a3658: ldr	x16, [x17]
fffffff0096a365c: braa	x16, x17
fffffff0096a3660: adrp	x17, 0xfffffff008099000
fffffff0096a3664: add	x17, x17, #0x510                                     ; ADDR 0xfffffff008099510
fffffff0096a3668: ldr	x16, [x17]
fffffff0096a366c: braa	x16, x17
fffffff0096a3670: adrp	x17, 0xfffffff008099000
fffffff0096a3674: add	x17, x17, #0x518                                     ; ADDR 0xfffffff008099518
fffffff0096a3678: ldr	x16, [x17]
fffffff0096a367c: braa	x16, x17
fffffff0096a3680: adrp	x17, 0xfffffff008099000
fffffff0096a3684: add	x17, x17, #0x520                                     ; ADDR 0xfffffff008099520
fffffff0096a3688: ldr	x16, [x17]
fffffff0096a368c: braa	x16, x17
fffffff0096a3690: adrp	x17, 0xfffffff008099000
fffffff0096a3694: add	x17, x17, #0x528                                     ; ADDR 0xfffffff008099528
fffffff0096a3698: ldr	x16, [x17]
fffffff0096a369c: braa	x16, x17
fffffff0096a36a0: adrp	x17, 0xfffffff008099000
fffffff0096a36a4: add	x17, x17, #0x530                                     ; ADDR 0xfffffff008099530
fffffff0096a36a8: ldr	x16, [x17]
fffffff0096a36ac: braa	x16, x17
fffffff0096a36b0: adrp	x17, 0xfffffff008099000
fffffff0096a36b4: add	x17, x17, #0x538                                     ; ADDR 0xfffffff008099538
fffffff0096a36b8: ldr	x16, [x17]
fffffff0096a36bc: braa	x16, x17
fffffff0096a36c0: adrp	x17, 0xfffffff008099000
fffffff0096a36c4: add	x17, x17, #0x540                                     ; ADDR 0xfffffff008099540
fffffff0096a36c8: ldr	x16, [x17]
fffffff0096a36cc: braa	x16, x17
fffffff0096a36d0: adrp	x17, 0xfffffff008099000
fffffff0096a36d4: add	x17, x17, #0x548                                     ; ADDR 0xfffffff008099548
fffffff0096a36d8: ldr	x16, [x17]
fffffff0096a36dc: braa	x16, x17
fffffff0096a36e0: adrp	x17, 0xfffffff008099000
fffffff0096a36e4: add	x17, x17, #0x550                                     ; ADDR 0xfffffff008099550
fffffff0096a36e8: ldr	x16, [x17]
fffffff0096a36ec: braa	x16, x17
fffffff0096a36f0: adrp	x17, 0xfffffff008099000
fffffff0096a36f4: add	x17, x17, #0x558                                     ; ADDR 0xfffffff008099558
fffffff0096a36f8: ldr	x16, [x17]
fffffff0096a36fc: braa	x16, x17
fffffff0096a3700: adrp	x17, 0xfffffff008099000
fffffff0096a3704: add	x17, x17, #0x560                                     ; STR "d" @0xfffffff008099560
fffffff0096a3708: ldr	x16, [x17]
fffffff0096a370c: braa	x16, x17
fffffff0096a3710: adrp	x17, 0xfffffff008099000
fffffff0096a3714: add	x17, x17, #0x568                                     ; ADDR 0xfffffff008099568
fffffff0096a3718: ldr	x16, [x17]
fffffff0096a371c: braa	x16, x17
fffffff0096a3720: adrp	x17, 0xfffffff008099000
fffffff0096a3724: add	x17, x17, #0x570                                     ; ADDR 0xfffffff008099570
fffffff0096a3728: ldr	x16, [x17]
fffffff0096a372c: braa	x16, x17
fffffff0096a3730: adrp	x17, 0xfffffff008099000
fffffff0096a3734: add	x17, x17, #0x578                                     ; ADDR 0xfffffff008099578
fffffff0096a3738: ldr	x16, [x17]
fffffff0096a373c: braa	x16, x17
fffffff0096a3740: adrp	x17, 0xfffffff008099000
fffffff0096a3744: add	x17, x17, #0x580                                     ; ADDR 0xfffffff008099580
fffffff0096a3748: ldr	x16, [x17]
fffffff0096a374c: braa	x16, x17
fffffff0096a3750: adrp	x17, 0xfffffff008099000
fffffff0096a3754: add	x17, x17, #0x588                                     ; ADDR 0xfffffff008099588
fffffff0096a3758: ldr	x16, [x17]
fffffff0096a375c: braa	x16, x17
fffffff0096a3760: adrp	x17, 0xfffffff008099000
fffffff0096a3764: add	x17, x17, #0x590                                     ; ADDR 0xfffffff008099590
fffffff0096a3768: ldr	x16, [x17]
fffffff0096a376c: braa	x16, x17
fffffff0096a3770: adrp	x17, 0xfffffff008099000
fffffff0096a3774: add	x17, x17, #0x598                                     ; STR "`a" @0xfffffff008099598
fffffff0096a3778: ldr	x16, [x17]
fffffff0096a377c: braa	x16, x17
fffffff0096a3780: adrp	x17, 0xfffffff008099000
fffffff0096a3784: add	x17, x17, #0x5a0                                     ; ADDR 0xfffffff0080995a0
fffffff0096a3788: ldr	x16, [x17]
fffffff0096a378c: braa	x16, x17
fffffff0096a3790: adrp	x17, 0xfffffff008099000
fffffff0096a3794: add	x17, x17, #0x5a8                                     ; ADDR 0xfffffff0080995a8
fffffff0096a3798: ldr	x16, [x17]
fffffff0096a379c: braa	x16, x17
fffffff0096a37a0: adrp	x17, 0xfffffff008099000
fffffff0096a37a4: add	x17, x17, #0x5b0                                     ; ADDR 0xfffffff0080995b0
fffffff0096a37a8: ldr	x16, [x17]
fffffff0096a37ac: braa	x16, x17
fffffff0096a37b0: adrp	x17, 0xfffffff008099000
fffffff0096a37b4: add	x17, x17, #0x5b8                                     ; ADDR 0xfffffff0080995b8
fffffff0096a37b8: ldr	x16, [x17]
fffffff0096a37bc: braa	x16, x17
