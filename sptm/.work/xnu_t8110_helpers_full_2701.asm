fffffff0096a2d00: ldr w8, [x0, #2440]
fffffff0096a2d04: tbnz w8, #31, 0xfffffff0096a2d10
fffffff0096a2d08: mov w8, #0x0
fffffff0096a2d0c: b 0xfffffff0096a2d14
fffffff0096a2d10: ldrb w8, [x0, #2458]
fffffff0096a2d14: and w0, w8, #0x1
fffffff0096a2d18: ret
fffffff0096a2d1c: bti c
fffffff0096a2d20: ret
fffffff0096a2d24: bti c
fffffff0096a2d28: ret
fffffff0096a2d2c: bti c
fffffff0096a2d30: ret
fffffff0096a2d34: bti c
fffffff0096a2d38: ret
fffffff0096a2d3c: bti c
fffffff0096a2d40: ret
fffffff0096a2d44: bti c
fffffff0096a2d48: ret
fffffff0096a2d4c: bti c
fffffff0096a2d50: pacibsp
fffffff0096a2d54: stp x29, x30, [sp, #-16]!
fffffff0096a2d58: mov x29, sp
fffffff0096a2d5c: adrp x0, 0xfffffff00b466000
fffffff0096a2d60: add x0, x0, #0x3c8
fffffff0096a2d64: adrp x1, 0xfffffff0077b2000
fffffff0096a2d68: add x1, x1, #0xc50
fffffff0096a2d6c: adrp x2, 0xfffffff008099000
fffffff0096a2d70: ldr x2, [x2, #1536]
fffffff0096a2d74: mov w3, #0x1968
fffffff0096a2d78: bl 0xfffffff0096a35f0
fffffff0096a2d7c: adrp x16, 0xfffffff008098000
fffffff0096a2d80: add x16, x16, #0xd10
fffffff0096a2d84: add x16, x16, #0x10
fffffff0096a2d88: mov x17, x0
fffffff0096a2d8c: movk x17, #0xcda1, lsl #48
fffffff0096a2d90: pacda x16, x17
fffffff0096a2d94: str x16, [x0]
fffffff0096a2d98: ldp x29, x30, [sp], #16
fffffff0096a2d9c: retab
fffffff0096a2da0: bti c
fffffff0096a2da4: adrp x0, 0xfffffff00b466000
fffffff0096a2da8: add x0, x0, #0x3c8
fffffff0096a2dac: b 0xfffffff0096a3600
fffffff0096a2db0: str x9, [sp, #32]
fffffff0096a2db4: adrp x9, 0xfffffff0077b3000
fffffff0096a2db8: add x9, x9, #0x61
fffffff0096a2dbc: stp x19, x9, [sp, #16]
fffffff0096a2dc0: stp x20, x8, [sp]
fffffff0096a2dc4: adrp x0, 0xfffffff0077b3000
fffffff0096a2dc8: add x0, x0, #0x27b
fffffff0096a2dcc: eor x16, x30, x30, lsl #1
fffffff0096a2dd0: tbz x16, #62, 0xfffffff0096a2dd8
fffffff0096a2dd4: brk #0xc471
fffffff0096a2dd8: b 0xfffffff0096a3770
fffffff0096a2ddc: stp x10, x9, [sp, #16]
fffffff0096a2de0: stp x8, x11, [sp]
fffffff0096a2de4: adrp x0, 0xfffffff0077b3000
fffffff0096a2de8: add x0, x0, #0x35
fffffff0096a2dec: eor x16, x30, x30, lsl #1
fffffff0096a2df0: tbz x16, #62, 0xfffffff0096a2df8
fffffff0096a2df4: brk #0xc471
fffffff0096a2df8: b 0xfffffff0096a3770
fffffff0096a2dfc: stp x10, x9, [sp, #16]
fffffff0096a2e00: stp x8, x11, [sp]
fffffff0096a2e04: adrp x0, 0xfffffff0077b4000
fffffff0096a2e08: add x0, x0, #0x36e
fffffff0096a2e0c: eor x16, x30, x30, lsl #1
fffffff0096a2e10: tbz x16, #62, 0xfffffff0096a2e18
fffffff0096a2e14: brk #0xc471
fffffff0096a2e18: b 0xfffffff0096a3770
fffffff0096a2e1c: adrp x8, 0xfffffff0077b3000
fffffff0096a2e20: add x8, x8, #0x2bb
fffffff0096a2e24: adrp x9, 0xfffffff0077b3000
fffffff0096a2e28: add x9, x9, #0x2b2
fffffff0096a2e2c: cmp w0, #0x0
fffffff0096a2e30: csel x8, x9, x8, ne
fffffff0096a2e34: ret
fffffff0096a2e38: adrp x10, 0xfffffff0077b3000
fffffff0096a2e3c: add x10, x10, #0x61
fffffff0096a2e40: stp x10, x9, [sp, #8]
fffffff0096a2e44: str x8, [sp]
fffffff0096a2e48: ret
fffffff0096a2e4c: bti c
fffffff0096a2e50: adrp x8, 0xfffffff00b466000
fffffff0096a2e54: add x8, x8, #0x3b8
fffffff0096a2e58: ldr x16, [x8]
fffffff0096a2e5c: cbz x16, 0xfffffff0096a2e68
fffffff0096a2e60: mov x17, #0xe4fe
fffffff0096a2e64: braa x16, x17
fffffff0096a2e68: mov w0, #0x0
fffffff0096a2e6c: ret
fffffff0096a2e70: bti c
fffffff0096a2e74: adrp x8, 0xfffffff00b466000
fffffff0096a2e78: add x8, x8, #0x2f0
fffffff0096a2e7c: add x0, x8, #0x10
fffffff0096a2e80: ret
fffffff0096a2e84: bti c
fffffff0096a2e88: adrp x8, 0xfffffff00b466000
fffffff0096a2e8c: add x8, x8, #0x2f0
fffffff0096a2e90: add x0, x8, #0x50
fffffff0096a2e94: ret
fffffff0096a2e98: bti c
fffffff0096a2e9c: adrp x8, 0xfffffff00b466000
fffffff0096a2ea0: add x8, x8, #0x2f0
fffffff0096a2ea4: ldr w0, [x8, #12]
fffffff0096a2ea8: ret
fffffff0096a2eac: bti c
fffffff0096a2eb0: adrp x8, 0xfffffff00b466000
fffffff0096a2eb4: add x8, x8, #0x3c0
fffffff0096a2eb8: ldr x16, [x8]
fffffff0096a2ebc: cbz x16, 0xfffffff0096a2ec8
fffffff0096a2ec0: mov x17, #0xe4fe
fffffff0096a2ec4: braa x16, x17
fffffff0096a2ec8: mov w0, #0x0
fffffff0096a2ecc: ret
fffffff0096a2ed0: bti c
fffffff0096a2ed4: pacibsp
fffffff0096a2ed8: sub sp, sp, #0x30
fffffff0096a2edc: stp x29, x30, [sp, #32]
fffffff0096a2ee0: add x29, sp, #0x20
fffffff0096a2ee4: ldr x8, [x0, #3120]
fffffff0096a2ee8: mov w9, #0xb0
fffffff0096a2eec: adrp x10, 0xfffffff0077b3000
fffffff0096a2ef0: add x10, x10, #0x61
fffffff0096a2ef4: adrp x11, 0xfffffff0077b3000
fffffff0096a2ef8: add x11, x11, #0x89
fffffff0096a2efc: bl 0xfffffff0096a2ddc
fffffff0096a2f00: bti c
fffffff0096a2f04: pacibsp
fffffff0096a2f08: sub sp, sp, #0x30
fffffff0096a2f0c: stp x29, x30, [sp, #32]
fffffff0096a2f10: add x29, sp, #0x20
fffffff0096a2f14: ldr x8, [x0, #3120]
fffffff0096a2f18: mov w9, #0xab
fffffff0096a2f1c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f20: add x10, x10, #0x61
fffffff0096a2f24: adrp x11, 0xfffffff0077b3000
fffffff0096a2f28: add x11, x11, #0x83
fffffff0096a2f2c: bl 0xfffffff0096a2ddc
fffffff0096a2f30: bti c
fffffff0096a2f34: pacibsp
fffffff0096a2f38: sub sp, sp, #0x30
fffffff0096a2f3c: stp x29, x30, [sp, #32]
fffffff0096a2f40: add x29, sp, #0x20
fffffff0096a2f44: ldr x8, [x0, #3120]
fffffff0096a2f48: mov w9, #0xa6
fffffff0096a2f4c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f50: add x10, x10, #0x61
fffffff0096a2f54: adrp x11, 0xfffffff0077b3000
fffffff0096a2f58: add x11, x11, #0x7e
fffffff0096a2f5c: bl 0xfffffff0096a2ddc
fffffff0096a2f60: bti c
fffffff0096a2f64: pacibsp
fffffff0096a2f68: sub sp, sp, #0x30
fffffff0096a2f6c: stp x29, x30, [sp, #32]
fffffff0096a2f70: add x29, sp, #0x20
fffffff0096a2f74: ldr x8, [x0, #3120]
fffffff0096a2f78: mov w9, #0xa1
fffffff0096a2f7c: adrp x10, 0xfffffff0077b3000
fffffff0096a2f80: add x10, x10, #0x61
fffffff0096a2f84: adrp x11, 0xfffffff0077b3000
fffffff0096a2f88: add x11, x11, #0x79
fffffff0096a2f8c: bl 0xfffffff0096a2ddc
fffffff0096a2f90: bti c
fffffff0096a2f94: pacibsp
fffffff0096a2f98: sub sp, sp, #0x30
fffffff0096a2f9c: stp x29, x30, [sp, #32]
fffffff0096a2fa0: add x29, sp, #0x20
fffffff0096a2fa4: ldr x8, [x0, #3120]
fffffff0096a2fa8: mov w9, #0x9c
fffffff0096a2fac: adrp x10, 0xfffffff0077b3000
fffffff0096a2fb0: add x10, x10, #0x61
fffffff0096a2fb4: adrp x11, 0xfffffff0077b3000
fffffff0096a2fb8: add x11, x11, #0x74
fffffff0096a2fbc: bl 0xfffffff0096a2ddc
fffffff0096a2fc0: bti c
fffffff0096a2fc4: pacibsp
fffffff0096a2fc8: sub sp, sp, #0x30
fffffff0096a2fcc: stp x29, x30, [sp, #32]
fffffff0096a2fd0: add x29, sp, #0x20
fffffff0096a2fd4: ldr x8, [x0, #3120]
fffffff0096a2fd8: mov w9, #0x97
fffffff0096a2fdc: adrp x10, 0xfffffff0077b3000
fffffff0096a2fe0: add x10, x10, #0x61
fffffff0096a2fe4: adrp x11, 0xfffffff0077b3000
fffffff0096a2fe8: add x11, x11, #0x5c
fffffff0096a2fec: bl 0xfffffff0096a2ddc
fffffff0096a2ff0: bti c
fffffff0096a2ff4: pacibsp
fffffff0096a2ff8: sub sp, sp, #0x30
fffffff0096a2ffc: stp x29, x30, [sp, #32]
fffffff0096a3000: add x29, sp, #0x20
fffffff0096a3004: ldr x8, [x0, #3120]
fffffff0096a3008: mov w9, #0x4e9
fffffff0096a300c: mov x0, x30
fffffff0096a3010: bl 0xfffffff0096a2e38
fffffff0096a3014: mov x30, x0
fffffff0096a3018: adrp x0, 0xfffffff0077b3000
fffffff0096a301c: add x0, x0, #0x3bb
fffffff0096a3020: bl 0xfffffff0096a3770
fffffff0096a3024: bti c
fffffff0096a3028: pacibsp
fffffff0096a302c: sub sp, sp, #0x30
fffffff0096a3030: stp x29, x30, [sp, #32]
fffffff0096a3034: add x29, sp, #0x20
fffffff0096a3038: ldr x8, [x0, #3120]
fffffff0096a303c: mov w9, #0x4f0
fffffff0096a3040: mov x0, x30
fffffff0096a3044: bl 0xfffffff0096a2e38
fffffff0096a3048: mov x30, x0
fffffff0096a304c: adrp x0, 0xfffffff0077b3000
fffffff0096a3050: add x0, x0, #0x436
fffffff0096a3054: bl 0xfffffff0096a3770
fffffff0096a3058: bti c
fffffff0096a305c: pacibsp
fffffff0096a3060: sub sp, sp, #0x30
fffffff0096a3064: stp x29, x30, [sp, #32]
fffffff0096a3068: add x29, sp, #0x20
fffffff0096a306c: adrp x8, 0xfffffff0077b3000
fffffff0096a3070: add x8, x8, #0x61
fffffff0096a3074: mov w9, #0x529
fffffff0096a3078: adrp x10, 0xfffffff0077b3000
fffffff0096a307c: add x10, x10, #0x4c2
fffffff0096a3080: adrp x11, 0xfffffff0077b3000
fffffff0096a3084: add x11, x11, #0x4cc
fffffff0096a3088: stp x8, x9, [sp, #16]
fffffff0096a308c: stp x11, x10, [sp]
fffffff0096a3090: adrp x0, 0xfffffff0077b3000
fffffff0096a3094: add x0, x0, #0x543
fffffff0096a3098: bl 0xfffffff0096a3770
fffffff0096a309c: bti c
fffffff0096a30a0: pacibsp
fffffff0096a30a4: sub sp, sp, #0x30
fffffff0096a30a8: stp x29, x30, [sp, #32]
fffffff0096a30ac: add x29, sp, #0x20
fffffff0096a30b0: adrp x8, 0xfffffff0077b3000
fffffff0096a30b4: add x8, x8, #0x61
fffffff0096a30b8: mov w9, #0x52d
fffffff0096a30bc: adrp x10, 0xfffffff0077b3000
fffffff0096a30c0: add x10, x10, #0x4e4
fffffff0096a30c4: adrp x11, 0xfffffff0077b3000
fffffff0096a30c8: add x11, x11, #0x4cc
fffffff0096a30cc: stp x8, x9, [sp, #16]
fffffff0096a30d0: stp x11, x10, [sp]
fffffff0096a30d4: adrp x0, 0xfffffff0077b3000
fffffff0096a30d8: add x0, x0, #0x55b
fffffff0096a30dc: bl 0xfffffff0096a3770
fffffff0096a30e0: bti c
fffffff0096a30e4: pacibsp
fffffff0096a30e8: sub sp, sp, #0x40
fffffff0096a30ec: stp x29, x30, [sp, #48]
fffffff0096a30f0: add x29, sp, #0x30
fffffff0096a30f4: mov w8, #0x524
fffffff0096a30f8: adrp x9, 0xfffffff0077b3000
fffffff0096a30fc: add x9, x9, #0x61
fffffff0096a3100: adrp x10, 0xfffffff0077b3000
fffffff0096a3104: add x10, x10, #0x4cc
fffffff0096a3108: stp x9, x8, [sp, #24]
fffffff0096a310c: adrp x8, 0xfffffff0077b3000
fffffff0096a3110: add x8, x8, #0x4c2
fffffff0096a3114: adrp x11, 0xfffffff0077b3000
fffffff0096a3118: add x11, x11, #0x4f7
fffffff0096a311c: stp x8, x10, [sp, #8]
fffffff0096a3120: str x11, [sp]
fffffff0096a3124: adrp x0, 0xfffffff0077b3000
fffffff0096a3128: add x0, x0, #0x509
fffffff0096a312c: bl 0xfffffff0096a3770
fffffff0096a3130: bti c
fffffff0096a3134: pacibsp
fffffff0096a3138: sub sp, sp, #0x30
fffffff0096a313c: stp x29, x30, [sp, #32]
fffffff0096a3140: add x29, sp, #0x20
fffffff0096a3144: ldr x8, [x0, #3120]
fffffff0096a3148: mov w9, #0xf1f
fffffff0096a314c: adrp x10, 0xfffffff0077b3000
fffffff0096a3150: add x10, x10, #0x61
fffffff0096a3154: adrp x11, 0xfffffff0077b4000
fffffff0096a3158: add x11, x11, #0x43c
fffffff0096a315c: stp x10, x9, [sp, #16]
fffffff0096a3160: stp x8, x11, [sp]
fffffff0096a3164: adrp x0, 0xfffffff0077b4000
fffffff0096a3168: add x0, x0, #0x440
fffffff0096a316c: bl 0xfffffff0096a3770
fffffff0096a3170: bti c
fffffff0096a3174: pacibsp
fffffff0096a3178: sub sp, sp, #0x30
fffffff0096a317c: stp x29, x30, [sp, #32]
fffffff0096a3180: add x29, sp, #0x20
fffffff0096a3184: ldr x8, [x0, #3120]
fffffff0096a3188: mov w9, #0xf9a
fffffff0096a318c: mov x0, x30
fffffff0096a3190: bl 0xfffffff0096a2e38
fffffff0096a3194: mov x30, x0
fffffff0096a3198: adrp x0, 0xfffffff0077b4000
fffffff0096a319c: add x0, x0, #0x4d3
fffffff0096a31a0: bl 0xfffffff0096a3770
fffffff0096a31a4: bti c
fffffff0096a31a8: pacibsp
fffffff0096a31ac: sub sp, sp, #0x30
fffffff0096a31b0: stp x29, x30, [sp, #32]
fffffff0096a31b4: add x29, sp, #0x20
fffffff0096a31b8: ldr x8, [x0, #3120]
fffffff0096a31bc: mov w9, #0xfaa
fffffff0096a31c0: mov x0, x30
fffffff0096a31c4: bl 0xfffffff0096a2e38
fffffff0096a31c8: mov x30, x0
fffffff0096a31cc: adrp x0, 0xfffffff0077b4000
fffffff0096a31d0: add x0, x0, #0x526
fffffff0096a31d4: bl 0xfffffff0096a3770
fffffff0096a31d8: bti c
fffffff0096a31dc: pacibsp
fffffff0096a31e0: sub sp, sp, #0x30
fffffff0096a31e4: stp x29, x30, [sp, #32]
fffffff0096a31e8: add x29, sp, #0x20
fffffff0096a31ec: ldr x8, [x0, #3120]
fffffff0096a31f0: mov w9, #0xe4a
fffffff0096a31f4: adrp x10, 0xfffffff0077b3000
fffffff0096a31f8: add x10, x10, #0x61
fffffff0096a31fc: adrp x11, 0xfffffff0077b4000
fffffff0096a3200: add x11, x11, #0x391
fffffff0096a3204: bl 0xfffffff0096a2dfc
fffffff0096a3208: bti c
fffffff0096a320c: pacibsp
fffffff0096a3210: sub sp, sp, #0x30
fffffff0096a3214: stp x29, x30, [sp, #32]
fffffff0096a3218: add x29, sp, #0x20
fffffff0096a321c: ldr x8, [x0, #3120]
fffffff0096a3220: mov w9, #0xe2d
fffffff0096a3224: adrp x10, 0xfffffff0077b3000
fffffff0096a3228: add x10, x10, #0x61
fffffff0096a322c: adrp x11, 0xfffffff0077b4000
fffffff0096a3230: add x11, x11, #0x366
fffffff0096a3234: bl 0xfffffff0096a2dfc
fffffff0096a3238: bti c
fffffff0096a323c: pacibsp
fffffff0096a3240: sub sp, sp, #0x30
fffffff0096a3244: stp x29, x30, [sp, #32]
fffffff0096a3248: add x29, sp, #0x20
fffffff0096a324c: ldr x8, [x0, #3120]
fffffff0096a3250: mov w9, #0x12b2
fffffff0096a3254: mov x0, x30
fffffff0096a3258: bl 0xfffffff0096a2e38
fffffff0096a325c: mov x30, x0
fffffff0096a3260: adrp x0, 0xfffffff0077b5000
fffffff0096a3264: add x0, x0, #0x2a5
fffffff0096a3268: bl 0xfffffff0096a3770
fffffff0096a326c: bti c
fffffff0096a3270: pacibsp
fffffff0096a3274: sub sp, sp, #0x30
fffffff0096a3278: stp x29, x30, [sp, #32]
fffffff0096a327c: add x29, sp, #0x20
fffffff0096a3280: ldr x8, [x0, #3120]
fffffff0096a3284: mov w9, #0x14ec
fffffff0096a3288: adrp x10, 0xfffffff0077b3000
fffffff0096a328c: add x10, x10, #0x61
fffffff0096a3290: adrp x11, 0xfffffff0077b5000
fffffff0096a3294: add x11, x11, #0x4c3
fffffff0096a3298: bl 0xfffffff0096a2dfc
fffffff0096a329c: bti c
fffffff0096a32a0: pacibsp
fffffff0096a32a4: sub sp, sp, #0x30
fffffff0096a32a8: stp x29, x30, [sp, #32]
fffffff0096a32ac: add x29, sp, #0x20
fffffff0096a32b0: ldr x8, [x0, #3120]
fffffff0096a32b4: mov w9, #0x16c
fffffff0096a32b8: mov x0, x30
fffffff0096a32bc: bl 0xfffffff0096a2e38
fffffff0096a32c0: mov x30, x0
fffffff0096a32c4: adrp x0, 0xfffffff0077b3000
fffffff0096a32c8: add x0, x0, #0x11c
fffffff0096a32cc: bl 0xfffffff0096a3770
fffffff0096a32d0: bti c
fffffff0096a32d4: pacibsp
fffffff0096a32d8: sub sp, sp, #0x30
fffffff0096a32dc: stp x29, x30, [sp, #32]
fffffff0096a32e0: add x29, sp, #0x20
fffffff0096a32e4: ldr x8, [x0, #3120]
fffffff0096a32e8: mov w9, #0x373
fffffff0096a32ec: adrp x10, 0xfffffff0077b3000
fffffff0096a32f0: add x10, x10, #0x61
fffffff0096a32f4: stp x10, x9, [sp, #16]
fffffff0096a32f8: stp x8, x0, [sp]
fffffff0096a32fc: adrp x0, 0xfffffff0077b3000
fffffff0096a3300: add x0, x0, #0x24b
fffffff0096a3304: bl 0xfffffff0096a3770
fffffff0096a3308: bti c
fffffff0096a330c: pacibsp
fffffff0096a3310: sub sp, sp, #0x50
fffffff0096a3314: stp x20, x19, [sp, #48]
fffffff0096a3318: stp x29, x30, [sp, #64]
fffffff0096a331c: add x29, sp, #0x40
fffffff0096a3320: mov x19, x2
fffffff0096a3324: ldr x20, [x0, #3120]
fffffff0096a3328: ldr x16, [x0]
fffffff0096a332c: autda x16, x1
fffffff0096a3330: mov x17, #0x570
fffffff0096a3334: add x16, x16, x17
fffffff0096a3338: ldr x8, [x16]
fffffff0096a333c: mov x1, x2
fffffff0096a3340: movk x16, #0x15fd, lsl #48
fffffff0096a3344: blraa x8, x16
fffffff0096a3348: mov x1, x30
fffffff0096a334c: bl 0xfffffff0096a2e1c
fffffff0096a3350: mov x30, x1
fffffff0096a3354: mov w9, #0x397
fffffff0096a3358: bl 0xfffffff0096a2db0
fffffff0096a335c: bti c
fffffff0096a3360: pacibsp
fffffff0096a3364: sub sp, sp, #0x50
fffffff0096a3368: stp x20, x19, [sp, #48]
fffffff0096a336c: stp x29, x30, [sp, #64]
fffffff0096a3370: add x29, sp, #0x40
fffffff0096a3374: mov x19, x2
fffffff0096a3378: ldr x20, [x0, #3120]
fffffff0096a337c: ldr x16, [x0]
fffffff0096a3380: autda x16, x1
fffffff0096a3384: mov x17, #0x570
fffffff0096a3388: add x16, x16, x17
fffffff0096a338c: ldr x8, [x16]
fffffff0096a3390: mov x1, x2
fffffff0096a3394: movk x16, #0x15fd, lsl #48
fffffff0096a3398: blraa x8, x16
fffffff0096a339c: mov x1, x30
fffffff0096a33a0: bl 0xfffffff0096a2e1c
fffffff0096a33a4: mov x30, x1
fffffff0096a33a8: mov w9, #0x3db
fffffff0096a33ac: bl 0xfffffff0096a2db0
fffffff0096a33b0: bti c
fffffff0096a33b4: pacibsp
fffffff0096a33b8: sub sp, sp, #0x50
fffffff0096a33bc: stp x20, x19, [sp, #48]
fffffff0096a33c0: stp x29, x30, [sp, #64]
fffffff0096a33c4: add x29, sp, #0x40
fffffff0096a33c8: mov x19, x2
fffffff0096a33cc: ldr x20, [x0, #3120]
fffffff0096a33d0: ldr x16, [x0]
fffffff0096a33d4: autda x16, x1
fffffff0096a33d8: mov x17, #0x570
fffffff0096a33dc: add x16, x16, x17
fffffff0096a33e0: ldr x8, [x16]
fffffff0096a33e4: mov x1, x2
fffffff0096a33e8: movk x16, #0x15fd, lsl #48
fffffff0096a33ec: blraa x8, x16
fffffff0096a33f0: mov x1, x30
fffffff0096a33f4: bl 0xfffffff0096a2e1c
fffffff0096a33f8: mov x30, x1
fffffff0096a33fc: mov w9, #0x414
fffffff0096a3400: bl 0xfffffff0096a2db0
fffffff0096a3404: bti c
fffffff0096a3408: pacibsp
fffffff0096a340c: sub sp, sp, #0x50
fffffff0096a3410: stp x20, x19, [sp, #48]
fffffff0096a3414: stp x29, x30, [sp, #64]
fffffff0096a3418: add x29, sp, #0x40
fffffff0096a341c: mov x19, x2
fffffff0096a3420: ldr x20, [x0, #3120]
fffffff0096a3424: ldr x16, [x0]
fffffff0096a3428: autda x16, x1
fffffff0096a342c: mov x17, #0x570
fffffff0096a3430: add x16, x16, x17
fffffff0096a3434: ldr x8, [x16]
fffffff0096a3438: mov x1, x2
fffffff0096a343c: movk x16, #0x15fd, lsl #48
fffffff0096a3440: blraa x8, x16
fffffff0096a3444: mov x1, x30
fffffff0096a3448: bl 0xfffffff0096a2e1c
fffffff0096a344c: mov x30, x1
fffffff0096a3450: mov w9, #0x46f
fffffff0096a3454: bl 0xfffffff0096a2db0
fffffff0096a3458: bti c
fffffff0096a345c: pacibsp
fffffff0096a3460: sub sp, sp, #0x50
fffffff0096a3464: stp x20, x19, [sp, #48]
fffffff0096a3468: stp x29, x30, [sp, #64]
fffffff0096a346c: add x29, sp, #0x40
fffffff0096a3470: mov x19, x2
fffffff0096a3474: ldr x20, [x0, #3120]
fffffff0096a3478: ldr x16, [x0]
fffffff0096a347c: autda x16, x1
fffffff0096a3480: mov x17, #0x570
fffffff0096a3484: add x16, x16, x17
fffffff0096a3488: ldr x8, [x16]
fffffff0096a348c: mov x1, x2
fffffff0096a3490: movk x16, #0x15fd, lsl #48
fffffff0096a3494: blraa x8, x16
fffffff0096a3498: mov x1, x30
fffffff0096a349c: bl 0xfffffff0096a2e1c
fffffff0096a34a0: mov x30, x1
fffffff0096a34a4: mov w9, #0x49c
fffffff0096a34a8: bl 0xfffffff0096a2db0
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
fffffff0096a34f4: adrp x8, 0xfffffff0077b3000
fffffff0096a34f8: add x8, x8, #0x61
fffffff0096a34fc: stp x0, x8, [sp, #16]
fffffff0096a3500: stp x20, x19, [sp]
fffffff0096a3504: adrp x0, 0xfffffff0077b4000
fffffff0096a3508: add x0, x0, #0x16e
fffffff0096a350c: bl 0xfffffff0096a3770
fffffff0096a3510: adrp x17, 0xfffffff008099000
fffffff0096a3514: add x17, x17, #0x468
fffffff0096a3518: ldr x16, [x17]
fffffff0096a351c: braa x16, x17
fffffff0096a3520: adrp x17, 0xfffffff008099000
fffffff0096a3524: add x17, x17, #0x470
fffffff0096a3528: ldr x16, [x17]
fffffff0096a352c: braa x16, x17
fffffff0096a3530: adrp x17, 0xfffffff008099000
fffffff0096a3534: add x17, x17, #0x478
fffffff0096a3538: ldr x16, [x17]
fffffff0096a353c: braa x16, x17
fffffff0096a3540: adrp x17, 0xfffffff008099000
fffffff0096a3544: add x17, x17, #0x480
fffffff0096a3548: ldr x16, [x17]
fffffff0096a354c: braa x16, x17
fffffff0096a3550: adrp x17, 0xfffffff008099000
fffffff0096a3554: add x17, x17, #0x488
fffffff0096a3558: ldr x16, [x17]
fffffff0096a355c: braa x16, x17
fffffff0096a3560: adrp x17, 0xfffffff008099000
fffffff0096a3564: add x17, x17, #0x490
fffffff0096a3568: ldr x16, [x17]
fffffff0096a356c: braa x16, x17
fffffff0096a3570: adrp x17, 0xfffffff008099000
fffffff0096a3574: add x17, x17, #0x498
fffffff0096a3578: ldr x16, [x17]
fffffff0096a357c: braa x16, x17
fffffff0096a3580: adrp x17, 0xfffffff008099000
fffffff0096a3584: add x17, x17, #0x4a0
fffffff0096a3588: ldr x16, [x17]
fffffff0096a358c: braa x16, x17
fffffff0096a3590: adrp x17, 0xfffffff008099000
fffffff0096a3594: add x17, x17, #0x4a8
fffffff0096a3598: ldr x16, [x17]
fffffff0096a359c: braa x16, x17
fffffff0096a35a0: adrp x17, 0xfffffff008099000
fffffff0096a35a4: add x17, x17, #0x4b0
fffffff0096a35a8: ldr x16, [x17]
fffffff0096a35ac: braa x16, x17
fffffff0096a35b0: adrp x17, 0xfffffff008099000
fffffff0096a35b4: add x17, x17, #0x4b8
fffffff0096a35b8: ldr x16, [x17]
fffffff0096a35bc: braa x16, x17
fffffff0096a35c0: adrp x17, 0xfffffff008099000
fffffff0096a35c4: add x17, x17, #0x4c0
fffffff0096a35c8: ldr x16, [x17]
fffffff0096a35cc: braa x16, x17
fffffff0096a35d0: adrp x17, 0xfffffff008099000
fffffff0096a35d4: add x17, x17, #0x4c8
fffffff0096a35d8: ldr x16, [x17]
fffffff0096a35dc: braa x16, x17
fffffff0096a35e0: adrp x17, 0xfffffff008099000
fffffff0096a35e4: add x17, x17, #0x4d0
fffffff0096a35e8: ldr x16, [x17]
fffffff0096a35ec: braa x16, x17
fffffff0096a35f0: adrp x17, 0xfffffff008099000
fffffff0096a35f4: add x17, x17, #0x4d8
fffffff0096a35f8: ldr x16, [x17]
fffffff0096a35fc: braa x16, x17
fffffff0096a3600: adrp x17, 0xfffffff008099000
fffffff0096a3604: add x17, x17, #0x4e0
fffffff0096a3608: ldr x16, [x17]
fffffff0096a360c: braa x16, x17
fffffff0096a3610: adrp x17, 0xfffffff008099000
fffffff0096a3614: add x17, x17, #0x4e8
fffffff0096a3618: ldr x16, [x17]
fffffff0096a361c: braa x16, x17
fffffff0096a3620: adrp x17, 0xfffffff008099000
fffffff0096a3624: add x17, x17, #0x4f0
fffffff0096a3628: ldr x16, [x17]
fffffff0096a362c: braa x16, x17
fffffff0096a3630: adrp x17, 0xfffffff008099000
fffffff0096a3634: add x17, x17, #0x4f8
fffffff0096a3638: ldr x16, [x17]
fffffff0096a363c: braa x16, x17
fffffff0096a3640: adrp x17, 0xfffffff008099000
fffffff0096a3644: add x17, x17, #0x500
fffffff0096a3648: ldr x16, [x17]
fffffff0096a364c: braa x16, x17
fffffff0096a3650: adrp x17, 0xfffffff008099000
fffffff0096a3654: add x17, x17, #0x508
fffffff0096a3658: ldr x16, [x17]
fffffff0096a365c: braa x16, x17
fffffff0096a3660: adrp x17, 0xfffffff008099000
fffffff0096a3664: add x17, x17, #0x510
fffffff0096a3668: ldr x16, [x17]
fffffff0096a366c: braa x16, x17
fffffff0096a3670: adrp x17, 0xfffffff008099000
fffffff0096a3674: add x17, x17, #0x518
fffffff0096a3678: ldr x16, [x17]
fffffff0096a367c: braa x16, x17
fffffff0096a3680: adrp x17, 0xfffffff008099000
fffffff0096a3684: add x17, x17, #0x520
fffffff0096a3688: ldr x16, [x17]
fffffff0096a368c: braa x16, x17
fffffff0096a3690: adrp x17, 0xfffffff008099000
fffffff0096a3694: add x17, x17, #0x528
fffffff0096a3698: ldr x16, [x17]
fffffff0096a369c: braa x16, x17
fffffff0096a36a0: adrp x17, 0xfffffff008099000
fffffff0096a36a4: add x17, x17, #0x530
fffffff0096a36a8: ldr x16, [x17]
fffffff0096a36ac: braa x16, x17
fffffff0096a36b0: adrp x17, 0xfffffff008099000
fffffff0096a36b4: add x17, x17, #0x538
fffffff0096a36b8: ldr x16, [x17]
fffffff0096a36bc: braa x16, x17
fffffff0096a36c0: adrp x17, 0xfffffff008099000
fffffff0096a36c4: add x17, x17, #0x540
fffffff0096a36c8: ldr x16, [x17]
fffffff0096a36cc: braa x16, x17
fffffff0096a36d0: adrp x17, 0xfffffff008099000
fffffff0096a36d4: add x17, x17, #0x548
fffffff0096a36d8: ldr x16, [x17]
fffffff0096a36dc: braa x16, x17
fffffff0096a36e0: adrp x17, 0xfffffff008099000
fffffff0096a36e4: add x17, x17, #0x550
fffffff0096a36e8: ldr x16, [x17]
fffffff0096a36ec: braa x16, x17
fffffff0096a36f0: adrp x17, 0xfffffff008099000
fffffff0096a36f4: add x17, x17, #0x558
fffffff0096a36f8: ldr x16, [x17]
fffffff0096a36fc: braa x16, x17
fffffff0096a3700: adrp x17, 0xfffffff008099000
fffffff0096a3704: add x17, x17, #0x560
fffffff0096a3708: ldr x16, [x17]
fffffff0096a370c: braa x16, x17
fffffff0096a3710: adrp x17, 0xfffffff008099000
fffffff0096a3714: add x17, x17, #0x568
fffffff0096a3718: ldr x16, [x17]
fffffff0096a371c: braa x16, x17
fffffff0096a3720: adrp x17, 0xfffffff008099000
fffffff0096a3724: add x17, x17, #0x570
fffffff0096a3728: ldr x16, [x17]
fffffff0096a372c: braa x16, x17
fffffff0096a3730: adrp x17, 0xfffffff008099000
fffffff0096a3734: add x17, x17, #0x578
fffffff0096a3738: ldr x16, [x17]
fffffff0096a373c: braa x16, x17
fffffff0096a3740: adrp x17, 0xfffffff008099000
fffffff0096a3744: add x17, x17, #0x580
fffffff0096a3748: ldr x16, [x17]
fffffff0096a374c: braa x16, x17
fffffff0096a3750: adrp x17, 0xfffffff008099000
fffffff0096a3754: add x17, x17, #0x588
fffffff0096a3758: ldr x16, [x17]
fffffff0096a375c: braa x16, x17
fffffff0096a3760: adrp x17, 0xfffffff008099000
fffffff0096a3764: add x17, x17, #0x590
fffffff0096a3768: ldr x16, [x17]
fffffff0096a376c: braa x16, x17
fffffff0096a3770: adrp x17, 0xfffffff008099000
fffffff0096a3774: add x17, x17, #0x598
fffffff0096a3778: ldr x16, [x17]
fffffff0096a377c: braa x16, x17
fffffff0096a3780: adrp x17, 0xfffffff008099000
fffffff0096a3784: add x17, x17, #0x5a0
fffffff0096a3788: ldr x16, [x17]
fffffff0096a378c: braa x16, x17
fffffff0096a3790: adrp x17, 0xfffffff008099000
fffffff0096a3794: add x17, x17, #0x5a8
fffffff0096a3798: ldr x16, [x17]
fffffff0096a379c: braa x16, x17
fffffff0096a37a0: adrp x17, 0xfffffff008099000
fffffff0096a37a4: add x17, x17, #0x5b0
fffffff0096a37a8: ldr x16, [x17]
fffffff0096a37ac: braa x16, x17
fffffff0096a37b0: adrp x17, 0xfffffff008099000
fffffff0096a37b4: add x17, x17, #0x5b8
fffffff0096a37b8: ldr x16, [x17]
fffffff0096a37bc: braa x16, x17
fffffff0096a37c0: adrp x17, 0xfffffff008099000
fffffff0096a37c4: add x17, x17, #0x5c0
fffffff0096a37c8: ldr x16, [x17]
fffffff0096a37cc: braa x16, x17
fffffff0096a37d0: adrp x17, 0xfffffff008099000
fffffff0096a37d4: add x17, x17, #0x5c8
fffffff0096a37d8: ldr x16, [x17]
fffffff0096a37dc: braa x16, x17
fffffff0096a37e0: adrp x17, 0xfffffff008099000
fffffff0096a37e4: add x17, x17, #0x5d0
fffffff0096a37e8: ldr x16, [x17]
fffffff0096a37ec: braa x16, x17
fffffff0096a37f0: adrp x17, 0xfffffff008099000
fffffff0096a37f4: add x17, x17, #0x5d8
fffffff0096a37f8: ldr x16, [x17]
fffffff0096a37fc: braa x16, x17
fffffff0096a3800: adrp x17, 0xfffffff008099000
fffffff0096a3804: add x17, x17, #0x5e0
fffffff0096a3808: ldr x16, [x17]
fffffff0096a380c: braa x16, x17
fffffff0096a3810: adrp x17, 0xfffffff008099000
fffffff0096a3814: add x17, x17, #0x5e8
fffffff0096a3818: ldr x16, [x17]
fffffff0096a381c: braa x16, x17
fffffff0096a3820: adrp x17, 0xfffffff008099000
fffffff0096a3824: add x17, x17, #0x5f0
fffffff0096a3828: ldr x16, [x17]
fffffff0096a382c: braa x16, x17
fffffff0096a3830: bti c
fffffff0096a3834: pacibsp
fffffff0096a3838: stp x29, x30, [sp, #-16]!
fffffff0096a383c: mov x29, sp
fffffff0096a3840: adrp x1, 0xfffffff0077b5000
fffffff0096a3844: add x1, x1, #0xcd8
fffffff0096a3848: adrp x2, 0xfffffff00809c000
fffffff0096a384c: ldr x2, [x2, #1056]
fffffff0096a3850: mov w3, #0x120
fffffff0096a3854: bl 0xfffffff0096af738
fffffff0096a3858: adrp x16, 0xfffffff008099000
fffffff0096a385c: add x16, x16, #0xc78
fffffff0096a3860: add x16, x16, #0x10
fffffff0096a3864: mov x17, x0
fffffff0096a3868: movk x17, #0xcda1, lsl #48
fffffff0096a386c: pacda x16, x17
fffffff0096a3870: str x16, [x0]
fffffff0096a3874: ldp x29, x30, [sp], #16
fffffff0096a3878: retab
fffffff0096a387c: bti c
fffffff0096a3880: b 0xfffffff0096af748
fffffff0096a3884: bti c
fffffff0096a3888: pacibsp
fffffff0096a388c: stp x29, x30, [sp, #-16]!
fffffff0096a3890: mov x29, sp
fffffff0096a3894: bl 0xfffffff0096af6a8
fffffff0096a3898: adrp x16, 0xfffffff008099000
fffffff0096a389c: add x16, x16, #0x678
fffffff0096a38a0: add x16, x16, #0x10
fffffff0096a38a4: mov x17, x0
fffffff0096a38a8: movk x17, #0xcda1, lsl #48
fffffff0096a38ac: pacda x16, x17
fffffff0096a38b0: str x16, [x0]
fffffff0096a38b4: ldp x29, x30, [sp], #16
fffffff0096a38b8: retab
fffffff0096a38bc: bti c
fffffff0096a38c0: pacibsp
fffffff0096a38c4: stp x29, x30, [sp, #-16]!
fffffff0096a38c8: mov x29, sp
fffffff0096a38cc: bl 0xfffffff0096af6a8
fffffff0096a38d0: adrp x16, 0xfffffff008099000
fffffff0096a38d4: add x16, x16, #0x678
fffffff0096a38d8: add x16, x16, #0x10
fffffff0096a38dc: mov x17, x0
fffffff0096a38e0: movk x17, #0xcda1, lsl #48
fffffff0096a38e4: pacda x16, x17
fffffff0096a38e8: str x16, [x0]
fffffff0096a38ec: ldp x29, x30, [sp], #16
fffffff0096a38f0: retab
fffffff0096a38f4: bti c
fffffff0096a38f8: b 0xfffffff0096af6b8
fffffff0096a38fc: bti c
fffffff0096a3900: b 0xfffffff0096af6b8
fffffff0096a3904: bti c
fffffff0096a3908: pacibsp
fffffff0096a390c: stp x20, x19, [sp, #-32]!
fffffff0096a3910: stp x29, x30, [sp, #16]
fffffff0096a3914: add x29, sp, #0x10
fffffff0096a3918: mov x19, x0
fffffff0096a391c: bl 0xfffffff0096af6b8
fffffff0096a3920: adrp x0, 0xfffffff00809b000
fffffff0096a3924: add x0, x0, #0xfc0
fffffff0096a3928: mov x1, x19
fffffff0096a392c: mov w2, #0x120
fffffff0096a3930: ldp x29, x30, [sp, #16]
fffffff0096a3934: ldp x20, x19, [sp], #32
fffffff0096a3938: autibsp
fffffff0096a393c: eor x16, x30, x30, lsl #1
fffffff0096a3940: tbz x16, #62, 0xfffffff0096a3948
fffffff0096a3944: brk #0xc471
fffffff0096a3948: b 0xfffffff0096af668
fffffff0096a394c: bti c
fffffff0096a3950: mov x2, x1
fffffff0096a3954: mov x1, x0
fffffff0096a3958: adrp x0, 0xfffffff00809b000
fffffff0096a395c: add x0, x0, #0xfc0
fffffff0096a3960: b 0xfffffff0096af668
fffffff0096a3964: bti c
fffffff0096a3968: adrp x0, 0xfffffff00b46b000
fffffff0096a396c: add x0, x0, #0x260
fffffff0096a3970: ret
fffffff0096a3974: bti c
fffffff0096a3978: pacibsp
fffffff0096a397c: stp x29, x30, [sp, #-16]!
fffffff0096a3980: mov x29, sp
fffffff0096a3984: adrp x1, 0xfffffff0077b5000
fffffff0096a3988: add x1, x1, #0xcd8
fffffff0096a398c: adrp x2, 0xfffffff00809c000
fffffff0096a3990: ldr x2, [x2, #1056]
fffffff0096a3994: mov w3, #0x120
fffffff0096a3998: bl 0xfffffff0096af738
fffffff0096a399c: adrp x16, 0xfffffff008099000
fffffff0096a39a0: add x16, x16, #0xc78
fffffff0096a39a4: add x16, x16, #0x10
fffffff0096a39a8: mov x17, x0
fffffff0096a39ac: movk x17, #0xcda1, lsl #48
fffffff0096a39b0: pacda x16, x17
fffffff0096a39b4: str x16, [x0]
fffffff0096a39b8: ldp x29, x30, [sp], #16
fffffff0096a39bc: retab
fffffff0096a39c0: bti c
fffffff0096a39c4: pacibsp
fffffff0096a39c8: stp x20, x19, [sp, #-32]!
fffffff0096a39cc: stp x29, x30, [sp, #16]
fffffff0096a39d0: add x29, sp, #0x10
fffffff0096a39d4: adrp x0, 0xfffffff00809b000
fffffff0096a39d8: add x0, x0, #0xfc0
fffffff0096a39dc: mov w1, #0x120
fffffff0096a39e0: bl 0xfffffff0096af678
fffffff0096a39e4: mov x19, x0
fffffff0096a39e8: adrp x20, 0xfffffff00b46b000
fffffff0096a39ec: add x20, x20, #0x260
fffffff0096a39f0: mov x1, x20
fffffff0096a39f4: bl 0xfffffff0096af6a8
fffffff0096a39f8: adrp x16, 0xfffffff008099000
fffffff0096a39fc: add x16, x16, #0x678
fffffff0096a3a00: add x16, x16, #0x10
fffffff0096a3a04: mov x17, x0
fffffff0096a3a08: movk x17, #0xcda1, lsl #48
fffffff0096a3a0c: pacda x16, x17
fffffff0096a3a10: str x16, [x0]
fffffff0096a3a14: mov x0, x20
fffffff0096a3a18: bl 0xfffffff0096af928
fffffff0096a3a1c: mov x0, x19
fffffff0096a3a20: ldp x29, x30, [sp, #16]
fffffff0096a3a24: ldp x20, x19, [sp], #32
fffffff0096a3a28: retab
fffffff0096a3a2c: bti c
fffffff0096a3a30: mov x1, x0
fffffff0096a3a34: adrp x0, 0xfffffff00809b000
fffffff0096a3a38: add x0, x0, #0xfc0
fffffff0096a3a3c: b 0xfffffff0096af678
fffffff0096a3a40: bti c
fffffff0096a3a44: pacibsp
fffffff0096a3a48: stp x20, x19, [sp, #-32]!
fffffff0096a3a4c: stp x29, x30, [sp, #16]
fffffff0096a3a50: add x29, sp, #0x10
fffffff0096a3a54: mov x19, x0
fffffff0096a3a58: adrp x20, 0xfffffff00b46b000
fffffff0096a3a5c: add x20, x20, #0x260
fffffff0096a3a60: mov x1, x20
fffffff0096a3a64: bl 0xfffffff0096af6a8
fffffff0096a3a68: adrp x16, 0xfffffff008099000
fffffff0096a3a6c: add x16, x16, #0x678
fffffff0096a3a70: add x16, x16, #0x10
fffffff0096a3a74: mov x17, x0
fffffff0096a3a78: movk x17, #0xcda1, lsl #48
fffffff0096a3a7c: pacda x16, x17
fffffff0096a3a80: str x16, [x0]
fffffff0096a3a84: mov x0, x20
fffffff0096a3a88: bl 0xfffffff0096af928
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
fffffff0096a3ab4: adrp x20, 0xfffffff00b46b000
fffffff0096a3ab8: add x20, x20, #0x260
fffffff0096a3abc: mov x1, x20
fffffff0096a3ac0: bl 0xfffffff0096af6a8
fffffff0096a3ac4: adrp x16, 0xfffffff008099000
fffffff0096a3ac8: add x16, x16, #0x678
fffffff0096a3acc: add x16, x16, #0x10
fffffff0096a3ad0: mov x17, x0
fffffff0096a3ad4: movk x17, #0xcda1, lsl #48
fffffff0096a3ad8: pacda x16, x17
fffffff0096a3adc: str x16, [x0]
fffffff0096a3ae0: mov x0, x20
fffffff0096a3ae4: bl 0xfffffff0096af928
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
fffffff0096a3b1c: adrp x8, 0xfffffff00809c000
fffffff0096a3b20: ldr x8, [x8, #1096]
fffffff0096a3b24: add x9, x8, #0x2c0
fffffff0096a3b28: ldr x8, [x8, #704]
fffffff0096a3b2c: mov x17, x9
fffffff0096a3b30: movk x17, #0x3c68, lsl #48
fffffff0096a3b34: blraa x8, x17
fffffff0096a3b38: cbz w0, 0xfffffff0096a3f90
fffffff0096a3b3c: ldr x16, [x20]
fffffff0096a3b40: mov x17, x20
fffffff0096a3b44: movk x17, #0xcda1, lsl #48
fffffff0096a3b48: autda x16, x17
fffffff0096a3b4c: mov x17, #0x118
fffffff0096a3b50: add x16, x16, x17
fffffff0096a3b54: ldr x8, [x16]
fffffff0096a3b58: adrp x1, 0xfffffff0077b5000
fffffff0096a3b5c: add x1, x1, #0xd18
fffffff0096a3b60: mov x0, x20
fffffff0096a3b64: movk x16, #0x37a5, lsl #48
fffffff0096a3b68: blraa x8, x16
fffffff0096a3b6c: adrp x8, 0xfffffff00809c000
fffffff0096a3b70: ldr x8, [x8, #1080]
fffffff0096a3b74: ldr x1, [x8]
fffffff0096a3b78: bl 0xfffffff0096af7a8
fffffff0096a3b7c: cbz x0, 0xfffffff0096a3ba8
fffffff0096a3b80: ldr x16, [x0]
fffffff0096a3b84: mov x17, x0
fffffff0096a3b88: movk x17, #0xcda1, lsl #48
fffffff0096a3b8c: autda x16, x17
fffffff0096a3b90: ldr x8, [x16, #216]!
fffffff0096a3b94: movk x16, #0xd240, lsl #48
fffffff0096a3b98: blraa x8, x16
fffffff0096a3b9c: ldr w8, [x0]
fffffff0096a3ba0: str w8, [x19, #232]
fffffff0096a3ba4: b 0xfffffff0096a3bac
fffffff0096a3ba8: ldr w8, [x19, #232]
fffffff0096a3bac: mov w9, #0x41000000
fffffff0096a3bb0: add w9, w9, w8, lsl #20
fffffff0096a3bb4: asr w9, w9, #24
fffffff0096a3bb8: mov w10, #0x30
fffffff0096a3bbc: bfxil w10, w8, #0, #4
fffffff0096a3bc0: stp x9, x10, [sp]
fffffff0096a3bc4: adrp x0, 0xfffffff0077b5000
fffffff0096a3bc8: add x0, x0, #0xd26
fffffff0096a3bcc: bl 0xfffffff0096af998
fffffff0096a3bd0: bl 0xfffffff0096af8c8
fffffff0096a3bd4: ldr x16, [x0]
fffffff0096a3bd8: mov x17, x0
fffffff0096a3bdc: movk x17, #0xcda1, lsl #48
fffffff0096a3be0: autda x16, x17
fffffff0096a3be4: ldr x8, [x16, #224]!
fffffff0096a3be8: adrp x1, 0xfffffff0077b5000
fffffff0096a3bec: add x1, x1, #0xd4e
fffffff0096a3bf0: mov w2, #0x7
fffffff0096a3bf4: mov w3, #0x20
fffffff0096a3bf8: movk x16, #0x13f6, lsl #48
fffffff0096a3bfc: blraa x8, x16
fffffff0096a3c00: mov x17, x19
fffffff0096a3c04: ldr x16, [x19]
fffffff0096a3c08: movk x17, #0xcda1, lsl #48
fffffff0096a3c0c: autda x16, x17
fffffff0096a3c10: mov x17, x16
fffffff0096a3c14: xpacd x17
fffffff0096a3c18: cmp x16, x17
fffffff0096a3c1c: b.eq 0xfffffff0096a3c24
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
fffffff0096a3c48: cbnz x0, 0xfffffff0096a3c58
fffffff0096a3c4c: adrp x0, 0xfffffff0077b5000
fffffff0096a3c50: add x0, x0, #0xd62
fffffff0096a3c54: bl 0xfffffff0096af998
fffffff0096a3c58: adrp x16, 0xfffffff0096a3000
fffffff0096a3c5c: add x16, x16, #0xfb0
fffffff0096a3c60: mov x17, #0xbd41
fffffff0096a3c64: pacia x16, x17
fffffff0096a3c68: str x16, [x19, #224]
fffffff0096a3c6c: mov x0, x19
fffffff0096a3c70: mov x1, #0x0
fffffff0096a3c74: bl 0xfffffff0096af778
fffffff0096a3c78: str x0, [x19, #216]
fffffff0096a3c7c: cbz x0, 0xfffffff0096a3f90
fffffff0096a3c80: mov x22, x20
fffffff0096a3c84: movk x22, #0xcda1, lsl #48
fffffff0096a3c88: mov x21, x19
fffffff0096a3c8c: movk x21, #0xcda1, lsl #48
fffffff0096a3c90: ldr x16, [x19]
fffffff0096a3c94: autda x16, x21
fffffff0096a3c98: mov x17, #0x378
fffffff0096a3c9c: add x16, x16, x17
fffffff0096a3ca0: ldr x8, [x16]
fffffff0096a3ca4: mov x0, x19
fffffff0096a3ca8: movk x16, #0x638e, lsl #48
fffffff0096a3cac: blraa x8, x16
fffffff0096a3cb0: ldr x1, [x19, #216]
fffffff0096a3cb4: ldr x16, [x0]
fffffff0096a3cb8: mov x17, x0
fffffff0096a3cbc: movk x17, #0xcda1, lsl #48
fffffff0096a3cc0: autda x16, x17
fffffff0096a3cc4: ldr x8, [x16, #160]!
fffffff0096a3cc8: movk x16, #0x11e8, lsl #48
fffffff0096a3ccc: blraa x8, x16
fffffff0096a3cd0: ldr x0, [x19, #144]
fffffff0096a3cd4: mov x17, x0
fffffff0096a3cd8: ldr x16, [x0]
fffffff0096a3cdc: movk x17, #0xcda1, lsl #48
fffffff0096a3ce0: autda x16, x17
fffffff0096a3ce4: mov x17, x16
fffffff0096a3ce8: xpacd x17
fffffff0096a3cec: cmp x16, x17
fffffff0096a3cf0: b.eq 0xfffffff0096a3cf8
fffffff0096a3cf4: brk #0xc472
fffffff0096a3cf8: add x8, x16, #0x118
fffffff0096a3cfc: ldr x9, [x16, #280]
fffffff0096a3d00: adrp x1, 0xfffffff0077b5000
fffffff0096a3d04: add x1, x1, #0xda5
fffffff0096a3d08: mov x17, x8
fffffff0096a3d0c: movk x17, #0x37a5, lsl #48
fffffff0096a3d10: blraa x9, x17
fffffff0096a3d14: cbz x0, 0xfffffff0096a3d20
fffffff0096a3d18: mov w8, #0x1
fffffff0096a3d1c: strb w8, [x19, #236]
fffffff0096a3d20: ldr x0, [x19, #144]
fffffff0096a3d24: ldr x16, [x0]
fffffff0096a3d28: mov x17, x0
fffffff0096a3d2c: movk x17, #0xcda1, lsl #48
fffffff0096a3d30: autda x16, x17
fffffff0096a3d34: mov x17, #0x118
fffffff0096a3d38: add x16, x16, x17
fffffff0096a3d3c: ldr x8, [x16]
fffffff0096a3d40: adrp x1, 0xfffffff0077b5000
fffffff0096a3d44: add x1, x1, #0xdb3
fffffff0096a3d48: movk x16, #0x37a5, lsl #48
fffffff0096a3d4c: blraa x8, x16
fffffff0096a3d50: cbz x0, 0xfffffff0096a3d5c
fffffff0096a3d54: mov w8, #0x1
fffffff0096a3d58: strb w8, [x19, #237]
fffffff0096a3d5c: ldr x16, [x20]
fffffff0096a3d60: autda x16, x22
fffffff0096a3d64: mov x17, #0x3d0
fffffff0096a3d68: add x16, x16, x17
fffffff0096a3d6c: ldr x8, [x16]
fffffff0096a3d70: mov x0, x20
fffffff0096a3d74: mov w1, #0x0
fffffff0096a3d78: mov w2, #0x0
fffffff0096a3d7c: movk x16, #0xd52d, lsl #48
fffffff0096a3d80: blraa x8, x16
fffffff0096a3d84: str x0, [x19, #256]
fffffff0096a3d88: cbz x0, 0xfffffff0096a3f74
fffffff0096a3d8c: ldr x16, [x0]
fffffff0096a3d90: mov x17, x0
fffffff0096a3d94: movk x17, #0xcda1, lsl #48
fffffff0096a3d98: autda x16, x17
fffffff0096a3d9c: ldr x8, [x16, #120]!
fffffff0096a3da0: movk x16, #0x34f6, lsl #48
fffffff0096a3da4: blraa x8, x16
fffffff0096a3da8: mov x17, x22
fffffff0096a3dac: str x0, [x19, #264]
fffffff0096a3db0: ldr x16, [x20]
fffffff0096a3db4: autda x16, x17
fffffff0096a3db8: mov x17, x16
fffffff0096a3dbc: xpacd x17
fffffff0096a3dc0: cmp x16, x17
fffffff0096a3dc4: b.eq 0xfffffff0096a3dcc
fffffff0096a3dc8: brk #0xc472
fffffff0096a3dcc: add x8, x16, #0x3d0
fffffff0096a3dd0: ldr x9, [x16, #976]
fffffff0096a3dd4: mov x0, x20
fffffff0096a3dd8: mov w1, #0x1
fffffff0096a3ddc: mov w2, #0x0
fffffff0096a3de0: mov x17, x8
fffffff0096a3de4: movk x17, #0xd52d, lsl #48
fffffff0096a3de8: blraa x9, x17
fffffff0096a3dec: str x0, [x19, #272]
fffffff0096a3df0: cbz x0, 0xfffffff0096a3f80
fffffff0096a3df4: ldr x16, [x0]
fffffff0096a3df8: mov x17, x0
fffffff0096a3dfc: movk x17, #0xcda1, lsl #48
fffffff0096a3e00: autda x16, x17
fffffff0096a3e04: ldr x8, [x16, #120]!
fffffff0096a3e08: movk x16, #0x34f6, lsl #48
fffffff0096a3e0c: blraa x8, x16
fffffff0096a3e10: str x0, [x19, #280]
fffffff0096a3e14: ldp x0, x22, [x19, #256]
fffffff0096a3e18: bl 0xfffffff0096af728
fffffff0096a3e1c: stp x22, x0, [sp, #8]
fffffff0096a3e20: str x19, [sp]
fffffff0096a3e24: adrp x0, 0xfffffff0077b5000
fffffff0096a3e28: add x0, x0, #0xe33
fffffff0096a3e2c: bl 0xfffffff0096af998
fffffff0096a3e30: ldp x0, x22, [x19, #272]
fffffff0096a3e34: bl 0xfffffff0096af728
fffffff0096a3e38: stp x22, x0, [sp, #8]
fffffff0096a3e3c: str x19, [sp]
fffffff0096a3e40: adrp x0, 0xfffffff0077b5000
fffffff0096a3e44: add x0, x0, #0xe79
fffffff0096a3e48: bl 0xfffffff0096af998
fffffff0096a3e4c: mov x0, x20
fffffff0096a3e50: mov x1, x19
fffffff0096a3e54: bl 0xfffffff0096af7c8
fffffff0096a3e58: mov x17, x21
fffffff0096a3e5c: ldr x16, [x19]
fffffff0096a3e60: autda x16, x17
fffffff0096a3e64: mov x17, x16
fffffff0096a3e68: xpacd x17
fffffff0096a3e6c: cmp x16, x17
fffffff0096a3e70: b.eq 0xfffffff0096a3e78
fffffff0096a3e74: brk #0xc472
fffffff0096a3e78: add x8, x16, #0x5a8
fffffff0096a3e7c: ldr x9, [x16, #1448]
fffffff0096a3e80: mov x0, x19
fffffff0096a3e84: mov x1, x20
fffffff0096a3e88: mov x17, x8
fffffff0096a3e8c: movk x17, #0xee55, lsl #48
fffffff0096a3e90: blraa x9, x17
fffffff0096a3e94: ldrb w8, [x19, #236]
fffffff0096a3e98: tbnz w8, #0, 0xfffffff0096a3ee4
fffffff0096a3e9c: ldr x0, [x19, #144]
fffffff0096a3ea0: adrp x1, 0xfffffff0077b5000
fffffff0096a3ea4: add x1, x1, #0xebf
fffffff0096a3ea8: bl 0xfffffff0096af7b8
fffffff0096a3eac: mov x3, x19
fffffff0096a3eb0: str x0, [x3, #240]!
fffffff0096a3eb4: cbz x0, 0xfffffff0096a3fa8
fffffff0096a3eb8: ldp x0, x1, [x19, #216]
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
fffffff0096a3ee4: ldrb w8, [x19, #237]
fffffff0096a3ee8: tbnz w8, #0, 0xfffffff0096a3f34
fffffff0096a3eec: ldr x0, [x19, #144]
fffffff0096a3ef0: adrp x1, 0xfffffff0077b5000
fffffff0096a3ef4: add x1, x1, #0xf33
fffffff0096a3ef8: bl 0xfffffff0096af7b8
fffffff0096a3efc: mov x3, x19
fffffff0096a3f00: str x0, [x3, #248]!
fffffff0096a3f04: cbz x0, 0xfffffff0096a3fac
fffffff0096a3f08: ldp x0, x1, [x19, #216]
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
fffffff0096a3f38: bl 0xfffffff0096af838
fffffff0096a3f3c: bl 0xfffffff0096af828
fffffff0096a3f40: str x0, [x19, #184]
fffffff0096a3f44: cbz x0, 0xfffffff0096a3fa4
fffffff0096a3f48: ldr x16, [x19]
fffffff0096a3f4c: autda x16, x21
fffffff0096a3f50: mov x17, #0x2a0
fffffff0096a3f54: add x16, x16, x17
fffffff0096a3f58: ldr x8, [x16]
fffffff0096a3f5c: mov x0, x19
fffffff0096a3f60: mov w1, #0x0
fffffff0096a3f64: movk x16, #0x7d59, lsl #48
fffffff0096a3f68: blraa x8, x16
fffffff0096a3f6c: mov w0, #0x1
fffffff0096a3f70: b 0xfffffff0096a3f90
fffffff0096a3f74: adrp x0, 0xfffffff0077b5000
fffffff0096a3f78: add x0, x0, #0xdc1
fffffff0096a3f7c: b 0xfffffff0096a3f88
fffffff0096a3f80: adrp x0, 0xfffffff0077b5000
fffffff0096a3f84: add x0, x0, #0xdfa
fffffff0096a3f88: bl 0xfffffff0096af998
fffffff0096a3f8c: mov w0, #0x0
fffffff0096a3f90: ldp x29, x30, [sp, #64]
fffffff0096a3f94: ldp x20, x19, [sp, #48]
fffffff0096a3f98: ldp x22, x21, [sp, #32]
fffffff0096a3f9c: add sp, sp, #0x50
fffffff0096a3fa0: retab
fffffff0096a3fa4: bl 0xfffffff0096adf80
fffffff0096a3fa8: bl 0xfffffff0096adf20
fffffff0096a3fac: bl 0xfffffff0096adf50
fffffff0096a3fb0: bti c
fffffff0096a3fb4: pacibsp
fffffff0096a3fb8: stp x20, x19, [sp, #-32]!
fffffff0096a3fbc: stp x29, x30, [sp, #16]
fffffff0096a3fc0: add x29, sp, #0x10
fffffff0096a3fc4: mov x19, x0
fffffff0096a3fc8: cbz x1, 0xfffffff0096a400c
fffffff0096a3fcc: mov x20, x1
fffffff0096a3fd0: ldr x8, [x20]
fffffff0096a3fd4: cbnz x8, 0xfffffff0096a4040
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
fffffff0096a4008: b 0xfffffff0096a3fd0
fffffff0096a400c: cbz x2, 0xfffffff0096a4050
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
fffffff0096a4058: b 0xfffffff0096a4044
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
fffffff0096a4098: adrp x8, 0xfffffff00809c000
fffffff0096a409c: ldr x8, [x8, #1152]
fffffff0096a40a0: ldr x8, [x8]
fffffff0096a40a4: cmp x1, x8
fffffff0096a40a8: b.eq 0xfffffff0096a40c8
fffffff0096a40ac: adrp x8, 0xfffffff00809c000
fffffff0096a40b0: ldr x8, [x8, #1168]
fffffff0096a40b4: ldr x8, [x8]
fffffff0096a40b8: cmp x8, x25
fffffff0096a40bc: b.ne 0xfffffff0096a4120
fffffff0096a40c0: mov w0, #0x0
fffffff0096a40c4: b 0xfffffff0096a4184
fffffff0096a40c8: adrp x8, 0xfffffff00809c000
fffffff0096a40cc: ldr x8, [x8, #1080]
fffffff0096a40d0: ldr x1, [x8]
fffffff0096a40d4: mov x0, x20
fffffff0096a40d8: bl 0xfffffff0096af7a8
fffffff0096a40dc: cbz x0, 0xfffffff0096a417c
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
fffffff0096a410c: b.ne 0xfffffff0096a4120
fffffff0096a4110: mov w0, #0x0
fffffff0096a4114: ldr x8, [x24, #184]
fffffff0096a4118: str x8, [x19]
fffffff0096a411c: b 0xfffffff0096a4184
fffffff0096a4120: adrp x8, 0xfffffff00809c000
fffffff0096a4124: ldr x8, [x8, #1096]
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
fffffff0096a41ac: adrp x8, 0xfffffff00809c000
fffffff0096a41b0: ldr x8, [x8, #1096]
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
fffffff0096a4208: cbnz x0, 0xfffffff0096a423c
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
fffffff0096a42d0: cbnz x0, 0xfffffff0096a4304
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
fffffff0096a4358: b 0xfffffff0096af748
fffffff0096a435c: bti c
fffffff0096a4360: pacibsp
fffffff0096a4364: stp x29, x30, [sp, #-16]!
fffffff0096a4368: mov x29, sp
fffffff0096a436c: adrp x0, 0xfffffff00b46b000
fffffff0096a4370: add x0, x0, #0x260
fffffff0096a4374: adrp x1, 0xfffffff0077b5000
fffffff0096a4378: add x1, x1, #0xcd8
fffffff0096a437c: adrp x2, 0xfffffff00809c000
fffffff0096a4380: ldr x2, [x2, #1056]
fffffff0096a4384: mov w3, #0x120
