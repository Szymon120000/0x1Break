fffffff0084b2e24: bti c
fffffff0084b2e28: pacibsp
fffffff0084b2e2c: stp x24, x23, [sp, #-64]!
fffffff0084b2e30: stp x22, x21, [sp, #16]
fffffff0084b2e34: stp x20, x19, [sp, #32]
fffffff0084b2e38: stp x29, x30, [sp, #48]
fffffff0084b2e3c: add x29, sp, #0x30
fffffff0084b2e40: mov x8, x2
fffffff0084b2e44: mov x21, x1
fffffff0084b2e48: mov x20, x0
fffffff0084b2e4c: adrp x9, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2e50: ldr x9, [x9, #2152]                    ; MEM @0xfffffff007e13868 = 0x10000000d8d208
fffffff0084b2e54: add x10, x9, #0x260
fffffff0084b2e58: ldr x9, [x9, #608]
fffffff0084b2e5c: adrp x11, 0xfffffff007e13000           ; page @0xfffffff007e13000
fffffff0084b2e60: ldr x11, [x11, #2192]                  ; MEM @0xfffffff007e13890 = 0x100000043647e8
fffffff0084b2e64: ldr x2, [x11]
fffffff0084b2e68: mov x1, x8
fffffff0084b2e6c: mov x17, x10
fffffff0084b2e70: movk x17, #0x550c, lsl #48
fffffff0084b2e74: blraa x9, x17
fffffff0084b2e78: mov x19, x0
fffffff0084b2e7c: cbz w0, 0xfffffff0084b3384             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b2e80: str x21, [x20, #136]
fffffff0084b2e84: ldr x16, [x20]
fffffff0084b2e88: mov x24, x20
fffffff0084b2e8c: movk x24, #0xcda1, lsl #48
fffffff0084b2e90: mov x17, x20
fffffff0084b2e94: movk x17, #0xcda1, lsl #48
fffffff0084b2e98: autda x16, x17
fffffff0084b2e9c: mov x17, #0x118
fffffff0084b2ea0: add x16, x16, x17
fffffff0084b2ea4: ldr x8, [x16]
fffffff0084b2ea8: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2eac: add x1, x1, #0xd26                     ; STR "clock-ids" @0xfffffff007163d26
fffffff0084b2eb0: mov x0, x20
fffffff0084b2eb4: movk x16, #0x37a5, lsl #48
fffffff0084b2eb8: blraa x8, x16
fffffff0084b2ebc: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2ec0: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084b2ec4: ldr x21, [x8]
fffffff0084b2ec8: mov x1, x21
fffffff0084b2ecc: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2ed0: cbz x0, 0xfffffff0084b2f40             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x11c
fffffff0084b2ed4: mov x22, x0
fffffff0084b2ed8: ldr x16, [x0]
fffffff0084b2edc: mov x17, x0
fffffff0084b2ee0: movk x17, #0xcda1, lsl #48
fffffff0084b2ee4: autda x16, x17
fffffff0084b2ee8: ldr x8, [x16, #32]!
fffffff0084b2eec: movk x16, #0x2e4a, lsl #48
fffffff0084b2ef0: blraa x8, x16
fffffff0084b2ef4: ldr x16, [x22]
fffffff0084b2ef8: mov x17, x22
fffffff0084b2efc: movk x17, #0xcda1, lsl #48
fffffff0084b2f00: autda x16, x17
fffffff0084b2f04: ldr x8, [x16, #160]!
fffffff0084b2f08: mov x0, x22
fffffff0084b2f0c: movk x16, #0xbb9b, lsl #48
fffffff0084b2f10: blraa x8, x16
fffffff0084b2f14: lsr w8, w0, #2
fffffff0084b2f18: str w8, [x20, #144]
fffffff0084b2f1c: ldr x16, [x22]
fffffff0084b2f20: mov x17, x22
fffffff0084b2f24: movk x17, #0xcda1, lsl #48
fffffff0084b2f28: autda x16, x17
fffffff0084b2f2c: ldr x8, [x16, #216]!
fffffff0084b2f30: mov x0, x22
fffffff0084b2f34: movk x16, #0xd240, lsl #48
fffffff0084b2f38: blraa x8, x16
fffffff0084b2f3c: str x0, [x20, #152]
fffffff0084b2f40: ldr x16, [x20]
fffffff0084b2f44: autda x16, x24
fffffff0084b2f48: mov x17, #0x118
fffffff0084b2f4c: add x16, x16, x17
fffffff0084b2f50: ldr x8, [x16]
fffffff0084b2f54: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2f58: add x1, x1, #0xd30                     ; STR "clock-gates" @0xfffffff007163d30
fffffff0084b2f5c: mov x0, x20
fffffff0084b2f60: movk x16, #0x37a5, lsl #48
fffffff0084b2f64: blraa x8, x16
fffffff0084b2f68: mov x1, x21
fffffff0084b2f6c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2f70: cbz x0, 0xfffffff0084b2fe0             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x1bc
fffffff0084b2f74: mov x22, x0
fffffff0084b2f78: ldr x16, [x0]
fffffff0084b2f7c: mov x17, x0
fffffff0084b2f80: movk x17, #0xcda1, lsl #48
fffffff0084b2f84: autda x16, x17
fffffff0084b2f88: ldr x8, [x16, #32]!
fffffff0084b2f8c: movk x16, #0x2e4a, lsl #48
fffffff0084b2f90: blraa x8, x16
fffffff0084b2f94: ldr x16, [x22]
fffffff0084b2f98: mov x17, x22
fffffff0084b2f9c: movk x17, #0xcda1, lsl #48
fffffff0084b2fa0: autda x16, x17
fffffff0084b2fa4: ldr x8, [x16, #160]!
fffffff0084b2fa8: mov x0, x22
fffffff0084b2fac: movk x16, #0xbb9b, lsl #48
fffffff0084b2fb0: blraa x8, x16
fffffff0084b2fb4: lsr w8, w0, #2
fffffff0084b2fb8: str w8, [x20, #160]
fffffff0084b2fbc: ldr x16, [x22]
fffffff0084b2fc0: mov x17, x22
fffffff0084b2fc4: movk x17, #0xcda1, lsl #48
fffffff0084b2fc8: autda x16, x17
fffffff0084b2fcc: ldr x8, [x16, #216]!
fffffff0084b2fd0: mov x0, x22
fffffff0084b2fd4: movk x16, #0xd240, lsl #48
fffffff0084b2fd8: blraa x8, x16
fffffff0084b2fdc: str x0, [x20, #168]
fffffff0084b2fe0: ldr x16, [x20]
fffffff0084b2fe4: autda x16, x24
fffffff0084b2fe8: mov x17, #0x118
fffffff0084b2fec: add x16, x16, x17
fffffff0084b2ff0: ldr x8, [x16]
fffffff0084b2ff4: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2ff8: add x1, x1, #0xd3c                     ; STR "service-gates" @0xfffffff007163d3c
fffffff0084b2ffc: mov x0, x20
fffffff0084b3000: movk x16, #0x37a5, lsl #48
fffffff0084b3004: blraa x8, x16
fffffff0084b3008: mov x1, x21
fffffff0084b300c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3010: cbz x0, 0xfffffff0084b3080             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x25c
fffffff0084b3014: mov x22, x0
fffffff0084b3018: ldr x16, [x0]
fffffff0084b301c: mov x17, x0
fffffff0084b3020: movk x17, #0xcda1, lsl #48
fffffff0084b3024: autda x16, x17
fffffff0084b3028: ldr x8, [x16, #32]!
fffffff0084b302c: movk x16, #0x2e4a, lsl #48
fffffff0084b3030: blraa x8, x16
fffffff0084b3034: ldr x16, [x22]
fffffff0084b3038: mov x17, x22
fffffff0084b303c: movk x17, #0xcda1, lsl #48
fffffff0084b3040: autda x16, x17
fffffff0084b3044: ldr x8, [x16, #160]!
fffffff0084b3048: mov x0, x22
fffffff0084b304c: movk x16, #0xbb9b, lsl #48
fffffff0084b3050: blraa x8, x16
fffffff0084b3054: lsr w8, w0, #2
fffffff0084b3058: str w8, [x20, #216]
fffffff0084b305c: ldr x16, [x22]
fffffff0084b3060: mov x17, x22
fffffff0084b3064: movk x17, #0xcda1, lsl #48
fffffff0084b3068: autda x16, x17
fffffff0084b306c: ldr x8, [x16, #216]!
fffffff0084b3070: mov x0, x22
fffffff0084b3074: movk x16, #0xd240, lsl #48
fffffff0084b3078: blraa x8, x16
fffffff0084b307c: str x0, [x20, #208]
fffffff0084b3080: ldr x16, [x20]
fffffff0084b3084: autda x16, x24
fffffff0084b3088: mov x17, #0x118
fffffff0084b308c: add x16, x16, x17
fffffff0084b3090: ldr x8, [x16]
fffffff0084b3094: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3098: add x1, x1, #0xd4a                     ; STR "service-reset" @0xfffffff007163d4a
fffffff0084b309c: mov x0, x20
fffffff0084b30a0: movk x16, #0x37a5, lsl #48
fffffff0084b30a4: blraa x8, x16
fffffff0084b30a8: mov x1, x21
fffffff0084b30ac: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b30b0: cbz x0, 0xfffffff0084b3120             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x2fc
fffffff0084b30b4: mov x22, x0
fffffff0084b30b8: ldr x16, [x0]
fffffff0084b30bc: mov x17, x0
fffffff0084b30c0: movk x17, #0xcda1, lsl #48
fffffff0084b30c4: autda x16, x17
fffffff0084b30c8: ldr x8, [x16, #32]!
fffffff0084b30cc: movk x16, #0x2e4a, lsl #48
fffffff0084b30d0: blraa x8, x16
fffffff0084b30d4: ldr x16, [x22]
fffffff0084b30d8: mov x17, x22
fffffff0084b30dc: movk x17, #0xcda1, lsl #48
fffffff0084b30e0: autda x16, x17
fffffff0084b30e4: ldr x8, [x16, #160]!
fffffff0084b30e8: mov x0, x22
fffffff0084b30ec: movk x16, #0xbb9b, lsl #48
fffffff0084b30f0: blraa x8, x16
fffffff0084b30f4: lsr w8, w0, #2
fffffff0084b30f8: str w8, [x20, #232]
fffffff0084b30fc: ldr x16, [x22]
fffffff0084b3100: mov x17, x22
fffffff0084b3104: movk x17, #0xcda1, lsl #48
fffffff0084b3108: autda x16, x17
fffffff0084b310c: ldr x8, [x16, #216]!
fffffff0084b3110: mov x0, x22
fffffff0084b3114: movk x16, #0xd240, lsl #48
fffffff0084b3118: blraa x8, x16
fffffff0084b311c: str x0, [x20, #224]
fffffff0084b3120: ldr x16, [x20]
fffffff0084b3124: autda x16, x24
fffffff0084b3128: mov x17, #0x118
fffffff0084b312c: add x16, x16, x17
fffffff0084b3130: ldr x8, [x16]
fffffff0084b3134: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3138: add x1, x1, #0xd58                     ; STR "service-name" @0xfffffff007163d58
fffffff0084b313c: mov x0, x20
fffffff0084b3140: movk x16, #0x37a5, lsl #48
fffffff0084b3144: blraa x8, x16
fffffff0084b3148: mov x1, x21
fffffff0084b314c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3150: cbz x0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b3154: mov x22, x0
fffffff0084b3158: ldr x16, [x0]
fffffff0084b315c: mov x17, x0
fffffff0084b3160: movk x17, #0xcda1, lsl #48
fffffff0084b3164: autda x16, x17
fffffff0084b3168: ldr x8, [x16, #32]!
fffffff0084b316c: movk x16, #0x2e4a, lsl #48
fffffff0084b3170: blraa x8, x16
fffffff0084b3174: ldr x16, [x22]
fffffff0084b3178: mov x17, x22
fffffff0084b317c: movk x17, #0xcda1, lsl #48
fffffff0084b3180: autda x16, x17
fffffff0084b3184: ldr x8, [x16, #160]!
fffffff0084b3188: mov x0, x22
fffffff0084b318c: movk x16, #0xbb9b, lsl #48
fffffff0084b3190: blraa x8, x16
fffffff0084b3194: str w0, [x20, #248]
fffffff0084b3198: cbz w0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b319c: mov w1, w0
fffffff0084b31a0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b31a4: add x0, x0, #0xa40                     ; ADDR @0xfffffff007e11a40
fffffff0084b31a8: bl 0xfffffff0084fc11c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1c0
fffffff0084b31ac: str x0, [x20, #240]
fffffff0084b31b0: cbz x0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b31b4: mov x23, x0
fffffff0084b31b8: mov x8, x22
fffffff0084b31bc: movk x8, #0xcda1, lsl #48
fffffff0084b31c0: ldr x16, [x22]
fffffff0084b31c4: autda x16, x8
fffffff0084b31c8: ldr x8, [x16, #216]!
fffffff0084b31cc: mov x0, x22
fffffff0084b31d0: movk x16, #0xd240, lsl #48
fffffff0084b31d4: blraa x8, x16
fffffff0084b31d8: mov x1, x0
fffffff0084b31dc: ldr w2, [x20, #248]
fffffff0084b31e0: mov x0, x23
fffffff0084b31e4: bl 0xfffffff0084fcb1c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xbc0
fffffff0084b31e8: ldr x16, [x20]
fffffff0084b31ec: autda x16, x24
fffffff0084b31f0: mov x17, #0x118
fffffff0084b31f4: add x16, x16, x17
fffffff0084b31f8: ldr x8, [x16]
fffffff0084b31fc: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3200: add x1, x1, #0xd6f                     ; STR "power-gates" @0xfffffff007163d6f
fffffff0084b3204: mov x0, x20
fffffff0084b3208: movk x16, #0x37a5, lsl #48
fffffff0084b320c: blraa x8, x16
fffffff0084b3210: mov x1, x21
fffffff0084b3214: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3218: cbz x0, 0xfffffff0084b3288             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x464
fffffff0084b321c: mov x22, x0
fffffff0084b3220: ldr x16, [x0]
fffffff0084b3224: mov x17, x0
fffffff0084b3228: movk x17, #0xcda1, lsl #48
fffffff0084b322c: autda x16, x17
fffffff0084b3230: ldr x8, [x16, #32]!
fffffff0084b3234: movk x16, #0x2e4a, lsl #48
fffffff0084b3238: blraa x8, x16
fffffff0084b323c: ldr x16, [x22]
fffffff0084b3240: mov x17, x22
fffffff0084b3244: movk x17, #0xcda1, lsl #48
fffffff0084b3248: autda x16, x17
fffffff0084b324c: ldr x8, [x16, #160]!
fffffff0084b3250: mov x0, x22
fffffff0084b3254: movk x16, #0xbb9b, lsl #48
fffffff0084b3258: blraa x8, x16
fffffff0084b325c: lsr w8, w0, #2
fffffff0084b3260: str w8, [x20, #176]
fffffff0084b3264: ldr x16, [x22]
fffffff0084b3268: mov x17, x22
fffffff0084b326c: movk x17, #0xcda1, lsl #48
fffffff0084b3270: autda x16, x17
fffffff0084b3274: ldr x8, [x16, #216]!
fffffff0084b3278: mov x0, x22
fffffff0084b327c: movk x16, #0xd240, lsl #48
fffffff0084b3280: blraa x8, x16
fffffff0084b3284: str x0, [x20, #184]
fffffff0084b3288: ldr x16, [x20]
fffffff0084b328c: autda x16, x24
fffffff0084b3290: mov x17, #0x118
fffffff0084b3294: add x16, x16, x17
fffffff0084b3298: ldr x8, [x16]
fffffff0084b329c: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b32a0: add x1, x1, #0xd7b                     ; STR "pin-groups" @0xfffffff007163d7b
fffffff0084b32a4: mov x0, x20
fffffff0084b32a8: movk x16, #0x37a5, lsl #48
fffffff0084b32ac: blraa x8, x16
fffffff0084b32b0: mov x1, x21
fffffff0084b32b4: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b32b8: cbz x0, 0xfffffff0084b3384             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b32bc: mov x21, x0
fffffff0084b32c0: ldr x16, [x0]
fffffff0084b32c4: mov x17, x0
fffffff0084b32c8: movk x17, #0xcda1, lsl #48
fffffff0084b32cc: autda x16, x17
fffffff0084b32d0: ldr x8, [x16, #160]!
fffffff0084b32d4: movk x16, #0xbb9b, lsl #48
fffffff0084b32d8: blraa x8, x16
fffffff0084b32dc: cmp w0, #0x4
fffffff0084b32e0: b.cc 0xfffffff0084b3384                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b32e4: mov x22, x0
fffffff0084b32e8: mov x23, x21
fffffff0084b32ec: movk x23, #0xcda1, lsl #48
fffffff0084b32f0: ldr x16, [x21]
fffffff0084b32f4: autda x16, x23
fffffff0084b32f8: ldr x8, [x16, #216]!
fffffff0084b32fc: mov x0, x21
fffffff0084b3300: movk x16, #0xd240, lsl #48
fffffff0084b3304: blraa x8, x16
fffffff0084b3308: str x0, [x20, #200]
fffffff0084b330c: ldr w8, [x0]
fffffff0084b3310: str w8, [x20, #192]
fffffff0084b3314: cbz w8, 0xfffffff0084b3360             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x53c
fffffff0084b3318: add x9, x0, #0x4
fffffff0084b331c: lsr w10, w22, #2
fffffff0084b3320: sub w10, w10, #0x1
fffffff0084b3324: cbz w10, 0xfffffff0084b3358            ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x534
fffffff0084b3328: sub w10, w10, #0x1
fffffff0084b332c: ldr w11, [x9]
fffffff0084b3330: cmp w10, w11
fffffff0084b3334: b.hi 0xfffffff0084b337c                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x558
fffffff0084b3338: sub w10, w10, w11
fffffff0084b333c: lsl x11, x11, #2
fffffff0084b3340: cmp x11, w11, sxtw
fffffff0084b3344: add x12, x9, w11, sxtw
fffffff0084b3348: add x16, x9, x11
fffffff0084b334c: movk x16, #0x2bad, lsl #48
fffffff0084b3350: csel x12, x12, x16, eq
fffffff0084b3354: mov x9, x12
fffffff0084b3358: subs w8, w8, #0x1
fffffff0084b335c: b.ne 0xfffffff0084b3324                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x500
fffffff0084b3360: ldr x16, [x21]
fffffff0084b3364: autda x16, x23
fffffff0084b3368: ldr x8, [x16, #32]!
fffffff0084b336c: mov x0, x21
fffffff0084b3370: movk x16, #0x2e4a, lsl #48
fffffff0084b3374: blraa x8, x16
fffffff0084b3378: b 0xfffffff0084b3384                   ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b337c: str xzr, [x20, #200]
fffffff0084b3380: str wzr, [x20, #192]
fffffff0084b3384: mov x0, x19
fffffff0084b3388: ldp x29, x30, [sp, #48]
fffffff0084b338c: ldp x20, x19, [sp, #32]
fffffff0084b3390: ldp x22, x21, [sp, #16]
fffffff0084b3394: ldp x24, x23, [sp], #64
fffffff0084b3398: retab
fffffff0084b339c: bti c
fffffff0084b33a0: pacibsp
fffffff0084b33a4: stp x20, x19, [sp, #-32]!
fffffff0084b33a8: stp x29, x30, [sp, #16]
fffffff0084b33ac: add x29, sp, #0x10
fffffff0084b33b0: mov x19, x1
fffffff0084b33b4: ldr x16, [x0]
fffffff0084b33b8: mov x17, x0
fffffff0084b33bc: movk x17, #0xcda1, lsl #48
fffffff0084b33c0: autda x16, x17
fffffff0084b33c4: mov x17, #0x548
fffffff0084b33c8: add x16, x16, x17
fffffff0084b33cc: ldr x8, [x16]
fffffff0084b33d0: mov x1, x2
fffffff0084b33d4: movk x16, #0x60d3, lsl #48
fffffff0084b33d8: blraa x8, x16
fffffff0084b33dc: cbz x0, 0xfffffff0084b3404             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x5e0
fffffff0084b33e0: mov x20, x0
fffffff0084b33e4: ldr x16, [x0]
fffffff0084b33e8: mov x17, x0
fffffff0084b33ec: movk x17, #0xcda1, lsl #48
fffffff0084b33f0: autda x16, x17
fffffff0084b33f4: ldr x8, [x16, #32]!
fffffff0084b33f8: movk x16, #0x2e4a, lsl #48
fffffff0084b33fc: blraa x8, x16
fffffff0084b3400: str x20, [x19]
fffffff0084b3404: mov w0, #0x0
fffffff0084b3408: ldp x29, x30, [sp, #16]
fffffff0084b340c: ldp x20, x19, [sp], #32
fffffff0084b3410: retab
fffffff0084b3414: bti c
fffffff0084b3418: cbz x2, 0xfffffff0084b3470             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x64c
fffffff0084b341c: pacibsp
fffffff0084b3420: stp x20, x19, [sp, #-32]!
fffffff0084b3424: stp x29, x30, [sp, #16]
fffffff0084b3428: add x29, sp, #0x10
fffffff0084b342c: mov x19, x2
fffffff0084b3430: ldr x16, [x0]
fffffff0084b3434: mov x17, x0
fffffff0084b3438: movk x17, #0xcda1, lsl #48
fffffff0084b343c: autda x16, x17
fffffff0084b3440: mov x17, #0x550
fffffff0084b3444: add x16, x16, x17
fffffff0084b3448: ldr x8, [x16]
fffffff0084b344c: movk x16, #0xa91c, lsl #48
fffffff0084b3450: blraa x8, x16
fffffff0084b3454: mov x8, x0
fffffff0084b3458: mov w0, #0x0
fffffff0084b345c: str x8, [x19]
fffffff0084b3460: ldp x29, x30, [sp, #16]
fffffff0084b3464: ldp x20, x19, [sp], #32
fffffff0084b3468: autibsp
fffffff0084b346c: ret
fffffff0084b3470: mov w0, #0x2c2
fffffff0084b3474: movk w0, #0xe000, lsl #16
fffffff0084b3478: ret
fffffff0084b347c: bti c
fffffff0084b3480: cbz x2, 0xfffffff0084b34d8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x6b4
fffffff0084b3484: pacibsp
fffffff0084b3488: stp x20, x19, [sp, #-32]!
fffffff0084b348c: stp x29, x30, [sp, #16]
fffffff0084b3490: add x29, sp, #0x10
fffffff0084b3494: mov x19, x2
fffffff0084b3498: ldr x16, [x0]
fffffff0084b349c: mov x17, x0
fffffff0084b34a0: movk x17, #0xcda1, lsl #48
fffffff0084b34a4: autda x16, x17
fffffff0084b34a8: mov x17, #0x558
fffffff0084b34ac: add x16, x16, x17
fffffff0084b34b0: ldr x8, [x16]
fffffff0084b34b4: movk x16, #0x7fe3, lsl #48
fffffff0084b34b8: blraa x8, x16
fffffff0084b34bc: mov x8, x0
fffffff0084b34c0: mov w0, #0x0
fffffff0084b34c4: str x8, [x19]
fffffff0084b34c8: ldp x29, x30, [sp, #16]
fffffff0084b34cc: ldp x20, x19, [sp], #32
fffffff0084b34d0: autibsp
fffffff0084b34d4: ret
fffffff0084b34d8: mov w0, #0x2c2
fffffff0084b34dc: movk w0, #0xe000, lsl #16
fffffff0084b34e0: ret
fffffff0084b34e4: bti c
fffffff0084b34e8: cbz x2, 0xfffffff0084b3584             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x760
fffffff0084b34ec: pacibsp
fffffff0084b34f0: stp x22, x21, [sp, #-48]!
fffffff0084b34f4: stp x20, x19, [sp, #16]
fffffff0084b34f8: stp x29, x30, [sp, #32]
fffffff0084b34fc: add x29, sp, #0x20
fffffff0084b3500: mov x19, x2
fffffff0084b3504: mov x21, x0
fffffff0084b3508: mov x0, x1
fffffff0084b350c: bl 0xfffffff0084fc82c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8d0
fffffff0084b3510: mov x20, x0
fffffff0084b3514: ldr x16, [x21]
fffffff0084b3518: mov x17, x21
fffffff0084b351c: movk x17, #0xcda1, lsl #48
fffffff0084b3520: autda x16, x17
fffffff0084b3524: mov x17, #0x560
fffffff0084b3528: add x16, x16, x17
fffffff0084b352c: ldr x8, [x16]
fffffff0084b3530: mov x0, x21
fffffff0084b3534: mov x1, x20
fffffff0084b3538: movk x16, #0x88f6, lsl #48
fffffff0084b353c: blraa x8, x16
fffffff0084b3540: mov x21, x0
fffffff0084b3544: cbz x20, 0xfffffff0084b3568            ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x744
fffffff0084b3548: ldr x16, [x20]
fffffff0084b354c: mov x17, x20
fffffff0084b3550: movk x17, #0xcda1, lsl #48
fffffff0084b3554: autda x16, x17
fffffff0084b3558: ldr x8, [x16, #40]!
fffffff0084b355c: mov x0, x20
fffffff0084b3560: movk x16, #0x3a87, lsl #48
fffffff0084b3564: blraa x8, x16
fffffff0084b3568: mov w0, #0x0
fffffff0084b356c: str x21, [x19]
fffffff0084b3570: ldp x29, x30, [sp, #32]
fffffff0084b3574: ldp x20, x19, [sp, #16]
fffffff0084b3578: ldp x22, x21, [sp], #48
fffffff0084b357c: autibsp
fffffff0084b3580: ret
fffffff0084b3584: mov w0, #0x2c2
fffffff0084b3588: movk w0, #0xe000, lsl #16
fffffff0084b358c: ret
fffffff0084b3590: bti c
fffffff0084b3594: ldr x16, [x0]
fffffff0084b3598: mov x17, x0
fffffff0084b359c: movk x17, #0xcda1, lsl #48
fffffff0084b35a0: autda x16, x17
fffffff0084b35a4: mov x17, #0x568
fffffff0084b35a8: add x16, x16, x17
fffffff0084b35ac: ldr x8, [x16]
fffffff0084b35b0: mov x3, x16
fffffff0084b35b4: mov x16, x8
fffffff0084b35b8: mov x17, x3
fffffff0084b35bc: movk x17, #0xd07d, lsl #48
fffffff0084b35c0: braa x16, x17
fffffff0084b35c4: bti c
fffffff0084b35c8: ldr x16, [x0]
fffffff0084b35cc: mov x17, x0
fffffff0084b35d0: movk x17, #0xcda1, lsl #48
fffffff0084b35d4: autda x16, x17
fffffff0084b35d8: mov x17, #0x570
fffffff0084b35dc: add x16, x16, x17
fffffff0084b35e0: ldr x8, [x16]
fffffff0084b35e4: mov x4, x16
fffffff0084b35e8: mov x16, x8
fffffff0084b35ec: mov x17, x4
fffffff0084b35f0: movk x17, #0xa515, lsl #48
fffffff0084b35f4: braa x16, x17
fffffff0084b35f8: bti c
fffffff0084b35fc: ldr x16, [x0]
fffffff0084b3600: mov x17, x0
fffffff0084b3604: movk x17, #0xcda1, lsl #48
fffffff0084b3608: autda x16, x17
fffffff0084b360c: mov x17, #0x578
fffffff0084b3610: add x16, x16, x17
fffffff0084b3614: ldr x8, [x16]
fffffff0084b3618: mov x3, x16
fffffff0084b361c: mov x16, x8
fffffff0084b3620: mov x17, x3
fffffff0084b3624: movk x17, #0x5a6f, lsl #48
fffffff0084b3628: braa x16, x17
fffffff0084b362c: bti c
fffffff0084b3630: ldr x16, [x0]
fffffff0084b3634: mov x17, x0
fffffff0084b3638: movk x17, #0xcda1, lsl #48
fffffff0084b363c: autda x16, x17
fffffff0084b3640: mov x17, #0x580
fffffff0084b3644: add x16, x16, x17
fffffff0084b3648: ldr x8, [x16]
fffffff0084b364c: mov x3, x16
fffffff0084b3650: mov x16, x8
fffffff0084b3654: mov x17, x3
fffffff0084b3658: movk x17, #0x23bd, lsl #48
fffffff0084b365c: braa x16, x17
fffffff0084b3660: bti c
fffffff0084b3664: ldr x16, [x0]
fffffff0084b3668: mov x17, x0
fffffff0084b366c: movk x17, #0xcda1, lsl #48
fffffff0084b3670: autda x16, x17
fffffff0084b3674: mov x17, #0x588
fffffff0084b3678: add x16, x16, x17
fffffff0084b367c: ldr x8, [x16]
fffffff0084b3680: mov x5, x16
fffffff0084b3684: mov x16, x8
fffffff0084b3688: mov x17, x5
fffffff0084b368c: movk x17, #0x5e87, lsl #48
fffffff0084b3690: braa x16, x17
fffffff0084b3694: bti c
fffffff0084b3698: ldr x16, [x0]
fffffff0084b369c: mov x17, x0
fffffff0084b36a0: movk x17, #0xcda1, lsl #48
fffffff0084b36a4: autda x16, x17
fffffff0084b36a8: mov x17, #0x590
fffffff0084b36ac: add x16, x16, x17
fffffff0084b36b0: ldr x8, [x16]
fffffff0084b36b4: mov x3, x16
fffffff0084b36b8: mov x16, x8
fffffff0084b36bc: mov x17, x3
fffffff0084b36c0: movk x17, #0x5648, lsl #48
fffffff0084b36c4: braa x16, x17
fffffff0084b36c8: bti c
fffffff0084b36cc: ldr x16, [x0]
fffffff0084b36d0: mov x17, x0
fffffff0084b36d4: movk x17, #0xcda1, lsl #48
fffffff0084b36d8: autda x16, x17
fffffff0084b36dc: mov x17, #0x598
fffffff0084b36e0: add x16, x16, x17
fffffff0084b36e4: ldr x8, [x16]
fffffff0084b36e8: mov x4, x16
fffffff0084b36ec: mov x16, x8
fffffff0084b36f0: mov x17, x4
fffffff0084b36f4: movk x17, #0xa032, lsl #48
fffffff0084b36f8: braa x16, x17
fffffff0084b36fc: bti c
fffffff0084b3700: cbz x2, 0xfffffff0084b3758             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x934
fffffff0084b3704: pacibsp
fffffff0084b3708: stp x20, x19, [sp, #-32]!
fffffff0084b370c: stp x29, x30, [sp, #16]
fffffff0084b3710: add x29, sp, #0x10
fffffff0084b3714: mov x19, x2
fffffff0084b3718: ldr x16, [x0]
fffffff0084b371c: mov x17, x0
fffffff0084b3720: movk x17, #0xcda1, lsl #48
fffffff0084b3724: autda x16, x17
fffffff0084b3728: mov x17, #0x5a0
fffffff0084b372c: add x16, x16, x17
fffffff0084b3730: ldr x8, [x16]
fffffff0084b3734: movk x16, #0x800f, lsl #48
fffffff0084b3738: blraa x8, x16
fffffff0084b373c: mov x8, x0
fffffff0084b3740: mov w0, #0x0
fffffff0084b3744: strb w8, [x19]
fffffff0084b3748: ldp x29, x30, [sp, #16]
fffffff0084b374c: ldp x20, x19, [sp], #32
fffffff0084b3750: autibsp
fffffff0084b3754: ret
fffffff0084b3758: mov w0, #0x2c2
fffffff0084b375c: movk w0, #0xe000, lsl #16
fffffff0084b3760: ret
fffffff0084b3764: bti c
fffffff0084b3768: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b376c: bti c
fffffff0084b3770: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b3774: bti c
fffffff0084b3778: pacibsp
fffffff0084b377c: stp x29, x30, [sp, #-16]!
fffffff0084b3780: mov x29, sp
fffffff0084b3784: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b3788: add x0, x0, #0xc88                     ; ADDR @0xfffffff00b3fbc88
fffffff0084b378c: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3790: add x1, x1, #0xaee                     ; STR "AppleARMIO" @0xfffffff007163aee
fffffff0084b3794: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b3798: ldr x2, [x2, #1832]                    ; MEM @0xfffffff007e13728 = 0x10000004363248
fffffff0084b379c: mov w3, #0xd8
