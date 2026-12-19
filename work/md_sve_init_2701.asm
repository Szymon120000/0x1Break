00000000fffffff0086e1b04 <__ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History>:
fffffff0086e1b04: hint	#34
fffffff0086e1b08: pacibsp
fffffff0086e1b0c: sub	sp, sp, #240                    ; =240
fffffff0086e1b10: stp	x28, x27, [sp, #144]
fffffff0086e1b14: stp	x26, x25, [sp, #160]
fffffff0086e1b18: stp	x24, x23, [sp, #176]
fffffff0086e1b1c: stp	x22, x21, [sp, #192]
fffffff0086e1b20: stp	x20, x19, [sp, #208]
fffffff0086e1b24: stp	x29, x30, [sp, #224]
fffffff0086e1b28: add	x29, sp, #224                   ; =224
fffffff0086e1b2c: mov	x26, x7
fffffff0086e1b30: mov	x25, x6
fffffff0086e1b34: mov	x21, x5
fffffff0086e1b38: mov	x24, x4
fffffff0086e1b3c: mov	x23, x3
fffffff0086e1b40: mov	x22, x2
fffffff0086e1b44: mov	x20, x1
fffffff0086e1b48: mov	x19, x0
fffffff0086e1b4c: mov	w0, #96
fffffff0086e1b50: mov	w1, #6
fffffff0086e1b54: bl	#-307928	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e1b58: cbz	w0, #100	 ; -> 0xfffffff0086e1bbc __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0xb8
fffffff0086e1b5c: mov	w0, #96
fffffff0086e1b60: bl	#-307868	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e1b64: mov	x28, x0
fffffff0086e1b68: bl	#176356	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e1b6c: mov	x27, x0
fffffff0086e1b70: mov	w0, #6
fffffff0086e1b74: bl	#-307832	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e1b78: ldr	x8, [x19, #8]
fffffff0086e1b7c: cbz	w28, #256	 ; -> 0xfffffff0086e1c7c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x178
fffffff0086e1b80: stp	x25, x26, [sp, #96]
fffffff0086e1b84: stp	x23, x24, [sp, #80]
fffffff0086e1b88: stp	x22, x21, [sp, #64]
fffffff0086e1b8c: stp	x8, x20, [sp, #48]
fffffff0086e1b90: adrp	x8, #-21012480
fffffff0086e1b94: add	x8, x8, #1692                   ; =1692
fffffff0086e1b98: stp	x8, x19, [sp, #32]
fffffff0086e1b9c: adrp	x8, #-20770816
fffffff0086e1ba0: add	x8, x8, #863                    ; =863
fffffff0086e1ba4: stp	x0, x8, [sp, #16]
fffffff0086e1ba8: mov	w8, #96
fffffff0086e1bac: adrp	x0, #-20779008
fffffff0086e1bb0: add	x0, x0, #650                    ; =650
fffffff0086e1bb4: stp	x27, x8, [sp]
fffffff0086e1bb8: bl	#369968	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e1bbc: cbz	x26, #276	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bc0: cbz	x25, #272	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bc4: cbz	x24, #268	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bc8: cbz	x23, #264	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bcc: cbz	x20, #260	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bd0: cbz	x22, #256	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bd4: cbz	x21, #252	 ; -> 0xfffffff0086e1cd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x1cc
fffffff0086e1bd8: mov	x0, x19
fffffff0086e1bdc: mov	x1, x21
fffffff0086e1be0: mov	x2, x25
fffffff0086e1be4: mov	x3, x26
fffffff0086e1be8: bl	#-715268	 ; -> 0xfffffff0086331e4 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History
fffffff0086e1bec: mov	x27, x0
fffffff0086e1bf0: cbz	w0, #356	 ; -> 0xfffffff0086e1d54 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x250
fffffff0086e1bf4: mov	w0, #96
fffffff0086e1bf8: mov	w1, #4
fffffff0086e1bfc: bl	#-308096	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e1c00: cbz	w0, #464	 ; -> 0xfffffff0086e1dd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2cc
fffffff0086e1c04: mov	w0, #96
fffffff0086e1c08: bl	#-308036	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e1c0c: mov	x28, x0
fffffff0086e1c10: bl	#176188	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e1c14: stur	x0, [x29, #-88]
fffffff0086e1c18: mov	w0, #4
fffffff0086e1c1c: bl	#-308000	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e1c20: ldr	x8, [x19, #8]
fffffff0086e1c24: cbz	w28, #692	 ; -> 0xfffffff0086e1ed8 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x3d4
fffffff0086e1c28: stp	x26, x27, [sp, #88]
fffffff0086e1c2c: stp	x21, x25, [sp, #72]
fffffff0086e1c30: adrp	x9, #-21008384
fffffff0086e1c34: add	x10, x9, #2322                  ; =2322
fffffff0086e1c38: stp	x19, x8, [sp, #56]
fffffff0086e1c3c: mov	w8, #100
fffffff0086e1c40: adrp	x9, #-21012480
fffffff0086e1c44: add	x9, x9, #1692                   ; =1692
fffffff0086e1c48: stp	x8, x10, [sp, #40]
fffffff0086e1c4c: adrp	x8, #-20770816
fffffff0086e1c50: add	x8, x8, #863                    ; =863
fffffff0086e1c54: stp	x8, x9, [sp, #24]
fffffff0086e1c58: str	x0, [sp, #16]
fffffff0086e1c5c: mov	w8, #96
fffffff0086e1c60: adrp	x0, #-20983808
fffffff0086e1c64: add	x0, x0, #3914                   ; =3914
fffffff0086e1c68: str	x8, [sp, #8]
fffffff0086e1c6c: ldur	x8, [x29, #-88]
fffffff0086e1c70: str	x8, [sp]
fffffff0086e1c74: bl	#369780	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e1c78: b	#344	 ; -> 0xfffffff0086e1dd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2cc
fffffff0086e1c7c: stp	x25, x26, [sp, #96]
fffffff0086e1c80: stp	x23, x24, [sp, #80]
fffffff0086e1c84: stp	x22, x21, [sp, #64]
fffffff0086e1c88: stp	x8, x20, [sp, #48]
fffffff0086e1c8c: adrp	x8, #-21012480
fffffff0086e1c90: add	x8, x8, #1692                   ; =1692
fffffff0086e1c94: stp	x8, x19, [sp, #32]
fffffff0086e1c98: adrp	x8, #-20770816
fffffff0086e1c9c: add	x8, x8, #863                    ; =863
fffffff0086e1ca0: stp	x0, x8, [sp, #16]
fffffff0086e1ca4: mov	w8, #96
fffffff0086e1ca8: adrp	x3, #-20406272
fffffff0086e1cac: add	x3, x3, #1660                   ; =1660
fffffff0086e1cb0: stp	x27, x8, [sp]
fffffff0086e1cb4: adrp	x0, #-21323776
fffffff0086e1cb8: add	x0, x0, #2064                   ; =2064
fffffff0086e1cbc: adrp	x1, #-9109504
fffffff0086e1cc0: ldr	x1, [x1, #1024]
fffffff0086e1cc4: mov	w2, #0
fffffff0086e1cc8: bl	#369472	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e1ccc: cbnz	x26, #-268	 ; -> 0xfffffff0086e1bc0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0xbc
fffffff0086e1cd0: mov	w0, #96
fffffff0086e1cd4: mov	w1, #4
fffffff0086e1cd8: bl	#-308316	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e1cdc: cbz	w0, #240	 ; -> 0xfffffff0086e1dcc __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2c8
fffffff0086e1ce0: mov	w0, #96
fffffff0086e1ce4: bl	#-308256	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e1ce8: mov	x28, x0
fffffff0086e1cec: bl	#175968	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e1cf0: mov	x27, x0
fffffff0086e1cf4: mov	w0, #4
fffffff0086e1cf8: bl	#-308220	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e1cfc: ldr	x8, [x19, #8]
fffffff0086e1d00: cbz	w28, #108	 ; -> 0xfffffff0086e1d6c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x268
fffffff0086e1d04: stp	x25, x26, [sp, #112]
fffffff0086e1d08: stp	x23, x24, [sp, #96]
fffffff0086e1d0c: stp	x22, x21, [sp, #80]
fffffff0086e1d10: adrp	x9, #-20779008
fffffff0086e1d14: add	x9, x9, #787                    ; =787
fffffff0086e1d18: stp	x8, x20, [sp, #64]
fffffff0086e1d1c: stp	x9, x19, [sp, #48]
fffffff0086e1d20: mov	w8, #95
fffffff0086e1d24: adrp	x9, #-21012480
fffffff0086e1d28: add	x9, x9, #1692                   ; =1692
fffffff0086e1d2c: stp	x9, x8, [sp, #32]
fffffff0086e1d30: adrp	x8, #-20770816
fffffff0086e1d34: add	x8, x8, #863                    ; =863
fffffff0086e1d38: stp	x0, x8, [sp, #16]
fffffff0086e1d3c: mov	w8, #96
fffffff0086e1d40: adrp	x0, #-20779008
fffffff0086e1d44: add	x0, x0, #709                    ; =709
fffffff0086e1d48: stp	x27, x8, [sp]
fffffff0086e1d4c: bl	#369564	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e1d50: b	#124	 ; -> 0xfffffff0086e1dcc __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2c8
fffffff0086e1d54: add	x8, x19, #25, lsl #12           ; =102400
fffffff0086e1d58: str	x20, [x8, #1400]
fffffff0086e1d5c: str	x22, [x8, #1408]
fffffff0086e1d60: str	x23, [x8, #1416]
fffffff0086e1d64: str	x24, [x8, #1424]
fffffff0086e1d68: b	#104	 ; -> 0xfffffff0086e1dd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2cc
fffffff0086e1d6c: stp	x25, x26, [sp, #112]
fffffff0086e1d70: stp	x23, x24, [sp, #96]
fffffff0086e1d74: stp	x22, x21, [sp, #80]
fffffff0086e1d78: stp	x8, x20, [sp, #64]
fffffff0086e1d7c: adrp	x8, #-20779008
fffffff0086e1d80: add	x8, x8, #787                    ; =787
fffffff0086e1d84: stp	x8, x19, [sp, #48]
fffffff0086e1d88: mov	w8, #95
fffffff0086e1d8c: adrp	x9, #-21012480
fffffff0086e1d90: add	x9, x9, #1692                   ; =1692
fffffff0086e1d94: stp	x9, x8, [sp, #32]
fffffff0086e1d98: adrp	x8, #-20770816
fffffff0086e1d9c: add	x8, x8, #863                    ; =863
fffffff0086e1da0: stp	x0, x8, [sp, #16]
fffffff0086e1da4: mov	w8, #96
fffffff0086e1da8: adrp	x3, #-20406272
fffffff0086e1dac: add	x3, x3, #1718                   ; =1718
fffffff0086e1db0: stp	x27, x8, [sp]
fffffff0086e1db4: adrp	x0, #-21323776
fffffff0086e1db8: add	x0, x0, #2064                   ; =2064
fffffff0086e1dbc: adrp	x1, #-9109504
fffffff0086e1dc0: ldr	x1, [x1, #1024]
fffffff0086e1dc4: mov	w2, #0
fffffff0086e1dc8: bl	#369216	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e1dcc: mov	w27, #-1001
fffffff0086e1dd0: mov	w0, #96
fffffff0086e1dd4: mov	w1, #6
fffffff0086e1dd8: bl	#-308572	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e1ddc: cbz	w0, #216	 ; -> 0xfffffff0086e1eb4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x3b0
fffffff0086e1de0: mov	x28, x20
fffffff0086e1de4: mov	x20, x22
fffffff0086e1de8: mov	w0, #96
fffffff0086e1dec: bl	#-308520	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e1df0: mov	x22, x0
fffffff0086e1df4: bl	#175704	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e1df8: stur	x0, [x29, #-88]
fffffff0086e1dfc: mov	w0, #6
fffffff0086e1e00: bl	#-308484	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e1e04: ldr	x8, [x19, #8]
fffffff0086e1e08: mov	x9, x27
fffffff0086e1e0c: cbz	w22, #80	 ; -> 0xfffffff0086e1e5c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x358
fffffff0086e1e10: stp	x26, x9, [sp, #104]
fffffff0086e1e14: stp	x24, x25, [sp, #88]
fffffff0086e1e18: stp	x21, x23, [sp, #72]
fffffff0086e1e1c: stp	x28, x20, [sp, #56]
fffffff0086e1e20: stp	x19, x8, [sp, #40]
fffffff0086e1e24: adrp	x8, #-21012480
fffffff0086e1e28: add	x9, x8, #1692                   ; =1692
fffffff0086e1e2c: adrp	x8, #-20770816
fffffff0086e1e30: add	x8, x8, #863                    ; =863
fffffff0086e1e34: stp	x8, x9, [sp, #24]
fffffff0086e1e38: str	x0, [sp, #16]
fffffff0086e1e3c: mov	w8, #96
fffffff0086e1e40: adrp	x0, #-20779008
fffffff0086e1e44: add	x0, x0, #941                    ; =941
fffffff0086e1e48: str	x8, [sp, #8]
fffffff0086e1e4c: ldur	x8, [x29, #-88]
fffffff0086e1e50: str	x8, [sp]
fffffff0086e1e54: bl	#369300	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e1e58: b	#92	 ; -> 0xfffffff0086e1eb4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x3b0
fffffff0086e1e5c: stp	x26, x9, [sp, #104]
fffffff0086e1e60: stp	x24, x25, [sp, #88]
fffffff0086e1e64: stp	x21, x23, [sp, #72]
fffffff0086e1e68: stp	x28, x20, [sp, #56]
fffffff0086e1e6c: stp	x19, x8, [sp, #40]
fffffff0086e1e70: adrp	x8, #-21012480
fffffff0086e1e74: add	x9, x8, #1692                   ; =1692
fffffff0086e1e78: adrp	x8, #-20770816
fffffff0086e1e7c: add	x8, x8, #863                    ; =863
fffffff0086e1e80: stp	x8, x9, [sp, #24]
fffffff0086e1e84: mov	w8, #96
fffffff0086e1e88: adrp	x3, #-20406272
fffffff0086e1e8c: add	x3, x3, #1866                   ; =1866
fffffff0086e1e90: stp	x8, x0, [sp, #8]
fffffff0086e1e94: ldur	x8, [x29, #-88]
fffffff0086e1e98: str	x8, [sp]
fffffff0086e1e9c: adrp	x0, #-21323776
fffffff0086e1ea0: add	x0, x0, #2064                   ; =2064
fffffff0086e1ea4: adrp	x1, #-9109504
fffffff0086e1ea8: ldr	x1, [x1, #1024]
fffffff0086e1eac: mov	w2, #0
fffffff0086e1eb0: bl	#368984	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e1eb4: mov	x0, x27
fffffff0086e1eb8: ldp	x29, x30, [sp, #224]
fffffff0086e1ebc: ldp	x20, x19, [sp, #208]
fffffff0086e1ec0: ldp	x22, x21, [sp, #192]
fffffff0086e1ec4: ldp	x24, x23, [sp, #176]
fffffff0086e1ec8: ldp	x26, x25, [sp, #160]
fffffff0086e1ecc: ldp	x28, x27, [sp, #144]
fffffff0086e1ed0: add	sp, sp, #240                    ; =240
fffffff0086e1ed4: retab
fffffff0086e1ed8: mov	x9, x27
fffffff0086e1edc: stp	x26, x9, [sp, #88]
fffffff0086e1ee0: stp	x21, x25, [sp, #72]
fffffff0086e1ee4: stp	x19, x8, [sp, #56]
fffffff0086e1ee8: adrp	x8, #-21008384
fffffff0086e1eec: add	x10, x8, #2322                  ; =2322
fffffff0086e1ef0: mov	w8, #100
fffffff0086e1ef4: adrp	x9, #-21012480
fffffff0086e1ef8: add	x9, x9, #1692                   ; =1692
fffffff0086e1efc: stp	x8, x10, [sp, #40]
fffffff0086e1f00: adrp	x8, #-20770816
fffffff0086e1f04: add	x8, x8, #863                    ; =863
fffffff0086e1f08: stp	x8, x9, [sp, #24]
fffffff0086e1f0c: mov	w8, #96
fffffff0086e1f10: adrp	x3, #-20406272
fffffff0086e1f14: add	x3, x3, #1795                   ; =1795
fffffff0086e1f18: stp	x8, x0, [sp, #8]
fffffff0086e1f1c: ldur	x8, [x29, #-88]
fffffff0086e1f20: str	x8, [sp]
fffffff0086e1f24: adrp	x0, #-21323776
fffffff0086e1f28: add	x0, x0, #2064                   ; =2064
fffffff0086e1f2c: adrp	x1, #-9109504
fffffff0086e1f30: ldr	x1, [x1, #1024]
fffffff0086e1f34: mov	w2, #0
fffffff0086e1f38: bl	#368848	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e1f3c: b	#-364	 ; -> 0xfffffff0086e1dd0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x2cc
fffffff0086e1f40: hint	#34
fffffff0086e1f44: pacibsp
fffffff0086e1f48: sub	sp, sp, #112                    ; =112
fffffff0086e1f4c: stp	x22, x21, [sp, #64]
fffffff0086e1f50: stp	x20, x19, [sp, #80]
fffffff0086e1f54: stp	x29, x30, [sp, #96]
fffffff0086e1f58: add	x29, sp, #96                    ; =96
fffffff0086e1f5c: mov	x19, x0
fffffff0086e1f60: mov	w0, #96
fffffff0086e1f64: mov	w1, #6
fffffff0086e1f68: bl	#-308972	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e1f6c: cbz	w0, #160	 ; -> 0xfffffff0086e200c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x508
fffffff0086e1f70: mov	w0, #96
fffffff0086e1f74: bl	#-308912	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e1f78: mov	x21, x0
fffffff0086e1f7c: bl	#175312	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e1f80: mov	x20, x0
fffffff0086e1f84: mov	w0, #6
fffffff0086e1f88: bl	#-308876	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e1f8c: ldr	x8, [x19, #8]
fffffff0086e1f90: cbz	w21, #56	 ; -> 0xfffffff0086e1fc8 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x4c4
fffffff0086e1f94: stp	x19, x8, [sp, #40]
fffffff0086e1f98: adrp	x8, #-20979712
fffffff0086e1f9c: add	x9, x8, #79                     ; =79
fffffff0086e1fa0: adrp	x8, #-20770816
fffffff0086e1fa4: add	x8, x8, #863                    ; =863
fffffff0086e1fa8: stp	x8, x9, [sp, #24]
fffffff0086e1fac: str	x0, [sp, #16]
fffffff0086e1fb0: mov	w8, #96
fffffff0086e1fb4: adrp	x0, #-21012480
fffffff0086e1fb8: add	x0, x0, #1935                   ; =1935
fffffff0086e1fbc: stp	x20, x8, [sp]
fffffff0086e1fc0: bl	#368936	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e1fc4: b	#72	 ; -> 0xfffffff0086e200c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x508
fffffff0086e1fc8: stp	x19, x8, [sp, #40]
fffffff0086e1fcc: adrp	x8, #-20979712
fffffff0086e1fd0: add	x9, x8, #79                     ; =79
fffffff0086e1fd4: adrp	x8, #-20770816
fffffff0086e1fd8: add	x8, x8, #863                    ; =863
fffffff0086e1fdc: stp	x8, x9, [sp, #24]
fffffff0086e1fe0: mov	w8, #96
fffffff0086e1fe4: stp	x8, x0, [sp, #8]
fffffff0086e1fe8: str	x20, [sp]
fffffff0086e1fec: adrp	x0, #-21323776
fffffff0086e1ff0: add	x0, x0, #2064                   ; =2064
fffffff0086e1ff4: adrp	x1, #-9109504
fffffff0086e1ff8: ldr	x1, [x1, #1024]
fffffff0086e1ffc: adrp	x3, #-20406272
fffffff0086e2000: add	x3, x3, #2059                   ; =2059
fffffff0086e2004: mov	w2, #0
fffffff0086e2008: bl	#368640	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e200c: ldp	x8, x0, [x19, #24]
fffffff0086e2010: add	x9, x8, #80                     ; =80
fffffff0086e2014: ldp	w8, w10, [x19, #16]
fffffff0086e2018: sxtw	x10, w10
fffffff0086e201c: add	x10, x10, x10, lsl #1
fffffff0086e2020: lsl	x10, x10, #4
fffffff0086e2024: cmp	x10, w10, sxtw
fffffff0086e2028: add	x1, x9, w10, sxtw
fffffff0086e202c: add	x16, x9, x10
fffffff0086e2030: movk	x16, #11181, lsl #48
fffffff0086e2034: csel	x1, x1, x16, eq
fffffff0086e2038: mov	w9, #8888
fffffff0086e203c: add	x9, x0, x9
fffffff0086e2040: cmp	x10, w10, sxtw
fffffff0086e2044: add	x2, x9, w10, sxtw
fffffff0086e2048: add	x16, x9, x10
fffffff0086e204c: movk	x16, #11181, lsl #48
fffffff0086e2050: csel	x2, x2, x16, eq
fffffff0086e2054: ldr	x3, [x19, #48]
fffffff0086e2058: cmp	w8, #3                          ; =3
fffffff0086e205c: b.le	#36	 ; -> 0xfffffff0086e2080 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x57c
fffffff0086e2060: cmp	w8, #4                          ; =4
fffffff0086e2064: b.eq	#52	 ; -> 0xfffffff0086e2098 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x594
fffffff0086e2068: cmp	w8, #5                          ; =5
fffffff0086e206c: b.eq	#52	 ; -> 0xfffffff0086e20a0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x59c
fffffff0086e2070: cmp	w8, #6                          ; =6
fffffff0086e2074: b.ne	#60	 ; -> 0xfffffff0086e20b0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5ac
fffffff0086e2078: bl	#-372652	 ; -> 0xfffffff0086870cc __Z26AVE_IOP_GetCurrTime_TethysP7AVE_Reg+0x35c
fffffff0086e207c: b	#56	 ; -> 0xfffffff0086e20b4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5b0
fffffff0086e2080: cmp	w8, #2                          ; =2
fffffff0086e2084: b.eq	#36	 ; -> 0xfffffff0086e20a8 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5a4
fffffff0086e2088: cmp	w8, #3                          ; =3
fffffff0086e208c: b.ne	#36	 ; -> 0xfffffff0086e20b0 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5ac
fffffff0086e2090: bl	#-630424	 ; -> 0xfffffff0086481f8 __Z24AVE_IOP_GetCurrTime_LetoP7AVE_Reg+0xbc8
fffffff0086e2094: b	#32	 ; -> 0xfffffff0086e20b4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5b0
fffffff0086e2098: bl	#-993048	 ; -> 0xfffffff0085ef980 __Z19AVE_MCTF_PrintPFCfgP17_S_AVE_MCTF_PFCfgjiPKci+0x6e4
fffffff0086e209c: b	#24	 ; -> 0xfffffff0086e20b4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5b0
fffffff0086e20a0: bl	#-1462868	 ; -> 0xfffffff00857ce4c __Z25AVE_DevCap_PixelFmt_PrintPK22_S_AVE_DevCap_PixelFmtjiPKci+0x6a8
fffffff0086e20a4: b	#16	 ; -> 0xfffffff0086e20b4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5b0
fffffff0086e20a8: bl	#240452	 ; -> 0xfffffff00871cbec __Z25AVE_Prop_PFCfg_LRME_PrintP22_S_AVE_Prop_PFCfg_LRMEjiPKci+0x66c
fffffff0086e20ac: b	#8	 ; -> 0xfffffff0086e20b4 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x5b0
fffffff0086e20b0: bl	#163876	 ; -> 0xfffffff00870a0d4 __Z22AVE_Work_Enc_ConfigDLBP13_S_AVE_ClientP18_S_AVE_DLB_UnitCfgS2_P15_S_AVE_DLB_Unit
fffffff0086e20b4: mov	x20, x0
fffffff0086e20b8: mov	w0, #96
fffffff0086e20bc: mov	w1, #6
fffffff0086e20c0: bl	#-309316	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e20c4: cbz	w0, #164	 ; -> 0xfffffff0086e2168 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x664
fffffff0086e20c8: mov	w0, #96
fffffff0086e20cc: bl	#-309256	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e20d0: mov	x22, x0
fffffff0086e20d4: bl	#174968	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e20d8: mov	x21, x0
fffffff0086e20dc: mov	w0, #6
fffffff0086e20e0: bl	#-309220	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e20e4: ldr	x8, [x19, #8]
fffffff0086e20e8: cbz	w22, #56	 ; -> 0xfffffff0086e2120 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x61c
fffffff0086e20ec: stp	x8, x20, [sp, #48]
fffffff0086e20f0: adrp	x8, #-20983808
fffffff0086e20f4: add	x8, x8, #79                     ; =79
fffffff0086e20f8: stp	x8, x19, [sp, #32]
fffffff0086e20fc: adrp	x8, #-20774912
fffffff0086e2100: add	x8, x8, #863                    ; =863
fffffff0086e2104: stp	x0, x8, [sp, #16]
fffffff0086e2108: mov	w8, #96
fffffff0086e210c: adrp	x0, #-21016576
fffffff0086e2110: add	x0, x0, #2023                   ; =2023
fffffff0086e2114: stp	x21, x8, [sp]
fffffff0086e2118: bl	#368592	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e211c: b	#76	 ; -> 0xfffffff0086e2168 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x664
fffffff0086e2120: mov	x9, x20
fffffff0086e2124: stp	x8, x9, [sp, #48]
fffffff0086e2128: adrp	x8, #-20983808
fffffff0086e212c: add	x8, x8, #79                     ; =79
fffffff0086e2130: stp	x8, x19, [sp, #32]
fffffff0086e2134: adrp	x8, #-20774912
fffffff0086e2138: add	x8, x8, #863                    ; =863
fffffff0086e213c: stp	x0, x8, [sp, #16]
fffffff0086e2140: mov	w8, #96
fffffff0086e2144: stp	x21, x8, [sp]
fffffff0086e2148: adrp	x0, #-21327872
fffffff0086e214c: add	x0, x0, #2064                   ; =2064
fffffff0086e2150: adrp	x1, #-9113600
fffffff0086e2154: ldr	x1, [x1, #1024]
fffffff0086e2158: adrp	x3, #-20410368
fffffff0086e215c: add	x3, x3, #2096                   ; =2096
fffffff0086e2160: mov	w2, #0
fffffff0086e2164: bl	#368292	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e2168: mov	x0, x20
fffffff0086e216c: ldp	x29, x30, [sp, #96]
fffffff0086e2170: ldp	x20, x19, [sp, #80]
fffffff0086e2174: ldp	x22, x21, [sp, #64]
fffffff0086e2178: add	sp, sp, #112                    ; =112
fffffff0086e217c: retab
fffffff0086e2180: hint	#34
fffffff0086e2184: pacibsp
fffffff0086e2188: sub	sp, sp, #112                    ; =112
fffffff0086e218c: stp	x22, x21, [sp, #64]
fffffff0086e2190: stp	x20, x19, [sp, #80]
fffffff0086e2194: stp	x29, x30, [sp, #96]
fffffff0086e2198: add	x29, sp, #96                    ; =96
fffffff0086e219c: mov	x19, x0
fffffff0086e21a0: mov	w0, #96
fffffff0086e21a4: mov	w1, #6
fffffff0086e21a8: bl	#-309548	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e21ac: cbz	w0, #160	 ; -> 0xfffffff0086e224c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x748
fffffff0086e21b0: mov	w0, #96
fffffff0086e21b4: bl	#-309488	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e21b8: mov	x21, x0
fffffff0086e21bc: bl	#174736	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e21c0: mov	x20, x0
fffffff0086e21c4: mov	w0, #6
fffffff0086e21c8: bl	#-309452	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e21cc: ldr	x8, [x19, #8]
fffffff0086e21d0: cbz	w21, #56	 ; -> 0xfffffff0086e2208 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x704
fffffff0086e21d4: stp	x19, x8, [sp, #40]
fffffff0086e21d8: adrp	x8, #-20983808
fffffff0086e21dc: add	x9, x8, #89                     ; =89
fffffff0086e21e0: adrp	x8, #-20774912
fffffff0086e21e4: add	x8, x8, #863                    ; =863
fffffff0086e21e8: stp	x8, x9, [sp, #24]
fffffff0086e21ec: str	x0, [sp, #16]
fffffff0086e21f0: mov	w8, #96
fffffff0086e21f4: adrp	x0, #-21016576
fffffff0086e21f8: add	x0, x0, #1935                   ; =1935
fffffff0086e21fc: stp	x20, x8, [sp]
fffffff0086e2200: bl	#368360	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e2204: b	#72	 ; -> 0xfffffff0086e224c __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x748
fffffff0086e2208: stp	x19, x8, [sp, #40]
fffffff0086e220c: adrp	x8, #-20983808
fffffff0086e2210: add	x9, x8, #89                     ; =89
fffffff0086e2214: adrp	x8, #-20774912
fffffff0086e2218: add	x8, x8, #863                    ; =863
fffffff0086e221c: stp	x8, x9, [sp, #24]
fffffff0086e2220: mov	w8, #96
fffffff0086e2224: stp	x8, x0, [sp, #8]
fffffff0086e2228: str	x20, [sp]
fffffff0086e222c: adrp	x0, #-21327872
fffffff0086e2230: add	x0, x0, #2064                   ; =2064
fffffff0086e2234: adrp	x1, #-9113600
fffffff0086e2238: ldr	x1, [x1, #1024]
fffffff0086e223c: adrp	x3, #-20410368
fffffff0086e2240: add	x3, x3, #2135                   ; =2135
fffffff0086e2244: mov	w2, #0
fffffff0086e2248: bl	#368064	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e224c: adrp	x8, #-9154560
fffffff0086e2250: add	x8, x8, #3328                   ; =3328
fffffff0086e2254: ldr	x9, [x8, #56]!
fffffff0086e2258: mov	x0, x19
fffffff0086e225c: mov	x17, x8
fffffff0086e2260: movk	x17, #63521, lsl #48
fffffff0086e2264: blraa	x9, x17
fffffff0086e2268: mov	x0, x19
fffffff0086e226c: bl	#208	 ; -> 0xfffffff0086e233c __ZN10AVE_MD_SVE7ClearRCEv
fffffff0086e2270: mov	x20, x0
fffffff0086e2274: mov	w0, #96
fffffff0086e2278: mov	w1, #6
fffffff0086e227c: bl	#-309760	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086e2280: cbz	w0, #164	 ; -> 0xfffffff0086e2324 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x820
fffffff0086e2284: mov	w0, #96
fffffff0086e2288: bl	#-309700	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086e228c: mov	x22, x0
fffffff0086e2290: bl	#174524	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086e2294: mov	x21, x0
fffffff0086e2298: mov	w0, #6
fffffff0086e229c: bl	#-309664	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086e22a0: ldr	x8, [x19, #8]
fffffff0086e22a4: cbz	w22, #56	 ; -> 0xfffffff0086e22dc __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x7d8
fffffff0086e22a8: stp	x8, x20, [sp, #48]
fffffff0086e22ac: adrp	x8, #-20983808
fffffff0086e22b0: add	x8, x8, #89                     ; =89
fffffff0086e22b4: stp	x8, x19, [sp, #32]
fffffff0086e22b8: adrp	x8, #-20774912
fffffff0086e22bc: add	x8, x8, #863                    ; =863
fffffff0086e22c0: stp	x0, x8, [sp, #16]
fffffff0086e22c4: mov	w8, #96
fffffff0086e22c8: adrp	x0, #-21016576
fffffff0086e22cc: add	x0, x0, #2023                   ; =2023
fffffff0086e22d0: stp	x21, x8, [sp]
fffffff0086e22d4: bl	#368148	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086e22d8: b	#76	 ; -> 0xfffffff0086e2324 __ZN10AVE_MD_SVE4InitEP15AppleAVE2DriverP4taskP11AVE_DevInfoP14AVE_SurfaceMgrPK10_S_AVE_CfgPvP14_S_AVE_History+0x820
fffffff0086e22dc: mov	x9, x20
fffffff0086e22e0: stp	x8, x9, [sp, #48]
fffffff0086e22e4: adrp	x8, #-20983808
fffffff0086e22e8: add	x8, x8, #89                     ; =89
fffffff0086e22ec: stp	x8, x19, [sp, #32]
fffffff0086e22f0: adrp	x8, #-20774912
fffffff0086e22f4: add	x8, x8, #863                    ; =863
fffffff0086e22f8: stp	x0, x8, [sp, #16]
fffffff0086e22fc: mov	w8, #96
fffffff0086e2300: stp	x21, x8, [sp]
fffffff0086e2304: adrp	x0, #-21327872
fffffff0086e2308: add	x0, x0, #2064                   ; =2064
fffffff0086e230c: adrp	x1, #-9113600
fffffff0086e2310: ldr	x1, [x1, #1024]
fffffff0086e2314: adrp	x3, #-20410368
fffffff0086e2318: add	x3, x3, #2172                   ; =2172
fffffff0086e231c: mov	w2, #0
fffffff0086e2320: bl	#367848	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086e2324: mov	x0, x20
fffffff0086e2328: ldp	x29, x30, [sp, #96]
fffffff0086e232c: ldp	x20, x19, [sp, #80]
fffffff0086e2330: ldp	x22, x21, [sp, #64]
fffffff0086e2334: add	sp, sp, #112                    ; =112
fffffff0086e2338: retab

