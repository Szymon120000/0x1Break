0xfffffff0270e2e9c: bti      c
0xfffffff0270e2ea0: mov      x8, x0
0xfffffff0270e2ea4: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e2ea8: add      x0, x0, #0xedf  ; -> 0xfffffff027014edf STR='INVALID_DISPATCH_TABLE_ID'
0xfffffff0270e2eac: cmp      w8, #0x13
0xfffffff0270e2eb0: b.hi     0xfffffff0270e2ed0 <__start+0x42b48>  ; target=0xfffffff0270e2ed0
0xfffffff0270e2eb4: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e2eb8: add      x9, x9, #0x5a0  ; -> 0xfffffff02701f5a0
0xfffffff0270e2ebc: mov      w10, w8
0xfffffff0270e2ec0: ldr      x8, [x9, w8, uxtw #3]
0xfffffff0270e2ec4: and      x9, x10, #0x1c
0xfffffff0270e2ec8: cmp      x9, #0x10
0xfffffff0270e2ecc: csel     x0, x0, x8, eq
0xfffffff0270e2ed0: ret        ; RET
0xfffffff0270e2ed4: pacibsp  
0xfffffff0270e2ed8: sub      sp, sp, #0x90
0xfffffff0270e2edc: stp      x26, x25, [sp, #0x40]
0xfffffff0270e2ee0: stp      x24, x23, [sp, #0x50]
0xfffffff0270e2ee4: stp      x22, x21, [sp, #0x60]
0xfffffff0270e2ee8: stp      x20, x19, [sp, #0x70]
0xfffffff0270e2eec: stp      x29, x30, [sp, #0x80]
0xfffffff0270e2ef0: add      x29, sp, #0x80
0xfffffff0270e2ef4: mov      x19, x0
0xfffffff0270e2ef8: adrp     x21, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e2efc: ldr      x8, [x21, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e2f00: ldr      x8, [x8]
0xfffffff0270e2f04: cbnz     x8, 0xfffffff0270e2fc4 <__start+0x42c3c>  ; target=0xfffffff0270e2fc4
0xfffffff0270e2f08: adrp     x8, 0xfffffff027106000  ; page 0xfffffff027106000
0xfffffff0270e2f0c: add      x8, x8, #0x1c0  ; -> 0xfffffff0271061c0
0xfffffff0270e2f10: ldapr    x8, [x8]
0xfffffff0270e2f14: tbnz     w8, #0x11, 0xfffffff0270e2fbc <__start+0x42c34>  ; target=0x11
0xfffffff0270e2f18: adrp     x22, 0xfffffff027101000  ; page 0xfffffff027101000
0xfffffff0270e2f1c: ldr      w8, [x22, #0x398]  ; [...] -> 0xfffffff027101398
0xfffffff0270e2f20: cbz      w8, 0xfffffff0270e3008 <__start+0x42c80>  ; target=0xfffffff0270e3008
0xfffffff0270e2f24: mov      x23, #0x0       ; =0
0xfffffff0270e2f28: xpaci    x19
0xfffffff0270e2f2c: adrp     x24, 0xfffffff027101000  ; page 0xfffffff027101000
0xfffffff0270e2f30: add      x24, x24, #0x3a0  ; -> 0xfffffff0271013a0
0xfffffff0270e2f34: adrp     x20, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e2f38: add      x20, x20, #0x45e  ; -> 0xfffffff02701545e STR='BootKC-rx'
0xfffffff0270e2f3c: b        0xfffffff0270e2f4c <__start+0x42bc4>  ; target=0xfffffff0270e2f4c
0xfffffff0270e2f40: add      x23, x23, #0x1
0xfffffff0270e2f44: cmp      x23, x8
0xfffffff0270e2f48: b.hs     0xfffffff0270e3008 <__start+0x42c80>  ; target=0xfffffff0270e3008
0xfffffff0270e2f4c: add      x9, x23, x23, lsl #2
0xfffffff0270e2f50: add      x25, x24, x9, lsl #3
0xfffffff0270e2f54: eor      x16, x24, x25
0xfffffff0270e2f58: tst      x16, #0xffc0000000000000
0xfffffff0270e2f5c: b.eq     0xfffffff0270e2f64 <__start+0x42bdc>  ; target=0xfffffff0270e2f64
0xfffffff0270e2f60: movk     x25, #0xc8a2, lsl #48
0xfffffff0270e2f64: ldr      x0, [x25]
0xfffffff0270e2f68: cbz      x0, 0xfffffff0270e2f40 <__start+0x42bb8>  ; target=0xfffffff0270e2f40
0xfffffff0270e2f6c: mov      x1, x20
0xfffffff0270e2f70: bl       0xfffffff0270a7608 <__start+0x7280>  ; target=0xfffffff0270a7608
0xfffffff0270e2f74: cbz      w0, 0xfffffff0270e2f80 <__start+0x42bf8>  ; target=0xfffffff0270e2f80
0xfffffff0270e2f78: ldr      w8, [x22, #0x398]  ; [...] -> 0xfffffff027101398
0xfffffff0270e2f7c: b        0xfffffff0270e2f40 <__start+0x42bb8>  ; target=0xfffffff0270e2f40
0xfffffff0270e2f80: ldr      x8, [x25, #0x18]
0xfffffff0270e2f84: ldr      w9, [x25, #0x20]
0xfffffff0270e2f88: add      x9, x8, x9, lsl #14
0xfffffff0270e2f8c: cmp      x8, x19
0xfffffff0270e2f90: ccmp     x19, x9, #0x2, ls
0xfffffff0270e2f94: b.hs     0xfffffff0270e3028 <__start+0x42ca0>  ; target=0xfffffff0270e3028
0xfffffff0270e2f98: ldr      x8, [x21, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e2f9c: str      x19, [x8]
0xfffffff0270e2fa0: ldp      x29, x30, [sp, #0x80]
0xfffffff0270e2fa4: ldp      x20, x19, [sp, #0x70]
0xfffffff0270e2fa8: ldp      x22, x21, [sp, #0x60]
0xfffffff0270e2fac: ldp      x24, x23, [sp, #0x50]
0xfffffff0270e2fb0: ldp      x26, x25, [sp, #0x40]
0xfffffff0270e2fb4: add      sp, sp, #0x90
0xfffffff0270e2fb8: retab      ; RET
0xfffffff0270e2fbc: ldr      x8, [x21, #0x4f8]
0xfffffff0270e2fc0: ldr      x8, [x8]
0xfffffff0270e2fc4: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e2fc8: add      x9, x9, #0x7a2  ; -> 0xfffffff0270147a2 STR='*xnu_exc_return_handler'
0xfffffff0270e2fcc: stp      x9, x8, [sp, #0x28]
0xfffffff0270e2fd0: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e2fd4: add      x8, x8, #0x796  ; -> 0xfffffff027014796 STR='return_addr'
0xfffffff0270e2fd8: mov      w9, #0x55e      ; =1374
0xfffffff0270e2fdc: stp      x8, x19, [sp, #0x18]
0xfffffff0270e2fe0: str      x9, [sp, #0x10]
0xfffffff0270e2fe4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e2fe8: add      x8, x8, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e2fec: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e2ff0: add      x9, x9, #0x779  ; -> 0xfffffff027014779 STR='sptm_register_xnu_exc_return'
0xfffffff0270e2ff4: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e2ff8: add      x2, x2, #0xd28  ; -> 0xfffffff027017d28
0xfffffff0270e2ffc: stp      x9, x8, [sp]
0xfffffff0270e3000: mov      w0, #0x33       ; =51
0xfffffff0270e3004: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3008: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e300c: add      x8, x8, #0x45e  ; -> 0xfffffff02701545e STR='BootKC-rx'
0xfffffff0270e3010: adrp     x9, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e3014: add      x9, x9, #0xb44  ; -> 0xfffffff027011b44 STR='papt_range_find'
0xfffffff0270e3018: stp      x9, x8, [sp]
0xfffffff0270e301c: adrp     x0, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e3020: add      x0, x0, #0xb27  ; -> 0xfffffff027011b27 STR='%s: %s PAPT range not found.'
0xfffffff0270e3024: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e3028: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e302c: add      x8, x8, #0x4bb  ; -> 0xfffffff0270154bb STR='entry_addr'
0xfffffff0270e3030: mov      w9, #0x1        ; =1
0xfffffff0270e3034: stp      x8, x19, [sp, #0x28]
0xfffffff0270e3038: str      x9, [sp, #0x20]
0xfffffff0270e303c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3040: add      x8, x8, #0xe5f  ; -> 0xfffffff027014e5f STR='caller_domain'
0xfffffff0270e3044: mov      w9, #0x585      ; =1413
0xfffffff0270e3048: stp      x9, x8, [sp, #0x10]
0xfffffff0270e304c: adrp     x8, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3050: add      x8, x8, #0x88a  ; -> 0xfffffff02701888a STR='sptm_validation.h'
0xfffffff0270e3054: adrp     x9, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3058: add      x9, x9, #0x49e  ; -> 0xfffffff02701549e STR='validate_dispatch_entry_addr'
0xfffffff0270e305c: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e3060: add      x2, x2, #0xd28  ; -> 0xfffffff027017d28
0xfffffff0270e3064: stp      x9, x8, [sp]
0xfffffff0270e3068: mov      w0, #0x2f       ; =47
0xfffffff0270e306c: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3070: bti      c
0xfffffff0270e3074: cmp      w0, #0x13
0xfffffff0270e3078: b.hi     0xfffffff0270e30c0 <__start+0x42d38>  ; target=0xfffffff0270e30c0
0xfffffff0270e307c: mov      x8, x0
0xfffffff0270e3080: adrp     x0, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3084: add      x0, x0, #0xb92  ; -> 0xfffffff027015b92 STR='INVALID_ENDPOINT_ID'
0xfffffff0270e3088: cmp      w1, #0x3f
0xfffffff0270e308c: b.hi     0xfffffff0270e30c8 <__start+0x42d40>  ; target=0xfffffff0270e30c8
0xfffffff0270e3090: ubfiz    x8, x8, #4, #32
0xfffffff0270e3094: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3098: add      x9, x9, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e309c: ldr      x8, [x9, x8]
0xfffffff0270e30a0: cbz      x8, 0xfffffff0270e30c8 <__start+0x42d40>  ; target=0xfffffff0270e30c8
0xfffffff0270e30a4: mov      w9, #0x18       ; =24
0xfffffff0270e30a8: umull    x9, w1, w9
0xfffffff0270e30ac: add      x10, x8, x9
0xfffffff0270e30b0: ldr      x8, [x10, #0x10]
0xfffffff0270e30b4: cmp      x8, #0x0
0xfffffff0270e30b8: csel     x0, x0, x8, eq
0xfffffff0270e30bc: ret        ; RET
0xfffffff0270e30c0: adrp     x0, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e30c4: add      x0, x0, #0xb92  ; -> 0xfffffff027015b92 STR='INVALID_ENDPOINT_ID'
0xfffffff0270e30c8: ret        ; RET
0xfffffff0270e30cc: pacibsp  
0xfffffff0270e30d0: sub      sp, sp, #0xc0
0xfffffff0270e30d4: stp      x26, x25, [sp, #0x70]
0xfffffff0270e30d8: stp      x24, x23, [sp, #0x80]
0xfffffff0270e30dc: stp      x22, x21, [sp, #0x90]
0xfffffff0270e30e0: stp      x20, x19, [sp, #0xa0]
0xfffffff0270e30e4: stp      x29, x30, [sp, #0xb0]
0xfffffff0270e30e8: add      x29, sp, #0xb0
0xfffffff0270e30ec: mov      x19, x1
0xfffffff0270e30f0: mrs      x8, S3_6_C15_C8_0
0xfffffff0270e30f4: cbz      x8, 0xfffffff0270e3358 <__start+0x42fd0>  ; target=0xfffffff0270e3358
0xfffffff0270e30f8: mrs      x21, S3_6_C15_C11_1
0xfffffff0270e30fc: ldrb     w9, [x21, #0xb30]
0xfffffff0270e3100: cmp      x9, #0x17
0xfffffff0270e3104: b.hs     0xfffffff0270e3360 <__start+0x42fd8>  ; target=0xfffffff0270e3360
0xfffffff0270e3108: cmp      w0, #0xf
0xfffffff0270e310c: b.hs     0xfffffff0270e3380 <__start+0x42ff8>  ; target=0xfffffff0270e3380
0xfffffff0270e3110: mov      w10, w0
0xfffffff0270e3114: lsl      x8, x9, #9
0xfffffff0270e3118: sub      x8, x8, x9, lsl #5
0xfffffff0270e311c: adrp     x11, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3120: add      x11, x11, #0x770  ; -> 0xfffffff02701f770
0xfffffff0270e3124: add      x12, x11, x8
0xfffffff0270e3128: eor      x16, x11, x12
0xfffffff0270e312c: tst      x16, #0xffc0000000000000
0xfffffff0270e3130: b.eq     0xfffffff0270e3138 <__start+0x42db0>  ; target=0xfffffff0270e3138
0xfffffff0270e3134: movk     x12, #0xc8a2, lsl #48
0xfffffff0270e3138: add      x8, x12, x10, lsl #5
0xfffffff0270e313c: eor      x16, x12, x8
0xfffffff0270e3140: tst      x16, #0xffc0000000000000
0xfffffff0270e3144: b.eq     0xfffffff0270e314c <__start+0x42dc4>  ; target=0xfffffff0270e314c
0xfffffff0270e3148: movk     x8, #0xc8a2, lsl #48
0xfffffff0270e314c: ldrb     w22, [x8]
0xfffffff0270e3150: cmp      x22, #0x17
0xfffffff0270e3154: b.hs     0xfffffff0270e33a0 <__start+0x43018>  ; target=0xfffffff0270e33a0
0xfffffff0270e3158: ldr      x23, [x8, #0x8]
0xfffffff0270e315c: cbz      x23, 0xfffffff0270e33c0 <__start+0x43038>  ; target=0xfffffff0270e33c0
0xfffffff0270e3160: ldrb     w12, [x8, #0x10]
0xfffffff0270e3164: ldr      x8, [x8, #0x18]
0xfffffff0270e3168: adrp     x11, 0xfffffff027104000  ; page 0xfffffff027104000
0xfffffff0270e316c: ldrb     w11, [x11, #0x1a8]  ; [...] -> 0xfffffff0271041a8
0xfffffff0270e3170: tbz      w11, #0x0, 0xfffffff0270e3188 <__start+0x42e00>  ; target=0x0
0xfffffff0270e3174: ldrh     w11, [x21, #0x14b8]
0xfffffff0270e3178: adrp     x13, 0xfffffff027104000  ; page 0xfffffff027104000
0xfffffff0270e317c: ldrh     w13, [x13, #0x1aa]  ; [...] -> 0xfffffff0271041aa
0xfffffff0270e3180: cmp      w13, w11
0xfffffff0270e3184: b.ne     0xfffffff0270e3418 <__start+0x43090>  ; target=0xfffffff0270e3418
0xfffffff0270e3188: strb     w12, [x21, #0xb00]
0xfffffff0270e318c: tbnz     w8, #0x0, 0xfffffff0270e3198 <__start+0x42e10>  ; target=0x0
0xfffffff0270e3190: mov      x25, #0x0       ; =0
0xfffffff0270e3194: b        0xfffffff0270e3240 <__start+0x42eb8>  ; target=0xfffffff0270e3240
0xfffffff0270e3198: mov      x20, x19
0xfffffff0270e319c: mrs      x9, S3_6_C15_C11_1
0xfffffff0270e31a0: ldrb     w9, [x9, #0xb00]
0xfffffff0270e31a4: and      x10, x20, #0xff000000000000
0xfffffff0270e31a8: mov      x11, #0x1       ; =1
0xfffffff0270e31ac: movk     x11, #0x4, lsl #48
0xfffffff0270e31b0: cmp      x10, x11
0xfffffff0270e31b4: b.hs     0xfffffff0270e3468 <__start+0x430e0>  ; target=0xfffffff0270e3468
0xfffffff0270e31b8: and      x10, x20, #0xfc00000000
0xfffffff0270e31bc: mov      x11, #0x1       ; =1
0xfffffff0270e31c0: movk     x11, #0x13, lsl #32
0xfffffff0270e31c4: cmp      x10, x11
0xfffffff0270e31c8: b.hs     0xfffffff0270e34e0 <__start+0x43158>  ; target=0xfffffff0270e34e0
0xfffffff0270e31cc: lsr      x24, x20, #32
0xfffffff0270e31d0: ubfx     x9, x20, #48, #8
0xfffffff0270e31d4: mrs      x10, S3_6_C15_C11_1
0xfffffff0270e31d8: ldrb     w10, [x10, #0xb00]
0xfffffff0270e31dc: sub      w11, w9, #0x1
0xfffffff0270e31e0: cmp      w11, #0x1
0xfffffff0270e31e4: b.hi     0xfffffff0270e320c <__start+0x42e84>  ; target=0xfffffff0270e320c
0xfffffff0270e31e8: adrp     x11, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e31ec: ldr      x11, [x11, #0xe60]  ; [...] -> 0xfffffff027091e60
0xfffffff0270e31f0: ubfx     x12, x20, #32, #8
0xfffffff0270e31f4: add      x12, x12, w24, uxtb #1
0xfffffff0270e31f8: lsl      x13, x9, #9
0xfffffff0270e31fc: sub      x13, x13, x9, lsl #5
0xfffffff0270e3200: add      x14, x11, x13
0xfffffff0270e3204: add      x11, x14, x12, lsl #3
0xfffffff0270e3208: b        0xfffffff0270e322c <__start+0x42ea4>  ; target=0xfffffff0270e322c
0xfffffff0270e320c: ubfx     x11, x20, #32, #8
0xfffffff0270e3210: add      x11, x11, w24, uxtb #1
0xfffffff0270e3214: lsl      x12, x9, #9
0xfffffff0270e3218: sub      x12, x12, x9, lsl #5
0xfffffff0270e321c: adrp     x13, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3220: add      x13, x13, #0x500  ; -> 0xfffffff027091500
0xfffffff0270e3224: add      x14, x13, x12
0xfffffff0270e3228: add      x11, x14, x11, lsl #3
0xfffffff0270e322c: ldr      x25, [x11, #0x8]
0xfffffff0270e3230: lsr      x12, x25, x10
0xfffffff0270e3234: tbz      w12, #0x0, 0xfffffff0270e3558 <__start+0x431d0>  ; target=0x0
0xfffffff0270e3238: ldr      x25, [x11]
0xfffffff0270e323c: cbz      x25, 0xfffffff0270e35d0 <__start+0x43248>  ; target=0xfffffff0270e35d0
0xfffffff0270e3240: tbz      w8, #0x1, 0xfffffff0270e3670 <__start+0x432e8>  ; target=0x1
0xfffffff0270e3244: ldr      x8, [x21, #0xb38]
0xfffffff0270e3248: cmp      x8, #0x1
0xfffffff0270e324c: b.ne     0xfffffff0270e33f4 <__start+0x4306c>  ; target=0xfffffff0270e33f4
0xfffffff0270e3250: ldr      x20, [x21, #0xb40]
0xfffffff0270e3254: adrp     x24, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff0270e3258: ldr      x8, [x24, #0x1c8]  ; [...] -> 0xfffffff0270921c8
0xfffffff0270e325c: adrp     x26, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff0270e3260: ldr      x9, [x26, #0x1d0]  ; [...] -> 0xfffffff0270921d0
0xfffffff0270e3264: subs     x8, x20, x8
0xfffffff0270e3268: ccmp     x20, x9, #0x2, hs
0xfffffff0270e326c: b.lo     0xfffffff0270e328c <__start+0x42f04>  ; target=0xfffffff0270e328c
0xfffffff0270e3270: mov      x0, x20
0xfffffff0270e3274: bl       0xfffffff0270dfcc0 <__start+0x3f938>  ; target=0xfffffff0270dfcc0
0xfffffff0270e3278: adrp     x8, 0xfffffff027102000  ; page 0xfffffff027102000
0xfffffff0270e327c: add      x8, x8, #0x40  ; -> 0xfffffff027102040
0xfffffff0270e3280: cmp      x0, #0x0
0xfffffff0270e3284: csel     x8, x8, x0, eq
0xfffffff0270e3288: b        0xfffffff0270e329c <__start+0x42f14>  ; target=0xfffffff0270e329c
0xfffffff0270e328c: lsr      x8, x8, #14
0xfffffff0270e3290: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3294: ldr      x9, [x9, #0x4f0]  ; [...] -> 0xfffffff0270914f0
0xfffffff0270e3298: add      x8, x9, w8, uxtw #4
0xfffffff0270e329c: ldrb     w8, [x8, #0x2]
0xfffffff0270e32a0: cmp      w8, #0x2e
0xfffffff0270e32a4: b.eq     0xfffffff0270e3664 <__start+0x432dc>  ; target=0xfffffff0270e3664
0xfffffff0270e32a8: ldr      x8, [x24, #0x1c8]  ; [...] -> 0xfffffff0270921c8
0xfffffff0270e32ac: ldr      x9, [x26, #0x1d0]  ; [...] -> 0xfffffff0270921d0
0xfffffff0270e32b0: subs     x8, x20, x8
0xfffffff0270e32b4: ccmp     x20, x9, #0x2, hs
0xfffffff0270e32b8: b.lo     0xfffffff0270e32d8 <__start+0x42f50>  ; target=0xfffffff0270e32d8
0xfffffff0270e32bc: mov      x0, x20
0xfffffff0270e32c0: bl       0xfffffff0270dfcc0 <__start+0x3f938>  ; target=0xfffffff0270dfcc0
0xfffffff0270e32c4: adrp     x8, 0xfffffff027102000  ; page 0xfffffff027102000
0xfffffff0270e32c8: add      x8, x8, #0x40  ; -> 0xfffffff027102040
0xfffffff0270e32cc: cmp      x0, #0x0
0xfffffff0270e32d0: csel     x8, x8, x0, eq
0xfffffff0270e32d4: b        0xfffffff0270e32e8 <__start+0x42f60>  ; target=0xfffffff0270e32e8
0xfffffff0270e32d8: lsr      x8, x8, #14
0xfffffff0270e32dc: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e32e0: ldr      x9, [x9, #0x4f0]  ; [...] -> 0xfffffff0270914f0
0xfffffff0270e32e4: add      x8, x9, w8, uxtw #4
0xfffffff0270e32e8: ldrb     w23, [x8, #0x2]
0xfffffff0270e32ec: ubfx     x8, x19, #48, #8
0xfffffff0270e32f0: cmp      w8, #0x4
0xfffffff0270e32f4: b.hi     0xfffffff0270e340c <__start+0x43084>  ; target=0xfffffff0270e340c
0xfffffff0270e32f8: ubfx     x8, x19, #48, #3
0xfffffff0270e32fc: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3300: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3304: ldr      x24, [x9, x8, lsl #3]
0xfffffff0270e3308: ubfx     x21, x19, #32, #8
0xfffffff0270e330c: mov      x0, x21
0xfffffff0270e3310: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e3314: mov      x22, x0
0xfffffff0270e3318: and      w1, w19, #0xff
0xfffffff0270e331c: mov      x0, x21
0xfffffff0270e3320: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e3324: stp      x22, x0, [sp, #0x30]
0xfffffff0270e3328: stp      x23, x24, [sp, #0x20]
0xfffffff0270e332c: mov      w8, #0x4e7      ; =1255
0xfffffff0270e3330: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3334: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3338: stp      x8, x20, [sp, #0x10]
0xfffffff0270e333c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3340: add      x8, x8, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e3344: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3348: add      x2, x2, #0x666  ; -> 0xfffffff027014666
0xfffffff0270e334c: stp      x8, x9, [sp]
0xfffffff0270e3350: mov      w0, #0x30       ; =48
0xfffffff0270e3354: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3358: mrs      x21, TPIDR_EL2
0xfffffff0270e335c: b        0xfffffff0270e30fc <__start+0x42d74>  ; target=0xfffffff0270e30fc
0xfffffff0270e3360: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3364: add      x8, x8, #0xe3  ; -> 0xfffffff0270150e3 STR='INVALID_DISPATCH_STATE'
0xfffffff0270e3368: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e336c: add      x9, x9, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e3370: stp      x9, x8, [sp]
0xfffffff0270e3374: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3378: add      x0, x0, #0x4ed  ; -> 0xfffffff0270144ed STR='%s: invalid state: %s'
0xfffffff0270e337c: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e3380: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3384: add      x8, x8, #0x31d  ; -> 0xfffffff02701531d STR='INVALID_EVENT_TYPE'
0xfffffff0270e3388: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e338c: add      x9, x9, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e3390: stp      x9, x8, [sp]
0xfffffff0270e3394: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3398: add      x0, x0, #0x51a  ; -> 0xfffffff02701451a STR='%s: invalid event type: %s'
0xfffffff0270e339c: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e33a0: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e33a4: add      x8, x8, #0xe3  ; -> 0xfffffff0270150e3 STR='INVALID_DISPATCH_STATE'
0xfffffff0270e33a8: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e33ac: add      x9, x9, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e33b0: stp      x9, x8, [sp]
0xfffffff0270e33b4: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e33b8: add      x0, x0, #0x535  ; -> 0xfffffff027014535 STR='%s: invalid next state: %s'
0xfffffff0270e33bc: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e33c0: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e33c4: add      x8, x8, #0x640  ; -> 0xfffffff02701f640
0xfffffff0270e33c8: ldr      x8, [x8, x9, lsl #3]
0xfffffff0270e33cc: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e33d0: add      x9, x9, #0x6f8  ; -> 0xfffffff02701f6f8
0xfffffff0270e33d4: ldr      x9, [x9, x10, lsl #3]
0xfffffff0270e33d8: adrp     x10, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e33dc: add      x10, x10, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e33e0: stp      x9, x19, [sp, #0x10]
0xfffffff0270e33e4: stp      x10, x8, [sp]
0xfffffff0270e33e8: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e33ec: add      x0, x0, #0x550  ; -> 0xfffffff027014550 STR='%s: invalid state transition - no action set for the transition. current_state: %s, event_type: %s, event_metadata: %#llx'
0xfffffff0270e33f0: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e33f4: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e33f8: add      x9, x9, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e33fc: stp      x9, x8, [sp]
0xfffffff0270e3400: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3404: add      x0, x0, #0x62c  ; -> 0xfffffff02701462c STR='%s: Invalid hop detected when transitioning XNU->TXM %llu'
0xfffffff0270e3408: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e340c: adrp     x24, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3410: add      x24, x24, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3414: b        0xfffffff0270e3308 <__start+0x42f80>  ; target=0xfffffff0270e3308
0xfffffff0270e3418: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e341c: add      x8, x8, #0x6f8  ; -> 0xfffffff02701f6f8
0xfffffff0270e3420: ldr      x8, [x8, x10, lsl #3]
0xfffffff0270e3424: adrp     x10, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3428: add      x10, x10, #0x640  ; -> 0xfffffff02701f640
0xfffffff0270e342c: ldr      x9, [x10, x9, lsl #3]
0xfffffff0270e3430: ldr      x10, [x10, x22, lsl #3]
0xfffffff0270e3434: stp      x9, x10, [sp, #0x30]
0xfffffff0270e3438: stp      x8, x19, [sp, #0x20]
0xfffffff0270e343c: mov      w8, #0x4b6      ; =1206
0xfffffff0270e3440: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3444: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3448: stp      x8, x11, [sp, #0x10]
0xfffffff0270e344c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3450: add      x8, x8, #0x503  ; -> 0xfffffff027014503 STR='dispatch_state_machine'
0xfffffff0270e3454: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3458: add      x2, x2, #0x5ca  ; -> 0xfffffff0270145ca
0xfffffff0270e345c: stp      x8, x9, [sp]
0xfffffff0270e3460: mov      w0, #0x5b       ; =91
0xfffffff0270e3464: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3468: ubfx     x8, x20, #48, #8
0xfffffff0270e346c: ubfx     x10, x20, #32, #8
0xfffffff0270e3470: and      x11, x20, #0xff
0xfffffff0270e3474: mov      w12, #0x5       ; =5
0xfffffff0270e3478: adrp     x13, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e347c: add      x13, x13, #0xe8c  ; -> 0xfffffff027014e8c STR='5U'
0xfffffff0270e3480: stp      x13, x12, [sp, #0x58]
0xfffffff0270e3484: str      x11, [sp, #0x50]
0xfffffff0270e3488: adrp     x11, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e348c: add      x11, x11, #0xe80  ; -> 0xfffffff027014e80 STR='endpoint_id'
0xfffffff0270e3490: stp      x10, x11, [sp, #0x40]
0xfffffff0270e3494: adrp     x10, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3498: add      x10, x10, #0xe77  ; -> 0xfffffff027014e77 STR='table_id'
0xfffffff0270e349c: adrp     x11, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e34a0: add      x11, x11, #0xe6d  ; -> 0xfffffff027014e6d STR='domain_id'
0xfffffff0270e34a4: stp      x8, x10, [sp, #0x30]
0xfffffff0270e34a8: stp      x9, x11, [sp, #0x20]
0xfffffff0270e34ac: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e34b0: add      x8, x8, #0xe5f  ; -> 0xfffffff027014e5f STR='caller_domain'
0xfffffff0270e34b4: mov      w9, #0xfa       ; =250
0xfffffff0270e34b8: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e34bc: add      x10, x10, #0x88a  ; -> 0xfffffff02701888a STR='sptm_validation.h'
0xfffffff0270e34c0: stp      x9, x8, [sp, #0x10]
0xfffffff0270e34c4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e34c8: add      x8, x8, #0xe46  ; -> 0xfffffff027014e46 STR='validate_dispatch_target'
0xfffffff0270e34cc: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e34d0: add      x2, x2, #0xc35  ; -> 0xfffffff027017c35
0xfffffff0270e34d4: stp      x8, x10, [sp]
0xfffffff0270e34d8: mov      w0, #0x2c       ; =44
0xfffffff0270e34dc: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e34e0: ubfx     x8, x20, #48, #8
0xfffffff0270e34e4: ubfx     x10, x20, #32, #8
0xfffffff0270e34e8: and      x11, x20, #0xff
0xfffffff0270e34ec: mov      w12, #0x14      ; =20
0xfffffff0270e34f0: adrp     x13, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e34f4: add      x13, x13, #0xe8f  ; -> 0xfffffff027014e8f STR='20'
0xfffffff0270e34f8: stp      x13, x12, [sp, #0x58]
0xfffffff0270e34fc: str      x11, [sp, #0x50]
0xfffffff0270e3500: adrp     x11, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3504: add      x11, x11, #0xe80  ; -> 0xfffffff027014e80 STR='endpoint_id'
0xfffffff0270e3508: stp      x10, x11, [sp, #0x40]
0xfffffff0270e350c: adrp     x10, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3510: add      x10, x10, #0xe77  ; -> 0xfffffff027014e77 STR='table_id'
0xfffffff0270e3514: adrp     x11, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3518: add      x11, x11, #0xe6d  ; -> 0xfffffff027014e6d STR='domain_id'
0xfffffff0270e351c: stp      x8, x10, [sp, #0x30]
0xfffffff0270e3520: stp      x9, x11, [sp, #0x20]
0xfffffff0270e3524: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3528: add      x8, x8, #0xe5f  ; -> 0xfffffff027014e5f STR='caller_domain'
0xfffffff0270e352c: mov      w9, #0xff       ; =255
0xfffffff0270e3530: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3534: add      x10, x10, #0x88a  ; -> 0xfffffff02701888a STR='sptm_validation.h'
0xfffffff0270e3538: stp      x9, x8, [sp, #0x10]
0xfffffff0270e353c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3540: add      x8, x8, #0xe46  ; -> 0xfffffff027014e46 STR='validate_dispatch_target'
0xfffffff0270e3544: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e3548: add      x2, x2, #0xc35  ; -> 0xfffffff027017c35
0xfffffff0270e354c: stp      x8, x10, [sp]
0xfffffff0270e3550: mov      w0, #0x2d       ; =45
0xfffffff0270e3554: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3558: cmp      w10, #0x4
0xfffffff0270e355c: b.hi     0xfffffff0270e362c <__start+0x432a4>  ; target=0xfffffff0270e362c
0xfffffff0270e3560: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3564: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3568: ldr      x21, [x8, x10, lsl #3]
0xfffffff0270e356c: cmp      w9, #0x4
0xfffffff0270e3570: b.hi     0xfffffff0270e363c <__start+0x432b4>  ; target=0xfffffff0270e363c
0xfffffff0270e3574: ubfx     x8, x20, #48, #3
0xfffffff0270e3578: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e357c: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3580: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e3584: and      w0, w24, #0xff
0xfffffff0270e3588: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e358c: mov      x19, x0
0xfffffff0270e3590: and      w0, w24, #0xff
0xfffffff0270e3594: and      w1, w20, #0xff
0xfffffff0270e3598: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e359c: stp      x19, x0, [sp, #0x30]
0xfffffff0270e35a0: stp      x25, x22, [sp, #0x20]
0xfffffff0270e35a4: mov      w8, #0x466      ; =1126
0xfffffff0270e35a8: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e35ac: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e35b0: stp      x8, x21, [sp, #0x10]
0xfffffff0270e35b4: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e35b8: add      x8, x8, #0x446  ; -> 0xfffffff027014446 STR='dispatch_table_lookup'
0xfffffff0270e35bc: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e35c0: add      x2, x2, #0x3e5  ; -> 0xfffffff0270143e5
0xfffffff0270e35c4: stp      x8, x9, [sp]
0xfffffff0270e35c8: mov      w0, #0x2e       ; =46
0xfffffff0270e35cc: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e35d0: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e35d4: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e35d8: cmp      w10, #0x4
0xfffffff0270e35dc: b.hi     0xfffffff0270e3648 <__start+0x432c0>  ; target=0xfffffff0270e3648
0xfffffff0270e35e0: ldr      x21, [x8, x10, lsl #3]
0xfffffff0270e35e4: cmp      w9, #0x4
0xfffffff0270e35e8: b.hi     0xfffffff0270e3658 <__start+0x432d0>  ; target=0xfffffff0270e3658
0xfffffff0270e35ec: ubfx     x9, x20, #48, #3
0xfffffff0270e35f0: ldr      x22, [x8, x9, lsl #3]
0xfffffff0270e35f4: and      w0, w24, #0xff
0xfffffff0270e35f8: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e35fc: mov      x19, x0
0xfffffff0270e3600: and      w0, w24, #0xff
0xfffffff0270e3604: and      w1, w20, #0xff
0xfffffff0270e3608: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e360c: stp      x19, x0, [sp, #0x20]
0xfffffff0270e3610: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3614: add      x8, x8, #0x446  ; -> 0xfffffff027014446 STR='dispatch_table_lookup'
0xfffffff0270e3618: stp      xzr, x22, [sp, #0x10]
0xfffffff0270e361c: stp      x8, x21, [sp]
0xfffffff0270e3620: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3624: add      x0, x0, #0x467  ; -> 0xfffffff027014467 STR='%s: [SPTM Dispatch] Found illegal dispatch entry point. caller_domain: %s, entry_point: %#llx, domain: %s, table: %s, endpoint_id: %s'
0xfffffff0270e3628: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e362c: adrp     x21, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3630: add      x21, x21, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3634: cmp      w9, #0x4
0xfffffff0270e3638: b.ls     0xfffffff0270e3574 <__start+0x431ec>  ; target=0xfffffff0270e3574
0xfffffff0270e363c: adrp     x22, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3640: add      x22, x22, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3644: b        0xfffffff0270e3584 <__start+0x431fc>  ; target=0xfffffff0270e3584
0xfffffff0270e3648: adrp     x21, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e364c: add      x21, x21, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3650: cmp      w9, #0x4
0xfffffff0270e3654: b.ls     0xfffffff0270e35ec <__start+0x43264>  ; target=0xfffffff0270e35ec
0xfffffff0270e3658: adrp     x22, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e365c: add      x22, x22, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3660: b        0xfffffff0270e35f4 <__start+0x4326c>  ; target=0xfffffff0270e35f4
0xfffffff0270e3664: mov      x0, x20
0xfffffff0270e3668: bl       0xfffffff0270d3b64 <__start+0x337dc>  ; target=0xfffffff0270d3b64
0xfffffff0270e366c: str      x0, [x21, #0xb40]  ; [...] -> 0xfffffff0270159d2
0xfffffff0270e3670: strb     w22, [x21, #0xb30]  ; [...] -> 0xfffffff0270159c2
0xfffffff0270e3674: mov      x0, x19
0xfffffff0270e3678: mov      x1, x25
0xfffffff0270e367c: mov      x16, x23
0xfffffff0270e3680: mov      w17, #0xd7e1    ; =55265
0xfffffff0270e3684: adr      x30, 0xfffffff0270e368c <__start+0x43304>
0xfffffff0270e3688: braa     x16, x17
0xfffffff0270e368c: brk      #0x1
0xfffffff0270e3690: pacibsp  
0xfffffff0270e3694: sub      sp, sp, #0x20
0xfffffff0270e3698: stp      x29, x30, [sp, #0x10]
0xfffffff0270e369c: add      x29, sp, #0x10
0xfffffff0270e36a0: mrs      x8, S3_6_C15_C8_0
0xfffffff0270e36a4: cbz      x8, 0xfffffff0270e36e8 <__start+0x43360>  ; target=0xfffffff0270e36e8
0xfffffff0270e36a8: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e36ac: mov      w9, #0x1120     ; =4384
0xfffffff0270e36b0: add      x8, x8, x9
0xfffffff0270e36b4: ldrb     w8, [x8]
0xfffffff0270e36b8: cmp      w8, #0x4
0xfffffff0270e36bc: b.hs     0xfffffff0270e36f0 <__start+0x43368>  ; target=0xfffffff0270e36f0
0xfffffff0270e36c0: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e36c4: ldr      x9, [x9, #0x4f8]  ; [...] -> 0xfffffff0270914f8
0xfffffff0270e36c8: ldr      x9, [x9]
0xfffffff0270e36cc: cbnz     x9, 0xfffffff0270e3708 <__start+0x43380>  ; target=0xfffffff0270e3708
0xfffffff0270e36d0: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e36d4: add      x8, x8, #0x8f0  ; -> 0xfffffff0270148f0 STR='handle_exception_action'
0xfffffff0270e36d8: str      x8, [sp]
0xfffffff0270e36dc: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e36e0: add      x0, x0, #0x908  ; -> 0xfffffff027014908 STR='%s: xnu_exc_return_handler not registered'
0xfffffff0270e36e4: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e36e8: mrs      x8, TPIDR_EL2
0xfffffff0270e36ec: b        0xfffffff0270e36ac <__start+0x43324>  ; target=0xfffffff0270e36ac
0xfffffff0270e36f0: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e36f4: add      x8, x8, #0x8f0  ; -> 0xfffffff0270148f0 STR='handle_exception_action'
0xfffffff0270e36f8: str      x8, [sp]
0xfffffff0270e36fc: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3700: add      x0, x0, #0x8d6  ; -> 0xfffffff0270148d6 STR='%s: vector_type not valid'
0xfffffff0270e3704: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e3708: mov      x9, x0
0xfffffff0270e370c: mov      x0, x8
0xfffffff0270e3710: mov      x1, x9
0xfffffff0270e3714: adr      x30, 0xfffffff0270e371c <__start+0x43394>
0xfffffff0270e3718: b        0xfffffff02709a76c <__text+0x276c>  ; target=0xfffffff02709a76c
0xfffffff0270e371c: brk      #0x1
0xfffffff0270e3720: pacibsp  
0xfffffff0270e3724: stp      x29, x30, [sp, #-0x10]!
0xfffffff0270e3728: mov      x29, sp
0xfffffff0270e372c: bl       0xfffffff02709b0a4 <__text+0x30a4>  ; target=0xfffffff02709b0a4
0xfffffff0270e3730: brk      #0x1
0xfffffff0270e3734: pacibsp  
0xfffffff0270e3738: stp      x29, x30, [sp, #-0x10]!
0xfffffff0270e373c: mov      x29, sp
0xfffffff0270e3740: bl       0xfffffff02709aa58 <__text+0x2a58>  ; target=0xfffffff02709aa58
0xfffffff0270e3744: brk      #0x1
0xfffffff0270e3748: pacibsp  
0xfffffff0270e374c: sub      sp, sp, #0x60
0xfffffff0270e3750: stp      x22, x21, [sp, #0x30]
0xfffffff0270e3754: stp      x20, x19, [sp, #0x40]
0xfffffff0270e3758: stp      x29, x30, [sp, #0x50]
0xfffffff0270e375c: add      x29, sp, #0x50
0xfffffff0270e3760: adrp     x8, 0xfffffff027106000  ; page 0xfffffff027106000
0xfffffff0270e3764: add      x8, x8, #0x1c0  ; -> 0xfffffff0271061c0
0xfffffff0270e3768: ldapr    x9, [x8]
0xfffffff0270e376c: tbnz     w9, #0x7, 0xfffffff0270e37dc <__start+0x43454>  ; target=0x7
0xfffffff0270e3770: mov      x8, x1
0xfffffff0270e3774: and      w9, w8, #0xff
0xfffffff0270e3778: and      x8, x8, #0xff
0xfffffff0270e377c: cmp      w9, #0x14
0xfffffff0270e3780: b.hs     0xfffffff0270e3800 <__start+0x43478>  ; target=0xfffffff0270e3800
0xfffffff0270e3784: adrp     x9, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3788: add      x9, x9, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e378c: add      x21, x9, x8, lsl #4
0xfffffff0270e3790: ldr      x9, [x21]
0xfffffff0270e3794: cbnz     x9, 0xfffffff0270e3838 <__start+0x434b0>  ; target=0xfffffff0270e3838
0xfffffff0270e3798: mov      x19, x2
0xfffffff0270e379c: mov      x20, x0
0xfffffff0270e37a0: adrp     x16, 0xfffffff0270e3000 <__start+0x42c78>  ; page 0xfffffff0270e3000
0xfffffff0270e37a4: add      x16, x16, #0x850  ; -> 0xfffffff0270e3850
0xfffffff0270e37a8: paciza   x16
0xfffffff0270e37ac: mov      x0, x1
0xfffffff0270e37b0: mov      x1, x16
0xfffffff0270e37b4: mov      x2, x3
0xfffffff0270e37b8: bl       0xfffffff0270e2b90 <__start+0x42808>  ; target=0xfffffff0270e2b90
0xfffffff0270e37bc: add      w8, w20, #0x1
0xfffffff0270e37c0: and      x8, x8, #0xff
0xfffffff0270e37c4: stp      x19, x8, [x21]
0xfffffff0270e37c8: ldp      x29, x30, [sp, #0x50]
0xfffffff0270e37cc: ldp      x20, x19, [sp, #0x40]
0xfffffff0270e37d0: ldp      x22, x21, [sp, #0x30]
0xfffffff0270e37d4: add      sp, sp, #0x60
0xfffffff0270e37d8: retab      ; RET
0xfffffff0270e37dc: ldar     x10, [x8]
0xfffffff0270e37e0: adrp     x8, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e37e4: add      x8, x8, #0x5d2  ; -> 0xfffffff0270115d2 STR='bootstrap_stage_enforce_before'
0xfffffff0270e37e8: mov      w9, #0x80       ; =128
0xfffffff0270e37ec: stp      x9, x10, [sp, #0x8]
0xfffffff0270e37f0: str      x8, [sp]
0xfffffff0270e37f4: adrp     x0, 0xfffffff027011000  ; page 0xfffffff027011000
0xfffffff0270e37f8: add      x0, x0, #0x590  ; -> 0xfffffff027011590 STR='%s: Unexpected bootstrap stages reached. Expected: %p, Actual: %p'
0xfffffff0270e37fc: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e3800: str      x8, [sp, #0x20]
0xfffffff0270e3804: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3808: add      x8, x8, #0xe77  ; -> 0xfffffff027014e77 STR='table_id'
0xfffffff0270e380c: mov      w9, #0x542      ; =1346
0xfffffff0270e3810: stp      x9, x8, [sp, #0x10]
0xfffffff0270e3814: adrp     x8, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e3818: add      x8, x8, #0x88a  ; -> 0xfffffff02701888a STR='sptm_validation.h'
0xfffffff0270e381c: adrp     x9, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e3820: add      x9, x9, #0x436  ; -> 0xfffffff027015436 STR='validate_sptm_dispatch_table_id'
0xfffffff0270e3824: stp      x9, x8, [sp]
0xfffffff0270e3828: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e382c: add      x2, x2, #0x6ae  ; -> 0xfffffff0270176ae
0xfffffff0270e3830: mov      w0, #0x2d       ; =45
0xfffffff0270e3834: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3838: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e383c: add      x9, x9, #0x7ba  ; -> 0xfffffff0270147ba STR='register_sptm_iommu_dispatch_table'
0xfffffff0270e3840: stp      x9, x8, [sp]
0xfffffff0270e3844: adrp     x0, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3848: add      x0, x0, #0x7dd  ; -> 0xfffffff0270147dd STR='%s: tried registering the same dispatch table twice %d'
0xfffffff0270e384c: bl       0xfffffff0270f47b4 <__start+0x5442c>  ; target=0xfffffff0270f47b4
0xfffffff0270e3850: pacibsp  
0xfffffff0270e3854: sub      sp, sp, #0xa0
0xfffffff0270e3858: stp      x24, x23, [sp, #0x60]
0xfffffff0270e385c: stp      x22, x21, [sp, #0x70]
0xfffffff0270e3860: stp      x20, x19, [sp, #0x80]
0xfffffff0270e3864: stp      x29, x30, [sp, #0x90]
0xfffffff0270e3868: add      x29, sp, #0x90
0xfffffff0270e386c: mrs      x11, S3_6_C15_C11_1
0xfffffff0270e3870: ldrb     w10, [x11, #0xb00]
0xfffffff0270e3874: lsr      x20, x0, #32
0xfffffff0270e3878: ubfx     x9, x0, #48, #8
0xfffffff0270e387c: adrp     x8, 0xfffffff027091000  ; page 0xfffffff027091000
0xfffffff0270e3880: add      x8, x8, #0xe68  ; -> 0xfffffff027091e68
0xfffffff0270e3884: add      x8, x8, w20, uxtb #4
0xfffffff0270e3888: ldr      x12, [x8, #0x8]  ; [...] -> 0xfffffff027091e70
0xfffffff0270e388c: str      x12, [x11, #0xb08]
0xfffffff0270e3890: tst      x0, #0xc0
0xfffffff0270e3894: b.ne     0xfffffff0270e3968 <__start+0x435e0>  ; target=0xfffffff0270e3968
0xfffffff0270e3898: ldr      x8, [x8]
0xfffffff0270e389c: cbz      x8, 0xfffffff0270e38f4 <__start+0x4356c>  ; target=0xfffffff0270e38f4
0xfffffff0270e38a0: and      x12, x0, #0x3f
0xfffffff0270e38a4: add      x12, x12, x12, lsl #1
0xfffffff0270e38a8: add      x12, x8, x12, lsl #3
0xfffffff0270e38ac: ldr      x8, [x12]
0xfffffff0270e38b0: cbz      x8, 0xfffffff0270e38f4 <__start+0x4356c>  ; target=0xfffffff0270e38f4
0xfffffff0270e38b4: ldr      x13, [x11, #0xb38]
0xfffffff0270e38b8: cmp      x13, #0x1
0xfffffff0270e38bc: cset     w1, hi
0xfffffff0270e38c0: ldrb     w11, [x11, #0xb30]
0xfffffff0270e38c4: cmp      w11, #0x16
0xfffffff0270e38c8: b.eq     0xfffffff0270e39d4 <__start+0x4364c>  ; target=0xfffffff0270e39d4
0xfffffff0270e38cc: cmp      w11, #0x14
0xfffffff0270e38d0: b.eq     0xfffffff0270e39e4 <__start+0x4365c>  ; target=0xfffffff0270e39e4
0xfffffff0270e38d4: mov      x0, x8
0xfffffff0270e38d8: ldp      x29, x30, [sp, #0x90]
0xfffffff0270e38dc: ldp      x20, x19, [sp, #0x80]
0xfffffff0270e38e0: ldp      x22, x21, [sp, #0x70]
0xfffffff0270e38e4: ldp      x24, x23, [sp, #0x60]
0xfffffff0270e38e8: add      sp, sp, #0xa0
0xfffffff0270e38ec: autibsp  
0xfffffff0270e38f0: b        0xfffffff02709a474 <__text+0x2474>  ; target=0xfffffff02709a474
0xfffffff0270e38f4: cmp      w10, #0x4
0xfffffff0270e38f8: b.hi     0xfffffff0270e3a60 <__start+0x436d8>  ; target=0xfffffff0270e3a60
0xfffffff0270e38fc: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3900: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3904: ldr      x21, [x8, w10, uxtw #3]
0xfffffff0270e3908: cmp      w9, #0x4
0xfffffff0270e390c: b.hi     0xfffffff0270e3a70 <__start+0x436e8>  ; target=0xfffffff0270e3a70
0xfffffff0270e3910: mov      x23, x0
0xfffffff0270e3914: ubfx     x8, x0, #48, #3
0xfffffff0270e3918: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e391c: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3920: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e3924: and      w0, w20, #0xff
0xfffffff0270e3928: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e392c: mov      x19, x0
0xfffffff0270e3930: and      w0, w20, #0xff
0xfffffff0270e3934: and      w1, w23, #0xff
0xfffffff0270e3938: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e393c: stp      x19, x0, [sp, #0x28]
0xfffffff0270e3940: stp      x21, x22, [sp, #0x18]
0xfffffff0270e3944: mov      w8, #0x6d8      ; =1752
0xfffffff0270e3948: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e394c: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3950: stp      x9, x8, [sp, #0x8]
0xfffffff0270e3954: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3958: add      x8, x8, #0x8c8  ; -> 0xfffffff0270148c8 STR='sptm_dispatch'
0xfffffff0270e395c: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3960: add      x2, x2, #0x814  ; -> 0xfffffff027014814
0xfffffff0270e3964: b        0xfffffff0270e39c8 <__start+0x43640>  ; target=0xfffffff0270e39c8
0xfffffff0270e3968: ubfx     x8, x0, #32, #8
0xfffffff0270e396c: and      x10, x0, #0xff
0xfffffff0270e3970: mov      w11, #0x40      ; =64
0xfffffff0270e3974: str      x11, [sp, #0x50]
0xfffffff0270e3978: adrp     x11, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e397c: add      x11, x11, #0xbc4  ; -> 0xfffffff027015bc4 STR='64'
0xfffffff0270e3980: stp      x10, x11, [sp, #0x40]
0xfffffff0270e3984: adrp     x10, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3988: add      x10, x10, #0xe80  ; -> 0xfffffff027014e80 STR='endpoint_id'
0xfffffff0270e398c: adrp     x11, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3990: add      x11, x11, #0xe77  ; -> 0xfffffff027014e77 STR='table_id'
0xfffffff0270e3994: stp      x8, x10, [sp, #0x30]
0xfffffff0270e3998: stp      x9, x11, [sp, #0x20]
0xfffffff0270e399c: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e39a0: add      x8, x8, #0xe6d  ; -> 0xfffffff027014e6d STR='domain_id'
0xfffffff0270e39a4: mov      w9, #0x116      ; =278
0xfffffff0270e39a8: adrp     x10, 0xfffffff027018000  ; page 0xfffffff027018000
0xfffffff0270e39ac: add      x10, x10, #0x88a  ; -> 0xfffffff02701888a STR='sptm_validation.h'
0xfffffff0270e39b0: stp      x9, x8, [sp, #0x10]
0xfffffff0270e39b4: adrp     x8, 0xfffffff027015000  ; page 0xfffffff027015000
0xfffffff0270e39b8: add      x8, x8, #0xba6  ; -> 0xfffffff027015ba6 STR='validate_dispatch_endpoint_id'
0xfffffff0270e39bc: adrp     x2, 0xfffffff027017000  ; page 0xfffffff027017000
0xfffffff0270e39c0: add      x2, x2, #0xb41  ; -> 0xfffffff027017b41
0xfffffff0270e39c4: str      x10, [sp, #0x8]
0xfffffff0270e39c8: str      x8, [sp]
0xfffffff0270e39cc: mov      w0, #0x31       ; =49
0xfffffff0270e39d0: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e39d4: ldrb     w11, [x12, #0x8]
0xfffffff0270e39d8: tbz      w11, #0x0, 0xfffffff0270e3a80 <__start+0x436f8>  ; target=0x0
0xfffffff0270e39dc: mov      w1, #0x1        ; =1
0xfffffff0270e39e0: b        0xfffffff0270e38d4 <__start+0x4354c>  ; target=0xfffffff0270e38d4
0xfffffff0270e39e4: ldrb     w11, [x12, #0x8]
0xfffffff0270e39e8: tbnz     w11, #0x1, 0xfffffff0270e38d4 <__start+0x4354c>  ; target=0x1
0xfffffff0270e39ec: mov      x22, x0
0xfffffff0270e39f0: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e39f4: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e39f8: cmp      w10, #0x4
0xfffffff0270e39fc: b.hi     0xfffffff0270e3b18 <__start+0x43790>  ; target=0xfffffff0270e3b18
0xfffffff0270e3a00: ldr      x21, [x8, w10, uxtw #3]
0xfffffff0270e3a04: cmp      w9, #0x4
0xfffffff0270e3a08: b.hi     0xfffffff0270e3b28 <__start+0x437a0>  ; target=0xfffffff0270e3b28
0xfffffff0270e3a0c: ubfx     x9, x22, #48, #3
0xfffffff0270e3a10: ldr      x23, [x8, x9, lsl #3]
0xfffffff0270e3a14: and      w0, w20, #0xff
0xfffffff0270e3a18: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e3a1c: mov      x19, x0
0xfffffff0270e3a20: and      w0, w20, #0xff
0xfffffff0270e3a24: and      w1, w22, #0xff
0xfffffff0270e3a28: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e3a2c: stp      x19, x0, [sp, #0x28]
0xfffffff0270e3a30: stp      x21, x23, [sp, #0x18]
0xfffffff0270e3a34: mov      w8, #0x709      ; =1801
0xfffffff0270e3a38: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3a3c: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3a40: stp      x9, x8, [sp, #0x8]
0xfffffff0270e3a44: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3a48: add      x8, x8, #0x8c8  ; -> 0xfffffff0270148c8 STR='sptm_dispatch'
0xfffffff0270e3a4c: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3a50: add      x2, x2, #0x814  ; -> 0xfffffff027014814
0xfffffff0270e3a54: str      x8, [sp]
0xfffffff0270e3a58: mov      w0, #0x70       ; =112
0xfffffff0270e3a5c: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3a60: adrp     x21, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3a64: add      x21, x21, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3a68: cmp      w9, #0x4
0xfffffff0270e3a6c: b.ls     0xfffffff0270e3910 <__start+0x43588>  ; target=0xfffffff0270e3910
0xfffffff0270e3a70: mov      x23, x0
0xfffffff0270e3a74: adrp     x22, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3a78: add      x22, x22, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3a7c: b        0xfffffff0270e3924 <__start+0x4359c>  ; target=0xfffffff0270e3924
0xfffffff0270e3a80: mov      x21, x0
0xfffffff0270e3a84: cmp      w10, #0x4
0xfffffff0270e3a88: b.hi     0xfffffff0270e3afc <__start+0x43774>  ; target=0xfffffff0270e3afc
0xfffffff0270e3a8c: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3a90: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3a94: ldr      x22, [x8, w10, uxtw #3]
0xfffffff0270e3a98: cmp      w9, #0x4
0xfffffff0270e3a9c: b.hi     0xfffffff0270e3b0c <__start+0x43784>  ; target=0xfffffff0270e3b0c
0xfffffff0270e3aa0: ubfx     x8, x21, #48, #3
0xfffffff0270e3aa4: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3aa8: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3aac: ldr      x23, [x9, x8, lsl #3]
0xfffffff0270e3ab0: and      w0, w20, #0xff
0xfffffff0270e3ab4: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e3ab8: mov      x19, x0
0xfffffff0270e3abc: and      w0, w20, #0xff
0xfffffff0270e3ac0: and      w1, w21, #0xff
0xfffffff0270e3ac4: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e3ac8: stp      x19, x0, [sp, #0x28]
0xfffffff0270e3acc: stp      x22, x23, [sp, #0x18]
0xfffffff0270e3ad0: mov      w8, #0x6f4      ; =1780
0xfffffff0270e3ad4: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3ad8: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3adc: stp      x9, x8, [sp, #0x8]
0xfffffff0270e3ae0: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3ae4: add      x8, x8, #0x8c8  ; -> 0xfffffff0270148c8 STR='sptm_dispatch'
0xfffffff0270e3ae8: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3aec: add      x2, x2, #0x814  ; -> 0xfffffff027014814
0xfffffff0270e3af0: str      x8, [sp]
0xfffffff0270e3af4: mov      w0, #0x62       ; =98
0xfffffff0270e3af8: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3afc: adrp     x22, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3b00: add      x22, x22, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3b04: cmp      w9, #0x4
0xfffffff0270e3b08: b.ls     0xfffffff0270e3aa0 <__start+0x43718>  ; target=0xfffffff0270e3aa0
0xfffffff0270e3b0c: adrp     x23, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3b10: add      x23, x23, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3b14: b        0xfffffff0270e3ab0 <__start+0x43728>  ; target=0xfffffff0270e3ab0
0xfffffff0270e3b18: adrp     x21, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3b1c: add      x21, x21, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3b20: cmp      w9, #0x4
0xfffffff0270e3b24: b.ls     0xfffffff0270e3a0c <__start+0x43684>  ; target=0xfffffff0270e3a0c
0xfffffff0270e3b28: adrp     x23, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3b2c: add      x23, x23, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3b30: b        0xfffffff0270e3a14 <__start+0x4368c>  ; target=0xfffffff0270e3a14
0xfffffff0270e3b34: pacibsp  
0xfffffff0270e3b38: sub      sp, sp, #0x80
0xfffffff0270e3b3c: stp      x24, x23, [sp, #0x40]
0xfffffff0270e3b40: stp      x22, x21, [sp, #0x50]
0xfffffff0270e3b44: stp      x20, x19, [sp, #0x60]
0xfffffff0270e3b48: stp      x29, x30, [sp, #0x70]
0xfffffff0270e3b4c: add      x29, sp, #0x70
0xfffffff0270e3b50: ubfx     x21, x0, #48, #8
0xfffffff0270e3b54: cbnz     w21, 0xfffffff0270e3b74 <__start+0x437ec>  ; target=0xfffffff0270e3b74
0xfffffff0270e3b58: tst      x0, #0xff00000000
0xfffffff0270e3b5c: b.ne     0xfffffff0270e3c94 <__start+0x4390c>  ; target=0xfffffff0270e3c94
0xfffffff0270e3b60: and      w8, w0, #0xff
0xfffffff0270e3b64: cmp      w8, #0x1b
0xfffffff0270e3b68: b.ne     0xfffffff0270e3bf4 <__start+0x4386c>  ; target=0xfffffff0270e3bf4
0xfffffff0270e3b6c: mov      w8, #0xc        ; =12
0xfffffff0270e3b70: b        0xfffffff0270e3c00 <__start+0x43878>  ; target=0xfffffff0270e3c00
0xfffffff0270e3b74: cmp      w21, #0x2
0xfffffff0270e3b78: b.eq     0xfffffff0270e3c9c <__start+0x43914>  ; target=0xfffffff0270e3c9c
0xfffffff0270e3b7c: cmp      w21, #0x3
0xfffffff0270e3b80: b.eq     0xfffffff0270e3ca4 <__start+0x4391c>  ; target=0xfffffff0270e3ca4
0xfffffff0270e3b84: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e3b88: ldrb     w8, [x8, #0xb00]
0xfffffff0270e3b8c: cmp      x8, #0x4
0xfffffff0270e3b90: b.hi     0xfffffff0270e3c7c <__start+0x438f4>  ; target=0xfffffff0270e3c7c
0xfffffff0270e3b94: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3b98: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3b9c: ldr      x22, [x9, x8, lsl #3]
0xfffffff0270e3ba0: ubfx     x19, x0, #32, #8
0xfffffff0270e3ba4: mov      x23, x0
0xfffffff0270e3ba8: mov      x0, x19
0xfffffff0270e3bac: bl       0xfffffff0270e2e9c <__start+0x42b14>  ; target=0xfffffff0270e2e9c
0xfffffff0270e3bb0: mov      x20, x0
0xfffffff0270e3bb4: and      w1, w23, #0xff
0xfffffff0270e3bb8: mov      x0, x19
0xfffffff0270e3bbc: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e3bc0: stp      x20, x0, [sp, #0x28]
0xfffffff0270e3bc4: stp      x22, x21, [sp, #0x18]
0xfffffff0270e3bc8: mov      w8, #0x6a3      ; =1699
0xfffffff0270e3bcc: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3bd0: add      x9, x9, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3bd4: stp      x9, x8, [sp, #0x8]
0xfffffff0270e3bd8: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3bdc: add      x8, x8, #0x85b  ; -> 0xfffffff02701485b STR='dispatch_cmd_call_from_xnu_handler'
0xfffffff0270e3be0: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3be4: add      x2, x2, #0x87e  ; -> 0xfffffff02701487e
0xfffffff0270e3be8: str      x8, [sp]
0xfffffff0270e3bec: mov      w0, #0x2c       ; =44
0xfffffff0270e3bf0: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3bf4: cmp      w8, #0x1c
0xfffffff0270e3bf8: b.ne     0xfffffff0270e3cac <__start+0x43924>  ; target=0xfffffff0270e3cac
0xfffffff0270e3bfc: mov      w8, #0xd        ; =13
0xfffffff0270e3c00: adrp     x9, 0xfffffff027092000  ; page 0xfffffff027092000
0xfffffff0270e3c04: ldrb     w9, [x9, #0x1e8]  ; [...] -> 0xfffffff0270921e8
0xfffffff0270e3c08: tbnz     w9, #0x0, 0xfffffff0270e3cbc <__start+0x43934>  ; target=0x0
0xfffffff0270e3c0c: mrs      x8, S3_6_C15_C11_1
0xfffffff0270e3c10: ldrb     w8, [x8, #0xb00]
0xfffffff0270e3c14: cmp      x8, #0x4
0xfffffff0270e3c18: b.hi     0xfffffff0270e3c88 <__start+0x43900>  ; target=0xfffffff0270e3c88
0xfffffff0270e3c1c: adrp     x9, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3c20: add      x9, x9, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3c24: ldr      x19, [x9, x8, lsl #3]
0xfffffff0270e3c28: adrp     x8, 0xfffffff02701f000  ; page 0xfffffff02701f000
0xfffffff0270e3c2c: add      x8, x8, #0x578  ; -> 0xfffffff02701f578
0xfffffff0270e3c30: ldr      x20, [x8, x21, lsl #3]
0xfffffff0270e3c34: and      w1, w0, #0xff
0xfffffff0270e3c38: mov      w0, #0x0        ; =0
0xfffffff0270e3c3c: bl       0xfffffff0270e3070 <__start+0x42ce8>  ; target=0xfffffff0270e3070
0xfffffff0270e3c40: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c44: add      x8, x8, #0xef9  ; -> 0xfffffff027014ef9 STR='SPTM_DISPATCH_TABLE_XNU_BOOTSTRAP'
0xfffffff0270e3c48: stp      x8, x0, [sp, #0x28]
0xfffffff0270e3c4c: stp      x19, x20, [sp, #0x18]
0xfffffff0270e3c50: mov      w8, #0x68e      ; =1678
0xfffffff0270e3c54: str      x8, [sp, #0x10]
0xfffffff0270e3c58: adrp     x8, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c5c: add      x8, x8, #0x45c  ; -> 0xfffffff02701445c STR='dispatch.c'
0xfffffff0270e3c60: adrp     x9, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c64: add      x9, x9, #0x85b  ; -> 0xfffffff02701485b STR='dispatch_cmd_call_from_xnu_handler'
0xfffffff0270e3c68: adrp     x2, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c6c: add      x2, x2, #0x814  ; -> 0xfffffff027014814
0xfffffff0270e3c70: stp      x9, x8, [sp]
0xfffffff0270e3c74: mov      w0, #0x61       ; =97
0xfffffff0270e3c78: bl       0xfffffff0270f47f4 <__start+0x5446c>  ; target=0xfffffff0270f47f4
0xfffffff0270e3c7c: adrp     x22, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c80: add      x22, x22, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3c84: b        0xfffffff0270e3ba0 <__start+0x43818>  ; target=0xfffffff0270e3ba0
0xfffffff0270e3c88: adrp     x19, 0xfffffff027014000  ; page 0xfffffff027014000
0xfffffff0270e3c8c: add      x19, x19, #0xe92  ; -> 0xfffffff027014e92 STR='INVALID_DOMAIN_ID'
0xfffffff0270e3c90: b        0xfffffff0270e3c28 <__start+0x438a0>  ; target=0xfffffff0270e3c28
0xfffffff0270e3c94: mov      w8, #0x2        ; =2
0xfffffff0270e3c98: b        0xfffffff0270e3cbc <__start+0x43934>  ; target=0xfffffff0270e3cbc
0xfffffff0270e3c9c: mov      w8, #0x3        ; =3
0xfffffff0270e3ca0: b        0xfffffff0270e3cbc <__start+0x43934>  ; target=0xfffffff0270e3cbc
0xfffffff0270e3ca4: mov      w8, #0x4        ; =4
0xfffffff0270e3ca8: b        0xfffffff0270e3cbc <__start+0x43934>  ; target=0xfffffff0270e3cbc
0xfffffff0270e3cac: mov      w9, #0x2        ; =2
0xfffffff0270e3cb0: mov      w10, #0xe       ; =14
0xfffffff0270e3cb4: cmp      w8, #0x1e
0xfffffff0270e3cb8: csel     w8, w10, w9, eq
0xfffffff0270e3cbc: mov      x9, x0
0xfffffff0270e3cc0: mov      x0, x8
0xfffffff0270e3cc4: mov      x1, x9
0xfffffff0270e3cc8: adr      x30, 0xfffffff0270e3cd0 <__start+0x43948>
0xfffffff0270e3ccc: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff0270e3cd0: brk      #0x1
0xfffffff0270e3cd4: bti      c
0xfffffff0270e3cd8: mov      x8, x1
0xfffffff0270e3cdc: mrs      x9, S3_6_C15_C8_0
0xfffffff0270e3ce0: cbnz     x9, 0xfffffff0270e3cec <__start+0x43964>  ; target=0xfffffff0270e3cec
0xfffffff0270e3ce4: mrs      x9, TPIDR_EL2
0xfffffff0270e3ce8: b        0xfffffff0270e3cf0 <__start+0x43968>  ; target=0xfffffff0270e3cf0
0xfffffff0270e3cec: mrs      x9, S3_6_C15_C11_1
0xfffffff0270e3cf0: mov      w10, #0x1120    ; =4384
0xfffffff0270e3cf4: add      x9, x9, x10
0xfffffff0270e3cf8: strb     w0, [x9]
0xfffffff0270e3cfc: mov      x0, #0x6        ; =6
0xfffffff0270e3d00: mov      x1, x8
0xfffffff0270e3d04: adr      x30, 0xfffffff0270e3d0c <__start+0x43984>
0xfffffff0270e3d08: b        0xfffffff0270e30cc <__start+0x42d44>  ; target=0xfffffff0270e30cc
0xfffffff0270e3d0c: brk      #0x1
