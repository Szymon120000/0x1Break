0xfffffff00871d0c4: hint	#34
0xfffffff00871d0c8: pacibsp
0xfffffff00871d0cc: sub	sp, sp, #160                    ; =160
0xfffffff00871d0d0: stp	x24, x23, [sp, #96]
0xfffffff00871d0d4: stp	x22, x21, [sp, #112]
0xfffffff00871d0d8: stp	x20, x19, [sp, #128]
0xfffffff00871d0dc: stp	x29, x30, [sp, #144]
0xfffffff00871d0e0: add	x29, sp, #144                   ; =144
0xfffffff00871d0e4: mov	x21, x2
0xfffffff00871d0e8: mov	x20, x1
0xfffffff00871d0ec: mov	x19, x0
0xfffffff00871d0f0: ldr	x8, [x2, #16]
0xfffffff00871d0f4: tbnz	x8, #63, #140 ; -> 0xfffffff00871d180 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0xbc
0xfffffff00871d0f8: ldr	x8, [x21, #24]
0xfffffff00871d0fc: tbnz	x8, #63, #20 ; -> 0xfffffff00871d110 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x4c
0xfffffff00871d100: ldr	x8, [x21, #32]
0xfffffff00871d104: tbnz	x8, #63, #12 ; -> 0xfffffff00871d110 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x4c
0xfffffff00871d108: mov	w0, #0
0xfffffff00871d10c: b	#404 ; -> 0xfffffff00871d2a0 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x1dc
0xfffffff00871d110: mov	w0, #81
0xfffffff00871d114: mov	w1, #4
0xfffffff00871d118: bl	#-551068 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871d11c: cbz	w0, #384 ; -> 0xfffffff00871d29c __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x1d8
0xfffffff00871d120: mov	w0, #81
0xfffffff00871d124: bl	#-551008 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871d128: mov	x23, x0
0xfffffff00871d12c: bl	#-66784 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871d130: mov	x22, x0
0xfffffff00871d134: mov	w0, #4
0xfffffff00871d138: bl	#-550972 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871d13c: ldr	x8, [x21]
0xfffffff00871d140: ldp	x9, x10, [x21, #24]
0xfffffff00871d144: cbz	w23, #180 ; -> 0xfffffff00871d1f8 __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x134
0xfffffff00871d148: stp	x9, x10, [sp, #80]
0xfffffff00871d14c: stp	x21, x8, [sp, #64]
0xfffffff00871d150: stp	x19, x20, [sp, #48]
0xfffffff00871d154: adrp	x8, #-20979712
0xfffffff00871d158: add	x8, x8, #2791                   ; =2791
0xfffffff00871d15c: mov	w9, #34
0xfffffff00871d160: stp	x9, x8, [sp, #32]
0xfffffff00871d164: adrp	x8, #-20979712
0xfffffff00871d168: add	x8, x8, #2707                   ; =2707
0xfffffff00871d16c: stp	x0, x8, [sp, #16]
0xfffffff00871d170: mov	w8, #81
0xfffffff00871d174: adrp	x0, #-20979712
0xfffffff00871d178: add	x0, x0, #2728                   ; =2728
0xfffffff00871d17c: b	#112 ; -> 0xfffffff00871d1ec __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x128
0xfffffff00871d180: mov	w0, #81
0xfffffff00871d184: mov	w1, #4
0xfffffff00871d188: bl	#-551180 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00871d18c: cbz	w0, #272 ; -> 0xfffffff00871d29c __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x1d8
0xfffffff00871d190: mov	w0, #81
0xfffffff00871d194: bl	#-551120 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00871d198: mov	x23, x0
0xfffffff00871d19c: bl	#-66896 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00871d1a0: mov	x22, x0
0xfffffff00871d1a4: mov	w0, #4
0xfffffff00871d1a8: bl	#-551084 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00871d1ac: ldr	x8, [x21]
0xfffffff00871d1b0: ldr	x9, [x21, #16]
0xfffffff00871d1b4: cbz	w23, #152 ; -> 0xfffffff00871d24c __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x188
0xfffffff00871d1b8: stp	x8, x9, [sp, #72]
0xfffffff00871d1bc: stp	x20, x21, [sp, #56]
0xfffffff00871d1c0: adrp	x8, #-21032960
0xfffffff00871d1c4: add	x8, x8, #1107                   ; =1107
0xfffffff00871d1c8: mov	w9, #28
0xfffffff00871d1cc: stp	x8, x19, [sp, #40]
0xfffffff00871d1d0: adrp	x8, #-20979712
0xfffffff00871d1d4: add	x8, x8, #2707                   ; =2707
0xfffffff00871d1d8: stp	x8, x9, [sp, #24]
0xfffffff00871d1dc: str	x0, [sp, #16]
0xfffffff00871d1e0: mov	w8, #81
0xfffffff00871d1e4: adrp	x0, #-21032960
0xfffffff00871d1e8: add	x0, x0, #1026                   ; =1026
0xfffffff00871d1ec: stp	x22, x8, [sp]
0xfffffff00871d1f0: bl	#126712 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00871d1f4: b	#168 ; -> 0xfffffff00871d29c __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x1d8
0xfffffff00871d1f8: stp	x9, x10, [sp, #80]
0xfffffff00871d1fc: stp	x21, x8, [sp, #64]
0xfffffff00871d200: stp	x19, x20, [sp, #48]
0xfffffff00871d204: adrp	x8, #-20979712
0xfffffff00871d208: add	x8, x8, #2791                   ; =2791
0xfffffff00871d20c: mov	w9, #34
0xfffffff00871d210: stp	x9, x8, [sp, #32]
0xfffffff00871d214: adrp	x8, #-20979712
0xfffffff00871d218: add	x8, x8, #2707                   ; =2707
0xfffffff00871d21c: stp	x0, x8, [sp, #16]
0xfffffff00871d220: mov	w8, #81
0xfffffff00871d224: adrp	x3, #-20606976
0xfffffff00871d228: add	x3, x3, #3488                   ; =3488
0xfffffff00871d22c: stp	x22, x8, [sp]
0xfffffff00871d230: adrp	x0, #-21569536
0xfffffff00871d234: add	x0, x0, #2064                   ; =2064
0xfffffff00871d238: adrp	x1, #-9355264
0xfffffff00871d23c: ldr	x1, [x1, #1024]
0xfffffff00871d240: mov	w2, #0
0xfffffff00871d244: bl	#126404 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871d248: b	#84 ; -> 0xfffffff00871d29c __Z20AVE_UCCmd_CheckParam12_E_AVE_DevID17_E_AVE_ClientTypeP16_S_AVE_UCInParam+0x1d8
0xfffffff00871d24c: stp	x8, x9, [sp, #72]
0xfffffff00871d250: stp	x20, x21, [sp, #56]
0xfffffff00871d254: adrp	x8, #-21032960
0xfffffff00871d258: add	x8, x8, #1107                   ; =1107
0xfffffff00871d25c: mov	w9, #28
0xfffffff00871d260: stp	x8, x19, [sp, #40]
0xfffffff00871d264: adrp	x8, #-20979712
0xfffffff00871d268: add	x8, x8, #2707                   ; =2707
0xfffffff00871d26c: stp	x8, x9, [sp, #24]
0xfffffff00871d270: mov	w8, #81
0xfffffff00871d274: adrp	x3, #-20606976
0xfffffff00871d278: add	x3, x3, #3425                   ; =3425
0xfffffff00871d27c: stp	x8, x0, [sp, #8]
0xfffffff00871d280: str	x22, [sp]
0xfffffff00871d284: adrp	x0, #-21569536
0xfffffff00871d288: add	x0, x0, #2064                   ; =2064
0xfffffff00871d28c: adrp	x1, #-9355264
0xfffffff00871d290: ldr	x1, [x1, #1024]
0xfffffff00871d294: mov	w2, #0
0xfffffff00871d298: bl	#126320 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871d29c: mov	w0, #-1001
0xfffffff00871d2a0: ldp	x29, x30, [sp, #144]
0xfffffff00871d2a4: ldp	x20, x19, [sp, #128]
0xfffffff00871d2a8: ldp	x22, x21, [sp, #112]
0xfffffff00871d2ac: ldp	x24, x23, [sp, #96]
0xfffffff00871d2b0: add	sp, sp, #160                    ; =160
0xfffffff00871d2b4: retab
