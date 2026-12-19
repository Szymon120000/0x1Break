fffffff0084b25fc: bti c
fffffff0084b2600: ldr w8, [x0, #160]
fffffff0084b2604: cmp w2, w8
fffffff0084b2608: b.cs 0xfffffff0084b269c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0xa0
fffffff0084b260c: sub w8, w1, #0x5
fffffff0084b2610: cmp w8, #0x3
fffffff0084b2614: b.cs 0xfffffff0084b26a8                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0xac
fffffff0084b2618: ubfiz x8, x8, #2, #32
fffffff0084b261c: adrp x9, 0xfffffff00715f000            ; page @0xfffffff00715f000
fffffff0084b2620: add x9, x9, #0x780                     ; DATA __PRELINK_TEXT,__text @0xfffffff00715f780+0x153780
fffffff0084b2624: cmp x8, w8, sxtw
fffffff0084b2628: add x10, x9, w8, sxtw
fffffff0084b262c: add x16, x9, x8
fffffff0084b2630: movk x16, #0x2bad, lsl #48
fffffff0084b2634: csel x10, x10, x16, eq
fffffff0084b2638: ldr x8, [x0, #168]
fffffff0084b263c: ubfiz x9, x2, #2, #32
fffffff0084b2640: cmp x9, w9, sxtw
fffffff0084b2644: add x11, x8, w9, sxtw
fffffff0084b2648: add x16, x8, x9
fffffff0084b264c: movk x16, #0x2bad, lsl #48
fffffff0084b2650: csel x11, x11, x16, eq
fffffff0084b2654: ldr w2, [x10]
fffffff0084b2658: ldr x0, [x0, #136]
fffffff0084b265c: ldr w1, [x11]
fffffff0084b2660: ldr x16, [x0]
fffffff0084b2664: mov x17, x0
fffffff0084b2668: movk x17, #0xcda1, lsl #48
fffffff0084b266c: autda x16, x17
fffffff0084b2670: mov x17, #0x568
fffffff0084b2674: add x16, x16, x17
fffffff0084b2678: ldr x8, [x16]
fffffff0084b267c: mov x3, x16
fffffff0084b2680: mov x16, x8
fffffff0084b2684: eor x17, x30, x30, lsl #1
fffffff0084b2688: tbz x17, #62, 0xfffffff0084b2690
fffffff0084b268c: brk #0xc471
fffffff0084b2690: mov x17, x3
fffffff0084b2694: movk x17, #0x61db, lsl #48
fffffff0084b2698: braa x16, x17
fffffff0084b269c: mov w0, #0x2c7
fffffff0084b26a0: movk w0, #0xe000, lsl #16
fffffff0084b26a4: ret
fffffff0084b26a8: pacibsp
fffffff0084b26ac: stp x29, x30, [sp, #-16]!
fffffff0084b26b0: mov x29, sp
fffffff0084b26b4: bl 0xfffffff0084f8c2c                  ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj.cold.1
fffffff0084b26b8: bti c
fffffff0084b26bc: ldr w8, [x0, #232]
fffffff0084b26c0: cmp w1, w8
fffffff0084b26c4: b.cs 0xfffffff0084b2734                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x138
fffffff0084b26c8: ldr x8, [x0, #224]
fffffff0084b26cc: ubfiz x9, x1, #2, #32
fffffff0084b26d0: cmp x9, w9, sxtw
fffffff0084b26d4: add x10, x8, w9, sxtw
fffffff0084b26d8: add x16, x8, x9
fffffff0084b26dc: movk x16, #0x2bad, lsl #48
fffffff0084b26e0: csel x10, x10, x16, eq
fffffff0084b26e4: ldr w9, [x10]
fffffff0084b26e8: lsr w8, w9, #28
fffffff0084b26ec: cmn w2, #0x1
fffffff0084b26f0: csel w3, w8, w2, eq
fffffff0084b26f4: ldr x8, [x0, #136]
fffffff0084b26f8: ldr x2, [x0, #240]
fffffff0084b26fc: ldr x16, [x8]
fffffff0084b2700: mov x17, x8
fffffff0084b2704: movk x17, #0xcda1, lsl #48
fffffff0084b2708: autda x16, x17
fffffff0084b270c: mov x17, #0x588
fffffff0084b2710: add x16, x16, x17
fffffff0084b2714: ldr x10, [x16]
fffffff0084b2718: mov x4, x16
fffffff0084b271c: and w1, w9, #0xfffffff
fffffff0084b2720: mov x16, x10
fffffff0084b2724: mov x0, x8
fffffff0084b2728: mov x17, x4
fffffff0084b272c: movk x17, #0xb37c, lsl #48
fffffff0084b2730: braa x16, x17
fffffff0084b2734: mov w0, #0x2c7
fffffff0084b2738: movk w0, #0xe000, lsl #16
fffffff0084b273c: ret
fffffff0084b2740: bti c
fffffff0084b2744: ldr w8, [x0, #216]
fffffff0084b2748: cmp w2, w8
fffffff0084b274c: b.cs 0xfffffff0084b27d0                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x1d4
fffffff0084b2750: cmp w1, #0x0
fffffff0084b2754: mov w8, #0x80000000
fffffff0084b2758: csel w8, wzr, w8, eq
fffffff0084b275c: ldr x9, [x0, #208]
fffffff0084b2760: ubfiz x10, x2, #2, #32
fffffff0084b2764: cmp x10, w10, sxtw
fffffff0084b2768: add x11, x9, w10, sxtw
fffffff0084b276c: add x16, x9, x10
fffffff0084b2770: movk x16, #0x2bad, lsl #48
fffffff0084b2774: csel x11, x11, x16, eq
fffffff0084b2778: bfxil w8, w3, #0, #31
fffffff0084b277c: ldr w10, [x11]
fffffff0084b2780: lsr w9, w10, #28
fffffff0084b2784: cmn w4, #0x1
fffffff0084b2788: csel w4, w9, w4, eq
fffffff0084b278c: ldr x9, [x0, #136]
fffffff0084b2790: ldr x3, [x0, #240]
fffffff0084b2794: ldr x16, [x9]
fffffff0084b2798: mov x17, x9
fffffff0084b279c: movk x17, #0xcda1, lsl #48
fffffff0084b27a0: autda x16, x17
fffffff0084b27a4: mov x17, #0x580
fffffff0084b27a8: add x16, x16, x17
fffffff0084b27ac: ldr x11, [x16]
fffffff0084b27b0: mov x5, x16
fffffff0084b27b4: and w1, w10, #0xfffffff
fffffff0084b27b8: mov x16, x11
fffffff0084b27bc: mov x0, x9
fffffff0084b27c0: mov x2, x8
fffffff0084b27c4: mov x17, x5
fffffff0084b27c8: movk x17, #0xd7c0, lsl #48
fffffff0084b27cc: braa x16, x17
fffffff0084b27d0: mov w0, #0x2c7
fffffff0084b27d4: movk w0, #0xe000, lsl #16
fffffff0084b27d8: ret
fffffff0084b27dc: bti c
fffffff0084b27e0: ldr w9, [x0, #216]
fffffff0084b27e4: cmp w2, w9
fffffff0084b27e8: b.cs 0xfffffff0084b2858                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x25c
fffffff0084b27ec: mov x8, x1
fffffff0084b27f0: ldr x9, [x0, #208]
fffffff0084b27f4: ubfiz x10, x2, #2, #32
fffffff0084b27f8: cmp x10, w10, sxtw
fffffff0084b27fc: add x11, x9, w10, sxtw
fffffff0084b2800: add x16, x9, x10
fffffff0084b2804: movk x16, #0x2bad, lsl #48
fffffff0084b2808: csel x11, x11, x16, eq
fffffff0084b280c: ldr w9, [x11]
fffffff0084b2810: lsr w10, w9, #28
fffffff0084b2814: cmn w3, #0x1
fffffff0084b2818: csel w3, w10, w3, eq
fffffff0084b281c: ldr x0, [x0, #136]
fffffff0084b2820: ldr x16, [x0]
fffffff0084b2824: mov x17, x0
fffffff0084b2828: movk x17, #0xcda1, lsl #48
fffffff0084b282c: autda x16, x17
fffffff0084b2830: mov x17, #0x590
fffffff0084b2834: add x16, x16, x17
fffffff0084b2838: ldr x10, [x16]
fffffff0084b283c: mov x4, x16
fffffff0084b2840: and w1, w9, #0xfffffff
fffffff0084b2844: mov x16, x10
fffffff0084b2848: mov x2, x8
fffffff0084b284c: mov x17, x4
fffffff0084b2850: movk x17, #0xfe9f, lsl #48
fffffff0084b2854: braa x16, x17
fffffff0084b2858: mov w0, #0x2c7
fffffff0084b285c: movk w0, #0xe000, lsl #16
fffffff0084b2860: ret
