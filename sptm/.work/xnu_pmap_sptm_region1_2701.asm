fffffff00a934900: stp	q0, q0, [x15]
fffffff00a934904: stp	q0, q0, [x15, #32]
fffffff00a934908: add	x13, x13, #0x8
fffffff00a93490c: subs	x14, x14, #0x8
fffffff00a934910: b.ne	0xfffffff00a9348ec  // b.any
fffffff00a934914: cmp	x12, x10
fffffff00a934918: b.eq	0xfffffff00a934934  // b.none
fffffff00a93491c: sub	x13, x10, x12
fffffff00a934920: mov	x14, #0xffffffffffffffff    	// #-1
fffffff00a934924: str	x14, [x8, x12, lsl #3]
fffffff00a934928: add	x12, x12, #0x1
fffffff00a93492c: subs	x13, x13, #0x1
fffffff00a934930: b.ne	0xfffffff00a934924  // b.any
fffffff00a934934: and	w11, w11, #0xffffffc0
fffffff00a934938: cmp	w9, w11
fffffff00a93493c: b.ls	0xfffffff00a934af4  // b.plast
fffffff00a934940: sub	w9, w9, w11
fffffff00a934944: mov	x11, #0xffffffffffffffff    	// #-1
fffffff00a934948: lsl	x12, x11, x9
fffffff00a93494c: cmp	w9, #0x3f
fffffff00a934950: csinv	x9, x11, x12, hi	// hi = pmore
fffffff00a934954: str	x9, [x8, x10, lsl #3]
fffffff00a934958: mov	w8, #0x0                   	// #0
fffffff00a93495c: mov	w9, #0x1                   	// #1
fffffff00a934960: ldr	x10, [x23, #3968]
fffffff00a934964: lsr	w11, w8, #6
fffffff00a934968: ldr	x12, [x10, w11, uxtw #3]
fffffff00a93496c: and	x12, x12, #0xfffffffffffffffe
fffffff00a934970: str	x12, [x10, w11, uxtw #3]
fffffff00a934974: mov	w10, #0x10                  	// #16
fffffff00a934978: nop
fffffff00a93497c: mov	w10, #0x8                   	// #8
fffffff00a934980: lsl	w10, w9, w10
fffffff00a934984: ldr	w11, [x22, #3628]
fffffff00a934988: add	w8, w10, w8
fffffff00a93498c: cmp	w8, w11
fffffff00a934990: b.cc	0xfffffff00a934960  // b.lo, b.ul, b.last
fffffff00a934994: nop
fffffff00a934998: ldr	w8, [x22, #3628]
fffffff00a93499c: ands	w8, w8, #0xffffffc0
fffffff00a9349a0: str	w8, [x22, #3628]
fffffff00a9349a4: b.eq	0xfffffff00a934afc  // b.none
fffffff00a9349a8: cmp	w8, #0x100
fffffff00a9349ac: cset	w8, hi	// hi = pmore
fffffff00a9349b0: adrp	x2, 0xfffffff007cf4000
fffffff00a9349b4: add	x2, x2, #0xe30                                       ; ADDR 0xfffffff007cf4e30
fffffff00a9349b8: str	w8, [x2]
fffffff00a9349bc: adrp	x8, 0xfffffff007d92000
fffffff00a9349c0: ldr	x8, [x8, #1976]
fffffff00a9349c4: adrp	x1, 0xfffffff007054000
fffffff00a9349c8: add	x1, x1, #0x407                                       ; STR "pmap_asid_plru" @0xfffffff007054407
fffffff00a9349cc: add	x0, x8, #0x6c
fffffff00a9349d0: mov	w3, #0x4                   	// #4
fffffff00a9349d4: mov	w4, #0x0                   	// #0
fffffff00a9349d8: bl	0xfffffff00afd20fc                                    ; @0xfffffff00afd20fc
fffffff00a9349dc: adrp	x8, 0xfffffff00b392000
fffffff00a9349e0: add	x8, x8, #0xf00                                       ; ADDR 0xfffffff00b392f00
fffffff00a9349e4: adrp	x9, 0xfffffff00700e000
fffffff00a9349e8: ldr	q0, [x9, #4016]
fffffff00a9349ec: movi	v1.2d, #0xffffffffffffffff
fffffff00a9349f0: stp	q0, q1, [x8]
fffffff00a9349f4: str	xzr, [sp, #40]
fffffff00a9349f8: adrp	x8, 0xfffffff00b33c000
fffffff00a9349fc: add	x8, x8, #0xcb8                                       ; ADDR 0xfffffff00b33ccb8
fffffff00a934a00: mov	w9, #0x11                  	// #17
fffffff00a934a04: str	x9, [x8, #8]
fffffff00a934a08: str	xzr, [x8]
fffffff00a934a0c: movi	v0.2d, #0xffffffffffffffff
fffffff00a934a10: adrp	x8, 0xfffffff00b392000
fffffff00a934a14: str	q0, [x8, #3872]
fffffff00a934a18: adrp	x19, 0xfffffff007d92000
fffffff00a934a1c: ldr	x8, [x19, #1976]
fffffff00a934a20: adrp	x1, 0xfffffff007054000
fffffff00a934a24: add	x1, x1, #0x416                                       ; STR "arm_maxoffset" @0xfffffff007054416
fffffff00a934a28: add	x0, x8, #0x6c
fffffff00a934a2c: add	x2, sp, #0x28
fffffff00a934a30: mov	w3, #0x8                   	// #8
fffffff00a934a34: mov	w4, #0x0                   	// #0
fffffff00a934a38: bl	0xfffffff00afd20fc                                    ; @0xfffffff00afd20fc
fffffff00a934a3c: cbz	w0, 0xfffffff00a934a6c
fffffff00a934a40: ldr	x9, [sp, #40]
fffffff00a934a44: and	x8, x9, #0xffffffffffffc000
fffffff00a934a48: str	x8, [sp, #40]
fffffff00a934a4c: lsr	x9, x9, #28
fffffff00a934a50: cmp	x9, #0xf
fffffff00a934a54: b.cc	0xfffffff00a934a6c  // b.lo, b.ul, b.last
fffffff00a934a58: mov	w9, #0xf0000000            	// #-268435456
fffffff00a934a5c: cmp	x8, x9
fffffff00a934a60: b.hi	0xfffffff00a934a6c  // b.pmore
fffffff00a934a64: adrp	x9, 0xfffffff007cf4000
fffffff00a934a68: str	x8, [x9, #3608]
fffffff00a934a6c: ldr	x8, [x19, #1976]
fffffff00a934a70: adrp	x1, 0xfffffff007054000
fffffff00a934a74: add	x1, x1, #0x424                                       ; STR "arm64_maxoffset" @0xfffffff007054424
fffffff00a934a78: add	x0, x8, #0x6c
fffffff00a934a7c: add	x2, sp, #0x28
fffffff00a934a80: mov	w3, #0x8                   	// #8
fffffff00a934a84: mov	w4, #0x0                   	// #0
fffffff00a934a88: bl	0xfffffff00afd20fc                                    ; @0xfffffff00afd20fc
fffffff00a934a8c: ldr	x8, [x19, #1976]
fffffff00a934a90: adrp	x1, 0xfffffff007054000
fffffff00a934a94: add	x1, x1, #0x434                                       ; STR "pmap_panic_dev_wimg_on_managed" @0xfffffff007054434
fffffff00a934a98: adrp	x2, 0xfffffff007cf4000
fffffff00a934a9c: add	x2, x2, #0xe28                                       ; ADDR 0xfffffff007cf4e28
fffffff00a934aa0: add	x0, x8, #0x6c
fffffff00a934aa4: mov	w3, #0x4                   	// #4
fffffff00a934aa8: mov	w4, #0x0                   	// #0
fffffff00a934aac: bl	0xfffffff00afd20fc                                    ; @0xfffffff00afd20fc
fffffff00a934ab0: ldr	x8, [x21, #2696]
fffffff00a934ab4: mov	w9, #0x3fff                	// #16383
fffffff00a934ab8: adds	x8, x8, x9
fffffff00a934abc: b.cs	0xfffffff00a934b2c  // b.hs, b.nlast
fffffff00a934ac0: and	x8, x8, #0xffffffffffffc000
fffffff00a934ac4: str	x8, [x21, #2696]
fffffff00a934ac8: bl	0xfffffff00a945ac8                                    ; @0xfffffff00a945ac8
fffffff00a934acc: mov	w8, #0x1                   	// #1
fffffff00a934ad0: adrp	x9, 0xfffffff007cf4000
fffffff00a934ad4: strb	w8, [x9, #3576]
fffffff00a934ad8: ldp	x29, x30, [sp, #112]
fffffff00a934adc: ldp	x20, x19, [sp, #96]
fffffff00a934ae0: ldp	x22, x21, [sp, #80]
fffffff00a934ae4: ldp	x24, x23, [sp, #64]
fffffff00a934ae8: ldp	x26, x25, [sp, #48]
fffffff00a934aec: add	sp, sp, #0x80
fffffff00a934af0: retab
fffffff00a934af4: cbnz	w9, 0xfffffff00a934958
fffffff00a934af8: b	0xfffffff00a934994                                     ; @0xfffffff00a934994
fffffff00a934afc: ldr	w8, [x22, #3628]
fffffff00a934b00: mov	w9, #0x8b7                 	// #2231
fffffff00a934b04: adrp	x10, 0xfffffff007054000
fffffff00a934b08: add	x10, x10, #0x234                                     ; STR "pmap.c" @0xfffffff007054234
fffffff00a934b0c: adrp	x11, 0xfffffff007054000
fffffff00a934b10: add	x11, x11, #0x3f8                                     ; STR "pmap_bootstrap" @0xfffffff0070543f8
fffffff00a934b14: stp	x10, x9, [sp, #16]
fffffff00a934b18: stp	x11, x8, [sp]
fffffff00a934b1c: adrp	x0, 0xfffffff007054000
fffffff00a934b20: add	x0, x0, #0x3ba                                       ; STR "%s: insufficient number of ASIDs (%u) supplied by SPTM @%s:%d" @0xfffffff0070543ba
fffffff00a934b24: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a934b28: b	0xfffffff00a934b2c                                     ; @0xfffffff00a934b2c
fffffff00a934b2c: adrp	x8, 0xfffffff0070ba000
fffffff00a934b30: add	x8, x8, #0x415                                       ; STR "vm_param.h" @0xfffffff0070ba415
fffffff00a934b34: mov	w9, #0x1dd                 	// #477
fffffff00a934b38: stp	x8, x9, [sp]
fffffff00a934b3c: adrp	x0, 0xfffffff0070ba000
fffffff00a934b40: add	x0, x0, #0x3fc                                       ; STR "overflow detected @%s:%d" @0xfffffff0070ba3fc
fffffff00a934b44: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a934b48: pacibsp
fffffff00a934b4c: stp	x22, x21, [sp, #-48]!
fffffff00a934b50: stp	x20, x19, [sp, #16]
fffffff00a934b54: stp	x29, x30, [sp, #32]
fffffff00a934b58: add	x29, sp, #0x20
fffffff00a934b5c: adrp	x19, 0xfffffff007cf4000
fffffff00a934b60: ldr	x0, [x19, #3640]
fffffff00a934b64: mov	w1, #0xb                   	// #11
fffffff00a934b68: mov	w2, #0x1d                  	// #29
fffffff00a934b6c: mov	x3, #0x0                   	// #0
fffffff00a934b70: bl	0xfffffff00b000b4c                                    ; @0xfffffff00b000b4c
fffffff00a934b74: adrp	x20, 0xfffffff007cf4000
fffffff00a934b78: ldr	x0, [x20, #3664]
fffffff00a934b7c: cbz	x0, 0xfffffff00a934b90
fffffff00a934b80: mov	w1, #0xb                   	// #11
fffffff00a934b84: mov	w2, #0x1e                  	// #30
fffffff00a934b88: mov	x3, #0x0                   	// #0
fffffff00a934b8c: bl	0xfffffff00b000b4c                                    ; @0xfffffff00b000b4c
fffffff00a934b90: adrp	x21, 0xfffffff007cf4000
fffffff00a934b94: ldr	x0, [x21, #3648]
fffffff00a934b98: cbz	x0, 0xfffffff00a934bb4
fffffff00a934b9c: mov	w1, #0xb                   	// #11
fffffff00a934ba0: mov	w2, #0x1f                  	// #31
fffffff00a934ba4: mov	x3, #0x0                   	// #0
fffffff00a934ba8: bl	0xfffffff00b000b4c                                    ; @0xfffffff00b000b4c
fffffff00a934bac: ldr	x4, [x21, #3648]
fffffff00a934bb0: b	0xfffffff00a934bb8                                     ; @0xfffffff00a934bb8
fffffff00a934bb4: mov	x4, #0x0                   	// #0
fffffff00a934bb8: ldr	x2, [x19, #3640]
fffffff00a934bbc: ldr	x3, [x20, #3664]
fffffff00a934bc0: mov	x0, #0xfffffc000           	// #68719460352
fffffff00a934bc4: mov	x1, #0xfffff0000           	// #68719411200
fffffff00a934bc8: movk	x1, #0x4000
fffffff00a934bcc: mov	w5, #0x1                   	// #1
fffffff00a934bd0: bl	0xfffffff00a934c38                                    ; @0xfffffff00a934c38
fffffff00a934bd4: adrp	x8, 0xfffffff007cf4000
fffffff00a934bd8: str	x0, [x8, #3976]
fffffff00a934bdc: ldr	x2, [x19, #3640]
fffffff00a934be0: ldr	x3, [x20, #3664]
fffffff00a934be4: mov	w0, #0xffff4000            	// #-49152
fffffff00a934be8: mov	w1, #0xffffc000            	// #-16384
fffffff00a934bec: mov	x4, #0x0                   	// #0
fffffff00a934bf0: mov	w5, #0x0                   	// #0
fffffff00a934bf4: bl	0xfffffff00a934c38                                    ; @0xfffffff00a934c38
fffffff00a934bf8: adrp	x8, 0xfffffff007cf4000
fffffff00a934bfc: str	x0, [x8, #3984]
fffffff00a934c00: ldr	x2, [x19, #3640]
fffffff00a934c04: ldr	x3, [x20, #3664]
fffffff00a934c08: ldr	x4, [x21, #3648]
fffffff00a934c0c: mov	x0, #0xfffffc000           	// #68719460352
fffffff00a934c10: mov	x1, #0xfffff0000           	// #68719411200
fffffff00a934c14: movk	x1, #0x4000
fffffff00a934c18: mov	w5, #0x9                   	// #9
fffffff00a934c1c: bl	0xfffffff00a934c38                                    ; @0xfffffff00a934c38
fffffff00a934c20: adrp	x8, 0xfffffff007cf4000
fffffff00a934c24: str	x0, [x8, #3992]
fffffff00a934c28: ldp	x29, x30, [sp, #32]
fffffff00a934c2c: ldp	x20, x19, [sp, #16]
fffffff00a934c30: ldp	x22, x21, [sp], #48
fffffff00a934c34: retab
fffffff00a934c38: pacibsp
fffffff00a934c3c: sub	sp, sp, #0x140
fffffff00a934c40: stp	d9, d8, [sp, #208]
fffffff00a934c44: stp	x28, x27, [sp, #224]
fffffff00a934c48: stp	x26, x25, [sp, #240]
fffffff00a934c4c: stp	x24, x23, [sp, #256]
fffffff00a934c50: stp	x22, x21, [sp, #272]
fffffff00a934c54: stp	x20, x19, [sp, #288]
fffffff00a934c58: stp	x29, x30, [sp, #304]
fffffff00a934c5c: add	x29, sp, #0x130
fffffff00a934c60: stp	x3, x4, [sp, #80]
fffffff00a934c64: stp	x1, x2, [sp, #64]
fffffff00a934c68: mov	x20, x0
fffffff00a934c6c: sub	x3, x29, #0x90
fffffff00a934c70: mov	x0, #0x0                   	// #0
fffffff00a934c74: mov	x1, #0x0                   	// #0
fffffff00a934c78: mov	x2, x5
fffffff00a934c7c: bl	0xfffffff00a9350a0                                    ; pmap_create_options_internal
fffffff00a934c80: mov	x28, x0
fffffff00a934c84: add	x8, x0, #0x20
fffffff00a934c88: mov	w9, #0x20                  	// #32
fffffff00a934c8c: cmp	x0, #0x0
fffffff00a934c90: csel	x8, x9, x8, eq	// eq = none
fffffff00a934c94: csel	x0, xzr, x0, eq	// eq = none
fffffff00a934c98: ldr	x23, [x8]
fffffff00a934c9c: ldr	w3, [x23, #68]
fffffff00a934ca0: mov	x1, x20
fffffff00a934ca4: mov	w2, #0x0                   	// #0
fffffff00a934ca8: bl	0xfffffff00a9305e0                                    ; pmap_expand
fffffff00a934cac: mov	x22, #0x0                   	// #0
fffffff00a934cb0: ldp	w24, w8, [x23, #68]
fffffff00a934cb4: cmp	w24, w8
fffffff00a934cb8: b.cs	0xfffffff00a934f80  // b.hs, b.nlast
fffffff00a934cbc: mov	x22, #0x0                   	// #0
fffffff00a934cc0: sub	x8, x29, #0x90
fffffff00a934cc4: add	x9, x8, #0x10
fffffff00a934cc8: add	x8, x8, #0x18
fffffff00a934ccc: stp	x8, x9, [sp, #104]
fffffff00a934cd0: adrp	x8, 0xfffffff00700d000
fffffff00a934cd4: ldr	d8, [x8, #2464]
fffffff00a934cd8: mov	w25, #0x4000                	// #16384
fffffff00a934cdc: str	x20, [sp, #96]
fffffff00a934ce0: str	x28, [sp, #120]
fffffff00a934ce4: b	0xfffffff00a934cf8                                     ; @0xfffffff00a934cf8
fffffff00a934ce8: ldr	w8, [x23, #72]
fffffff00a934cec: cmp	x24, x8
fffffff00a934cf0: mov	w25, #0x4000                	// #16384
fffffff00a934cf4: b.cs	0xfffffff00a934f80  // b.hs, b.nlast
fffffff00a934cf8: mov	x26, x24
fffffff00a934cfc: str	xzr, [sp, #152]
