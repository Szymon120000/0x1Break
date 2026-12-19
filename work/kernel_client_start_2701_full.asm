0xfffffff0085e4c88: hint	#34
0xfffffff0085e4c8c: pacibsp
0xfffffff0085e4c90: stp	x28, x27, [sp, #-96]!
0xfffffff0085e4c94: stp	x26, x25, [sp, #16]
0xfffffff0085e4c98: stp	x24, x23, [sp, #32]
0xfffffff0085e4c9c: stp	x22, x21, [sp, #48]
0xfffffff0085e4ca0: stp	x20, x19, [sp, #64]
0xfffffff0085e4ca4: stp	x29, x30, [sp, #80]
0xfffffff0085e4ca8: add	x29, sp, #80                    ; =80
0xfffffff0085e4cac: sub	sp, sp, #448                    ; =448
0xfffffff0085e4cb0: mov	x24, x6
0xfffffff0085e4cb4: mov	x27, x5
0xfffffff0085e4cb8: mov	x23, x4
0xfffffff0085e4cbc: mov	x22, x3
0xfffffff0085e4cc0: mov	x21, x2
0xfffffff0085e4cc4: mov	x20, x1
0xfffffff0085e4cc8: mov	x19, x0
0xfffffff0085e4ccc: adrp	x8, #-8073216
0xfffffff0085e4cd0: ldr	x8, [x8, #1016]
0xfffffff0085e4cd4: ldr	x8, [x8]
0xfffffff0085e4cd8: stur	x8, [x29, #-96]
0xfffffff0085e4cdc: stur	xzr, [x29, #-136]
0xfffffff0085e4ce0: movi	v0.2d, #0000000000000000
0xfffffff0085e4ce4: stp	q0, q0, [x29, #-128]
0xfffffff0085e4ce8: stp	q0, q0, [sp, #352]
0xfffffff0085e4cec: stp	q0, q0, [sp, #320]
0xfffffff0085e4cf0: stp	q0, q0, [sp, #288]
0xfffffff0085e4cf4: stp	q0, q0, [sp, #256]
0xfffffff0085e4cf8: stp	q0, q0, [sp, #224]
0xfffffff0085e4cfc: stp	q0, q0, [sp, #192]
0xfffffff0085e4d00: stp	q0, q0, [sp, #160]
0xfffffff0085e4d04: stp	q0, q0, [sp, #128]
0xfffffff0085e4d08: mov	w0, #116
0xfffffff0085e4d0c: mov	w1, #6
0xfffffff0085e4d10: bl	#727916 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e4d14: cbz	w0, #156 ; -> 0xfffffff0085e4db0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x128
0xfffffff0085e4d18: mov	w0, #116
0xfffffff0085e4d1c: bl	#727976 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e4d20: mov	x26, x0
0xfffffff0085e4d24: bl	#1212200 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e4d28: mov	x25, x0
0xfffffff0085e4d2c: mov	w0, #6
0xfffffff0085e4d30: bl	#728012 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e4d34: cbz	w26, #52 ; -> 0xfffffff0085e4d68 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xe0
0xfffffff0085e4d38: stp	x23, x24, [sp, #64]
0xfffffff0085e4d3c: stp	x21, x22, [sp, #48]
0xfffffff0085e4d40: stp	x19, x20, [sp, #32]
0xfffffff0085e4d44: adrp	x8, #-19873792
0xfffffff0085e4d48: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4d4c: stp	x0, x8, [sp, #16]
0xfffffff0085e4d50: mov	w8, #116
0xfffffff0085e4d54: adrp	x0, #-19873792
0xfffffff0085e4d58: add	x0, x0, #1306                   ; =1306
0xfffffff0085e4d5c: stp	x25, x8, [sp]
0xfffffff0085e4d60: bl	#1405832 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e4d64: b	#76 ; -> 0xfffffff0085e4db0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x128
0xfffffff0085e4d68: stp	x23, x24, [sp, #64]
0xfffffff0085e4d6c: mov	x8, x22
0xfffffff0085e4d70: mov	x9, x21
0xfffffff0085e4d74: stp	x9, x8, [sp, #48]
0xfffffff0085e4d78: stp	x19, x20, [sp, #32]
0xfffffff0085e4d7c: adrp	x8, #-19873792
0xfffffff0085e4d80: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4d84: stp	x0, x8, [sp, #16]
0xfffffff0085e4d88: mov	w8, #116
0xfffffff0085e4d8c: stp	x25, x8, [sp]
0xfffffff0085e4d90: adrp	x0, #-20287488
0xfffffff0085e4d94: add	x0, x0, #2064                   ; =2064
0xfffffff0085e4d98: adrp	x1, #-8073216
0xfffffff0085e4d9c: ldr	x1, [x1, #1024]
0xfffffff0085e4da0: adrp	x3, #-19574784
0xfffffff0085e4da4: add	x3, x3, #1367                   ; =1367
0xfffffff0085e4da8: mov	w2, #0
0xfffffff0085e4dac: bl	#1405532 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e4db0: cbz	x19, #224 ; -> 0xfffffff0085e4e90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x208
0xfffffff0085e4db4: cbz	x20, #220 ; -> 0xfffffff0085e4e90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x208
0xfffffff0085e4db8: cbz	w21, #216 ; -> 0xfffffff0085e4e90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x208
0xfffffff0085e4dbc: tbnz	w22, #31, #212 ; -> 0xfffffff0085e4e90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x208
0xfffffff0085e4dc0: cbz	x23, #208 ; -> 0xfffffff0085e4e90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x208
0xfffffff0085e4dc4: ldr	w8, [x19, #628]
0xfffffff0085e4dc8: cmp	w8, #1                          ; =1
0xfffffff0085e4dcc: b.ne	#316 ; -> 0xfffffff0085e4f08 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x280
0xfffffff0085e4dd0: bl	#1212028 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e4dd4: mov	x26, x0
0xfffffff0085e4dd8: adrp	x8, #-19963904
0xfffffff0085e4ddc: add	x8, x8, #873                    ; =873
0xfffffff0085e4de0: cmp	x24, #0                         ; =0
0xfffffff0085e4de4: csel	x8, x8, x24, eq
0xfffffff0085e4de8: str	x8, [sp]
0xfffffff0085e4dec: adrp	x2, #-19873792
0xfffffff0085e4df0: add	x2, x2, #795                    ; =795
0xfffffff0085e4df4: add	x0, x19, #104                   ; =104
0xfffffff0085e4df8: mov	w1, #512
0xfffffff0085e4dfc: bl	#912720 ; -> 0xfffffff0086c3b4c __ZN11AVE_BufPool9ReaderGetE12_E_AVE_BPDirPPvPiS3_+0x1544
0xfffffff0085e4e00: mov	x0, x19
0xfffffff0085e4e04: mov	x1, x21
0xfffffff0085e4e08: bl	#-42980 ; -> 0xfffffff0085da624 __Z25AVE_Client_InitUCInfoPoolP13_S_AVE_Clientj
0xfffffff0085e4e0c: cbz	w0, #484 ; -> 0xfffffff0085e4ff0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x368
0xfffffff0085e4e10: mov	x25, x0
0xfffffff0085e4e14: mov	w0, #116
0xfffffff0085e4e18: mov	w1, #4
0xfffffff0085e4e1c: bl	#727648 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e4e20: cbz	w0, #2560 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e4e24: mov	w0, #116
0xfffffff0085e4e28: bl	#727708 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e4e2c: mov	x27, x0
0xfffffff0085e4e30: bl	#1211932 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e4e34: mov	x26, x0
0xfffffff0085e4e38: mov	w0, #4
0xfffffff0085e4e3c: bl	#727744 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e4e40: ldr	x8, [x19, #96]
0xfffffff0085e4e44: mov	x9, x25
0xfffffff0085e4e48: cbz	w27, #676 ; -> 0xfffffff0085e50ec __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x464
0xfffffff0085e4e4c: stp	x24, x9, [sp, #96]
0xfffffff0085e4e50: mov	x9, x22
0xfffffff0085e4e54: stp	x9, x23, [sp, #80]
0xfffffff0085e4e58: mov	x9, x21
0xfffffff0085e4e5c: stp	x20, x9, [sp, #64]
0xfffffff0085e4e60: stp	x19, x8, [sp, #48]
0xfffffff0085e4e64: adrp	x8, #-19972096
0xfffffff0085e4e68: add	x8, x8, #2322                   ; =2322
0xfffffff0085e4e6c: mov	w9, #2702
0xfffffff0085e4e70: stp	x9, x8, [sp, #32]
0xfffffff0085e4e74: adrp	x8, #-19873792
0xfffffff0085e4e78: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4e7c: stp	x0, x8, [sp, #16]
0xfffffff0085e4e80: mov	w8, #116
0xfffffff0085e4e84: adrp	x0, #-19873792
0xfffffff0085e4e88: add	x0, x0, #1599                   ; =1599
0xfffffff0085e4e8c: b	#2444 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e4e90: mov	w0, #116
0xfffffff0085e4e94: mov	w1, #4
0xfffffff0085e4e98: bl	#727524 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e4e9c: cbz	w0, #332 ; -> 0xfffffff0085e4fe8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x360
0xfffffff0085e4ea0: mov	w0, #116
0xfffffff0085e4ea4: bl	#727584 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e4ea8: mov	x26, x0
0xfffffff0085e4eac: bl	#1211808 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e4eb0: mov	x25, x0
0xfffffff0085e4eb4: mov	w0, #4
0xfffffff0085e4eb8: bl	#727620 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e4ebc: cbz	w26, #212 ; -> 0xfffffff0085e4f90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x308
0xfffffff0085e4ec0: stp	x23, x24, [sp, #80]
0xfffffff0085e4ec4: mov	x8, x22
0xfffffff0085e4ec8: mov	x9, x21
0xfffffff0085e4ecc: stp	x9, x8, [sp, #64]
0xfffffff0085e4ed0: stp	x19, x20, [sp, #48]
0xfffffff0085e4ed4: adrp	x8, #-19873792
0xfffffff0085e4ed8: add	x8, x8, #1430                   ; =1430
0xfffffff0085e4edc: mov	w9, #2684
0xfffffff0085e4ee0: stp	x9, x8, [sp, #32]
0xfffffff0085e4ee4: adrp	x8, #-19873792
0xfffffff0085e4ee8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4eec: stp	x0, x8, [sp, #16]
0xfffffff0085e4ef0: mov	w8, #116
0xfffffff0085e4ef4: adrp	x0, #-19873792
0xfffffff0085e4ef8: add	x0, x0, #1367                   ; =1367
0xfffffff0085e4efc: stp	x25, x8, [sp]
0xfffffff0085e4f00: bl	#1405416 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e4f04: b	#228 ; -> 0xfffffff0085e4fe8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x360
0xfffffff0085e4f08: mov	w0, #116
0xfffffff0085e4f0c: mov	w1, #4
0xfffffff0085e4f10: bl	#727404 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e4f14: cbz	w0, #464 ; -> 0xfffffff0085e50e4 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x45c
0xfffffff0085e4f18: mov	w0, #116
0xfffffff0085e4f1c: bl	#727464 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e4f20: mov	x26, x0
0xfffffff0085e4f24: bl	#1211688 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e4f28: mov	x25, x0
0xfffffff0085e4f2c: mov	w0, #4
0xfffffff0085e4f30: bl	#727500 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e4f34: ldr	x8, [x19, #96]
0xfffffff0085e4f38: ldr	w9, [x19, #628]
0xfffffff0085e4f3c: cbz	w26, #328 ; -> 0xfffffff0085e5084 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x3fc
0xfffffff0085e4f40: stp	x24, xzr, [sp, #104]
0xfffffff0085e4f44: mov	x10, x22
0xfffffff0085e4f48: mov	x11, x21
0xfffffff0085e4f4c: stp	x10, x23, [sp, #88]
0xfffffff0085e4f50: stp	x20, x11, [sp, #72]
0xfffffff0085e4f54: stp	x8, x9, [sp, #56]
0xfffffff0085e4f58: adrp	x8, #-19873792
0xfffffff0085e4f5c: add	x8, x8, #751                    ; =751
0xfffffff0085e4f60: mov	w9, #2691
0xfffffff0085e4f64: stp	x8, x19, [sp, #40]
0xfffffff0085e4f68: adrp	x8, #-19873792
0xfffffff0085e4f6c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4f70: stp	x8, x9, [sp, #24]
0xfffffff0085e4f74: str	x0, [sp, #16]
0xfffffff0085e4f78: mov	w8, #116
0xfffffff0085e4f7c: adrp	x0, #-19873792
0xfffffff0085e4f80: add	x0, x0, #1530                   ; =1530
0xfffffff0085e4f84: stp	x25, x8, [sp]
0xfffffff0085e4f88: bl	#1405280 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e4f8c: b	#344 ; -> 0xfffffff0085e50e4 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x45c
0xfffffff0085e4f90: stp	x23, x24, [sp, #80]
0xfffffff0085e4f94: mov	x8, x22
0xfffffff0085e4f98: mov	x9, x21
0xfffffff0085e4f9c: stp	x9, x8, [sp, #64]
0xfffffff0085e4fa0: stp	x19, x20, [sp, #48]
0xfffffff0085e4fa4: adrp	x8, #-19873792
0xfffffff0085e4fa8: add	x8, x8, #1430                   ; =1430
0xfffffff0085e4fac: mov	w9, #2684
0xfffffff0085e4fb0: stp	x9, x8, [sp, #32]
0xfffffff0085e4fb4: adrp	x8, #-19873792
0xfffffff0085e4fb8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e4fbc: stp	x0, x8, [sp, #16]
0xfffffff0085e4fc0: mov	w8, #116
0xfffffff0085e4fc4: adrp	x3, #-19574784
0xfffffff0085e4fc8: add	x3, x3, #1410                   ; =1410
0xfffffff0085e4fcc: stp	x25, x8, [sp]
0xfffffff0085e4fd0: adrp	x0, #-20287488
0xfffffff0085e4fd4: add	x0, x0, #2064                   ; =2064
0xfffffff0085e4fd8: adrp	x1, #-8073216
0xfffffff0085e4fdc: ldr	x1, [x1, #1024]
0xfffffff0085e4fe0: mov	w2, #0
0xfffffff0085e4fe4: bl	#1404964 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e4fe8: mov	w25, #-1001
0xfffffff0085e4fec: b	#2120 ; -> 0xfffffff0085e5834 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xbac
0xfffffff0085e4ff0: sub	x2, x29, #136                   ; =136
0xfffffff0085e4ff4: mov	x0, x19
0xfffffff0085e4ff8: mov	x1, x22
0xfffffff0085e4ffc: bl	#-40192 ; -> 0xfffffff0085db2fc __Z27AVE_Client_CopyUCInfoFromExP13_S_AVE_ClientiPPv
0xfffffff0085e5000: cbz	w0, #332 ; -> 0xfffffff0085e514c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x4c4
0xfffffff0085e5004: mov	x25, x0
0xfffffff0085e5008: mov	w0, #116
0xfffffff0085e500c: mov	w1, #4
0xfffffff0085e5010: bl	#727148 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5014: cbz	w0, #2060 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5018: mov	w0, #116
0xfffffff0085e501c: bl	#727208 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5020: mov	x27, x0
0xfffffff0085e5024: bl	#1211432 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5028: mov	x26, x0
0xfffffff0085e502c: mov	w0, #4
0xfffffff0085e5030: bl	#727244 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5034: ldr	x8, [x19, #96]
0xfffffff0085e5038: mov	x9, x25
0xfffffff0085e503c: cbz	w27, #416 ; -> 0xfffffff0085e51dc __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x554
0xfffffff0085e5040: stp	x24, x9, [sp, #96]
0xfffffff0085e5044: mov	x9, x22
0xfffffff0085e5048: stp	x9, x23, [sp, #80]
0xfffffff0085e504c: mov	x9, x21
0xfffffff0085e5050: stp	x20, x9, [sp, #64]
0xfffffff0085e5054: stp	x19, x8, [sp, #48]
0xfffffff0085e5058: adrp	x8, #-19976192
0xfffffff0085e505c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5060: mov	w9, #2707
0xfffffff0085e5064: stp	x9, x8, [sp, #32]
0xfffffff0085e5068: adrp	x8, #-19877888
0xfffffff0085e506c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5070: stp	x0, x8, [sp, #16]
0xfffffff0085e5074: mov	w8, #116
0xfffffff0085e5078: adrp	x0, #-19877888
0xfffffff0085e507c: add	x0, x0, #1693                   ; =1693
0xfffffff0085e5080: b	#1944 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5084: stp	x24, xzr, [sp, #104]
0xfffffff0085e5088: mov	x10, x22
0xfffffff0085e508c: mov	x11, x21
0xfffffff0085e5090: stp	x10, x23, [sp, #88]
0xfffffff0085e5094: stp	x20, x11, [sp, #72]
0xfffffff0085e5098: stp	x8, x9, [sp, #56]
0xfffffff0085e509c: adrp	x8, #-19877888
0xfffffff0085e50a0: add	x8, x8, #751                    ; =751
0xfffffff0085e50a4: mov	w9, #2691
0xfffffff0085e50a8: stp	x8, x19, [sp, #40]
0xfffffff0085e50ac: adrp	x8, #-19877888
0xfffffff0085e50b0: add	x8, x8, #1350                   ; =1350
0xfffffff0085e50b4: stp	x8, x9, [sp, #24]
0xfffffff0085e50b8: mov	w8, #116
0xfffffff0085e50bc: adrp	x3, #-19578880
0xfffffff0085e50c0: add	x3, x3, #1472                   ; =1472
0xfffffff0085e50c4: stp	x8, x0, [sp, #8]
0xfffffff0085e50c8: str	x25, [sp]
0xfffffff0085e50cc: adrp	x0, #-20291584
0xfffffff0085e50d0: add	x0, x0, #2064                   ; =2064
0xfffffff0085e50d4: adrp	x1, #-8077312
0xfffffff0085e50d8: ldr	x1, [x1, #1024]
0xfffffff0085e50dc: mov	w2, #0
0xfffffff0085e50e0: bl	#1404712 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e50e4: mov	w25, #-1011
0xfffffff0085e50e8: b	#1868 ; -> 0xfffffff0085e5834 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xbac
0xfffffff0085e50ec: stp	x24, x9, [sp, #96]
0xfffffff0085e50f0: mov	x9, x22
0xfffffff0085e50f4: stp	x9, x23, [sp, #80]
0xfffffff0085e50f8: mov	x9, x21
0xfffffff0085e50fc: stp	x20, x9, [sp, #64]
0xfffffff0085e5100: stp	x19, x8, [sp, #48]
0xfffffff0085e5104: adrp	x8, #-19976192
0xfffffff0085e5108: add	x8, x8, #2322                   ; =2322
0xfffffff0085e510c: mov	w9, #2702
0xfffffff0085e5110: stp	x9, x8, [sp, #32]
0xfffffff0085e5114: adrp	x8, #-19877888
0xfffffff0085e5118: add	x8, x8, #1350                   ; =1350
0xfffffff0085e511c: stp	x0, x8, [sp, #16]
0xfffffff0085e5120: mov	w8, #116
0xfffffff0085e5124: adrp	x3, #-19578880
0xfffffff0085e5128: add	x3, x3, #1540                   ; =1540
0xfffffff0085e512c: stp	x26, x8, [sp]
0xfffffff0085e5130: adrp	x0, #-20291584
0xfffffff0085e5134: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5138: adrp	x1, #-8077312
0xfffffff0085e513c: ldr	x1, [x1, #1024]
0xfffffff0085e5140: mov	w2, #0
0xfffffff0085e5144: bl	#1404612 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5148: b	#1752 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e514c: ldur	x1, [x29, #-136]
0xfffffff0085e5150: mov	x0, x19
0xfffffff0085e5154: bl	#-433040 ; -> 0xfffffff00857b5c4 _OUTLINED_FUNCTION_6+0x1910
0xfffffff0085e5158: cbz	w0, #228 ; -> 0xfffffff0085e523c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x5b4
0xfffffff0085e515c: mov	x25, x0
0xfffffff0085e5160: mov	w0, #116
0xfffffff0085e5164: mov	w1, #4
0xfffffff0085e5168: bl	#726804 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e516c: cbz	w0, #1716 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5170: mov	w0, #116
0xfffffff0085e5174: bl	#726864 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5178: mov	x27, x0
0xfffffff0085e517c: bl	#1211088 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5180: mov	x26, x0
0xfffffff0085e5184: mov	w0, #4
0xfffffff0085e5188: bl	#726900 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e518c: ldr	x8, [x19, #96]
0xfffffff0085e5190: mov	x9, x25
0xfffffff0085e5194: cbz	w27, #316 ; -> 0xfffffff0085e52d0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x648
0xfffffff0085e5198: stp	x24, x9, [sp, #96]
0xfffffff0085e519c: mov	x9, x22
0xfffffff0085e51a0: stp	x9, x23, [sp, #80]
0xfffffff0085e51a4: mov	x9, x21
0xfffffff0085e51a8: stp	x20, x9, [sp, #64]
0xfffffff0085e51ac: stp	x19, x8, [sp, #48]
0xfffffff0085e51b0: adrp	x8, #-19976192
0xfffffff0085e51b4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e51b8: mov	w9, #2712
0xfffffff0085e51bc: stp	x9, x8, [sp, #32]
0xfffffff0085e51c0: adrp	x8, #-19877888
0xfffffff0085e51c4: add	x8, x8, #1350                   ; =1350
0xfffffff0085e51c8: stp	x0, x8, [sp, #16]
0xfffffff0085e51cc: mov	w8, #116
0xfffffff0085e51d0: adrp	x0, #-19877888
0xfffffff0085e51d4: add	x0, x0, #1770                   ; =1770
0xfffffff0085e51d8: b	#1600 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e51dc: stp	x24, x9, [sp, #96]
0xfffffff0085e51e0: mov	x9, x22
0xfffffff0085e51e4: stp	x9, x23, [sp, #80]
0xfffffff0085e51e8: mov	x9, x21
0xfffffff0085e51ec: stp	x20, x9, [sp, #64]
0xfffffff0085e51f0: stp	x19, x8, [sp, #48]
0xfffffff0085e51f4: adrp	x8, #-19976192
0xfffffff0085e51f8: add	x8, x8, #2322                   ; =2322
0xfffffff0085e51fc: mov	w9, #2707
0xfffffff0085e5200: stp	x9, x8, [sp, #32]
0xfffffff0085e5204: adrp	x8, #-19877888
0xfffffff0085e5208: add	x8, x8, #1350                   ; =1350
0xfffffff0085e520c: stp	x0, x8, [sp, #16]
0xfffffff0085e5210: mov	w8, #116
0xfffffff0085e5214: adrp	x3, #-19578880
0xfffffff0085e5218: add	x3, x3, #1633                   ; =1633
0xfffffff0085e521c: stp	x26, x8, [sp]
0xfffffff0085e5220: adrp	x0, #-20291584
0xfffffff0085e5224: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5228: adrp	x1, #-8077312
0xfffffff0085e522c: ldr	x1, [x1, #1024]
0xfffffff0085e5230: mov	w2, #0
0xfffffff0085e5234: bl	#1404372 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5238: b	#1512 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e523c: mov	x0, x19
0xfffffff0085e5240: mov	w1, #0
0xfffffff0085e5244: mov	x2, x27
0xfffffff0085e5248: bl	#-27228 ; -> 0xfffffff0085de7ec __Z17AVE_Client_VerifyP13_S_AVE_ClientbP35AVE_SessionSettings_UserKernel_Data
0xfffffff0085e524c: cbz	w0, #228 ; -> 0xfffffff0085e5330 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x6a8
0xfffffff0085e5250: mov	x25, x0
0xfffffff0085e5254: mov	w0, #116
0xfffffff0085e5258: mov	w1, #4
0xfffffff0085e525c: bl	#726560 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5260: cbz	w0, #1472 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5264: mov	w0, #116
0xfffffff0085e5268: bl	#726620 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e526c: mov	x27, x0
0xfffffff0085e5270: bl	#1210844 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5274: mov	x26, x0
0xfffffff0085e5278: mov	w0, #4
0xfffffff0085e527c: bl	#726656 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5280: ldr	x8, [x19, #96]
0xfffffff0085e5284: mov	x9, x25
0xfffffff0085e5288: cbz	w27, #424 ; -> 0xfffffff0085e5430 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x7a8
0xfffffff0085e528c: stp	x24, x9, [sp, #96]
0xfffffff0085e5290: mov	x9, x22
0xfffffff0085e5294: stp	x9, x23, [sp, #80]
0xfffffff0085e5298: mov	x9, x21
0xfffffff0085e529c: stp	x20, x9, [sp, #64]
0xfffffff0085e52a0: stp	x19, x8, [sp, #48]
0xfffffff0085e52a4: adrp	x8, #-19976192
0xfffffff0085e52a8: add	x8, x8, #2322                   ; =2322
0xfffffff0085e52ac: mov	w9, #2717
0xfffffff0085e52b0: stp	x9, x8, [sp, #32]
0xfffffff0085e52b4: adrp	x8, #-19877888
0xfffffff0085e52b8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e52bc: stp	x0, x8, [sp, #16]
0xfffffff0085e52c0: mov	w8, #116
0xfffffff0085e52c4: adrp	x0, #-19877888
0xfffffff0085e52c8: add	x0, x0, #1837                   ; =1837
0xfffffff0085e52cc: b	#1356 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e52d0: stp	x24, x9, [sp, #96]
0xfffffff0085e52d4: mov	x9, x22
0xfffffff0085e52d8: stp	x9, x23, [sp, #80]
0xfffffff0085e52dc: mov	x9, x21
0xfffffff0085e52e0: stp	x20, x9, [sp, #64]
0xfffffff0085e52e4: stp	x19, x8, [sp, #48]
0xfffffff0085e52e8: adrp	x8, #-19976192
0xfffffff0085e52ec: add	x8, x8, #2322                   ; =2322
0xfffffff0085e52f0: mov	w9, #2712
0xfffffff0085e52f4: stp	x9, x8, [sp, #32]
0xfffffff0085e52f8: adrp	x8, #-19877888
0xfffffff0085e52fc: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5300: stp	x0, x8, [sp, #16]
0xfffffff0085e5304: mov	w8, #116
0xfffffff0085e5308: adrp	x3, #-19578880
0xfffffff0085e530c: add	x3, x3, #1709                   ; =1709
0xfffffff0085e5310: stp	x26, x8, [sp]
0xfffffff0085e5314: adrp	x0, #-20291584
0xfffffff0085e5318: add	x0, x0, #2064                   ; =2064
0xfffffff0085e531c: adrp	x1, #-8077312
0xfffffff0085e5320: ldr	x1, [x1, #1024]
0xfffffff0085e5324: mov	w2, #0
0xfffffff0085e5328: bl	#1404128 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e532c: b	#1268 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5330: ldr	x0, [x19, #1512]
0xfffffff0085e5334: ldr	x1, [x19, #96]
0xfffffff0085e5338: ldr	w2, [x19, #8248]
0xfffffff0085e533c: ldr	w3, [x19, #8252]
0xfffffff0085e5340: ldr	d0, [x19, #8256]
0xfffffff0085e5344: ldr	d1, [x19, #8264]
0xfffffff0085e5348: ldr	w4, [x19, #8016]
0xfffffff0085e534c: bl	#-455132 ; -> 0xfffffff008576170 __ZN12AVE_KeyFrame4InitEyiiddi
0xfffffff0085e5350: cbz	w0, #320 ; -> 0xfffffff0085e5490 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x808
0xfffffff0085e5354: mov	x25, x0
0xfffffff0085e5358: mov	w0, #116
0xfffffff0085e535c: mov	w1, #4
0xfffffff0085e5360: bl	#726300 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5364: cbz	w0, #1212 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5368: mov	w0, #116
0xfffffff0085e536c: bl	#726360 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5370: mov	x27, x0
0xfffffff0085e5374: bl	#1210584 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5378: mov	x26, x0
0xfffffff0085e537c: mov	w0, #4
0xfffffff0085e5380: bl	#726396 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5384: ldr	x8, [x19, #96]
0xfffffff0085e5388: ldr	d0, [x19, #8256]
0xfffffff0085e538c: fcvtzs	w10, d0
0xfffffff0085e5390: ldr	w9, [x19, #8248]
0xfffffff0085e5394: mov	x11, #4636737291354636288
0xfffffff0085e5398: fmov	d1, x11
0xfffffff0085e539c: fmul	d0, d0, d1
0xfffffff0085e53a0: fcvtzs	w11, d0
0xfffffff0085e53a4: mov	w14, #34079
0xfffffff0085e53a8: movk	w14, #20971, lsl #16
0xfffffff0085e53ac: smull	x12, w11, w14
0xfffffff0085e53b0: asr	x12, x12, #37
0xfffffff0085e53b4: add	w12, w12, w12, lsr #31
0xfffffff0085e53b8: mov	w15, #100
0xfffffff0085e53bc: msub	w12, w12, w15, w11
0xfffffff0085e53c0: ldr	d0, [x19, #8264]
0xfffffff0085e53c4: fcvtzs	w13, d0
0xfffffff0085e53c8: fmul	d0, d0, d1
0xfffffff0085e53cc: fcvtzs	w16, d0
0xfffffff0085e53d0: ldr	w11, [x19, #8252]
0xfffffff0085e53d4: smull	x14, w16, w14
0xfffffff0085e53d8: asr	x14, x14, #37
0xfffffff0085e53dc: add	w14, w14, w14, lsr #31
0xfffffff0085e53e0: msub	w14, w14, w15, w16
0xfffffff0085e53e4: ldr	w15, [x19, #8016]
0xfffffff0085e53e8: mov	x16, x25
0xfffffff0085e53ec: cbz	w27, #304 ; -> 0xfffffff0085e551c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x894
0xfffffff0085e53f0: stp	x15, x16, [sp, #112]
0xfffffff0085e53f4: stp	x13, x14, [sp, #96]
0xfffffff0085e53f8: stp	x10, x12, [sp, #80]
0xfffffff0085e53fc: stp	x9, x11, [sp, #64]
0xfffffff0085e5400: stp	x19, x8, [sp, #48]
0xfffffff0085e5404: adrp	x8, #-19976192
0xfffffff0085e5408: add	x8, x8, #2322                   ; =2322
0xfffffff0085e540c: mov	w9, #2735
0xfffffff0085e5410: stp	x9, x8, [sp, #32]
0xfffffff0085e5414: adrp	x8, #-19877888
0xfffffff0085e5418: add	x8, x8, #1350                   ; =1350
0xfffffff0085e541c: stp	x0, x8, [sp, #16]
0xfffffff0085e5420: mov	w8, #116
0xfffffff0085e5424: adrp	x0, #-19877888
0xfffffff0085e5428: add	x0, x0, #1918                   ; =1918
0xfffffff0085e542c: b	#1004 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5430: stp	x24, x9, [sp, #96]
0xfffffff0085e5434: mov	x9, x22
0xfffffff0085e5438: stp	x9, x23, [sp, #80]
0xfffffff0085e543c: mov	x9, x21
0xfffffff0085e5440: stp	x20, x9, [sp, #64]
0xfffffff0085e5444: stp	x19, x8, [sp, #48]
0xfffffff0085e5448: adrp	x8, #-19976192
0xfffffff0085e544c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5450: mov	w9, #2717
0xfffffff0085e5454: stp	x9, x8, [sp, #32]
0xfffffff0085e5458: adrp	x8, #-19877888
0xfffffff0085e545c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5460: stp	x0, x8, [sp, #16]
0xfffffff0085e5464: mov	w8, #116
0xfffffff0085e5468: adrp	x3, #-19578880
0xfffffff0085e546c: add	x3, x3, #1775                   ; =1775
0xfffffff0085e5470: stp	x26, x8, [sp]
0xfffffff0085e5474: adrp	x0, #-20291584
0xfffffff0085e5478: add	x0, x0, #2064                   ; =2064
0xfffffff0085e547c: adrp	x1, #-8077312
0xfffffff0085e5480: ldr	x1, [x1, #1024]
0xfffffff0085e5484: mov	w2, #0
0xfffffff0085e5488: bl	#1403776 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e548c: b	#916 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5490: mov	x0, x19
0xfffffff0085e5494: bl	#-27064 ; -> 0xfffffff0085deadc __Z25AVE_Client_ConfigPipelineP13_S_AVE_Client
0xfffffff0085e5498: cbz	w0, #224 ; -> 0xfffffff0085e5578 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x8f0
0xfffffff0085e549c: mov	x25, x0
0xfffffff0085e54a0: mov	w0, #116
0xfffffff0085e54a4: mov	w1, #4
0xfffffff0085e54a8: bl	#725972 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e54ac: cbz	w0, #884 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e54b0: mov	w0, #116
0xfffffff0085e54b4: bl	#726032 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e54b8: mov	x27, x0
0xfffffff0085e54bc: bl	#1210256 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e54c0: mov	x26, x0
0xfffffff0085e54c4: mov	w0, #4
0xfffffff0085e54c8: bl	#726068 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e54cc: ldr	x8, [x19, #96]
0xfffffff0085e54d0: mov	x9, x25
0xfffffff0085e54d4: cbz	w27, #304 ; -> 0xfffffff0085e5604 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x97c
0xfffffff0085e54d8: stp	x24, x9, [sp, #96]
0xfffffff0085e54dc: mov	x9, x22
0xfffffff0085e54e0: stp	x9, x23, [sp, #80]
0xfffffff0085e54e4: mov	x9, x21
0xfffffff0085e54e8: stp	x20, x9, [sp, #64]
0xfffffff0085e54ec: stp	x19, x8, [sp, #48]
0xfffffff0085e54f0: adrp	x8, #-19976192
0xfffffff0085e54f4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e54f8: mov	w9, #2740
0xfffffff0085e54fc: stp	x9, x8, [sp, #32]
0xfffffff0085e5500: adrp	x8, #-19877888
0xfffffff0085e5504: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5508: stp	x0, x8, [sp, #16]
0xfffffff0085e550c: mov	w8, #116
0xfffffff0085e5510: adrp	x0, #-19877888
0xfffffff0085e5514: add	x0, x0, #2008                   ; =2008
0xfffffff0085e5518: b	#768 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e551c: stp	x15, x16, [sp, #112]
0xfffffff0085e5520: stp	x13, x14, [sp, #96]
0xfffffff0085e5524: stp	x10, x12, [sp, #80]
0xfffffff0085e5528: stp	x9, x11, [sp, #64]
0xfffffff0085e552c: stp	x19, x8, [sp, #48]
0xfffffff0085e5530: adrp	x8, #-19976192
0xfffffff0085e5534: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5538: mov	w9, #2735
0xfffffff0085e553c: stp	x9, x8, [sp, #32]
0xfffffff0085e5540: adrp	x8, #-19877888
0xfffffff0085e5544: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5548: stp	x0, x8, [sp, #16]
0xfffffff0085e554c: mov	w8, #116
0xfffffff0085e5550: adrp	x3, #-19578880
0xfffffff0085e5554: add	x3, x3, #1855                   ; =1855
0xfffffff0085e5558: stp	x26, x8, [sp]
0xfffffff0085e555c: adrp	x0, #-20291584
0xfffffff0085e5560: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5564: adrp	x1, #-8077312
0xfffffff0085e5568: ldr	x1, [x1, #1024]
0xfffffff0085e556c: mov	w2, #0
0xfffffff0085e5570: bl	#1403544 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5574: b	#684 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5578: mov	x0, x19
0xfffffff0085e557c: bl	#-26928 ; -> 0xfffffff0085dec4c __Z20AVE_Client_ConfigDLBP13_S_AVE_Client
0xfffffff0085e5580: cbz	w0, #228 ; -> 0xfffffff0085e5664 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x9dc
0xfffffff0085e5584: mov	x25, x0
0xfffffff0085e5588: mov	w0, #116
0xfffffff0085e558c: mov	w1, #4
0xfffffff0085e5590: bl	#725740 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5594: cbz	w0, #652 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5598: mov	w0, #116
0xfffffff0085e559c: bl	#725800 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e55a0: mov	x27, x0
0xfffffff0085e55a4: bl	#1210024 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e55a8: mov	x26, x0
0xfffffff0085e55ac: mov	w0, #4
0xfffffff0085e55b0: bl	#725836 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e55b4: ldr	x8, [x19, #96]
0xfffffff0085e55b8: mov	x9, x25
0xfffffff0085e55bc: cbz	w27, #368 ; -> 0xfffffff0085e572c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xaa4
0xfffffff0085e55c0: stp	x24, x9, [sp, #96]
0xfffffff0085e55c4: mov	x9, x22
0xfffffff0085e55c8: stp	x9, x23, [sp, #80]
0xfffffff0085e55cc: mov	x9, x21
0xfffffff0085e55d0: stp	x20, x9, [sp, #64]
0xfffffff0085e55d4: stp	x19, x8, [sp, #48]
0xfffffff0085e55d8: adrp	x8, #-19976192
0xfffffff0085e55dc: add	x8, x8, #2322                   ; =2322
0xfffffff0085e55e0: mov	w9, #2745
0xfffffff0085e55e4: stp	x9, x8, [sp, #32]
0xfffffff0085e55e8: adrp	x8, #-19877888
0xfffffff0085e55ec: add	x8, x8, #1350                   ; =1350
0xfffffff0085e55f0: stp	x0, x8, [sp, #16]
0xfffffff0085e55f4: mov	w8, #116
0xfffffff0085e55f8: adrp	x0, #-19877888
0xfffffff0085e55fc: add	x0, x0, #2091                   ; =2091
0xfffffff0085e5600: b	#536 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5604: stp	x24, x9, [sp, #96]
0xfffffff0085e5608: mov	x9, x22
0xfffffff0085e560c: stp	x9, x23, [sp, #80]
0xfffffff0085e5610: mov	x9, x21
0xfffffff0085e5614: stp	x20, x9, [sp, #64]
0xfffffff0085e5618: stp	x19, x8, [sp, #48]
0xfffffff0085e561c: adrp	x8, #-19976192
0xfffffff0085e5620: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5624: mov	w9, #2740
0xfffffff0085e5628: stp	x9, x8, [sp, #32]
0xfffffff0085e562c: adrp	x8, #-19877888
0xfffffff0085e5630: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5634: stp	x0, x8, [sp, #16]
0xfffffff0085e5638: mov	w8, #116
0xfffffff0085e563c: adrp	x3, #-19578880
0xfffffff0085e5640: add	x3, x3, #1944                   ; =1944
0xfffffff0085e5644: stp	x26, x8, [sp]
0xfffffff0085e5648: adrp	x0, #-20291584
0xfffffff0085e564c: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5650: adrp	x1, #-8077312
0xfffffff0085e5654: ldr	x1, [x1, #1024]
0xfffffff0085e5658: mov	w2, #0
0xfffffff0085e565c: bl	#1403308 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5660: b	#448 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5664: ldr	w25, [x19, #8016]
0xfffffff0085e5668: ldr	x0, [x19, #1528]
0xfffffff0085e566c: mov	x1, x25
0xfffffff0085e5670: mov	w2, #0
0xfffffff0085e5674: mov	w3, #0
0xfffffff0085e5678: bl	#354628 ; -> 0xfffffff00863bfbc __ZN7AVE_FPS6UpdateEiii
0xfffffff0085e567c: mov	x27, x0
0xfffffff0085e5680: ldr	x0, [x19, #1536]
0xfffffff0085e5684: mov	x1, x25
0xfffffff0085e5688: mov	w2, #0
0xfffffff0085e568c: mov	w3, #0
0xfffffff0085e5690: bl	#354604 ; -> 0xfffffff00863bfbc __ZN7AVE_FPS6UpdateEiii
0xfffffff0085e5694: add	w27, w0, w27
0xfffffff0085e5698: ldr	x0, [x19, #1544]
0xfffffff0085e569c: mov	x1, x25
0xfffffff0085e56a0: mov	w2, #0
0xfffffff0085e56a4: mov	w3, #0
0xfffffff0085e56a8: bl	#354580 ; -> 0xfffffff00863bfbc __ZN7AVE_FPS6UpdateEiii
0xfffffff0085e56ac: adds	w25, w27, w0
0xfffffff0085e56b0: b.eq	#220 ; -> 0xfffffff0085e578c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb04
0xfffffff0085e56b4: mov	w0, #116
0xfffffff0085e56b8: mov	w1, #4
0xfffffff0085e56bc: bl	#725440 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e56c0: cbz	w0, #352 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e56c4: mov	w0, #116
0xfffffff0085e56c8: bl	#725500 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e56cc: mov	x27, x0
0xfffffff0085e56d0: bl	#1209724 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e56d4: mov	x26, x0
0xfffffff0085e56d8: mov	w0, #4
0xfffffff0085e56dc: bl	#725536 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e56e0: ldr	x8, [x19, #96]
0xfffffff0085e56e4: cbz	w27, #568 ; -> 0xfffffff0085e591c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xc94
0xfffffff0085e56e8: stp	x24, x25, [sp, #96]
0xfffffff0085e56ec: mov	x9, x22
0xfffffff0085e56f0: stp	x9, x23, [sp, #80]
0xfffffff0085e56f4: mov	x9, x21
0xfffffff0085e56f8: stp	x20, x9, [sp, #64]
0xfffffff0085e56fc: stp	x19, x8, [sp, #48]
0xfffffff0085e5700: adrp	x8, #-19976192
0xfffffff0085e5704: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5708: mov	w9, #2754
0xfffffff0085e570c: stp	x9, x8, [sp, #32]
0xfffffff0085e5710: adrp	x8, #-19877888
0xfffffff0085e5714: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5718: stp	x0, x8, [sp, #16]
0xfffffff0085e571c: mov	w8, #116
0xfffffff0085e5720: adrp	x0, #-19877888
0xfffffff0085e5724: add	x0, x0, #2169                   ; =2169
0xfffffff0085e5728: b	#240 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e572c: stp	x24, x9, [sp, #96]
0xfffffff0085e5730: mov	x9, x22
0xfffffff0085e5734: stp	x9, x23, [sp, #80]
0xfffffff0085e5738: mov	x9, x21
0xfffffff0085e573c: stp	x20, x9, [sp, #64]
0xfffffff0085e5740: stp	x19, x8, [sp, #48]
0xfffffff0085e5744: adrp	x8, #-19976192
0xfffffff0085e5748: add	x8, x8, #2322                   ; =2322
0xfffffff0085e574c: mov	w9, #2745
0xfffffff0085e5750: stp	x9, x8, [sp, #32]
0xfffffff0085e5754: adrp	x8, #-19877888
0xfffffff0085e5758: add	x8, x8, #1350                   ; =1350
0xfffffff0085e575c: stp	x0, x8, [sp, #16]
0xfffffff0085e5760: mov	w8, #116
0xfffffff0085e5764: adrp	x3, #-19578880
0xfffffff0085e5768: add	x3, x3, #2026                   ; =2026
0xfffffff0085e576c: stp	x26, x8, [sp]
0xfffffff0085e5770: adrp	x0, #-20291584
0xfffffff0085e5774: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5778: adrp	x1, #-8077312
0xfffffff0085e577c: ldr	x1, [x1, #1024]
0xfffffff0085e5780: mov	w2, #0
0xfffffff0085e5784: bl	#1403012 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5788: b	#152 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e578c: ldr	x0, [x19, #32]
0xfffffff0085e5790: mov	x1, x19
0xfffffff0085e5794: bl	#1356784 ; -> 0xfffffff008730b84 __ZN7AVE_SwC6UninitEv+0xae4
0xfffffff0085e5798: cbz	w0, #484 ; -> 0xfffffff0085e597c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xcf4
0xfffffff0085e579c: mov	x25, x0
0xfffffff0085e57a0: mov	w0, #116
0xfffffff0085e57a4: mov	w1, #4
0xfffffff0085e57a8: bl	#725204 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e57ac: cbz	w0, #116 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e57b0: mov	w0, #116
0xfffffff0085e57b4: bl	#725264 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e57b8: mov	x27, x0
0xfffffff0085e57bc: bl	#1209488 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e57c0: mov	x26, x0
0xfffffff0085e57c4: mov	w0, #4
0xfffffff0085e57c8: bl	#725300 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e57cc: ldr	x8, [x19, #96]
0xfffffff0085e57d0: mov	x9, x25
0xfffffff0085e57d4: cbz	w27, #540 ; -> 0xfffffff0085e59f0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xd68
0xfffffff0085e57d8: stp	x24, x9, [sp, #96]
0xfffffff0085e57dc: mov	x9, x22
0xfffffff0085e57e0: stp	x9, x23, [sp, #80]
0xfffffff0085e57e4: mov	x9, x21
0xfffffff0085e57e8: stp	x20, x9, [sp, #64]
0xfffffff0085e57ec: stp	x19, x8, [sp, #48]
0xfffffff0085e57f0: adrp	x8, #-19976192
0xfffffff0085e57f4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e57f8: mov	w9, #2759
0xfffffff0085e57fc: stp	x9, x8, [sp, #32]
0xfffffff0085e5800: adrp	x8, #-19877888
0xfffffff0085e5804: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5808: stp	x0, x8, [sp, #16]
0xfffffff0085e580c: mov	w8, #116
0xfffffff0085e5810: adrp	x0, #-19877888
0xfffffff0085e5814: add	x0, x0, #2244                   ; =2244
0xfffffff0085e5818: stp	x26, x8, [sp]
0xfffffff0085e581c: bl	#1403084 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e5820: ldr	x0, [x19, #32]
0xfffffff0085e5824: mov	x1, x19
0xfffffff0085e5828: bl	#1357192 ; -> 0xfffffff008730db0 __ZN7AVE_SwC6UninitEv+0xd10
0xfffffff0085e582c: ldr	x0, [x19, #720]
0xfffffff0085e5830: bl	#1136664 ; -> 0xfffffff0086fb048 __ZN12AVE_Pipeline15DestroySurfacesEv
0xfffffff0085e5834: mov	w0, #116
0xfffffff0085e5838: mov	w1, #6
0xfffffff0085e583c: bl	#725056 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5840: cbz	w0, #160 ; -> 0xfffffff0085e58e0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xc58
0xfffffff0085e5844: mov	w0, #116
0xfffffff0085e5848: bl	#725116 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e584c: mov	x27, x0
0xfffffff0085e5850: bl	#1209340 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5854: mov	x26, x0
0xfffffff0085e5858: mov	w0, #6
0xfffffff0085e585c: bl	#725152 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5860: mov	x8, x25
0xfffffff0085e5864: cbz	w27, #56 ; -> 0xfffffff0085e589c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xc14
0xfffffff0085e5868: stp	x24, x8, [sp, #72]
0xfffffff0085e586c: stp	x22, x23, [sp, #56]
0xfffffff0085e5870: stp	x20, x21, [sp, #40]
0xfffffff0085e5874: adrp	x8, #-19877888
0xfffffff0085e5878: add	x8, x8, #1350                   ; =1350
0xfffffff0085e587c: stp	x8, x19, [sp, #24]
0xfffffff0085e5880: str	x0, [sp, #16]
0xfffffff0085e5884: mov	w8, #116
0xfffffff0085e5888: adrp	x0, #-19877888
0xfffffff0085e588c: add	x0, x0, #3391                   ; =3391
0xfffffff0085e5890: stp	x26, x8, [sp]
0xfffffff0085e5894: bl	#1402964 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e5898: b	#72 ; -> 0xfffffff0085e58e0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xc58
0xfffffff0085e589c: stp	x24, x8, [sp, #72]
0xfffffff0085e58a0: stp	x22, x23, [sp, #56]
0xfffffff0085e58a4: stp	x20, x21, [sp, #40]
0xfffffff0085e58a8: adrp	x8, #-19877888
0xfffffff0085e58ac: add	x8, x8, #1350                   ; =1350
0xfffffff0085e58b0: stp	x8, x19, [sp, #24]
0xfffffff0085e58b4: mov	w8, #116
0xfffffff0085e58b8: adrp	x3, #-19578880
0xfffffff0085e58bc: add	x3, x3, #3543                   ; =3543
0xfffffff0085e58c0: stp	x8, x0, [sp, #8]
0xfffffff0085e58c4: str	x26, [sp]
0xfffffff0085e58c8: adrp	x0, #-20291584
0xfffffff0085e58cc: add	x0, x0, #2064                   ; =2064
0xfffffff0085e58d0: adrp	x1, #-8077312
0xfffffff0085e58d4: ldr	x1, [x1, #1024]
0xfffffff0085e58d8: mov	w2, #0
0xfffffff0085e58dc: bl	#1402668 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e58e0: ldur	x8, [x29, #-96]
0xfffffff0085e58e4: adrp	x9, #-8077312
0xfffffff0085e58e8: ldr	x9, [x9, #1016]
0xfffffff0085e58ec: ldr	x9, [x9]
0xfffffff0085e58f0: cmp	x9, x8
0xfffffff0085e58f4: b.ne	#944 ; -> 0xfffffff0085e5ca4 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x101c
0xfffffff0085e58f8: mov	x0, x25
0xfffffff0085e58fc: add	sp, sp, #448                    ; =448
0xfffffff0085e5900: ldp	x29, x30, [sp, #80]
0xfffffff0085e5904: ldp	x20, x19, [sp, #64]
0xfffffff0085e5908: ldp	x22, x21, [sp, #48]
0xfffffff0085e590c: ldp	x24, x23, [sp, #32]
0xfffffff0085e5910: ldp	x26, x25, [sp, #16]
0xfffffff0085e5914: ldp	x28, x27, [sp], #96
0xfffffff0085e5918: retab
0xfffffff0085e591c: stp	x24, x25, [sp, #96]
0xfffffff0085e5920: mov	x9, x22
0xfffffff0085e5924: stp	x9, x23, [sp, #80]
0xfffffff0085e5928: mov	x9, x21
0xfffffff0085e592c: stp	x20, x9, [sp, #64]
0xfffffff0085e5930: stp	x19, x8, [sp, #48]
0xfffffff0085e5934: adrp	x8, #-19976192
0xfffffff0085e5938: add	x8, x8, #2322                   ; =2322
0xfffffff0085e593c: mov	w9, #2754
0xfffffff0085e5940: stp	x9, x8, [sp, #32]
0xfffffff0085e5944: adrp	x8, #-19877888
0xfffffff0085e5948: add	x8, x8, #1350                   ; =1350
0xfffffff0085e594c: stp	x0, x8, [sp, #16]
0xfffffff0085e5950: mov	w8, #116
0xfffffff0085e5954: adrp	x3, #-19578880
0xfffffff0085e5958: add	x3, x3, #2103                   ; =2103
0xfffffff0085e595c: stp	x26, x8, [sp]
0xfffffff0085e5960: adrp	x0, #-20291584
0xfffffff0085e5964: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5968: adrp	x1, #-8077312
0xfffffff0085e596c: ldr	x1, [x1, #1024]
0xfffffff0085e5970: mov	w2, #0
0xfffffff0085e5974: bl	#1402516 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5978: b	#-344 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e597c: mov	x0, x19
0xfffffff0085e5980: mov	x1, x23
0xfffffff0085e5984: bl	#-24568 ; -> 0xfffffff0085df98c __Z17AVE_Client_ConfigP13_S_AVE_ClientP21_S_AVE_SurfaceIDInSet
0xfffffff0085e5988: cbz	w0, #200 ; -> 0xfffffff0085e5a50 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xdc8
0xfffffff0085e598c: mov	x25, x0
0xfffffff0085e5990: mov	w0, #116
0xfffffff0085e5994: mov	w1, #4
0xfffffff0085e5998: bl	#724708 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e599c: cbz	w0, #-380 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e59a0: mov	w0, #116
0xfffffff0085e59a4: bl	#724768 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e59a8: mov	x27, x0
0xfffffff0085e59ac: bl	#1208992 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e59b0: mov	x26, x0
0xfffffff0085e59b4: mov	w0, #4
0xfffffff0085e59b8: bl	#724804 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e59bc: ldr	x8, [x19, #96]
0xfffffff0085e59c0: mov	x9, x25
0xfffffff0085e59c4: cbz	w27, #264 ; -> 0xfffffff0085e5acc __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xe44
0xfffffff0085e59c8: stp	x24, x9, [sp, #96]
0xfffffff0085e59cc: mov	x9, x22
0xfffffff0085e59d0: stp	x9, x23, [sp, #80]
0xfffffff0085e59d4: mov	x9, x21
0xfffffff0085e59d8: stp	x20, x9, [sp, #64]
0xfffffff0085e59dc: stp	x19, x8, [sp, #48]
0xfffffff0085e59e0: adrp	x8, #-19976192
0xfffffff0085e59e4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e59e8: mov	w9, #2764
0xfffffff0085e59ec: b	#-1852 ; -> 0xfffffff0085e52b0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x628
0xfffffff0085e59f0: stp	x24, x9, [sp, #96]
0xfffffff0085e59f4: mov	x9, x22
0xfffffff0085e59f8: stp	x9, x23, [sp, #80]
0xfffffff0085e59fc: mov	x9, x21
0xfffffff0085e5a00: stp	x20, x9, [sp, #64]
0xfffffff0085e5a04: stp	x19, x8, [sp, #48]
0xfffffff0085e5a08: adrp	x8, #-19976192
0xfffffff0085e5a0c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5a10: mov	w9, #2759
0xfffffff0085e5a14: stp	x9, x8, [sp, #32]
0xfffffff0085e5a18: adrp	x8, #-19877888
0xfffffff0085e5a1c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5a20: stp	x0, x8, [sp, #16]
0xfffffff0085e5a24: mov	w8, #116
0xfffffff0085e5a28: adrp	x3, #-19578880
0xfffffff0085e5a2c: add	x3, x3, #2177                   ; =2177
0xfffffff0085e5a30: stp	x26, x8, [sp]
0xfffffff0085e5a34: adrp	x0, #-20291584
0xfffffff0085e5a38: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5a3c: adrp	x1, #-8077312
0xfffffff0085e5a40: ldr	x1, [x1, #1024]
0xfffffff0085e5a44: mov	w2, #0
0xfffffff0085e5a48: bl	#1402304 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5a4c: b	#-556 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5a50: ldr	x0, [x19, #720]
0xfffffff0085e5a54: bl	#1132656 ; -> 0xfffffff0086fa2c4 __ZN12AVE_Pipeline15CalcSurfaceInfoEv
0xfffffff0085e5a58: cbz	w0, #212 ; -> 0xfffffff0085e5b2c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xea4
0xfffffff0085e5a5c: mov	x25, x0
0xfffffff0085e5a60: mov	w0, #116
0xfffffff0085e5a64: mov	w1, #4
0xfffffff0085e5a68: bl	#724500 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5a6c: cbz	w0, #-588 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5a70: mov	w0, #116
0xfffffff0085e5a74: bl	#724560 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5a78: mov	x27, x0
0xfffffff0085e5a7c: bl	#1208784 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5a80: mov	x26, x0
0xfffffff0085e5a84: mov	w0, #4
0xfffffff0085e5a88: bl	#724596 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5a8c: ldr	x8, [x19, #96]
0xfffffff0085e5a90: mov	x9, x25
0xfffffff0085e5a94: cbz	w27, #312 ; -> 0xfffffff0085e5bcc __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xf44
0xfffffff0085e5a98: stp	x8, x9, [sp, #56]
0xfffffff0085e5a9c: adrp	x8, #-19976192
0xfffffff0085e5aa0: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5aa4: mov	w9, #2769
0xfffffff0085e5aa8: stp	x8, x19, [sp, #40]
0xfffffff0085e5aac: adrp	x8, #-19877888
0xfffffff0085e5ab0: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5ab4: stp	x8, x9, [sp, #24]
0xfffffff0085e5ab8: str	x0, [sp, #16]
0xfffffff0085e5abc: mov	w8, #116
0xfffffff0085e5ac0: adrp	x0, #-19877888
0xfffffff0085e5ac4: add	x0, x0, #1091                   ; =1091
0xfffffff0085e5ac8: b	#-688 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5acc: stp	x24, x9, [sp, #96]
0xfffffff0085e5ad0: mov	x9, x22
0xfffffff0085e5ad4: stp	x9, x23, [sp, #80]
0xfffffff0085e5ad8: mov	x9, x21
0xfffffff0085e5adc: stp	x20, x9, [sp, #64]
0xfffffff0085e5ae0: stp	x19, x8, [sp, #48]
0xfffffff0085e5ae4: adrp	x8, #-19976192
0xfffffff0085e5ae8: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5aec: mov	w9, #2764
0xfffffff0085e5af0: stp	x9, x8, [sp, #32]
0xfffffff0085e5af4: adrp	x8, #-19877888
0xfffffff0085e5af8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5afc: stp	x0, x8, [sp, #16]
0xfffffff0085e5b00: mov	w8, #116
0xfffffff0085e5b04: adrp	x3, #-19578880
0xfffffff0085e5b08: add	x3, x3, #2252                   ; =2252
0xfffffff0085e5b0c: stp	x26, x8, [sp]
0xfffffff0085e5b10: adrp	x0, #-20291584
0xfffffff0085e5b14: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5b18: adrp	x1, #-8077312
0xfffffff0085e5b1c: ldr	x1, [x1, #1024]
0xfffffff0085e5b20: mov	w2, #0
0xfffffff0085e5b24: bl	#1402084 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5b28: b	#-776 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5b2c: ldur	x8, [x29, #-136]
0xfffffff0085e5b30: str	x8, [sp, #128]
0xfffffff0085e5b34: ldr	x0, [x19, #32]
0xfffffff0085e5b38: add	x4, sp, #128                    ; =128
0xfffffff0085e5b3c: mov	x1, x19
0xfffffff0085e5b40: mov	w2, #5
0xfffffff0085e5b44: mov	x3, x20
0xfffffff0085e5b48: bl	#1356948 ; -> 0xfffffff008730fdc __ZN15AppleAVE2Driver10ProcessCmdEP13_S_AVE_Client10_E_AVE_CmdP14_S_AVE_TimeOutP15_S_AVE_DrvParam
0xfffffff0085e5b4c: cbz	w0, #208 ; -> 0xfffffff0085e5c1c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xf94
0xfffffff0085e5b50: mov	x25, x0
0xfffffff0085e5b54: mov	w0, #116
0xfffffff0085e5b58: mov	w1, #4
0xfffffff0085e5b5c: bl	#724256 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5b60: cbz	w0, #-832 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5b64: mov	w0, #116
0xfffffff0085e5b68: bl	#724316 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5b6c: mov	x27, x0
0xfffffff0085e5b70: bl	#1208540 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5b74: mov	x26, x0
0xfffffff0085e5b78: mov	w0, #4
0xfffffff0085e5b7c: bl	#724352 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5b80: ldr	x8, [x19, #96]
0xfffffff0085e5b84: mov	x9, x25
0xfffffff0085e5b88: cbz	w27, #288 ; -> 0xfffffff0085e5ca8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1020
0xfffffff0085e5b8c: stp	x24, x9, [sp, #88]
0xfffffff0085e5b90: mov	x9, x22
0xfffffff0085e5b94: stp	x9, x23, [sp, #72]
0xfffffff0085e5b98: stp	x8, x20, [sp, #56]
0xfffffff0085e5b9c: adrp	x8, #-19976192
0xfffffff0085e5ba0: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5ba4: mov	w9, #2775
0xfffffff0085e5ba8: stp	x8, x19, [sp, #40]
0xfffffff0085e5bac: adrp	x8, #-19877888
0xfffffff0085e5bb0: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5bb4: stp	x8, x9, [sp, #24]
0xfffffff0085e5bb8: str	x0, [sp, #16]
0xfffffff0085e5bbc: mov	w8, #116
0xfffffff0085e5bc0: adrp	x0, #-19877888
0xfffffff0085e5bc4: add	x0, x0, #2320                   ; =2320
0xfffffff0085e5bc8: b	#-944 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5bcc: stp	x8, x9, [sp, #56]
0xfffffff0085e5bd0: adrp	x8, #-19976192
0xfffffff0085e5bd4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5bd8: mov	w9, #2769
0xfffffff0085e5bdc: stp	x8, x19, [sp, #40]
0xfffffff0085e5be0: adrp	x8, #-19877888
0xfffffff0085e5be4: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5be8: stp	x8, x9, [sp, #24]
0xfffffff0085e5bec: mov	w8, #116
0xfffffff0085e5bf0: stp	x8, x0, [sp, #8]
0xfffffff0085e5bf4: str	x26, [sp]
0xfffffff0085e5bf8: adrp	x0, #-20291584
0xfffffff0085e5bfc: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5c00: adrp	x1, #-8077312
0xfffffff0085e5c04: ldr	x1, [x1, #1024]
0xfffffff0085e5c08: adrp	x3, #-19578880
0xfffffff0085e5c0c: add	x3, x3, #2332                   ; =2332
0xfffffff0085e5c10: mov	w2, #0
0xfffffff0085e5c14: bl	#1401844 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5c18: b	#-1016 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5c1c: ldr	x0, [x19, #32]
0xfffffff0085e5c20: bl	#1359036 ; -> 0xfffffff0087318dc __ZN7AVE_DLB5RemapEP13_S_AVE_DLList+0x22c
0xfffffff0085e5c24: ldr	x0, [x19, #720]
0xfffffff0085e5c28: mov	x1, x23
0xfffffff0085e5c2c: bl	#1134244 ; -> 0xfffffff0086faad0 __ZN12AVE_Pipeline14CreateSurfacesEP21_S_AVE_SurfaceIDInSet
0xfffffff0085e5c30: cbz	w0, #212 ; -> 0xfffffff0085e5d04 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x107c
0xfffffff0085e5c34: mov	x25, x0
0xfffffff0085e5c38: mov	w0, #116
0xfffffff0085e5c3c: mov	w1, #4
0xfffffff0085e5c40: bl	#724028 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5c44: cbz	w0, #-1060 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5c48: mov	w0, #116
0xfffffff0085e5c4c: bl	#724088 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5c50: mov	x27, x0
0xfffffff0085e5c54: bl	#1208312 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5c58: mov	x26, x0
0xfffffff0085e5c5c: mov	w0, #4
0xfffffff0085e5c60: bl	#724124 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5c64: ldr	x8, [x19, #96]
0xfffffff0085e5c68: mov	x9, x25
0xfffffff0085e5c6c: cbz	w27, #292 ; -> 0xfffffff0085e5d90 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1108
0xfffffff0085e5c70: stp	x8, x9, [sp, #56]
0xfffffff0085e5c74: adrp	x8, #-19976192
0xfffffff0085e5c78: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5c7c: mov	w9, #2781
0xfffffff0085e5c80: stp	x8, x19, [sp, #40]
0xfffffff0085e5c84: adrp	x8, #-19877888
0xfffffff0085e5c88: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5c8c: stp	x8, x9, [sp, #24]
0xfffffff0085e5c90: str	x0, [sp, #16]
0xfffffff0085e5c94: mov	w8, #116
0xfffffff0085e5c98: adrp	x0, #-19877888
0xfffffff0085e5c9c: add	x0, x0, #1163                   ; =1163
0xfffffff0085e5ca0: b	#-1160 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5ca4: bl	#1401668 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
0xfffffff0085e5ca8: stp	x24, x9, [sp, #88]
0xfffffff0085e5cac: mov	x9, x22
0xfffffff0085e5cb0: stp	x9, x23, [sp, #72]
0xfffffff0085e5cb4: stp	x8, x20, [sp, #56]
0xfffffff0085e5cb8: adrp	x8, #-19976192
0xfffffff0085e5cbc: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5cc0: mov	w9, #2775
0xfffffff0085e5cc4: stp	x8, x19, [sp, #40]
0xfffffff0085e5cc8: adrp	x8, #-19877888
0xfffffff0085e5ccc: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5cd0: stp	x8, x9, [sp, #24]
0xfffffff0085e5cd4: mov	w8, #116
0xfffffff0085e5cd8: adrp	x3, #-19578880
0xfffffff0085e5cdc: add	x3, x3, #2403                   ; =2403
0xfffffff0085e5ce0: stp	x8, x0, [sp, #8]
0xfffffff0085e5ce4: str	x26, [sp]
0xfffffff0085e5ce8: adrp	x0, #-20291584
0xfffffff0085e5cec: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5cf0: adrp	x1, #-8077312
0xfffffff0085e5cf4: ldr	x1, [x1, #1024]
0xfffffff0085e5cf8: mov	w2, #0
0xfffffff0085e5cfc: bl	#1401612 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5d00: b	#-1248 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5d04: ldr	x0, [x19, #720]
0xfffffff0085e5d08: bl	#1136528 ; -> 0xfffffff0086fb498 __ZN12AVE_Pipeline15DARTMapSurfacesEv
0xfffffff0085e5d0c: cbz	w0, #212 ; -> 0xfffffff0085e5de0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1158
0xfffffff0085e5d10: mov	x25, x0
0xfffffff0085e5d14: mov	w0, #116
0xfffffff0085e5d18: mov	w1, #4
0xfffffff0085e5d1c: bl	#723808 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5d20: cbz	w0, #-1280 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5d24: mov	w0, #116
0xfffffff0085e5d28: bl	#723868 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5d2c: mov	x27, x0
0xfffffff0085e5d30: bl	#1208092 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5d34: mov	x26, x0
0xfffffff0085e5d38: mov	w0, #4
0xfffffff0085e5d3c: bl	#723904 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5d40: ldr	x8, [x19, #96]
0xfffffff0085e5d44: mov	x9, x25
0xfffffff0085e5d48: cbz	w27, #320 ; -> 0xfffffff0085e5e88 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1200
0xfffffff0085e5d4c: stp	x24, x9, [sp, #96]
0xfffffff0085e5d50: mov	x9, x22
0xfffffff0085e5d54: stp	x9, x23, [sp, #80]
0xfffffff0085e5d58: mov	x9, x21
0xfffffff0085e5d5c: stp	x20, x9, [sp, #64]
0xfffffff0085e5d60: stp	x19, x8, [sp, #48]
0xfffffff0085e5d64: adrp	x8, #-19976192
0xfffffff0085e5d68: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5d6c: mov	w9, #2786
0xfffffff0085e5d70: stp	x9, x8, [sp, #32]
0xfffffff0085e5d74: adrp	x8, #-19877888
0xfffffff0085e5d78: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5d7c: stp	x0, x8, [sp, #16]
0xfffffff0085e5d80: mov	w8, #116
0xfffffff0085e5d84: adrp	x0, #-19877888
0xfffffff0085e5d88: add	x0, x0, #2397                   ; =2397
0xfffffff0085e5d8c: b	#-1396 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5d90: stp	x8, x9, [sp, #56]
0xfffffff0085e5d94: adrp	x8, #-19976192
0xfffffff0085e5d98: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5d9c: mov	w9, #2781
0xfffffff0085e5da0: stp	x8, x19, [sp, #40]
0xfffffff0085e5da4: adrp	x8, #-19877888
0xfffffff0085e5da8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5dac: stp	x8, x9, [sp, #24]
0xfffffff0085e5db0: mov	w8, #116
0xfffffff0085e5db4: stp	x8, x0, [sp, #8]
0xfffffff0085e5db8: str	x26, [sp]
0xfffffff0085e5dbc: adrp	x0, #-20291584
0xfffffff0085e5dc0: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5dc4: adrp	x1, #-8077312
0xfffffff0085e5dc8: ldr	x1, [x1, #1024]
0xfffffff0085e5dcc: adrp	x3, #-19578880
0xfffffff0085e5dd0: add	x3, x3, #2479                   ; =2479
0xfffffff0085e5dd4: mov	w2, #0
0xfffffff0085e5dd8: bl	#1401392 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5ddc: b	#-1468 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5de0: ldur	x1, [x29, #-136]
0xfffffff0085e5de4: mov	x0, x19
0xfffffff0085e5de8: bl	#-40628 ; -> 0xfffffff0085dbf34 __Z26AVE_Client_UpdateOutputBufP13_S_AVE_ClientP16_S_AVE_FrameInfo
0xfffffff0085e5dec: ldur	x8, [x29, #-136]
0xfffffff0085e5df0: mov	w9, #33448
0xfffffff0085e5df4: add	x8, x8, x9
0xfffffff0085e5df8: str	x26, [x8]
0xfffffff0085e5dfc: ldr	x0, [x19, #720]
0xfffffff0085e5e00: bl	#1127168 ; -> 0xfffffff0086f9100 __ZN12AVE_Pipeline14InitComponentsEv
0xfffffff0085e5e04: cbz	w0, #228 ; -> 0xfffffff0085e5ee8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1260
0xfffffff0085e5e08: mov	x25, x0
0xfffffff0085e5e0c: mov	w0, #116
0xfffffff0085e5e10: mov	w1, #4
0xfffffff0085e5e14: bl	#723560 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5e18: cbz	w0, #-1528 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5e1c: mov	w0, #116
0xfffffff0085e5e20: bl	#723620 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5e24: mov	x27, x0
0xfffffff0085e5e28: bl	#1207844 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5e2c: mov	x26, x0
0xfffffff0085e5e30: mov	w0, #4
0xfffffff0085e5e34: bl	#723656 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5e38: ldr	x8, [x19, #96]
0xfffffff0085e5e3c: mov	x9, x25
0xfffffff0085e5e40: cbz	w27, #308 ; -> 0xfffffff0085e5f74 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x12ec
0xfffffff0085e5e44: stp	x24, x9, [sp, #96]
0xfffffff0085e5e48: mov	x9, x22
0xfffffff0085e5e4c: stp	x9, x23, [sp, #80]
0xfffffff0085e5e50: mov	x9, x21
0xfffffff0085e5e54: stp	x20, x9, [sp, #64]
0xfffffff0085e5e58: stp	x19, x8, [sp, #48]
0xfffffff0085e5e5c: adrp	x8, #-19976192
0xfffffff0085e5e60: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5e64: mov	w9, #2795
0xfffffff0085e5e68: stp	x9, x8, [sp, #32]
0xfffffff0085e5e6c: adrp	x8, #-19877888
0xfffffff0085e5e70: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5e74: stp	x0, x8, [sp, #16]
0xfffffff0085e5e78: mov	w8, #116
0xfffffff0085e5e7c: adrp	x0, #-19877888
0xfffffff0085e5e80: add	x0, x0, #2479                   ; =2479
0xfffffff0085e5e84: b	#-1644 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5e88: stp	x24, x9, [sp, #96]
0xfffffff0085e5e8c: mov	x9, x22
0xfffffff0085e5e90: stp	x9, x23, [sp, #80]
0xfffffff0085e5e94: mov	x9, x21
0xfffffff0085e5e98: stp	x20, x9, [sp, #64]
0xfffffff0085e5e9c: stp	x19, x8, [sp, #48]
0xfffffff0085e5ea0: adrp	x8, #-19976192
0xfffffff0085e5ea4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5ea8: mov	w9, #2786
0xfffffff0085e5eac: stp	x9, x8, [sp, #32]
0xfffffff0085e5eb0: adrp	x8, #-19877888
0xfffffff0085e5eb4: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5eb8: stp	x0, x8, [sp, #16]
0xfffffff0085e5ebc: mov	w8, #116
0xfffffff0085e5ec0: adrp	x3, #-19578880
0xfffffff0085e5ec4: add	x3, x3, #2543                   ; =2543
0xfffffff0085e5ec8: stp	x26, x8, [sp]
0xfffffff0085e5ecc: adrp	x0, #-20291584
0xfffffff0085e5ed0: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5ed4: adrp	x1, #-8077312
0xfffffff0085e5ed8: ldr	x1, [x1, #1024]
0xfffffff0085e5edc: mov	w2, #0
0xfffffff0085e5ee0: bl	#1401128 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5ee4: b	#-1732 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5ee8: mov	x0, x19
0xfffffff0085e5eec: bl	#-28512 ; -> 0xfffffff0085def8c __Z28AVE_Client_ConfigSurfacePoolP13_S_AVE_Client
0xfffffff0085e5ef0: cbz	w0, #228 ; -> 0xfffffff0085e5fd4 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x134c
0xfffffff0085e5ef4: mov	x25, x0
0xfffffff0085e5ef8: mov	w0, #116
0xfffffff0085e5efc: mov	w1, #4
0xfffffff0085e5f00: bl	#723324 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5f04: cbz	w0, #-1764 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5f08: mov	w0, #116
0xfffffff0085e5f0c: bl	#723384 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5f10: mov	x27, x0
0xfffffff0085e5f14: bl	#1207608 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e5f18: mov	x26, x0
0xfffffff0085e5f1c: mov	w0, #4
0xfffffff0085e5f20: bl	#723420 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e5f24: ldr	x8, [x19, #96]
0xfffffff0085e5f28: mov	x9, x25
0xfffffff0085e5f2c: cbz	w27, #308 ; -> 0xfffffff0085e6060 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x13d8
0xfffffff0085e5f30: stp	x24, x9, [sp, #96]
0xfffffff0085e5f34: mov	x9, x22
0xfffffff0085e5f38: stp	x9, x23, [sp, #80]
0xfffffff0085e5f3c: mov	x9, x21
0xfffffff0085e5f40: stp	x20, x9, [sp, #64]
0xfffffff0085e5f44: stp	x19, x8, [sp, #48]
0xfffffff0085e5f48: adrp	x8, #-19976192
0xfffffff0085e5f4c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5f50: mov	w9, #2801
0xfffffff0085e5f54: stp	x9, x8, [sp, #32]
0xfffffff0085e5f58: adrp	x8, #-19877888
0xfffffff0085e5f5c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5f60: stp	x0, x8, [sp, #16]
0xfffffff0085e5f64: mov	w8, #116
0xfffffff0085e5f68: adrp	x0, #-19877888
0xfffffff0085e5f6c: add	x0, x0, #2557                   ; =2557
0xfffffff0085e5f70: b	#-1880 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e5f74: stp	x24, x9, [sp, #96]
0xfffffff0085e5f78: mov	x9, x22
0xfffffff0085e5f7c: stp	x9, x23, [sp, #80]
0xfffffff0085e5f80: mov	x9, x21
0xfffffff0085e5f84: stp	x20, x9, [sp, #64]
0xfffffff0085e5f88: stp	x19, x8, [sp, #48]
0xfffffff0085e5f8c: adrp	x8, #-19976192
0xfffffff0085e5f90: add	x8, x8, #2322                   ; =2322
0xfffffff0085e5f94: mov	w9, #2795
0xfffffff0085e5f98: stp	x9, x8, [sp, #32]
0xfffffff0085e5f9c: adrp	x8, #-19877888
0xfffffff0085e5fa0: add	x8, x8, #1350                   ; =1350
0xfffffff0085e5fa4: stp	x0, x8, [sp, #16]
0xfffffff0085e5fa8: mov	w8, #116
0xfffffff0085e5fac: adrp	x3, #-19578880
0xfffffff0085e5fb0: add	x3, x3, #2624                   ; =2624
0xfffffff0085e5fb4: stp	x26, x8, [sp]
0xfffffff0085e5fb8: adrp	x0, #-20291584
0xfffffff0085e5fbc: add	x0, x0, #2064                   ; =2064
0xfffffff0085e5fc0: adrp	x1, #-8077312
0xfffffff0085e5fc4: ldr	x1, [x1, #1024]
0xfffffff0085e5fc8: mov	w2, #0
0xfffffff0085e5fcc: bl	#1400892 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e5fd0: b	#-1968 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5fd4: ldr	x0, [x19, #72]
0xfffffff0085e5fd8: bl	#-328836 ; -> 0xfffffff008595b54 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x188
0xfffffff0085e5fdc: cbz	w0, #228 ; -> 0xfffffff0085e60c0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1438
0xfffffff0085e5fe0: mov	x25, x0
0xfffffff0085e5fe4: mov	w0, #116
0xfffffff0085e5fe8: mov	w1, #4
0xfffffff0085e5fec: bl	#723088 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e5ff0: cbz	w0, #-2000 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e5ff4: mov	w0, #116
0xfffffff0085e5ff8: bl	#723148 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e5ffc: mov	x27, x0
0xfffffff0085e6000: bl	#1207372 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e6004: mov	x26, x0
0xfffffff0085e6008: mov	w0, #4
0xfffffff0085e600c: bl	#723184 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e6010: ldr	x8, [x19, #96]
0xfffffff0085e6014: mov	x9, x25
0xfffffff0085e6018: cbz	w27, #312 ; -> 0xfffffff0085e6150 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x14c8
0xfffffff0085e601c: stp	x24, x9, [sp, #96]
0xfffffff0085e6020: mov	x9, x22
0xfffffff0085e6024: stp	x9, x23, [sp, #80]
0xfffffff0085e6028: mov	x9, x21
0xfffffff0085e602c: stp	x20, x9, [sp, #64]
0xfffffff0085e6030: stp	x19, x8, [sp, #48]
0xfffffff0085e6034: adrp	x8, #-19980288
0xfffffff0085e6038: add	x8, x8, #2322                   ; =2322
0xfffffff0085e603c: mov	w9, #2808
0xfffffff0085e6040: stp	x9, x8, [sp, #32]
0xfffffff0085e6044: adrp	x8, #-19881984
0xfffffff0085e6048: add	x8, x8, #1350                   ; =1350
0xfffffff0085e604c: stp	x0, x8, [sp, #16]
0xfffffff0085e6050: mov	w8, #116
0xfffffff0085e6054: adrp	x0, #-19881984
0xfffffff0085e6058: add	x0, x0, #2641                   ; =2641
0xfffffff0085e605c: b	#-2116 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e6060: stp	x24, x9, [sp, #96]
0xfffffff0085e6064: mov	x9, x22
0xfffffff0085e6068: stp	x9, x23, [sp, #80]
0xfffffff0085e606c: mov	x9, x21
0xfffffff0085e6070: stp	x20, x9, [sp, #64]
0xfffffff0085e6074: stp	x19, x8, [sp, #48]
0xfffffff0085e6078: adrp	x8, #-19980288
0xfffffff0085e607c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6080: mov	w9, #2801
0xfffffff0085e6084: stp	x9, x8, [sp, #32]
0xfffffff0085e6088: adrp	x8, #-19881984
0xfffffff0085e608c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6090: stp	x0, x8, [sp, #16]
0xfffffff0085e6094: mov	w8, #116
0xfffffff0085e6098: adrp	x3, #-19582976
0xfffffff0085e609c: add	x3, x3, #2701                   ; =2701
0xfffffff0085e60a0: stp	x26, x8, [sp]
0xfffffff0085e60a4: adrp	x0, #-20295680
0xfffffff0085e60a8: add	x0, x0, #2064                   ; =2064
0xfffffff0085e60ac: adrp	x1, #-8081408
0xfffffff0085e60b0: ldr	x1, [x1, #1024]
0xfffffff0085e60b4: mov	w2, #0
0xfffffff0085e60b8: bl	#1400656 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e60bc: b	#-2204 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e60c0: ldr	x0, [x19, #72]
0xfffffff0085e60c4: ldr	w1, [x19, #620]
0xfffffff0085e60c8: bl	#-329012 ; -> 0xfffffff008595b94 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x1c8
0xfffffff0085e60cc: cbz	w0, #228 ; -> 0xfffffff0085e61b0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1528
0xfffffff0085e60d0: mov	x25, x0
0xfffffff0085e60d4: mov	w0, #116
0xfffffff0085e60d8: mov	w1, #4
0xfffffff0085e60dc: bl	#722848 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e60e0: cbz	w0, #-2240 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e60e4: mov	w0, #116
0xfffffff0085e60e8: bl	#722908 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e60ec: mov	x27, x0
0xfffffff0085e60f0: bl	#1207132 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e60f4: mov	x26, x0
0xfffffff0085e60f8: mov	w0, #4
0xfffffff0085e60fc: bl	#722944 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e6100: ldr	x8, [x19, #96]
0xfffffff0085e6104: mov	x9, x25
0xfffffff0085e6108: cbz	w27, #200 ; -> 0xfffffff0085e61d0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1548
0xfffffff0085e610c: stp	x24, x9, [sp, #96]
0xfffffff0085e6110: mov	x9, x22
0xfffffff0085e6114: stp	x9, x23, [sp, #80]
0xfffffff0085e6118: mov	x9, x21
0xfffffff0085e611c: stp	x20, x9, [sp, #64]
0xfffffff0085e6120: stp	x19, x8, [sp, #48]
0xfffffff0085e6124: adrp	x8, #-19980288
0xfffffff0085e6128: add	x8, x8, #2322                   ; =2322
0xfffffff0085e612c: mov	w9, #2813
0xfffffff0085e6130: stp	x9, x8, [sp, #32]
0xfffffff0085e6134: adrp	x8, #-19881984
0xfffffff0085e6138: add	x8, x8, #1350                   ; =1350
0xfffffff0085e613c: stp	x0, x8, [sp, #16]
0xfffffff0085e6140: mov	w8, #116
0xfffffff0085e6144: adrp	x0, #-19881984
0xfffffff0085e6148: add	x0, x0, #2731                   ; =2731
0xfffffff0085e614c: b	#-2356 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e6150: stp	x24, x9, [sp, #96]
0xfffffff0085e6154: mov	x9, x22
0xfffffff0085e6158: stp	x9, x23, [sp, #80]
0xfffffff0085e615c: mov	x9, x21
0xfffffff0085e6160: stp	x20, x9, [sp, #64]
0xfffffff0085e6164: stp	x19, x8, [sp, #48]
0xfffffff0085e6168: adrp	x8, #-19980288
0xfffffff0085e616c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6170: mov	w9, #2808
0xfffffff0085e6174: stp	x9, x8, [sp, #32]
0xfffffff0085e6178: adrp	x8, #-19881984
0xfffffff0085e617c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6180: stp	x0, x8, [sp, #16]
0xfffffff0085e6184: mov	w8, #116
0xfffffff0085e6188: adrp	x3, #-19582976
0xfffffff0085e618c: add	x3, x3, #2784                   ; =2784
0xfffffff0085e6190: stp	x26, x8, [sp]
0xfffffff0085e6194: adrp	x0, #-20295680
0xfffffff0085e6198: add	x0, x0, #2064                   ; =2064
0xfffffff0085e619c: adrp	x1, #-8081408
0xfffffff0085e61a0: ldr	x1, [x1, #1024]
0xfffffff0085e61a4: mov	w2, #0
0xfffffff0085e61a8: bl	#1400416 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e61ac: b	#-2444 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e61b0: ldr	x0, [x19, #72]
0xfffffff0085e61b4: ldr	w8, [x19, #624]
0xfffffff0085e61b8: cmp	w8, #3                          ; =3
0xfffffff0085e61bc: b.eq	#116 ; -> 0xfffffff0085e6230 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x15a8
0xfffffff0085e61c0: cmp	w8, #1                          ; =1
0xfffffff0085e61c4: b.ne	#124 ; -> 0xfffffff0085e6240 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x15b8
0xfffffff0085e61c8: mov	w8, #11841
0xfffffff0085e61cc: b	#104 ; -> 0xfffffff0085e6234 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x15ac
0xfffffff0085e61d0: stp	x24, x9, [sp, #96]
0xfffffff0085e61d4: mov	x9, x22
0xfffffff0085e61d8: stp	x9, x23, [sp, #80]
0xfffffff0085e61dc: mov	x9, x21
0xfffffff0085e61e0: stp	x20, x9, [sp, #64]
0xfffffff0085e61e4: stp	x19, x8, [sp, #48]
0xfffffff0085e61e8: adrp	x8, #-19980288
0xfffffff0085e61ec: add	x8, x8, #2322                   ; =2322
0xfffffff0085e61f0: mov	w9, #2813
0xfffffff0085e61f4: stp	x9, x8, [sp, #32]
0xfffffff0085e61f8: adrp	x8, #-19881984
0xfffffff0085e61fc: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6200: stp	x0, x8, [sp, #16]
0xfffffff0085e6204: mov	w8, #116
0xfffffff0085e6208: adrp	x3, #-19582976
0xfffffff0085e620c: add	x3, x3, #2873                   ; =2873
0xfffffff0085e6210: stp	x26, x8, [sp]
0xfffffff0085e6214: adrp	x0, #-20295680
0xfffffff0085e6218: add	x0, x0, #2064                   ; =2064
0xfffffff0085e621c: adrp	x1, #-8081408
0xfffffff0085e6220: ldr	x1, [x1, #1024]
0xfffffff0085e6224: mov	w2, #0
0xfffffff0085e6228: bl	#1400288 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e622c: b	#-2572 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6230: mov	w8, #7044
0xfffffff0085e6234: add	x8, x19, x8
0xfffffff0085e6238: ldrsb	w1, [x8]
0xfffffff0085e623c: b	#20 ; -> 0xfffffff0085e6250 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x15c8
0xfffffff0085e6240: mov	w8, #25620
0xfffffff0085e6244: add	x8, x19, x8
0xfffffff0085e6248: ldr	w8, [x8]
0xfffffff0085e624c: add	w1, w8, #8                      ; =8
0xfffffff0085e6250: bl	#-328556 ; -> 0xfffffff008595ee4 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x518
0xfffffff0085e6254: cbz	w0, #132 ; -> 0xfffffff0085e62d8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1650
0xfffffff0085e6258: mov	x25, x0
0xfffffff0085e625c: mov	w0, #116
0xfffffff0085e6260: mov	w1, #4
0xfffffff0085e6264: bl	#722456 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e6268: cbz	w0, #-2632 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e626c: mov	w0, #116
0xfffffff0085e6270: bl	#722516 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e6274: mov	x27, x0
0xfffffff0085e6278: bl	#1206740 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e627c: mov	x26, x0
0xfffffff0085e6280: mov	w0, #4
0xfffffff0085e6284: bl	#722552 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e6288: ldr	x8, [x19, #96]
0xfffffff0085e628c: mov	x9, x25
0xfffffff0085e6290: cbz	w27, #232 ; -> 0xfffffff0085e6378 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x16f0
0xfffffff0085e6294: stp	x24, x9, [sp, #96]
0xfffffff0085e6298: mov	x9, x22
0xfffffff0085e629c: stp	x9, x23, [sp, #80]
0xfffffff0085e62a0: mov	x9, x21
0xfffffff0085e62a4: stp	x20, x9, [sp, #64]
0xfffffff0085e62a8: stp	x19, x8, [sp, #48]
0xfffffff0085e62ac: adrp	x8, #-19980288
0xfffffff0085e62b0: add	x8, x8, #2322                   ; =2322
0xfffffff0085e62b4: mov	w9, #2823
0xfffffff0085e62b8: stp	x9, x8, [sp, #32]
0xfffffff0085e62bc: adrp	x8, #-19881984
0xfffffff0085e62c0: add	x8, x8, #1350                   ; =1350
0xfffffff0085e62c4: stp	x0, x8, [sp, #16]
0xfffffff0085e62c8: mov	w8, #116
0xfffffff0085e62cc: adrp	x0, #-19881984
0xfffffff0085e62d0: add	x0, x0, #2828                   ; =2828
0xfffffff0085e62d4: b	#-2748 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e62d8: ldr	x25, [x19, #72]
0xfffffff0085e62dc: ldr	x0, [x19, #1512]
0xfffffff0085e62e0: bl	#-457252 ; -> 0xfffffff0085768bc __ZN12AVE_KeyFrame22KeyFrameUpdateInternalEv+0x1fc
0xfffffff0085e62e4: mov	x1, x0
0xfffffff0085e62e8: ldr	w2, [x19, #8240]
0xfffffff0085e62ec: mov	x0, x25
0xfffffff0085e62f0: bl	#-329292 ; -> 0xfffffff008595ca4 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x2d8
0xfffffff0085e62f4: cbz	w0, #228 ; -> 0xfffffff0085e63d8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1750
0xfffffff0085e62f8: mov	x25, x0
0xfffffff0085e62fc: mov	w0, #116
0xfffffff0085e6300: mov	w1, #4
0xfffffff0085e6304: bl	#722296 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e6308: cbz	w0, #-2792 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e630c: mov	w0, #116
0xfffffff0085e6310: bl	#722356 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e6314: mov	x27, x0
0xfffffff0085e6318: bl	#1206580 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e631c: mov	x26, x0
0xfffffff0085e6320: mov	w0, #4
0xfffffff0085e6324: bl	#722392 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e6328: ldr	x8, [x19, #96]
0xfffffff0085e632c: mov	x9, x25
0xfffffff0085e6330: cbz	w27, #316 ; -> 0xfffffff0085e646c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x17e4
0xfffffff0085e6334: stp	x24, x9, [sp, #96]
0xfffffff0085e6338: mov	x9, x22
0xfffffff0085e633c: stp	x9, x23, [sp, #80]
0xfffffff0085e6340: mov	x9, x21
0xfffffff0085e6344: stp	x20, x9, [sp, #64]
0xfffffff0085e6348: stp	x19, x8, [sp, #48]
0xfffffff0085e634c: adrp	x8, #-19980288
0xfffffff0085e6350: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6354: mov	w9, #2830
0xfffffff0085e6358: stp	x9, x8, [sp, #32]
0xfffffff0085e635c: adrp	x8, #-19881984
0xfffffff0085e6360: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6364: stp	x0, x8, [sp, #16]
0xfffffff0085e6368: mov	w8, #116
0xfffffff0085e636c: adrp	x0, #-19881984
0xfffffff0085e6370: add	x0, x0, #2928                   ; =2928
0xfffffff0085e6374: b	#-2908 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e6378: stp	x24, x9, [sp, #96]
0xfffffff0085e637c: mov	x9, x22
0xfffffff0085e6380: stp	x9, x23, [sp, #80]
0xfffffff0085e6384: mov	x9, x21
0xfffffff0085e6388: stp	x20, x9, [sp, #64]
0xfffffff0085e638c: stp	x19, x8, [sp, #48]
0xfffffff0085e6390: adrp	x8, #-19980288
0xfffffff0085e6394: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6398: mov	w9, #2823
0xfffffff0085e639c: stp	x9, x8, [sp, #32]
0xfffffff0085e63a0: adrp	x8, #-19881984
0xfffffff0085e63a4: add	x8, x8, #1350                   ; =1350
0xfffffff0085e63a8: stp	x0, x8, [sp, #16]
0xfffffff0085e63ac: mov	w8, #116
0xfffffff0085e63b0: adrp	x3, #-19582976
0xfffffff0085e63b4: add	x3, x3, #2969                   ; =2969
0xfffffff0085e63b8: stp	x26, x8, [sp]
0xfffffff0085e63bc: adrp	x0, #-20295680
0xfffffff0085e63c0: add	x0, x0, #2064                   ; =2064
0xfffffff0085e63c4: adrp	x1, #-8081408
0xfffffff0085e63c8: ldr	x1, [x1, #1024]
0xfffffff0085e63cc: mov	w2, #0
0xfffffff0085e63d0: bl	#1399864 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e63d4: b	#-2996 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e63d8: ldr	x0, [x19, #72]
0xfffffff0085e63dc: ldr	w1, [x19, #7036]
0xfffffff0085e63e0: ldr	w2, [x19, #7040]
0xfffffff0085e63e4: bl	#-328824 ; -> 0xfffffff008595f6c __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x5a0
0xfffffff0085e63e8: cbz	w0, #228 ; -> 0xfffffff0085e64cc __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1844
0xfffffff0085e63ec: mov	x25, x0
0xfffffff0085e63f0: mov	w0, #116
0xfffffff0085e63f4: mov	w1, #4
0xfffffff0085e63f8: bl	#722052 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e63fc: cbz	w0, #-3036 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6400: mov	w0, #116
0xfffffff0085e6404: bl	#722112 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e6408: mov	x27, x0
0xfffffff0085e640c: bl	#1206336 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e6410: mov	x26, x0
0xfffffff0085e6414: mov	w0, #4
0xfffffff0085e6418: bl	#722148 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e641c: ldr	x8, [x19, #96]
0xfffffff0085e6420: mov	x9, x25
0xfffffff0085e6424: cbz	w27, #252 ; -> 0xfffffff0085e6520 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1898
0xfffffff0085e6428: stp	x24, x9, [sp, #96]
0xfffffff0085e642c: mov	x9, x22
0xfffffff0085e6430: stp	x9, x23, [sp, #80]
0xfffffff0085e6434: mov	x9, x21
0xfffffff0085e6438: stp	x20, x9, [sp, #64]
0xfffffff0085e643c: stp	x19, x8, [sp, #48]
0xfffffff0085e6440: adrp	x8, #-19980288
0xfffffff0085e6444: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6448: mov	w9, #2838
0xfffffff0085e644c: stp	x9, x8, [sp, #32]
0xfffffff0085e6450: adrp	x8, #-19881984
0xfffffff0085e6454: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6458: stp	x0, x8, [sp, #16]
0xfffffff0085e645c: mov	w8, #116
0xfffffff0085e6460: adrp	x0, #-19881984
0xfffffff0085e6464: add	x0, x0, #3020                   ; =3020
0xfffffff0085e6468: b	#-3152 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e646c: stp	x24, x9, [sp, #96]
0xfffffff0085e6470: mov	x9, x22
0xfffffff0085e6474: stp	x9, x23, [sp, #80]
0xfffffff0085e6478: mov	x9, x21
0xfffffff0085e647c: stp	x20, x9, [sp, #64]
0xfffffff0085e6480: stp	x19, x8, [sp, #48]
0xfffffff0085e6484: adrp	x8, #-19980288
0xfffffff0085e6488: add	x8, x8, #2322                   ; =2322
0xfffffff0085e648c: mov	w9, #2830
0xfffffff0085e6490: stp	x9, x8, [sp, #32]
0xfffffff0085e6494: adrp	x8, #-19881984
0xfffffff0085e6498: add	x8, x8, #1350                   ; =1350
0xfffffff0085e649c: stp	x0, x8, [sp, #16]
0xfffffff0085e64a0: mov	w8, #116
0xfffffff0085e64a4: adrp	x3, #-19582976
0xfffffff0085e64a8: add	x3, x3, #3068                   ; =3068
0xfffffff0085e64ac: stp	x26, x8, [sp]
0xfffffff0085e64b0: adrp	x0, #-20295680
0xfffffff0085e64b4: add	x0, x0, #2064                   ; =2064
0xfffffff0085e64b8: adrp	x1, #-8081408
0xfffffff0085e64bc: ldr	x1, [x1, #1024]
0xfffffff0085e64c0: mov	w2, #0
0xfffffff0085e64c4: bl	#1399620 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e64c8: b	#-3240 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e64cc: ldr	x8, [x19, #720]
0xfffffff0085e64d0: ldr	w9, [x8, #28]
0xfffffff0085e64d4: cmp	w9, #1                          ; =1
0xfffffff0085e64d8: b.lt	#52 ; -> 0xfffffff0085e650c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1884
0xfffffff0085e64dc: mov	x26, #0
0xfffffff0085e64e0: add	x8, x8, #32                     ; =32
0xfffffff0085e64e4: ldr	x8, [x8, x26, lsl #3]
0xfffffff0085e64e8: ldr	x0, [x19, #72]
0xfffffff0085e64ec: ldr	w1, [x8, #112]
0xfffffff0085e64f0: bl	#-329356 ; -> 0xfffffff008595e64 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x498
0xfffffff0085e64f4: cbnz	w0, #140 ; -> 0xfffffff0085e6580 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x18f8
0xfffffff0085e64f8: add	x26, x26, #1                    ; =1
0xfffffff0085e64fc: ldr	x8, [x19, #720]
0xfffffff0085e6500: ldrsw	x9, [x8, #28]
0xfffffff0085e6504: cmp	x26, x9
0xfffffff0085e6508: b.lt	#-40 ; -> 0xfffffff0085e64e0 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1858
0xfffffff0085e650c: ldr	x0, [x19, #72]
0xfffffff0085e6510: ldr	w8, [x19, #9188]
0xfffffff0085e6514: cbz	w8, #236 ; -> 0xfffffff0085e6600 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1978
0xfffffff0085e6518: mov	w1, #2
0xfffffff0085e651c: b	#232 ; -> 0xfffffff0085e6604 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x197c
0xfffffff0085e6520: stp	x24, x9, [sp, #96]
0xfffffff0085e6524: mov	x9, x22
0xfffffff0085e6528: stp	x9, x23, [sp, #80]
0xfffffff0085e652c: mov	x9, x21
0xfffffff0085e6530: stp	x20, x9, [sp, #64]
0xfffffff0085e6534: stp	x19, x8, [sp, #48]
0xfffffff0085e6538: adrp	x8, #-19980288
0xfffffff0085e653c: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6540: mov	w9, #2838
0xfffffff0085e6544: stp	x9, x8, [sp, #32]
0xfffffff0085e6548: adrp	x8, #-19881984
0xfffffff0085e654c: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6550: stp	x0, x8, [sp, #16]
0xfffffff0085e6554: mov	w8, #116
0xfffffff0085e6558: adrp	x3, #-19582976
0xfffffff0085e655c: add	x3, x3, #3159                   ; =3159
0xfffffff0085e6560: stp	x26, x8, [sp]
0xfffffff0085e6564: adrp	x0, #-20295680
0xfffffff0085e6568: add	x0, x0, #2064                   ; =2064
0xfffffff0085e656c: adrp	x1, #-8081408
0xfffffff0085e6570: ldr	x1, [x1, #1024]
0xfffffff0085e6574: mov	w2, #0
0xfffffff0085e6578: bl	#1399440 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e657c: b	#-3420 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6580: mov	x25, x0
0xfffffff0085e6584: mov	w0, #116
0xfffffff0085e6588: mov	w1, #4
0xfffffff0085e658c: bl	#721648 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e6590: cbz	w0, #-3440 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6594: mov	w0, #116
0xfffffff0085e6598: bl	#721708 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e659c: mov	x27, x0
0xfffffff0085e65a0: bl	#1205932 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e65a4: mov	x26, x0
0xfffffff0085e65a8: mov	w0, #4
0xfffffff0085e65ac: bl	#721744 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e65b0: ldr	x8, [x19, #96]
0xfffffff0085e65b4: mov	x9, x25
0xfffffff0085e65b8: cbz	w27, #852 ; -> 0xfffffff0085e690c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1c84
0xfffffff0085e65bc: stp	x24, x9, [sp, #96]
0xfffffff0085e65c0: mov	x9, x22
0xfffffff0085e65c4: stp	x9, x23, [sp, #80]
0xfffffff0085e65c8: mov	x9, x21
0xfffffff0085e65cc: stp	x20, x9, [sp, #64]
0xfffffff0085e65d0: stp	x19, x8, [sp, #48]
0xfffffff0085e65d4: adrp	x8, #-19980288
0xfffffff0085e65d8: add	x8, x8, #2322                   ; =2322
0xfffffff0085e65dc: mov	w9, #2847
0xfffffff0085e65e0: stp	x9, x8, [sp, #32]
0xfffffff0085e65e4: adrp	x8, #-19881984
0xfffffff0085e65e8: add	x8, x8, #1350                   ; =1350
0xfffffff0085e65ec: stp	x0, x8, [sp, #16]
0xfffffff0085e65f0: mov	w8, #116
0xfffffff0085e65f4: adrp	x0, #-19881984
0xfffffff0085e65f8: add	x0, x0, #3120                   ; =3120
0xfffffff0085e65fc: b	#-3556 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e6600: ldr	w1, [x19, #756]
0xfffffff0085e6604: bl	#-328860 ; -> 0xfffffff008596168 __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics+0x79c
0xfffffff0085e6608: cbz	w0, #132 ; -> 0xfffffff0085e668c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1a04
0xfffffff0085e660c: mov	x25, x0
0xfffffff0085e6610: mov	w0, #116
0xfffffff0085e6614: mov	w1, #4
0xfffffff0085e6618: bl	#721508 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e661c: cbz	w0, #-3580 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6620: mov	w0, #116
0xfffffff0085e6624: bl	#721568 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e6628: mov	x27, x0
0xfffffff0085e662c: bl	#1205792 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e6630: mov	x26, x0
0xfffffff0085e6634: mov	w0, #4
0xfffffff0085e6638: bl	#721604 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e663c: ldr	x8, [x19, #96]
0xfffffff0085e6640: mov	x9, x25
0xfffffff0085e6644: cbz	w27, #272 ; -> 0xfffffff0085e6754 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1acc
0xfffffff0085e6648: stp	x24, x9, [sp, #96]
0xfffffff0085e664c: mov	x9, x22
0xfffffff0085e6650: stp	x9, x23, [sp, #80]
0xfffffff0085e6654: mov	x9, x21
0xfffffff0085e6658: stp	x20, x9, [sp, #64]
0xfffffff0085e665c: stp	x19, x8, [sp, #48]
0xfffffff0085e6660: adrp	x8, #-19980288
0xfffffff0085e6664: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6668: mov	w9, #2856
0xfffffff0085e666c: stp	x9, x8, [sp, #32]
0xfffffff0085e6670: adrp	x8, #-19881984
0xfffffff0085e6674: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6678: stp	x0, x8, [sp, #16]
0xfffffff0085e667c: mov	w8, #116
0xfffffff0085e6680: adrp	x0, #-19881984
0xfffffff0085e6684: add	x0, x0, #3214                   ; =3214
0xfffffff0085e6688: b	#-3696 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e668c: mov	w25, #640
0xfffffff0085e6690: movk	w25, #11174, lsl #16
0xfffffff0085e6694: ldr	x0, [x19, #1528]
0xfffffff0085e6698: bl	#357472 ; -> 0xfffffff00863daf8 __ZN7AVE_FPS3AddEPK11_S_AVE_Time+0x638
0xfffffff0085e669c: fmov	d1, #0.50000000
0xfffffff0085e66a0: fadd	d0, d0, d1
0xfffffff0085e66a4: fcvtzu	x8, d0
0xfffffff0085e66a8: ldr	w9, [x19, #6996]
0xfffffff0085e66ac: cmp	w9, #1                          ; =1
0xfffffff0085e66b0: mov	w9, #16777216
0xfffffff0085e66b4: csel	x9, x9, xzr, eq
0xfffffff0085e66b8: orr	x8, x9, x8, lsl #32
0xfffffff0085e66bc: ldr	w9, [x19, #7000]
0xfffffff0085e66c0: lsr	x10, x9, #15
0xfffffff0085e66c4: and	x10, x10, #0x10000
0xfffffff0085e66c8: cmp	w9, #0                          ; =0
0xfffffff0085e66cc: cneg	w9, w9, mi
0xfffffff0085e66d0: orr	x9, x10, x9
0xfffffff0085e66d4: ldr	x1, [x19, #96]
0xfffffff0085e66d8: ldr	w10, [x19, #616]
0xfffffff0085e66dc: ldr	w11, [x19, #624]
0xfffffff0085e66e0: orr	w10, w11, w10, lsl #8
0xfffffff0085e66e4: sxtw	x2, w10
0xfffffff0085e66e8: ldr	w10, [x19, #7036]
0xfffffff0085e66ec: ldrsw	x11, [x19, #7040]
0xfffffff0085e66f0: orr	x3, x11, x10, lsl #32
0xfffffff0085e66f4: orr	x4, x8, x9
0xfffffff0085e66f8: mov	w0, #640
0xfffffff0085e66fc: movk	w0, #11174, lsl #16
0xfffffff0085e6700: mov	x5, #0
0xfffffff0085e6704: bl	#1399156 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff0085e6708: ldr	x8, [x19, #720]
0xfffffff0085e670c: ldr	w9, [x8, #28]
0xfffffff0085e6710: cmp	w9, #1                          ; =1
0xfffffff0085e6714: b.lt	#160 ; -> 0xfffffff0085e67b4 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1b2c
0xfffffff0085e6718: mov	x10, #0
0xfffffff0085e671c: mov	x11, #0
0xfffffff0085e6720: mov	x4, #0
0xfffffff0085e6724: add	x12, x8, #32                    ; =32
0xfffffff0085e6728: lsl	x13, x9, #3
0xfffffff0085e672c: ldr	x14, [x12, x11, lsl #3]
0xfffffff0085e6730: ldr	w14, [x14, #16]
0xfffffff0085e6734: lsl	w14, w14, w10
0xfffffff0085e6738: sxtw	x14, w14
0xfffffff0085e673c: orr	x4, x4, x14
0xfffffff0085e6740: add	x11, x11, #1                    ; =1
0xfffffff0085e6744: add	x10, x10, #8                    ; =8
0xfffffff0085e6748: cmp	x13, x10
0xfffffff0085e674c: b.ne	#-32 ; -> 0xfffffff0085e672c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1aa4
0xfffffff0085e6750: b	#104 ; -> 0xfffffff0085e67b8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1b30
0xfffffff0085e6754: stp	x24, x9, [sp, #96]
0xfffffff0085e6758: mov	x9, x22
0xfffffff0085e675c: stp	x9, x23, [sp, #80]
0xfffffff0085e6760: mov	x9, x21
0xfffffff0085e6764: stp	x20, x9, [sp, #64]
0xfffffff0085e6768: stp	x19, x8, [sp, #48]
0xfffffff0085e676c: adrp	x8, #-19980288
0xfffffff0085e6770: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6774: mov	w9, #2856
0xfffffff0085e6778: stp	x9, x8, [sp, #32]
0xfffffff0085e677c: adrp	x8, #-19881984
0xfffffff0085e6780: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6784: stp	x0, x8, [sp, #16]
0xfffffff0085e6788: mov	w8, #116
0xfffffff0085e678c: adrp	x3, #-19582976
0xfffffff0085e6790: add	x3, x3, #3351                   ; =3351
0xfffffff0085e6794: stp	x26, x8, [sp]
0xfffffff0085e6798: adrp	x0, #-20295680
0xfffffff0085e679c: add	x0, x0, #2064                   ; =2064
0xfffffff0085e67a0: adrp	x1, #-8081408
0xfffffff0085e67a4: ldr	x1, [x1, #1024]
0xfffffff0085e67a8: mov	w2, #0
0xfffffff0085e67ac: bl	#1398876 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e67b0: b	#-3984 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e67b4: mov	x4, #0
0xfffffff0085e67b8: ldr	x1, [x19, #96]
0xfffffff0085e67bc: ldr	w2, [x8, #24]
0xfffffff0085e67c0: sxtw	x3, w9
0xfffffff0085e67c4: add	w0, w25, #40                    ; =40
0xfffffff0085e67c8: mov	x5, #0
0xfffffff0085e67cc: bl	#1398956 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff0085e67d0: ldr	w8, [x19, #728]
0xfffffff0085e67d4: cmp	w8, #1                          ; =1
0xfffffff0085e67d8: b.lt	#188 ; -> 0xfffffff0085e6894 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1c0c
0xfffffff0085e67dc: mov	x26, #0
0xfffffff0085e67e0: add	x27, x19, #736                  ; =736
0xfffffff0085e67e4: sub	x28, x29, #128                  ; =128
0xfffffff0085e67e8: movi	v0.2d, #0000000000000000
0xfffffff0085e67ec: stp	q0, q0, [x29, #-128]
0xfffffff0085e67f0: lsl	x8, x26, #7
0xfffffff0085e67f4: sub	x9, x8, x26, lsl #3
0xfffffff0085e67f8: add	x8, x27, x9
0xfffffff0085e67fc: eor	x16, x27, x8
0xfffffff0085e6800: tst	x16, #0xffc0000000000000
0xfffffff0085e6804: b.eq	#8 ; -> 0xfffffff0085e680c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1b84
0xfffffff0085e6808: movk	x8, #51362, lsl #48
0xfffffff0085e680c: ldr	w9, [x8, #40]
0xfffffff0085e6810: cmp	w9, #1                          ; =1
0xfffffff0085e6814: b.lt	#76 ; -> 0xfffffff0085e6860 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1bd8
0xfffffff0085e6818: mov	x10, #0
0xfffffff0085e681c: mov	w11, #0
0xfffffff0085e6820: add	x12, x8, #44                    ; =44
0xfffffff0085e6824: lsl	x13, x10, #3
0xfffffff0085e6828: ldr	w13, [x12, x13]
0xfffffff0085e682c: and	w14, w10, #0x7
0xfffffff0085e6830: lsl	w15, w14, #3
0xfffffff0085e6834: lsl	w13, w13, w15
0xfffffff0085e6838: ldr	x15, [x28, w11, uxtw #3]
0xfffffff0085e683c: orr	x13, x15, x13
0xfffffff0085e6840: str	x13, [x28, w11, uxtw #3]
0xfffffff0085e6844: cmp	w14, #7                         ; =7
0xfffffff0085e6848: cinc	w11, w11, eq
0xfffffff0085e684c: add	x10, x10, #1                    ; =1
0xfffffff0085e6850: cmp	x9, x10
0xfffffff0085e6854: b.ne	#-48 ; -> 0xfffffff0085e6824 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1b9c
0xfffffff0085e6858: ldp	x3, x4, [x29, #-128]
0xfffffff0085e685c: b	#12 ; -> 0xfffffff0085e6868 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1be0
0xfffffff0085e6860: mov	x4, #0
0xfffffff0085e6864: mov	x3, #0
0xfffffff0085e6868: ldr	x1, [x8]
0xfffffff0085e686c: ldr	w8, [x8, #20]
0xfffffff0085e6870: orr	w8, w9, w8, lsl #8
0xfffffff0085e6874: sxtw	x2, w8
0xfffffff0085e6878: add	w0, w25, #20                    ; =20
0xfffffff0085e687c: mov	x5, #0
0xfffffff0085e6880: bl	#1398776 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff0085e6884: add	x26, x26, #1                    ; =1
0xfffffff0085e6888: ldrsw	x8, [x19, #728]
0xfffffff0085e688c: cmp	x26, x8
0xfffffff0085e6890: b.lt	#-168 ; -> 0xfffffff0085e67e8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1b60
0xfffffff0085e6894: mov	x0, x19
0xfffffff0085e6898: mov	w1, #116
0xfffffff0085e689c: mov	w2, #32
0xfffffff0085e68a0: mov	x3, #0
0xfffffff0085e68a4: mov	w4, #0
0xfffffff0085e68a8: bl	#608 ; -> 0xfffffff0085e6b08 __Z16AVE_Client_PrintP13_S_AVE_ClientjiPKci
0xfffffff0085e68ac: mov	w0, #109
0xfffffff0085e68b0: mov	w1, #7
0xfffffff0085e68b4: mov	x2, #0
0xfffffff0085e68b8: mov	w3, #0
0xfffffff0085e68bc: bl	#-238232 ; -> 0xfffffff0085ac624 __Z13AVE_Cfg_PrintjiPKci
0xfffffff0085e68c0: mov	w0, #109
0xfffffff0085e68c4: mov	w1, #7
0xfffffff0085e68c8: bl	#720820 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e68cc: tbz	w0, #0, #204 ; -> 0xfffffff0085e6998 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1d10
0xfffffff0085e68d0: mov	w0, #109
0xfffffff0085e68d4: bl	#720880 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e68d8: mov	x26, x0
0xfffffff0085e68dc: bl	#1205104 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e68e0: mov	x25, x0
0xfffffff0085e68e4: mov	w0, #7
0xfffffff0085e68e8: bl	#720916 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e68ec: cbz	w26, #128 ; -> 0xfffffff0085e696c __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1ce4
0xfffffff0085e68f0: mov	w8, #109
0xfffffff0085e68f4: stp	x8, x0, [sp, #8]
0xfffffff0085e68f8: str	x25, [sp]
0xfffffff0085e68fc: adrp	x0, #-19951616
0xfffffff0085e6900: add	x0, x0, #780                    ; =780
0xfffffff0085e6904: bl	#1398756 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085e6908: b	#144 ; -> 0xfffffff0085e6998 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1d10
0xfffffff0085e690c: stp	x24, x9, [sp, #96]
0xfffffff0085e6910: mov	x9, x22
0xfffffff0085e6914: stp	x9, x23, [sp, #80]
0xfffffff0085e6918: mov	x9, x21
0xfffffff0085e691c: stp	x20, x9, [sp, #64]
0xfffffff0085e6920: stp	x19, x8, [sp, #48]
0xfffffff0085e6924: adrp	x8, #-19980288
0xfffffff0085e6928: add	x8, x8, #2322                   ; =2322
0xfffffff0085e692c: mov	w9, #2847
0xfffffff0085e6930: stp	x9, x8, [sp, #32]
0xfffffff0085e6934: adrp	x8, #-19881984
0xfffffff0085e6938: add	x8, x8, #1350                   ; =1350
0xfffffff0085e693c: stp	x0, x8, [sp, #16]
0xfffffff0085e6940: mov	w8, #116
0xfffffff0085e6944: adrp	x3, #-19582976
0xfffffff0085e6948: add	x3, x3, #3258                   ; =3258
0xfffffff0085e694c: stp	x26, x8, [sp]
0xfffffff0085e6950: adrp	x0, #-20295680
0xfffffff0085e6954: add	x0, x0, #2064                   ; =2064
0xfffffff0085e6958: adrp	x1, #-8081408
0xfffffff0085e695c: ldr	x1, [x1, #1024]
0xfffffff0085e6960: mov	w2, #0
0xfffffff0085e6964: bl	#1398436 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e6968: b	#-4424 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e696c: mov	w8, #109
0xfffffff0085e6970: stp	x8, x0, [sp, #8]
0xfffffff0085e6974: str	x25, [sp]
0xfffffff0085e6978: adrp	x0, #-20295680
0xfffffff0085e697c: add	x0, x0, #2064                   ; =2064
0xfffffff0085e6980: adrp	x1, #-8081408
0xfffffff0085e6984: ldr	x1, [x1, #1024]
0xfffffff0085e6988: adrp	x3, #-19582976
0xfffffff0085e698c: add	x3, x3, #3447                   ; =3447
0xfffffff0085e6990: mov	w2, #0
0xfffffff0085e6994: bl	#1398388 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e6998: mov	x0, x19
0xfffffff0085e699c: mov	w1, #109
0xfffffff0085e69a0: mov	w2, #7
0xfffffff0085e69a4: mov	x3, #0
0xfffffff0085e69a8: mov	w4, #0
0xfffffff0085e69ac: bl	#2448 ; -> 0xfffffff0085e733c __Z19AVE_Client_PrintAllP13_S_AVE_ClientjiPKci
0xfffffff0085e69b0: ldr	x0, [x19, #80]
0xfffffff0085e69b4: mov	x25, #-1
0xfffffff0085e69b8: stp	x19, x25, [sp]
0xfffffff0085e69bc: mov	w1, #-1
0xfffffff0085e69c0: mov	w2, #1
0xfffffff0085e69c4: mov	w3, #6
0xfffffff0085e69c8: mov	x4, #0
0xfffffff0085e69cc: mov	x5, #0
0xfffffff0085e69d0: mov	w6, #0
0xfffffff0085e69d4: mov	w7, #0
0xfffffff0085e69d8: bl	#440380 ; -> 0xfffffff008652214 __Z18AVE_Ref_PrintPFCfgP16_S_AVE_Ref_PFCfgjiPKci+0x4b0
0xfffffff0085e69dc: ldr	x0, [x19, #88]
0xfffffff0085e69e0: stp	x19, x25, [sp]
0xfffffff0085e69e4: mov	w1, #-1
0xfffffff0085e69e8: mov	w2, #1
0xfffffff0085e69ec: mov	w3, #6
0xfffffff0085e69f0: mov	x4, #0
0xfffffff0085e69f4: mov	x5, #0
0xfffffff0085e69f8: mov	w6, #0
0xfffffff0085e69fc: mov	w7, #0
0xfffffff0085e6a00: bl	#440340 ; -> 0xfffffff008652214 __Z18AVE_Ref_PrintPFCfgP16_S_AVE_Ref_PFCfgjiPKci+0x4b0
0xfffffff0085e6a04: ldur	x8, [x29, #-136]
0xfffffff0085e6a08: str	x8, [sp, #128]
0xfffffff0085e6a0c: ldr	x0, [x19, #32]
0xfffffff0085e6a10: add	x4, sp, #128                    ; =128
0xfffffff0085e6a14: mov	x1, x19
0xfffffff0085e6a18: mov	w2, #6
0xfffffff0085e6a1c: mov	x3, x20
0xfffffff0085e6a20: bl	#1353148 ; -> 0xfffffff008730fdc __ZN15AppleAVE2Driver10ProcessCmdEP13_S_AVE_Client10_E_AVE_CmdP14_S_AVE_TimeOutP15_S_AVE_DrvParam
0xfffffff0085e6a24: mov	x25, x0
0xfffffff0085e6a28: cbz	w0, #-4596 ; -> 0xfffffff0085e5834 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xbac
0xfffffff0085e6a2c: mov	w0, #116
0xfffffff0085e6a30: mov	w1, #4
0xfffffff0085e6a34: bl	#720456 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085e6a38: cbz	w0, #-4632 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
0xfffffff0085e6a3c: mov	w0, #116
0xfffffff0085e6a40: bl	#720516 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085e6a44: mov	x27, x0
0xfffffff0085e6a48: bl	#1204740 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085e6a4c: mov	x26, x0
0xfffffff0085e6a50: mov	w0, #4
0xfffffff0085e6a54: bl	#720552 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085e6a58: ldr	x8, [x19, #96]
0xfffffff0085e6a5c: mov	x9, x25
0xfffffff0085e6a60: cbz	w27, #72 ; -> 0xfffffff0085e6aa8 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0x1e20
0xfffffff0085e6a64: stp	x24, x9, [sp, #96]
0xfffffff0085e6a68: mov	x9, x22
0xfffffff0085e6a6c: stp	x9, x23, [sp, #80]
0xfffffff0085e6a70: mov	x9, x21
0xfffffff0085e6a74: stp	x20, x9, [sp, #64]
0xfffffff0085e6a78: stp	x19, x8, [sp, #48]
0xfffffff0085e6a7c: adrp	x8, #-19980288
0xfffffff0085e6a80: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6a84: mov	w9, #2913
0xfffffff0085e6a88: stp	x9, x8, [sp, #32]
0xfffffff0085e6a8c: adrp	x8, #-19881984
0xfffffff0085e6a90: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6a94: stp	x0, x8, [sp, #16]
0xfffffff0085e6a98: mov	w8, #116
0xfffffff0085e6a9c: adrp	x0, #-19881984
0xfffffff0085e6aa0: add	x0, x0, #3311                   ; =3311
0xfffffff0085e6aa4: b	#-4748 ; -> 0xfffffff0085e5818 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb90
0xfffffff0085e6aa8: stp	x24, x9, [sp, #96]
0xfffffff0085e6aac: mov	x9, x22
0xfffffff0085e6ab0: stp	x9, x23, [sp, #80]
0xfffffff0085e6ab4: mov	x9, x21
0xfffffff0085e6ab8: stp	x20, x9, [sp, #64]
0xfffffff0085e6abc: stp	x19, x8, [sp, #48]
0xfffffff0085e6ac0: adrp	x8, #-19980288
0xfffffff0085e6ac4: add	x8, x8, #2322                   ; =2322
0xfffffff0085e6ac8: mov	w9, #2913
0xfffffff0085e6acc: stp	x9, x8, [sp, #32]
0xfffffff0085e6ad0: adrp	x8, #-19881984
0xfffffff0085e6ad4: add	x8, x8, #1350                   ; =1350
0xfffffff0085e6ad8: stp	x0, x8, [sp, #16]
0xfffffff0085e6adc: mov	w8, #116
0xfffffff0085e6ae0: adrp	x3, #-19582976
0xfffffff0085e6ae4: add	x3, x3, #3464                   ; =3464
0xfffffff0085e6ae8: stp	x26, x8, [sp]
0xfffffff0085e6aec: adrp	x0, #-20295680
0xfffffff0085e6af0: add	x0, x0, #2064                   ; =2064
0xfffffff0085e6af4: adrp	x1, #-8081408
0xfffffff0085e6af8: ldr	x1, [x1, #1024]
0xfffffff0085e6afc: mov	w2, #0
0xfffffff0085e6b00: bl	#1398024 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085e6b04: b	#-4836 ; -> 0xfffffff0085e5820 __Z16AVE_Client_StartP13_S_AVE_ClientP14_S_AVE_TimeOutjiP21_S_AVE_SurfaceIDInSetP35AVE_SessionSettings_UserKernel_DataPKc+0xb98
