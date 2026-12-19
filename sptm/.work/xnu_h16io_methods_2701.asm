fffffff0096a34ac: bti c
fffffff0096a34b0: pacibsp
fffffff0096a34b4: sub sp, sp, #0x50
fffffff0096a34b8: stp x20, x19, [sp, #48]
fffffff0096a34bc: stp x29, x30, [sp, #64]
fffffff0096a34c0: add x29, sp, #0x40
fffffff0096a34c4: mov x19, x0
fffffff0096a34c8: ldr x20, [x0, #3120]
fffffff0096a34cc: ldr x16, [x1]
fffffff0096a34d0: mov x17, x1
fffffff0096a34d4: movk x17, #0xcda1, lsl #48
fffffff0096a34d8: autda x16, x17
fffffff0096a34dc: ldr x8, [x16, #232]!
fffffff0096a34e0: mov x0, x1
fffffff0096a34e4: movk x16, #0x529a, lsl #48
fffffff0096a34e8: blraa x8, x16
fffffff0096a34ec: mov w8, #0xc22
fffffff0096a34f0: str x8, [sp, #32]
fffffff0096a34f4: adrp x8, 0xfffffff0077b3000            ; page @0xfffffff0077b3000
fffffff0096a34f8: add x8, x8, #0x61                      ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff0096a34fc: stp x0, x8, [sp, #16]
fffffff0096a3500: stp x20, x19, [sp]
fffffff0096a3504: adrp x0, 0xfffffff0077b4000            ; page @0xfffffff0077b4000
fffffff0096a3508: add x0, x0, #0x16e                     ; STR ""%s (%p): Max spurious DART interrupts: interrupt index %d" @%s:%d" @0xfffffff0077b416e
fffffff0096a350c: bl 0xfffffff0096a3770                  ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x2c4
fffffff0096a3510: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3514: add x17, x17, #0x468                   ; ADDR @0xfffffff008099468
fffffff0096a3518: ldr x16, [x17]                         ; MEM @0xfffffff008099468 = 0x8011000003ebc444
fffffff0096a351c: braa x16, x17
fffffff0096a3520: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3524: add x17, x17, #0x470                   ; ADDR @0xfffffff008099470
fffffff0096a3528: ldr x16, [x17]                         ; MEM @0xfffffff008099470 = 0x8011000003ebbd2c
fffffff0096a352c: braa x16, x17
fffffff0096a3530: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3534: add x17, x17, #0x478                   ; ADDR @0xfffffff008099478
fffffff0096a3538: ldr x16, [x17]                         ; MEM @0xfffffff008099478 = 0x8011000003ebc224
fffffff0096a353c: braa x16, x17
fffffff0096a3540: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3544: add x17, x17, #0x480                   ; ADDR @0xfffffff008099480
fffffff0096a3548: ldr x16, [x17]                         ; MEM @0xfffffff008099480 = 0x8011000003ebcacc
fffffff0096a354c: braa x16, x17
fffffff0096a3550: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3554: add x17, x17, #0x488                   ; ADDR @0xfffffff008099488
fffffff0096a3558: ldr x16, [x17]                         ; MEM @0xfffffff008099488 = 0x80110000037e1fe0
fffffff0096a355c: braa x16, x17
fffffff0096a3560: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3564: add x17, x17, #0x490                   ; ADDR @0xfffffff008099490
fffffff0096a3568: ldr x16, [x17]                         ; MEM @0xfffffff008099490 = 0x80110000037e2b18
fffffff0096a356c: braa x16, x17
fffffff0096a3570: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3574: add x17, x17, #0x498                   ; ADDR @0xfffffff008099498
fffffff0096a3578: ldr x16, [x17]                         ; MEM @0xfffffff008099498 = 0x8011000003ebc45c
fffffff0096a357c: braa x16, x17
fffffff0096a3580: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3584: add x17, x17, #0x4a0                   ; ADDR @0xfffffff0080994a0
fffffff0096a3588: ldr x16, [x17]                         ; MEM @0xfffffff0080994a0 = 0x8011000003ebbb30
fffffff0096a358c: braa x16, x17
fffffff0096a3590: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3594: add x17, x17, #0x4a8                   ; ADDR @0xfffffff0080994a8
fffffff0096a3598: ldr x16, [x17]                         ; MEM @0xfffffff0080994a8 = 0x8011000003ebc20c
fffffff0096a359c: braa x16, x17
fffffff0096a35a0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35a4: add x17, x17, #0x4b0                   ; ADDR @0xfffffff0080994b0
fffffff0096a35a8: ldr x16, [x17]                         ; MEM @0xfffffff0080994b0 = 0x8011000003ebcbf0
fffffff0096a35ac: braa x16, x17
fffffff0096a35b0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35b4: add x17, x17, #0x4b8                   ; ADDR @0xfffffff0080994b8
fffffff0096a35b8: ldr x16, [x17]                         ; MEM @0xfffffff0080994b8 = 0x8011000003e4e3d0
fffffff0096a35bc: braa x16, x17
fffffff0096a35c0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35c4: add x17, x17, #0x4c0                   ; ADDR @0xfffffff0080994c0
fffffff0096a35c8: ldr x16, [x17]                         ; MEM @0xfffffff0080994c0 = 0x8011000003e4e3c0
fffffff0096a35cc: braa x16, x17
fffffff0096a35d0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35d4: add x17, x17, #0x4c8                   ; ADDR @0xfffffff0080994c8
fffffff0096a35d8: ldr x16, [x17]                         ; MEM @0xfffffff0080994c8 = 0x8011000003e521f4
fffffff0096a35dc: braa x16, x17
fffffff0096a35e0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35e4: add x17, x17, #0x4d0                   ; ADDR @0xfffffff0080994d0
fffffff0096a35e8: ldr x16, [x17]                         ; MEM @0xfffffff0080994d0 = 0x8011000003e52190
fffffff0096a35ec: braa x16, x17
fffffff0096a35f0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a35f4: add x17, x17, #0x4d8                   ; ADDR @0xfffffff0080994d8
fffffff0096a35f8: ldr x16, [x17]                         ; MEM @0xfffffff0080994d8 = 0x8011000003e4eb4c
fffffff0096a35fc: braa x16, x17
fffffff0096a3600: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3604: add x17, x17, #0x4e0                   ; ADDR @0xfffffff0080994e0
fffffff0096a3608: ldr x16, [x17]                         ; MEM @0xfffffff0080994e0 = 0x8011000003e4f6d4
fffffff0096a360c: braa x16, x17
fffffff0096a3610: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3614: add x17, x17, #0x4e8                   ; ADDR @0xfffffff0080994e8
fffffff0096a3618: ldr x16, [x17]                         ; MEM @0xfffffff0080994e8 = 0x8011000003f19b30
fffffff0096a361c: braa x16, x17
fffffff0096a3620: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3624: add x17, x17, #0x4f0                   ; ADDR @0xfffffff0080994f0
fffffff0096a3628: ldr x16, [x17]                         ; MEM @0xfffffff0080994f0 = 0x8011000003f23fdc
fffffff0096a362c: braa x16, x17
fffffff0096a3630: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3634: add x17, x17, #0x4f8                   ; ADDR @0xfffffff0080994f8
fffffff0096a3638: ldr x16, [x17]                         ; MEM @0xfffffff0080994f8 = 0x8011000003ec3b00
fffffff0096a363c: braa x16, x17
fffffff0096a3640: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3644: add x17, x17, #0x500                   ; ADDR @0xfffffff008099500
fffffff0096a3648: ldr x16, [x17]                         ; MEM @0xfffffff008099500 = 0x8011000003e4ecf4
fffffff0096a364c: braa x16, x17
fffffff0096a3650: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3654: add x17, x17, #0x508                   ; ADDR @0xfffffff008099508
fffffff0096a3658: ldr x16, [x17]                         ; MEM @0xfffffff008099508 = 0x80110000014a6b64
fffffff0096a365c: braa x16, x17
fffffff0096a3660: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3664: add x17, x17, #0x510                   ; ADDR @0xfffffff008099510
fffffff0096a3668: ldr x16, [x17]                         ; MEM @0xfffffff008099510 = 0x8011000003f1d218
fffffff0096a366c: braa x16, x17
fffffff0096a3670: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3674: add x17, x17, #0x518                   ; ADDR @0xfffffff008099518
fffffff0096a3678: ldr x16, [x17]                         ; MEM @0xfffffff008099518 = 0x8011000002cbca54
fffffff0096a367c: braa x16, x17
fffffff0096a3680: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3684: add x17, x17, #0x520                   ; ADDR @0xfffffff008099520
fffffff0096a3688: ldr x16, [x17]                         ; MEM @0xfffffff008099520 = 0x8011000002cbcf7c
fffffff0096a368c: braa x16, x17
fffffff0096a3690: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3694: add x17, x17, #0x528                   ; ADDR @0xfffffff008099528
fffffff0096a3698: ldr x16, [x17]                         ; MEM @0xfffffff008099528 = 0x8011000002cbcf30
fffffff0096a369c: braa x16, x17
fffffff0096a36a0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36a4: add x17, x17, #0x530                   ; ADDR @0xfffffff008099530
fffffff0096a36a8: ldr x16, [x17]                         ; MEM @0xfffffff008099530 = 0x8011000002cbae5c
fffffff0096a36ac: braa x16, x17
fffffff0096a36b0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36b4: add x17, x17, #0x538                   ; ADDR @0xfffffff008099538
fffffff0096a36b8: ldr x16, [x17]                         ; MEM @0xfffffff008099538 = 0x8011000002cbca48
fffffff0096a36bc: braa x16, x17
fffffff0096a36c0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36c4: add x17, x17, #0x540                   ; ADDR @0xfffffff008099540
fffffff0096a36c8: ldr x16, [x17]                         ; MEM @0xfffffff008099540 = 0x8011000002cba2f4
fffffff0096a36cc: braa x16, x17
fffffff0096a36d0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36d4: add x17, x17, #0x548                   ; ADDR @0xfffffff008099548
fffffff0096a36d8: ldr x16, [x17]                         ; MEM @0xfffffff008099548 = 0x8011000002cba338
fffffff0096a36dc: braa x16, x17
fffffff0096a36e0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36e4: add x17, x17, #0x550                   ; ADDR @0xfffffff008099550
fffffff0096a36e8: ldr x16, [x17]                         ; MEM @0xfffffff008099550 = 0x8011000003e84be8
fffffff0096a36ec: braa x16, x17
fffffff0096a36f0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a36f4: add x17, x17, #0x558                   ; ADDR @0xfffffff008099558
fffffff0096a36f8: ldr x16, [x17]                         ; MEM @0xfffffff008099558 = 0x8011000003e8e0a8
fffffff0096a36fc: braa x16, x17
fffffff0096a3700: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3704: add x17, x17, #0x560                   ; STR "d" @0xfffffff008099560
fffffff0096a3708: ldr x16, [x17]                         ; MEM @0xfffffff008099560 = 0x8011000003e50064
fffffff0096a370c: braa x16, x17
fffffff0096a3710: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3714: add x17, x17, #0x568                   ; ADDR @0xfffffff008099568
fffffff0096a3718: ldr x16, [x17]                         ; MEM @0xfffffff008099568 = 0x8011000002cbcefc
fffffff0096a371c: braa x16, x17
fffffff0096a3720: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3724: add x17, x17, #0x570                   ; ADDR @0xfffffff008099570
fffffff0096a3728: ldr x16, [x17]                         ; MEM @0xfffffff008099570 = 0x80110000040055dc
fffffff0096a372c: braa x16, x17
fffffff0096a3730: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3734: add x17, x17, #0x578                   ; ADDR @0xfffffff008099578
fffffff0096a3738: ldr x16, [x17]                         ; MEM @0xfffffff008099578 = 0x801100000401ecc0
fffffff0096a373c: braa x16, x17
fffffff0096a3740: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3744: add x17, x17, #0x580                   ; ADDR @0xfffffff008099580
fffffff0096a3748: ldr x16, [x17]                         ; MEM @0xfffffff008099580 = 0x8011000003fd088c
fffffff0096a374c: braa x16, x17
fffffff0096a3750: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3754: add x17, x17, #0x588                   ; ADDR @0xfffffff008099588
fffffff0096a3758: ldr x16, [x17]                         ; MEM @0xfffffff008099588 = 0x801100000401eb10
fffffff0096a375c: braa x16, x17
fffffff0096a3760: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3764: add x17, x17, #0x590                   ; ADDR @0xfffffff008099590
fffffff0096a3768: ldr x16, [x17]                         ; MEM @0xfffffff008099590 = 0x801100000394f5b0
fffffff0096a376c: braa x16, x17
fffffff0096a3770: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3774: add x17, x17, #0x598                   ; STR "`a" @0xfffffff008099598
fffffff0096a3778: ldr x16, [x17]                         ; MEM @0xfffffff008099598 = 0x8011000004006160
fffffff0096a377c: braa x16, x17
fffffff0096a3780: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3784: add x17, x17, #0x5a0                   ; ADDR @0xfffffff0080995a0
fffffff0096a3788: ldr x16, [x17]                         ; MEM @0xfffffff0080995a0 = 0x801100000393d97c
fffffff0096a378c: braa x16, x17
fffffff0096a3790: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3794: add x17, x17, #0x5a8                   ; ADDR @0xfffffff0080995a8
fffffff0096a3798: ldr x16, [x17]                         ; MEM @0xfffffff0080995a8 = 0x801100000393dc04
fffffff0096a379c: braa x16, x17
fffffff0096a37a0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37a4: add x17, x17, #0x5b0                   ; ADDR @0xfffffff0080995b0
fffffff0096a37a8: ldr x16, [x17]                         ; MEM @0xfffffff0080995b0 = 0x801100000393da24
fffffff0096a37ac: braa x16, x17
fffffff0096a37b0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37b4: add x17, x17, #0x5b8                   ; ADDR @0xfffffff0080995b8
fffffff0096a37b8: ldr x16, [x17]                         ; MEM @0xfffffff0080995b8 = 0x801100000393dbf0
fffffff0096a37bc: braa x16, x17
fffffff0096a37c0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37c4: add x17, x17, #0x5c0                   ; ADDR @0xfffffff0080995c0
fffffff0096a37c8: ldr x16, [x17]                         ; MEM @0xfffffff0080995c0 = 0x801100000393da5c
fffffff0096a37cc: braa x16, x17
fffffff0096a37d0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37d4: add x17, x17, #0x5c8                   ; ADDR @0xfffffff0080995c8
fffffff0096a37d8: ldr x16, [x17]                         ; MEM @0xfffffff0080995c8 = 0x8011000003928478
fffffff0096a37dc: braa x16, x17
fffffff0096a37e0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37e4: add x17, x17, #0x5d0                   ; ADDR @0xfffffff0080995d0
fffffff0096a37e8: ldr x16, [x17]                         ; MEM @0xfffffff0080995d0 = 0x8011000003d2788c
fffffff0096a37ec: braa x16, x17
fffffff0096a37f0: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a37f4: add x17, x17, #0x5d8                   ; ADDR @0xfffffff0080995d8
fffffff0096a37f8: ldr x16, [x17]                         ; MEM @0xfffffff0080995d8 = 0x80110000039607e4
fffffff0096a37fc: braa x16, x17
fffffff0096a3800: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3804: add x17, x17, #0x5e0                   ; ADDR @0xfffffff0080995e0
fffffff0096a3808: ldr x16, [x17]                         ; MEM @0xfffffff0080995e0 = 0x8011000003963e6c
fffffff0096a380c: braa x16, x17
fffffff0096a3810: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3814: add x17, x17, #0x5e8                   ; ADDR @0xfffffff0080995e8
fffffff0096a3818: ldr x16, [x17]                         ; MEM @0xfffffff0080995e8 = 0x8011000003963f14
fffffff0096a381c: braa x16, x17
fffffff0096a3820: adrp x17, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3824: add x17, x17, #0x5f0                   ; ADDR @0xfffffff0080995f0
fffffff0096a3828: ldr x16, [x17]                         ; MEM @0xfffffff0080995f0 = 0x80110000039640a8
fffffff0096a382c: braa x16, x17
fffffff0096a3830: bti c
fffffff0096a3834: pacibsp
fffffff0096a3838: stp x29, x30, [sp, #-16]!
fffffff0096a383c: mov x29, sp
fffffff0096a3840: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3844: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a3848: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a384c: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a3850: mov w3, #0x120
fffffff0096a3854: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a3858: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a385c: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a3860: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a3864: mov x17, x0
fffffff0096a3868: movk x17, #0xcda1, lsl #48
fffffff0096a386c: pacda x16, x17
fffffff0096a3870: str x16, [x0]                          ; MEM @0xfffffff0077b416e
fffffff0096a3874: ldp x29, x30, [sp], #16
fffffff0096a3878: retab
fffffff0096a387c: bti c
fffffff0096a3880: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a3884: bti c
fffffff0096a3888: pacibsp
fffffff0096a388c: stp x29, x30, [sp, #-16]!
fffffff0096a3890: mov x29, sp
fffffff0096a3894: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3898: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a389c: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a38a0: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a38a4: mov x17, x0
fffffff0096a38a8: movk x17, #0xcda1, lsl #48
fffffff0096a38ac: pacda x16, x17
fffffff0096a38b0: str x16, [x0]                          ; MEM @0xfffffff0077b416e
fffffff0096a38b4: ldp x29, x30, [sp], #16
fffffff0096a38b8: retab
fffffff0096a38bc: bti c
fffffff0096a38c0: pacibsp
fffffff0096a38c4: stp x29, x30, [sp, #-16]!
fffffff0096a38c8: mov x29, sp
fffffff0096a38cc: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a38d0: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a38d4: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a38d8: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a38dc: mov x17, x0
fffffff0096a38e0: movk x17, #0xcda1, lsl #48
fffffff0096a38e4: pacda x16, x17
fffffff0096a38e8: str x16, [x0]                          ; MEM @0xfffffff0077b416e
fffffff0096a38ec: ldp x29, x30, [sp], #16
fffffff0096a38f0: retab
fffffff0096a38f4: bti c
fffffff0096a38f8: b 0xfffffff0096af6b8                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a38fc: bti c
fffffff0096a3900: b 0xfffffff0096af6b8                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a3904: bti c
fffffff0096a3908: pacibsp
fffffff0096a390c: stp x20, x19, [sp, #-32]!
fffffff0096a3910: stp x29, x30, [sp, #16]
fffffff0096a3914: add x29, sp, #0x10
fffffff0096a3918: mov x19, x0
fffffff0096a391c: bl 0xfffffff0096af6b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1940
fffffff0096a3920: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a3924: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3928: mov x1, x19
fffffff0096a392c: mov w2, #0x120
fffffff0096a3930: ldp x29, x30, [sp, #16]
fffffff0096a3934: ldp x20, x19, [sp], #32
fffffff0096a3938: autibsp
fffffff0096a393c: eor x16, x30, x30, lsl #1
fffffff0096a3940: tbz x16, #62, 0xfffffff0096a3948
fffffff0096a3944: brk #0xc471
fffffff0096a3948: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a394c: bti c
fffffff0096a3950: mov x2, x1
fffffff0096a3954: mov x1, x0
fffffff0096a3958: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a395c: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3960: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a3964: bti c
fffffff0096a3968: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a396c: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a3970: ret
fffffff0096a3974: bti c
fffffff0096a3978: pacibsp
fffffff0096a397c: stp x29, x30, [sp, #-16]!
fffffff0096a3980: mov x29, sp
fffffff0096a3984: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3988: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a398c: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3990: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a3994: mov w3, #0x120
fffffff0096a3998: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a399c: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a39a0: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a39a4: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a39a8: mov x17, x0
fffffff0096a39ac: movk x17, #0xcda1, lsl #48
fffffff0096a39b0: pacda x16, x17
fffffff0096a39b4: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a39b8: ldp x29, x30, [sp], #16
fffffff0096a39bc: retab
fffffff0096a39c0: bti c
fffffff0096a39c4: pacibsp
fffffff0096a39c8: stp x20, x19, [sp, #-32]!
fffffff0096a39cc: stp x29, x30, [sp, #16]
fffffff0096a39d0: add x29, sp, #0x10
fffffff0096a39d4: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a39d8: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a39dc: mov w1, #0x120
fffffff0096a39e0: bl 0xfffffff0096af678                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a39e4: mov x19, x0
fffffff0096a39e8: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a39ec: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a39f0: mov x1, x20
fffffff0096a39f4: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a39f8: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a39fc: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3a00: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3a04: mov x17, x0
fffffff0096a3a08: movk x17, #0xcda1, lsl #48
fffffff0096a3a0c: pacda x16, x17
fffffff0096a3a10: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3a14: mov x0, x20
fffffff0096a3a18: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3a1c: mov x0, x19
fffffff0096a3a20: ldp x29, x30, [sp, #16]
fffffff0096a3a24: ldp x20, x19, [sp], #32
fffffff0096a3a28: retab
fffffff0096a3a2c: bti c
fffffff0096a3a30: mov x1, x0
fffffff0096a3a34: adrp x0, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a3a38: add x0, x0, #0xfc0                     ; ADDR @0xfffffff00809bfc0
fffffff0096a3a3c: b 0xfffffff0096af678                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a3a40: bti c
fffffff0096a3a44: pacibsp
fffffff0096a3a48: stp x20, x19, [sp, #-32]!
fffffff0096a3a4c: stp x29, x30, [sp, #16]
fffffff0096a3a50: add x29, sp, #0x10
fffffff0096a3a54: mov x19, x0
fffffff0096a3a58: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a3a5c: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a3a60: mov x1, x20
fffffff0096a3a64: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3a68: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3a6c: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3a70: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3a74: mov x17, x0
fffffff0096a3a78: movk x17, #0xcda1, lsl #48
fffffff0096a3a7c: pacda x16, x17
fffffff0096a3a80: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3a84: mov x0, x20
fffffff0096a3a88: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3a8c: mov x0, x19
fffffff0096a3a90: ldp x29, x30, [sp, #16]
fffffff0096a3a94: ldp x20, x19, [sp], #32
fffffff0096a3a98: retab
fffffff0096a3a9c: bti c
fffffff0096a3aa0: pacibsp
fffffff0096a3aa4: stp x20, x19, [sp, #-32]!
fffffff0096a3aa8: stp x29, x30, [sp, #16]
fffffff0096a3aac: add x29, sp, #0x10
fffffff0096a3ab0: mov x19, x0
fffffff0096a3ab4: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a3ab8: add x20, x20, #0x260                   ; ADDR @0xfffffff00b46b260
fffffff0096a3abc: mov x1, x20
fffffff0096a3ac0: bl 0xfffffff0096af6a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1930
fffffff0096a3ac4: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a3ac8: add x16, x16, #0x678                   ; ADDR @0xfffffff008099678
fffffff0096a3acc: add x16, x16, #0x10                    ; ADDR @0xfffffff008099688
fffffff0096a3ad0: mov x17, x0
fffffff0096a3ad4: movk x17, #0xcda1, lsl #48
fffffff0096a3ad8: pacda x16, x17
fffffff0096a3adc: str x16, [x0]                          ; MEM @0xfffffff00809bfc0
fffffff0096a3ae0: mov x0, x20
fffffff0096a3ae4: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a3ae8: mov x0, x19
fffffff0096a3aec: ldp x29, x30, [sp, #16]
fffffff0096a3af0: ldp x20, x19, [sp], #32
fffffff0096a3af4: retab
fffffff0096a3af8: bti c
fffffff0096a3afc: pacibsp
fffffff0096a3b00: sub sp, sp, #0x50
fffffff0096a3b04: stp x22, x21, [sp, #32]
fffffff0096a3b08: stp x20, x19, [sp, #48]
fffffff0096a3b0c: stp x29, x30, [sp, #64]
fffffff0096a3b10: add x29, sp, #0x40
fffffff0096a3b14: mov x20, x1
fffffff0096a3b18: mov x19, x0
fffffff0096a3b1c: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3b20: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a3b24: add x9, x8, #0x2c0
fffffff0096a3b28: ldr x8, [x8, #704]
fffffff0096a3b2c: mov x17, x9
fffffff0096a3b30: movk x17, #0x3c68, lsl #48
fffffff0096a3b34: blraa x8, x17
fffffff0096a3b38: cbz w0, 0xfffffff0096a3f90             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3b3c: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3b40: mov x17, x20
fffffff0096a3b44: movk x17, #0xcda1, lsl #48
fffffff0096a3b48: autda x16, x17
fffffff0096a3b4c: mov x17, #0x118
fffffff0096a3b50: add x16, x16, x17
fffffff0096a3b54: ldr x8, [x16]
fffffff0096a3b58: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3b5c: add x1, x1, #0xd18                     ; STR "chip-revision" @0xfffffff0077b5d18
fffffff0096a3b60: mov x0, x20
fffffff0096a3b64: movk x16, #0x37a5, lsl #48
fffffff0096a3b68: blraa x8, x16
fffffff0096a3b6c: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a3b70: ldr x8, [x8, #1080]                    ; MEM @0xfffffff00809c438 = 0x10000000d8d798
fffffff0096a3b74: ldr x1, [x8]
fffffff0096a3b78: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a3b7c: cbz x0, 0xfffffff0096a3ba8             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x6fc
fffffff0096a3b80: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3b84: mov x17, x0
fffffff0096a3b88: movk x17, #0xcda1, lsl #48
fffffff0096a3b8c: autda x16, x17
fffffff0096a3b90: ldr x8, [x16, #216]!
fffffff0096a3b94: movk x16, #0xd240, lsl #48
fffffff0096a3b98: blraa x8, x16
fffffff0096a3b9c: ldr w8, [x0]                           ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3ba0: str w8, [x19, #232]                    ; MEM @0xfffffff00809c0a8
fffffff0096a3ba4: b 0xfffffff0096a3bac                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x700
fffffff0096a3ba8: ldr w8, [x19, #232]                    ; MEM @0xfffffff00809c0a8 = 0x3000000061
fffffff0096a3bac: mov w9, #0x41000000
fffffff0096a3bb0: add w9, w9, w8, lsl #20
fffffff0096a3bb4: asr w9, w9, #24
fffffff0096a3bb8: mov w10, #0x30
fffffff0096a3bbc: bfxil w10, w8, #0, #4
fffffff0096a3bc0: stp x9, x10, [sp]
fffffff0096a3bc4: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3bc8: add x0, x0, #0xd26                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5d26+0x7a9d26
fffffff0096a3bcc: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3bd0: bl 0xfffffff0096af8c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b50
fffffff0096a3bd4: ldr x16, [x0]                          ; MEM @0xfffffff0077b5d26 = 0x363148656c707041
fffffff0096a3bd8: mov x17, x0
fffffff0096a3bdc: movk x17, #0xcda1, lsl #48
fffffff0096a3be0: autda x16, x17
fffffff0096a3be4: ldr x8, [x16, #224]!
fffffff0096a3be8: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3bec: add x1, x1, #0xd4e                     ; STR "IOPMSystemSleepType" @0xfffffff0077b5d4e
fffffff0096a3bf0: mov w2, #0x7
fffffff0096a3bf4: mov w3, #0x20
fffffff0096a3bf8: movk x16, #0x13f6, lsl #48
fffffff0096a3bfc: blraa x8, x16
fffffff0096a3c00: mov x17, x19
fffffff0096a3c04: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3c08: movk x17, #0xcda1, lsl #48
fffffff0096a3c0c: autda x16, x17
fffffff0096a3c10: mov x17, x16
fffffff0096a3c14: xpacd x17
fffffff0096a3c18: cmp x16, x17
fffffff0096a3c1c: b.eq 0xfffffff0096a3c24                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x778
fffffff0096a3c20: brk #0xc472
fffffff0096a3c24: add x8, x16, #0x5e0
fffffff0096a3c28: ldr x9, [x16, #1504]
fffffff0096a3c2c: mov x0, x19
fffffff0096a3c30: mov x1, #0x0
fffffff0096a3c34: mov w2, #0x1
fffffff0096a3c38: mov w3, #0x100
fffffff0096a3c3c: mov x17, x8
fffffff0096a3c40: movk x17, #0x9a80, lsl #48
fffffff0096a3c44: blraa x9, x17
fffffff0096a3c48: cbnz x0, 0xfffffff0096a3c58            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x7ac
fffffff0096a3c4c: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3c50: add x0, x0, #0xd62                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5d62+0x7a9d62
fffffff0096a3c54: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3c58: adrp x16, 0xfffffff0096a3000           ; page @0xfffffff0096a3000
fffffff0096a3c5c: add x16, x16, #0xfb0                   ; ADDR @0xfffffff0096a3fb0
fffffff0096a3c60: mov x17, #0xbd41
fffffff0096a3c64: pacia x16, x17
fffffff0096a3c68: str x16, [x19, #224]                   ; MEM @0xfffffff00809c0a0
fffffff0096a3c6c: mov x0, x19
fffffff0096a3c70: mov x1, #0x0
fffffff0096a3c74: bl 0xfffffff0096af778                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a00
fffffff0096a3c78: str x0, [x19, #216]                    ; MEM @0xfffffff00809c098
fffffff0096a3c7c: cbz x0, 0xfffffff0096a3f90             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3c80: mov x22, x20
fffffff0096a3c84: movk x22, #0xcda1, lsl #48
fffffff0096a3c88: mov x21, x19
fffffff0096a3c8c: movk x21, #0xcda1, lsl #48
fffffff0096a3c90: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3c94: autda x16, x21
fffffff0096a3c98: mov x17, #0x378
fffffff0096a3c9c: add x16, x16, x17
fffffff0096a3ca0: ldr x8, [x16]
fffffff0096a3ca4: mov x0, x19
fffffff0096a3ca8: movk x16, #0x638e, lsl #48
fffffff0096a3cac: blraa x8, x16
fffffff0096a3cb0: ldr x1, [x19, #216]                    ; MEM @0xfffffff00809c098 = 0x0
fffffff0096a3cb4: ldr x16, [x0]                          ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3cb8: mov x17, x0
fffffff0096a3cbc: movk x17, #0xcda1, lsl #48
fffffff0096a3cc0: autda x16, x17
fffffff0096a3cc4: ldr x8, [x16, #160]!
fffffff0096a3cc8: movk x16, #0x11e8, lsl #48
fffffff0096a3ccc: blraa x8, x16
fffffff0096a3cd0: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3cd4: mov x17, x0
fffffff0096a3cd8: ldr x16, [x0]
fffffff0096a3cdc: movk x17, #0xcda1, lsl #48
fffffff0096a3ce0: autda x16, x17
fffffff0096a3ce4: mov x17, x16
fffffff0096a3ce8: xpacd x17
fffffff0096a3cec: cmp x16, x17
fffffff0096a3cf0: b.eq 0xfffffff0096a3cf8                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x84c
fffffff0096a3cf4: brk #0xc472
fffffff0096a3cf8: add x8, x16, #0x118
fffffff0096a3cfc: ldr x9, [x16, #280]
fffffff0096a3d00: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3d04: add x1, x1, #0xda5                     ; STR "no-clock-gate" @0xfffffff0077b5da5
fffffff0096a3d08: mov x17, x8
fffffff0096a3d0c: movk x17, #0x37a5, lsl #48
fffffff0096a3d10: blraa x9, x17
fffffff0096a3d14: cbz x0, 0xfffffff0096a3d20             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x874
fffffff0096a3d18: mov w8, #0x1
fffffff0096a3d1c: strb w8, [x19, #236]                   ; MEM @0xfffffff00809c0ac
fffffff0096a3d20: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3d24: ldr x16, [x0]
fffffff0096a3d28: mov x17, x0
fffffff0096a3d2c: movk x17, #0xcda1, lsl #48
fffffff0096a3d30: autda x16, x17
fffffff0096a3d34: mov x17, #0x118
fffffff0096a3d38: add x16, x16, x17
fffffff0096a3d3c: ldr x8, [x16]
fffffff0096a3d40: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3d44: add x1, x1, #0xdb3                     ; STR "no-power-gate" @0xfffffff0077b5db3
fffffff0096a3d48: movk x16, #0x37a5, lsl #48
fffffff0096a3d4c: blraa x8, x16
fffffff0096a3d50: cbz x0, 0xfffffff0096a3d5c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x8b0
fffffff0096a3d54: mov w8, #0x1
fffffff0096a3d58: strb w8, [x19, #237]                   ; MEM @0xfffffff00809c0ad
fffffff0096a3d5c: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3d60: autda x16, x22
fffffff0096a3d64: mov x17, #0x3d0
fffffff0096a3d68: add x16, x16, x17
fffffff0096a3d6c: ldr x8, [x16]
fffffff0096a3d70: mov x0, x20
fffffff0096a3d74: mov w1, #0x0
fffffff0096a3d78: mov w2, #0x0
fffffff0096a3d7c: movk x16, #0xd52d, lsl #48
fffffff0096a3d80: blraa x8, x16
fffffff0096a3d84: str x0, [x19, #256]                    ; MEM @0xfffffff00809c0c0
fffffff0096a3d88: cbz x0, 0xfffffff0096a3f74             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xac8
fffffff0096a3d8c: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3d90: mov x17, x0
fffffff0096a3d94: movk x17, #0xcda1, lsl #48
fffffff0096a3d98: autda x16, x17
fffffff0096a3d9c: ldr x8, [x16, #120]!
fffffff0096a3da0: movk x16, #0x34f6, lsl #48
fffffff0096a3da4: blraa x8, x16
fffffff0096a3da8: mov x17, x22
fffffff0096a3dac: str x0, [x19, #264]                    ; MEM @0xfffffff00809c0c8
fffffff0096a3db0: ldr x16, [x20]                         ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3db4: autda x16, x17
fffffff0096a3db8: mov x17, x16
fffffff0096a3dbc: xpacd x17
fffffff0096a3dc0: cmp x16, x17
fffffff0096a3dc4: b.eq 0xfffffff0096a3dcc                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x920
fffffff0096a3dc8: brk #0xc472
fffffff0096a3dcc: add x8, x16, #0x3d0
fffffff0096a3dd0: ldr x9, [x16, #976]
fffffff0096a3dd4: mov x0, x20
fffffff0096a3dd8: mov w1, #0x1
fffffff0096a3ddc: mov w2, #0x0
fffffff0096a3de0: mov x17, x8
fffffff0096a3de4: movk x17, #0xd52d, lsl #48
fffffff0096a3de8: blraa x9, x17
fffffff0096a3dec: str x0, [x19, #272]                    ; MEM @0xfffffff00809c0d0
fffffff0096a3df0: cbz x0, 0xfffffff0096a3f80             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xad4
fffffff0096a3df4: ldr x16, [x0]                          ; MEM @0xfffffff00b46b260 = 0x0
fffffff0096a3df8: mov x17, x0
fffffff0096a3dfc: movk x17, #0xcda1, lsl #48
fffffff0096a3e00: autda x16, x17
fffffff0096a3e04: ldr x8, [x16, #120]!
fffffff0096a3e08: movk x16, #0x34f6, lsl #48
fffffff0096a3e0c: blraa x8, x16
fffffff0096a3e10: str x0, [x19, #280]                    ; MEM @0xfffffff00809c0d8
fffffff0096a3e14: ldp x0, x22, [x19, #256]               ; MEM @0xfffffff00809c0c0
fffffff0096a3e18: bl 0xfffffff0096af728                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19b0
fffffff0096a3e1c: stp x22, x0, [sp, #8]
fffffff0096a3e20: str x19, [sp]
fffffff0096a3e24: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3e28: add x0, x0, #0xe33                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5e33+0x7a9e33
fffffff0096a3e2c: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3e30: ldp x0, x22, [x19, #272]               ; MEM @0xfffffff00809c0d0
fffffff0096a3e34: bl 0xfffffff0096af728                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19b0
fffffff0096a3e38: stp x22, x0, [sp, #8]
fffffff0096a3e3c: str x19, [sp]
fffffff0096a3e40: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3e44: add x0, x0, #0xe79                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5e79+0x7a9e79
fffffff0096a3e48: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3e4c: mov x0, x20
fffffff0096a3e50: mov x1, x19
fffffff0096a3e54: bl 0xfffffff0096af7c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a50
fffffff0096a3e58: mov x17, x21
fffffff0096a3e5c: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3e60: autda x16, x17
fffffff0096a3e64: mov x17, x16
fffffff0096a3e68: xpacd x17
fffffff0096a3e6c: cmp x16, x17
fffffff0096a3e70: b.eq 0xfffffff0096a3e78                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0x9cc
fffffff0096a3e74: brk #0xc472
fffffff0096a3e78: add x8, x16, #0x5a8
fffffff0096a3e7c: ldr x9, [x16, #1448]
fffffff0096a3e80: mov x0, x19
fffffff0096a3e84: mov x1, x20
fffffff0096a3e88: mov x17, x8
fffffff0096a3e8c: movk x17, #0xee55, lsl #48
fffffff0096a3e90: blraa x9, x17
fffffff0096a3e94: ldrb w8, [x19, #236]                   ; MEM @0xfffffff00809c0ac = 0x30
fffffff0096a3e98: tbnz w8, #0, 0xfffffff0096a3ee4
fffffff0096a3e9c: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3ea0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3ea4: add x1, x1, #0xebf                     ; STR "function-clock_gate" @0xfffffff0077b5ebf
fffffff0096a3ea8: bl 0xfffffff0096af7b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a40
fffffff0096a3eac: mov x3, x19
fffffff0096a3eb0: str x0, [x3, #240]!                    ; MEM @0xfffffff00809c0b0
fffffff0096a3eb4: cbz x0, 0xfffffff0096a3fa8             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xafc
fffffff0096a3eb8: ldp x0, x1, [x19, #216]                ; MEM @0xfffffff00809c098
fffffff0096a3ebc: ldr x16, [x0]
fffffff0096a3ec0: mov x17, x0
fffffff0096a3ec4: movk x17, #0xcda1, lsl #48
fffffff0096a3ec8: autda x16, x17
fffffff0096a3ecc: ldr x8, [x16, #232]!
fffffff0096a3ed0: mov x2, #0x0
fffffff0096a3ed4: mov x4, #0x0
fffffff0096a3ed8: mov x5, #0x0
fffffff0096a3edc: movk x16, #0xf9ff, lsl #48
fffffff0096a3ee0: blraa x8, x16
fffffff0096a3ee4: ldrb w8, [x19, #237]                   ; MEM @0xfffffff00809c0ad = 0x0
fffffff0096a3ee8: tbnz w8, #0, 0xfffffff0096a3f34
fffffff0096a3eec: ldr x0, [x19, #144]                    ; MEM @0xfffffff00809c050 = 0x200000007b4f6b
fffffff0096a3ef0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3ef4: add x1, x1, #0xf33                     ; STR "function-power_gate" @0xfffffff0077b5f33
fffffff0096a3ef8: bl 0xfffffff0096af7b8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a40
fffffff0096a3efc: mov x3, x19
fffffff0096a3f00: str x0, [x3, #248]!                    ; MEM @0xfffffff00809c0b8
fffffff0096a3f04: cbz x0, 0xfffffff0096a3fac             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb00
fffffff0096a3f08: ldp x0, x1, [x19, #216]                ; MEM @0xfffffff00809c098
fffffff0096a3f0c: ldr x16, [x0]
fffffff0096a3f10: mov x17, x0
fffffff0096a3f14: movk x17, #0xcda1, lsl #48
fffffff0096a3f18: autda x16, x17
fffffff0096a3f1c: ldr x8, [x16, #232]!
fffffff0096a3f20: mov x2, #0x0
fffffff0096a3f24: mov x4, #0x0
fffffff0096a3f28: mov x5, #0x0
fffffff0096a3f2c: movk x16, #0xf9ff, lsl #48
fffffff0096a3f30: blraa x8, x16
fffffff0096a3f34: mov w0, #0x38
fffffff0096a3f38: bl 0xfffffff0096af838                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ac0
fffffff0096a3f3c: bl 0xfffffff0096af828                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ab0
fffffff0096a3f40: str x0, [x19, #184]                    ; MEM @0xfffffff00809c078
fffffff0096a3f44: cbz x0, 0xfffffff0096a3fa4             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xaf8
fffffff0096a3f48: ldr x16, [x19]                         ; MEM @0xfffffff00809bfc0 = 0x0
fffffff0096a3f4c: autda x16, x21
fffffff0096a3f50: mov x17, #0x2a0
fffffff0096a3f54: add x16, x16, x17
fffffff0096a3f58: ldr x8, [x16]
fffffff0096a3f5c: mov x0, x19
fffffff0096a3f60: mov w1, #0x0
fffffff0096a3f64: movk x16, #0x7d59, lsl #48
fffffff0096a3f68: blraa x8, x16
fffffff0096a3f6c: mov w0, #0x1
fffffff0096a3f70: b 0xfffffff0096a3f90                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xae4
fffffff0096a3f74: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3f78: add x0, x0, #0xdc1                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5dc1+0x7a9dc1
fffffff0096a3f7c: b 0xfffffff0096a3f88                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xadc
fffffff0096a3f80: adrp x0, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a3f84: add x0, x0, #0xdfa                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b5dfa+0x7a9dfa
fffffff0096a3f88: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a3f8c: mov w0, #0x0
fffffff0096a3f90: ldp x29, x30, [sp, #64]
fffffff0096a3f94: ldp x20, x19, [sp, #48]
fffffff0096a3f98: ldp x22, x21, [sp, #32]
fffffff0096a3f9c: add sp, sp, #0x50
fffffff0096a3fa0: retab
fffffff0096a3fa4: bl 0xfffffff0096adf80                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x208
fffffff0096a3fa8: bl 0xfffffff0096adf20                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a8
fffffff0096a3fac: bl 0xfffffff0096adf50                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1d8
fffffff0096a3fb0: bti c
fffffff0096a3fb4: pacibsp
fffffff0096a3fb8: stp x20, x19, [sp, #-32]!
fffffff0096a3fbc: stp x29, x30, [sp, #16]
fffffff0096a3fc0: add x29, sp, #0x10
fffffff0096a3fc4: mov x19, x0
fffffff0096a3fc8: cbz x1, 0xfffffff0096a400c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb60
fffffff0096a3fcc: mov x20, x1
fffffff0096a3fd0: ldr x8, [x20]
fffffff0096a3fd4: cbnz x8, 0xfffffff0096a4040            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb94
fffffff0096a3fd8: ldr x0, [x19, #216]
fffffff0096a3fdc: ldr x16, [x0]
fffffff0096a3fe0: mov x17, x0
fffffff0096a3fe4: movk x17, #0xcda1, lsl #48
fffffff0096a3fe8: autda x16, x17
fffffff0096a3fec: mov x17, #0x100
fffffff0096a3ff0: add x16, x16, x17
fffffff0096a3ff4: ldr x8, [x16]
fffffff0096a3ff8: mov x1, x20
fffffff0096a3ffc: mov w2, #0x0
fffffff0096a4000: movk x16, #0x6db9, lsl #48
fffffff0096a4004: blraa x8, x16
fffffff0096a4008: b 0xfffffff0096a3fd0                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb24
fffffff0096a400c: cbz x2, 0xfffffff0096a4050             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xba4
fffffff0096a4010: ldr x0, [x19, #216]
fffffff0096a4014: ldr x16, [x0]
fffffff0096a4018: mov x17, x0
fffffff0096a401c: movk x17, #0xcda1, lsl #48
fffffff0096a4020: autda x16, x17
fffffff0096a4024: mov x17, #0x108
fffffff0096a4028: add x16, x16, x17
fffffff0096a402c: ldr x8, [x16]
fffffff0096a4030: mov x1, x2
fffffff0096a4034: mov w2, #0x0
fffffff0096a4038: movk x16, #0xf36c, lsl #48
fffffff0096a403c: blraa x8, x16
fffffff0096a4040: mov w0, #0x0
fffffff0096a4044: ldp x29, x30, [sp, #16]
fffffff0096a4048: ldp x20, x19, [sp], #32
fffffff0096a404c: retab
fffffff0096a4050: mov w0, #0x2c2
fffffff0096a4054: movk w0, #0xe000, lsl #16
fffffff0096a4058: b 0xfffffff0096a4044                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xb98
fffffff0096a405c: bti c
fffffff0096a4060: pacibsp
fffffff0096a4064: stp x26, x25, [sp, #-80]!
fffffff0096a4068: stp x24, x23, [sp, #16]
fffffff0096a406c: stp x22, x21, [sp, #32]
fffffff0096a4070: stp x20, x19, [sp, #48]
fffffff0096a4074: stp x29, x30, [sp, #64]
fffffff0096a4078: add x29, sp, #0x40
fffffff0096a407c: mov x19, x6
fffffff0096a4080: mov x20, x5
fffffff0096a4084: mov x21, x4
fffffff0096a4088: mov x22, x3
fffffff0096a408c: mov x23, x2
fffffff0096a4090: mov x25, x1
fffffff0096a4094: mov x24, x0
fffffff0096a4098: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a409c: ldr x8, [x8, #1152]                    ; MEM @0xfffffff00809c480 = 0x100000043f7b00
fffffff0096a40a0: ldr x8, [x8]
fffffff0096a40a4: cmp x1, x8
fffffff0096a40a8: b.eq 0xfffffff0096a40c8                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc1c
fffffff0096a40ac: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a40b0: ldr x8, [x8, #1168]                    ; MEM @0xfffffff00809c490 = 0x100000043632d0
fffffff0096a40b4: ldr x8, [x8]
fffffff0096a40b8: cmp x8, x25
fffffff0096a40bc: b.ne 0xfffffff0096a4120                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc74
fffffff0096a40c0: mov w0, #0x0
fffffff0096a40c4: b 0xfffffff0096a4184                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd8
fffffff0096a40c8: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a40cc: ldr x8, [x8, #1080]                    ; MEM @0xfffffff00809c438 = 0x10000000d8d798
fffffff0096a40d0: ldr x1, [x8]
fffffff0096a40d4: mov x0, x20
fffffff0096a40d8: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a40dc: cbz x0, 0xfffffff0096a417c             ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd0
fffffff0096a40e0: ldr x16, [x0]
fffffff0096a40e4: mov x17, x0
fffffff0096a40e8: movk x17, #0xcda1, lsl #48
fffffff0096a40ec: autda x16, x17
fffffff0096a40f0: ldr x8, [x16, #216]!
fffffff0096a40f4: movk x16, #0xd240, lsl #48
fffffff0096a40f8: blraa x8, x16
fffffff0096a40fc: ldr w8, [x0, #4]
fffffff0096a4100: mov w9, #0x7248
fffffff0096a4104: movk w9, #0x4572, lsl #16
fffffff0096a4108: cmp w8, w9
fffffff0096a410c: b.ne 0xfffffff0096a4120                ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xc74
fffffff0096a4110: mov w0, #0x0
fffffff0096a4114: ldr x8, [x24, #184]
fffffff0096a4118: str x8, [x19]
fffffff0096a411c: b 0xfffffff0096a4184                   ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xcd8
fffffff0096a4120: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4124: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a4128: add x7, x8, #0x3b8
fffffff0096a412c: ldr x16, [x8, #952]
fffffff0096a4130: mov x0, x24
fffffff0096a4134: mov x1, x25
fffffff0096a4138: mov x2, x23
fffffff0096a413c: mov x3, x22
fffffff0096a4140: mov x4, x21
fffffff0096a4144: mov x5, x20
fffffff0096a4148: mov x6, x19
fffffff0096a414c: ldp x29, x30, [sp, #64]
fffffff0096a4150: ldp x20, x19, [sp, #48]
fffffff0096a4154: ldp x22, x21, [sp, #32]
fffffff0096a4158: ldp x24, x23, [sp, #16]
fffffff0096a415c: ldp x26, x25, [sp], #80
fffffff0096a4160: autibsp
fffffff0096a4164: eor x17, x30, x30, lsl #1
fffffff0096a4168: tbz x17, #62, 0xfffffff0096a4170
fffffff0096a416c: brk #0xc471
fffffff0096a4170: mov x17, x7
fffffff0096a4174: movk x17, #0x988, lsl #48
fffffff0096a4178: braa x16, x17
fffffff0096a417c: mov w0, #0x2c2
fffffff0096a4180: movk w0, #0xe000, lsl #16
fffffff0096a4184: ldp x29, x30, [sp, #64]
fffffff0096a4188: ldp x20, x19, [sp, #48]
fffffff0096a418c: ldp x22, x21, [sp, #32]
fffffff0096a4190: ldp x24, x23, [sp, #16]
fffffff0096a4194: ldp x26, x25, [sp], #80
fffffff0096a4198: retab
fffffff0096a419c: bti c
fffffff0096a41a0: mov w0, #0x1
fffffff0096a41a4: ret
fffffff0096a41a8: bti c
fffffff0096a41ac: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a41b0: ldr x8, [x8, #1096]                    ; MEM @0xfffffff00809c448 = 0x10000000dfa0c8
fffffff0096a41b4: add x2, x8, #0x5b0
fffffff0096a41b8: ldr x16, [x8, #1456]
fffffff0096a41bc: mov x17, x2
fffffff0096a41c0: movk x17, #0xa9f0, lsl #48
fffffff0096a41c4: braa x16, x17
fffffff0096a41c8: bti c
fffffff0096a41cc: ldrb w8, [x0, #236]
fffffff0096a41d0: tbz w8, #0, 0xfffffff0096a41e0
fffffff0096a41d4: mov w0, #0x2c7
fffffff0096a41d8: movk w0, #0xe000, lsl #16
fffffff0096a41dc: ret
fffffff0096a41e0: pacibsp
fffffff0096a41e4: stp x22, x21, [sp, #-48]!
fffffff0096a41e8: stp x20, x19, [sp, #16]
fffffff0096a41ec: stp x29, x30, [sp, #32]
fffffff0096a41f0: add x29, sp, #0x20
fffffff0096a41f4: mov x19, x2
fffffff0096a41f8: mov x20, x1
fffffff0096a41fc: mov x21, x0
fffffff0096a4200: mov x2, x0
fffffff0096a4204: ldr x0, [x2, #240]!
fffffff0096a4208: cbnz x0, 0xfffffff0096a423c            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xd90
fffffff0096a420c: ldp x0, x1, [x21, #216]
fffffff0096a4210: ldr x16, [x0]
fffffff0096a4214: mov x17, x0
fffffff0096a4218: movk x17, #0xcda1, lsl #48
fffffff0096a421c: autda x16, x17
fffffff0096a4220: ldr x8, [x16, #232]!
fffffff0096a4224: mov x3, #0x0
fffffff0096a4228: mov x4, #0x0
fffffff0096a422c: mov x5, #0x0
fffffff0096a4230: movk x16, #0xf9ff, lsl #48
fffffff0096a4234: blraa x8, x16
fffffff0096a4238: ldr x0, [x21, #240]
fffffff0096a423c: mov w1, w20
fffffff0096a4240: mov w2, w19
fffffff0096a4244: ldr x16, [x0]
fffffff0096a4248: mov x17, x0
fffffff0096a424c: movk x17, #0xcda1, lsl #48
fffffff0096a4250: autda x16, x17
fffffff0096a4254: ldr x8, [x16, #128]!
fffffff0096a4258: mov x4, x16
fffffff0096a425c: mov x16, x8
fffffff0096a4260: mov x3, #0x0
fffffff0096a4264: ldp x29, x30, [sp, #32]
fffffff0096a4268: ldp x20, x19, [sp, #16]
fffffff0096a426c: ldp x22, x21, [sp], #48
fffffff0096a4270: autibsp
fffffff0096a4274: eor x17, x30, x30, lsl #1
fffffff0096a4278: tbz x17, #62, 0xfffffff0096a4280
fffffff0096a427c: brk #0xc471
fffffff0096a4280: mov x17, x4
fffffff0096a4284: movk x17, #0x7547, lsl #48
fffffff0096a4288: braa x16, x17
fffffff0096a428c: bti c
fffffff0096a4290: ldrb w8, [x0, #237]
fffffff0096a4294: tbz w8, #0, 0xfffffff0096a42a4
fffffff0096a4298: mov w0, #0x2c7
fffffff0096a429c: movk w0, #0xe000, lsl #16
fffffff0096a42a0: ret
fffffff0096a42a4: pacibsp
fffffff0096a42a8: stp x22, x21, [sp, #-48]!
fffffff0096a42ac: stp x20, x19, [sp, #16]
fffffff0096a42b0: stp x29, x30, [sp, #32]
fffffff0096a42b4: add x29, sp, #0x20
fffffff0096a42b8: mov x19, x3
fffffff0096a42bc: mov x20, x2
fffffff0096a42c0: mov x21, x1
fffffff0096a42c4: mov x22, x0
fffffff0096a42c8: mov x2, x0
fffffff0096a42cc: ldr x0, [x2, #248]!
fffffff0096a42d0: cbnz x0, 0xfffffff0096a4304            ; __ZN14AppleT8110DART16_interruptActionEP22IOInterruptEventSourcei.cold.1+0xe58
fffffff0096a42d4: ldp x0, x1, [x22, #216]
fffffff0096a42d8: ldr x16, [x0]
fffffff0096a42dc: mov x17, x0
fffffff0096a42e0: movk x17, #0xcda1, lsl #48
fffffff0096a42e4: autda x16, x17
fffffff0096a42e8: ldr x8, [x16, #232]!
fffffff0096a42ec: mov x3, #0x0
fffffff0096a42f0: mov x4, #0x0
fffffff0096a42f4: mov x5, #0x0
fffffff0096a42f8: movk x16, #0xf9ff, lsl #48
fffffff0096a42fc: blraa x8, x16
fffffff0096a4300: ldr x0, [x22, #248]
fffffff0096a4304: mov w1, w21
fffffff0096a4308: mov w2, w20
fffffff0096a430c: ldr x16, [x0]
fffffff0096a4310: mov x17, x0
fffffff0096a4314: movk x17, #0xcda1, lsl #48
fffffff0096a4318: autda x16, x17
fffffff0096a431c: ldr x8, [x16, #128]!
fffffff0096a4320: mov x4, x16
fffffff0096a4324: mov x16, x8
fffffff0096a4328: mov x3, x19
fffffff0096a432c: ldp x29, x30, [sp, #32]
fffffff0096a4330: ldp x20, x19, [sp, #16]
fffffff0096a4334: ldp x22, x21, [sp], #48
fffffff0096a4338: autibsp
fffffff0096a433c: eor x17, x30, x30, lsl #1
fffffff0096a4340: tbz x17, #62, 0xfffffff0096a4348
fffffff0096a4344: brk #0xc471
fffffff0096a4348: mov x17, x4
fffffff0096a434c: movk x17, #0x7547, lsl #48
fffffff0096a4350: braa x16, x17
fffffff0096a4354: bti c
fffffff0096a4358: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a435c: bti c
fffffff0096a4360: pacibsp
fffffff0096a4364: stp x29, x30, [sp, #-16]!
fffffff0096a4368: mov x29, sp
fffffff0096a436c: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a4370: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a4374: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a4378: add x1, x1, #0xcd8                     ; STR "AppleH16IO" @0xfffffff0077b5cd8
fffffff0096a437c: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4380: ldr x2, [x2, #1056]                    ; MEM @0xfffffff00809c420 = 0x100000043f7c88
fffffff0096a4384: mov w3, #0x120
fffffff0096a4388: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a438c: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4390: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a4394: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a4398: mov x17, x0
fffffff0096a439c: movk x17, #0xcda1, lsl #48
fffffff0096a43a0: pacda x16, x17
fffffff0096a43a4: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a43a8: ldp x29, x30, [sp], #16
fffffff0096a43ac: retab
fffffff0096a43b0: bti c
fffffff0096a43b4: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a43b8: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a43bc: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a43c0: bti c
fffffff0096a43c4: pacibsp
fffffff0096a43c8: stp x29, x30, [sp, #-16]!
fffffff0096a43cc: mov x29, sp
fffffff0096a43d0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a43d4: add x1, x1, #0xfd8                     ; STR "AppleH16PlatformErrorHandler" @0xfffffff0077b5fd8
fffffff0096a43d8: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a43dc: ldr x2, [x2, #1088]                    ; MEM @0xfffffff00809c440 = 0x10000004364758
fffffff0096a43e0: mov w3, #0x268
fffffff0096a43e4: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a43e8: adrp x16, 0xfffffff00809a000           ; page @0xfffffff00809a000
fffffff0096a43ec: add x16, x16, #0x268                   ; ADDR @0xfffffff00809a268
fffffff0096a43f0: add x16, x16, #0x10                    ; ADDR @0xfffffff00809a278
fffffff0096a43f4: mov x17, x0
fffffff0096a43f8: movk x17, #0xcda1, lsl #48
fffffff0096a43fc: pacda x16, x17
fffffff0096a4400: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4404: ldp x29, x30, [sp], #16
fffffff0096a4408: retab
fffffff0096a440c: bti c
fffffff0096a4410: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a4414: bti c
fffffff0096a4418: pacibsp
fffffff0096a441c: stp x29, x30, [sp, #-16]!
fffffff0096a4420: mov x29, sp
fffffff0096a4424: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4428: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a442c: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a4430: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4434: mov x17, x0
fffffff0096a4438: movk x17, #0xcda1, lsl #48
fffffff0096a443c: pacda x16, x17
fffffff0096a4440: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4444: str wzr, [x0, #136]                    ; MEM @0xfffffff00b46b2e8
fffffff0096a4448: ldp x29, x30, [sp], #16
fffffff0096a444c: retab
fffffff0096a4450: bti c
fffffff0096a4454: pacibsp
fffffff0096a4458: stp x29, x30, [sp, #-16]!
fffffff0096a445c: mov x29, sp
fffffff0096a4460: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4464: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4468: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a446c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4470: mov x17, x0
fffffff0096a4474: movk x17, #0xcda1, lsl #48
fffffff0096a4478: pacda x16, x17
fffffff0096a447c: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4480: str wzr, [x0, #136]                    ; MEM @0xfffffff00b46b2e8
fffffff0096a4484: ldp x29, x30, [sp], #16
fffffff0096a4488: retab
fffffff0096a448c: bti c
fffffff0096a4490: b 0xfffffff0096af918                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a4494: bti c
fffffff0096a4498: b 0xfffffff0096af918                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a449c: bti c
fffffff0096a44a0: pacibsp
fffffff0096a44a4: stp x20, x19, [sp, #-32]!
fffffff0096a44a8: stp x29, x30, [sp, #16]
fffffff0096a44ac: add x29, sp, #0x10
fffffff0096a44b0: mov x19, x0
fffffff0096a44b4: bl 0xfffffff0096af918                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a44b8: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a44bc: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a44c0: mov x1, x19
fffffff0096a44c4: mov w2, #0x268
fffffff0096a44c8: ldp x29, x30, [sp, #16]
fffffff0096a44cc: ldp x20, x19, [sp], #32
fffffff0096a44d0: autibsp
fffffff0096a44d4: eor x16, x30, x30, lsl #1
fffffff0096a44d8: tbz x16, #62, 0xfffffff0096a44e0
fffffff0096a44dc: brk #0xc471
fffffff0096a44e0: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a44e4: bti c
fffffff0096a44e8: mov x2, x1
fffffff0096a44ec: mov x1, x0
fffffff0096a44f0: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a44f4: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a44f8: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a44fc: bti c
fffffff0096a4500: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a4504: add x0, x0, #0x288                     ; ADDR @0xfffffff00b46b288
fffffff0096a4508: ret
fffffff0096a450c: bti c
fffffff0096a4510: pacibsp
fffffff0096a4514: stp x29, x30, [sp, #-16]!
fffffff0096a4518: mov x29, sp
fffffff0096a451c: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a4520: add x1, x1, #0xfd8                     ; STR "AppleH16PlatformErrorHandler" @0xfffffff0077b5fd8
fffffff0096a4524: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4528: ldr x2, [x2, #1088]                    ; MEM @0xfffffff00809c440 = 0x10000004364758
fffffff0096a452c: mov w3, #0x268
fffffff0096a4530: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a4534: adrp x16, 0xfffffff00809a000           ; page @0xfffffff00809a000
fffffff0096a4538: add x16, x16, #0x268                   ; ADDR @0xfffffff00809a268
fffffff0096a453c: add x16, x16, #0x10                    ; ADDR @0xfffffff00809a278
fffffff0096a4540: mov x17, x0
fffffff0096a4544: movk x17, #0xcda1, lsl #48
fffffff0096a4548: pacda x16, x17
fffffff0096a454c: str x16, [x0]                          ; MEM @0xfffffff00b46b288
fffffff0096a4550: ldp x29, x30, [sp], #16
fffffff0096a4554: retab
fffffff0096a4558: bti c
fffffff0096a455c: pacibsp
fffffff0096a4560: stp x20, x19, [sp, #-32]!
fffffff0096a4564: stp x29, x30, [sp, #16]
fffffff0096a4568: add x29, sp, #0x10
fffffff0096a456c: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4570: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a4574: mov w1, #0x268
fffffff0096a4578: bl 0xfffffff0096af678                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a457c: mov x19, x0
fffffff0096a4580: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a4584: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a4588: mov x1, x20
fffffff0096a458c: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4590: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4594: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a4598: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a459c: mov x17, x0
fffffff0096a45a0: movk x17, #0xcda1, lsl #48
fffffff0096a45a4: pacda x16, x17
fffffff0096a45a8: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a45ac: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a45b0: mov x0, x20
fffffff0096a45b4: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a45b8: mov x0, x19
fffffff0096a45bc: ldp x29, x30, [sp, #16]
fffffff0096a45c0: ldp x20, x19, [sp], #32
fffffff0096a45c4: retab
fffffff0096a45c8: bti c
fffffff0096a45cc: mov x1, x0
fffffff0096a45d0: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a45d4: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a45d8: b 0xfffffff0096af678                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a45dc: bti c
fffffff0096a45e0: pacibsp
fffffff0096a45e4: stp x20, x19, [sp, #-32]!
fffffff0096a45e8: stp x29, x30, [sp, #16]
fffffff0096a45ec: add x29, sp, #0x10
fffffff0096a45f0: mov x19, x0
fffffff0096a45f4: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a45f8: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a45fc: mov x1, x20
fffffff0096a4600: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4604: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4608: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a460c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4610: mov x17, x0
fffffff0096a4614: movk x17, #0xcda1, lsl #48
fffffff0096a4618: pacda x16, x17
fffffff0096a461c: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a4620: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a4624: mov x0, x20
fffffff0096a4628: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a462c: mov x0, x19
fffffff0096a4630: ldp x29, x30, [sp, #16]
fffffff0096a4634: ldp x20, x19, [sp], #32
fffffff0096a4638: retab
fffffff0096a463c: bti c
fffffff0096a4640: pacibsp
fffffff0096a4644: stp x20, x19, [sp, #-32]!
fffffff0096a4648: stp x29, x30, [sp, #16]
fffffff0096a464c: add x29, sp, #0x10
fffffff0096a4650: mov x19, x0
fffffff0096a4654: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a4658: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a465c: mov x1, x20
fffffff0096a4660: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4664: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4668: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a466c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4670: mov x17, x0
fffffff0096a4674: movk x17, #0xcda1, lsl #48
fffffff0096a4678: pacda x16, x17
fffffff0096a467c: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a4680: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a4684: mov x0, x20
fffffff0096a4688: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a468c: mov x0, x19
fffffff0096a4690: ldp x29, x30, [sp, #16]
fffffff0096a4694: ldp x20, x19, [sp], #32
fffffff0096a4698: retab
fffffff0096a469c: bti c
fffffff0096a46a0: pacibsp
fffffff0096a46a4: sub sp, sp, #0xa0
fffffff0096a46a8: stp x20, x19, [sp, #128]
fffffff0096a46ac: stp x29, x30, [sp, #144]
fffffff0096a46b0: add x29, sp, #0x90
fffffff0096a46b4: add x8, x0, #0x110                     ; STR "`r{" @0xfffffff00809c110
fffffff0096a46b8: ldr x13, [x8, w1, uxtw #3]
fffffff0096a46bc: ldr w8, [x13, #1864]
fffffff0096a46c0: ldr w9, [x13, #1868]
fffffff0096a46c4: ldr w10, [x13, #1872]
fffffff0096a46c8: ldr w11, [x13, #1876]
fffffff0096a46cc: lsr x14, x11, #22
fffffff0096a46d0: ldr w12, [x13, #1916]
fffffff0096a46d4: ldr w15, [x13, #1908]
fffffff0096a46d8: ldr w17, [x13, #1896]
fffffff0096a46dc: mov x13, x8
fffffff0096a46e0: bfi x13, x14, #32, #10
fffffff0096a46e4: lsr x16, x9, #8
fffffff0096a46e8: ubfx x14, x9, #8, #6
fffffff0096a46ec: mov w7, #0x1
fffffff0096a46f0: lsl x16, x7, x16
fffffff0096a46f4: mov x5, #0xa26a
fffffff0096a46f8: movk x5, #0x5500, lsl #16
fffffff0096a46fc: movk x5, #0x40, lsl #32
fffffff0096a4700: movk x5, #0x4044, lsl #48
fffffff0096a4704: tst x16, x5
fffffff0096a4708: b.eq 0xfffffff0096a4718                ; AppleH16IO::AppleH16IO+0x390
fffffff0096a470c: adrp x16, 0xfffffff0077b6000           ; page @0xfffffff0077b6000
fffffff0096a4710: add x16, x16, #0xe8f                   ; STR "???" @0xfffffff0077b6e8f
fffffff0096a4714: b 0xfffffff0096a4724                   ; AppleH16IO::AppleH16IO+0x39c
fffffff0096a4718: adrp x16, 0xfffffff00809b000           ; page @0xfffffff00809b000
fffffff0096a471c: add x16, x16, #0x2b0                   ; STR "CJ{" @0xfffffff00809b2b0
fffffff0096a4720: ldr x16, [x16, x14, lsl #3]
fffffff0096a4724: and w5, w17, #0x3ffff
fffffff0096a4728: mov w6, #0xb000
fffffff0096a472c: movk w6, #0x1a01, lsl #16
fffffff0096a4730: and x6, x3, x6
fffffff0096a4734: and w19, w17, #0x3fffe
fffffff0096a4738: mov w20, #0x3632
fffffff0096a473c: cmp w19, w20
fffffff0096a4740: ccmp x6, #0x0, #0x4, eq
fffffff0096a4744: csel x6, x6, xzr, ne
fffffff0096a4748: adrp x20, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096a474c: ldr x20, [x20, #1040]                  ; MEM @0xfffffff00809c410 = 0x10000000cf1998
fffffff0096a4750: ldr x19, [x0, #176]                    ; MEM @0xfffffff00809c0b0 = 0x0
fffffff0096a4754: ldr w20, [x20]
fffffff0096a4758: lsl w7, w7, w20
fffffff0096a475c: add x7, x19, w7, sxtw
fffffff0096a4760: cmp x13, x19
fffffff0096a4764: ccmp x13, x7, #0x2, cs
fffffff0096a4768: b.cc 0xfffffff0096a479c                ; AppleH16IO::AppleH16IO+0x414
fffffff0096a476c: mov w20, #0x34c4
fffffff0096a4770: cmp w5, w20
fffffff0096a4774: mov w20, #0x34c2
fffffff0096a4778: ccmp w5, w20, #0x4, ne
fffffff0096a477c: b.ne 0xfffffff0096a47e0                ; AppleH16IO::AppleH16IO+0x458
fffffff0096a4780: and x3, x8, #0x7fffffff
fffffff0096a4784: and x19, x19, #0xfffffc007fffffff
fffffff0096a4788: cmp x3, x19
fffffff0096a478c: b.cc 0xfffffff0096a47a8                ; AppleH16IO::AppleH16IO+0x420
fffffff0096a4790: and x7, x7, #0xfffffc007fffffff
fffffff0096a4794: cmp x3, x7
fffffff0096a4798: b.cs 0xfffffff0096a47a8                ; AppleH16IO::AppleH16IO+0x420
fffffff0096a479c: mov x3, #0x0
fffffff0096a47a0: ldr x6, [x2]
fffffff0096a47a4: str x3, [x2]
fffffff0096a47a8: cbz x6, 0xfffffff0096a4830             ; AppleH16IO::AppleH16IO+0x4a8
fffffff0096a47ac: add x8, x0, #0x150                     ; STR "n={" @0xfffffff00809c150
fffffff0096a47b0: ldr x8, [x8, w1, uxtw #3]
fffffff0096a47b4: mov w9, #0x5004
fffffff0096a47b8: add x9, x8, x9
fffffff0096a47bc: str w6, [x9]
fffffff0096a47c0: lsr x9, x6, #32
fffffff0096a47c4: mov w10, #0x500c
fffffff0096a47c8: add x8, x8, x10
fffffff0096a47cc: str w9, [x8]
fffffff0096a47d0: ldp x29, x30, [sp, #144]
fffffff0096a47d4: ldp x20, x19, [sp, #128]
fffffff0096a47d8: add sp, sp, #0xa0
fffffff0096a47dc: retab
fffffff0096a47e0: mov w7, #0x3181
fffffff0096a47e4: cmp w5, w7
fffffff0096a47e8: b.ne 0xfffffff0096a47fc                ; AppleH16IO::AppleH16IO+0x474
fffffff0096a47ec: mov x7, #0x3ffffc000
fffffff0096a47f0: movk x7, #0x1145, lsl #16
fffffff0096a47f4: cmp x13, x7
fffffff0096a47f8: b.eq 0xfffffff0096a481c                ; AppleH16IO::AppleH16IO+0x494
fffffff0096a47fc: mov w7, #0x3511
fffffff0096a4800: cmp w5, w7
fffffff0096a4804: b.ne 0xfffffff0096a47a8                ; AppleH16IO::AppleH16IO+0x420
fffffff0096a4808: mov x7, #0x8000
fffffff0096a480c: movk x7, #0x9246, lsl #16
fffffff0096a4810: movk x7, #0x2, lsl #32
fffffff0096a4814: cmp x13, x7
fffffff0096a4818: b.ne 0xfffffff0096a47a8                ; AppleH16IO::AppleH16IO+0x420
fffffff0096a481c: ldr x7, [x2]
fffffff0096a4820: and x19, x7, x3
fffffff0096a4824: orr x6, x19, x6
fffffff0096a4828: bic x3, x7, x3
fffffff0096a482c: b 0xfffffff0096a47a4                   ; AppleH16IO::AppleH16IO+0x41c
fffffff0096a4830: ubfx w17, w17, #20, #10
fffffff0096a4834: ubfx w0, w9, #24, #1
fffffff0096a4838: ldr x3, [x2]
fffffff0096a483c: ubfx w2, w9, #16, #7
fffffff0096a4840: stp x17, x15, [sp, #112]
fffffff0096a4844: stp x0, x5, [sp, #96]
fffffff0096a4848: stp x16, x2, [sp, #80]
fffffff0096a484c: stp x13, x14, [sp, #64]
fffffff0096a4850: stp x11, x12, [sp, #48]
fffffff0096a4854: stp x9, x10, [sp, #32]
fffffff0096a4858: adrp x19, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a485c: add x19, x19, #0x358                   ; ADDR @0xfffffff00b46b358
fffffff0096a4860: adrp x2, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4864: add x2, x2, #0x3d0                     ; STR "AMCC PLANE%d %s error: INTSTS 0x%016llx AFERRLOG0/1/2/3/4 %#x/%#x/%#x/%#x/%#x ADDR %#llx CMD/SIZE/TYPE %#x(%s)/%#x/%#x AID/TID/vDSID %#x/%#x" @0xfffffff0077b83d0
fffffff0096a4868: stp x3, x8, [sp, #16]
fffffff0096a486c: stp x1, x4, [sp]
fffffff0096a4870: mov x0, x19
fffffff0096a4874: mov w1, #0x200
fffffff0096a4878: bl 0xfffffff0096af9f8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c80
fffffff0096a487c: mov w8, #0x6de
fffffff0096a4880: adrp x9, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4884: add x9, x9, #0xed9                     ; STR "AppleH16PlatformErrorHandler.cpp" @0xfffffff0077b6ed9
fffffff0096a4888: stp x9, x8, [sp, #8]
fffffff0096a488c: str x19, [sp]
fffffff0096a4890: adrp x0, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4894: add x0, x0, #0x461                     ; STR ""%s" @%s:%d" @0xfffffff0077b8461
fffffff0096a4898: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096a489c: bti c
fffffff0096a48a0: pacibsp
fffffff0096a48a4: sub sp, sp, #0x90
fffffff0096a48a8: stp x28, x27, [sp, #48]
fffffff0096a48ac: stp x26, x25, [sp, #64]
fffffff0096a48b0: stp x24, x23, [sp, #80]
fffffff0096a48b4: stp x22, x21, [sp, #96]
fffffff0096a48b8: stp x20, x19, [sp, #112]
fffffff0096a48bc: stp x29, x30, [sp, #128]
fffffff0096a48c0: add x29, sp, #0x80
fffffff0096a48c4: add x8, x0, #0x150                     ; STR "%#x/%#x\n" @%s:%d" @0xfffffff0077b85b1
fffffff0096a48c8: str x8, [sp, #40]
fffffff0096a48cc: ldr x8, [x8, w1, uxtw #3]
fffffff0096a48d0: mov w9, #0x500c
fffffff0096a48d4: add x9, x8, x9
fffffff0096a48d8: ldr wzr, [x9]
fffffff0096a48dc: mov w9, #0x5004
fffffff0096a48e0: add x9, x8, x9
fffffff0096a48e4: ldr w9, [x9]
fffffff0096a48e8: tbz w9, #26, 0xfffffff0096a4a04
fffffff0096a48ec: mov x19, x1
fffffff0096a48f0: mov x20, x0
fffffff0096a48f4: adrp x9, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a48f8: ldrb w9, [x9, #688]                    ; MEM @0xfffffff00b46b2b0 = 0x0
fffffff0096a48fc: tbz w9, #0, 0xfffffff0096a4918
fffffff0096a4900: ldr x9, [x20, #144]                    ; MEM @0xfffffff0077b84f1 = 0x434d4122000a7823
fffffff0096a4904: and x10, x9, #0xfffffffffbffffff
fffffff0096a4908: str x10, [x20, #144]                   ; MEM @0xfffffff0077b84f1
fffffff0096a490c: and w9, w9, #0xfbffffff
fffffff0096a4910: add x10, x8, #0x5, lsl #12
fffffff0096a4914: str w9, [x10]
fffffff0096a4918: mov w9, #0x0
fffffff0096a491c: add x24, x20, #0x190                   ; STR "AMCNP %s error: INTSTS1 %#x ** UNIDENTIFIED SOURCE **" @%s:%d" @0xfffffff0077b85f1
fffffff0096a4920: mov w11, #0x5004
fffffff0096a4924: mov w26, #0x4000000
fffffff0096a4928: mov w27, #0x500c
fffffff0096a492c: mov x28, x9
fffffff0096a4930: ldr x9, [x24, w19, uxtw #3]
fffffff0096a4934: add x9, x9, #0x11, lsl #12
fffffff0096a4938: mov x25, #0xffffffffffffff00
fffffff0096a493c: ldr w23, [x9], #4
fffffff0096a4940: cbnz w23, 0xfffffff0096a4950           ; AppleH16IO::AppleH16IO+0x5c8
fffffff0096a4944: adds x25, x25, #0x20
fffffff0096a4948: b.ne 0xfffffff0096a493c                ; AppleH16IO::AppleH16IO+0x5b4
fffffff0096a494c: b 0xfffffff0096a49d8                   ; AppleH16IO::AppleH16IO+0x650
fffffff0096a4950: ldr x22, [x20, #600]                   ; MEM @0xfffffff0077b86b9 = 0x20454352554f5320
fffffff0096a4954: mov w0, #0x0
fffffff0096a4958: bl 0xfffffff0096af9c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c50
fffffff0096a495c: mov x21, x0
fffffff0096a4960: mov x0, x22
fffffff0096a4964: bl 0xfffffff0096af638                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18c0
fffffff0096a4968: ldr w8, [x20, #592]                    ; MEM @0xfffffff0077b86b1 = 0x4445494649544e45
fffffff0096a496c: cbz w8, 0xfffffff0096a49bc             ; AppleH16IO::AppleH16IO+0x634
fffffff0096a4970: mov x9, #0x0
fffffff0096a4974: rbit w10, w23
fffffff0096a4978: clz w10, w10
fffffff0096a497c: ldr x11, [x20, #584]                   ; MEM @0xfffffff0077b86a9 = 0x44494e55202a2a20
fffffff0096a4980: mov x12, x11
fffffff0096a4984: lsl x13, x9, #4
fffffff0096a4988: ldr w13, [x11, x13]
fffffff0096a498c: sub w13, w10, w13
fffffff0096a4990: add w13, w25, w13
fffffff0096a4994: cmn w13, #0x101
fffffff0096a4998: b.eq 0xfffffff0096a49b0                ; AppleH16IO::AppleH16IO+0x628
fffffff0096a499c: add x9, x9, #0x1
fffffff0096a49a0: add x12, x12, #0x10
fffffff0096a49a4: subs x8, x8, #0x1
fffffff0096a49a8: b.eq 0xfffffff0096a49bc                ; AppleH16IO::AppleH16IO+0x634
fffffff0096a49ac: b 0xfffffff0096a4984                   ; AppleH16IO::AppleH16IO+0x5fc
fffffff0096a49b0: ldr x8, [x12, #8]
fffffff0096a49b4: add x8, x8, #0x1
fffffff0096a49b8: str x8, [x12, #8]
fffffff0096a49bc: ldr x0, [x20, #600]                    ; MEM @0xfffffff0077b86b9 = 0x20454352554f5320
fffffff0096a49c0: bl 0xfffffff0096af648                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18d0
fffffff0096a49c4: mov x0, x21
fffffff0096a49c8: bl 0xfffffff0096af9c8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c50
fffffff0096a49cc: ldr x8, [sp, #40]
fffffff0096a49d0: ldr x8, [x8, w19, uxtw #3]
fffffff0096a49d4: mov w11, #0x5004
fffffff0096a49d8: add x9, x8, x11
fffffff0096a49dc: str w26, [x9]
fffffff0096a49e0: add x10, x8, x27
fffffff0096a49e4: ldr wzr, [x10]
fffffff0096a49e8: ldr w10, [x9]
fffffff0096a49ec: add w9, w28, #0x1
fffffff0096a49f0: tbz w10, #26, 0xfffffff0096a49fc
fffffff0096a49f4: cmp w28, #0x31
fffffff0096a49f8: b.cc 0xfffffff0096a492c                ; AppleH16IO::AppleH16IO+0x5a4
fffffff0096a49fc: cmp w28, #0x31
fffffff0096a4a00: b.cs 0xfffffff0096a4a24                ; AppleH16IO::AppleH16IO+0x69c
fffffff0096a4a04: ldp x29, x30, [sp, #128]
fffffff0096a4a08: ldp x20, x19, [sp, #112]
fffffff0096a4a0c: ldp x22, x21, [sp, #96]
fffffff0096a4a10: ldp x24, x23, [sp, #80]
fffffff0096a4a14: ldp x26, x25, [sp, #64]
fffffff0096a4a18: ldp x28, x27, [sp, #48]
fffffff0096a4a1c: add sp, sp, #0x90
fffffff0096a4a20: retab
fffffff0096a4a24: mov w8, #0x495
fffffff0096a4a28: adrp x10, 0xfffffff0077b6000           ; page @0xfffffff0077b6000
fffffff0096a4a2c: add x10, x10, #0xed9                   ; STR "AppleH16PlatformErrorHandler.cpp" @0xfffffff0077b6ed9
fffffff0096a4a30: stp x10, x8, [sp, #16]
fffffff0096a4a34: stp x19, x9, [sp]
fffffff0096a4a38: adrp x0, 0xfffffff0077b7000            ; page @0xfffffff0077b7000
fffffff0096a4a3c: add x0, x0, #0xdbb                     ; STR ""Too many DSID timeout interrupts on plane %d. cnt:%d\n" @%s:%d" @0xfffffff0077b7dbb
fffffff0096a4a40: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096a4a44: bti c
fffffff0096a4a48: pacibsp
fffffff0096a4a4c: sub sp, sp, #0xf0
fffffff0096a4a50: stp x26, x25, [sp, #160]
fffffff0096a4a54: stp x24, x23, [sp, #176]
fffffff0096a4a58: stp x22, x21, [sp, #192]
fffffff0096a4a5c: stp x20, x19, [sp, #208]
fffffff0096a4a60: stp x29, x30, [sp, #224]
fffffff0096a4a64: add x29, sp, #0xe0
fffffff0096a4a68: mov x20, x4
fffffff0096a4a6c: mov x21, x3
fffffff0096a4a70: mov x22, x2
fffffff0096a4a74: mov x19, x1
fffffff0096a4a78: mov x23, x0
fffffff0096a4a7c: add x8, x0, #0x110                     ; STR "%08lx" @%s:%d" @0xfffffff0077b7ecb
fffffff0096a4a80: ldr x8, [x8, w1, uxtw #3]
fffffff0096a4a84: ldr w26, [x8, #3080]
fffffff0096a4a88: ldr w24, [x8, #3084]
fffffff0096a4a8c: and w25, w24, #0x3ff
fffffff0096a4a90: ldr x8, [x2]                           ; MEM @0xfffffff0077b83d0 = 0x414c502043434d41
fffffff0096a4a94: adrp x9, 0xfffffff0077bb000            ; page @0xfffffff0077bb000
fffffff0096a4a98: ldr d0, [x9, #640]                     ; MEM @0xfffffff0077bb280 = 0x100000000
fffffff0096a4a9c: stur d0, [x29, #-104]
fffffff0096a4aa0: stp w8, wzr, [x29, #-96]
fffffff0096a4aa4: stur w1, [x29, #-88]
fffffff0096a4aa8: dup v0.4s, w24
fffffff0096a4aac: adrp x8, 0xfffffff0077bb000            ; page @0xfffffff0077bb000
fffffff0096a4ab0: ldr q1, [x8, #656]                     ; MEM @0xfffffff0077bb290 = 0xffffffe9ffffffe4
fffffff0096a4ab4: ushl v0.4s, v0.4s, v1.4s
fffffff0096a4ab8: adrp x8, 0xfffffff0077bb000            ; page @0xfffffff0077bb000
fffffff0096a4abc: ldr q1, [x8, #672]                     ; MEM @0xfffffff0077bb2a0 = 0xf00000007
fffffff0096a4ac0: and v0.16b, v0.16b, v1.16b
fffffff0096a4ac4: str q0, [sp, #96]
fffffff0096a4ac8: stur q0, [x29, #-84]
fffffff0096a4acc: stur w25, [x29, #-68]
fffffff0096a4ad0: sub x0, x29, #0x68
fffffff0096a4ad4: bl 0xfffffff0096af9a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c30
fffffff0096a4ad8: ldr w8, [x23, #136]                    ; MEM @0xfffffff0077b7e43 = 0x22207325203a726f
fffffff0096a4adc: cbz w8, 0xfffffff0096a4aec             ; AppleH16IO::AppleH16IO+0x764
fffffff0096a4ae0: adrp x8, 0xfffffff00b466000            ; page @0xfffffff00b466000
fffffff0096a4ae4: ldrb w8, [x8, #1424]                   ; MEM @0xfffffff00b466590 = 0x1
fffffff0096a4ae8: tbnz w8, #0, 0xfffffff0096a4b2c
fffffff0096a4aec: lsr x8, x21, #32
fffffff0096a4af0: add x9, x23, #0x150                    ; STR " @%s:%d" @0xfffffff0077b7f0b
fffffff0096a4af4: ldr x9, [x9, w19, uxtw #3]
fffffff0096a4af8: mov w10, #0x500c
fffffff0096a4afc: add x10, x9, x10
fffffff0096a4b00: str w8, [x10]
fffffff0096a4b04: mov w8, #0x5004
fffffff0096a4b08: add x8, x9, x8
fffffff0096a4b0c: str w21, [x8]
fffffff0096a4b10: ldp x29, x30, [sp, #224]
fffffff0096a4b14: ldp x20, x19, [sp, #208]
fffffff0096a4b18: ldp x22, x21, [sp, #192]
fffffff0096a4b1c: ldp x24, x23, [sp, #176]
fffffff0096a4b20: ldp x26, x25, [sp, #160]
fffffff0096a4b24: add sp, sp, #0xf0
fffffff0096a4b28: retab
fffffff0096a4b2c: ldr x8, [x22]
fffffff0096a4b30: and w9, w26, #0x3f
fffffff0096a4b34: ldr q0, [sp, #96]
fffffff0096a4b38: fmov w10, s0
fffffff0096a4b3c: mov w11, v0.s[1]
fffffff0096a4b40: mov w12, v0.s[2]
fffffff0096a4b44: mov w13, v0.s[3]
fffffff0096a4b48: mov w14, #0x626
fffffff0096a4b4c: adrp x15, 0xfffffff0077b6000           ; page @0xfffffff0077b6000
fffffff0096a4b50: add x15, x15, #0xed9                   ; STR "AppleH16PlatformErrorHandler.cpp" @0xfffffff0077b6ed9
fffffff0096a4b54: stp x15, x14, [sp, #80]
fffffff0096a4b58: stp x25, x9, [sp, #64]
fffffff0096a4b5c: stp x12, x13, [sp, #48]
fffffff0096a4b60: stp x10, x11, [sp, #32]
fffffff0096a4b64: stp x8, x24, [sp, #16]
fffffff0096a4b68: adrp x0, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4b6c: add x0, x0, #0x174                     ; STR ""AMCC PLANE%d %s error: INTSTS 0x%016llx ECCONEBITERRLOG(Bank/Way/Index/BitOffCL/BitOffHCL) %#x(%#x/%#x/%#x/%#x/%#x) ERRBITCNT %#x" @%s:%d" @0xfffffff0077b8174
fffffff0096a4b70: stp x19, x20, [sp]
fffffff0096a4b74: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096a4b78: bti c
fffffff0096a4b7c: pacibsp
fffffff0096a4b80: stp x24, x23, [sp, #-64]!
fffffff0096a4b84: stp x22, x21, [sp, #16]
fffffff0096a4b88: stp x20, x19, [sp, #32]
fffffff0096a4b8c: stp x29, x30, [sp, #48]
fffffff0096a4b90: add x29, sp, #0x30
fffffff0096a4b94: sub sp, sp, #0x1c0
fffffff0096a4b98: mov x20, x3
fffffff0096a4b9c: mov x23, x2
fffffff0096a4ba0: mov x22, x1
fffffff0096a4ba4: mov x19, x0
fffffff0096a4ba8: add x8, sp, #0x60
fffffff0096a4bac: add x8, x8, #0x14e
fffffff0096a4bb0: movi v0.2d, #0x0
fffffff0096a4bb4: str q0, [x8]
fffffff0096a4bb8: stp q0, q0, [sp, #400]
fffffff0096a4bbc: stp q0, q0, [sp, #368]
fffffff0096a4bc0: stp q0, q0, [sp, #336]
fffffff0096a4bc4: stp q0, q0, [sp, #304]
fffffff0096a4bc8: stp q0, q0, [sp, #272]
fffffff0096a4bcc: stp q0, q0, [sp, #240]
fffffff0096a4bd0: stp q0, q0, [sp, #208]
fffffff0096a4bd4: stp q0, q0, [sp, #176]
fffffff0096a4bd8: stp q0, q0, [sp, #144]
fffffff0096a4bdc: stp q0, q0, [sp, #112]
fffffff0096a4be0: str q0, [sp, #96]
fffffff0096a4be4: ldr x8, [x3, #40]
fffffff0096a4be8: ldr w9, [x2]                           ; MEM @0xfffffff0077b83d0 = 0x414c502043434d41
fffffff0096a4bec: stp x8, x9, [sp, #8]
fffffff0096a4bf0: str x22, [sp]
fffffff0096a4bf4: adrp x2, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4bf8: add x2, x2, #0x8d8                     ; STR "DCS CHANNEL %u %s error: INTSTS 0x%08x" @0xfffffff0077b88d8
fffffff0096a4bfc: add x0, sp, #0x60
fffffff0096a4c00: mov w1, #0x15e
fffffff0096a4c04: bl 0xfffffff0096af9f8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c80
fffffff0096a4c08: mov x21, x0
fffffff0096a4c0c: ldr x0, [x20, #16]
fffffff0096a4c10: adrp x1, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4c14: add x1, x1, #0xbc3                     ; STR "mcu" @0xfffffff0077b6bc3
fffffff0096a4c18: bl 0xfffffff0096afa08                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c90
fffffff0096a4c1c: cbnz w0, 0xfffffff0096a4c28            ; AppleH16IO::AppleH16IO+0x8a0
fffffff0096a4c20: ldrb w8, [x23, #2]                     ; MEM @0xfffffff0077b83d2 = 0x43
fffffff0096a4c24: tbnz w8, #6, 0xfffffff0096a4c9c
fffffff0096a4c28: ldr x23, [x20, #16]
fffffff0096a4c2c: adrp x1, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4c30: add x1, x1, #0x915                     ; STR "evt" @0xfffffff0077b8915
fffffff0096a4c34: mov x0, x23
fffffff0096a4c38: bl 0xfffffff0096afa08                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c90
fffffff0096a4c3c: cbz w0, 0xfffffff0096a4c54             ; AppleH16IO::AppleH16IO+0x8cc
fffffff0096a4c40: adrp x1, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4c44: add x1, x1, #0x919                     ; STR "spll_evt" @0xfffffff0077b8919
fffffff0096a4c48: mov x0, x23
fffffff0096a4c4c: bl 0xfffffff0096afa08                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c90
fffffff0096a4c50: cbnz w0, 0xfffffff0096a4ccc            ; AppleH16IO::AppleH16IO+0x944
fffffff0096a4c54: ldr w8, [x20, #4]
fffffff0096a4c58: ldr w9, [x20, #12]
fffffff0096a4c5c: add w8, w9, w8
fffffff0096a4c60: add w9, w8, #0x4
fffffff0096a4c64: ldr x10, [x19, #568]                   ; MEM @0xfffffff0077b83ac = 0x2f4449412f444d43
fffffff0096a4c68: mov w11, w22
fffffff0096a4c6c: add x10, x10, x11, lsl #21
fffffff0096a4c70: add w8, w8, #0x8
fffffff0096a4c74: add x11, sp, #0x60
fffffff0096a4c78: add x0, x11, w21, uxtw
fffffff0096a4c7c: mov w11, #0x15e
fffffff0096a4c80: sub x1, x11, w21, uxtw
fffffff0096a4c84: ldr w9, [x10, w9, uxtw]
fffffff0096a4c88: ldr w8, [x10, w8, uxtw]
fffffff0096a4c8c: stp x9, x8, [sp]
fffffff0096a4c90: adrp x2, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4c94: add x2, x2, #0x922                     ; STR " DATA0 0x%08x, DATA1 0x%08x" @0xfffffff0077b8922
fffffff0096a4c98: b 0xfffffff0096a4d50                   ; AppleH16IO::AppleH16IO+0x9c8
fffffff0096a4c9c: ldr x8, [x19, #568]                    ; MEM @0xfffffff0077b83ac = 0x2f4449412f444d43
fffffff0096a4ca0: mov w9, w22
fffffff0096a4ca4: add x8, x8, x9, lsl #21
fffffff0096a4ca8: add x9, sp, #0x60
fffffff0096a4cac: add x0, x9, w21, uxtw
fffffff0096a4cb0: mov w9, #0x15e
fffffff0096a4cb4: sub x1, x9, w21, uxtw
fffffff0096a4cb8: ldr w8, [x8, #2032]
fffffff0096a4cbc: str x8, [sp]
fffffff0096a4cc0: adrp x2, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4cc4: add x2, x2, #0x8ff                     ; STR " UFDI_ERR_STS: 0x%08x" @0xfffffff0077b88ff
fffffff0096a4cc8: b 0xfffffff0096a4d50                   ; AppleH16IO::AppleH16IO+0x9c8
fffffff0096a4ccc: adrp x1, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4cd0: add x1, x1, #0xccf                     ; STR "mce" @0xfffffff0077b6ccf
fffffff0096a4cd4: mov x0, x23
fffffff0096a4cd8: bl 0xfffffff0096afa08                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c90
fffffff0096a4cdc: adrp x8, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a4ce0: add x8, x8, #0x190                     ; ADDR @0xfffffff00809b190
fffffff0096a4ce4: cmp x20, x8
fffffff0096a4ce8: b.ne 0xfffffff0096a4d54                ; AppleH16IO::AppleH16IO+0x9cc
fffffff0096a4cec: cbnz w0, 0xfffffff0096a4d54            ; AppleH16IO::AppleH16IO+0x9cc
fffffff0096a4cf0: ldr x8, [x19, #552]                    ; MEM @0xfffffff0077b839c = 0x444441207823252f
fffffff0096a4cf4: add x9, sp, #0x60
fffffff0096a4cf8: ldr w10, [x8, #32]
fffffff0096a4cfc: add x0, x9, w21, uxtw
fffffff0096a4d00: mov w9, #0x15e
fffffff0096a4d04: ldr w11, [x8]
fffffff0096a4d08: ldr w12, [x8, #4]
fffffff0096a4d0c: sub x1, x9, w21, uxtw
fffffff0096a4d10: ldr w9, [x8, #52]
fffffff0096a4d14: ldr w13, [x8, #48]
fffffff0096a4d18: ldr w14, [x8, #64]
fffffff0096a4d1c: ldr w15, [x8, #56]
fffffff0096a4d20: ldr w16, [x8, #60]
fffffff0096a4d24: ldr w17, [x8, #68]
fffffff0096a4d28: ldr w2, [x8, #72]
fffffff0096a4d2c: ldr w8, [x8, #76]
fffffff0096a4d30: stp x2, x8, [sp, #72]
fffffff0096a4d34: stp x16, x17, [sp, #56]
fffffff0096a4d38: stp x14, x15, [sp, #40]
fffffff0096a4d3c: stp x9, x13, [sp, #24]
fffffff0096a4d40: adrp x2, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4d44: add x2, x2, #0x93e                     ; STR " CLLT_STATUS 0x%08x EVENT_CFG 0x%08x GLB_CTL 0x%08x DISP0_CTL 0x%08x ISP_CTL 0x%08x SIO_ADMA_CTL 0x%08x DISP0_GRT_CTL 0x%08x DISPEXT_CTL 0x%" @0xfffffff0077b893e
fffffff0096a4d48: stp x11, x12, [sp, #8]
fffffff0096a4d4c: str x10, [sp]
fffffff0096a4d50: bl 0xfffffff0096af9f8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c80
fffffff0096a4d54: mov w8, #0x890
fffffff0096a4d58: str x8, [sp, #16]
fffffff0096a4d5c: adrp x8, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4d60: add x8, x8, #0xed9                     ; STR "AppleH16PlatformErrorHandler.cpp" @0xfffffff0077b6ed9
fffffff0096a4d64: add x9, sp, #0x60
fffffff0096a4d68: stp x9, x8, [sp]
fffffff0096a4d6c: adrp x0, 0xfffffff0077b8000            ; page @0xfffffff0077b8000
fffffff0096a4d70: add x0, x0, #0x461                     ; STR ""%s" @%s:%d" @0xfffffff0077b8461
fffffff0096a4d74: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096a4d78: bti c
fffffff0096a4d7c: cmp w1, #0x3f
fffffff0096a4d80: b.hi 0xfffffff0096a4da4                ; AppleH16IO::AppleH16IO+0xa1c
fffffff0096a4d84: mov w8, #0x1
fffffff0096a4d88: lsl x8, x8, x1
fffffff0096a4d8c: mov x9, #0xa26a
fffffff0096a4d90: movk x9, #0x5500, lsl #16
fffffff0096a4d94: movk x9, #0x40, lsl #32
fffffff0096a4d98: movk x9, #0x4044, lsl #48
fffffff0096a4d9c: tst x8, x9
fffffff0096a4da0: b.eq 0xfffffff0096a4db0                ; AppleH16IO::AppleH16IO+0xa28
fffffff0096a4da4: adrp x0, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4da8: add x0, x0, #0xe8f                     ; STR "???" @0xfffffff0077b6e8f
fffffff0096a4dac: ret
fffffff0096a4db0: mov w8, w1
fffffff0096a4db4: adrp x9, 0xfffffff00809b000            ; page @0xfffffff00809b000
fffffff0096a4db8: add x9, x9, #0x2b0                     ; STR "CJ{" @0xfffffff00809b2b0
fffffff0096a4dbc: lsl x8, x8, #3
fffffff0096a4dc0: cmp x8, w8, sxtw
fffffff0096a4dc4: add x10, x9, w8, sxtw
fffffff0096a4dc8: add x16, x9, x8
fffffff0096a4dcc: movk x16, #0x2bad, lsl #48
fffffff0096a4dd0: csel x10, x10, x16, eq
fffffff0096a4dd4: ldr x0, [x10]
fffffff0096a4dd8: ret
fffffff0096a4ddc: bti c
fffffff0096a4de0: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4de4: ldr x2, [x2, #1120]                    ; MEM @0xfffffff00809c460 = 0x10000000d8d208
fffffff0096a4de8: ldr x16, [x2, #184]!
fffffff0096a4dec: mov x17, x2
fffffff0096a4df0: movk x17, #0x43aa, lsl #48
fffffff0096a4df4: braa x16, x17
fffffff0096a4df8: bti c
fffffff0096a4dfc: pacibsp
fffffff0096a4e00: sub sp, sp, #0xa0
fffffff0096a4e04: stp x28, x27, [sp, #64]
fffffff0096a4e08: stp x26, x25, [sp, #80]
fffffff0096a4e0c: stp x24, x23, [sp, #96]
fffffff0096a4e10: stp x22, x21, [sp, #112]
fffffff0096a4e14: stp x20, x19, [sp, #128]
fffffff0096a4e18: stp x29, x30, [sp, #144]
fffffff0096a4e1c: add x29, sp, #0x90
fffffff0096a4e20: mov x20, x1
fffffff0096a4e24: mov x25, x0
fffffff0096a4e28: str wzr, [sp, #60]
fffffff0096a4e2c: str x1, [x0, #168]
fffffff0096a4e30: adrp x8, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4e34: ldr x8, [x8, #1120]                    ; MEM @0xfffffff00809c460 = 0x10000000d8d208
fffffff0096a4e38: add x9, x8, #0x2c0
fffffff0096a4e3c: ldr x8, [x8, #704]
fffffff0096a4e40: mov x17, x9
fffffff0096a4e44: movk x17, #0x3c68, lsl #48
fffffff0096a4e48: blraa x8, x17
fffffff0096a4e4c: tbz w0, #0, 0xfffffff0096a5da4
fffffff0096a4e50: str x25, [sp]
fffffff0096a4e54: adrp x0, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4e58: add x0, x0, #0xefa                     ; DATA __PRELINK_TEXT,__text @0xfffffff0077b6efa+0x7aaefa
fffffff0096a4e5c: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a4e60: str wzr, [sp, #56]
fffffff0096a4e64: mrs x8, midr_el1
fffffff0096a4e68: adrp x19, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096a4e6c: ldr x19, [x19, #1080]                  ; MEM @0xfffffff00809c438 = 0x10000000d8d798
fffffff0096a4e70: tst x8, #0xf00000
fffffff0096a4e74: b.eq 0xfffffff0096a4f04                ; AppleH16IO::AppleH16IO+0xb7c
fffffff0096a4e78: ldr x16, [x20]
fffffff0096a4e7c: mov x17, x20
fffffff0096a4e80: movk x17, #0xcda1, lsl #48
fffffff0096a4e84: autda x16, x17
fffffff0096a4e88: mov x17, #0x118
fffffff0096a4e8c: add x16, x16, x17
fffffff0096a4e90: ldr x8, [x16]
fffffff0096a4e94: adrp x1, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4e98: add x1, x1, #0xf2e                     ; STR "trueuc-irq-enable" @0xfffffff0077b6f2e
fffffff0096a4e9c: mov x0, x20
fffffff0096a4ea0: movk x16, #0x37a5, lsl #48
fffffff0096a4ea4: blraa x8, x16
fffffff0096a4ea8: ldr x1, [x19]
fffffff0096a4eac: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a4eb0: cbz x0, 0xfffffff0096a4f04             ; AppleH16IO::AppleH16IO+0xb7c
fffffff0096a4eb4: mov x21, x0
fffffff0096a4eb8: ldr x16, [x0]
fffffff0096a4ebc: mov x17, x0
fffffff0096a4ec0: movk x17, #0xcda1, lsl #48
fffffff0096a4ec4: autda x16, x17
fffffff0096a4ec8: ldr x8, [x16, #160]!
fffffff0096a4ecc: movk x16, #0xbb9b, lsl #48
fffffff0096a4ed0: blraa x8, x16
fffffff0096a4ed4: cmp w0, #0x4
fffffff0096a4ed8: b.ne 0xfffffff0096a4f04                ; AppleH16IO::AppleH16IO+0xb7c
fffffff0096a4edc: mov x8, x21
fffffff0096a4ee0: movk x8, #0xcda1, lsl #48
fffffff0096a4ee4: ldr x16, [x21]
fffffff0096a4ee8: autda x16, x8
fffffff0096a4eec: ldr x8, [x16, #216]!
fffffff0096a4ef0: mov x0, x21
fffffff0096a4ef4: movk x16, #0xd240, lsl #48
fffffff0096a4ef8: blraa x8, x16
fffffff0096a4efc: ldr w8, [x0]
fffffff0096a4f00: str w8, [sp, #56]
fffffff0096a4f04: adrp x0, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4f08: add x0, x0, #0xf2e                     ; STR "trueuc-irq-enable" @0xfffffff0077b6f2e
fffffff0096a4f0c: mov w21, #0x4
fffffff0096a4f10: add x1, sp, #0x38
fffffff0096a4f14: mov w2, #0x4
fffffff0096a4f18: bl 0xfffffff0096af698                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1920
fffffff0096a4f1c: ldr w8, [sp, #56]
fffffff0096a4f20: mvn w8, w8
fffffff0096a4f24: str w8, [x25, #152]
fffffff0096a4f28: str x21, [sp, #48]
fffffff0096a4f2c: adrp x0, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4f30: add x0, x0, #0xf40                     ; STR "kern.development" @0xfffffff0077b6f40
fffffff0096a4f34: add x1, x25, #0x88
fffffff0096a4f38: add x2, sp, #0x30
fffffff0096a4f3c: mov x3, #0x0
fffffff0096a4f40: mov x4, #0x0
fffffff0096a4f44: bl 0xfffffff0096afa38                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1cc0
fffffff0096a4f48: cbz w0, 0xfffffff0096a4f5c             ; AppleH16IO::AppleH16IO+0xbd4
fffffff0096a4f4c: stur wzr, [x25, #136]
fffffff0096a4f50: adrp x0, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4f54: add x0, x0, #0xf51                     ; STR "Could not read sysctl kern.development!" @0xfffffff0077b6f51
fffffff0096a4f58: bl 0xfffffff0096af998                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c20
fffffff0096a4f5c: str xzr, [x25, #176]
fffffff0096a4f60: ldr x16, [x20]
fffffff0096a4f64: mov x26, x20
fffffff0096a4f68: movk x26, #0xcda1, lsl #48
fffffff0096a4f6c: mov x17, x20
fffffff0096a4f70: movk x17, #0xcda1, lsl #48
fffffff0096a4f74: autda x16, x17
fffffff0096a4f78: mov x17, #0x118
fffffff0096a4f7c: add x16, x16, x17
fffffff0096a4f80: ldr x8, [x16]
fffffff0096a4f84: adrp x1, 0xfffffff0077b6000            ; page @0xfffffff0077b6000
fffffff0096a4f88: add x1, x1, #0xf79                     ; STR "error-reflector" @0xfffffff0077b6f79
fffffff0096a4f8c: mov x0, x20
fffffff0096a4f90: movk x16, #0x37a5, lsl #48
fffffff0096a4f94: blraa x8, x16
fffffff0096a4f98: ldr x19, [x19]
fffffff0096a4f9c: mov x1, x19
fffffff0096a4fa0: bl 0xfffffff0096af7a8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1a30
fffffff0096a4fa4: cbz x0, 0xfffffff0096a4ff8             ; AppleH16IO::AppleH16IO+0xc70
fffffff0096a4fa8: mov x22, x0
fffffff0096a4fac: ldr x16, [x0]
fffffff0096a4fb0: mov x17, x0
fffffff0096a4fb4: movk x17, #0xcda1, lsl #48
fffffff0096a4fb8: autda x16, x17
fffffff0096a4fbc: ldr x8, [x16, #160]!
fffffff0096a4fc0: movk x16, #0xbb9b, lsl #48
fffffff0096a4fc4: blraa x8, x16
fffffff0096a4fc8: cmp w0, #0x8
fffffff0096a4fcc: b.ne 0xfffffff0096a4ff8                ; AppleH16IO::AppleH16IO+0xc70
fffffff0096a4fd0: mov x8, x22
fffffff0096a4fd4: movk x8, #0xcda1, lsl #48
fffffff0096a4fd8: ldr x16, [x22]
fffffff0096a4fdc: autda x16, x8
fffffff0096a4fe0: ldr x8, [x16, #216]!
fffffff0096a4fe4: mov x0, x22
fffffff0096a4fe8: movk x16, #0xd240, lsl #48
fffffff0096a4fec: blraa x8, x16
fffffff0096a4ff0: ldr x8, [x0]
fffffff0096a4ff4: str x8, [x25, #176]
fffffff0096a4ff8: ldr x16, [x20]
fffffff0096a4ffc: autda x16, x26
