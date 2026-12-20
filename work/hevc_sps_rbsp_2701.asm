00000000fffffff008732ecc <__ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter>:
fffffff008732ecc: hint	#34
fffffff008732ed0: pacibsp
fffffff008732ed4: sub	sp, sp, #176                    ; =176
fffffff008732ed8: stp	x28, x27, [sp, #80]
fffffff008732edc: stp	x26, x25, [sp, #96]
fffffff008732ee0: stp	x24, x23, [sp, #112]
fffffff008732ee4: stp	x22, x21, [sp, #128]
fffffff008732ee8: stp	x20, x19, [sp, #144]
fffffff008732eec: stp	x29, x30, [sp, #160]
fffffff008732ef0: add	x29, sp, #160                   ; =160
fffffff008732ef4: mov	x19, x2
fffffff008732ef8: mov	x21, x1
fffffff008732efc: mov	x20, x0
fffffff008732f00: ldrsb	w1, [x0, #6]
fffffff008732f04: mov	x0, x2
fffffff008732f08: mov	w2, #4
fffffff008732f0c: bl	#-177660	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008732f10: cbnz	w0, #180	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f14: ldr	w1, [x20, #8]
fffffff008732f18: mov	x0, x19
fffffff008732f1c: mov	w2, #3
fffffff008732f20: bl	#-177680	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008732f24: cbnz	w0, #160	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f28: ldrb	w8, [x20, #12]
fffffff008732f2c: and	w1, w8, #0x1
fffffff008732f30: mov	x0, x19
fffffff008732f34: bl	#-178360	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008732f38: cbnz	w0, #140	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f3c: ldr	w2, [x20, #8]
fffffff008732f40: add	x0, x20, #16                    ; =16
fffffff008732f44: mov	w1, #1
fffffff008732f48: mov	x3, x19
fffffff008732f4c: bl	#-3880	 ; -> 0xfffffff008732024 AppleAVE2Driver::AppleAVE2Driver+0xb0
fffffff008732f50: cbnz	w0, #116	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f54: ldrsb	w1, [x20, #444]
fffffff008732f58: mov	x0, x19
fffffff008732f5c: bl	#-177676	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008732f60: cbnz	w0, #100	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f64: ldr	w1, [x20, #448]
fffffff008732f68: mov	x0, x19
fffffff008732f6c: bl	#-177692	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008732f70: cbnz	w0, #84	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f74: ldr	w8, [x20, #448]
fffffff008732f78: cmp	w8, #3                          ; =3
fffffff008732f7c: b.ne	#20	 ; -> 0xfffffff008732f90 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xc4
fffffff008732f80: ldr	w1, [x20, #452]
fffffff008732f84: mov	x0, x19
fffffff008732f88: bl	#-178444	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008732f8c: cbnz	w0, #56	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732f90: ldr	w1, [x20, #456]
fffffff008732f94: mov	x0, x19
fffffff008732f98: bl	#-177736	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008732f9c: cbnz	w0, #40	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732fa0: ldr	w1, [x20, #460]
fffffff008732fa4: mov	x0, x19
fffffff008732fa8: bl	#-177752	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008732fac: cbnz	w0, #24	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008732fb0: ldrb	w8, [x20, #472]
fffffff008732fb4: and	w1, w8, #0x1
fffffff008732fb8: mov	x0, x19
fffffff008732fbc: bl	#-178496	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008732fc0: cbz	w0, #224	 ; -> 0xfffffff0087330a0 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x1d4
fffffff008732fc4: mov	x22, x0
fffffff008732fc8: mov	w0, #194
fffffff008732fcc: mov	w1, #4
fffffff008732fd0: bl	#-640852	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008732fd4: cbz	w0, #168	 ; -> 0xfffffff00873307c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x1b0
fffffff008732fd8: mov	w0, #194
fffffff008732fdc: bl	#-640792	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008732fe0: mov	x20, x0
fffffff008732fe4: bl	#-156568	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008732fe8: mov	x19, x0
fffffff008732fec: mov	w0, #4
fffffff008732ff0: bl	#-640756	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008732ff4: cbz	w20, #60	 ; -> 0xfffffff008733030 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x164
fffffff008732ff8: mov	w8, #334
fffffff008732ffc: adrp	x9, #-21331968
fffffff008733000: add	x9, x9, #2086                   ; =2086
fffffff008733004: stp	x8, x22, [sp, #40]
fffffff008733008: adrp	x8, #-21053440
fffffff00873300c: add	x8, x8, #1253                   ; =1253
fffffff008733010: stp	x8, x9, [sp, #24]
fffffff008733014: str	x0, [sp, #16]
fffffff008733018: mov	w8, #194
fffffff00873301c: adrp	x0, #-21057536
fffffff008733020: add	x0, x0, #2148                   ; =2148
fffffff008733024: stp	x19, x8, [sp]
fffffff008733028: bl	#37056	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff00873302c: b	#80	 ; -> 0xfffffff00873307c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x1b0
fffffff008733030: mov	x8, x22
fffffff008733034: str	x8, [sp, #48]
fffffff008733038: mov	w8, #334
fffffff00873303c: adrp	x9, #-21336064
fffffff008733040: add	x9, x9, #2086                   ; =2086
fffffff008733044: stp	x9, x8, [sp, #32]
fffffff008733048: adrp	x8, #-21053440
fffffff00873304c: add	x8, x8, #1253                   ; =1253
fffffff008733050: stp	x0, x8, [sp, #16]
fffffff008733054: mov	w8, #194
fffffff008733058: stp	x19, x8, [sp]
fffffff00873305c: adrp	x0, #-21659648
fffffff008733060: add	x0, x0, #2064                   ; =2064
fffffff008733064: adrp	x1, #-9445376
fffffff008733068: ldr	x1, [x1, #1024]
fffffff00873306c: adrp	x3, #-20676608
fffffff008733070: add	x3, x3, #117                    ; =117
fffffff008733074: mov	w2, #0
fffffff008733078: bl	#36752	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff00873307c: mov	x0, x22
fffffff008733080: ldp	x29, x30, [sp, #160]
fffffff008733084: ldp	x20, x19, [sp, #144]
fffffff008733088: ldp	x22, x21, [sp, #128]
fffffff00873308c: ldp	x24, x23, [sp, #112]
fffffff008733090: ldp	x26, x25, [sp, #96]
fffffff008733094: ldp	x28, x27, [sp, #80]
fffffff008733098: add	sp, sp, #176                    ; =176
fffffff00873309c: retab
fffffff0087330a0: ldrb	w8, [x20, #472]
fffffff0087330a4: tbz	w8, #0, #68	 ; -> 0xfffffff0087330e8 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x21c
fffffff0087330a8: ldr	w1, [x20, #476]
fffffff0087330ac: mov	x0, x19
fffffff0087330b0: bl	#-178016	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087330b4: cbnz	w0, #-240	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087330b8: ldr	w1, [x20, #480]
fffffff0087330bc: mov	x0, x19
fffffff0087330c0: bl	#-178032	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087330c4: cbnz	w0, #-256	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087330c8: ldr	w1, [x20, #484]
fffffff0087330cc: mov	x0, x19
fffffff0087330d0: bl	#-178048	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087330d4: cbnz	w0, #-272	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087330d8: ldr	w1, [x20, #488]
fffffff0087330dc: mov	x0, x19
fffffff0087330e0: bl	#-178064	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087330e4: cbnz	w0, #-288	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087330e8: ldr	w1, [x20, #492]
fffffff0087330ec: mov	x0, x19
fffffff0087330f0: bl	#-178080	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087330f4: cbnz	w0, #-304	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087330f8: ldr	w1, [x20, #496]
fffffff0087330fc: mov	x0, x19
fffffff008733100: bl	#-178096	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733104: cbnz	w0, #-320	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733108: ldr	w1, [x20, #500]
fffffff00873310c: mov	x0, x19
fffffff008733110: bl	#-178112	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733114: cbnz	w0, #-336	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733118: ldrb	w8, [x20, #504]
fffffff00873311c: and	w1, w8, #0x1
fffffff008733120: mov	x0, x19
fffffff008733124: bl	#-178856	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733128: cbnz	w0, #-356	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff00873312c: ldr	w8, [x20, #8]
fffffff008733130: cmp	w8, #6                          ; =6
fffffff008733134: b.hi	#1024	 ; -> 0xfffffff008733534 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x668
fffffff008733138: add	x10, x21, #5, lsl #12           ; =20480
fffffff00873313c: add	x9, x20, #1, lsl #12            ; =4096
fffffff008733140: stp	x10, x9, [sp, #64]
fffffff008733144: ldrb	w9, [x20, #504]
fffffff008733148: add	x23, x20, #508                  ; =508
fffffff00873314c: add	x26, x20, #536                  ; =536
fffffff008733150: add	x27, x20, #564                  ; =564
fffffff008733154: tst	w9, #0x1
fffffff008733158: csel	x28, xzr, x8, ne
fffffff00873315c: sub	x24, x28, #1                    ; =1
fffffff008733160: lsl	x25, x28, #2
fffffff008733164: cmp	x25, w25, sxtw
fffffff008733168: add	x8, x23, w25, sxtw
fffffff00873316c: add	x16, x23, x25
fffffff008733170: movk	x16, #11181, lsl #48
fffffff008733174: csel	x8, x8, x16, eq
fffffff008733178: ldr	w1, [x8]
fffffff00873317c: mov	x0, x19
fffffff008733180: bl	#-178224	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733184: cbnz	w0, #-448	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733188: cmp	x25, w25, sxtw
fffffff00873318c: add	x8, x26, w25, sxtw
fffffff008733190: add	x16, x26, x25
fffffff008733194: movk	x16, #11181, lsl #48
fffffff008733198: csel	x8, x8, x16, eq
fffffff00873319c: ldr	w1, [x8]
fffffff0087331a0: mov	x0, x19
fffffff0087331a4: bl	#-178260	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087331a8: cbnz	w0, #-484	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087331ac: cmp	x25, w25, sxtw
fffffff0087331b0: add	x8, x27, w25, sxtw
fffffff0087331b4: add	x16, x27, x25
fffffff0087331b8: movk	x16, #11181, lsl #48
fffffff0087331bc: csel	x8, x8, x16, eq
fffffff0087331c0: ldr	w1, [x8]
fffffff0087331c4: mov	x0, x19
fffffff0087331c8: bl	#-178296	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087331cc: cbnz	w0, #-520	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087331d0: add	x28, x28, #1                    ; =1
fffffff0087331d4: ldr	w8, [x20, #8]
fffffff0087331d8: add	x24, x24, #1                    ; =1
fffffff0087331dc: cmp	x24, x8
fffffff0087331e0: b.lo	#-128	 ; -> 0xfffffff008733160 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x294
fffffff0087331e4: ldr	w1, [x20, #592]
fffffff0087331e8: mov	x0, x19
fffffff0087331ec: bl	#-178332	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087331f0: cbnz	w0, #-556	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087331f4: ldr	w1, [x20, #596]
fffffff0087331f8: mov	x0, x19
fffffff0087331fc: bl	#-178348	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733200: cbnz	w0, #-572	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733204: ldr	w1, [x20, #600]
fffffff008733208: mov	x0, x19
fffffff00873320c: bl	#-178364	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733210: cbnz	w0, #-588	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733214: ldr	w1, [x20, #604]
fffffff008733218: mov	x0, x19
fffffff00873321c: bl	#-178380	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733220: cbnz	w0, #-604	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733224: ldr	w1, [x20, #608]
fffffff008733228: mov	x0, x19
fffffff00873322c: bl	#-178396	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733230: cbnz	w0, #-620	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733234: ldr	w1, [x20, #612]
fffffff008733238: mov	x0, x19
fffffff00873323c: bl	#-178412	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733240: cbnz	w0, #-636	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733244: ldrb	w8, [x20, #616]
fffffff008733248: and	w1, w8, #0x1
fffffff00873324c: mov	x0, x19
fffffff008733250: bl	#-179156	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733254: cbnz	w0, #-656	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733258: ldrb	w8, [x20, #616]
fffffff00873325c: tbz	w8, #0, #48	 ; -> 0xfffffff00873328c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x3c0
fffffff008733260: ldrb	w8, [x20, #617]
fffffff008733264: and	w1, w8, #0x1
fffffff008733268: mov	x0, x19
fffffff00873326c: bl	#-179184	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733270: cbnz	w0, #-684	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733274: ldrb	w8, [x20, #617]
fffffff008733278: tbz	w8, #0, #20	 ; -> 0xfffffff00873328c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x3c0
fffffff00873327c: mov	x0, x20
fffffff008733280: mov	x1, x19
fffffff008733284: bl	#696	 ; -> 0xfffffff00873353c __ZNK8HEVC_SPS23write_scaling_list_dataEP16AVE_SyntaxWriter
fffffff008733288: cbnz	w0, #-708	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff00873328c: ldr	x8, [sp, #72]
fffffff008733290: ldrb	w8, [x8, #2836]
fffffff008733294: and	w1, w8, #0x1
fffffff008733298: mov	x0, x19
fffffff00873329c: bl	#-179232	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087332a0: cbnz	w0, #-732	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087332a4: ldr	x8, [sp, #72]
fffffff0087332a8: ldrb	w8, [x8, #2837]
fffffff0087332ac: and	w1, w8, #0x1
fffffff0087332b0: mov	x0, x19
fffffff0087332b4: bl	#-179256	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087332b8: cbnz	w0, #-756	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087332bc: ldr	x8, [sp, #72]
fffffff0087332c0: ldrb	w8, [x8, #2838]
fffffff0087332c4: and	w1, w8, #0x1
fffffff0087332c8: mov	x0, x19
fffffff0087332cc: bl	#-179280	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087332d0: cbnz	w0, #-780	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087332d4: ldr	x8, [sp, #72]
fffffff0087332d8: ldrb	w8, [x8, #2838]
fffffff0087332dc: tbz	w8, #0, #100	 ; -> 0xfffffff008733340 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x474
fffffff0087332e0: ldr	w1, [x20, #6936]
fffffff0087332e4: mov	x0, x19
fffffff0087332e8: mov	w2, #4
fffffff0087332ec: bl	#-178652	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff0087332f0: cbnz	w0, #-812	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087332f4: ldr	w1, [x20, #6940]
fffffff0087332f8: mov	x0, x19
fffffff0087332fc: mov	w2, #4
fffffff008733300: bl	#-178672	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008733304: cbnz	w0, #-832	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733308: ldr	w1, [x20, #6944]
fffffff00873330c: mov	x0, x19
fffffff008733310: bl	#-178624	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733314: cbnz	w0, #-848	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733318: ldr	w1, [x20, #6948]
fffffff00873331c: mov	x0, x19
fffffff008733320: bl	#-178640	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733324: cbnz	w0, #-864	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733328: ldr	x8, [sp, #72]
fffffff00873332c: ldrb	w8, [x8, #2856]
fffffff008733330: and	w1, w8, #0x1
fffffff008733334: mov	x0, x19
fffffff008733338: bl	#-179388	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff00873333c: cbnz	w0, #-888	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733340: mov	w0, #194
fffffff008733344: mov	w1, #7
fffffff008733348: bl	#-641740	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff00873334c: cbz	w0, #112	 ; -> 0xfffffff0087333bc __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x4f0
fffffff008733350: mov	w0, #194
fffffff008733354: bl	#-641680	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008733358: mov	x23, x0
fffffff00873335c: bl	#-157456	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008733360: mov	x22, x0
fffffff008733364: mov	w0, #7
fffffff008733368: bl	#-641644	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff00873336c: ldr	w8, [x21]
fffffff008733370: cbz	w23, #32	 ; -> 0xfffffff008733390 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x4c4
fffffff008733374: stp	x0, x8, [sp, #16]
fffffff008733378: mov	w8, #194
fffffff00873337c: stp	x22, x8, [sp]
fffffff008733380: adrp	x0, #-21057536
fffffff008733384: add	x0, x0, #2095                   ; =2095
fffffff008733388: bl	#36192	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff00873338c: b	#48	 ; -> 0xfffffff0087333bc __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x4f0
fffffff008733390: stp	x0, x8, [sp, #16]
fffffff008733394: mov	w8, #194
fffffff008733398: stp	x22, x8, [sp]
fffffff00873339c: adrp	x0, #-21659648
fffffff0087333a0: add	x0, x0, #2064                   ; =2064
fffffff0087333a4: adrp	x1, #-9445376
fffffff0087333a8: ldr	x1, [x1, #1024]
fffffff0087333ac: adrp	x3, #-20676608
fffffff0087333b0: add	x3, x3, #65                     ; =65
fffffff0087333b4: mov	w2, #0
fffffff0087333b8: bl	#35920	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0087333bc: ldr	w1, [x21]
fffffff0087333c0: mov	x0, x19
fffffff0087333c4: bl	#-178804	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff0087333c8: cbnz	w0, #-1028	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087333cc: ldr	w2, [x21]
fffffff0087333d0: cmp	w2, #64                         ; =64
fffffff0087333d4: b.gt	#352	 ; -> 0xfffffff008733534 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x668
fffffff0087333d8: cmp	w2, #1                          ; =1
fffffff0087333dc: b.lt	#48	 ; -> 0xfffffff00873340c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x540
fffffff0087333e0: mov	w23, #0
fffffff0087333e4: mov	x0, x21
fffffff0087333e8: mov	x1, x23
fffffff0087333ec: mov	w3, #0
fffffff0087333f0: mov	x4, x19
fffffff0087333f4: bl	#888	 ; -> 0xfffffff00873376c __ZNK8HEVC_RPS22short_term_ref_pic_setEiiiP16AVE_SyntaxWriter
fffffff0087333f8: cbnz	w0, #-1076	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087333fc: add	w23, w23, #1                    ; =1
fffffff008733400: ldr	w2, [x21]
fffffff008733404: cmp	w23, w2
fffffff008733408: b.lt	#-36	 ; -> 0xfffffff0087333e4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x518
fffffff00873340c: ldr	x8, [sp, #64]
fffffff008733410: ldrb	w8, [x8, #2664]
fffffff008733414: and	w1, w8, #0x1
fffffff008733418: mov	x0, x19
fffffff00873341c: bl	#-179616	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733420: cbnz	w0, #-1116	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733424: ldr	x8, [sp, #64]
fffffff008733428: ldrb	w8, [x8, #2664]
fffffff00873342c: tbz	w8, #0, #132	 ; -> 0xfffffff0087334b0 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x5e4
fffffff008733430: ldr	x8, [sp, #64]
fffffff008733434: ldr	w1, [x8, #2668]
fffffff008733438: mov	x0, x19
fffffff00873343c: bl	#-178924	 ; -> 0xfffffff008707950 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x538
fffffff008733440: cbnz	w0, #-1148	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733444: ldr	x8, [sp, #64]
fffffff008733448: ldr	w8, [x8, #2668]
fffffff00873344c: cmp	w8, #16                         ; =16
fffffff008733450: b.gt	#228	 ; -> 0xfffffff008733534 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x668
fffffff008733454: cmp	w8, #1                          ; =1
fffffff008733458: b.lt	#88	 ; -> 0xfffffff0087334b0 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x5e4
fffffff00873345c: mov	x23, #0
fffffff008733460: mov	w8, #23152
fffffff008733464: add	x24, x21, x8
fffffff008733468: mov	w8, #23216
fffffff00873346c: add	x21, x21, x8
fffffff008733470: ldr	w1, [x24, x23, lsl #2]
fffffff008733474: ldr	w8, [x20, #500]
fffffff008733478: add	w2, w8, #4                      ; =4
fffffff00873347c: mov	x0, x19
fffffff008733480: bl	#-179056	 ; -> 0xfffffff008707910 __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x4f8
fffffff008733484: cbnz	w0, #-1216	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733488: ldrb	w8, [x21, x23]
fffffff00873348c: and	w1, w8, #0x1
fffffff008733490: mov	x0, x19
fffffff008733494: bl	#-179736	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733498: cbnz	w0, #-1236	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff00873349c: add	x23, x23, #1                    ; =1
fffffff0087334a0: ldr	x8, [sp, #64]
fffffff0087334a4: ldrsw	x8, [x8, #2668]
fffffff0087334a8: cmp	x23, x8
fffffff0087334ac: b.lt	#-60	 ; -> 0xfffffff008733470 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x5a4
fffffff0087334b0: ldr	x8, [sp, #72]
fffffff0087334b4: ldrb	w8, [x8, #2992]
fffffff0087334b8: and	w1, w8, #0x1
fffffff0087334bc: mov	x0, x19
fffffff0087334c0: bl	#-179780	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087334c4: cbnz	w0, #-1280	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087334c8: ldr	x8, [sp, #72]
fffffff0087334cc: ldrb	w8, [x8, #2993]
fffffff0087334d0: and	w1, w8, #0x1
fffffff0087334d4: mov	x0, x19
fffffff0087334d8: bl	#-179804	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087334dc: cbnz	w0, #-1304	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087334e0: ldr	x8, [sp, #72]
fffffff0087334e4: ldrb	w8, [x8, #2996]
fffffff0087334e8: and	w1, w8, #0x1
fffffff0087334ec: mov	x0, x19
fffffff0087334f0: bl	#-179828	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff0087334f4: cbnz	w0, #-1328	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff0087334f8: ldr	x8, [sp, #72]
fffffff0087334fc: ldrb	w8, [x8, #2996]
fffffff008733500: tbz	w8, #0, #20	 ; -> 0xfffffff008733514 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x648
fffffff008733504: mov	x0, x20
fffffff008733508: mov	x1, x19
fffffff00873350c: bl	#1828	 ; -> 0xfffffff008733c30 __ZNK8HEVC_SPS20Write_vui_parametersEP16AVE_SyntaxWriter
fffffff008733510: cbnz	w0, #-1356	 ; -> 0xfffffff008732fc4 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xf8
fffffff008733514: ldr	x8, [sp, #72]
fffffff008733518: ldrb	w8, [x8, #3164]
fffffff00873351c: and	w1, w8, #0x1
fffffff008733520: mov	x0, x19
fffffff008733524: bl	#-179880	 ; -> 0xfffffff00870767c __Z24AVE_IOP_GetCurrTime_AionP7AVE_Reg+0x264
fffffff008733528: mov	x22, x0
fffffff00873352c: cbnz	w0, #-1380	 ; -> 0xfffffff008732fc8 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xfc
fffffff008733530: b	#-1204	 ; -> 0xfffffff00873307c __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0x1b0
fffffff008733534: mov	w22, #-1001
fffffff008733538: b	#-1392	 ; -> 0xfffffff008732fc8 __ZNK8HEVC_SPS28Write_seq_parameter_set_rbspEP8HEVC_RPSP16AVE_SyntaxWriter+0xfc

00000000fffffff00873353c <__ZNK8HEVC_SPS23write_scaling_list_dataEP16AVE_SyntaxWriter>:
