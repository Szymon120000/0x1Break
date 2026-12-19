0xfffffff008701a7c: hint	#34
0xfffffff008701a80: pacibsp
0xfffffff008701a84: stp	x20, x19, [sp, #-32]!
0xfffffff008701a88: stp	x29, x30, [sp, #16]
0xfffffff008701a8c: add	x29, sp, #16                    ; =16
0xfffffff008701a90: mov	x20, x1
0xfffffff008701a94: mov	x19, x0
0xfffffff008701a98: bl	#-1099308 ; -> 0xfffffff0085f546c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x304
0xfffffff008701a9c: cbz	x0, #28 ; -> 0xfffffff008701ab8 __ZN9AVE_SVERC5PrintEjiPKci+0x52c
0xfffffff008701aa0: ldr	w8, [x20]
0xfffffff008701aa4: sub	w8, w8, #2                      ; =2
0xfffffff008701aa8: cmn	w8, #3                          ; =3
0xfffffff008701aac: b.hs	#20 ; -> 0xfffffff008701ac0 __ZN9AVE_SVERC5PrintEjiPKci+0x534
0xfffffff008701ab0: mov	w0, #-1018
0xfffffff008701ab4: b	#32 ; -> 0xfffffff008701ad4 __ZN9AVE_SVERC5PrintEjiPKci+0x548
0xfffffff008701ab8: mov	w0, #-1002
0xfffffff008701abc: b	#24 ; -> 0xfffffff008701ad4 __ZN9AVE_SVERC5PrintEjiPKci+0x548
0xfffffff008701ac0: ldr	w2, [x20, #4]
0xfffffff008701ac4: sub	w8, w2, #2                      ; =2
0xfffffff008701ac8: cmn	w8, #3                          ; =3
0xfffffff008701acc: b.hs	#20 ; -> 0xfffffff008701ae0 __ZN9AVE_SVERC5PrintEjiPKci+0x554
0xfffffff008701ad0: mov	w0, #-1015
0xfffffff008701ad4: ldp	x29, x30, [sp, #16]
0xfffffff008701ad8: ldp	x20, x19, [sp], #32
0xfffffff008701adc: retab
0xfffffff008701ae0: ldr	w8, [x20, #8]
0xfffffff008701ae4: cmp	w8, #4                          ; =4
0xfffffff008701ae8: b.hi	#-56 ; -> 0xfffffff008701ab0 __ZN9AVE_SVERC5PrintEjiPKci+0x524
0xfffffff008701aec: add	x3, x20, #12                    ; =12
0xfffffff008701af0: mov	x0, x19
0xfffffff008701af4: mov	x1, #0
0xfffffff008701af8: ldp	x29, x30, [sp, #16]
0xfffffff008701afc: ldp	x20, x19, [sp], #32
0xfffffff008701b00: autibsp
0xfffffff008701b04: eor	x16, x30, x30, lsl #1
0xfffffff008701b08: tbz	x16, #62, #8 ; -> 0xfffffff008701b10 __ZN9AVE_SVERC5PrintEjiPKci+0x584
0xfffffff008701b0c: brk	#0xc471
0xfffffff008701b10: b	#103824 ; -> 0xfffffff00871b0a0 __ZN7AVC_PPS8GenerateEPKsiiP16_S_AVE_PSContext+0x3e8
