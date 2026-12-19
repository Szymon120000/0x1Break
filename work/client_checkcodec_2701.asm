0xfffffff0085dcd94: hint	#34
0xfffffff0085dcd98: pacibsp
0xfffffff0085dcd9c: sub	sp, sp, #112                    ; =112
0xfffffff0085dcda0: stp	x22, x21, [sp, #64]
0xfffffff0085dcda4: stp	x20, x19, [sp, #80]
0xfffffff0085dcda8: stp	x29, x30, [sp, #96]
0xfffffff0085dcdac: add	x29, sp, #96                    ; =96
0xfffffff0085dcdb0: mov	x19, x0
0xfffffff0085dcdb4: ldr	w22, [x1, #88]
0xfffffff0085dcdb8: cmp	w22, #3                         ; =3
0xfffffff0085dcdbc: b.eq	#100 ; -> 0xfffffff0085dce20 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x8c
0xfffffff0085dcdc0: cmp	w22, #2                         ; =2
0xfffffff0085dcdc4: b.eq	#52 ; -> 0xfffffff0085dcdf8 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x64
0xfffffff0085dcdc8: cmp	w22, #1                         ; =1
0xfffffff0085dcdcc: b.ne	#124 ; -> 0xfffffff0085dce48 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb4
0xfffffff0085dcdd0: mov	x0, x19
0xfffffff0085dcdd4: ldp	x29, x30, [sp, #96]
0xfffffff0085dcdd8: ldp	x20, x19, [sp, #80]
0xfffffff0085dcddc: ldp	x22, x21, [sp, #64]
0xfffffff0085dcde0: add	sp, sp, #112                    ; =112
0xfffffff0085dcde4: autibsp
0xfffffff0085dcde8: eor	x16, x30, x30, lsl #1
0xfffffff0085dcdec: tbz	x16, #62, #8 ; -> 0xfffffff0085dcdf4 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x60
0xfffffff0085dcdf0: brk	#0xc471
0xfffffff0085dcdf4: b	#-3464 ; -> 0xfffffff0085dc06c __Z17AVE_AVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data
0xfffffff0085dcdf8: mov	x0, x19
0xfffffff0085dcdfc: ldp	x29, x30, [sp, #96]
0xfffffff0085dce00: ldp	x20, x19, [sp, #80]
0xfffffff0085dce04: ldp	x22, x21, [sp, #64]
0xfffffff0085dce08: add	sp, sp, #112                    ; =112
0xfffffff0085dce0c: autibsp
0xfffffff0085dce10: eor	x16, x30, x30, lsl #1
0xfffffff0085dce14: tbz	x16, #62, #8 ; -> 0xfffffff0085dce1c __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x88
0xfffffff0085dce18: brk	#0xc471
0xfffffff0085dce1c: b	#-2396 ; -> 0xfffffff0085dc4c0 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data
0xfffffff0085dce20: mov	x0, x19
0xfffffff0085dce24: ldp	x29, x30, [sp, #96]
0xfffffff0085dce28: ldp	x20, x19, [sp, #80]
0xfffffff0085dce2c: ldp	x22, x21, [sp, #64]
0xfffffff0085dce30: add	sp, sp, #112                    ; =112
0xfffffff0085dce34: autibsp
0xfffffff0085dce38: eor	x16, x30, x30, lsl #1
0xfffffff0085dce3c: tbz	x16, #62, #8 ; -> 0xfffffff0085dce44 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0xb0
0xfffffff0085dce40: brk	#0xc471
0xfffffff0085dce44: b	#-992 ; -> 0xfffffff0085dca64 __Z18AVE_HEVC_CheckInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x5a4
0xfffffff0085dce48: mov	w0, #116
0xfffffff0085dce4c: mov	w1, #4
0xfffffff0085dce50: bl	#760364 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085dce54: cbz	w0, #148 ; -> 0xfffffff0085dcee8 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x154
0xfffffff0085dce58: mov	w0, #116
0xfffffff0085dce5c: bl	#760424 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085dce60: mov	x21, x0
0xfffffff0085dce64: bl	#1244648 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085dce68: mov	x20, x0
0xfffffff0085dce6c: mov	w0, #4
0xfffffff0085dce70: bl	#760460 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085dce74: cbz	w21, #52 ; -> 0xfffffff0085dcea8 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x114
0xfffffff0085dce78: stp	x19, x22, [sp, #40]
0xfffffff0085dce7c: mov	w8, #714
0xfffffff0085dce80: str	x8, [sp, #32]
0xfffffff0085dce84: adrp	x8, #-19849216
0xfffffff0085dce88: add	x8, x8, #1560                   ; =1560
0xfffffff0085dce8c: stp	x0, x8, [sp, #16]
0xfffffff0085dce90: mov	w8, #116
0xfffffff0085dce94: adrp	x0, #-19849216
0xfffffff0085dce98: add	x0, x0, #1513                   ; =1513
0xfffffff0085dce9c: stp	x20, x8, [sp]
0xfffffff0085dcea0: bl	#1438280 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085dcea4: b	#68 ; -> 0xfffffff0085dcee8 __Z25AVE_Client_CheckCodecInfo12_E_AVE_DevIDP35AVE_SessionSettings_UserKernel_Data+0x154
0xfffffff0085dcea8: mov	w8, #714
0xfffffff0085dceac: stp	x19, x22, [sp, #40]
0xfffffff0085dceb0: str	x8, [sp, #32]
0xfffffff0085dceb4: adrp	x8, #-19849216
0xfffffff0085dceb8: add	x8, x8, #1560                   ; =1560
0xfffffff0085dcebc: stp	x0, x8, [sp, #16]
0xfffffff0085dcec0: mov	w8, #116
0xfffffff0085dcec4: stp	x20, x8, [sp]
0xfffffff0085dcec8: adrp	x0, #-20254720
0xfffffff0085dcecc: add	x0, x0, #2064                   ; =2064
0xfffffff0085dced0: adrp	x1, #-8040448
0xfffffff0085dced4: ldr	x1, [x1, #1024]
0xfffffff0085dced8: adrp	x3, #-19550208
0xfffffff0085dcedc: add	x3, x3, #2247                   ; =2247
0xfffffff0085dcee0: mov	w2, #0
0xfffffff0085dcee4: bl	#1437988 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085dcee8: mov	w0, #-1000
0xfffffff0085dceec: ldp	x29, x30, [sp, #96]
0xfffffff0085dcef0: ldp	x20, x19, [sp, #80]
0xfffffff0085dcef4: ldp	x22, x21, [sp, #64]
0xfffffff0085dcef8: add	sp, sp, #112                    ; =112
0xfffffff0085dcefc: retab
