fffffff00a94197c: pacibsp
fffffff00a941980: sub	sp, sp, #0x60
fffffff00a941984: stp	x22, x21, [sp, #48]
fffffff00a941988: stp	x20, x19, [sp, #64]
fffffff00a94198c: stp	x29, x30, [sp, #80]
fffffff00a941990: add	x29, sp, #0x50
fffffff00a941994: str	xzr, [sp, #40]
fffffff00a941998: cmn	x2, x3
fffffff00a94199c: b.cs	0xfffffff00a9419fc  // b.hs, b.nlast
fffffff00a9419a0: mov	x19, x4
fffffff00a9419a4: mov	x20, x1
fffffff00a9419a8: mov	x21, x0
fffffff00a9419ac: str	xzr, [sp, #32]
fffffff00a9419b0: add	x8, sp, #0x28
fffffff00a9419b4: ldr	x9, [x0, #32]
fffffff00a9419b8: add	x4, sp, #0x20
fffffff00a9419bc: orr	x5, x8, #0x4
fffffff00a9419c0: mov	x17, #0x7813                	// #30739
fffffff00a9419c4: blraa	x9, x17
fffffff00a9419c8: str	w0, [sp, #40]
fffffff00a9419cc: cbnz	w0, 0xfffffff00a9419e4
fffffff00a9419d0: ldr	x8, [sp, #32]
fffffff00a9419d4: str	x21, [x8]
fffffff00a9419d8: ldr	x8, [sp, #32]
fffffff00a9419dc: str	x20, [x8, #8]
fffffff00a9419e0: str	x8, [x19]
fffffff00a9419e4: ldr	w0, [sp, #40]
fffffff00a9419e8: ldp	x29, x30, [sp, #80]
fffffff00a9419ec: ldp	x20, x19, [sp, #64]
fffffff00a9419f0: ldp	x22, x21, [sp, #48]
fffffff00a9419f4: add	sp, sp, #0x60
fffffff00a9419f8: retab
fffffff00a9419fc: mov	w8, #0x395a                	// #14682
fffffff00a941a00: adrp	x9, 0xfffffff007054000
fffffff00a941a04: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a941a08: adrp	x10, 0xfffffff007055000
fffffff00a941a0c: add	x10, x10, #0x321                                     ; STR "pmap_iommu_init_internal" @0xfffffff007055321
fffffff00a941a10: stp	x9, x8, [sp, #8]
fffffff00a941a14: str	x10, [sp]
fffffff00a941a18: adrp	x0, 0xfffffff007055000
fffffff00a941a1c: add	x0, x0, #0x2ff                                       ; STR "%s: in_params wraps around @%s:%d" @0xfffffff0070552ff
fffffff00a941a20: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a941a24: pacibsp
fffffff00a941a28: sub	sp, sp, #0x20
fffffff00a941a2c: stp	x29, x30, [sp, #16]
fffffff00a941a30: add	x29, sp, #0x10
fffffff00a941a34: str	xzr, [sp, #8]
fffffff00a941a38: add	x8, sp, #0x8
fffffff00a941a3c: ldr	x9, [x0]
fffffff00a941a40: ldr	x9, [x9, #40]
fffffff00a941a44: orr	x5, x8, #0x4
fffffff00a941a48: mov	x17, #0x3e34                	// #15924
fffffff00a941a4c: blraa	x9, x17
fffffff00a941a50: ldp	x29, x30, [sp, #16]
fffffff00a941a54: add	sp, sp, #0x20
fffffff00a941a58: retab
fffffff00a941a5c: pacibsp
fffffff00a941a60: sub	sp, sp, #0x60
fffffff00a941a64: stp	x29, x30, [sp, #80]
fffffff00a941a68: add	x29, sp, #0x50
fffffff00a941a6c: mov	x5, x4
fffffff00a941a70: stp	xzr, xzr, [sp, #24]
fffffff00a941a74: str	xzr, [sp, #40]
fffffff00a941a78: stur	xzr, [x29, #-8]
fffffff00a941a7c: cbz	x1, 0xfffffff00a941aa4
fffffff00a941a80: mov	w8, #0x28                  	// #40
fffffff00a941a84: umulh	x8, x2, x8
fffffff00a941a88: cmp	xzr, x8
fffffff00a941a8c: cset	w9, ne	// ne = any
fffffff00a941a90: add	x8, x2, x2, lsl #2
fffffff00a941a94: cmn	x1, x8, lsl #3
fffffff00a941a98: cset	w8, cs	// cs = hs, nlast
fffffff00a941a9c: tbnz	w9, #0, 0xfffffff00a941b08
fffffff00a941aa0: cbnz	w8, 0xfffffff00a941b08
fffffff00a941aa4: ldr	x8, [sp, #40]
fffffff00a941aa8: stur	x8, [x29, #-32]
fffffff00a941aac: ldr	x8, [sp, #32]
fffffff00a941ab0: stur	x8, [x29, #-24]
fffffff00a941ab4: ldr	x8, [sp, #24]
fffffff00a941ab8: stur	x8, [x29, #-16]
fffffff00a941abc: sub	x8, x29, #0x8
fffffff00a941ac0: ldr	x9, [x0]
fffffff00a941ac4: ldr	x9, [x9, #48]
fffffff00a941ac8: sub	x4, x29, #0x20
fffffff00a941acc: orr	x6, x8, #0x4
fffffff00a941ad0: mov	x17, #0x325e                	// #12894
fffffff00a941ad4: blraa	x9, x17
fffffff00a941ad8: stur	w0, [x29, #-8]
fffffff00a941adc: cbz	w0, 0xfffffff00a941af8
fffffff00a941ae0: ldur	x8, [x29, #-32]
fffffff00a941ae4: str	x8, [sp, #40]
fffffff00a941ae8: ldur	x8, [x29, #-24]
fffffff00a941aec: str	x8, [sp, #32]
fffffff00a941af0: ldur	x8, [x29, #-16]
fffffff00a941af4: str	x8, [sp, #24]
fffffff00a941af8: ldur	w0, [x29, #-8]
fffffff00a941afc: ldp	x29, x30, [sp, #80]
fffffff00a941b00: add	sp, sp, #0x60
fffffff00a941b04: retab
fffffff00a941b08: mov	w8, #0x39a7                	// #14759
fffffff00a941b0c: adrp	x9, 0xfffffff007054000
fffffff00a941b10: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a941b14: adrp	x10, 0xfffffff007055000
fffffff00a941b18: add	x10, x10, #0x35a                                     ; STR "pmap_iommu_map_internal" @0xfffffff00705535a
fffffff00a941b1c: stp	x9, x8, [sp, #8]
fffffff00a941b20: str	x10, [sp]
fffffff00a941b24: adrp	x0, 0xfffffff007055000
fffffff00a941b28: add	x0, x0, #0x33a                                       ; STR "%s: in_segs wraps around @%s:%d" @0xfffffff00705533a
fffffff00a941b2c: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a941b30: pacibsp
fffffff00a941b34: sub	sp, sp, #0x60
fffffff00a941b38: stp	x29, x30, [sp, #80]
fffffff00a941b3c: add	x29, sp, #0x50
fffffff00a941b40: mov	x5, x4
fffffff00a941b44: stp	xzr, xzr, [sp, #32]
fffffff00a941b48: stur	xzr, [x29, #-32]
fffffff00a941b4c: cbz	x1, 0xfffffff00a941b74
fffffff00a941b50: mov	w8, #0x28                  	// #40
fffffff00a941b54: umulh	x8, x2, x8
fffffff00a941b58: cmp	xzr, x8
fffffff00a941b5c: cset	w9, ne	// ne = any
fffffff00a941b60: add	x8, x2, x2, lsl #2
fffffff00a941b64: cmn	x1, x8, lsl #3
fffffff00a941b68: cset	w8, cs	// cs = hs, nlast
fffffff00a941b6c: tbnz	w9, #0, 0xfffffff00a941bc8
fffffff00a941b70: cbnz	w8, 0xfffffff00a941bc8
fffffff00a941b74: ldur	x8, [x29, #-32]
fffffff00a941b78: stur	x8, [x29, #-24]
fffffff00a941b7c: ldr	x8, [sp, #40]
fffffff00a941b80: stur	x8, [x29, #-16]
fffffff00a941b84: ldr	x8, [sp, #32]
fffffff00a941b88: stur	x8, [x29, #-8]
fffffff00a941b8c: ldr	x8, [x0]
fffffff00a941b90: ldr	x8, [x8, #56]
fffffff00a941b94: sub	x4, x29, #0x18
fffffff00a941b98: mov	x17, #0xfc0b                	// #64523
fffffff00a941b9c: blraa	x8, x17
fffffff00a941ba0: cbz	w0, 0xfffffff00a941bbc
fffffff00a941ba4: ldur	x8, [x29, #-24]
fffffff00a941ba8: stur	x8, [x29, #-32]
fffffff00a941bac: ldur	x8, [x29, #-16]
fffffff00a941bb0: str	x8, [sp, #40]
fffffff00a941bb4: ldur	x8, [x29, #-8]
fffffff00a941bb8: str	x8, [sp, #32]
fffffff00a941bbc: ldp	x29, x30, [sp, #80]
fffffff00a941bc0: add	sp, sp, #0x60
fffffff00a941bc4: retab
fffffff00a941bc8: mov	w8, #0x39df                	// #14815
fffffff00a941bcc: adrp	x9, 0xfffffff007054000
fffffff00a941bd0: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a941bd4: adrp	x10, 0xfffffff007055000
fffffff00a941bd8: add	x10, x10, #0x372                                     ; STR "pmap_iommu_unmap_internal" @0xfffffff007055372
fffffff00a941bdc: stp	x9, x8, [sp, #8]
fffffff00a941be0: str	x10, [sp]
fffffff00a941be4: adrp	x0, 0xfffffff007055000
fffffff00a941be8: add	x0, x0, #0x33a                                       ; STR "%s: in_segs wraps around @%s:%d" @0xfffffff00705533a
fffffff00a941bec: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a941bf0: bti	c
fffffff00a941bf4: ldr	x8, [x0]
fffffff00a941bf8: ldr	x16, [x8, #64]
fffffff00a941bfc: mov	x17, #0x335e                	// #13150
fffffff00a941c00: braa	x16, x17
fffffff00a941c04: pacibsp
fffffff00a941c08: sub	sp, sp, #0x30
fffffff00a941c0c: stp	x29, x30, [sp, #32]
fffffff00a941c10: add	x29, sp, #0x20
fffffff00a941c14: cmn	x2, x3
fffffff00a941c18: b.cs	0xfffffff00a941c40  // b.hs, b.nlast
fffffff00a941c1c: cmn	x4, x5
fffffff00a941c20: b.cs	0xfffffff00a941c68  // b.hs, b.nlast
fffffff00a941c24: ldr	x8, [x0]
fffffff00a941c28: ldr	x16, [x8, #72]
fffffff00a941c2c: ldp	x29, x30, [sp, #32]
fffffff00a941c30: add	sp, sp, #0x30
fffffff00a941c34: autibsp
fffffff00a941c38: mov	x17, #0x5070                	// #20592
fffffff00a941c3c: braa	x16, x17
fffffff00a941c40: mov	w8, #0x3a34                	// #14900
fffffff00a941c44: adrp	x9, 0xfffffff007054000
fffffff00a941c48: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a941c4c: adrp	x10, 0xfffffff007055000
fffffff00a941c50: add	x10, x10, #0x3ac                                     ; STR "pmap_iommu_ioctl_internal" @0xfffffff0070553ac
fffffff00a941c54: stp	x9, x8, [sp, #8]
fffffff00a941c58: str	x10, [sp]
fffffff00a941c5c: adrp	x0, 0xfffffff007055000
fffffff00a941c60: add	x0, x0, #0x38c                                       ; STR "%s: in_data wraps around @%s:%d" @0xfffffff00705538c
fffffff00a941c64: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a941c68: mov	w8, #0x3a37                	// #14903
fffffff00a941c6c: adrp	x9, 0xfffffff007054000
fffffff00a941c70: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a941c74: adrp	x10, 0xfffffff007055000
fffffff00a941c78: add	x10, x10, #0x3ac                                     ; STR "pmap_iommu_ioctl_internal" @0xfffffff0070553ac
fffffff00a941c7c: stp	x9, x8, [sp, #8]
fffffff00a941c80: str	x10, [sp]
fffffff00a941c84: adrp	x0, 0xfffffff007055000
fffffff00a941c88: add	x0, x0, #0x3c6                                       ; STR "%s: out_data wraps around @%s:%d" @0xfffffff0070553c6
fffffff00a941c8c: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a941c90: pacibsp
fffffff00a941c94: sub	sp, sp, #0xe0
fffffff00a941c98: stp	x28, x27, [sp, #128]
fffffff00a941c9c: stp	x26, x25, [sp, #144]
fffffff00a941ca0: stp	x24, x23, [sp, #160]
fffffff00a941ca4: stp	x22, x21, [sp, #176]
fffffff00a941ca8: stp	x20, x19, [sp, #192]
fffffff00a941cac: stp	x29, x30, [sp, #208]
fffffff00a941cb0: add	x29, sp, #0xd0
fffffff00a941cb4: mov	x21, x3
fffffff00a941cb8: mov	x23, x2
fffffff00a941cbc: mov	x22, x1
fffffff00a941cc0: mov	x20, x0
fffffff00a941cc4: str	xzr, [sp, #56]
fffffff00a941cc8: add	x0, sp, #0x38
fffffff00a941ccc: mov	w1, #0x0                   	// #0
fffffff00a941cd0: bl	0xfffffff00a9437b8                                    ; @0xfffffff00a9437b8
fffffff00a941cd4: ldr	x19, [sp, #56]
fffffff00a941cd8: tst	x19, #0x3fff
fffffff00a941cdc: b.ne	0xfffffff00a942014  // b.any
fffffff00a941ce0: mov	x0, #0x0                   	// #0
fffffff00a941ce4: mov	w1, #0x0                   	// #0
fffffff00a941ce8: bl	0xfffffff00a945228                                    ; ptd_alloc_unlinked
fffffff00a941cec: mov	x24, x0
fffffff00a941cf0: lsr	x0, x19, #14
fffffff00a941cf4: adrp	x8, 0xfffffff007d18000
fffffff00a941cf8: ldr	w8, [x8]
fffffff00a941cfc: adrp	x9, 0xfffffff007cf2000
fffffff00a941d00: ldr	w9, [x9, #1880]
fffffff00a941d04: add	w9, w9, w8
fffffff00a941d08: cmp	w9, w0
fffffff00a941d0c: b.ls	0xfffffff00a942040  // b.plast
fffffff00a941d10: subs	w8, w0, w8
fffffff00a941d14: b.cc	0xfffffff00a942048  // b.lo, b.ul, b.last
fffffff00a941d18: adrp	x9, 0xfffffff007d18000
fffffff00a941d1c: ldr	x9, [x9, #16]
fffffff00a941d20: add	x25, x9, x8, lsl #6
fffffff00a941d24: mrs	x27, tpidr_el1
fffffff00a941d28: ldr	w8, [x27, #448]
fffffff00a941d2c: cbz	w8, 0xfffffff00a941d38
fffffff00a941d30: mov	w8, #0x0                   	// #0
fffffff00a941d34: b	0xfffffff00a941d48                                     ; @0xfffffff00a941d48
fffffff00a941d38: mrs	x8, daif
fffffff00a941d3c: mvn	w8, w8
fffffff00a941d40: tst	x8, #0x1c0
fffffff00a941d44: cset	w8, ne	// ne = any
fffffff00a941d48: add	x9, sp, #0x58
fffffff00a941d4c: adrp	x16, 0xfffffff00b368000
fffffff00a941d50: add	x16, x16, #0xce0                                     ; ADDR 0xfffffff00b368ce0
fffffff00a941d54: mov	x17, x9
fffffff00a941d58: movk	x17, #0x6ae1, lsl #48
fffffff00a941d5c: pacda	x16, x17
fffffff00a941d60: stp	x25, x16, [sp, #80]
fffffff00a941d64: adrp	x10, 0xfffffff00700d000
fffffff00a941d68: ldr	d0, [x10, #2464]
fffffff00a941d6c: str	d0, [sp, #96]
fffffff00a941d70: add	x10, x9, #0x10
fffffff00a941d74: adrp	x16, 0xfffffff00a931000
fffffff00a941d78: add	x16, x16, #0x218                                     ; ADDR 0xfffffff00a931218
fffffff00a941d7c: pacia	x16, x10
fffffff00a941d80: str	x16, [sp, #104]
fffffff00a941d84: add	x9, x9, #0x18
fffffff00a941d88: adrp	x16, 0xfffffff007cf4000
fffffff00a941d8c: add	x16, x16, #0xfb0                                     ; ADDR 0xfffffff007cf4fb0
fffffff00a941d90: mov	x17, x9
fffffff00a941d94: movk	x17, #0xc0bb, lsl #48
fffffff00a941d98: pacda	x16, x17
fffffff00a941d9c: str	x16, [sp, #112]
fffffff00a941da0: strb	w8, [sp, #120]
fffffff00a941da4: stp	xzr, xzr, [sp, #64]
fffffff00a941da8: adrp	x26, 0xfffffff007cf5000
fffffff00a941dac: add	x26, x26, #0xc0                                      ; ADDR 0xfffffff007cf50c0
fffffff00a941db0: add	x0, x25, #0x34
fffffff00a941db4: add	x3, sp, #0x58
fffffff00a941db8: mov	w1, #0x1d                  	// #29
fffffff00a941dbc: mov	x2, x26
fffffff00a941dc0: bl	0xfffffff00a7ec2dc                                    ; @0xfffffff00a7ec2dc
fffffff00a941dc4: cbz	w0, 0xfffffff00a941db0
fffffff00a941dc8: ldur	x9, [x25, #48]
fffffff00a941dcc: tbz	x9, #54, 0xfffffff00a941dfc
fffffff00a941dd0: add	x0, x25, #0x30
fffffff00a941dd4: mov	w1, #0x0                   	// #0
fffffff00a941dd8: bl	0xfffffff00a806ab4                                    ; assert_wait
fffffff00a941ddc: add	x0, x25, #0x34
fffffff00a941de0: mov	w1, #0x1d                  	// #29
fffffff00a941de4: bl	0xfffffff00a7ec3f8                                    ; @0xfffffff00a7ec3f8
fffffff00a941de8: mov	x0, #0x0                   	// #0
fffffff00a941dec: mov	x1, #0x0                   	// #0
fffffff00a941df0: mov	w2, #0x0                   	// #0
fffffff00a941df4: bl	0xfffffff00a807854                                    ; @0xfffffff00a807854
fffffff00a941df8: b	0xfffffff00a941db0                                     ; @0xfffffff00a941db0
fffffff00a941dfc: mov	w8, #0x0                   	// #0
fffffff00a941e00: mov	x11, #0x0                   	// #0
fffffff00a941e04: str	x9, [sp, #64]
fffffff00a941e08: ldr	w9, [x27, #448]
fffffff00a941e0c: add	w9, w9, #0x1
fffffff00a941e10: str	w9, [x27, #448]
fffffff00a941e14: adrp	x25, 0xfffffff00b2fc000
fffffff00a941e18: add	x25, x25, #0x0                                       ; ADDR 0xfffffff00b2fc000
fffffff00a941e1c: ldr	x9, [x27, #432]
fffffff00a941e20: add	x9, x25, x9, asr #16
fffffff00a941e24: adrp	x28, 0xfffffff007d4f000
fffffff00a941e28: add	x28, x28, #0x500                                     ; ADDR 0xfffffff007d4f500
fffffff00a941e2c: ldp	x12, x10, [x28]
fffffff00a941e30: mov	w13, #0x1280                	// #4736
fffffff00a941e34: add	x13, x9, x13
fffffff00a941e38: adrp	x14, 0xfffffff00b2f8000
fffffff00a941e3c: add	x14, x14, #0x0                                       ; ADDR 0xfffffff00b2f8000
fffffff00a941e40: adrp	x15, 0xfffffff00b2ff000
fffffff00a941e44: add	x15, x15, #0x8c0                                     ; ADDR 0xfffffff00b2ff8c0
fffffff00a941e48: mov	w16, #0x3fff                	// #16383
fffffff00a941e4c: sub	x14, x15, x14
fffffff00a941e50: add	x14, x14, x16
fffffff00a941e54: and	x26, x14, #0xffffffffffffc000
fffffff00a941e58: sub	x15, x12, x26
fffffff00a941e5c: mov	w14, #0x1                   	// #1
fffffff00a941e60: add	x11, x11, x25
fffffff00a941e64: ldr	x11, [x11, #4720]
fffffff00a941e68: str	x11, [x13, w8, uxtw #3]
fffffff00a941e6c: orr	w16, w14, #0x2
fffffff00a941e70: cmp	x11, #0x0
fffffff00a941e74: csel	w14, w14, w16, eq	// eq = none
fffffff00a941e78: add	w8, w8, #0x1
fffffff00a941e7c: mov	x11, x12
fffffff00a941e80: add	x12, x12, x26
fffffff00a941e84: add	x15, x15, x26
fffffff00a941e88: cmp	x15, x10
fffffff00a941e8c: b.ls	0xfffffff00a941e60  // b.plast
fffffff00a941e90: mov	w8, #0x12c0                	// #4800
fffffff00a941e94: add	x8, x9, x8
fffffff00a941e98: strb	w14, [x8]
fffffff00a941e9c: dmb	ishld
fffffff00a941ea0: ubfiz	x8, x20, #3, #32
fffffff00a941ea4: mov	w9, w22
fffffff00a941ea8: orr	x8, x8, x9, lsl #11
fffffff00a941eac: stp	x8, x23, [x24]
fffffff00a941eb0: ldr	x8, [sp, #64]
fffffff00a941eb4: mov	x9, #0x64c0000000000000    	// #7259802599321239552
fffffff00a941eb8: and	x8, x8, x9
fffffff00a941ebc: mov	x9, #0xfffffffffffffffc    	// #-4
fffffff00a941ec0: movk	x9, #0x9b3f, lsl #48
fffffff00a941ec4: and	x9, x24, x9
fffffff00a941ec8: orr	x8, x9, x8
fffffff00a941ecc: orr	x8, x8, #0x3
fffffff00a941ed0: str	x8, [sp, #64]
fffffff00a941ed4: add	x0, sp, #0x40
fffffff00a941ed8: bl	0xfffffff00a931240                                    ; @0xfffffff00a931240
fffffff00a941edc: ldr	w8, [x27, #448]
fffffff00a941ee0: cbz	w8, 0xfffffff00a942010
fffffff00a941ee4: subs	w8, w8, #0x1
fffffff00a941ee8: str	w8, [x27, #448]
fffffff00a941eec: b.ne	0xfffffff00a941efc  // b.any
fffffff00a941ef0: ldr	x8, [x27, #440]
fffffff00a941ef4: ldrb	w8, [x8, #76]
fffffff00a941ef8: tbnz	w8, #2, 0xfffffff00a942054
fffffff00a941efc: ldr	x8, [x27, #432]
fffffff00a941f00: add	x10, x25, x8, asr #16
fffffff00a941f04: mov	w8, #0x12c0                	// #4800
fffffff00a941f08: add	x8, x10, x8
fffffff00a941f0c: ldrb	w9, [x8]
fffffff00a941f10: strb	wzr, [x8]
fffffff00a941f14: tbnz	w9, #1, 0xfffffff00a941f40
fffffff00a941f18: ldr	w8, [x27, #448]
fffffff00a941f1c: cbz	w8, 0xfffffff00a942010
fffffff00a941f20: subs	w8, w8, #0x1
fffffff00a941f24: str	w8, [x27, #448]
fffffff00a941f28: b.ne	0xfffffff00a941fc0  // b.any
fffffff00a941f2c: ldr	x8, [x27, #440]
fffffff00a941f30: ldrb	w8, [x8, #76]
fffffff00a941f34: tbz	w8, #2, 0xfffffff00a941fc0
fffffff00a941f38: bl	0xfffffff00a956aa8                                    ; @0xfffffff00a956aa8
fffffff00a941f3c: b	0xfffffff00a941fc0                                     ; @0xfffffff00a941fc0
fffffff00a941f40: mov	w12, #0x0                   	// #0
fffffff00a941f44: ldp	x9, x8, [x28]
fffffff00a941f48: mov	w11, #0x1280                	// #4736
fffffff00a941f4c: add	x10, x10, x11
fffffff00a941f50: mov	w11, #0x1270                	// #4720
fffffff00a941f54: mov	x13, x25
fffffff00a941f58: b	0xfffffff00a941f74                                     ; @0xfffffff00a941f74
fffffff00a941f5c: clrex
fffffff00a941f60: add	w12, w12, #0x1
fffffff00a941f64: add	x13, x9, x25
fffffff00a941f68: cmp	x9, x8
fffffff00a941f6c: add	x9, x9, x26
fffffff00a941f70: b.hi	0xfffffff00a941f9c  // b.pmore
fffffff00a941f74: ldr	x14, [x10, w12, uxtw #3]
fffffff00a941f78: mov	w12, w12
fffffff00a941f7c: cbz	x14, 0xfffffff00a941f60
fffffff00a941f80: add	x13, x13, x11
fffffff00a941f84: ldxr	x14, [x13]
fffffff00a941f88: ldr	x15, [x10, x12, lsl #3]
fffffff00a941f8c: cmp	x14, x15
fffffff00a941f90: b.ne	0xfffffff00a941f5c  // b.any
fffffff00a941f94: wfe
fffffff00a941f98: b	0xfffffff00a941f84                                     ; @0xfffffff00a941f84
fffffff00a941f9c: ldr	w8, [x27, #448]
fffffff00a941fa0: cbz	w8, 0xfffffff00a942010
fffffff00a941fa4: subs	w8, w8, #0x1
fffffff00a941fa8: str	w8, [x27, #448]
fffffff00a941fac: b.ne	0xfffffff00a941fbc  // b.any
fffffff00a941fb0: ldr	x8, [x27, #440]
fffffff00a941fb4: ldrb	w8, [x8, #76]
fffffff00a941fb8: tbnz	w8, #2, 0xfffffff00a94205c
fffffff00a941fbc: dmb	ishld
fffffff00a941fc0: mov	w20, w20
fffffff00a941fc4: orr	x3, x20, x21, lsl #32
fffffff00a941fc8: mov	x0, x19
fffffff00a941fcc: mov	w1, #0xb                   	// #11
fffffff00a941fd0: mov	w2, #0x18                  	// #24
fffffff00a941fd4: bl	0xfffffff00b000b4c                                    ; @0xfffffff00b000b4c
fffffff00a941fd8: adrp	x8, 0xfffffff00b33c000
fffffff00a941fdc: add	x8, x8, #0xc58                                       ; ADDR 0xfffffff00b33cc58
fffffff00a941fe0: add	x8, x8, x20, lsl #2
fffffff00a941fe4: mov	w9, #0x1                   	// #1
fffffff00a941fe8: ldadd	w9, w8, [x8]
fffffff00a941fec: ldr	x0, [sp, #56]
fffffff00a941ff0: ldp	x29, x30, [sp, #208]
fffffff00a941ff4: ldp	x20, x19, [sp, #192]
fffffff00a941ff8: ldp	x22, x21, [sp, #176]
fffffff00a941ffc: ldp	x24, x23, [sp, #160]
fffffff00a942000: ldp	x26, x25, [sp, #144]
fffffff00a942004: ldp	x28, x27, [sp, #128]
fffffff00a942008: add	sp, sp, #0xe0
fffffff00a94200c: retab
fffffff00a942010: bl	0xfffffff00b019758                                    ; _enable_preemption_underflow
fffffff00a942014: mov	w8, #0x3a75                	// #14965
fffffff00a942018: adrp	x9, 0xfffffff007054000
fffffff00a94201c: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942020: stp	x9, x8, [sp, #32]
fffffff00a942024: adrp	x8, 0xfffffff007056000
fffffff00a942028: add	x8, x8, #0x271                                       ; STR "pmap_mark_page_as_iommu" @0xfffffff007056271
fffffff00a94202c: stp	x20, x22, [sp, #16]
fffffff00a942030: stp	x8, x19, [sp]
fffffff00a942034: adrp	x0, 0xfffffff007056000
fffffff00a942038: add	x0, x0, #0x228                                       ; STR "%s: pa 0x%llx for iommu driver %u (token %#x) is not page-aligned @%s:%d" @0xfffffff007056228
fffffff00a94203c: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942040: mov	x25, #0x0                   	// #0
fffffff00a942044: b	0xfffffff00a941d24                                     ; @0xfffffff00a941d24
fffffff00a942048: bl	0xfffffff00a8e7c34                                    ; vm_page_find_canonical_radix
fffffff00a94204c: mov	x25, x0
fffffff00a942050: b	0xfffffff00a941d24                                     ; @0xfffffff00a941d24
fffffff00a942054: bl	0xfffffff00a956aa8                                    ; @0xfffffff00a956aa8
fffffff00a942058: b	0xfffffff00a941efc                                     ; @0xfffffff00a941efc
fffffff00a94205c: bl	0xfffffff00a956aa8                                    ; @0xfffffff00a956aa8
fffffff00a942060: b	0xfffffff00a941fbc                                     ; @0xfffffff00a941fbc
fffffff00a942064: pacibsp
fffffff00a942068: sub	sp, sp, #0xb0
fffffff00a94206c: stp	x24, x23, [sp, #112]
fffffff00a942070: stp	x22, x21, [sp, #128]
fffffff00a942074: stp	x20, x19, [sp, #144]
fffffff00a942078: stp	x29, x30, [sp, #160]
fffffff00a94207c: add	x29, sp, #0xa0
fffffff00a942080: mov	x20, x2
fffffff00a942084: mov	x22, x1
fffffff00a942088: mov	x19, x0
fffffff00a94208c: lsr	x0, x2, #14
fffffff00a942090: adrp	x8, 0xfffffff007d18000
fffffff00a942094: ldr	w8, [x8]
fffffff00a942098: adrp	x9, 0xfffffff007cf2000
fffffff00a94209c: ldr	w9, [x9, #1880]
fffffff00a9420a0: add	w9, w9, w8
fffffff00a9420a4: cmp	w9, w0
fffffff00a9420a8: b.ls	0xfffffff00a9422a0  // b.plast
fffffff00a9420ac: subs	w8, w0, w8
fffffff00a9420b0: b.cc	0xfffffff00a9422a8  // b.lo, b.ul, b.last
fffffff00a9420b4: adrp	x9, 0xfffffff007d18000
fffffff00a9420b8: ldr	x9, [x9, #16]
fffffff00a9420bc: add	x21, x9, x8, lsl #6
fffffff00a9420c0: ldr	x8, [x21, #48]
fffffff00a9420c4: adrp	x9, 0xfffffff007d18000
fffffff00a9420c8: ldr	x9, [x9, #3568]
fffffff00a9420cc: adrp	x10, 0xfffffff007d18000
fffffff00a9420d0: ldr	x10, [x10, #3576]
fffffff00a9420d4: and	x11, x8, #0x7
fffffff00a9420d8: cmp	x20, x9
fffffff00a9420dc: ccmp	x20, x10, #0x2, cs	// cs = hs, nlast
fffffff00a9420e0: ccmp	x11, #0x3, #0x0, cc	// cc = lo, ul, last
fffffff00a9420e4: b.ne	0xfffffff00a942274  // b.any
fffffff00a9420e8: and	x8, x8, #0xfffffffffffffff8
fffffff00a9420ec: mov	x9, #0x64c0000000000000    	// #7259802599321239552
fffffff00a9420f0: orr	x0, x8, x9
fffffff00a9420f4: ldr	x8, [x0]
fffffff00a9420f8: lsr	w9, w8, #3
fffffff00a9420fc: lsr	x8, x8, #11
fffffff00a942100: cmp	w19, w9, uxtb
fffffff00a942104: ccmp	w22, w8, #0x0, eq	// eq = none
fffffff00a942108: b.ne	0xfffffff00a9422b4  // b.any
fffffff00a94210c: ldr	x8, [x0, #16]
fffffff00a942110: ldrh	w8, [x8]
fffffff00a942114: cbnz	w8, 0xfffffff00a9422e0
fffffff00a942118: str	xzr, [x0]
fffffff00a94211c: bl	0xfffffff00a945460                                    ; @0xfffffff00a945460
fffffff00a942120: mrs	x23, tpidr_el1
fffffff00a942124: ldr	w8, [x23, #448]
fffffff00a942128: cbz	w8, 0xfffffff00a942134
fffffff00a94212c: mov	w8, #0x0                   	// #0
fffffff00a942130: b	0xfffffff00a942144                                     ; @0xfffffff00a942144
fffffff00a942134: mrs	x8, daif
fffffff00a942138: mvn	w8, w8
fffffff00a94213c: tst	x8, #0x1c0
fffffff00a942140: cset	w8, ne	// ne = any
fffffff00a942144: add	x9, sp, #0x48
fffffff00a942148: adrp	x16, 0xfffffff00b368000
fffffff00a94214c: add	x16, x16, #0xce0                                     ; ADDR 0xfffffff00b368ce0
fffffff00a942150: mov	x17, x9
fffffff00a942154: movk	x17, #0x6ae1, lsl #48
fffffff00a942158: pacda	x16, x17
fffffff00a94215c: stp	x21, x16, [sp, #64]
fffffff00a942160: adrp	x10, 0xfffffff00700d000
fffffff00a942164: ldr	d0, [x10, #2464]
fffffff00a942168: str	d0, [sp, #80]
fffffff00a94216c: add	x10, x9, #0x10
fffffff00a942170: adrp	x16, 0xfffffff00a931000
fffffff00a942174: add	x16, x16, #0x218                                     ; ADDR 0xfffffff00a931218
fffffff00a942178: pacia	x16, x10
fffffff00a94217c: str	x16, [sp, #88]
fffffff00a942180: add	x9, x9, #0x18
fffffff00a942184: adrp	x16, 0xfffffff007cf4000
fffffff00a942188: add	x16, x16, #0xfb0                                     ; ADDR 0xfffffff007cf4fb0
fffffff00a94218c: mov	x17, x9
fffffff00a942190: movk	x17, #0xc0bb, lsl #48
fffffff00a942194: pacda	x16, x17
fffffff00a942198: str	x16, [sp, #96]
fffffff00a94219c: strb	w8, [sp, #104]
fffffff00a9421a0: stp	xzr, xzr, [sp, #48]
fffffff00a9421a4: adrp	x22, 0xfffffff007cf5000
fffffff00a9421a8: add	x22, x22, #0xc0                                      ; ADDR 0xfffffff007cf50c0
fffffff00a9421ac: add	x0, x21, #0x34
fffffff00a9421b0: add	x3, sp, #0x48
fffffff00a9421b4: mov	w1, #0x1d                  	// #29
fffffff00a9421b8: mov	x2, x22
fffffff00a9421bc: bl	0xfffffff00a7ec2dc                                    ; @0xfffffff00a7ec2dc
fffffff00a9421c0: cbz	w0, 0xfffffff00a9421ac
fffffff00a9421c4: ldur	x8, [x21, #48]
fffffff00a9421c8: tbz	x8, #54, 0xfffffff00a9421f8
fffffff00a9421cc: add	x0, x21, #0x30
fffffff00a9421d0: mov	w1, #0x0                   	// #0
fffffff00a9421d4: bl	0xfffffff00a806ab4                                    ; assert_wait
fffffff00a9421d8: add	x0, x21, #0x34
fffffff00a9421dc: mov	w1, #0x1d                  	// #29
fffffff00a9421e0: bl	0xfffffff00a7ec3f8                                    ; @0xfffffff00a7ec3f8
fffffff00a9421e4: mov	x0, #0x0                   	// #0
fffffff00a9421e8: mov	x1, #0x0                   	// #0
fffffff00a9421ec: mov	w2, #0x0                   	// #0
fffffff00a9421f0: bl	0xfffffff00a807854                                    ; @0xfffffff00a807854
fffffff00a9421f4: b	0xfffffff00a9421ac                                     ; @0xfffffff00a9421ac
fffffff00a9421f8: mov	x9, #0x6480000000000000    	// #7241788200811757568
fffffff00a9421fc: and	x8, x8, x9
fffffff00a942200: str	x8, [sp, #48]
fffffff00a942204: add	x0, sp, #0x30
fffffff00a942208: bl	0xfffffff00a931240                                    ; @0xfffffff00a931240
fffffff00a94220c: ldr	w8, [x23, #448]
fffffff00a942210: cbz	w8, 0xfffffff00a942308
fffffff00a942214: subs	w8, w8, #0x1
fffffff00a942218: str	w8, [x23, #448]
fffffff00a94221c: b.ne	0xfffffff00a94222c  // b.any
fffffff00a942220: ldr	x8, [x23, #440]
fffffff00a942224: ldrb	w8, [x8, #76]
fffffff00a942228: tbnz	w8, #2, 0xfffffff00a94230c
fffffff00a94222c: mov	x0, x20
fffffff00a942230: mov	w1, #0x18                  	// #24
fffffff00a942234: mov	w2, #0xb                   	// #11
fffffff00a942238: mov	x3, #0x0                   	// #0
fffffff00a94223c: bl	0xfffffff00b000b4c                                    ; @0xfffffff00b000b4c
fffffff00a942240: mov	x0, x20
fffffff00a942244: bl	0xfffffff00a943970                                    ; @0xfffffff00a943970
fffffff00a942248: adrp	x8, 0xfffffff00b33c000
fffffff00a94224c: add	x8, x8, #0xc58                                       ; ADDR 0xfffffff00b33cc58
fffffff00a942250: add	x8, x8, w19, uxtw #2
fffffff00a942254: mov	w9, #0xffffffff            	// #-1
fffffff00a942258: ldadd	w9, w8, [x8]
fffffff00a94225c: ldp	x29, x30, [sp, #160]
fffffff00a942260: ldp	x20, x19, [sp, #144]
fffffff00a942264: ldp	x22, x21, [sp, #128]
fffffff00a942268: ldp	x24, x23, [sp, #112]
fffffff00a94226c: add	sp, sp, #0xb0
fffffff00a942270: retab
fffffff00a942274: mov	w9, #0x3ac6                	// #15046
fffffff00a942278: str	x9, [sp, #32]
fffffff00a94227c: adrp	x9, 0xfffffff007054000
fffffff00a942280: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942284: adrp	x10, 0xfffffff007056000
fffffff00a942288: add	x10, x10, #0x2d0                                     ; STR "pmap_unmark_page_as_iommu" @0xfffffff0070562d0
fffffff00a94228c: stp	x20, x9, [sp, #16]
fffffff00a942290: stp	x10, x8, [sp]
fffffff00a942294: adrp	x0, 0xfffffff007056000
fffffff00a942298: add	x0, x0, #0x289                                       ; STR "%s: pvh 0x%llx for pa 0x%llx does not contain a page table page @%s:%d" @0xfffffff007056289
fffffff00a94229c: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a9422a0: mov	x21, #0x0                   	// #0
fffffff00a9422a4: b	0xfffffff00a9420c0                                     ; @0xfffffff00a9420c0
fffffff00a9422a8: bl	0xfffffff00a8e7c34                                    ; vm_page_find_canonical_radix
fffffff00a9422ac: mov	x21, x0
fffffff00a9422b0: b	0xfffffff00a9420c0                                     ; @0xfffffff00a9420c0
fffffff00a9422b4: adrp	x8, 0xfffffff007054000
fffffff00a9422b8: add	x8, x8, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a9422bc: mov	w9, #0x3ace                	// #15054
fffffff00a9422c0: stp	x8, x9, [sp, #32]
fffffff00a9422c4: adrp	x8, 0xfffffff007056000
fffffff00a9422c8: add	x8, x8, #0x2d0                                       ; STR "pmap_unmark_page_as_iommu" @0xfffffff0070562d0
fffffff00a9422cc: stp	x19, x22, [sp, #16]
fffffff00a9422d0: stp	x8, x0, [sp]
fffffff00a9422d4: adrp	x0, 0xfffffff007055000
fffffff00a9422d8: add	x0, x0, #0x48f                                       ; STR "%s: ptd %p does not belong to iommu driver %u (token %#x) @%s:%d" @0xfffffff00705548f
fffffff00a9422dc: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a9422e0: mov	w8, #0x3ad2                	// #15058
fffffff00a9422e4: adrp	x9, 0xfffffff007054000
fffffff00a9422e8: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a9422ec: adrp	x10, 0xfffffff007056000
fffffff00a9422f0: add	x10, x10, #0x2d0                                     ; STR "pmap_unmark_page_as_iommu" @0xfffffff0070562d0
fffffff00a9422f4: stp	x9, x8, [sp, #16]
fffffff00a9422f8: stp	x10, x0, [sp]
fffffff00a9422fc: adrp	x0, 0xfffffff007056000
fffffff00a942300: add	x0, x0, #0x2ea                                       ; STR "%s: iommu ptd %p freed with non-zero wired count @%s:%d" @0xfffffff0070562ea
fffffff00a942304: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942308: bl	0xfffffff00b019758                                    ; _enable_preemption_underflow
fffffff00a94230c: bl	0xfffffff00a956aa8                                    ; @0xfffffff00a956aa8
fffffff00a942310: b	0xfffffff00a94222c                                     ; @0xfffffff00a94222c
fffffff00a942314: pacibsp
fffffff00a942318: sub	sp, sp, #0x60
fffffff00a94231c: stp	x22, x21, [sp, #48]
fffffff00a942320: stp	x20, x19, [sp, #64]
fffffff00a942324: stp	x29, x30, [sp, #80]
fffffff00a942328: add	x29, sp, #0x50
fffffff00a94232c: mov	x20, x1
fffffff00a942330: mov	x19, x0
fffffff00a942334: adrp	x8, 0xfffffff007d18000
fffffff00a942338: ldr	x8, [x8, #3568]
fffffff00a94233c: adrp	x9, 0xfffffff007d18000
fffffff00a942340: ldr	x9, [x9, #3576]
fffffff00a942344: cmp	x2, x8
fffffff00a942348: ccmp	x2, x9, #0x2, cs	// cs = hs, nlast
fffffff00a94234c: b.cs	0xfffffff00a94248c  // b.hs, b.nlast
fffffff00a942350: mov	x21, x3
fffffff00a942354: lsr	x0, x2, #14
fffffff00a942358: adrp	x8, 0xfffffff007d18000
fffffff00a94235c: ldr	w8, [x8]
fffffff00a942360: adrp	x9, 0xfffffff007cf2000
fffffff00a942364: ldr	w9, [x9, #1880]
fffffff00a942368: add	w9, w9, w8
fffffff00a94236c: cmp	w9, w0
fffffff00a942370: b.ls	0xfffffff00a9423e8  // b.plast
fffffff00a942374: subs	w8, w0, w8
fffffff00a942378: b.cc	0xfffffff00a94241c  // b.lo, b.ul, b.last
fffffff00a94237c: adrp	x9, 0xfffffff007d18000
fffffff00a942380: ldr	x9, [x9, #16]
fffffff00a942384: add	x0, x9, x8, lsl #6
fffffff00a942388: ldr	x8, [x0, #48]
fffffff00a94238c: and	x9, x8, #0x7
fffffff00a942390: cmp	x9, #0x3
fffffff00a942394: b.ne	0xfffffff00a9423f0  // b.any
fffffff00a942398: and	x8, x8, #0xfffffffffffffff8
fffffff00a94239c: mov	x9, #0x64c0000000000000    	// #7259802599321239552
fffffff00a9423a0: orr	x8, x8, x9
fffffff00a9423a4: ldr	x9, [x8]
fffffff00a9423a8: lsr	w10, w9, #3
fffffff00a9423ac: lsr	x9, x9, #11
fffffff00a9423b0: cmp	w19, w10, uxtb
fffffff00a9423b4: ccmp	w20, w9, #0x0, eq	// eq = none
fffffff00a9423b8: b.ne	0xfffffff00a94242c  // b.any
fffffff00a9423bc: ldr	x9, [x8, #16]
fffffff00a9423c0: ldaddh	w21, w9, [x9]
fffffff00a9423c4: add	w10, w21, w9, sxth
fffffff00a9423c8: cmp	w10, w10, sxth
fffffff00a9423cc: b.ne	0xfffffff00a942458  // b.any
fffffff00a9423d0: sxth	w0, w9
fffffff00a9423d4: ldp	x29, x30, [sp, #80]
fffffff00a9423d8: ldp	x20, x19, [sp, #64]
fffffff00a9423dc: ldp	x22, x21, [sp, #48]
fffffff00a9423e0: add	sp, sp, #0x60
fffffff00a9423e4: retab
fffffff00a9423e8: mov	x0, #0x0                   	// #0
fffffff00a9423ec: b	0xfffffff00a942388                                     ; @0xfffffff00a942388
fffffff00a9423f0: mov	w9, #0x3b14                	// #15124
fffffff00a9423f4: str	x9, [sp, #32]
fffffff00a9423f8: adrp	x9, 0xfffffff007054000
fffffff00a9423fc: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942400: adrp	x10, 0xfffffff007055000
fffffff00a942404: add	x10, x10, #0x47a                                     ; STR "pmap_ref_iommu_table" @0xfffffff00705547a
fffffff00a942408: stp	x2, x9, [sp, #16]
fffffff00a94240c: stp	x10, x8, [sp]
fffffff00a942410: adrp	x0, 0xfffffff007055000
fffffff00a942414: add	x0, x0, #0x43a                                       ; STR "%s: pvh 0x%llx for pa 0x%llx does not contain a PTD node @%s:%d" @0xfffffff00705543a
fffffff00a942418: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a94241c: mov	x22, x2
fffffff00a942420: bl	0xfffffff00a8e7c34                                    ; vm_page_find_canonical_radix
fffffff00a942424: mov	x2, x22
fffffff00a942428: b	0xfffffff00a942388                                     ; @0xfffffff00a942388
fffffff00a94242c: adrp	x9, 0xfffffff007054000
fffffff00a942430: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942434: mov	w10, #0x3b1c                	// #15132
fffffff00a942438: stp	x9, x10, [sp, #32]
fffffff00a94243c: adrp	x9, 0xfffffff007055000
fffffff00a942440: add	x9, x9, #0x47a                                       ; STR "pmap_ref_iommu_table" @0xfffffff00705547a
fffffff00a942444: stp	x19, x20, [sp, #16]
fffffff00a942448: stp	x9, x8, [sp]
fffffff00a94244c: adrp	x0, 0xfffffff007055000
fffffff00a942450: add	x0, x0, #0x48f                                       ; STR "%s: ptd %p does not belong to iommu driver %u (token %#x) @%s:%d" @0xfffffff00705548f
fffffff00a942454: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a942458: mov	w10, #0x3b23                	// #15139
fffffff00a94245c: adrp	x11, 0xfffffff007054000
fffffff00a942460: add	x11, x11, #0x234                                     ; STR "pmap.c" @0xfffffff007054234
fffffff00a942464: stp	x11, x10, [sp, #32]
fffffff00a942468: sxtw	x10, w21
fffffff00a94246c: sxth	x9, w9
fffffff00a942470: adrp	x11, 0xfffffff007055000
fffffff00a942474: add	x11, x11, #0x47a                                     ; STR "pmap_ref_iommu_table" @0xfffffff00705547a
fffffff00a942478: stp	x9, x10, [sp, #16]
fffffff00a94247c: stp	x11, x8, [sp]
fffffff00a942480: adrp	x0, 0xfffffff007055000
fffffff00a942484: add	x0, x0, #0x4d0                                       ; STR "%s: ptd %p wiredcnt overflow/underflow, prior wiredcnt: %hd, added amount: %hd @%s:%d" @0xfffffff0070554d0
fffffff00a942488: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a94248c: mov	w8, #0x3b2e                	// #15150
fffffff00a942490: adrp	x9, 0xfffffff007054000
fffffff00a942494: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a942498: stp	x9, x8, [sp, #32]
fffffff00a94249c: stp	x20, x2, [sp, #16]
fffffff00a9424a0: adrp	x8, 0xfffffff007055000
fffffff00a9424a4: add	x8, x8, #0x47a                                       ; STR "pmap_ref_iommu_table" @0xfffffff00705547a
fffffff00a9424a8: stp	x8, x19, [sp]
fffffff00a9424ac: adrp	x0, 0xfffffff007055000
fffffff00a9424b0: add	x0, x0, #0x526                                       ; STR "%s: attempted to modify an IOMMU refcnt for iommu driver %u (token %#x) on an unmanaged page %#llx @%s:%d" @0xfffffff007055526
fffffff00a9424b4: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a9424b8: bti	c
fffffff00a9424bc: ret
fffffff00a9424c0: bti	c
fffffff00a9424c4: ret
fffffff00a9424c8: bti	c
fffffff00a9424cc: mrs	x8, tpidr_el1
fffffff00a9424d0: ldr	w9, [x8, #448]
fffffff00a9424d4: add	w9, w9, #0x1
fffffff00a9424d8: str	w9, [x8, #448]
fffffff00a9424dc: ldr	x8, [x8, #432]
fffffff00a9424e0: adrp	x9, 0xfffffff00b2fc000
fffffff00a9424e4: add	x9, x9, #0x0                                         ; ADDR 0xfffffff00b2fc000
fffffff00a9424e8: add	x8, x9, x8, asr #16
fffffff00a9424ec: ldr	x0, [x8, #8]
fffffff00a9424f0: ret
fffffff00a9424f4: bti	c
fffffff00a9424f8: mrs	x8, tpidr_el1
fffffff00a9424fc: ldr	w9, [x8, #448]
