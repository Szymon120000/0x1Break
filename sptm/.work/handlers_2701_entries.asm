fffffff0270e4510: pacibsp
fffffff0270e4514: sub sp, sp, #0x40
fffffff0270e4518: stp x29, x30, [sp, #0x30]
fffffff0270e451c: add x29, sp, #0x30
fffffff0270e4520: ldp x8, x9, [x0, #0x38]
fffffff0270e4524: sub x8, x8, #0x1
fffffff0270e4528: str x8, [x0, #0x38]
fffffff0270e452c: and w10, w9, #0xff
fffffff0270e4530: strb w9, [x0, #0x620]
fffffff0270e4534: tst x9, #0xfc
fffffff0270e4538: b.ne 0xfffffff0270e4598 <__start+0x44210>
fffffff0270e453c: cmp x8, #0x1
fffffff0270e4540: b.eq 0xfffffff0270e461c <__start+0x44294>
fffffff0270e4544: cmp w10, #0x3
fffffff0270e4548: b.hi 0xfffffff0270e45ec <__start+0x44264>
fffffff0270e454c: and x10, x9, #0x3
fffffff0270e4550: adrp x11, 0xfffffff027023000
fffffff0270e4554: add x11, x11, #0xb00
fffffff0270e4558: ldr x10, [x11, x10, lsl #3]
fffffff0270e455c: ldrb w11, [x0, #0x30]
fffffff0270e4560: cmp x11, #0x16
fffffff0270e4564: b.hi 0xfffffff0270e45f8 <__start+0x44270>
fffffff0270e4568: adrp x12, 0xfffffff02701f000
fffffff0270e456c: add x12, x12, #0x640
fffffff0270e4570: ldr x11, [x12, x11, lsl #3]
fffffff0270e4574: and w9, w9, #0x3
fffffff0270e4578: stp x9, x11, [sp, #0x18]
fffffff0270e457c: adrp x11, 0xfffffff027015000
fffffff0270e4580: add x11, x11, #0xcdb
fffffff0270e4584: stp x11, x8, [sp]
fffffff0270e4588: str x10, [sp, #0x10]
fffffff0270e458c: adrp x0, 0xfffffff027015000
fffffff0270e4590: add x0, x0, #0xd00
fffffff0270e4594: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e4598: cmp w10, #0x3
fffffff0270e459c: b.hi 0xfffffff0270e4604 <__start+0x4427c>
fffffff0270e45a0: and x10, x9, #0x3
fffffff0270e45a4: adrp x11, 0xfffffff027023000
fffffff0270e45a8: add x11, x11, #0xb00
fffffff0270e45ac: ldr x10, [x11, x10, lsl #3]
fffffff0270e45b0: ldrb w11, [x0, #0x30]
fffffff0270e45b4: cmp x11, #0x16
fffffff0270e45b8: b.hi 0xfffffff0270e4610 <__start+0x44288>
fffffff0270e45bc: adrp x12, 0xfffffff02701f000
fffffff0270e45c0: add x12, x12, #0x640
fffffff0270e45c4: ldr x11, [x12, x11, lsl #3]
fffffff0270e45c8: and w9, w9, #0xff
fffffff0270e45cc: stp x8, x11, [sp, #0x18]
fffffff0270e45d0: adrp x11, 0xfffffff027015000
fffffff0270e45d4: add x11, x11, #0xcdb
fffffff0270e45d8: stp x11, x10, [sp]
fffffff0270e45dc: str x9, [sp, #0x10]
fffffff0270e45e0: adrp x0, 0xfffffff027015000
fffffff0270e45e4: add x0, x0, #0xc8a
fffffff0270e45e8: bl 0xfffffff0270f47b4 <__start+0x5442c>
fffffff0270e45ec: adrp x10, 0xfffffff027015000
fffffff0270e45f0: add x10, x10, #0xd49
fffffff0270e45f4: b 0xfffffff0270e455c <__start+0x441d4>
fffffff0270e45f8: adrp x11, 0xfffffff027015000
fffffff0270e45fc: add x11, x11, #0xe3
fffffff0270e4600: b 0xfffffff0270e4574 <__start+0x441ec>
fffffff0270e4604: adrp x10, 0xfffffff027015000
fffffff0270e4608: add x10, x10, #0xd49
fffffff0270e460c: b 0xfffffff0270e45b0 <__start+0x44228>
fffffff0270e4610: adrp x11, 0xfffffff027015000
fffffff0270e4614: add x11, x11, #0xe3
fffffff0270e4618: b 0xfffffff0270e45c8 <__start+0x44240>
fffffff0270e461c: adrp x16, 0xfffffff02709c000 <__text+0x4000>
fffffff0270e4620: add x16, x16, #0x120
fffffff0270e4624: paciza x16
fffffff0270e4628: str x16, [x0, #0x3c0]
fffffff0270e462c: ldp x8, x9, [x0, #0x110]
fffffff0270e4630: str x8, [x0, #0x3a8]
fffffff0270e4634: str x9, [x0, #0x3b0]
fffffff0270e4638: ldr x8, [x0, #0x48]
fffffff0270e463c: mov w9, #0x2
fffffff0270e4640: bfi x9, x8, #2, #1
fffffff0270e4644: mov x0, #0x7
fffffff0270e4648: mov x1, x9
fffffff0270e464c: adr x30, 0xfffffff0270e4654 <__start+0x442cc>
fffffff0270e4650: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e4654: brk #0x1
fffffff0270e4658: pacibsp
fffffff0270e465c: stp x20, x19, [sp, #-0x20]!
fffffff0270e4660: stp x29, x30, [sp, #0x10]
fffffff0270e4664: add x29, sp, #0x10
fffffff0270e4668: mov x19, x0
fffffff0270e466c: bl 0xfffffff0270e3ff0 <__start+0x43c68>
fffffff0270e4670: isb
fffffff0270e4674: ldr x0, [x19, #0x40]
fffffff0270e4678: bl 0xfffffff0270d3b64 <__start+0x337dc>
fffffff0270e467c: mov x8, x0
fffffff0270e4680: msr SPSel, #0x0
fffffff0270e4684: mov x0, x8
fffffff0270e4688: mov x1, #0x0
fffffff0270e468c: mov x2, #0x2
fffffff0270e4690: mov x29, #0x0
fffffff0270e4694: mov x30, #0x0
fffffff0270e4698: b 0xfffffff02709b0f8 <__text+0x30f8>
fffffff0270e469c: brk #0x1
fffffff0270e46a0: bti c
fffffff0270e46a4: ldr x8, [x0, #0x38]
fffffff0270e46a8: sub x8, x8, #0x1
fffffff0270e46ac: str x8, [x0, #0x38]
fffffff0270e46b0: ldrb w8, [x0, #0x30]
fffffff0270e46b4: cmp w8, #0x1
fffffff0270e46b8: b.ne 0xfffffff0270e47f8 <__start+0x44470>
fffffff0270e46bc: mrs x8, TTBR0_EL12
fffffff0270e46c0: str x8, [x0, #0x800]
fffffff0270e46c4: mrs x8, TTBR1_EL12
fffffff0270e46c8: str x8, [x0, #0x808]
fffffff0270e46cc: mrs x8, S3_4_C15_C9_7
fffffff0270e46d0: str x8, [x0, #0x810]
fffffff0270e46d4: mrs x8, CPACR_EL12
fffffff0270e46d8: str x8, [x0, #0x7e0]
fffffff0270e46dc: mrs x8, MAIR_EL12
fffffff0270e46e0: str x8, [x0, #0x7e8]
fffffff0270e46e4: mrs x8, TCR_EL12
fffffff0270e46e8: str x8, [x0, #0x7f8]
fffffff0270e46ec: mrs x8, SCTLR_EL12
fffffff0270e46f0: str x8, [x0, #0x7f0]
fffffff0270e46f4: mrs x8, AMAIR_EL12
fffffff0270e46f8: str x8, [x0, #0x818]
fffffff0270e46fc: mrs x8, ACTLR_EL12
fffffff0270e4700: str x8, [x0, #0x820]
fffffff0270e4704: mrs x8, S3_4_C15_C2_6
fffffff0270e4708: str x8, [x0, #0x828]
fffffff0270e470c: mrs x8, MDSCR_EL1
fffffff0270e4710: str x8, [x0, #0x830]
fffffff0270e4714: mrs x8, CSSELR_EL1
fffffff0270e4718: str x8, [x0, #0x850]
fffffff0270e471c: mrs x8, S3_4_C15_C12_0
fffffff0270e4720: str x8, [x0, #0x860]
fffffff0270e4724: adrp x8, 0xfffffff027092000
fffffff0270e4728: ldrb w8, [x8, #0x1b1]
fffffff0270e472c: tbz w8, #0x0, 0xfffffff0270e4738 <__start+0x443b0>
fffffff0270e4730: mrs x8, SCXTNUM_EL0
fffffff0270e4734: str x8, [x0, #0x868]
fffffff0270e4738: mrs x8, S3_6_C15_C2_5
fffffff0270e473c: str x8, [x0, #0x878]
fffffff0270e4740: mrs x8, S3_6_C15_C15_0
fffffff0270e4744: str x8, [x0, #0x880]
fffffff0270e4748: mrs x8, S3_4_C15_C15_2
fffffff0270e474c: str x8, [x0, #0x890]
fffffff0270e4750: mrs x8, S3_4_C15_C15_5
fffffff0270e4754: str x8, [x0, #0x888]
fffffff0270e4758: mrs x8, S3_4_C15_C4_6
fffffff0270e475c: str x8, [x0, #0x898]
fffffff0270e4760: mrs x8, S3_6_C15_C6_1
fffffff0270e4764: str x8, [x0, #0x8c8]
fffffff0270e4768: mrs x8, S3_6_C15_C6_2
fffffff0270e476c: str x8, [x0, #0x8d0]
fffffff0270e4770: mrs x8, S3_6_C15_C6_3
fffffff0270e4774: str x8, [x0, #0x8d8]
fffffff0270e4778: mrs x8, S3_4_C15_C8_1
fffffff0270e477c: str x8, [x0, #0x8e0]
fffffff0270e4780: mrs x8, S3_4_C15_C8_2
fffffff0270e4784: str x8, [x0, #0x8e8]
fffffff0270e4788: mrs x8, S3_4_C15_C8_3
fffffff0270e478c: str x8, [x0, #0x8f0]
fffffff0270e4790: mrs x8, S3_6_C15_C6_0
fffffff0270e4794: str x8, [x0, #0x8f8]
fffffff0270e4798: mrs x8, S3_4_C15_C8_0
fffffff0270e479c: str x8, [x0, #0x900]
fffffff0270e47a0: mrs x8, S3_6_C15_C15_2
fffffff0270e47a4: str x8, [x0, #0x910]
fffffff0270e47a8: mrs x8, S3_6_C15_C15_3
fffffff0270e47ac: str x8, [x0, #0x918]
fffffff0270e47b0: mrs x8, S3_6_C15_C10_0
fffffff0270e47b4: str x8, [x0, #0x920]
fffffff0270e47b8: mrs x8, S3_6_C15_C10_1
fffffff0270e47bc: str x8, [x0, #0x938]
fffffff0270e47c0: mrs x8, S3_6_C15_C9_2
fffffff0270e47c4: str x8, [x0, #0x930]
fffffff0270e47c8: mrs x8, S3_4_C15_C9_1
fffffff0270e47cc: str x8, [x0, #0x940]
fffffff0270e47d0: mrs x8, S3_4_C15_C9_0
fffffff0270e47d4: str x8, [x0, #0x948]
fffffff0270e47d8: mrs x8, S3_4_C15_C9_3
fffffff0270e47dc: str x8, [x0, #0x950]
fffffff0270e47e0: mrs x8, S3_4_C15_C9_2
fffffff0270e47e4: str x8, [x0, #0x958]
fffffff0270e47e8: mrs x8, S3_4_C15_C9_4
fffffff0270e47ec: str x8, [x0, #0x960]
fffffff0270e47f0: mrs x8, S3_4_C15_C9_5
fffffff0270e47f4: str x8, [x0, #0x968]
fffffff0270e47f8: pacibsp
fffffff0270e47fc: stp x29, x30, [sp, #-0x10]!
fffffff0270e4800: mov x29, sp
fffffff0270e4804: bl 0xfffffff0270e3ff0 <__start+0x43c68>
fffffff0270e4808: isb
fffffff0270e480c: mov x0, #0x5
fffffff0270e4810: mov x1, #0x0
fffffff0270e4814: adr x30, 0xfffffff0270e481c <__start+0x44494>
fffffff0270e4818: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e481c: brk #0x1
fffffff0270e4820: bti c
fffffff0270e4824: mov x8, x1
fffffff0270e4828: mov x0, #0x2
fffffff0270e482c: mov x1, x8
fffffff0270e4830: adr x30, 0xfffffff0270e4838 <__start+0x444b0>
fffffff0270e4834: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e4838: brk #0x1
fffffff0270e483c: bti c
fffffff0270e4840: ldr x8, [x0, #0x38]
fffffff0270e4844: sub x8, x8, #0x1
fffffff0270e4848: str x8, [x0, #0x38]
fffffff0270e484c: mov x0, #0x7
fffffff0270e4850: mov x1, #0x1
fffffff0270e4854: adr x30, 0xfffffff0270e485c <__start+0x444d4>
fffffff0270e4858: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e485c: brk #0x1
fffffff0270e4860: pacibsp
fffffff0270e4864: stp x20, x19, [sp, #-0x20]!
fffffff0270e4868: stp x29, x30, [sp, #0x10]
fffffff0270e486c: add x29, sp, #0x10
fffffff0270e4870: mov x19, x2
fffffff0270e4874: mov x20, x0
fffffff0270e4878: bl 0xfffffff0270e411c <__start+0x43d94>
fffffff0270e487c: ldr x8, [x20, #0x40]
fffffff0270e4880: ldp x9, x10, [x19, #0x90]
fffffff0270e4884: msr SPSel, #0x0
fffffff0270e4888: mov x0, x8
fffffff0270e488c: mov x1, #0x0
fffffff0270e4890: mov x2, #0x1
fffffff0270e4894: mov x29, x9
fffffff0270e4898: mov x30, x10
fffffff0270e489c: b 0xfffffff02709b0f8 <__text+0x30f8>
fffffff0270e48a0: brk #0x1
fffffff0270e48a4: pacibsp
fffffff0270e48a8: stp x20, x19, [sp, #-0x20]!
fffffff0270e48ac: stp x29, x30, [sp, #0x10]
fffffff0270e48b0: add x29, sp, #0x10
fffffff0270e48b4: mov x19, x1
fffffff0270e48b8: ldr x8, [x0, #0x38]
fffffff0270e48bc: sub x8, x8, #0x1
fffffff0270e48c0: str x8, [x0, #0x38]
fffffff0270e48c4: bl 0xfffffff0270e411c <__start+0x43d94>
fffffff0270e48c8: mov x0, #0x5
fffffff0270e48cc: mov x1, x19
fffffff0270e48d0: adr x30, 0xfffffff0270e48d8 <__start+0x44550>
fffffff0270e48d4: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e48d8: brk #0x1
fffffff0270e48dc: bti c
fffffff0270e48e0: mov x8, x1
fffffff0270e48e4: mov x0, #0x2
fffffff0270e48e8: mov x1, x8
fffffff0270e48ec: adr x30, 0xfffffff0270e48f4 <__start+0x4456c>
fffffff0270e48f0: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e48f4: brk #0x1
fffffff0270e48f8: bti c
fffffff0270e48fc: ldr x8, [x0, #0x40]
fffffff0270e4900: str x8, [x2, #0xa8]
fffffff0270e4904: mov x0, #0x4
fffffff0270e4908: mov x1, #0x3000000000000
fffffff0270e490c: adr x30, 0xfffffff0270e4914 <__start+0x4458c>
fffffff0270e4910: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e4914: brk #0x1
fffffff0270e4918: bti c
fffffff0270e491c: ldp x8, x9, [x0, #0x40]
fffffff0270e4920: str x8, [x2, #0xa8]
fffffff0270e4924: str x9, [x0, #0x40]
fffffff0270e4928: mov x0, #0x3
fffffff0270e492c: mov x1, #0x2000000000000
fffffff0270e4930: adr x30, 0xfffffff0270e4938 <__start+0x445b0>
fffffff0270e4934: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e4938: brk #0x1
fffffff0270e493c: bti c
fffffff0270e4940: ldr x8, [x0, #0x40]
fffffff0270e4944: str x8, [x2, #0xa8]
fffffff0270e4948: mov x0, #0x8
fffffff0270e494c: mov x1, #0x0
fffffff0270e4950: adr x30, 0xfffffff0270e4958 <__start+0x445d0>
fffffff0270e4954: b 0xfffffff0270e30cc <__start+0x42d44>
fffffff0270e4958: brk #0x1
fffffff0270e495c: bti c
fffffff0270e4960: mov x8, x1
fffffff0270e4964: mov x0, x8
fffffff0270e4968: mov x1, #0x0
fffffff0270e496c: adr x30, 0xfffffff0270e4974 <__start+0x445ec>
fffffff0270e4970: b 0xfffffff0270e3b34 <__start+0x437ac>
fffffff0270e4974: brk #0x1
fffffff0270e4978: pacibsp
fffffff0270e497c: stp x28, x27, [sp, #-0x60]!
