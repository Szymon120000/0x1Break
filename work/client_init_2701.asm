00000000fffffff0085e0fb4 <__Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType>:
fffffff0085e0fb4: hint	#34
fffffff0085e0fb8: pacibsp
fffffff0085e0fbc: sub	sp, sp, #288                    ; =288
fffffff0085e0fc0: stp	x28, x27, [sp, #192]
fffffff0085e0fc4: stp	x26, x25, [sp, #208]
fffffff0085e0fc8: stp	x24, x23, [sp, #224]
fffffff0085e0fcc: stp	x22, x21, [sp, #240]
fffffff0085e0fd0: stp	x20, x19, [sp, #256]
fffffff0085e0fd4: stp	x29, x30, [sp, #272]
fffffff0085e0fd8: add	x29, sp, #272                   ; =272
fffffff0085e0fdc: mov	x25, x6
fffffff0085e0fe0: mov	x24, x5
fffffff0085e0fe4: mov	x23, x4
fffffff0085e0fe8: mov	x26, x3
fffffff0085e0fec: mov	x21, x2
fffffff0085e0ff0: mov	x20, x1
fffffff0085e0ff4: mov	x19, x0
fffffff0085e0ff8: ldr	w8, [x29, #40]
fffffff0085e0ffc: stp	x7, x8, [x29, #-120]
fffffff0085e1000: ldr	x9, [x29, #32]
fffffff0085e1004: ldr	w27, [x29, #24]
fffffff0085e1008: ldr	x8, [x29, #16]
fffffff0085e100c: stp	x8, x9, [x29, #-104]
fffffff0085e1010: mov	w0, #116
fffffff0085e1014: mov	w1, #6
fffffff0085e1018: bl	#743524	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e101c: cbz	w0, #120	 ; -> 0xfffffff0085e1094 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xe0
fffffff0085e1020: mov	x28, x27
fffffff0085e1024: mov	w0, #116
fffffff0085e1028: bl	#743580	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e102c: mov	x27, x0
fffffff0085e1030: bl	#1227804	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1034: mov	x22, x0
fffffff0085e1038: mov	w0, #6
fffffff0085e103c: bl	#743616	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1040: cbz	w27, #396	 ; -> 0xfffffff0085e11cc __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x218
fffffff0085e1044: ldur	x8, [x29, #-112]
fffffff0085e1048: str	x8, [sp, #120]
fffffff0085e104c: ldur	x8, [x29, #-96]
fffffff0085e1050: stp	x28, x8, [sp, #104]
fffffff0085e1054: mov	x27, x28
fffffff0085e1058: ldur	x8, [x29, #-104]
fffffff0085e105c: str	x8, [sp, #96]
fffffff0085e1060: ldur	x8, [x29, #-120]
fffffff0085e1064: stp	x25, x8, [sp, #80]
fffffff0085e1068: stp	x23, x24, [sp, #64]
fffffff0085e106c: stp	x21, x26, [sp, #48]
fffffff0085e1070: stp	x19, x20, [sp, #32]
fffffff0085e1074: adrp	x8, #-19865600
fffffff0085e1078: add	x8, x8, #2168                   ; =2168
fffffff0085e107c: stp	x0, x8, [sp, #16]
fffffff0085e1080: mov	w8, #116
fffffff0085e1084: adrp	x0, #-19865600
fffffff0085e1088: add	x0, x0, #2104                   ; =2104
fffffff0085e108c: stp	x22, x8, [sp]
fffffff0085e1090: bl	#1421400	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e1094: cbz	x19, #416	 ; -> 0xfffffff0085e1234 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x280
fffffff0085e1098: cbz	x20, #412	 ; -> 0xfffffff0085e1234 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x280
fffffff0085e109c: cbz	x21, #408	 ; -> 0xfffffff0085e1234 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x280
fffffff0085e10a0: cbz	x23, #196	 ; -> 0xfffffff0085e1164 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1b0
fffffff0085e10a4: cbz	x24, #192	 ; -> 0xfffffff0085e1164 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1b0
fffffff0085e10a8: cbz	x25, #188	 ; -> 0xfffffff0085e1164 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1b0
fffffff0085e10ac: ldur	x8, [x29, #-96]
fffffff0085e10b0: cbz	x8, #180	 ; -> 0xfffffff0085e1164 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1b0
fffffff0085e10b4: cmp	w27, #6                         ; =6
fffffff0085e10b8: b.hs	#580	 ; -> 0xfffffff0085e12fc __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x348
fffffff0085e10bc: cmp	w27, #1                         ; =1
fffffff0085e10c0: b.ne	#828	 ; -> 0xfffffff0085e13fc __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x448
fffffff0085e10c4: ldur	x22, [x29, #-112]
fffffff0085e10c8: sub	w8, w22, #1                     ; =1
fffffff0085e10cc: cmp	w8, #3                          ; =3
fffffff0085e10d0: b.lo	#1472	 ; -> 0xfffffff0085e1690 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x6dc
fffffff0085e10d4: mov	w0, #116
fffffff0085e10d8: mov	w1, #4
fffffff0085e10dc: bl	#743328	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e10e0: cbz	w0, #1040	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e10e4: stur	x27, [x29, #-128]
fffffff0085e10e8: mov	w0, #116
fffffff0085e10ec: bl	#743384	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e10f0: mov	x22, x0
fffffff0085e10f4: bl	#1227608	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e10f8: mov	x27, x0
fffffff0085e10fc: mov	w0, #4
fffffff0085e1100: bl	#743420	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1104: cbz	w22, #2080	 ; -> 0xfffffff0085e1924 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x970
fffffff0085e1108: ldur	x8, [x29, #-112]
fffffff0085e110c: str	x8, [sp, #104]
fffffff0085e1110: ldur	x9, [x29, #-96]
fffffff0085e1114: mov	w8, #1
fffffff0085e1118: stp	x8, x9, [sp, #88]
fffffff0085e111c: ldur	x8, [x29, #-104]
fffffff0085e1120: str	x8, [sp, #80]
fffffff0085e1124: ldur	x8, [x29, #-120]
fffffff0085e1128: stp	x25, x8, [sp, #64]
fffffff0085e112c: stp	x23, x24, [sp, #48]
fffffff0085e1130: adrp	x8, #-19865600
fffffff0085e1134: add	x8, x8, #2462                   ; =2462
fffffff0085e1138: mov	w9, #1938
fffffff0085e113c: stp	x9, x8, [sp, #32]
fffffff0085e1140: adrp	x8, #-19865600
fffffff0085e1144: add	x8, x8, #2168                   ; =2168
fffffff0085e1148: stp	x0, x8, [sp, #16]
fffffff0085e114c: mov	w8, #116
fffffff0085e1150: adrp	x0, #-19865600
fffffff0085e1154: add	x0, x0, #2248                   ; =2248
fffffff0085e1158: stp	x27, x8, [sp]
fffffff0085e115c: bl	#1421196	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e1160: b	#2096	 ; -> 0xfffffff0085e1990 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x9dc
fffffff0085e1164: mov	w0, #116
fffffff0085e1168: mov	w1, #4
fffffff0085e116c: bl	#743184	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1170: cbz	w0, #896	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e1174: mov	x28, x27
fffffff0085e1178: mov	w0, #116
fffffff0085e117c: bl	#743240	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1180: mov	x22, x0
fffffff0085e1184: bl	#1227464	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1188: mov	x27, x0
fffffff0085e118c: mov	w0, #4
fffffff0085e1190: bl	#743276	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1194: cbz	w22, #504	 ; -> 0xfffffff0085e138c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x3d8
fffffff0085e1198: ldur	x8, [x29, #-112]
fffffff0085e119c: str	x8, [sp, #104]
fffffff0085e11a0: ldur	x8, [x29, #-96]
fffffff0085e11a4: stp	x28, x8, [sp, #88]
fffffff0085e11a8: ldur	x8, [x29, #-104]
fffffff0085e11ac: str	x8, [sp, #80]
fffffff0085e11b0: ldur	x8, [x29, #-120]
fffffff0085e11b4: stp	x25, x8, [sp, #64]
fffffff0085e11b8: stp	x23, x24, [sp, #48]
fffffff0085e11bc: adrp	x8, #-19865600
fffffff0085e11c0: add	x8, x8, #2319                   ; =2319
fffffff0085e11c4: mov	w9, #1926
fffffff0085e11c8: b	#408	 ; -> 0xfffffff0085e1360 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x3ac
fffffff0085e11cc: ldur	x8, [x29, #-112]
fffffff0085e11d0: str	x8, [sp, #120]
fffffff0085e11d4: ldur	x8, [x29, #-96]
fffffff0085e11d8: stp	x28, x8, [sp, #104]
fffffff0085e11dc: mov	x27, x28
fffffff0085e11e0: ldur	x8, [x29, #-104]
fffffff0085e11e4: str	x8, [sp, #96]
fffffff0085e11e8: ldur	x8, [x29, #-120]
fffffff0085e11ec: stp	x25, x8, [sp, #80]
fffffff0085e11f0: stp	x23, x24, [sp, #64]
fffffff0085e11f4: stp	x21, x26, [sp, #48]
fffffff0085e11f8: stp	x19, x20, [sp, #32]
fffffff0085e11fc: adrp	x8, #-19865600
fffffff0085e1200: add	x8, x8, #2168                   ; =2168
fffffff0085e1204: stp	x0, x8, [sp, #16]
fffffff0085e1208: mov	w8, #116
fffffff0085e120c: adrp	x3, #-19566592
fffffff0085e1210: add	x3, x3, #1857                   ; =1857
fffffff0085e1214: stp	x22, x8, [sp]
fffffff0085e1218: adrp	x0, #-20275200
fffffff0085e121c: add	x0, x0, #2064                   ; =2064
fffffff0085e1220: adrp	x1, #-8060928
fffffff0085e1224: ldr	x1, [x1, #1024]
fffffff0085e1228: mov	w2, #0
fffffff0085e122c: bl	#1420764	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1230: cbnz	x19, #-408	 ; -> 0xfffffff0085e1098 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xe4
fffffff0085e1234: mov	w0, #116
fffffff0085e1238: mov	w1, #4
fffffff0085e123c: bl	#742976	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1240: cbz	w0, #688	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e1244: mov	x28, x27
fffffff0085e1248: mov	w0, #116
fffffff0085e124c: bl	#743032	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1250: mov	x27, x0
fffffff0085e1254: bl	#1227256	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1258: mov	x22, x0
fffffff0085e125c: mov	w0, #4
fffffff0085e1260: bl	#743068	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1264: cbz	w27, #64	 ; -> 0xfffffff0085e12a4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x2f0
fffffff0085e1268: stp	x21, x26, [sp, #64]
fffffff0085e126c: stp	x19, x20, [sp, #48]
fffffff0085e1270: adrp	x8, #-19865600
fffffff0085e1274: add	x8, x8, #2184                   ; =2184
fffffff0085e1278: mov	w9, #1921
fffffff0085e127c: stp	x9, x8, [sp, #32]
fffffff0085e1280: adrp	x8, #-19865600
fffffff0085e1284: add	x8, x8, #2168                   ; =2168
fffffff0085e1288: stp	x0, x8, [sp, #16]
fffffff0085e128c: mov	w8, #116
fffffff0085e1290: adrp	x0, #-19906560
fffffff0085e1294: add	x0, x0, #1917                   ; =1917
fffffff0085e1298: stp	x22, x8, [sp]
fffffff0085e129c: bl	#1420876	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e12a0: b	#80	 ; -> 0xfffffff0085e12f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x33c
fffffff0085e12a4: stp	x21, x26, [sp, #64]
fffffff0085e12a8: stp	x19, x20, [sp, #48]
fffffff0085e12ac: adrp	x8, #-19865600
fffffff0085e12b0: add	x8, x8, #2184                   ; =2184
fffffff0085e12b4: mov	w9, #1921
fffffff0085e12b8: stp	x9, x8, [sp, #32]
fffffff0085e12bc: adrp	x8, #-19865600
fffffff0085e12c0: add	x8, x8, #2168                   ; =2168
fffffff0085e12c4: stp	x0, x8, [sp, #16]
fffffff0085e12c8: mov	w8, #116
fffffff0085e12cc: stp	x22, x8, [sp]
fffffff0085e12d0: adrp	x0, #-20275200
fffffff0085e12d4: add	x0, x0, #2064                   ; =2064
fffffff0085e12d8: adrp	x1, #-8060928
fffffff0085e12dc: ldr	x1, [x1, #1024]
fffffff0085e12e0: adrp	x3, #-19566592
fffffff0085e12e4: add	x3, x3, #1920                   ; =1920
fffffff0085e12e8: mov	w2, #0
fffffff0085e12ec: bl	#1420572	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e12f0: mov	w22, #-1001
fffffff0085e12f4: mov	x27, x28
fffffff0085e12f8: b	#508	 ; -> 0xfffffff0085e14f4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x540
fffffff0085e12fc: mov	w0, #116
fffffff0085e1300: mov	w1, #4
fffffff0085e1304: bl	#742776	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1308: cbz	w0, #488	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e130c: mov	x28, x27
fffffff0085e1310: mov	w0, #116
fffffff0085e1314: bl	#742832	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1318: mov	x22, x0
fffffff0085e131c: bl	#1227056	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1320: mov	x27, x0
fffffff0085e1324: mov	w0, #4
fffffff0085e1328: bl	#742868	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e132c: cbz	w22, #344	 ; -> 0xfffffff0085e1484 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x4d0
fffffff0085e1330: ldur	x8, [x29, #-112]
fffffff0085e1334: str	x8, [sp, #104]
fffffff0085e1338: ldur	x8, [x29, #-96]
fffffff0085e133c: stp	x28, x8, [sp, #88]
fffffff0085e1340: ldur	x8, [x29, #-104]
fffffff0085e1344: str	x8, [sp, #80]
fffffff0085e1348: ldur	x8, [x29, #-120]
fffffff0085e134c: stp	x25, x8, [sp, #64]
fffffff0085e1350: stp	x23, x24, [sp, #48]
fffffff0085e1354: adrp	x8, #-19865600
fffffff0085e1358: add	x8, x8, #2405                   ; =2405
fffffff0085e135c: mov	w9, #1931
fffffff0085e1360: stp	x9, x8, [sp, #32]
fffffff0085e1364: adrp	x8, #-19865600
fffffff0085e1368: add	x8, x8, #2168                   ; =2168
fffffff0085e136c: stp	x0, x8, [sp, #16]
fffffff0085e1370: mov	w8, #116
fffffff0085e1374: adrp	x0, #-19865600
fffffff0085e1378: add	x0, x0, #2248                   ; =2248
fffffff0085e137c: stp	x27, x8, [sp]
fffffff0085e1380: mov	x27, x28
fffffff0085e1384: bl	#1420644	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e1388: b	#360	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e138c: ldur	x8, [x29, #-112]
fffffff0085e1390: str	x8, [sp, #104]
fffffff0085e1394: ldur	x8, [x29, #-96]
fffffff0085e1398: stp	x28, x8, [sp, #88]
fffffff0085e139c: ldur	x8, [x29, #-104]
fffffff0085e13a0: str	x8, [sp, #80]
fffffff0085e13a4: ldur	x8, [x29, #-120]
fffffff0085e13a8: stp	x25, x8, [sp, #64]
fffffff0085e13ac: stp	x23, x24, [sp, #48]
fffffff0085e13b0: adrp	x8, #-19865600
fffffff0085e13b4: add	x8, x8, #2319                   ; =2319
fffffff0085e13b8: mov	w9, #1926
fffffff0085e13bc: stp	x9, x8, [sp, #32]
fffffff0085e13c0: adrp	x8, #-19865600
fffffff0085e13c4: add	x8, x8, #2168                   ; =2168
fffffff0085e13c8: stp	x0, x8, [sp, #16]
fffffff0085e13cc: mov	w8, #116
fffffff0085e13d0: adrp	x3, #-19566592
fffffff0085e13d4: add	x3, x3, #1976                   ; =1976
fffffff0085e13d8: stp	x27, x8, [sp]
fffffff0085e13dc: mov	x27, x28
fffffff0085e13e0: adrp	x0, #-20275200
fffffff0085e13e4: add	x0, x0, #2064                   ; =2064
fffffff0085e13e8: adrp	x1, #-8060928
fffffff0085e13ec: ldr	x1, [x1, #1024]
fffffff0085e13f0: mov	w2, #0
fffffff0085e13f4: bl	#1420308	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e13f8: b	#248	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e13fc: and	w8, w27, #0x6
fffffff0085e1400: cmp	w8, #4                          ; =4
fffffff0085e1404: ldur	x22, [x29, #-112]
fffffff0085e1408: b.eq	#12	 ; -> 0xfffffff0085e1414 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x460
fffffff0085e140c: cmp	w8, #2                          ; =2
fffffff0085e1410: b.ne	#532	 ; -> 0xfffffff0085e1624 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x670
fffffff0085e1414: cmp	w22, #2                         ; =2
fffffff0085e1418: b.eq	#632	 ; -> 0xfffffff0085e1690 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x6dc
fffffff0085e141c: mov	w0, #116
fffffff0085e1420: mov	w1, #4
fffffff0085e1424: bl	#742488	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1428: cbz	w0, #200	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e142c: mov	x28, x27
fffffff0085e1430: mov	w0, #116
fffffff0085e1434: bl	#742544	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1438: mov	x22, x0
fffffff0085e143c: bl	#1226768	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1440: mov	x27, x0
fffffff0085e1444: mov	w0, #4
fffffff0085e1448: bl	#742580	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e144c: cbz	w22, #1624	 ; -> 0xfffffff0085e1aa4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xaf0
fffffff0085e1450: ldur	x8, [x29, #-112]
fffffff0085e1454: str	x8, [sp, #104]
fffffff0085e1458: ldur	x8, [x29, #-96]
fffffff0085e145c: stp	x28, x8, [sp, #88]
fffffff0085e1460: ldur	x8, [x29, #-104]
fffffff0085e1464: str	x8, [sp, #80]
fffffff0085e1468: ldur	x8, [x29, #-120]
fffffff0085e146c: stp	x25, x8, [sp, #64]
fffffff0085e1470: stp	x23, x24, [sp, #48]
fffffff0085e1474: adrp	x8, #-19865600
fffffff0085e1478: add	x8, x8, #2518                   ; =2518
fffffff0085e147c: mov	w9, #1946
fffffff0085e1480: b	#-288	 ; -> 0xfffffff0085e1360 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x3ac
fffffff0085e1484: ldur	x8, [x29, #-112]
fffffff0085e1488: str	x8, [sp, #104]
fffffff0085e148c: ldur	x8, [x29, #-96]
fffffff0085e1490: stp	x28, x8, [sp, #88]
fffffff0085e1494: ldur	x8, [x29, #-104]
fffffff0085e1498: str	x8, [sp, #80]
fffffff0085e149c: ldur	x8, [x29, #-120]
fffffff0085e14a0: stp	x25, x8, [sp, #64]
fffffff0085e14a4: stp	x23, x24, [sp, #48]
fffffff0085e14a8: adrp	x8, #-19865600
fffffff0085e14ac: add	x8, x8, #2405                   ; =2405
fffffff0085e14b0: mov	w9, #1931
fffffff0085e14b4: stp	x9, x8, [sp, #32]
fffffff0085e14b8: adrp	x8, #-19865600
fffffff0085e14bc: add	x8, x8, #2168                   ; =2168
fffffff0085e14c0: stp	x0, x8, [sp, #16]
fffffff0085e14c4: mov	w8, #116
fffffff0085e14c8: adrp	x3, #-19566592
fffffff0085e14cc: add	x3, x3, #2046                   ; =2046
fffffff0085e14d0: stp	x27, x8, [sp]
fffffff0085e14d4: mov	x27, x28
fffffff0085e14d8: adrp	x0, #-20275200
fffffff0085e14dc: add	x0, x0, #2064                   ; =2064
fffffff0085e14e0: adrp	x1, #-8060928
fffffff0085e14e4: ldr	x1, [x1, #1024]
fffffff0085e14e8: mov	w2, #0
fffffff0085e14ec: bl	#1420060	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e14f0: mov	w22, #-1001
fffffff0085e14f4: mov	w0, #116
fffffff0085e14f8: mov	w1, #6
fffffff0085e14fc: bl	#742272	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1500: cbz	w0, #256	 ; -> 0xfffffff0085e1600 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x64c
fffffff0085e1504: stur	x19, [x29, #-128]
fffffff0085e1508: mov	x19, x20
fffffff0085e150c: mov	x20, x21
fffffff0085e1510: ldur	x28, [x29, #-120]
fffffff0085e1514: mov	x21, x26
fffffff0085e1518: mov	w0, #116
fffffff0085e151c: bl	#742312	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1520: mov	x26, x0
fffffff0085e1524: bl	#1226536	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1528: str	x0, [sp, #136]
fffffff0085e152c: mov	w0, #6
fffffff0085e1530: bl	#742348	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1534: cbz	w26, #96	 ; -> 0xfffffff0085e1594 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x5e0
fffffff0085e1538: str	x22, [sp, #128]
fffffff0085e153c: ldur	x8, [x29, #-112]
fffffff0085e1540: str	x8, [sp, #120]
fffffff0085e1544: ldur	x8, [x29, #-96]
fffffff0085e1548: stp	x27, x8, [sp, #104]
fffffff0085e154c: ldur	x8, [x29, #-104]
fffffff0085e1550: stp	x28, x8, [sp, #88]
fffffff0085e1554: stp	x24, x25, [sp, #72]
fffffff0085e1558: stp	x21, x23, [sp, #56]
fffffff0085e155c: stp	x19, x20, [sp, #40]
fffffff0085e1560: ldur	x9, [x29, #-128]
fffffff0085e1564: adrp	x8, #-19865600
fffffff0085e1568: add	x8, x8, #2168                   ; =2168
fffffff0085e156c: stp	x8, x9, [sp, #24]
fffffff0085e1570: str	x0, [sp, #16]
fffffff0085e1574: mov	w8, #116
fffffff0085e1578: adrp	x0, #-19865600
fffffff0085e157c: add	x0, x0, #3579                   ; =3579
fffffff0085e1580: str	x8, [sp, #8]
fffffff0085e1584: ldr	x8, [sp, #136]
fffffff0085e1588: str	x8, [sp]
fffffff0085e158c: bl	#1420124	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e1590: b	#112	 ; -> 0xfffffff0085e1600 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x64c
fffffff0085e1594: mov	x8, x22
fffffff0085e1598: str	x8, [sp, #128]
fffffff0085e159c: ldur	x8, [x29, #-112]
fffffff0085e15a0: str	x8, [sp, #120]
fffffff0085e15a4: ldur	x8, [x29, #-96]
fffffff0085e15a8: stp	x27, x8, [sp, #104]
fffffff0085e15ac: ldur	x8, [x29, #-104]
fffffff0085e15b0: stp	x28, x8, [sp, #88]
fffffff0085e15b4: stp	x24, x25, [sp, #72]
fffffff0085e15b8: stp	x21, x23, [sp, #56]
fffffff0085e15bc: stp	x19, x20, [sp, #40]
fffffff0085e15c0: ldur	x9, [x29, #-128]
fffffff0085e15c4: adrp	x8, #-19865600
fffffff0085e15c8: add	x8, x8, #2168                   ; =2168
fffffff0085e15cc: stp	x8, x9, [sp, #24]
fffffff0085e15d0: mov	w8, #116
fffffff0085e15d4: adrp	x3, #-19566592
fffffff0085e15d8: add	x3, x3, #3104                   ; =3104
fffffff0085e15dc: stp	x8, x0, [sp, #8]
fffffff0085e15e0: ldr	x8, [sp, #136]
fffffff0085e15e4: str	x8, [sp]
fffffff0085e15e8: adrp	x0, #-20275200
fffffff0085e15ec: add	x0, x0, #2064                   ; =2064
fffffff0085e15f0: adrp	x1, #-8060928
fffffff0085e15f4: ldr	x1, [x1, #1024]
fffffff0085e15f8: mov	w2, #0
fffffff0085e15fc: bl	#1419788	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1600: mov	x0, x22
fffffff0085e1604: ldp	x29, x30, [sp, #272]
fffffff0085e1608: ldp	x20, x19, [sp, #256]
fffffff0085e160c: ldp	x22, x21, [sp, #240]
fffffff0085e1610: ldp	x24, x23, [sp, #224]
fffffff0085e1614: ldp	x26, x25, [sp, #208]
fffffff0085e1618: ldp	x28, x27, [sp, #192]
fffffff0085e161c: add	sp, sp, #288                    ; =288
fffffff0085e1620: retab
fffffff0085e1624: cbz	w22, #108	 ; -> 0xfffffff0085e1690 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x6dc
fffffff0085e1628: mov	w0, #116
fffffff0085e162c: mov	w1, #4
fffffff0085e1630: bl	#741964	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1634: cbz	w0, #-324	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e1638: mov	x28, x27
fffffff0085e163c: mov	w0, #116
fffffff0085e1640: bl	#742020	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1644: mov	x22, x0
fffffff0085e1648: bl	#1226244	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e164c: mov	x27, x0
fffffff0085e1650: mov	w0, #4
fffffff0085e1654: bl	#742056	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1658: cbz	w22, #1360	 ; -> 0xfffffff0085e1ba8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xbf4
fffffff0085e165c: ldur	x8, [x29, #-112]
fffffff0085e1660: str	x8, [sp, #104]
fffffff0085e1664: ldur	x8, [x29, #-96]
fffffff0085e1668: stp	x28, x8, [sp, #88]
fffffff0085e166c: ldur	x8, [x29, #-104]
fffffff0085e1670: str	x8, [sp, #80]
fffffff0085e1674: ldur	x8, [x29, #-120]
fffffff0085e1678: stp	x25, x8, [sp, #64]
fffffff0085e167c: stp	x23, x24, [sp, #48]
fffffff0085e1680: adrp	x8, #-19865600
fffffff0085e1684: add	x8, x8, #2546                   ; =2546
fffffff0085e1688: mov	w9, #1953
fffffff0085e168c: b	#-812	 ; -> 0xfffffff0085e1360 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x3ac
fffffff0085e1690: mov	x0, x19
fffffff0085e1694: mov	w1, #18376
fffffff0085e1698: movk	w1, #1, lsl #16
fffffff0085e169c: bl	#1419692	 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
fffffff0085e16a0: mov	x0, x19
fffffff0085e16a4: bl	#-426664	 ; -> 0xfffffff0085793fc _AVE_ComposePosStr+0x88
fffffff0085e16a8: add	x0, x19, #640                   ; =640
fffffff0085e16ac: bl	#-426636	 ; -> 0xfffffff008579420 _AVE_ComposePosStr+0xac
fffffff0085e16b0: add	x0, x19, #672                   ; =672
fffffff0085e16b4: bl	#-426644	 ; -> 0xfffffff008579420 _AVE_ComposePosStr+0xac
fffffff0085e16b8: stp	x20, x21, [x19, #24]
fffffff0085e16bc: stp	x26, x23, [x19, #40]
fffffff0085e16c0: stp	x24, x25, [x19, #56]
fffffff0085e16c4: ldur	x8, [x29, #-120]
fffffff0085e16c8: str	x8, [x19, #80]
fffffff0085e16cc: ldp	x8, x1, [x29, #-104]
fffffff0085e16d0: str	x8, [x19, #96]
fffffff0085e16d4: str	w27, [x19, #616]
fffffff0085e16d8: str	w22, [x19, #624]
fffffff0085e16dc: mov	w8, #1
fffffff0085e16e0: strb	w8, [x19, #1521]
fffffff0085e16e4: add	x0, x19, #1600                  ; =1600
fffffff0085e16e8: mov	w2, #1560
fffffff0085e16ec: bl	#1419708	 ; -> 0xfffffff00873c0a8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x700
fffffff0085e16f0: cmp	w27, #2                         ; =2
fffffff0085e16f4: b.le	#44	 ; -> 0xfffffff0085e1720 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x76c
fffffff0085e16f8: cmp	w27, #3                         ; =3
fffffff0085e16fc: b.eq	#68	 ; -> 0xfffffff0085e1740 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x78c
fffffff0085e1700: cmp	w27, #4                         ; =4
fffffff0085e1704: b.eq	#76	 ; -> 0xfffffff0085e1750 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x79c
fffffff0085e1708: cmp	w27, #5                         ; =5
fffffff0085e170c: b.ne	#80	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1710: add	x0, x19, #3160                  ; =3160
fffffff0085e1714: ldur	x1, [x29, #-104]
fffffff0085e1718: bl	#82972	 ; -> 0xfffffff0085f5b34 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x9cc
fffffff0085e171c: b	#64	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1720: cmp	w27, #1                         ; =1
fffffff0085e1724: b.eq	#468	 ; -> 0xfffffff0085e18f8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x944
fffffff0085e1728: cmp	w27, #2                         ; =2
fffffff0085e172c: b.ne	#48	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1730: add	x0, x19, #3160                  ; =3160
fffffff0085e1734: ldur	x1, [x29, #-104]
fffffff0085e1738: bl	#1285452	 ; -> 0xfffffff00871b484 __Z20AVE_ComposeStr_EUMapP12_S_AVE_EUMapPci+0x12c
fffffff0085e173c: b	#32	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1740: add	x0, x19, #3160                  ; =3160
fffffff0085e1744: ldur	x1, [x29, #-104]
fffffff0085e1748: bl	#-449732	 ; -> 0xfffffff008573a84 __ZN13AVE_AVC_Slice8GenerateEPK10_S_AVC_SPSPK10_S_AVC_PPSPhiPi+0x3e8
fffffff0085e174c: b	#16	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1750: add	x0, x19, #3160                  ; =3160
fffffff0085e1754: ldur	x1, [x29, #-104]
fffffff0085e1758: bl	#-471720	 ; -> 0xfffffff00856e4b0 __ZN11AVE_DPBElem12ReleaseEntryEP20_S_AVE_DPBElem_Entry+0x3d8
fffffff0085e175c: adrp	x0, #-8085504
fffffff0085e1760: add	x0, x0, #1072                   ; =1072
fffffff0085e1764: bl	#1417956	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e1768: bl	#369124	 ; -> 0xfffffff00863b94c __ZN9AVE_FwImg5PrintEjiPKci+0x2a0
fffffff0085e176c: str	x0, [x19, #1528]
fffffff0085e1770: cbz	x0, #136	 ; -> 0xfffffff0085e17f8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x844
fffffff0085e1774: ldur	x1, [x29, #-104]
fffffff0085e1778: mov	w2, #60
fffffff0085e177c: mov	w3, #0
fffffff0085e1780: mov	w4, #0
fffffff0085e1784: bl	#369716	 ; -> 0xfffffff00863bbb8 __ZN7AVE_FPS4InitEyiii
fffffff0085e1788: cbz	w0, #220	 ; -> 0xfffffff0085e1864 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x8b0
fffffff0085e178c: stur	x0, [x29, #-128]
fffffff0085e1790: mov	w0, #116
fffffff0085e1794: mov	w1, #4
fffffff0085e1798: bl	#741604	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e179c: cbz	w0, #2900	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e17a0: mov	w0, #116
fffffff0085e17a4: bl	#741664	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e17a8: mov	x22, x0
fffffff0085e17ac: bl	#1225888	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e17b0: mov	x28, x0
fffffff0085e17b4: mov	w0, #4
fffffff0085e17b8: bl	#741700	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e17bc: cbz	w22, #480	 ; -> 0xfffffff0085e199c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x9e8
fffffff0085e17c0: adrp	x8, #-19959808
fffffff0085e17c4: add	x8, x8, #2322                   ; =2322
fffffff0085e17c8: mov	w9, #2022
fffffff0085e17cc: stp	x8, x19, [sp, #40]
fffffff0085e17d0: adrp	x8, #-19865600
fffffff0085e17d4: add	x8, x8, #2168                   ; =2168
fffffff0085e17d8: stp	x8, x9, [sp, #24]
fffffff0085e17dc: str	x0, [sp, #16]
fffffff0085e17e0: mov	w8, #116
fffffff0085e17e4: adrp	x0, #-19865600
fffffff0085e17e8: add	x0, x0, #2660                   ; =2660
fffffff0085e17ec: stp	x28, x8, [sp]
fffffff0085e17f0: bl	#1419512	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e17f4: b	#2812	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e17f8: mov	w0, #116
fffffff0085e17fc: mov	w1, #4
fffffff0085e1800: bl	#741500	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1804: cbz	w0, #2788	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e1808: mov	x28, x27
fffffff0085e180c: mov	w0, #116
fffffff0085e1810: bl	#741556	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1814: mov	x27, x0
fffffff0085e1818: bl	#1225780	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e181c: mov	x22, x0
fffffff0085e1820: mov	w0, #4
fffffff0085e1824: bl	#741592	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1828: cbz	w27, #448	 ; -> 0xfffffff0085e19e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa34
fffffff0085e182c: adrp	x8, #-19865600
fffffff0085e1830: add	x8, x8, #2630                   ; =2630
fffffff0085e1834: mov	w9, #2018
fffffff0085e1838: stp	x8, x19, [sp, #40]
fffffff0085e183c: adrp	x8, #-19865600
fffffff0085e1840: add	x8, x8, #2168                   ; =2168
fffffff0085e1844: stp	x8, x9, [sp, #24]
fffffff0085e1848: str	x0, [sp, #16]
fffffff0085e184c: mov	w8, #116
fffffff0085e1850: adrp	x0, #-19865600
fffffff0085e1854: add	x0, x0, #2574                   ; =2574
fffffff0085e1858: stp	x22, x8, [sp]
fffffff0085e185c: bl	#1419404	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e1860: b	#464	 ; -> 0xfffffff0085e1a30 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa7c
fffffff0085e1864: adrp	x0, #-8085504
fffffff0085e1868: add	x0, x0, #1072                   ; =1072
fffffff0085e186c: bl	#1417692	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e1870: bl	#368860	 ; -> 0xfffffff00863b94c __ZN9AVE_FwImg5PrintEjiPKci+0x2a0
fffffff0085e1874: str	x0, [x19, #1536]
fffffff0085e1878: cbz	x0, #456	 ; -> 0xfffffff0085e1a40 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa8c
fffffff0085e187c: ldur	x1, [x29, #-104]
fffffff0085e1880: mov	w2, #60
fffffff0085e1884: mov	w3, #0
fffffff0085e1888: mov	w4, #0
fffffff0085e188c: bl	#369452	 ; -> 0xfffffff00863bbb8 __ZN7AVE_FPS4InitEyiii
fffffff0085e1890: cbz	w0, #644	 ; -> 0xfffffff0085e1b14 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xb60
fffffff0085e1894: stur	x0, [x29, #-128]
fffffff0085e1898: mov	w0, #116
fffffff0085e189c: mov	w1, #4
fffffff0085e18a0: bl	#741340	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e18a4: cbz	w0, #2636	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e18a8: mov	w0, #116
fffffff0085e18ac: bl	#741400	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e18b0: mov	x22, x0
fffffff0085e18b4: bl	#1225624	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e18b8: mov	x28, x0
fffffff0085e18bc: mov	w0, #4
fffffff0085e18c0: bl	#741436	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e18c4: cbz	w22, #884	 ; -> 0xfffffff0085e1c38 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xc84
fffffff0085e18c8: adrp	x8, #-19959808
fffffff0085e18cc: add	x8, x8, #2322                   ; =2322
fffffff0085e18d0: mov	w9, #2030
fffffff0085e18d4: stp	x8, x19, [sp, #40]
fffffff0085e18d8: adrp	x8, #-19865600
fffffff0085e18dc: add	x8, x8, #2168                   ; =2168
fffffff0085e18e0: stp	x8, x9, [sp, #24]
fffffff0085e18e4: str	x0, [sp, #16]
fffffff0085e18e8: mov	w8, #116
fffffff0085e18ec: adrp	x0, #-19865600
fffffff0085e18f0: add	x0, x0, #2803                   ; =2803
fffffff0085e18f4: b	#-264	 ; -> 0xfffffff0085e17ec __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x838
fffffff0085e18f8: ldur	x8, [x29, #-112]
fffffff0085e18fc: cmp	w8, #3                          ; =3
fffffff0085e1900: b.eq	#808	 ; -> 0xfffffff0085e1c28 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xc74
fffffff0085e1904: cmp	w8, #2                          ; =2
fffffff0085e1908: b.eq	#784	 ; -> 0xfffffff0085e1c18 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xc64
fffffff0085e190c: cmp	w8, #1                          ; =1
fffffff0085e1910: b.ne	#-436	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1914: add	x0, x19, #3160                  ; =3160
fffffff0085e1918: ldur	x1, [x29, #-104]
fffffff0085e191c: bl	#227220	 ; -> 0xfffffff0086190b0 __Z17AVE_PrintDPMStatsP15_S_AVE_DPMStatsjiPKci+0x93c
fffffff0085e1920: b	#-452	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1924: ldur	x8, [x29, #-112]
fffffff0085e1928: str	x8, [sp, #104]
fffffff0085e192c: ldur	x9, [x29, #-96]
fffffff0085e1930: mov	w8, #1
fffffff0085e1934: stp	x8, x9, [sp, #88]
fffffff0085e1938: ldur	x8, [x29, #-104]
fffffff0085e193c: str	x8, [sp, #80]
fffffff0085e1940: ldur	x8, [x29, #-120]
fffffff0085e1944: stp	x25, x8, [sp, #64]
fffffff0085e1948: stp	x23, x24, [sp, #48]
fffffff0085e194c: adrp	x8, #-19865600
fffffff0085e1950: add	x8, x8, #2462                   ; =2462
fffffff0085e1954: mov	w9, #1938
fffffff0085e1958: stp	x9, x8, [sp, #32]
fffffff0085e195c: adrp	x8, #-19865600
fffffff0085e1960: add	x8, x8, #2168                   ; =2168
fffffff0085e1964: stp	x0, x8, [sp, #16]
fffffff0085e1968: mov	w8, #116
fffffff0085e196c: adrp	x3, #-19566592
fffffff0085e1970: add	x3, x3, #2116                   ; =2116
fffffff0085e1974: stp	x27, x8, [sp]
fffffff0085e1978: adrp	x0, #-20275200
fffffff0085e197c: add	x0, x0, #2064                   ; =2064
fffffff0085e1980: adrp	x1, #-8060928
fffffff0085e1984: ldr	x1, [x1, #1024]
fffffff0085e1988: mov	w2, #0
fffffff0085e198c: bl	#1418876	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1990: mov	w22, #-1001
fffffff0085e1994: ldur	x27, [x29, #-128]
fffffff0085e1998: b	#-1188	 ; -> 0xfffffff0085e14f4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x540
fffffff0085e199c: adrp	x8, #-19959808
fffffff0085e19a0: add	x8, x8, #2322                   ; =2322
fffffff0085e19a4: mov	w9, #2022
fffffff0085e19a8: stp	x8, x19, [sp, #40]
fffffff0085e19ac: adrp	x8, #-19865600
fffffff0085e19b0: add	x8, x8, #2168                   ; =2168
fffffff0085e19b4: stp	x8, x9, [sp, #24]
fffffff0085e19b8: mov	w8, #116
fffffff0085e19bc: stp	x8, x0, [sp, #8]
fffffff0085e19c0: str	x28, [sp]
fffffff0085e19c4: adrp	x0, #-20275200
fffffff0085e19c8: add	x0, x0, #2064                   ; =2064
fffffff0085e19cc: adrp	x1, #-8060928
fffffff0085e19d0: ldr	x1, [x1, #1024]
fffffff0085e19d4: adrp	x3, #-19566592
fffffff0085e19d8: add	x3, x3, #2381                   ; =2381
fffffff0085e19dc: mov	w2, #0
fffffff0085e19e0: bl	#1418792	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e19e4: b	#2316	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e19e8: adrp	x8, #-19865600
fffffff0085e19ec: add	x8, x8, #2630                   ; =2630
fffffff0085e19f0: mov	w9, #2018
fffffff0085e19f4: stp	x8, x19, [sp, #40]
fffffff0085e19f8: adrp	x8, #-19865600
fffffff0085e19fc: add	x8, x8, #2168                   ; =2168
fffffff0085e1a00: stp	x8, x9, [sp, #24]
fffffff0085e1a04: mov	w8, #116
fffffff0085e1a08: stp	x8, x0, [sp, #8]
fffffff0085e1a0c: str	x22, [sp]
fffffff0085e1a10: adrp	x0, #-20275200
fffffff0085e1a14: add	x0, x0, #2064                   ; =2064
fffffff0085e1a18: adrp	x1, #-8060928
fffffff0085e1a1c: ldr	x1, [x1, #1024]
fffffff0085e1a20: adrp	x3, #-19566592
fffffff0085e1a24: add	x3, x3, #2326                   ; =2326
fffffff0085e1a28: mov	w2, #0
fffffff0085e1a2c: bl	#1418716	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1a30: mov	w8, #-1003
fffffff0085e1a34: stur	x8, [x29, #-128]
fffffff0085e1a38: mov	x27, x28
fffffff0085e1a3c: b	#2228	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1a40: mov	w0, #116
fffffff0085e1a44: mov	w1, #4
fffffff0085e1a48: bl	#740916	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1a4c: cbz	w0, #2204	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e1a50: mov	x28, x27
fffffff0085e1a54: mov	w0, #116
fffffff0085e1a58: bl	#740972	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1a5c: mov	x27, x0
fffffff0085e1a60: bl	#1225196	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1a64: mov	x22, x0
fffffff0085e1a68: mov	w0, #4
fffffff0085e1a6c: bl	#741008	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1a70: cbz	w27, #532	 ; -> 0xfffffff0085e1c84 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xcd0
fffffff0085e1a74: adrp	x8, #-19865600
fffffff0085e1a78: add	x8, x8, #2775                   ; =2775
fffffff0085e1a7c: mov	w9, #2026
fffffff0085e1a80: stp	x8, x19, [sp, #40]
fffffff0085e1a84: adrp	x8, #-19865600
fffffff0085e1a88: add	x8, x8, #2168                   ; =2168
fffffff0085e1a8c: stp	x8, x9, [sp, #24]
fffffff0085e1a90: str	x0, [sp, #16]
fffffff0085e1a94: mov	w8, #116
fffffff0085e1a98: adrp	x0, #-19865600
fffffff0085e1a9c: add	x0, x0, #2720                   ; =2720
fffffff0085e1aa0: b	#-584	 ; -> 0xfffffff0085e1858 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x8a4
fffffff0085e1aa4: ldur	x8, [x29, #-112]
fffffff0085e1aa8: str	x8, [sp, #104]
fffffff0085e1aac: ldur	x8, [x29, #-96]
fffffff0085e1ab0: stp	x28, x8, [sp, #88]
fffffff0085e1ab4: ldur	x8, [x29, #-104]
fffffff0085e1ab8: str	x8, [sp, #80]
fffffff0085e1abc: ldur	x8, [x29, #-120]
fffffff0085e1ac0: stp	x25, x8, [sp, #64]
fffffff0085e1ac4: stp	x23, x24, [sp, #48]
fffffff0085e1ac8: adrp	x8, #-19865600
fffffff0085e1acc: add	x8, x8, #2518                   ; =2518
fffffff0085e1ad0: mov	w9, #1946
fffffff0085e1ad4: stp	x9, x8, [sp, #32]
fffffff0085e1ad8: adrp	x8, #-19865600
fffffff0085e1adc: add	x8, x8, #2168                   ; =2168
fffffff0085e1ae0: stp	x0, x8, [sp, #16]
fffffff0085e1ae4: mov	w8, #116
fffffff0085e1ae8: adrp	x3, #-19566592
fffffff0085e1aec: add	x3, x3, #2186                   ; =2186
fffffff0085e1af0: stp	x27, x8, [sp]
fffffff0085e1af4: mov	x27, x28
fffffff0085e1af8: adrp	x0, #-20275200
fffffff0085e1afc: add	x0, x0, #2064                   ; =2064
fffffff0085e1b00: adrp	x1, #-8060928
fffffff0085e1b04: ldr	x1, [x1, #1024]
fffffff0085e1b08: mov	w2, #0
fffffff0085e1b0c: bl	#1418492	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1b10: b	#-1568	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e1b14: adrp	x0, #-8085504
fffffff0085e1b18: add	x0, x0, #1072                   ; =1072
fffffff0085e1b1c: bl	#1417004	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e1b20: bl	#368172	 ; -> 0xfffffff00863b94c __ZN9AVE_FwImg5PrintEjiPKci+0x2a0
fffffff0085e1b24: str	x0, [x19, #1544]
fffffff0085e1b28: cbz	x0, #424	 ; -> 0xfffffff0085e1cd0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xd1c
fffffff0085e1b2c: ldur	x1, [x29, #-104]
fffffff0085e1b30: mov	w2, #60
fffffff0085e1b34: mov	w3, #0
fffffff0085e1b38: mov	w4, #0
fffffff0085e1b3c: bl	#368764	 ; -> 0xfffffff00863bbb8 __ZN7AVE_FPS4InitEyiii
fffffff0085e1b40: cbz	w0, #500	 ; -> 0xfffffff0085e1d34 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xd80
fffffff0085e1b44: stur	x0, [x29, #-128]
fffffff0085e1b48: mov	w0, #116
fffffff0085e1b4c: mov	w1, #4
fffffff0085e1b50: bl	#740652	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1b54: cbz	w0, #1948	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1b58: mov	w0, #116
fffffff0085e1b5c: bl	#740712	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1b60: mov	x22, x0
fffffff0085e1b64: bl	#1224936	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1b68: mov	x28, x0
fffffff0085e1b6c: mov	w0, #4
fffffff0085e1b70: bl	#740748	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1b74: cbz	w22, #644	 ; -> 0xfffffff0085e1df8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xe44
fffffff0085e1b78: adrp	x8, #-19959808
fffffff0085e1b7c: add	x8, x8, #2322                   ; =2322
fffffff0085e1b80: mov	w9, #2038
fffffff0085e1b84: stp	x8, x19, [sp, #40]
fffffff0085e1b88: adrp	x8, #-19865600
fffffff0085e1b8c: add	x8, x8, #2168                   ; =2168
fffffff0085e1b90: stp	x8, x9, [sp, #24]
fffffff0085e1b94: str	x0, [sp, #16]
fffffff0085e1b98: mov	w8, #116
fffffff0085e1b9c: adrp	x0, #-19865600
fffffff0085e1ba0: add	x0, x0, #2947                   ; =2947
fffffff0085e1ba4: b	#-952	 ; -> 0xfffffff0085e17ec __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x838
fffffff0085e1ba8: ldur	x8, [x29, #-112]
fffffff0085e1bac: str	x8, [sp, #104]
fffffff0085e1bb0: ldur	x8, [x29, #-96]
fffffff0085e1bb4: stp	x28, x8, [sp, #88]
fffffff0085e1bb8: ldur	x8, [x29, #-104]
fffffff0085e1bbc: str	x8, [sp, #80]
fffffff0085e1bc0: ldur	x8, [x29, #-120]
fffffff0085e1bc4: stp	x25, x8, [sp, #64]
fffffff0085e1bc8: stp	x23, x24, [sp, #48]
fffffff0085e1bcc: adrp	x8, #-19865600
fffffff0085e1bd0: add	x8, x8, #2546                   ; =2546
fffffff0085e1bd4: mov	w9, #1953
fffffff0085e1bd8: stp	x9, x8, [sp, #32]
fffffff0085e1bdc: adrp	x8, #-19865600
fffffff0085e1be0: add	x8, x8, #2168                   ; =2168
fffffff0085e1be4: stp	x0, x8, [sp, #16]
fffffff0085e1be8: mov	w8, #116
fffffff0085e1bec: adrp	x3, #-19566592
fffffff0085e1bf0: add	x3, x3, #2256                   ; =2256
fffffff0085e1bf4: stp	x27, x8, [sp]
fffffff0085e1bf8: mov	x27, x28
fffffff0085e1bfc: adrp	x0, #-20275200
fffffff0085e1c00: add	x0, x0, #2064                   ; =2064
fffffff0085e1c04: adrp	x1, #-8060928
fffffff0085e1c08: ldr	x1, [x1, #1024]
fffffff0085e1c0c: mov	w2, #0
fffffff0085e1c10: bl	#1418232	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1c14: b	#-1828	 ; -> 0xfffffff0085e14f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x53c
fffffff0085e1c18: add	x0, x19, #3160                  ; =3160
fffffff0085e1c1c: ldur	x1, [x29, #-104]
fffffff0085e1c20: bl	#852460	 ; -> 0xfffffff0086b1e0c __ZN8Analyzer15miniGopDecisionEPKfPA3_KiS4_PS2_PA2_S2_S7_PK19_S_AVE_KeyFrameHintiiiiibi+0x6b4
fffffff0085e1c24: b	#-1224	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1c28: add	x0, x19, #3160                  ; =3160
fffffff0085e1c2c: ldur	x1, [x29, #-104]
fffffff0085e1c30: bl	#-289724	 ; -> 0xfffffff00859b074 __Z22AVE_AXI2AF_GetTunables12_E_AVE_DevIDjiPPK17_S_AVE_AXI2AF_Cfg+0x588
fffffff0085e1c34: b	#-1240	 ; -> 0xfffffff0085e175c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x7a8
fffffff0085e1c38: adrp	x8, #-19959808
fffffff0085e1c3c: add	x8, x8, #2322                   ; =2322
fffffff0085e1c40: mov	w9, #2030
fffffff0085e1c44: stp	x8, x19, [sp, #40]
fffffff0085e1c48: adrp	x8, #-19865600
fffffff0085e1c4c: add	x8, x8, #2168                   ; =2168
fffffff0085e1c50: stp	x8, x9, [sp, #24]
fffffff0085e1c54: mov	w8, #116
fffffff0085e1c58: stp	x8, x0, [sp, #8]
fffffff0085e1c5c: str	x28, [sp]
fffffff0085e1c60: adrp	x0, #-20275200
fffffff0085e1c64: add	x0, x0, #2064                   ; =2064
fffffff0085e1c68: adrp	x1, #-8060928
fffffff0085e1c6c: ldr	x1, [x1, #1024]
fffffff0085e1c70: adrp	x3, #-19566592
fffffff0085e1c74: add	x3, x3, #2494                   ; =2494
fffffff0085e1c78: mov	w2, #0
fffffff0085e1c7c: bl	#1418124	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1c80: b	#1648	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1c84: adrp	x8, #-19865600
fffffff0085e1c88: add	x8, x8, #2775                   ; =2775
fffffff0085e1c8c: mov	w9, #2026
fffffff0085e1c90: stp	x8, x19, [sp, #40]
fffffff0085e1c94: adrp	x8, #-19865600
fffffff0085e1c98: add	x8, x8, #2168                   ; =2168
fffffff0085e1c9c: stp	x8, x9, [sp, #24]
fffffff0085e1ca0: mov	w8, #116
fffffff0085e1ca4: stp	x8, x0, [sp, #8]
fffffff0085e1ca8: str	x22, [sp]
fffffff0085e1cac: adrp	x0, #-20275200
fffffff0085e1cb0: add	x0, x0, #2064                   ; =2064
fffffff0085e1cb4: adrp	x1, #-8060928
fffffff0085e1cb8: ldr	x1, [x1, #1024]
fffffff0085e1cbc: adrp	x3, #-19566592
fffffff0085e1cc0: add	x3, x3, #2440                   ; =2440
fffffff0085e1cc4: mov	w2, #0
fffffff0085e1cc8: bl	#1418048	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1ccc: b	#-668	 ; -> 0xfffffff0085e1a30 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa7c
fffffff0085e1cd0: mov	w0, #116
fffffff0085e1cd4: mov	w1, #4
fffffff0085e1cd8: bl	#740260	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1cdc: cbz	w0, #1548	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e1ce0: mov	x28, x27
fffffff0085e1ce4: mov	w0, #116
fffffff0085e1ce8: bl	#740316	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1cec: mov	x27, x0
fffffff0085e1cf0: bl	#1224540	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1cf4: mov	x22, x0
fffffff0085e1cf8: mov	w0, #4
fffffff0085e1cfc: bl	#740352	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1d00: cbz	w27, #324	 ; -> 0xfffffff0085e1e44 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xe90
fffffff0085e1d04: adrp	x8, #-19865600
fffffff0085e1d08: add	x8, x8, #2918                   ; =2918
fffffff0085e1d0c: mov	w9, #2034
fffffff0085e1d10: stp	x8, x19, [sp, #40]
fffffff0085e1d14: adrp	x8, #-19865600
fffffff0085e1d18: add	x8, x8, #2168                   ; =2168
fffffff0085e1d1c: stp	x8, x9, [sp, #24]
fffffff0085e1d20: str	x0, [sp, #16]
fffffff0085e1d24: mov	w8, #116
fffffff0085e1d28: adrp	x0, #-19865600
fffffff0085e1d2c: add	x0, x0, #2862                   ; =2862
fffffff0085e1d30: b	#-1240	 ; -> 0xfffffff0085e1858 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x8a4
fffffff0085e1d34: ldr	x0, [x21, #208]
fffffff0085e1d38: mov	x1, x27
fffffff0085e1d3c: ldur	x2, [x29, #-112]
fffffff0085e1d40: bl	#-313164	 ; -> 0xfffffff0085955f4 __Z20AVE_Analytics_CreatePK23_S_AVE_AnalyticsService17_E_AVE_ClientType14_E_AVE_EncType
fffffff0085e1d44: str	x0, [x19, #72]
fffffff0085e1d48: cbz	x0, #328	 ; -> 0xfffffff0085e1e90 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xedc
fffffff0085e1d4c: mov	w0, #160
fffffff0085e1d50: bl	#459520	 ; -> 0xfffffff008652050 __Z18AVE_Ref_PrintPFCfgP16_S_AVE_Ref_PFCfgjiPKci+0x2ec
fffffff0085e1d54: str	x0, [x19, #88]
fffffff0085e1d58: cbz	x0, #412	 ; -> 0xfffffff0085e1ef4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xf40
fffffff0085e1d5c: adrp	x0, #-8085504
fffffff0085e1d60: add	x0, x0, #2672                   ; =2672
fffffff0085e1d64: bl	#1416420	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e1d68: mov	x22, x0
fffffff0085e1d6c: adrp	x8, #-20234240
fffffff0085e1d70: ldr	q0, [x8, #2448]
fffffff0085e1d74: stur	q0, [x0, #4]
fffffff0085e1d78: str	wzr, [x0, #64]
fffffff0085e1d7c: add	x0, x0, #32                     ; =32
fffffff0085e1d80: bl	#-428384	 ; -> 0xfffffff008579420 _AVE_ComposePosStr+0xac
fffffff0085e1d84: str	x22, [x19, #1496]
fffffff0085e1d88: mov	x0, x22
fffffff0085e1d8c: bl	#1860	 ; -> 0xfffffff0085e24d0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x151c
fffffff0085e1d90: cbz	w0, #456	 ; -> 0xfffffff0085e1f58 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xfa4
fffffff0085e1d94: stur	x0, [x29, #-128]
fffffff0085e1d98: mov	w0, #116
fffffff0085e1d9c: mov	w1, #4
fffffff0085e1da0: bl	#740060	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1da4: cbz	w0, #1356	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1da8: mov	w0, #116
fffffff0085e1dac: bl	#740120	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1db0: mov	x22, x0
fffffff0085e1db4: bl	#1224344	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1db8: mov	x28, x0
fffffff0085e1dbc: mov	w0, #4
fffffff0085e1dc0: bl	#740156	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1dc4: cbz	w22, #636	 ; -> 0xfffffff0085e2040 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x108c
fffffff0085e1dc8: adrp	x8, #-19959808
fffffff0085e1dcc: add	x8, x8, #2322                   ; =2322
fffffff0085e1dd0: mov	w9, #2054
fffffff0085e1dd4: stp	x8, x19, [sp, #40]
fffffff0085e1dd8: adrp	x8, #-19865600
fffffff0085e1ddc: add	x8, x8, #2168                   ; =2168
fffffff0085e1de0: stp	x8, x9, [sp, #24]
fffffff0085e1de4: str	x0, [sp, #16]
fffffff0085e1de8: mov	w8, #116
fffffff0085e1dec: adrp	x0, #-19865600
fffffff0085e1df0: add	x0, x0, #3205                   ; =3205
fffffff0085e1df4: b	#-1544	 ; -> 0xfffffff0085e17ec __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x838
fffffff0085e1df8: adrp	x8, #-19959808
fffffff0085e1dfc: add	x8, x8, #2322                   ; =2322
fffffff0085e1e00: mov	w9, #2038
fffffff0085e1e04: stp	x8, x19, [sp, #40]
fffffff0085e1e08: adrp	x8, #-19865600
fffffff0085e1e0c: add	x8, x8, #2168                   ; =2168
fffffff0085e1e10: stp	x8, x9, [sp, #24]
fffffff0085e1e14: mov	w8, #116
fffffff0085e1e18: stp	x8, x0, [sp, #8]
fffffff0085e1e1c: str	x28, [sp]
fffffff0085e1e20: adrp	x0, #-20275200
fffffff0085e1e24: add	x0, x0, #2064                   ; =2064
fffffff0085e1e28: adrp	x1, #-8060928
fffffff0085e1e2c: ldr	x1, [x1, #1024]
fffffff0085e1e30: adrp	x3, #-19566592
fffffff0085e1e34: add	x3, x3, #2607                   ; =2607
fffffff0085e1e38: mov	w2, #0
fffffff0085e1e3c: bl	#1417676	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1e40: b	#1200	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1e44: adrp	x8, #-19865600
fffffff0085e1e48: add	x8, x8, #2918                   ; =2918
fffffff0085e1e4c: mov	w9, #2034
fffffff0085e1e50: stp	x8, x19, [sp, #40]
fffffff0085e1e54: adrp	x8, #-19865600
fffffff0085e1e58: add	x8, x8, #2168                   ; =2168
fffffff0085e1e5c: stp	x8, x9, [sp, #24]
fffffff0085e1e60: mov	w8, #116
fffffff0085e1e64: stp	x8, x0, [sp, #8]
fffffff0085e1e68: str	x22, [sp]
fffffff0085e1e6c: adrp	x0, #-20275200
fffffff0085e1e70: add	x0, x0, #2064                   ; =2064
fffffff0085e1e74: adrp	x1, #-8060928
fffffff0085e1e78: ldr	x1, [x1, #1024]
fffffff0085e1e7c: adrp	x3, #-19566592
fffffff0085e1e80: add	x3, x3, #2552                   ; =2552
fffffff0085e1e84: mov	w2, #0
fffffff0085e1e88: bl	#1417600	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e1e8c: b	#-1116	 ; -> 0xfffffff0085e1a30 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa7c
fffffff0085e1e90: mov	w0, #116
fffffff0085e1e94: mov	w1, #4
fffffff0085e1e98: bl	#739812	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1e9c: cbz	w0, #1100	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e1ea0: mov	x28, x27
fffffff0085e1ea4: mov	w0, #116
fffffff0085e1ea8: bl	#739868	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1eac: mov	x27, x0
fffffff0085e1eb0: bl	#1224092	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1eb4: mov	x22, x0
fffffff0085e1eb8: mov	w0, #4
fffffff0085e1ebc: bl	#739904	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1ec0: cbz	w27, #308	 ; -> 0xfffffff0085e1ff4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1040
fffffff0085e1ec4: adrp	x8, #-19865600
fffffff0085e1ec8: add	x8, x8, #3074                   ; =3074
fffffff0085e1ecc: mov	w9, #2042
fffffff0085e1ed0: stp	x8, x19, [sp, #40]
fffffff0085e1ed4: adrp	x8, #-19865600
fffffff0085e1ed8: add	x8, x8, #2168                   ; =2168
fffffff0085e1edc: stp	x8, x9, [sp, #24]
fffffff0085e1ee0: str	x0, [sp, #16]
fffffff0085e1ee4: mov	w8, #116
fffffff0085e1ee8: adrp	x0, #-19865600
fffffff0085e1eec: add	x0, x0, #3007                   ; =3007
fffffff0085e1ef0: b	#-1688	 ; -> 0xfffffff0085e1858 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x8a4
fffffff0085e1ef4: mov	w0, #116
fffffff0085e1ef8: mov	w1, #4
fffffff0085e1efc: bl	#739712	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1f00: cbz	w0, #1000	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e1f04: mov	x28, x27
fffffff0085e1f08: mov	w0, #116
fffffff0085e1f0c: bl	#739768	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1f10: mov	x27, x0
fffffff0085e1f14: bl	#1223992	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1f18: mov	x22, x0
fffffff0085e1f1c: mov	w0, #4
fffffff0085e1f20: bl	#739804	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1f24: cbz	w27, #360	 ; -> 0xfffffff0085e208c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x10d8
fffffff0085e1f28: adrp	x8, #-19865600
fffffff0085e1f2c: add	x8, x8, #3172                   ; =3172
fffffff0085e1f30: mov	w9, #2046
fffffff0085e1f34: stp	x8, x19, [sp, #40]
fffffff0085e1f38: adrp	x8, #-19865600
fffffff0085e1f3c: add	x8, x8, #2168                   ; =2168
fffffff0085e1f40: stp	x8, x9, [sp, #24]
fffffff0085e1f44: str	x0, [sp, #16]
fffffff0085e1f48: mov	w8, #116
fffffff0085e1f4c: adrp	x0, #-19865600
fffffff0085e1f50: add	x0, x0, #3106                   ; =3106
fffffff0085e1f54: b	#-1788	 ; -> 0xfffffff0085e1858 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x8a4
fffffff0085e1f58: adrp	x0, #-8085504
fffffff0085e1f5c: add	x0, x0, #3184                   ; =3184
fffffff0085e1f60: bl	#1415912	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e1f64: mov	x22, x0
fffffff0085e1f68: adrp	x8, #-20234240
fffffff0085e1f6c: ldr	q0, [x8, #2464]
fffffff0085e1f70: stur	q0, [x0, #4]
fffffff0085e1f74: str	wzr, [x0, #64]
fffffff0085e1f78: add	x0, x0, #32                     ; =32
fffffff0085e1f7c: bl	#-428892	 ; -> 0xfffffff008579420 _AVE_ComposePosStr+0xac
fffffff0085e1f80: str	x22, [x19, #1504]
fffffff0085e1f84: mov	x0, x22
fffffff0085e1f88: bl	#1476	 ; -> 0xfffffff0085e254c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1598
fffffff0085e1f8c: stur	x0, [x29, #-128]
fffffff0085e1f90: cbz	w0, #328	 ; -> 0xfffffff0085e20d8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1124
fffffff0085e1f94: mov	w0, #116
fffffff0085e1f98: mov	w1, #4
fffffff0085e1f9c: bl	#739552	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e1fa0: cbz	w0, #848	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e1fa4: mov	w0, #116
fffffff0085e1fa8: bl	#739612	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e1fac: mov	x22, x0
fffffff0085e1fb0: bl	#1223836	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e1fb4: mov	x28, x0
fffffff0085e1fb8: mov	w0, #4
fffffff0085e1fbc: bl	#739648	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e1fc0: cbz	w22, #428	 ; -> 0xfffffff0085e216c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x11b8
fffffff0085e1fc4: adrp	x8, #-19959808
fffffff0085e1fc8: add	x8, x8, #2322                   ; =2322
fffffff0085e1fcc: mov	w9, #2062
fffffff0085e1fd0: stp	x8, x19, [sp, #40]
fffffff0085e1fd4: adrp	x8, #-19865600
fffffff0085e1fd8: add	x8, x8, #2168                   ; =2168
fffffff0085e1fdc: stp	x8, x9, [sp, #24]
fffffff0085e1fe0: str	x0, [sp, #16]
fffffff0085e1fe4: mov	w8, #116
fffffff0085e1fe8: adrp	x0, #-19865600
fffffff0085e1fec: add	x0, x0, #3266                   ; =3266
fffffff0085e1ff0: b	#-2052	 ; -> 0xfffffff0085e17ec __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x838
fffffff0085e1ff4: adrp	x8, #-19865600
fffffff0085e1ff8: add	x8, x8, #3074                   ; =3074
fffffff0085e1ffc: mov	w9, #2042
fffffff0085e2000: stp	x8, x19, [sp, #40]
fffffff0085e2004: adrp	x8, #-19869696
fffffff0085e2008: add	x8, x8, #2168                   ; =2168
fffffff0085e200c: stp	x8, x9, [sp, #24]
fffffff0085e2010: mov	w8, #116
fffffff0085e2014: stp	x8, x0, [sp, #8]
fffffff0085e2018: str	x22, [sp]
fffffff0085e201c: adrp	x0, #-20279296
fffffff0085e2020: add	x0, x0, #2064                   ; =2064
fffffff0085e2024: adrp	x1, #-8065024
fffffff0085e2028: ldr	x1, [x1, #1024]
fffffff0085e202c: adrp	x3, #-19570688
fffffff0085e2030: add	x3, x3, #2666                   ; =2666
fffffff0085e2034: mov	w2, #0
fffffff0085e2038: bl	#1417168	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e203c: b	#-1548	 ; -> 0xfffffff0085e1a30 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa7c
fffffff0085e2040: adrp	x8, #-19963904
fffffff0085e2044: add	x8, x8, #2322                   ; =2322
fffffff0085e2048: mov	w9, #2054
fffffff0085e204c: stp	x8, x19, [sp, #40]
fffffff0085e2050: adrp	x8, #-19869696
fffffff0085e2054: add	x8, x8, #2168                   ; =2168
fffffff0085e2058: stp	x8, x9, [sp, #24]
fffffff0085e205c: mov	w8, #116
fffffff0085e2060: stp	x8, x0, [sp, #8]
fffffff0085e2064: str	x28, [sp]
fffffff0085e2068: adrp	x0, #-20279296
fffffff0085e206c: add	x0, x0, #2064                   ; =2064
fffffff0085e2070: adrp	x1, #-8065024
fffffff0085e2074: ldr	x1, [x1, #1024]
fffffff0085e2078: adrp	x3, #-19570688
fffffff0085e207c: add	x3, x3, #2797                   ; =2797
fffffff0085e2080: mov	w2, #0
fffffff0085e2084: bl	#1417092	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e2088: b	#616	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e208c: adrp	x8, #-19869696
fffffff0085e2090: add	x8, x8, #3172                   ; =3172
fffffff0085e2094: mov	w9, #2046
fffffff0085e2098: stp	x8, x19, [sp, #40]
fffffff0085e209c: adrp	x8, #-19869696
fffffff0085e20a0: add	x8, x8, #2168                   ; =2168
fffffff0085e20a4: stp	x8, x9, [sp, #24]
fffffff0085e20a8: mov	w8, #116
fffffff0085e20ac: stp	x8, x0, [sp, #8]
fffffff0085e20b0: str	x22, [sp]
fffffff0085e20b4: adrp	x0, #-20279296
fffffff0085e20b8: add	x0, x0, #2064                   ; =2064
fffffff0085e20bc: adrp	x1, #-8065024
fffffff0085e20c0: ldr	x1, [x1, #1024]
fffffff0085e20c4: adrp	x3, #-19570688
fffffff0085e20c8: add	x3, x3, #2732                   ; =2732
fffffff0085e20cc: mov	w2, #0
fffffff0085e20d0: bl	#1417016	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e20d4: b	#-1700	 ; -> 0xfffffff0085e1a30 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0xa7c
fffffff0085e20d8: adrp	x0, #-8089600
fffffff0085e20dc: add	x0, x0, #1136                   ; =1136
fffffff0085e20e0: bl	#1415528	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e20e4: bl	#1135672	 ; -> 0xfffffff0086f751c __ZN10AVE_SVEDPB19GetAVCRefListParamsExP24_S_AVE_AVC_RefPicListMod+0x4d4
fffffff0085e20e8: mov	x22, x19
fffffff0085e20ec: str	x0, [x19, #720]
fffffff0085e20f0: cbz	x0, #200	 ; -> 0xfffffff0085e21b8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1204
fffffff0085e20f4: ldur	x1, [x29, #-104]
fffffff0085e20f8: mov	x2, x22
fffffff0085e20fc: bl	#1136192	 ; -> 0xfffffff0086f773c __ZN12AVE_Pipeline4InitEyPv
fffffff0085e2100: stur	x0, [x29, #-128]
fffffff0085e2104: cbz	w0, #288	 ; -> 0xfffffff0085e2224 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1270
fffffff0085e2108: mov	w0, #116
fffffff0085e210c: mov	w1, #4
fffffff0085e2110: bl	#739180	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e2114: cbz	w0, #868	 ; -> 0xfffffff0085e2478 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x14c4
fffffff0085e2118: mov	w0, #116
fffffff0085e211c: bl	#739240	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e2120: mov	x19, x0
fffffff0085e2124: bl	#1223464	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e2128: mov	x28, x0
fffffff0085e212c: mov	w0, #4
fffffff0085e2130: bl	#739276	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e2134: cbz	w19, #280	 ; -> 0xfffffff0085e224c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1298
fffffff0085e2138: mov	x19, x22
fffffff0085e213c: adrp	x8, #-19963904
fffffff0085e2140: add	x8, x8, #2322                   ; =2322
fffffff0085e2144: mov	w9, #2070
fffffff0085e2148: stp	x8, x22, [sp, #40]
fffffff0085e214c: adrp	x8, #-19869696
fffffff0085e2150: add	x8, x8, #2168                   ; =2168
fffffff0085e2154: stp	x8, x9, [sp, #24]
fffffff0085e2158: str	x0, [sp, #16]
fffffff0085e215c: mov	w8, #116
fffffff0085e2160: adrp	x0, #-19869696
fffffff0085e2164: add	x0, x0, #3428                   ; =3428
fffffff0085e2168: b	#-2428	 ; -> 0xfffffff0085e17ec __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x838
fffffff0085e216c: adrp	x8, #-19963904
fffffff0085e2170: add	x8, x8, #2322                   ; =2322
fffffff0085e2174: mov	w9, #2062
fffffff0085e2178: stp	x8, x19, [sp, #40]
fffffff0085e217c: adrp	x8, #-19869696
fffffff0085e2180: add	x8, x8, #2168                   ; =2168
fffffff0085e2184: stp	x8, x9, [sp, #24]
fffffff0085e2188: mov	w8, #116
fffffff0085e218c: stp	x8, x0, [sp, #8]
fffffff0085e2190: str	x28, [sp]
fffffff0085e2194: adrp	x0, #-20279296
fffffff0085e2198: add	x0, x0, #2064                   ; =2064
fffffff0085e219c: adrp	x1, #-8065024
fffffff0085e21a0: ldr	x1, [x1, #1024]
fffffff0085e21a4: adrp	x3, #-19570688
fffffff0085e21a8: add	x3, x3, #2857                   ; =2857
fffffff0085e21ac: mov	w2, #0
fffffff0085e21b0: bl	#1416792	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e21b4: b	#316	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e21b8: mov	w0, #116
fffffff0085e21bc: mov	w1, #4
fffffff0085e21c0: bl	#739004	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e21c4: cbz	w0, #684	 ; -> 0xfffffff0085e2470 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x14bc
fffffff0085e21c8: mov	w0, #116
fffffff0085e21cc: bl	#739064	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e21d0: mov	x19, x0
fffffff0085e21d4: bl	#1223288	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e21d8: mov	x28, x0
fffffff0085e21dc: mov	w0, #4
fffffff0085e21e0: bl	#739100	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e21e4: cbz	w19, #184	 ; -> 0xfffffff0085e229c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x12e8
fffffff0085e21e8: mov	x19, x22
fffffff0085e21ec: adrp	x8, #-19869696
fffffff0085e21f0: add	x8, x8, #3397                   ; =3397
fffffff0085e21f4: mov	w9, #2066
fffffff0085e21f8: stp	x8, x22, [sp, #40]
fffffff0085e21fc: adrp	x8, #-19869696
fffffff0085e2200: add	x8, x8, #2168                   ; =2168
fffffff0085e2204: stp	x8, x9, [sp, #24]
fffffff0085e2208: str	x0, [sp, #16]
fffffff0085e220c: mov	w8, #116
fffffff0085e2210: adrp	x0, #-19869696
fffffff0085e2214: add	x0, x0, #3332                   ; =3332
fffffff0085e2218: stp	x28, x8, [sp]
fffffff0085e221c: bl	#1416908	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0085e2220: b	#200	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e2224: adrp	x0, #-8089600
fffffff0085e2228: add	x0, x0, #1200                   ; =1200
fffffff0085e222c: bl	#1415196	 ; -> 0xfffffff00873ba48 __ZN11AVE_Surface9KernelMapEv.cold.1+0xa0
fffffff0085e2230: bl	#-443144	 ; -> 0xfffffff008575f28 __Z24AVE_IOP_GetCurrTime_ErsaP7AVE_Reg+0x1b4
fffffff0085e2234: str	x0, [x22, #1512]
fffffff0085e2238: cbz	x0, #468	 ; -> 0xfffffff0085e240c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1458
fffffff0085e223c: mov	w8, #0
fffffff0085e2240: mov	x19, x22
fffffff0085e2244: mov	x22, x8
fffffff0085e2248: b	#-3412	 ; -> 0xfffffff0085e14f4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x540
fffffff0085e224c: mov	x19, x22
fffffff0085e2250: adrp	x8, #-19963904
fffffff0085e2254: add	x8, x8, #2322                   ; =2322
fffffff0085e2258: mov	w9, #2070
fffffff0085e225c: stp	x8, x22, [sp, #40]
fffffff0085e2260: adrp	x8, #-19869696
fffffff0085e2264: add	x8, x8, #2168                   ; =2168
fffffff0085e2268: stp	x8, x9, [sp, #24]
fffffff0085e226c: mov	w8, #116
fffffff0085e2270: stp	x8, x0, [sp, #8]
fffffff0085e2274: str	x28, [sp]
fffffff0085e2278: adrp	x0, #-20279296
fffffff0085e227c: add	x0, x0, #2064                   ; =2064
fffffff0085e2280: adrp	x1, #-8065024
fffffff0085e2284: ldr	x1, [x1, #1024]
fffffff0085e2288: adrp	x3, #-19570688
fffffff0085e228c: add	x3, x3, #2986                   ; =2986
fffffff0085e2290: mov	w2, #0
fffffff0085e2294: bl	#1416564	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e2298: b	#88	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e229c: mov	x19, x22
fffffff0085e22a0: adrp	x8, #-19869696
fffffff0085e22a4: add	x8, x8, #3397                   ; =3397
fffffff0085e22a8: mov	w9, #2066
fffffff0085e22ac: stp	x8, x22, [sp, #40]
fffffff0085e22b0: adrp	x8, #-19869696
fffffff0085e22b4: add	x8, x8, #2168                   ; =2168
fffffff0085e22b8: stp	x8, x9, [sp, #24]
fffffff0085e22bc: mov	w8, #116
fffffff0085e22c0: stp	x8, x0, [sp, #8]
fffffff0085e22c4: str	x28, [sp]
fffffff0085e22c8: adrp	x0, #-20279296
fffffff0085e22cc: add	x0, x0, #2064                   ; =2064
fffffff0085e22d0: adrp	x1, #-8065024
fffffff0085e22d4: ldr	x1, [x1, #1024]
fffffff0085e22d8: adrp	x3, #-19570688
fffffff0085e22dc: add	x3, x3, #2922                   ; =2922
fffffff0085e22e0: mov	w2, #0
fffffff0085e22e4: bl	#1416484	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e22e8: mov	w8, #-1003
fffffff0085e22ec: stur	x8, [x29, #-128]
fffffff0085e22f0: ldr	x22, [x19, #1528]
fffffff0085e22f4: cbz	x22, #32	 ; -> 0xfffffff0085e2314 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1360
fffffff0085e22f8: mov	x0, x22
fffffff0085e22fc: bl	#366736	 ; -> 0xfffffff00863bb8c __ZN9AVE_FwImg5PrintEjiPKci+0x4e0
fffffff0085e2300: adrp	x0, #-8089600
fffffff0085e2304: add	x0, x0, #1264                   ; =1264
fffffff0085e2308: mov	x1, x22
fffffff0085e230c: bl	#1414876	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e2310: str	xzr, [x19, #1528]
fffffff0085e2314: ldr	x22, [x19, #1536]
fffffff0085e2318: cbz	x22, #32	 ; -> 0xfffffff0085e2338 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1384
fffffff0085e231c: mov	x0, x22
fffffff0085e2320: bl	#366700	 ; -> 0xfffffff00863bb8c __ZN9AVE_FwImg5PrintEjiPKci+0x4e0
fffffff0085e2324: adrp	x0, #-8089600
fffffff0085e2328: add	x0, x0, #1264                   ; =1264
fffffff0085e232c: mov	x1, x22
fffffff0085e2330: bl	#1414840	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e2334: str	xzr, [x19, #1536]
fffffff0085e2338: ldr	x22, [x19, #1544]
fffffff0085e233c: cbz	x22, #32	 ; -> 0xfffffff0085e235c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x13a8
fffffff0085e2340: mov	x0, x22
fffffff0085e2344: bl	#366664	 ; -> 0xfffffff00863bb8c __ZN9AVE_FwImg5PrintEjiPKci+0x4e0
fffffff0085e2348: adrp	x0, #-8089600
fffffff0085e234c: add	x0, x0, #1264                   ; =1264
fffffff0085e2350: mov	x1, x22
fffffff0085e2354: bl	#1414804	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e2358: str	xzr, [x19, #1544]
fffffff0085e235c: ldr	x0, [x19, #72]
fffffff0085e2360: bl	#-313748	 ; -> 0xfffffff0085959cc __Z21AVE_Analytics_DestroyP16_S_AVE_Analytics
fffffff0085e2364: str	xzr, [x19, #72]
fffffff0085e2368: ldr	x0, [x19, #88]
fffffff0085e236c: bl	#458240	 ; -> 0xfffffff00865216c __Z18AVE_Ref_PrintPFCfgP16_S_AVE_Ref_PFCfgjiPKci+0x408
fffffff0085e2370: str	xzr, [x19, #88]
fffffff0085e2374: ldr	x22, [x19, #1512]
fffffff0085e2378: cbz	x22, #32	 ; -> 0xfffffff0085e2398 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x13e4
fffffff0085e237c: mov	x0, x22
fffffff0085e2380: bl	#-442940	 ; -> 0xfffffff008576144 __Z24AVE_IOP_GetCurrTime_ErsaP7AVE_Reg+0x3d0
fffffff0085e2384: adrp	x0, #-8089600
fffffff0085e2388: add	x0, x0, #1328                   ; =1328
fffffff0085e238c: mov	x1, x22
fffffff0085e2390: bl	#1414744	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e2394: str	xzr, [x19, #1512]
fffffff0085e2398: ldr	x22, [x19, #1504]
fffffff0085e239c: cbz	x22, #32	 ; -> 0xfffffff0085e23bc __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1408
fffffff0085e23a0: mov	x0, x22
fffffff0085e23a4: bl	#1788	 ; -> 0xfffffff0085e2aa0 __Z17AVE_Client_UninitP13_S_AVE_Client+0x4d8
fffffff0085e23a8: adrp	x0, #-8089600
fffffff0085e23ac: add	x0, x0, #3696                   ; =3696
fffffff0085e23b0: mov	x1, x22
fffffff0085e23b4: bl	#1414708	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e23b8: str	xzr, [x19, #1504]
fffffff0085e23bc: ldr	x22, [x19, #1496]
fffffff0085e23c0: cbz	x22, #32	 ; -> 0xfffffff0085e23e0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x142c
fffffff0085e23c4: mov	x0, x22
fffffff0085e23c8: bl	#1864	 ; -> 0xfffffff0085e2b10 __Z17AVE_Client_UninitP13_S_AVE_Client+0x548
fffffff0085e23cc: adrp	x0, #-8089600
fffffff0085e23d0: add	x0, x0, #3760                   ; =3760
fffffff0085e23d4: mov	x1, x22
fffffff0085e23d8: bl	#1414672	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e23dc: str	xzr, [x19, #1496]
fffffff0085e23e0: ldr	x22, [x19, #720]
fffffff0085e23e4: cbz	x22, #32	 ; -> 0xfffffff0085e2404 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1450
fffffff0085e23e8: mov	x0, x22
fffffff0085e23ec: bl	#1135396	 ; -> 0xfffffff0086f7710 __ZN10AVE_SVEDPB19GetAVCRefListParamsExP24_S_AVE_AVC_RefPicListMod+0x6c8
fffffff0085e23f0: adrp	x0, #-8089600
fffffff0085e23f4: add	x0, x0, #1392                   ; =1392
fffffff0085e23f8: mov	x1, x22
fffffff0085e23fc: bl	#1414636	 ; -> 0xfffffff00873b9e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x40
fffffff0085e2400: str	xzr, [x19, #720]
fffffff0085e2404: ldur	x22, [x29, #-128]
fffffff0085e2408: b	#-3860	 ; -> 0xfffffff0085e14f4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x540
fffffff0085e240c: mov	w0, #116
fffffff0085e2410: mov	w1, #4
fffffff0085e2414: bl	#738408	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0085e2418: cbz	w0, #88	 ; -> 0xfffffff0085e2470 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x14bc
fffffff0085e241c: mov	w0, #116
fffffff0085e2420: bl	#738468	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0085e2424: mov	x19, x0
fffffff0085e2428: bl	#1222692	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0085e242c: mov	x28, x0
fffffff0085e2430: mov	w0, #4
fffffff0085e2434: bl	#738504	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0085e2438: cbz	w19, #72	 ; -> 0xfffffff0085e2480 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x14cc
fffffff0085e243c: mov	x19, x22
fffffff0085e2440: adrp	x8, #-19869696
fffffff0085e2444: add	x8, x8, #3548                   ; =3548
fffffff0085e2448: mov	w9, #2074
fffffff0085e244c: stp	x8, x22, [sp, #40]
fffffff0085e2450: adrp	x8, #-19869696
fffffff0085e2454: add	x8, x8, #2168                   ; =2168
fffffff0085e2458: stp	x8, x9, [sp, #24]
fffffff0085e245c: str	x0, [sp, #16]
fffffff0085e2460: mov	w8, #116
fffffff0085e2464: adrp	x0, #-19869696
fffffff0085e2468: add	x0, x0, #3489                   ; =3489
fffffff0085e246c: b	#-596	 ; -> 0xfffffff0085e2218 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1264
fffffff0085e2470: mov	w8, #-1003
fffffff0085e2474: stur	x8, [x29, #-128]
fffffff0085e2478: mov	x19, x22
fffffff0085e247c: b	#-396	 ; -> 0xfffffff0085e22f0 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x133c
fffffff0085e2480: mov	x19, x22
fffffff0085e2484: adrp	x8, #-19869696
fffffff0085e2488: add	x8, x8, #3548                   ; =3548
fffffff0085e248c: mov	w9, #2074
fffffff0085e2490: stp	x8, x22, [sp, #40]
fffffff0085e2494: adrp	x8, #-19869696
fffffff0085e2498: add	x8, x8, #2168                   ; =2168
fffffff0085e249c: stp	x8, x9, [sp, #24]
fffffff0085e24a0: mov	w8, #116
fffffff0085e24a4: stp	x8, x0, [sp, #8]
fffffff0085e24a8: str	x28, [sp]
fffffff0085e24ac: adrp	x0, #-20279296
fffffff0085e24b0: add	x0, x0, #2064                   ; =2064
fffffff0085e24b4: adrp	x1, #-8065024
fffffff0085e24b8: ldr	x1, [x1, #1024]
fffffff0085e24bc: adrp	x3, #-19570688
fffffff0085e24c0: add	x3, x3, #3046                   ; =3046
fffffff0085e24c4: mov	w2, #0
fffffff0085e24c8: bl	#1416000	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0085e24cc: b	#-484	 ; -> 0xfffffff0085e22e8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1334
fffffff0085e24d0: hint	#34
fffffff0085e24d4: pacibsp
fffffff0085e24d8: sub	sp, sp, #48                     ; =48
fffffff0085e24dc: stp	x20, x19, [sp, #16]
fffffff0085e24e0: stp	x29, x30, [sp, #32]
fffffff0085e24e4: add	x29, sp, #32                    ; =32
fffffff0085e24e8: str	xzr, [sp, #8]
fffffff0085e24ec: ldr	w8, [x0, #8]
fffffff0085e24f0: cmp	w8, #1                          ; =1
fffffff0085e24f4: b.lt	#68	 ; -> 0xfffffff0085e2538 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1584
fffffff0085e24f8: mov	x19, x0
fffffff0085e24fc: add	x2, sp, #8                      ; =8
fffffff0085e2500: mov	w0, #320
fffffff0085e2504: mov	w1, #1
fffffff0085e2508: bl	#49108	 ; -> 0xfffffff0085ee4dc __Z29AVE_Client_VerifyDataResourceP13_S_AVE_ClientP14_S_AVE_CmdInfoiyP16_S_AVE_FrameInfo+0x1164
fffffff0085e250c: cbnz	w0, #48	 ; -> 0xfffffff0085e253c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1588
fffffff0085e2510: str	wzr, [x19]
fffffff0085e2514: adrp	x8, #-20238336
fffffff0085e2518: ldr	q0, [x8, #2480]
fffffff0085e251c: stur	q0, [x19, #4]
fffffff0085e2520: str	xzr, [x19, #24]
fffffff0085e2524: ldr	x1, [sp, #8]
fffffff0085e2528: add	x0, x19, #32                    ; =32
fffffff0085e252c: bl	#-429116	 ; -> 0xfffffff0085798f0 _AVE_DLList_Reverse+0x134
fffffff0085e2530: mov	w0, #0
fffffff0085e2534: b	#8	 ; -> 0xfffffff0085e253c __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1588
fffffff0085e2538: mov	w0, #-1001
fffffff0085e253c: ldp	x29, x30, [sp, #32]
fffffff0085e2540: ldp	x20, x19, [sp, #16]
fffffff0085e2544: add	sp, sp, #48                     ; =48
fffffff0085e2548: retab
fffffff0085e254c: hint	#34
fffffff0085e2550: pacibsp
fffffff0085e2554: sub	sp, sp, #48                     ; =48
fffffff0085e2558: stp	x20, x19, [sp, #16]
fffffff0085e255c: stp	x29, x30, [sp, #32]
fffffff0085e2560: add	x29, sp, #32                    ; =32
fffffff0085e2564: str	xzr, [sp, #8]
fffffff0085e2568: ldr	w8, [x0, #8]
fffffff0085e256c: cmp	w8, #1                          ; =1
fffffff0085e2570: b.lt	#68	 ; -> 0xfffffff0085e25b4 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1600
fffffff0085e2574: mov	x19, x0
fffffff0085e2578: add	x2, sp, #8                      ; =8
fffffff0085e257c: mov	w0, #320
fffffff0085e2580: mov	w1, #1
fffffff0085e2584: bl	#49656	 ; -> 0xfffffff0085ee77c __Z29AVE_Client_VerifyDataResourceP13_S_AVE_ClientP14_S_AVE_CmdInfoiyP16_S_AVE_FrameInfo+0x1404
fffffff0085e2588: cbnz	w0, #48	 ; -> 0xfffffff0085e25b8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1604
fffffff0085e258c: str	wzr, [x19]
fffffff0085e2590: adrp	x8, #-20238336
fffffff0085e2594: ldr	q0, [x8, #2496]
fffffff0085e2598: stur	q0, [x19, #4]
fffffff0085e259c: str	xzr, [x19, #24]
fffffff0085e25a0: ldr	x1, [sp, #8]
fffffff0085e25a4: add	x0, x19, #32                    ; =32
fffffff0085e25a8: bl	#-429240	 ; -> 0xfffffff0085798f0 _AVE_DLList_Reverse+0x134
fffffff0085e25ac: mov	w0, #0
fffffff0085e25b0: b	#8	 ; -> 0xfffffff0085e25b8 __Z15AVE_Client_InitP13_S_AVE_ClientP19AppleAVE2UserClientP15AppleAVE2DriverP4taskPK10_S_AVE_CfgP11AVE_DevInfoP14AVE_SurfaceMgrP14_S_AVE_Historyy17_E_AVE_ClientTypeP13_S_AVE_DW_Cfg14_E_AVE_EncType+0x1604
fffffff0085e25b4: mov	w0, #-1001
fffffff0085e25b8: ldp	x29, x30, [sp, #32]
fffffff0085e25bc: ldp	x20, x19, [sp, #16]
fffffff0085e25c0: add	sp, sp, #48                     ; =48
fffffff0085e25c4: retab

