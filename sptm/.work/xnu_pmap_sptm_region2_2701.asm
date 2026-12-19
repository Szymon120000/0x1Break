fffffff00a93cce0: udiv	x8, x10, x8
fffffff00a93cce4: ldr	x0, [x19, #8]
fffffff00a93cce8: ldr	x10, [x19, #96]
fffffff00a93ccec: ldr	x1, [x10, #8]
fffffff00a93ccf0: ldr	x10, [x25]
fffffff00a93ccf4: ldr	w11, [x25, #72]
fffffff00a93ccf8: sub	w11, w11, #0x1
fffffff00a93ccfc: mov	w12, #0x38                  	// #56
fffffff00a93cd00: umull	x11, w11, w12
fffffff00a93cd04: ldr	x10, [x10, x11]
fffffff00a93cd08: mul	x8, x10, x8
fffffff00a93cd0c: lsr	x3, x8, x9
fffffff00a93cd10: mov	x2, x20
fffffff00a93cd14: bl	0xfffffff00b000de0                                    ; @0xfffffff00b000de0
fffffff00a93cd18: ldr	w8, [x25, #72]
fffffff00a93cd1c: sub	w2, w8, #0x1
fffffff00a93cd20: mov	x0, x19
fffffff00a93cd24: mov	x1, x22
fffffff00a93cd28: bl	0xfffffff00a9369c8                                    ; pmap_tte_check_refcounts
fffffff00a93cd2c: b	0xfffffff00a93cb7c                                     ; @0xfffffff00a93cb7c
fffffff00a93cd30: ldp	x29, x30, [sp, #160]
fffffff00a93cd34: ldp	x20, x19, [sp, #144]
fffffff00a93cd38: ldp	x22, x21, [sp, #128]
fffffff00a93cd3c: ldp	x24, x23, [sp, #112]
fffffff00a93cd40: ldp	x26, x25, [sp, #96]
fffffff00a93cd44: ldp	x28, x27, [sp, #80]
fffffff00a93cd48: add	sp, sp, #0xb0
fffffff00a93cd4c: retab
fffffff00a93cd50: ldr	w8, [x25, #72]
fffffff00a93cd54: sub	w8, w8, #0x1
fffffff00a93cd58: adrp	x9, 0xfffffff007054000
fffffff00a93cd5c: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a93cd60: mov	w10, #0x120a                	// #4618
fffffff00a93cd64: stp	x9, x10, [sp, #32]
fffffff00a93cd68: adrp	x9, 0xfffffff007055000
fffffff00a93cd6c: add	x9, x9, #0xf61                                       ; STR "pmap_tte_trim" @0xfffffff007055f61
fffffff00a93cd70: stp	x19, x21, [sp, #16]
fffffff00a93cd74: stp	x9, x8, [sp]
fffffff00a93cd78: adrp	x0, 0xfffffff007055000
fffffff00a93cd7c: add	x0, x0, #0xa59                                       ; STR "%s: L%d TTE is already empty. Potential double unmap or memory stomper? pmap=%p ttep=%p @%s:%d" @0xfffffff007055a59
fffffff00a93cd80: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93cd84: adrp	x8, 0xfffffff007054000
fffffff00a93cd88: add	x8, x8, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a93cd8c: mov	w9, #0x2c03                	// #11267
fffffff00a93cd90: stp	x8, x9, [sp, #32]
fffffff00a93cd94: adrp	x8, 0xfffffff007055000
fffffff00a93cd98: add	x8, x8, #0xed6                                       ; STR "pmap_trim_range" @0xfffffff007055ed6
fffffff00a93cd9c: stp	x1, x2, [sp, #16]
fffffff00a93cda0: stp	x8, x19, [sp]
fffffff00a93cda4: adrp	x0, 0xfffffff007055000
fffffff00a93cda8: add	x0, x0, #0xe9a                                       ; STR "%s: invalid address range, pmap=%p, start=%p, end=%p @%s:%d" @0xfffffff007055e9a
fffffff00a93cdac: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93cdb0: mov	w10, #0x2c0d                	// #11277
fffffff00a93cdb4: adrp	x11, 0xfffffff007054000
fffffff00a93cdb8: add	x11, x11, #0x234                                     ; STR "pmap.c" @0xfffffff007054234
fffffff00a93cdbc: stp	x11, x10, [sp, #48]
fffffff00a93cdc0: stp	x1, x2, [sp, #32]
fffffff00a93cdc4: adrp	x10, 0xfffffff007055000
fffffff00a93cdc8: add	x10, x10, #0xed6                                     ; STR "pmap_trim_range" @0xfffffff007055ed6
fffffff00a93cdcc: stp	x9, x19, [sp, #16]
fffffff00a93cdd0: adrp	x0, 0xfffffff007055000
fffffff00a93cdd4: add	x0, x0, #0xee6                                       ; STR "%s: range outside nested region %p-%p, pmap=%p, start=%p, end=%p @%s:%d" @0xfffffff007055ee6
fffffff00a93cdd8: stp	x10, x8, [sp]
fffffff00a93cddc: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93cde0: ldrb	w8, [x19, #116]
fffffff00a93cde4: mov	w9, #0x2c29                	// #11305
fffffff00a93cde8: str	x9, [sp, #32]
fffffff00a93cdec: adrp	x9, 0xfffffff007054000
fffffff00a93cdf0: add	x9, x9, #0x234                                       ; STR "pmap.c" @0xfffffff007054234
fffffff00a93cdf4: adrp	x10, 0xfffffff007055000
fffffff00a93cdf8: add	x10, x10, #0xed6                                     ; STR "pmap_trim_range" @0xfffffff007055ed6
fffffff00a93cdfc: stp	x8, x9, [sp, #16]
fffffff00a93ce00: stp	x10, x19, [sp]
fffffff00a93ce04: adrp	x0, 0xfffffff007055000
fffffff00a93ce08: add	x0, x0, #0xf2e                                       ; STR "%s: Unsupported pmap type for nesting %p %d @%s:%d" @0xfffffff007055f2e
fffffff00a93ce0c: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93ce10: mov	w8, #0x87                  	// #135
fffffff00a93ce14: adrp	x9, 0xfffffff007058000
fffffff00a93ce18: add	x9, x9, #0x502                                       ; STR "sptm.h" @0xfffffff007058502
fffffff00a93ce1c: adrp	x10, 0xfffffff007055000
fffffff00a93ce20: add	x10, x10, #0x93f                                     ; STR "sptm_get_page_table_refcnt" @0xfffffff00705593f
fffffff00a93ce24: stp	x9, x8, [sp, #16]
fffffff00a93ce28: stp	x10, x22, [sp]
fffffff00a93ce2c: adrp	x0, 0xfffffff007055000
fffffff00a93ce30: add	x0, x0, #0x8f5                                       ; STR "%s: sptm_get_table_mapping_count returned failure for paddr 0x%llx @%s:%d" @0xfffffff0070558f5
fffffff00a93ce34: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93ce38: pacibsp
fffffff00a93ce3c: sub	sp, sp, #0x60
fffffff00a93ce40: stp	x24, x23, [sp, #32]
fffffff00a93ce44: stp	x22, x21, [sp, #48]
fffffff00a93ce48: stp	x20, x19, [sp, #64]
fffffff00a93ce4c: stp	x29, x30, [sp, #80]
fffffff00a93ce50: add	x29, sp, #0x50
fffffff00a93ce54: mrs	x8, daif
fffffff00a93ce58: tbz	w8, #9, 0xfffffff00a93cedc
fffffff00a93ce5c: mov	x19, x3
fffffff00a93ce60: mov	x20, x2
fffffff00a93ce64: mov	x21, x1
fffffff00a93ce68: mov	x22, x0
fffffff00a93ce6c: and	x8, x8, #0x1c0
fffffff00a93ce70: cmp	x8, #0x1c0
fffffff00a93ce74: b.eq	0xfffffff00a93ce7c  // b.none
fffffff00a93ce78: msr	daifset, #0x7
fffffff00a93ce7c: cmp	x8, #0x1c0
fffffff00a93ce80: cset	w23, ne	// ne = any
fffffff00a93ce84: mov	x0, x19
fffffff00a93ce88: bl	0xfffffff00a790768                                    ; @0xfffffff00a790768
fffffff00a93ce8c: mov	x24, x0
fffffff00a93ce90: mov	x0, x22
fffffff00a93ce94: mov	x1, x21
fffffff00a93ce98: mov	x2, x20
fffffff00a93ce9c: mov	x3, x19
fffffff00a93cea0: mov	x4, x24
fffffff00a93cea4: bl	0xfffffff00b0010ec                                    ; @0xfffffff00b0010ec
fffffff00a93cea8: mov	x20, x0
fffffff00a93ceac: mov	x0, x19
fffffff00a93ceb0: mov	x1, x24
fffffff00a93ceb4: bl	0xfffffff00a790794                                    ; @0xfffffff00a790794
fffffff00a93ceb8: mov	x0, x23
fffffff00a93cebc: bl	0xfffffff00a952904                                    ; @0xfffffff00a952904
fffffff00a93cec0: mov	x0, x20
fffffff00a93cec4: ldp	x29, x30, [sp, #80]
fffffff00a93cec8: ldp	x20, x19, [sp, #64]
fffffff00a93cecc: ldp	x22, x21, [sp, #48]
fffffff00a93ced0: ldp	x24, x23, [sp, #32]
fffffff00a93ced4: add	sp, sp, #0x60
fffffff00a93ced8: retab
fffffff00a93cedc: mov	w8, #0x4e6                 	// #1254
fffffff00a93cee0: adrp	x9, 0xfffffff007058000
fffffff00a93cee4: add	x9, x9, #0x146                                       ; STR "machine_routines_common.c" @0xfffffff007058146
fffffff00a93cee8: adrp	x10, 0xfffffff007058000
fffffff00a93ceec: add	x10, x10, #0x193                                     ; STR "ml_set_interrupts_enabled_with_debug" @0xfffffff007058193
fffffff00a93cef0: stp	x9, x8, [sp, #8]
fffffff00a93cef4: str	x10, [sp]
fffffff00a93cef8: adrp	x0, 0xfffffff007058000
fffffff00a93cefc: add	x0, x0, #0x160                                       ; STR "%s: debug exceptions enabled in kernel mode @%s:%d" @0xfffffff007058160
fffffff00a93cf00: bl	0xfffffff00b00a160                                    ; @0xfffffff00b00a160
fffffff00a93cf04: pacibsp
fffffff00a93cf08: sub	sp, sp, #0x80
fffffff00a93cf0c: stp	x26, x25, [sp, #48]
fffffff00a93cf10: stp	x24, x23, [sp, #64]
fffffff00a93cf14: stp	x22, x21, [sp, #80]
fffffff00a93cf18: stp	x20, x19, [sp, #96]
fffffff00a93cf1c: stp	x29, x30, [sp, #112]
fffffff00a93cf20: add	x29, sp, #0x70
fffffff00a93cf24: mrs	x21, tpidr_el1
fffffff00a93cf28: ldr	w8, [x21, #448]
fffffff00a93cf2c: add	w8, w8, #0x1
fffffff00a93cf30: str	w8, [x21, #448]
fffffff00a93cf34: ldr	x8, [x21, #432]
fffffff00a93cf38: asr	x8, x8, #16
fffffff00a93cf3c: adrp	x9, 0xfffffff00b2fa000
fffffff00a93cf40: add	x9, x9, #0x7c8                                       ; ADDR 0xfffffff00b2fa7c8
fffffff00a93cf44: adrp	x10, 0xfffffff00b2fc000
fffffff00a93cf48: add	x10, x10, #0x0                                       ; ADDR 0xfffffff00b2fc000
fffffff00a93cf4c: add	x22, x8, x9
fffffff00a93cf50: add	x24, x8, x10
fffffff00a93cf54: mov	x19, x24
fffffff00a93cf58: ldr	x23, [x19], #16
fffffff00a93cf5c: ldr	w8, [x22, #512]
