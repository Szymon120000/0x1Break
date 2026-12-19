fffffff009697da0: bti	c
fffffff009697da4: pacibsp
fffffff009697da8: sub	sp, sp, #0xb0
fffffff009697dac: stp	x28, x27, [sp, #80]
fffffff009697db0: stp	x26, x25, [sp, #96]
fffffff009697db4: stp	x24, x23, [sp, #112]
fffffff009697db8: stp	x22, x21, [sp, #128]
fffffff009697dbc: stp	x20, x19, [sp, #144]
fffffff009697dc0: stp	x29, x30, [sp, #160]
fffffff009697dc4: add	x29, sp, #0xa0
fffffff009697dc8: mov	x20, x1
fffffff009697dcc: mov	x19, x0
fffffff009697dd0: strb	w2, [sp, #79]
fffffff009697dd4: mov	w1, #0x1                   	// #1
fffffff009697dd8: bl	0xfffffff0096a3690                                    ; @0xfffffff0096a3690
fffffff009697ddc: tbz	w0, #0, 0xfffffff00969812c
fffffff009697de0: ldrb	w8, [x19, #3168]
fffffff009697de4: tbz	w8, #0, 0xfffffff009698138
fffffff009697de8: ldrb	w8, [x19, #3180]
fffffff009697dec: tbz	w8, #0, 0xfffffff009697df8
fffffff009697df0: ldrb	w8, [x19, #3175]
fffffff009697df4: tbnz	w8, #0, 0xfffffff009698144
fffffff009697df8: cbz	w20, 0xfffffff009697e58
fffffff009697dfc: ldr	x0, [x19, #3152]
fffffff009697e00: ldrb	w8, [x0, #2810]
fffffff009697e04: tbz	w8, #0, 0xfffffff009697ff0
fffffff009697e08: mov	w1, #0x811c                	// #33052
fffffff009697e0c: mov	x2, #0x0                   	// #0
fffffff009697e10: mov	x3, #0x0                   	// #0
fffffff009697e14: mov	x4, #0x0                   	// #0
fffffff009697e18: mov	x5, #0x0                   	// #0
fffffff009697e1c: bl	0xfffffff0096a3790                                    ; @0xfffffff0096a3790
fffffff009697e20: cbnz	w0, 0xfffffff00969818c
fffffff009697e24: bl	0xfffffff0096a3760                                    ; @0xfffffff0096a3760
fffffff009697e28: ldr	x8, [x19, #3120]
fffffff009697e2c: adrp	x9, 0xfffffff0077b4000
fffffff009697e30: add	x9, x9, #0x226                                       ; STR "_prepareForPowerDown" @0xfffffff0077b4226
fffffff009697e34: adrp	x10, 0xfffffff0077b2000
fffffff009697e38: add	x10, x10, #0xc50                                     ; STR "AppleT8110DART" @0xfffffff0077b2c50
fffffff009697e3c: cbz	w0, 0xfffffff009697fdc
fffffff009697e40: stp	x10, x9, [sp, #8]
fffffff009697e44: str	x8, [sp]
fffffff009697e48: adrp	x0, 0xfffffff0077b4000
fffffff009697e4c: add	x0, x0, #0x1f0                                       ; ADDR 0xfffffff0077b41f0
fffffff009697e50: bl	0xfffffff0096a3570                                    ; @0xfffffff0096a3570
fffffff009697e54: b	0xfffffff009697ff0                                     ; @0xfffffff009697ff0
fffffff009697e58: ldr	w8, [x19, #3208]
fffffff009697e5c: cbz	w8, 0xfffffff009698028
fffffff009697e60: ldr	w9, [x19, #5336]
fffffff009697e64: cbz	w9, 0xfffffff009697fc4
fffffff009697e68: str	w20, [sp, #72]
fffffff009697e6c: mov	w21, #0x0                   	// #0
fffffff009697e70: mov	w25, #0x230                 	// #560
fffffff009697e74: mov	w26, #0x240                 	// #576
fffffff009697e78: mov	w27, #0x250                 	// #592
fffffff009697e7c: mov	w22, #0x0                   	// #0
fffffff009697e80: ldr	x8, [x19, #3152]
fffffff009697e84: add	x10, x8, #0x20
fffffff009697e88: ubfiz	x11, x22, #7, #32
fffffff009697e8c: sub	x11, x11, w22, uxtw #4
fffffff009697e90: ldr	x10, [x10, x11]
fffffff009697e94: ldr	w28, [x10, #4]
fffffff009697e98: ubfx	w10, w28, #16, #3
fffffff009697e9c: ubfx	w11, w28, #20, #3
fffffff009697ea0: cmp	w10, w11
fffffff009697ea4: csel	w23, w10, w11, hi	// hi = pmore
fffffff009697ea8: cbz	w23, 0xfffffff009697f78
fffffff009697eac: mov	x24, #0x0                   	// #0
fffffff009697eb0: mov	w20, w22
fffffff009697eb4: mov	x0, x19
fffffff009697eb8: bl	0xfffffff009698fa4                                    ; __ZNK14AppleT8110DART10_hwVersionEv
fffffff009697ebc: cmp	w0, #0x203
fffffff009697ec0: b.hi	0xfffffff009697ef0  // b.pmore
fffffff009697ec4: cmp	x24, #0x4
fffffff009697ec8: b.cs	0xfffffff0096980fc  // b.hs, b.nlast
fffffff009697ecc: ldr	x8, [x19, #3152]
fffffff009697ed0: add	x9, x8, #0x20
fffffff009697ed4: lsl	x10, x20, #7
fffffff009697ed8: sub	x10, x10, x20, lsl #4
fffffff009697edc: ldr	x9, [x9, x10]
fffffff009697ee0: orr	x10, x25, x24, lsl #2
fffffff009697ee4: ldr	w9, [x9, x10]
fffffff009697ee8: cbnz	w9, 0xfffffff009697f70
fffffff009697eec: b	0xfffffff009697f60                                     ; @0xfffffff009697f60
fffffff009697ef0: cmp	x24, #0x2
fffffff009697ef4: b.cs	0xfffffff0096980f0  // b.hs, b.nlast
fffffff009697ef8: ldr	x8, [x19, #3152]
fffffff009697efc: add	x9, x8, #0x20
fffffff009697f00: lsl	x10, x20, #7
fffffff009697f04: sub	x10, x10, x20, lsl #4
fffffff009697f08: ldr	x11, [x9, x10]
fffffff009697f0c: orr	x9, x26, x24, lsl #2
fffffff009697f10: ldr	w9, [x11, x9]
fffffff009697f14: orr	x10, x27, x24, lsl #2
fffffff009697f18: ldr	w10, [x11, x10]
fffffff009697f1c: tbnz	w28, #5, 0xfffffff009697f30
fffffff009697f20: mov	w12, #0x0                   	// #0
fffffff009697f24: tbnz	w28, #6, 0xfffffff009697f40
fffffff009697f28: mov	w11, #0x0                   	// #0
fffffff009697f2c: b	0xfffffff009697f48                                     ; @0xfffffff009697f48
fffffff009697f30: cbnz	x24, 0xfffffff009698108
fffffff009697f34: ldr	w12, [x11, #608]
fffffff009697f38: ubfx	w12, w12, #16, #5
fffffff009697f3c: tbz	w28, #6, 0xfffffff009697f28
fffffff009697f40: ldr	w11, [x11, #624]
fffffff009697f44: ubfx	w11, w11, #16, #5
fffffff009697f48: ubfx	w10, w10, #16, #5
fffffff009697f4c: ubfx	w9, w9, #16, #5
fffffff009697f50: add	w9, w10, w9
fffffff009697f54: add	w9, w9, w12
fffffff009697f58: orr	w9, w11, w9
fffffff009697f5c: cbnz	w9, 0xfffffff009697f70
fffffff009697f60: add	x24, x24, #0x1
fffffff009697f64: cmp	x23, x24
fffffff009697f68: b.ne	0xfffffff009697eb4  // b.any
fffffff009697f6c: mov	x24, x23
fffffff009697f70: ldr	w9, [x19, #5336]
fffffff009697f74: b	0xfffffff009697f7c                                     ; @0xfffffff009697f7c
fffffff009697f78: mov	w24, #0x0                   	// #0
fffffff009697f7c: cmp	w24, w23
fffffff009697f80: b.cc	0xfffffff009697f90  // b.lo, b.ul, b.last
fffffff009697f84: add	w22, w22, #0x1
fffffff009697f88: cmp	w22, w9
fffffff009697f8c: b.cc	0xfffffff009697e84  // b.lo, b.ul, b.last
fffffff009697f90: cmp	w22, w9
fffffff009697f94: b.cs	0xfffffff009697fbc  // b.hs, b.nlast
fffffff009697f98: mov	w0, #0x1                   	// #1
fffffff009697f9c: bl	0xfffffff0096a3510                                    ; @0xfffffff0096a3510
fffffff009697fa0: add	w21, w21, #0x1
fffffff009697fa4: ldr	w8, [x19, #3208]
fffffff009697fa8: cmp	w21, w8
fffffff009697fac: b.cs	0xfffffff00969801c  // b.hs, b.nlast
fffffff009697fb0: ldr	w9, [x19, #5336]
fffffff009697fb4: cbnz	w9, 0xfffffff009697e7c
fffffff009697fb8: mov	w22, #0x0                   	// #0
fffffff009697fbc: ldr	w20, [sp, #72]
fffffff009697fc0: b	0xfffffff009697fd4                                     ; @0xfffffff009697fd4
fffffff009697fc4: mov	w21, #0x0                   	// #0
fffffff009697fc8: mov	w23, #0x0                   	// #0
fffffff009697fcc: mov	w24, #0x0                   	// #0
fffffff009697fd0: mov	w22, #0x0                   	// #0
fffffff009697fd4: ldr	w8, [x19, #3208]
fffffff009697fd8: b	0xfffffff009698020                                     ; @0xfffffff009698020
fffffff009697fdc: stp	x10, x9, [sp, #8]
fffffff009697fe0: str	x8, [sp]
fffffff009697fe4: adrp	x0, 0xfffffff0077b4000
fffffff009697fe8: add	x0, x0, #0x1f0                                       ; ADDR 0xfffffff0077b41f0
fffffff009697fec: bl	0xfffffff0096a3740                                    ; @0xfffffff0096a3740
fffffff009697ff0: ldr	x0, [x19, #3152]
fffffff009697ff4: mov	w1, #0x8110                	// #33040
fffffff009697ff8: mov	x2, #0x0                   	// #0
fffffff009697ffc: mov	x3, #0x0                   	// #0
fffffff009698000: mov	x4, #0x0                   	// #0
fffffff009698004: mov	x5, #0x0                   	// #0
fffffff009698008: bl	0xfffffff0096a3790                                    ; @0xfffffff0096a3790
fffffff00969800c: cbz	w0, 0xfffffff009698028
fffffff009698010: ldr	x8, [x19, #3120]
fffffff009698014: mov	w9, #0xd35                 	// #3381
fffffff009698018: b	0xfffffff009698194                                     ; @0xfffffff009698194
fffffff00969801c: ldr	w20, [sp, #72]
fffffff009698020: cmp	w21, w8
fffffff009698024: b.cs	0xfffffff00969815c  // b.hs, b.nlast
fffffff009698028: ldrb	w8, [x19, #3177]
fffffff00969802c: tbnz	w8, #0, 0xfffffff0096980bc
fffffff009698030: ldrb	w8, [x19, #3181]
fffffff009698034: tbz	w8, #0, 0xfffffff009698044
fffffff009698038: adrp	x8, 0xfffffff00b466000
fffffff00969803c: ldr	x0, [x8, #1008]
fffffff009698040: bl	0xfffffff0096a3550                                    ; @0xfffffff0096a3550
fffffff009698044: ldr	x0, [x19, #3152]
fffffff009698048: add	x2, sp, #0x4f
fffffff00969804c: mov	w1, #0x8116                	// #33046
fffffff009698050: mov	w3, #0x1                   	// #1
fffffff009698054: mov	x4, #0x0                   	// #0
fffffff009698058: mov	x5, #0x0                   	// #0
fffffff00969805c: bl	0xfffffff0096a3790                                    ; @0xfffffff0096a3790
fffffff009698060: cbnz	w0, 0xfffffff009698150
fffffff009698064: ldrb	w8, [x19, #3181]
fffffff009698068: tbz	w8, #0, 0xfffffff009698078
fffffff00969806c: adrp	x8, 0xfffffff00b466000
fffffff009698070: ldr	x0, [x8, #1008]
fffffff009698074: bl	0xfffffff0096a3560                                    ; @0xfffffff0096a3560
fffffff009698078: ldrb	w8, [x19, #3176]
fffffff00969807c: ldrb	w9, [sp, #79]
fffffff009698080: and	w8, w8, w9
fffffff009698084: and	w1, w8, #0x1
fffffff009698088: mov	x0, x19
fffffff00969808c: bl	0xfffffff0096a1c1c                                    ; __ZN14AppleT8110DART16_gapfAssertStateEb
fffffff009698090: ldr	w8, [x19, #5336]
fffffff009698094: cbz	w8, 0xfffffff0096980bc
fffffff009698098: mov	w21, #0x0                   	// #0
fffffff00969809c: mov	x0, x19
fffffff0096980a0: mov	x1, x21
fffffff0096980a4: mov	x2, x20
fffffff0096980a8: bl	0xfffffff0096a1ed8                                    ; __ZN14AppleT8110DART24_dartPrepareForPowerDownEjb
fffffff0096980ac: add	w21, w21, #0x1
fffffff0096980b0: ldr	w8, [x19, #5336]
fffffff0096980b4: cmp	w21, w8
fffffff0096980b8: b.cc	0xfffffff00969809c  // b.lo, b.ul, b.last
fffffff0096980bc: mov	w8, #0x1                   	// #1
fffffff0096980c0: strb	w8, [x19, #3174]
fffffff0096980c4: ldrb	w9, [x19, #3173]
fffffff0096980c8: tbz	w9, #0, 0xfffffff0096980d0
fffffff0096980cc: strb	w8, [x19, #3172]
fffffff0096980d0: ldp	x29, x30, [sp, #160]
fffffff0096980d4: ldp	x20, x19, [sp, #144]
fffffff0096980d8: ldp	x22, x21, [sp, #128]
fffffff0096980dc: ldp	x24, x23, [sp, #112]
fffffff0096980e0: ldp	x26, x25, [sp, #96]
fffffff0096980e4: ldp	x28, x27, [sp, #80]
fffffff0096980e8: add	sp, sp, #0xb0
fffffff0096980ec: retab
fffffff0096980f0: ldr	x8, [x19, #3120]
fffffff0096980f4: mov	w9, #0x375                 	// #885
fffffff0096980f8: b	0xfffffff009698110                                     ; @0xfffffff009698110
fffffff0096980fc: ldr	x8, [x19, #3120]
fffffff009698100: mov	w9, #0x36f                 	// #879
fffffff009698104: b	0xfffffff009698110                                     ; @0xfffffff009698110
fffffff009698108: ldr	x8, [x19, #3120]
fffffff00969810c: mov	w9, #0x37f                 	// #895
fffffff009698110: adrp	x10, 0xfffffff0077b5000
fffffff009698114: add	x10, x10, #0x59f                                     ; STR "/AppleT8110DART.h" @0xfffffff0077b559f
fffffff009698118: stp	x10, x9, [sp, #8]
fffffff00969811c: str	x8, [sp]
fffffff009698120: adrp	x0, 0xfffffff0077b2000
fffffff009698124: add	x0, x0, #0xfa1                                       ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff009698128: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff00969812c: ldr	x8, [x19, #3120]
fffffff009698130: mov	w9, #0xd21                 	// #3361
fffffff009698134: b	0xfffffff009698194                                     ; @0xfffffff009698194
fffffff009698138: ldr	x8, [x19, #3120]
fffffff00969813c: mov	w9, #0xd22                 	// #3362
fffffff009698140: b	0xfffffff009698194                                     ; @0xfffffff009698194
fffffff009698144: ldr	x8, [x19, #3120]
fffffff009698148: mov	w9, #0xd23                 	// #3363
fffffff00969814c: b	0xfffffff009698194                                     ; @0xfffffff009698194
fffffff009698150: ldr	x8, [x19, #3120]
fffffff009698154: mov	w9, #0xd84                 	// #3460
fffffff009698158: b	0xfffffff009698194                                     ; @0xfffffff009698194
fffffff00969815c: ldr	x8, [x19, #3120]
fffffff009698160: ldr	w9, [x19, #5336]
fffffff009698164: mov	w10, #0xd79                 	// #3449
fffffff009698168: adrp	x11, 0xfffffff0077b3000
fffffff00969816c: add	x11, x11, #0x61                                      ; STR "AppleT8110DART.cpp" @0xfffffff0077b3061
fffffff009698170: stp	x11, x10, [sp, #48]
fffffff009698174: stp	x22, x9, [sp, #32]
fffffff009698178: stp	x24, x23, [sp, #16]
fffffff00969817c: adrp	x0, 0xfffffff0077b4000
fffffff009698180: add	x0, x0, #0x23b                                       ; STR ""%s (%p): transaction idle timeout idlePorts=%d/%d idleInstances=%d/%d" @%s:%d" @0xfffffff0077b423b
fffffff009698184: stp	x8, x19, [sp]
fffffff009698188: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff00969818c: ldr	x8, [x19, #3120]
fffffff009698190: mov	w9, #0xd2b                 	// #3371
fffffff009698194: adrp	x10, 0xfffffff0077b2000
fffffff009698198: add	x10, x10, #0xfbc                                     ; STR "/AppleT8110DART.cpp" @0xfffffff0077b2fbc
fffffff00969819c: b	0xfffffff009698118                                     ; @0xfffffff009698118
fffffff0096981a0: bti	c
fffffff0096981a4: pacibsp
fffffff0096981a8: stp	x22, x21, [sp, #-48]!
fffffff0096981ac: stp	x20, x19, [sp, #16]
fffffff0096981b0: stp	x29, x30, [sp, #32]
fffffff0096981b4: add	x29, sp, #0x20
fffffff0096981b8: mov	x19, x0
fffffff0096981bc: ldr	w8, [x0, #3240]
fffffff0096981c0: cbz	w8, 0xfffffff0096981fc
fffffff0096981c4: mov	x20, #0x0                   	// #0
fffffff0096981c8: add	x21, x19, #0xcb0
fffffff0096981cc: ldr	x0, [x21, x20, lsl #3]
fffffff0096981d0: ldr	x16, [x0]
fffffff0096981d4: mov	x17, x0
fffffff0096981d8: movk	x17, #0xcda1, lsl #48
fffffff0096981dc: autda	x16, x17
fffffff0096981e0: ldr	x8, [x16, #184]!
fffffff0096981e4: movk	x16, #0x9a99, lsl #48
fffffff0096981e8: blraa	x8, x16
fffffff0096981ec: add	x20, x20, #0x1
fffffff0096981f0: ldr	w8, [x19, #3240]
fffffff0096981f4: cmp	x20, x8
fffffff0096981f8: b.cc	0xfffffff0096981cc  // b.lo, b.ul, b.last
fffffff0096981fc: strb	wzr, [x19, #3108]
fffffff009698200: ldp	x29, x30, [sp, #32]
fffffff009698204: ldp	x20, x19, [sp, #16]
fffffff009698208: ldp	x22, x21, [sp], #48
fffffff00969820c: retab
fffffff009698210: bti	c
fffffff009698214: pacibsp
fffffff009698218: stp	x20, x19, [sp, #-32]!
fffffff00969821c: stp	x29, x30, [sp, #16]
fffffff009698220: add	x29, sp, #0x10
fffffff009698224: mov	x19, x0
fffffff009698228: adrp	x0, 0xfffffff008098000
fffffff00969822c: add	x0, x0, #0xe18                                       ; ADDR 0xfffffff008098e18
fffffff009698230: bl	0xfffffff0096a3580                                    ; @0xfffffff0096a3580
fffffff009698234: cbz	x0, 0xfffffff0096982d8
fffffff009698238: ldr	w8, [x19, #2484]
fffffff00969823c: lsr	w9, w8, #26
fffffff009698240: cmp	w9, #0x0
fffffff009698244: mov	w9, #0x1902                	// #6402
fffffff009698248: movk	w9, #0x70, lsl #16
fffffff00969824c: str	w9, [x0]
fffffff009698250: mov	w9, #0x400000              	// #4194304
fffffff009698254: mov	w10, #0x10000000            	// #268435456
fffffff009698258: ldr	w11, [x19, #5336]
fffffff00969825c: csel	w9, w10, w9, ne	// ne = any
fffffff009698260: ldr	w10, [x19, #2440]
fffffff009698264: stp	w11, w10, [x0, #4]
fffffff009698268: mov	w10, #0x100                 	// #256
fffffff00969826c: ldr	w11, [x19, #5796]
fffffff009698270: stp	w10, w11, [x0, #12]
fffffff009698274: ldr	w11, [x19, #2444]
fffffff009698278: stp	w11, w10, [x0, #20]
fffffff00969827c: ldr	w10, [x19, #2464]
fffffff009698280: str	w10, [x0, #28]
fffffff009698284: mov	x10, #0x3ffffffc000         	// #4398046494720
fffffff009698288: str	x10, [x0, #32]
fffffff00969828c: mov	w10, #0x4                   	// #4
fffffff009698290: str	w10, [x0, #40]
fffffff009698294: ldr	w10, [x19, #2468]
fffffff009698298: str	x10, [x0, #48]
fffffff00969829c: ldr	w10, [x19, #2508]
fffffff0096982a0: str	w10, [x0, #84]
fffffff0096982a4: ldr	w10, [x19, #2488]
fffffff0096982a8: stp	w8, w10, [x0, #56]
fffffff0096982ac: str	w9, [x0, #64]
fffffff0096982b0: add	x8, x19, #0x9bc
fffffff0096982b4: ldr	q0, [x8]
fffffff0096982b8: stur	q0, [x0, #68]
fffffff0096982bc: str	xzr, [x0, #88]
fffffff0096982c0: str	wzr, [x0, #96]
fffffff0096982c4: ldr	d0, [x19, #3200]
fffffff0096982c8: stur	d0, [x0, #100]
fffffff0096982cc: ldrb	w8, [x19, #3184]
fffffff0096982d0: and	w8, w8, #0x1
fffffff0096982d4: strb	w8, [x0, #108]
fffffff0096982d8: ldp	x29, x30, [sp, #16]
fffffff0096982dc: ldp	x20, x19, [sp], #32
fffffff0096982e0: retab
fffffff0096982e4: bti	c
fffffff0096982e8: pacibsp
fffffff0096982ec: sub	sp, sp, #0x50
fffffff0096982f0: stp	x22, x21, [sp, #32]
fffffff0096982f4: stp	x20, x19, [sp, #48]
fffffff0096982f8: stp	x29, x30, [sp, #64]
fffffff0096982fc: add	x29, sp, #0x40
fffffff009698300: mov	x21, x0
fffffff009698304: cbz	x1, 0xfffffff00969841c
fffffff009698308: mov	x19, x1
fffffff00969830c: ldrh	w8, [x1]
fffffff009698310: mov	w9, #0x1902                	// #6402
fffffff009698314: cmp	w8, w9
fffffff009698318: b.ne	0xfffffff00969841c  // b.any
fffffff00969831c: ldrh	w8, [x19, #2]
fffffff009698320: cmp	w8, #0x70
fffffff009698324: b.ne	0xfffffff00969841c  // b.any
fffffff009698328: ldr	w8, [x21, #2440]
fffffff00969832c: and	w8, w8, #0x60000000
fffffff009698330: mov	w9, #0x40000000            	// #1073741824
fffffff009698334: cmp	w8, w9
fffffff009698338: b.ne	0xfffffff009698404  // b.any
fffffff00969833c: mov	x20, x2
fffffff009698340: ldr	x16, [x21]
fffffff009698344: mov	x17, x21
fffffff009698348: movk	x17, #0xcda1, lsl #48
fffffff00969834c: autda	x16, x17
fffffff009698350: mov	x17, #0x608                 	// #1544
fffffff009698354: add	x16, x16, x17
fffffff009698358: ldr	x8, [x16]
fffffff00969835c: mov	x0, x21
fffffff009698360: mov	x1, x2
fffffff009698364: movk	x16, #0x6dcb, lsl #48
fffffff009698368: blraa	x8, x16
fffffff00969836c: mov	x22, x0
fffffff009698370: mov	x17, x21
fffffff009698374: ldr	x16, [x21]
fffffff009698378: movk	x17, #0xcda1, lsl #48
fffffff00969837c: autda	x16, x17
fffffff009698380: mov	x17, x16
fffffff009698384: xpacd	x17
fffffff009698388: cmp	x16, x17
fffffff00969838c: b.eq	0xfffffff009698394  // b.none
fffffff009698390: brk	#0xc472
fffffff009698394: add	x8, x16, #0x560
fffffff009698398: ldr	x9, [x16, #1376]
fffffff00969839c: mov	x0, x21
fffffff0096983a0: mov	x1, x20
fffffff0096983a4: mov	x17, x8
fffffff0096983a8: movk	x17, #0x58ff, lsl #48
fffffff0096983ac: blraa	x9, x17
fffffff0096983b0: mov	x8, x0
fffffff0096983b4: mov	x0, #0x0                   	// #0
fffffff0096983b8: cbz	w8, 0xfffffff009698408
fffffff0096983bc: tbnz	w22, #0, 0xfffffff009698408
fffffff0096983c0: ldr	x8, [x21, #3152]
fffffff0096983c4: cbz	x8, 0xfffffff009698440
fffffff0096983c8: add	x8, x8, #0x1e0
fffffff0096983cc: ubfiz	x9, x20, #3, #32
fffffff0096983d0: cmp	x9, w9, sxtw
fffffff0096983d4: add	x10, x8, w9, sxtw
fffffff0096983d8: add	x16, x8, x9
fffffff0096983dc: movk	x16, #0x2bad, lsl #48
fffffff0096983e0: csel	x10, x10, x16, eq	// eq = none
fffffff0096983e4: ldr	x8, [x10]
fffffff0096983e8: ldp	w8, w9, [x8, #8]
fffffff0096983ec: mvn	w10, w9
fffffff0096983f0: add	w8, w8, w10
fffffff0096983f4: stp	w9, w8, [x19, #56]
fffffff0096983f8: ldr	w8, [x19, #8]
fffffff0096983fc: orr	w8, w8, #0x20000000
fffffff009698400: str	w8, [x19, #8]
fffffff009698404: mov	x0, x19
fffffff009698408: ldp	x29, x30, [sp, #64]
fffffff00969840c: ldp	x20, x19, [sp, #48]
fffffff009698410: ldp	x22, x21, [sp, #32]
fffffff009698414: add	sp, sp, #0x50
fffffff009698418: retab
fffffff00969841c: ldr	x8, [x21, #3120]
fffffff009698420: mov	w9, #0x1d1                 	// #465
fffffff009698424: adrp	x10, 0xfffffff0077b2000
fffffff009698428: add	x10, x10, #0xfbc                                     ; STR "/AppleT8110DART.cpp" @0xfffffff0077b2fbc
fffffff00969842c: stp	x10, x9, [sp, #8]
fffffff009698430: str	x8, [sp]
fffffff009698434: adrp	x0, 0xfffffff0077b2000
fffffff009698438: add	x0, x0, #0xfa1                                       ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff00969843c: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff009698440: ldr	x8, [x21, #3120]
fffffff009698444: mov	w9, #0x1e4                 	// #484
fffffff009698448: b	0xfffffff009698424                                     ; @0xfffffff009698424
fffffff00969844c: bti	c
fffffff009698450: ldr	x8, [x0, #3152]
fffffff009698454: add	x8, x8, #0x20
fffffff009698458: mov	w9, #0x70                  	// #112
fffffff00969845c: umull	x9, w1, w9
fffffff009698460: cmp	x9, w9, sxtw
fffffff009698464: add	x10, x8, w9, sxtw
fffffff009698468: add	x16, x8, x9
fffffff00969846c: movk	x16, #0x2bad, lsl #48
fffffff009698470: csel	x10, x10, x16, eq	// eq = none
fffffff009698474: ldr	x8, [x10]
fffffff009698478: ldr	wzr, [x8]
fffffff00969847c: mov	w0, #0x1                   	// #1
fffffff009698480: ret
fffffff009698484: bti	c
fffffff009698488: ldr	x8, [x0, #3152]
fffffff00969848c: add	x8, x8, #0x20
fffffff009698490: mov	w9, #0x70                  	// #112
fffffff009698494: umull	x9, w1, w9
fffffff009698498: cmp	x9, w9, sxtw
fffffff00969849c: add	x10, x8, w9, sxtw
fffffff0096984a0: add	x16, x8, x9
fffffff0096984a4: movk	x16, #0x2bad, lsl #48
fffffff0096984a8: csel	x10, x10, x16, eq	// eq = none
fffffff0096984ac: ldr	x8, [x10]
fffffff0096984b0: ldr	w8, [x8]
fffffff0096984b4: and	w0, w8, #0xfff
fffffff0096984b8: ret
fffffff0096984bc: bti	c
fffffff0096984c0: ldr	x8, [x0, #3152]
fffffff0096984c4: add	x8, x8, #0x20
fffffff0096984c8: mov	w9, #0x70                  	// #112
fffffff0096984cc: umull	x9, w1, w9
fffffff0096984d0: cmp	x9, w9, sxtw
fffffff0096984d4: add	x10, x8, w9, sxtw
fffffff0096984d8: add	x16, x8, x9
fffffff0096984dc: movk	x16, #0x2bad, lsl #48
fffffff0096984e0: csel	x10, x10, x16, eq	// eq = none
fffffff0096984e4: ldr	x8, [x10]
fffffff0096984e8: ldr	w8, [x8]
fffffff0096984ec: ubfx	w8, w8, #20, #3
fffffff0096984f0: mov	w9, #0x1                   	// #1
fffffff0096984f4: lsl	w0, w9, w8
fffffff0096984f8: ret
fffffff0096984fc: bti	c
fffffff009698500: ldr	x8, [x0, #3152]
fffffff009698504: add	x8, x8, #0x20
fffffff009698508: mov	w9, #0x70                  	// #112
fffffff00969850c: umull	x9, w1, w9
fffffff009698510: cmp	x9, w9, sxtw
fffffff009698514: add	x10, x8, w9, sxtw
fffffff009698518: add	x16, x8, x9
fffffff00969851c: movk	x16, #0x2bad, lsl #48
fffffff009698520: csel	x10, x10, x16, eq	// eq = none
fffffff009698524: ldr	x8, [x10]
fffffff009698528: ldr	w8, [x8, #12]
fffffff00969852c: ubfx	w0, w8, #16, #9
fffffff009698530: ret
fffffff009698534: bti	c
fffffff009698538: ldr	x8, [x0, #3152]
fffffff00969853c: add	x8, x8, #0x20
fffffff009698540: mov	w9, #0x70                  	// #112
fffffff009698544: umull	x9, w1, w9
fffffff009698548: cmp	x9, w9, sxtw
fffffff00969854c: add	x10, x8, w9, sxtw
fffffff009698550: add	x16, x8, x9
fffffff009698554: movk	x16, #0x2bad, lsl #48
fffffff009698558: csel	x10, x10, x16, eq	// eq = none
fffffff00969855c: ldr	x8, [x10]
fffffff009698560: ldr	w8, [x8, #12]
fffffff009698564: and	w0, w8, #0x1ff
fffffff009698568: ret
fffffff00969856c: bti	c
fffffff009698570: ldr	x8, [x0, #3152]
fffffff009698574: add	x8, x8, #0x20
fffffff009698578: mov	w9, #0x70                  	// #112
fffffff00969857c: umull	x9, w1, w9
fffffff009698580: cmp	x9, w9, sxtw
fffffff009698584: add	x10, x8, w9, sxtw
fffffff009698588: add	x16, x8, x9
fffffff00969858c: movk	x16, #0x2bad, lsl #48
fffffff009698590: csel	x10, x10, x16, eq	// eq = none
fffffff009698594: ldr	x8, [x10]
fffffff009698598: ldr	w8, [x8]
fffffff00969859c: ubfx	w0, w8, #29, #1
fffffff0096985a0: ret
fffffff0096985a4: bti	c
fffffff0096985a8: cmp	w1, #0xff
fffffff0096985ac: b.hi	0xfffffff0096985f8  // b.pmore
fffffff0096985b0: ldr	x8, [x0, #3152]
fffffff0096985b4: cbz	x8, 0xfffffff0096985f8
fffffff0096985b8: ldr	w9, [x8, #2744]
fffffff0096985bc: cmp	w1, w9
fffffff0096985c0: b.cs	0xfffffff0096985f8  // b.hs, b.nlast
fffffff0096985c4: add	x8, x8, #0x1e0
fffffff0096985c8: ubfiz	x9, x1, #3, #32
fffffff0096985cc: cmp	x9, w9, sxtw
fffffff0096985d0: add	x10, x8, w9, sxtw
fffffff0096985d4: add	x16, x8, x9
fffffff0096985d8: movk	x16, #0x2bad, lsl #48
fffffff0096985dc: csel	x10, x10, x16, eq	// eq = none
fffffff0096985e0: ldr	x8, [x10]
fffffff0096985e4: cbz	x8, 0xfffffff009698600
fffffff0096985e8: ldrb	w8, [x8, #20]
fffffff0096985ec: tbnz	w8, #7, 0xfffffff009698600
fffffff0096985f0: mov	w0, #0x1                   	// #1
fffffff0096985f4: ret
fffffff0096985f8: mov	w0, #0x0                   	// #0
fffffff0096985fc: ret
fffffff009698600: mov	w8, w1
fffffff009698604: add	x9, x0, #0x8e0
fffffff009698608: lsr	x10, x8, #3
fffffff00969860c: and	x10, x10, #0x1ffffff8
fffffff009698610: ldr	x9, [x9, x10]
fffffff009698614: lsr	x8, x9, x8
fffffff009698618: and	w0, w8, #0x1
fffffff00969861c: ret
fffffff009698620: bti	c
fffffff009698624: cmp	w1, #0x20
fffffff009698628: b.cc	0xfffffff009698634  // b.lo, b.ul, b.last
fffffff00969862c: ldrb	w8, [x0, #3179]
fffffff009698630: tbz	w8, #0, 0xfffffff009698654
fffffff009698634: add	x8, x0, #0x900
fffffff009698638: mov	w9, w1
fffffff00969863c: lsr	x10, x9, #3
fffffff009698640: and	x10, x10, #0x1ffffff8
fffffff009698644: ldr	x8, [x8, x10]
fffffff009698648: lsr	x8, x8, x9
fffffff00969864c: and	w0, w8, #0x1
fffffff009698650: ret
fffffff009698654: mov	w0, #0x0                   	// #0
fffffff009698658: ret
fffffff00969865c: bti	c
fffffff009698660: cmp	w1, #0xff
fffffff009698664: b.hi	0xfffffff009698688  // b.pmore
fffffff009698668: add	x8, x0, #0x8e0
fffffff00969866c: mov	w9, w1
fffffff009698670: lsr	x10, x9, #3
fffffff009698674: and	x10, x10, #0x1ffffff8
fffffff009698678: ldr	x8, [x8, x10]
fffffff00969867c: lsr	x8, x8, x9
fffffff009698680: and	w0, w8, #0x1
fffffff009698684: ret
fffffff009698688: mov	w0, #0x0                   	// #0
fffffff00969868c: ret
fffffff009698690: bti	c
fffffff009698694: pacibsp
fffffff009698698: sub	sp, sp, #0x60
fffffff00969869c: stp	x24, x23, [sp, #32]
fffffff0096986a0: stp	x22, x21, [sp, #48]
fffffff0096986a4: stp	x20, x19, [sp, #64]
fffffff0096986a8: stp	x29, x30, [sp, #80]
fffffff0096986ac: add	x29, sp, #0x50
fffffff0096986b0: mov	x20, x4
fffffff0096986b4: mov	x22, x3
fffffff0096986b8: mov	x21, x2
fffffff0096986bc: mov	x23, x1
fffffff0096986c0: mov	x19, x0
fffffff0096986c4: ldr	x16, [x0]
fffffff0096986c8: mov	x17, x0
fffffff0096986cc: movk	x17, #0xcda1, lsl #48
fffffff0096986d0: autda	x16, x17
fffffff0096986d4: mov	x17, #0x560                 	// #1376
fffffff0096986d8: add	x16, x16, x17
fffffff0096986dc: ldr	x8, [x16]
fffffff0096986e0: movk	x16, #0x58ff, lsl #48
fffffff0096986e4: blraa	x8, x16
fffffff0096986e8: tbz	w0, #0, 0xfffffff009698770
fffffff0096986ec: cbz	w22, 0xfffffff0096986f8
fffffff0096986f0: ldr	w8, [x19, #2440]
fffffff0096986f4: tbz	w8, #31, 0xfffffff009698788
fffffff0096986f8: cbz	w21, 0xfffffff009698700
fffffff0096986fc: cbnz	w20, 0xfffffff00969877c
fffffff009698700: tbnz	w21, #0, 0xfffffff009698714
fffffff009698704: ldrb	w8, [x19, #3180]
fffffff009698708: tbz	w8, #0, 0xfffffff009698714
fffffff00969870c: ldrb	w8, [x19, #3175]
fffffff009698710: tbnz	w8, #0, 0xfffffff009698794
fffffff009698714: mov	x0, x19
fffffff009698718: bl	0xfffffff0096a36b0                                    ; @0xfffffff0096a36b0
fffffff00969871c: mov	x0, x19
fffffff009698720: mov	x1, x23
fffffff009698724: mov	x2, x21
fffffff009698728: mov	x3, x20
fffffff00969872c: bl	0xfffffff0096987b8                                    ; @0xfffffff0096987b8
fffffff009698730: mov	x23, x0
fffffff009698734: cbz	w0, 0xfffffff00969874c
fffffff009698738: cbz	w22, 0xfffffff009698740
fffffff00969873c: strb	w21, [x19, #2458]
fffffff009698740: mov	x0, x19
fffffff009698744: mov	x1, x20
fffffff009698748: bl	0xfffffff009698a58                                    ; __ZN14AppleT8110DART19_updateAvailabilityEb
fffffff00969874c: mov	x0, x19
fffffff009698750: bl	0xfffffff0096a3670                                    ; @0xfffffff0096a3670
fffffff009698754: mov	x0, x23
fffffff009698758: ldp	x29, x30, [sp, #80]
fffffff00969875c: ldp	x20, x19, [sp, #64]
fffffff009698760: ldp	x22, x21, [sp, #48]
fffffff009698764: ldp	x24, x23, [sp, #32]
fffffff009698768: add	sp, sp, #0x60
fffffff00969876c: retab
fffffff009698770: ldr	x8, [x19, #3120]
fffffff009698774: mov	w9, #0x23f                 	// #575
fffffff009698778: b	0xfffffff00969879c                                     ; @0xfffffff00969879c
fffffff00969877c: ldr	x8, [x19, #3120]
fffffff009698780: mov	w9, #0x241                 	// #577
fffffff009698784: b	0xfffffff00969879c                                     ; @0xfffffff00969879c
fffffff009698788: ldr	x8, [x19, #3120]
fffffff00969878c: mov	w9, #0x240                 	// #576
fffffff009698790: b	0xfffffff00969879c                                     ; @0xfffffff00969879c
fffffff009698794: ldr	x8, [x19, #3120]
fffffff009698798: mov	w9, #0x242                 	// #578
fffffff00969879c: adrp	x10, 0xfffffff0077b2000
fffffff0096987a0: add	x10, x10, #0xfbc                                     ; STR "/AppleT8110DART.cpp" @0xfffffff0077b2fbc
fffffff0096987a4: stp	x10, x9, [sp, #8]
fffffff0096987a8: str	x8, [sp]
fffffff0096987ac: adrp	x0, 0xfffffff0077b2000
fffffff0096987b0: add	x0, x0, #0xfa1                                       ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff0096987b4: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
fffffff0096987b8: bti	c
fffffff0096987bc: pacibsp
fffffff0096987c0: sub	sp, sp, #0x60
fffffff0096987c4: stp	x24, x23, [sp, #32]
fffffff0096987c8: stp	x22, x21, [sp, #48]
fffffff0096987cc: stp	x20, x19, [sp, #64]
fffffff0096987d0: stp	x29, x30, [sp, #80]
fffffff0096987d4: add	x29, sp, #0x50
fffffff0096987d8: mov	x19, x2
fffffff0096987dc: mov	x21, x1
fffffff0096987e0: mov	x20, x0
fffffff0096987e4: ldr	x8, [x0, #3232]
fffffff0096987e8: ubfiz	x9, x21, #5, #32
fffffff0096987ec: cmp	x9, w9, sxtw
fffffff0096987f0: add	x23, x8, w9, sxtw
fffffff0096987f4: add	x16, x8, x9
fffffff0096987f8: movk	x16, #0x2bad, lsl #48
fffffff0096987fc: csel	x23, x23, x16, eq	// eq = none
fffffff009698800: cbz	w2, 0xfffffff009698888
fffffff009698804: ldr	x16, [x20]
fffffff009698808: mov	x17, x20
fffffff00969880c: movk	x17, #0xcda1, lsl #48
fffffff009698810: autda	x16, x17
fffffff009698814: mov	x17, #0x608                 	// #1544
fffffff009698818: add	x16, x16, x17
fffffff00969881c: ldr	x8, [x16]
fffffff009698820: mov	x0, x20
fffffff009698824: mov	x1, x21
fffffff009698828: movk	x16, #0x6dcb, lsl #48
fffffff00969882c: blraa	x8, x16
fffffff009698830: tbnz	w0, #0, 0xfffffff0096989fc
fffffff009698834: ldr	x8, [x23, #8]
fffffff009698838: cbnz	x8, 0xfffffff0096989fc
fffffff00969883c: mov	w8, w21
fffffff009698840: ldr	x9, [x20, #3152]
fffffff009698844: add	x9, x9, #0x1e0
fffffff009698848: lsl	x21, x8, #3
fffffff00969884c: cmp	x21, w21, sxtw
fffffff009698850: add	x10, x9, w21, sxtw
fffffff009698854: add	x16, x9, x21
fffffff009698858: movk	x16, #0x2bad, lsl #48
fffffff00969885c: csel	x10, x10, x16, eq	// eq = none
fffffff009698860: ldr	w8, [x20, #3224]
fffffff009698864: ldr	x9, [x10]
fffffff009698868: ldr	w9, [x9, #12]
fffffff00969886c: lsr	w9, w9, #26
fffffff009698870: cbz	w9, 0xfffffff009698998
fffffff009698874: ldr	w9, [x20, #2480]
fffffff009698878: mov	w10, #0x4000000             	// #67108864
fffffff00969887c: udiv	w22, w10, w9
fffffff009698880: sub	w8, w8, w22
fffffff009698884: b	0xfffffff00969899c                                     ; @0xfffffff00969899c
fffffff009698888: ldrb	w8, [x23, #24]
fffffff00969888c: tbz	w8, #0, 0xfffffff0096989fc
fffffff009698890: mov	x22, x3
fffffff009698894: mov	x0, x20
fffffff009698898: bl	0xfffffff009698fa4                                    ; __ZNK14AppleT8110DART10_hwVersionEv
fffffff00969889c: cbz	w22, 0xfffffff009698964
fffffff0096988a0: cmp	w0, #0x202
fffffff0096988a4: b.cc	0xfffffff009698964  // b.lo, b.ul, b.last
fffffff0096988a8: ldrb	w8, [x20, #3171]
fffffff0096988ac: tbnz	w8, #0, 0xfffffff0096989fc
fffffff0096988b0: ldr	x0, [x20, #3152]
fffffff0096988b4: mov	w1, #0x811e                	// #33054
fffffff0096988b8: mov	x2, #0x0                   	// #0
fffffff0096988bc: mov	x3, #0x0                   	// #0
fffffff0096988c0: mov	x4, #0x0                   	// #0
fffffff0096988c4: mov	x5, #0x0                   	// #0
fffffff0096988c8: bl	0xfffffff0096a3790                                    ; @0xfffffff0096a3790
fffffff0096988cc: cbnz	w0, 0xfffffff009698a28
fffffff0096988d0: ldr	w8, [x20, #3240]
fffffff0096988d4: cbz	w8, 0xfffffff009698910
fffffff0096988d8: mov	x21, #0x0                   	// #0
fffffff0096988dc: add	x22, x20, #0xcb0
fffffff0096988e0: ldr	x0, [x22, x21, lsl #3]
fffffff0096988e4: ldr	x16, [x0]
fffffff0096988e8: mov	x17, x0
fffffff0096988ec: movk	x17, #0xcda1, lsl #48
fffffff0096988f0: autda	x16, x17
fffffff0096988f4: ldr	x8, [x16, #184]!
fffffff0096988f8: movk	x16, #0x9a99, lsl #48
fffffff0096988fc: blraa	x8, x16
fffffff009698900: add	x21, x21, #0x1
fffffff009698904: ldr	w8, [x20, #3240]
fffffff009698908: cmp	x21, x8
fffffff00969890c: b.cc	0xfffffff0096988e0  // b.lo, b.ul, b.last
fffffff009698910: strb	wzr, [x20, #3108]
fffffff009698914: ldr	x0, [x20, #3272]
fffffff009698918: ldr	x16, [x0]
fffffff00969891c: mov	x17, x0
fffffff009698920: movk	x17, #0xcda1, lsl #48
fffffff009698924: autda	x16, x17
fffffff009698928: ldr	x9, [x16, #232]!
fffffff00969892c: mov	x8, x16
fffffff009698930: adrp	x16, 0xfffffff009699000
fffffff009698934: add	x16, x16, #0x50                                      ; ADDR 0xfffffff009699050
fffffff009698938: mov	x17, #0xbd41                	// #48449
fffffff00969893c: pacia	x16, x17
fffffff009698940: mov	x1, x16
fffffff009698944: mov	x2, #0x0                   	// #0
fffffff009698948: mov	x3, #0x0                   	// #0
fffffff00969894c: mov	x4, #0x0                   	// #0
fffffff009698950: mov	x5, #0x0                   	// #0
fffffff009698954: mov	x17, x8
fffffff009698958: movk	x17, #0xf9ff, lsl #48
fffffff00969895c: blraa	x9, x17
fffffff009698960: b	0xfffffff0096989fc                                     ; @0xfffffff0096989fc
fffffff009698964: ldr	x16, [x20]
fffffff009698968: mov	x17, x20
fffffff00969896c: movk	x17, #0xcda1, lsl #48
fffffff009698970: autda	x16, x17
fffffff009698974: mov	x17, #0x5a0                 	// #1440
fffffff009698978: add	x16, x16, x17
fffffff00969897c: ldr	x8, [x16]
fffffff009698980: mov	x0, x20
fffffff009698984: movk	x16, #0x9422, lsl #48
fffffff009698988: blraa	x8, x16
fffffff00969898c: tbz	w0, #0, 0xfffffff0096989fc
fffffff009698990: mov	w0, #0x0                   	// #0
fffffff009698994: b	0xfffffff009698a04                                     ; @0xfffffff009698a04
fffffff009698998: mov	w22, #0x0                   	// #0
fffffff00969899c: ubfiz	x1, x8, #3, #32
fffffff0096989a0: adrp	x0, 0xfffffff008099000
fffffff0096989a4: add	x0, x0, #0x148                                       ; ADDR 0xfffffff008099148
fffffff0096989a8: bl	0xfffffff0096a3590                                    ; @0xfffffff0096a3590
fffffff0096989ac: str	x0, [x23, #8]
fffffff0096989b0: cbz	x0, 0xfffffff009698a1c
fffffff0096989b4: str	w22, [x23]
fffffff0096989b8: ldr	x8, [x20, #3152]
fffffff0096989bc: add	x8, x8, #0x1e0
fffffff0096989c0: cmp	x21, w21, sxtw
fffffff0096989c4: add	x9, x8, w21, sxtw
fffffff0096989c8: add	x16, x8, x21
fffffff0096989cc: movk	x16, #0x2bad, lsl #48
fffffff0096989d0: csel	x9, x9, x16, eq	// eq = none
fffffff0096989d4: ldr	x8, [x9]
fffffff0096989d8: ldrb	w8, [x8, #20]
fffffff0096989dc: tbz	w8, #3, 0xfffffff0096989fc
fffffff0096989e0: ldr	w8, [x20, #3228]
fffffff0096989e4: lsl	x1, x8, #3
fffffff0096989e8: adrp	x0, 0xfffffff008099000
fffffff0096989ec: add	x0, x0, #0x198                                       ; ADDR 0xfffffff008099198
fffffff0096989f0: bl	0xfffffff0096a3590                                    ; @0xfffffff0096a3590
fffffff0096989f4: str	x0, [x23, #16]
fffffff0096989f8: cbz	x0, 0xfffffff009698a34
fffffff0096989fc: strb	w19, [x23, #24]
fffffff009698a00: mov	w0, #0x1                   	// #1
fffffff009698a04: ldp	x29, x30, [sp, #80]
fffffff009698a08: ldp	x20, x19, [sp, #64]
fffffff009698a0c: ldp	x22, x21, [sp, #48]
fffffff009698a10: ldp	x24, x23, [sp, #32]
fffffff009698a14: add	sp, sp, #0x60
fffffff009698a18: retab
fffffff009698a1c: ldr	x8, [x20, #3120]
fffffff009698a20: mov	w9, #0x2d0                 	// #720
fffffff009698a24: b	0xfffffff009698a3c                                     ; @0xfffffff009698a3c
fffffff009698a28: ldr	x8, [x20, #3120]
fffffff009698a2c: mov	w9, #0x2e6                 	// #742
fffffff009698a30: b	0xfffffff009698a3c                                     ; @0xfffffff009698a3c
fffffff009698a34: ldr	x8, [x20, #3120]
fffffff009698a38: mov	w9, #0x2d7                 	// #727
fffffff009698a3c: adrp	x10, 0xfffffff0077b2000
fffffff009698a40: add	x10, x10, #0xfbc                                     ; STR "/AppleT8110DART.cpp" @0xfffffff0077b2fbc
fffffff009698a44: stp	x10, x9, [sp, #8]
fffffff009698a48: str	x8, [sp]
fffffff009698a4c: adrp	x0, 0xfffffff0077b2000
fffffff009698a50: add	x0, x0, #0xfa1                                       ; STR "(%s) %s:%u: REQUIRE failed" @0xfffffff0077b2fa1
fffffff009698a54: bl	0xfffffff0096a3770                                    ; @0xfffffff0096a3770
