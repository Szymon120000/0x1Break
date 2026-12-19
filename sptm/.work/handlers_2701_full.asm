fffffff0270e0400: and x8, x9, #0xff
fffffff0270e0404: adrp x11, 0xfffffff027091000
fffffff0270e0408: add x11, x11, #0x3a0
fffffff0270e040c: add x10, x11, x8, lsl #5
fffffff0270e0410: ldrb w8, [x10]
fffffff0270e0414: tbz w8, #0x0, 0xfffffff0270e0518 <__start+0x40190>
fffffff0270e0418: ldr x8, [x10, #0x8]
fffffff0270e041c: ldrh w12, [x8, #0x50]
fffffff0270e0420: ldrh w8, [x10, #0x18]
fffffff0270e0424: mrs x13, S3_6_C15_C8_0
fffffff0270e0428: cbz x13, 0xfffffff0270e04d0 <__start+0x40148>
fffffff0270e042c: mrs x13, S3_6_C15_C11_1
fffffff0270e0430: ldr x13, [x13, #0xb08]
fffffff0270e0434: sub x14, x13, #0x1
fffffff0270e0438: cmp x14, #0x9
fffffff0270e043c: b.hs 0xfffffff0270e04d8 <__start+0x40150>
fffffff0270e0440: sub w13, w13, #0x1
fffffff0270e0444: and x14, x13, #0xff
fffffff0270e0448: add x11, x11, x14, lsl #5
fffffff0270e044c: ldrb w14, [x11]
fffffff0270e0450: tbz w14, #0x0, 0xfffffff0270e0528 <__start+0x401a0>
fffffff0270e0454: cmp w8, w12
fffffff0270e0458: b.hs 0xfffffff0270e04f0 <__start+0x40168>
fffffff0270e045c: ldrb w11, [x10]
fffffff0270e0460: tbz w11, #0x0, 0xfffffff0270e0518 <__start+0x40190>
fffffff0270e0464: ldp x11, x12, [x10, #0x8]
fffffff0270e0468: ldr x11, [x11, #0x58]
fffffff0270e046c: madd x11, x11, x8, x12
fffffff0270e0470: strb w9, [x11]
fffffff0270e0474: str x0, [x11, #0x8]
fffffff0270e0478: ldrh w9, [x10, #0x18]
fffffff0270e047c: add w9, w9, #0x1
fffffff0270e0480: strh w9, [x10, #0x18]
fffffff0270e0484: mov x0, x8
fffffff0270e0488: ldp x29, x30, [sp, #0x20]
fffffff0270e048c: add sp, sp, #0x30
fffffff0270e0490: retab
fffffff0270e0494: ldar x10, [x8]
fffffff0270e0498: adrp x8, 0xfffffff027011000
fffffff0270e049c: add x8, x8, #0x5d2
fffffff0270e04a0: mov w9, #0x80
fffffff0270e04a4: stp x9, x10, [sp, #0x8]
fffffff0270e04a8: str x8, [sp]
fffffff0270e04ac: adrp x0, 0xfffffff027011000
fffffff0270e04b0: add x0, x0, #0x590
fffffff0270e04b4: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e04b8: mrs x8, TPIDR_EL2
fffffff0270e04bc: b 0xfffffff0270e03ec <__start+0x40064>
fffffff0270e04c0: adrp x9, 0xfffffff027014000
fffffff0270e04c4: add x9, x9, #0x182
fffffff0270e04c8: stp x9, x8, [sp]
fffffff0270e04cc: b 0xfffffff0270e04e4 <__start+0x4015c>
fffffff0270e04d0: mrs x13, TPIDR_EL2
fffffff0270e04d4: b 0xfffffff0270e0430 <__start+0x400a8>
fffffff0270e04d8: adrp x8, 0xfffffff027014000
fffffff0270e04dc: add x8, x8, #0x182
fffffff0270e04e0: stp x8, x13, [sp]
fffffff0270e04e4: adrp x0, 0xfffffff027014000
fffffff0270e04e8: add x0, x0, #0x162
fffffff0270e04ec: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e04f0: ldr x8, [x11, #0x8]
fffffff0270e04f4: ldr x8, [x8]
fffffff0270e04f8: and x9, x13, #0xff
fffffff0270e04fc: adrp x10, 0xfffffff027013000
fffffff0270e0500: add x10, x10, #0x532
fffffff0270e0504: stp x8, x9, [sp, #0x8]
fffffff0270e0508: str x10, [sp]
fffffff0270e050c: adrp x0, 0xfffffff027013000
fffffff0270e0510: add x0, x0, #0x507
fffffff0270e0514: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e0518: adrp x8, 0xfffffff027014000
fffffff0270e051c: add x8, x8, #0x12b
fffffff0270e0520: and x9, x9, #0xff
fffffff0270e0524: b 0xfffffff0270e0534 <__start+0x401ac>
fffffff0270e0528: adrp x8, 0xfffffff027014000
fffffff0270e052c: add x8, x8, #0x12b
fffffff0270e0530: and x9, x13, #0xff
fffffff0270e0534: stp x8, x9, [sp]
fffffff0270e0538: adrp x0, 0xfffffff027014000
fffffff0270e053c: add x0, x0, #0x108
fffffff0270e0540: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e0544: pacibsp
fffffff0270e0548: sub sp, sp, #0x90
fffffff0270e054c: stp x24, x23, [sp, #0x50]
fffffff0270e0550: stp x22, x21, [sp, #0x60]
fffffff0270e0554: stp x20, x19, [sp, #0x70]
fffffff0270e0558: stp x29, x30, [sp, #0x80]
fffffff0270e055c: add x29, sp, #0x80
fffffff0270e0560: adrp x8, 0xfffffff027106000
fffffff0270e0564: add x8, x8, #0x1c0
fffffff0270e0568: ldapr x9, [x8]
fffffff0270e056c: tbnz w9, #0x7, 0xfffffff0270e0a34 <__start+0x406ac>
fffffff0270e0570: mov x21, x2
fffffff0270e0574: mov x20, x1
fffffff0270e0578: mov x19, x0
fffffff0270e057c: mrs x8, S3_6_C15_C8_0
fffffff0270e0580: cbz x8, 0xfffffff0270e0a58 <__start+0x406d0>
fffffff0270e0584: mrs x8, S3_6_C15_C11_1
fffffff0270e0588: ldr x8, [x8, #0xb08]
fffffff0270e058c: sub x9, x8, #0x1
fffffff0270e0590: cmp x9, #0x9
fffffff0270e0594: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e0598: sub w8, w8, #0x1
fffffff0270e059c: and x9, x8, #0xff
fffffff0270e05a0: adrp x22, 0xfffffff027091000
fffffff0270e05a4: add x22, x22, #0x3a0
fffffff0270e05a8: add x9, x22, x9, lsl #5
fffffff0270e05ac: ldrb w10, [x9]
fffffff0270e05b0: tbz w10, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e05b4: adrp x10, 0xfffffff027092000
fffffff0270e05b8: ldr x10, [x10, #0x1c8]
fffffff0270e05bc: cmp x19, x10
fffffff0270e05c0: b.lo 0xfffffff0270e05d4 <__start+0x4024c>
fffffff0270e05c4: adrp x10, 0xfffffff027092000
fffffff0270e05c8: ldr x10, [x10, #0x1d0]
fffffff0270e05cc: cmp x19, x10
fffffff0270e05d0: b.lo 0xfffffff0270e0a60 <__start+0x406d8>
fffffff0270e05d4: mrs x8, S3_6_C15_C8_0
fffffff0270e05d8: cbz x8, 0xfffffff0270e0a8c <__start+0x40704>
fffffff0270e05dc: mrs x8, S3_6_C15_C11_1
fffffff0270e05e0: ldr x8, [x8, #0xb08]
fffffff0270e05e4: sub x9, x8, #0x1
fffffff0270e05e8: cmp x9, #0x9
fffffff0270e05ec: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e05f0: sub w8, w8, #0x1
fffffff0270e05f4: and x9, x8, #0xff
fffffff0270e05f8: add x9, x22, x9, lsl #5
fffffff0270e05fc: ldrb w10, [x9]
fffffff0270e0600: tbz w10, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e0604: cbz x20, 0xfffffff0270e0a94 <__start+0x4070c>
fffffff0270e0608: mrs x8, S3_6_C15_C8_0
fffffff0270e060c: cbz x8, 0xfffffff0270e0ac0 <__start+0x40738>
fffffff0270e0610: mrs x8, S3_6_C15_C11_1
fffffff0270e0614: ldr x8, [x8, #0xb08]
fffffff0270e0618: sub x9, x8, #0x1
fffffff0270e061c: cmp x9, #0x9
fffffff0270e0620: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e0624: sub w8, w8, #0x1
fffffff0270e0628: and x9, x8, #0xff
fffffff0270e062c: add x9, x22, x9, lsl #5
fffffff0270e0630: ldrb w10, [x9]
fffffff0270e0634: tbz w10, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e0638: tst x19, #0x3fff
fffffff0270e063c: b.ne 0xfffffff0270e0ac8 <__start+0x40740>
fffffff0270e0640: mrs x8, S3_6_C15_C8_0
fffffff0270e0644: cbz x8, 0xfffffff0270e0af4 <__start+0x4076c>
fffffff0270e0648: mrs x8, S3_6_C15_C11_1
fffffff0270e064c: ldr x8, [x8, #0xb08]
fffffff0270e0650: sub x9, x8, #0x1
fffffff0270e0654: cmp x9, #0x9
fffffff0270e0658: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e065c: sub w8, w8, #0x1
fffffff0270e0660: and x9, x8, #0xff
fffffff0270e0664: add x9, x22, x9, lsl #5
fffffff0270e0668: ldrb w10, [x9]
fffffff0270e066c: tbz w10, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e0670: cmp x20, #0x10, lsl #12
fffffff0270e0674: b.hs 0xfffffff0270e0afc <__start+0x40774>
fffffff0270e0678: mov x0, x19
fffffff0270e067c: bl 0xfffffff0270dfcc0 <__start+0x3f938>
fffffff0270e0680: cbz x0, 0xfffffff0270e0690 <__start+0x40308>
fffffff0270e0684: ldrb w8, [x0, #0x2]
fffffff0270e0688: cmp w8, #0x1a
fffffff0270e068c: b.ne 0xfffffff0270e0798 <__start+0x40410>
fffffff0270e0690: mrs x8, S3_6_C15_C8_0
fffffff0270e0694: cbz x8, 0xfffffff0270e0b28 <__start+0x407a0>
fffffff0270e0698: mrs x8, S3_6_C15_C11_1
fffffff0270e069c: ldr x8, [x8, #0xb08]
fffffff0270e06a0: sub x9, x8, #0x1
fffffff0270e06a4: cmp x9, #0x9
fffffff0270e06a8: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e06ac: sub w9, w8, #0x1
fffffff0270e06b0: and x8, x9, #0xff
fffffff0270e06b4: add x10, x22, x8, lsl #5
fffffff0270e06b8: ldrb w8, [x10]
fffffff0270e06bc: tbz w8, #0x0, 0xfffffff0270e0d3c <__start+0x409b4>
fffffff0270e06c0: adrp x8, 0xfffffff027091000
fffffff0270e06c4: ldr w11, [x8, #0x4c0]
fffffff0270e06c8: cmp w11, #0x400
fffffff0270e06cc: b.hs 0xfffffff0270e0b30 <__start+0x407a8>
fffffff0270e06d0: adrp x10, 0xfffffff027104000
fffffff0270e06d4: ldr w9, [x10, #0x120]
fffffff0270e06d8: mov w12, #0xffffff
fffffff0270e06dc: add x9, x20, x9
fffffff0270e06e0: cmp x9, x12
fffffff0270e06e4: b.hs 0xfffffff0270e0b58 <__start+0x407d0>
fffffff0270e06e8: adrp x9, 0xfffffff027091000
fffffff0270e06ec: ldr x12, [x9, #0x4c8]
fffffff0270e06f0: add x9, x12, x11, lsl #4
fffffff0270e06f4: eor x16, x12, x9
fffffff0270e06f8: tst x16, #0xffc0000000000000
fffffff0270e06fc: b.eq 0xfffffff0270e0704 <__start+0x4037c>
fffffff0270e0700: movk x9, #0xc8a2, lsl #48
fffffff0270e0704: mov w11, #0x1b
fffffff0270e0708: strb w11, [x9, #0x2]
fffffff0270e070c: adrp x11, 0xfffffff027093000
fffffff0270e0710: ldrb w11, [x11, #0x131]
fffffff0270e0714: cmp w11, #0x6
fffffff0270e0718: b.ne 0xfffffff0270e0b70 <__start+0x407e8>
fffffff0270e071c: lsr x11, x19, #14
fffffff0270e0720: ldrb w12, [x9, #0xf]
fffffff0270e0724: orr w12, w20, w12, lsl #24
fffffff0270e0728: stp w11, w12, [x9, #0x8]
fffffff0270e072c: mrs x11, S3_6_C15_C8_0
fffffff0270e0730: cbz x11, 0xfffffff0270e0b90 <__start+0x40808>
fffffff0270e0734: mrs x11, S3_6_C15_C11_1
fffffff0270e0738: ldr x11, [x11, #0xb08]
fffffff0270e073c: sub x12, x11, #0x1
fffffff0270e0740: cmp x12, #0x9
fffffff0270e0744: b.hs 0xfffffff0270e0b98 <__start+0x40810>
fffffff0270e0748: mov w12, #-0x1000000
fffffff0270e074c: add w11, w12, w11, lsl #24
fffffff0270e0750: lsr w11, w11, #24
fffffff0270e0754: strb w11, [x9, #0xf]
fffffff0270e0758: ldr w10, [x10, #0x120]
fffffff0270e075c: and w10, w10, #0xffffff
fffffff0270e0760: str w10, [x9, #0x4]
fffffff0270e0764: ldr w9, [x8, #0x4c0]
fffffff0270e0768: add w9, w9, #0x1
fffffff0270e076c: str w9, [x8, #0x4c0]
fffffff0270e0770: mov x0, x19
fffffff0270e0774: mov x1, x20
fffffff0270e0778: mov x2, x21
fffffff0270e077c: ldp x29, x30, [sp, #0x80]
fffffff0270e0780: ldp x20, x19, [sp, #0x70]
fffffff0270e0784: ldp x22, x21, [sp, #0x60]
fffffff0270e0788: ldp x24, x23, [sp, #0x50]
fffffff0270e078c: add sp, sp, #0x90
fffffff0270e0790: autibsp
fffffff0270e0794: b 0xfffffff0270d5390 <__start+0x35008>
fffffff0270e0798: mrs x8, S3_6_C15_C8_0
fffffff0270e079c: cbz x8, 0xfffffff0270e0bf0 <__start+0x40868>
fffffff0270e07a0: mrs x8, S3_6_C15_C11_1
fffffff0270e07a4: ldr x8, [x8, #0xb08]
fffffff0270e07a8: sub x9, x8, #0x1
fffffff0270e07ac: cmp x9, #0x9
fffffff0270e07b0: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e07b4: sub w8, w8, #0x1
fffffff0270e07b8: and x9, x8, #0xff
fffffff0270e07bc: add x9, x22, x9, lsl #5
fffffff0270e07c0: ldrb w10, [x9]
fffffff0270e07c4: tbz w10, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e07c8: ldrb w10, [x0, #0x2]
fffffff0270e07cc: sub w11, w10, #0x26
fffffff0270e07d0: cmp w11, #0x3
fffffff0270e07d4: b.lo 0xfffffff0270e07e0 <__start+0x40458>
fffffff0270e07d8: cmp w10, #0x1b
fffffff0270e07dc: b.ne 0xfffffff0270e0cfc <__start+0x40974>
fffffff0270e07e0: mrs x8, S3_6_C15_C8_0
fffffff0270e07e4: cbz x8, 0xfffffff0270e0bf8 <__start+0x40870>
fffffff0270e07e8: mrs x8, S3_6_C15_C11_1
fffffff0270e07ec: ldr x8, [x8, #0xb08]
fffffff0270e07f0: sub x9, x8, #0x1
fffffff0270e07f4: cmp x9, #0x9
fffffff0270e07f8: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e07fc: sub w8, w8, #0x1
fffffff0270e0800: and x9, x8, #0xff
fffffff0270e0804: add x10, x22, x9, lsl #5
fffffff0270e0808: ldrb w9, [x10]
fffffff0270e080c: tbz w9, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e0810: ldr w9, [x0, #0x8]
fffffff0270e0814: lsr x11, x19, #14
fffffff0270e0818: cmp w9, w11
fffffff0270e081c: b.ne 0xfffffff0270e0c00 <__start+0x40878>
fffffff0270e0820: mrs x8, S3_6_C15_C8_0
fffffff0270e0824: cbz x8, 0xfffffff0270e0c2c <__start+0x408a4>
fffffff0270e0828: mrs x8, S3_6_C15_C11_1
fffffff0270e082c: ldr x8, [x8, #0xb08]
fffffff0270e0830: sub x9, x8, #0x1
fffffff0270e0834: cmp x9, #0x9
fffffff0270e0838: b.hs 0xfffffff0270e0a24 <__start+0x4069c>
fffffff0270e083c: sub w8, w8, #0x1
fffffff0270e0840: and x9, x8, #0xff
fffffff0270e0844: add x10, x22, x9, lsl #5
fffffff0270e0848: ldrb w9, [x10]
fffffff0270e084c: tbz w9, #0x0, 0xfffffff0270e0d28 <__start+0x409a0>
fffffff0270e0850: ldr w9, [x0, #0xc]
fffffff0270e0854: and x9, x9, #0xffffff
fffffff0270e0858: cmp w9, w20
fffffff0270e085c: b.ne 0xfffffff0270e0c34 <__start+0x408ac>
fffffff0270e0860: adrp x8, 0xfffffff027090000
fffffff0270e0864: ldr w2, [x8, #0xfb0]
fffffff0270e0868: cbz w2, 0xfffffff0270e08fc <__start+0x40574>
fffffff0270e086c: adrp x8, 0xfffffff027090000
fffffff0270e0870: ldr x1, [x8, #0xfa8]
fffffff0270e0874: ldr x8, [x1]
fffffff0270e0878: cmp x19, x8
fffffff0270e087c: b.lo 0xfffffff0270e08fc <__start+0x40574>
fffffff0270e0880: sub w8, w2, #0x1
fffffff0270e0884: mov w9, #0x18
fffffff0270e0888: umull x8, w8, w9
fffffff0270e088c: add x9, x1, x8
fffffff0270e0890: eor x16, x1, x9
fffffff0270e0894: tst x16, #0xffc0000000000000
fffffff0270e0898: b.eq 0xfffffff0270e08a0 <__start+0x40518>
fffffff0270e089c: movk x9, #0xc8a2, lsl #48
fffffff0270e08a0: ldp x8, x9, [x9]
fffffff0270e08a4: add x8, x9, x8
fffffff0270e08a8: cmp x19, x8
fffffff0270e08ac: b.hs 0xfffffff0270e08fc <__start+0x40574>
fffffff0270e08b0: mov x23, x0
fffffff0270e08b4: mov w8, #0x4000
fffffff0270e08b8: stp x19, x8, [sp, #0x38]
fffffff0270e08bc: stp wzr, wzr, [sp, #0x48]
fffffff0270e08c0: adrp x16, 0xfffffff0270d1000 <__start+0x30c78>
fffffff0270e08c4: add x16, x16, #0xdd0
fffffff0270e08c8: mov x17, #0xe4fe
fffffff0270e08cc: pacia x16, x17
fffffff0270e08d0: mov x4, x16
fffffff0270e08d4: add x0, sp, #0x38
fffffff0270e08d8: mov w3, #0x18
fffffff0270e08dc: bl 0xfffffff0270a66ec <__start+0x6364>
fffffff0270e08e0: cbz x0, 0xfffffff0270e08f0 <__start+0x40568>
fffffff0270e08e4: mov x8, x0
fffffff0270e08e8: ldrb w9, [x0, #0x13]
fffffff0270e08ec: tbz w9, #0x3, 0xfffffff0270e08f4 <__start+0x4056c>
fffffff0270e08f0: mov x8, #0x0
fffffff0270e08f4: mov x0, x23
fffffff0270e08f8: b 0xfffffff0270e0900 <__start+0x40578>
fffffff0270e08fc: mov x8, #0x0
fffffff0270e0900: mrs x9, S3_6_C15_C8_0
fffffff0270e0904: cbz x9, 0xfffffff0270e0c60 <__start+0x408d8>
fffffff0270e0908: mrs x9, S3_6_C15_C11_1
fffffff0270e090c: ldr x9, [x9, #0xb08]
fffffff0270e0910: sub x10, x9, #0x1
fffffff0270e0914: cmp x10, #0x9
fffffff0270e0918: b.hs 0xfffffff0270e0ba8 <__start+0x40820>
fffffff0270e091c: sub w9, w9, #0x1
fffffff0270e0920: and x10, x9, #0xff
fffffff0270e0924: add x10, x22, x10, lsl #5
fffffff0270e0928: ldrb w11, [x10]
fffffff0270e092c: tbz w11, #0x0, 0xfffffff0270e0d3c <__start+0x409b4>
fffffff0270e0930: cbz x8, 0xfffffff0270e0c68 <__start+0x408e0>
fffffff0270e0934: ldrb w8, [x8, #0x10]
fffffff0270e0938: mov w9, #0x2
fffffff0270e093c: cmp w8, #0x16
fffffff0270e0940: csel w9, w9, wzr, eq
fffffff0270e0944: cmp w8, #0x2
fffffff0270e0948: csinc w8, w9, wzr, ne
fffffff0270e094c: mrs x9, S3_6_C15_C8_0
fffffff0270e0950: cbz x9, 0xfffffff0270e0c94 <__start+0x4090c>
fffffff0270e0954: mrs x9, S3_6_C15_C11_1
fffffff0270e0958: ldr x9, [x9, #0xb08]
fffffff0270e095c: sub x10, x9, #0x1
fffffff0270e0960: cmp x10, #0x9
fffffff0270e0964: b.hs 0xfffffff0270e0ba8 <__start+0x40820>
fffffff0270e0968: sub w9, w9, #0x1
fffffff0270e096c: and x10, x9, #0xff
fffffff0270e0970: add x10, x22, x10, lsl #5
fffffff0270e0974: ldrb w11, [x10]
fffffff0270e0978: tbz w11, #0x0, 0xfffffff0270e0d3c <__start+0x409b4>
fffffff0270e097c: cmp w21, w8
fffffff0270e0980: b.ne 0xfffffff0270e0c9c <__start+0x40914>
fffffff0270e0984: mrs x8, S3_6_C15_C8_0
fffffff0270e0988: cbz x8, 0xfffffff0270e0ccc <__start+0x40944>
fffffff0270e098c: mrs x8, S3_6_C15_C11_1
fffffff0270e0990: ldr x10, [x8, #0xb08]
fffffff0270e0994: sub x8, x10, #0x1
fffffff0270e0998: cmp x8, #0x9
fffffff0270e099c: b.hs 0xfffffff0270e0cd4 <__start+0x4094c>
fffffff0270e09a0: ldrb w8, [x0, #0x2]
fffffff0270e09a4: add x9, x8, w8, uxtw #3
fffffff0270e09a8: adrp x12, 0xfffffff027092000
fffffff0270e09ac: add x12, x12, #0x200
fffffff0270e09b0: add x11, x12, x9, lsl #4
fffffff0270e09b4: ldrb w9, [x11, #0x1]!
fffffff0270e09b8: cmp w9, #0x6
fffffff0270e09bc: b.ne 0xfffffff0270e0bb8 <__start+0x40830>
fffffff0270e09c0: mov w9, #-0x1000000
fffffff0270e09c4: add w9, w9, w10, lsl #24
fffffff0270e09c8: lsr w9, w9, #24
fffffff0270e09cc: strb w9, [x0, #0xf]
fffffff0270e09d0: add x9, x8, x8, lsl #3
fffffff0270e09d4: add x9, x12, x9, lsl #4
fffffff0270e09d8: ldrb w9, [x9, #0x6]
fffffff0270e09dc: cmp w9, #0xff
fffffff0270e09e0: b.eq 0xfffffff0270e0a08 <__start+0x40680>
fffffff0270e09e4: ldrb w9, [x11]
fffffff0270e09e8: cmp w9, #0x6
fffffff0270e09ec: b.ne 0xfffffff0270e0bb8 <__start+0x40830>
fffffff0270e09f0: adrp x8, 0xfffffff027091000
fffffff0270e09f4: ldr x8, [x8, #0x4d8]
fffffff0270e09f8: ldr w9, [x0, #0x4]
fffffff0270e09fc: and x9, x9, #0xffffff
fffffff0270e0a00: add x0, x8, x9, lsl #14
fffffff0270e0a04: b 0xfffffff0270e0a0c <__start+0x40684>
fffffff0270e0a08: mov w0, #0xffffff
fffffff0270e0a0c: ldp x29, x30, [sp, #0x80]
fffffff0270e0a10: ldp x20, x19, [sp, #0x70]
fffffff0270e0a14: ldp x22, x21, [sp, #0x60]
fffffff0270e0a18: ldp x24, x23, [sp, #0x50]
fffffff0270e0a1c: add sp, sp, #0x90
fffffff0270e0a20: retab
fffffff0270e0a24: adrp x9, 0xfffffff027014000
fffffff0270e0a28: add x9, x9, #0x182
fffffff0270e0a2c: stp x9, x8, [sp]
fffffff0270e0a30: b 0xfffffff0270e0ce4 <__start+0x4095c>
fffffff0270e0a34: ldar x10, [x8]
fffffff0270e0a38: adrp x8, 0xfffffff027011000
fffffff0270e0a3c: add x8, x8, #0x5d2
fffffff0270e0a40: mov w9, #0x80
fffffff0270e0a44: stp x9, x10, [sp, #0x8]
fffffff0270e0a48: str x8, [sp]
fffffff0270e0a4c: adrp x0, 0xfffffff027011000
fffffff0270e0a50: add x0, x0, #0x590
fffffff0270e0a54: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e0a58: mrs x8, TPIDR_EL2
fffffff0270e0a5c: b 0xfffffff0270e0588 <__start+0x40200>
fffffff0270e0a60: ldr x9, [x9, #0x8]
fffffff0270e0a64: ldr x9, [x9]
fffffff0270e0a68: stp x19, x20, [sp, #0x18]
fffffff0270e0a6c: and x8, x8, #0xff
fffffff0270e0a70: adrp x10, 0xfffffff027013000
fffffff0270e0a74: add x10, x10, #0x59d
fffffff0270e0a78: stp x9, x8, [sp, #0x8]
fffffff0270e0a7c: str x10, [sp]
