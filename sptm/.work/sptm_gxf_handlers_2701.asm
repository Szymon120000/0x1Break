fffffff0270a1000: adrp	x8, 0xfffffff0270a2000
fffffff0270a1004: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1008: ldr	x8, [x8]
fffffff0270a100c: cbz	x8, 0xfffffff0270a1068
fffffff0270a1010: ldr	x9, [x8, #16]
fffffff0270a1014: cbnz	x9, 0xfffffff0270a1068
fffffff0270a1018: mov	x9, #0x1                   	// #1
fffffff0270a101c: str	x9, [x8, #16]
fffffff0270a1020: mov	x9, #0x1                   	// #1
fffffff0270a1024: str	x9, [x8, #24]
fffffff0270a1028: str	xzr, [x8, #72]
fffffff0270a102c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1030: cbz	x9, 0xfffffff0270a1050
fffffff0270a1034: mrs	x9, s3_6_c15_c10_5
fffffff0270a1038: str	x9, [x8, #32]
fffffff0270a103c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1040: str	x9, [x8, #40]
fffffff0270a1044: mrs	x9, s3_6_c15_c10_7
fffffff0270a1048: str	x9, [x8, #48]
fffffff0270a104c: b	0xfffffff0270a1068                                     ; @0xfffffff0270a1068
fffffff0270a1050: mrs	x9, esr_el1
fffffff0270a1054: str	x9, [x8, #32]
fffffff0270a1058: mrs	x9, elr_el1
fffffff0270a105c: str	x9, [x8, #40]
fffffff0270a1060: mrs	x9, far_el1
fffffff0270a1064: str	x9, [x8, #48]
fffffff0270a1068: mov	x0, #0xdead                	// #57005
fffffff0270a106c: wfe
fffffff0270a1070: b	0xfffffff0270a106c                                     ; @0xfffffff0270a106c
fffffff0270a1074: nop
fffffff0270a1078: nop
fffffff0270a107c: nop
fffffff0270a1080: adrp	x8, 0xfffffff0270a2000
fffffff0270a1084: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1088: ldr	x8, [x8]
fffffff0270a108c: cbz	x8, 0xfffffff0270a10e8
fffffff0270a1090: ldr	x9, [x8, #16]
fffffff0270a1094: cbnz	x9, 0xfffffff0270a10e8
fffffff0270a1098: mov	x9, #0x1                   	// #1
fffffff0270a109c: str	x9, [x8, #16]
fffffff0270a10a0: mov	x9, #0x2                   	// #2
fffffff0270a10a4: str	x9, [x8, #24]
fffffff0270a10a8: str	xzr, [x8, #72]
fffffff0270a10ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a10b0: cbz	x9, 0xfffffff0270a10d0
fffffff0270a10b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a10b8: str	x9, [x8, #32]
fffffff0270a10bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a10c0: str	x9, [x8, #40]
fffffff0270a10c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a10c8: str	x9, [x8, #48]
fffffff0270a10cc: b	0xfffffff0270a10e8                                     ; @0xfffffff0270a10e8
fffffff0270a10d0: mrs	x9, esr_el1
fffffff0270a10d4: str	x9, [x8, #32]
fffffff0270a10d8: mrs	x9, elr_el1
fffffff0270a10dc: str	x9, [x8, #40]
fffffff0270a10e0: mrs	x9, far_el1
fffffff0270a10e4: str	x9, [x8, #48]
fffffff0270a10e8: mov	x0, #0xdead                	// #57005
fffffff0270a10ec: wfe
fffffff0270a10f0: b	0xfffffff0270a10ec                                     ; @0xfffffff0270a10ec
fffffff0270a10f4: nop
fffffff0270a10f8: nop
fffffff0270a10fc: nop
fffffff0270a1100: adrp	x8, 0xfffffff0270a2000
fffffff0270a1104: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1108: ldr	x8, [x8]
fffffff0270a110c: cbz	x8, 0xfffffff0270a1168
fffffff0270a1110: ldr	x9, [x8, #16]
fffffff0270a1114: cbnz	x9, 0xfffffff0270a1168
fffffff0270a1118: mov	x9, #0x1                   	// #1
fffffff0270a111c: str	x9, [x8, #16]
fffffff0270a1120: mov	x9, #0x3                   	// #3
fffffff0270a1124: str	x9, [x8, #24]
fffffff0270a1128: str	xzr, [x8, #72]
fffffff0270a112c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1130: cbz	x9, 0xfffffff0270a1150
fffffff0270a1134: mrs	x9, s3_6_c15_c10_5
fffffff0270a1138: str	x9, [x8, #32]
fffffff0270a113c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1140: str	x9, [x8, #40]
fffffff0270a1144: mrs	x9, s3_6_c15_c10_7
fffffff0270a1148: str	x9, [x8, #48]
fffffff0270a114c: b	0xfffffff0270a1168                                     ; @0xfffffff0270a1168
fffffff0270a1150: mrs	x9, esr_el1
fffffff0270a1154: str	x9, [x8, #32]
fffffff0270a1158: mrs	x9, elr_el1
fffffff0270a115c: str	x9, [x8, #40]
fffffff0270a1160: mrs	x9, far_el1
fffffff0270a1164: str	x9, [x8, #48]
fffffff0270a1168: mov	x0, #0xdead                	// #57005
fffffff0270a116c: wfe
fffffff0270a1170: b	0xfffffff0270a116c                                     ; @0xfffffff0270a116c
fffffff0270a1174: nop
fffffff0270a1178: nop
fffffff0270a117c: nop
fffffff0270a1180: adrp	x8, 0xfffffff0270a2000
fffffff0270a1184: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1188: ldr	x8, [x8]
fffffff0270a118c: cbz	x8, 0xfffffff0270a11e8
fffffff0270a1190: ldr	x9, [x8, #16]
fffffff0270a1194: cbnz	x9, 0xfffffff0270a11e8
fffffff0270a1198: mov	x9, #0x1                   	// #1
fffffff0270a119c: str	x9, [x8, #16]
fffffff0270a11a0: mov	x9, #0x4                   	// #4
fffffff0270a11a4: str	x9, [x8, #24]
fffffff0270a11a8: str	xzr, [x8, #72]
fffffff0270a11ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a11b0: cbz	x9, 0xfffffff0270a11d0
fffffff0270a11b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a11b8: str	x9, [x8, #32]
fffffff0270a11bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a11c0: str	x9, [x8, #40]
fffffff0270a11c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a11c8: str	x9, [x8, #48]
fffffff0270a11cc: b	0xfffffff0270a11e8                                     ; @0xfffffff0270a11e8
fffffff0270a11d0: mrs	x9, esr_el1
fffffff0270a11d4: str	x9, [x8, #32]
fffffff0270a11d8: mrs	x9, elr_el1
fffffff0270a11dc: str	x9, [x8, #40]
fffffff0270a11e0: mrs	x9, far_el1
fffffff0270a11e4: str	x9, [x8, #48]
fffffff0270a11e8: mov	x0, #0xdead                	// #57005
fffffff0270a11ec: wfe
fffffff0270a11f0: b	0xfffffff0270a11ec                                     ; @0xfffffff0270a11ec
fffffff0270a11f4: nop
fffffff0270a11f8: nop
fffffff0270a11fc: nop
fffffff0270a1200: adrp	x8, 0xfffffff0270a2000
fffffff0270a1204: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1208: ldr	x8, [x8]
fffffff0270a120c: cbz	x8, 0xfffffff0270a1268
fffffff0270a1210: ldr	x9, [x8, #16]
fffffff0270a1214: cbnz	x9, 0xfffffff0270a1268
fffffff0270a1218: mov	x9, #0x1                   	// #1
fffffff0270a121c: str	x9, [x8, #16]
fffffff0270a1220: mov	x9, #0x5                   	// #5
fffffff0270a1224: str	x9, [x8, #24]
fffffff0270a1228: str	xzr, [x8, #72]
fffffff0270a122c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1230: cbz	x9, 0xfffffff0270a1250
fffffff0270a1234: mrs	x9, s3_6_c15_c10_5
fffffff0270a1238: str	x9, [x8, #32]
fffffff0270a123c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1240: str	x9, [x8, #40]
fffffff0270a1244: mrs	x9, s3_6_c15_c10_7
fffffff0270a1248: str	x9, [x8, #48]
fffffff0270a124c: b	0xfffffff0270a1268                                     ; @0xfffffff0270a1268
fffffff0270a1250: mrs	x9, esr_el1
fffffff0270a1254: str	x9, [x8, #32]
fffffff0270a1258: mrs	x9, elr_el1
fffffff0270a125c: str	x9, [x8, #40]
fffffff0270a1260: mrs	x9, far_el1
fffffff0270a1264: str	x9, [x8, #48]
fffffff0270a1268: mov	x0, #0xdead                	// #57005
fffffff0270a126c: wfe
fffffff0270a1270: b	0xfffffff0270a126c                                     ; @0xfffffff0270a126c
fffffff0270a1274: nop
fffffff0270a1278: nop
fffffff0270a127c: nop
fffffff0270a1280: adrp	x8, 0xfffffff0270a2000
fffffff0270a1284: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1288: ldr	x8, [x8]
fffffff0270a128c: cbz	x8, 0xfffffff0270a12e8
fffffff0270a1290: ldr	x9, [x8, #16]
fffffff0270a1294: cbnz	x9, 0xfffffff0270a12e8
fffffff0270a1298: mov	x9, #0x1                   	// #1
fffffff0270a129c: str	x9, [x8, #16]
fffffff0270a12a0: mov	x9, #0x6                   	// #6
fffffff0270a12a4: str	x9, [x8, #24]
fffffff0270a12a8: str	xzr, [x8, #72]
fffffff0270a12ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a12b0: cbz	x9, 0xfffffff0270a12d0
fffffff0270a12b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a12b8: str	x9, [x8, #32]
fffffff0270a12bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a12c0: str	x9, [x8, #40]
fffffff0270a12c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a12c8: str	x9, [x8, #48]
fffffff0270a12cc: b	0xfffffff0270a12e8                                     ; @0xfffffff0270a12e8
fffffff0270a12d0: mrs	x9, esr_el1
fffffff0270a12d4: str	x9, [x8, #32]
fffffff0270a12d8: mrs	x9, elr_el1
fffffff0270a12dc: str	x9, [x8, #40]
fffffff0270a12e0: mrs	x9, far_el1
fffffff0270a12e4: str	x9, [x8, #48]
fffffff0270a12e8: mov	x0, #0xdead                	// #57005
fffffff0270a12ec: wfe
fffffff0270a12f0: b	0xfffffff0270a12ec                                     ; @0xfffffff0270a12ec
fffffff0270a12f4: nop
fffffff0270a12f8: nop
fffffff0270a12fc: nop
fffffff0270a1300: adrp	x8, 0xfffffff0270a2000
fffffff0270a1304: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1308: ldr	x8, [x8]
fffffff0270a130c: cbz	x8, 0xfffffff0270a1368
fffffff0270a1310: ldr	x9, [x8, #16]
fffffff0270a1314: cbnz	x9, 0xfffffff0270a1368
fffffff0270a1318: mov	x9, #0x1                   	// #1
fffffff0270a131c: str	x9, [x8, #16]
fffffff0270a1320: mov	x9, #0x7                   	// #7
fffffff0270a1324: str	x9, [x8, #24]
fffffff0270a1328: str	xzr, [x8, #72]
fffffff0270a132c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1330: cbz	x9, 0xfffffff0270a1350
fffffff0270a1334: mrs	x9, s3_6_c15_c10_5
fffffff0270a1338: str	x9, [x8, #32]
fffffff0270a133c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1340: str	x9, [x8, #40]
fffffff0270a1344: mrs	x9, s3_6_c15_c10_7
fffffff0270a1348: str	x9, [x8, #48]
fffffff0270a134c: b	0xfffffff0270a1368                                     ; @0xfffffff0270a1368
fffffff0270a1350: mrs	x9, esr_el1
fffffff0270a1354: str	x9, [x8, #32]
fffffff0270a1358: mrs	x9, elr_el1
fffffff0270a135c: str	x9, [x8, #40]
fffffff0270a1360: mrs	x9, far_el1
fffffff0270a1364: str	x9, [x8, #48]
fffffff0270a1368: mov	x0, #0xdead                	// #57005
fffffff0270a136c: wfe
fffffff0270a1370: b	0xfffffff0270a136c                                     ; @0xfffffff0270a136c
fffffff0270a1374: nop
fffffff0270a1378: nop
fffffff0270a137c: nop
fffffff0270a1380: adrp	x8, 0xfffffff0270a2000
fffffff0270a1384: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1388: ldr	x8, [x8]
fffffff0270a138c: cbz	x8, 0xfffffff0270a13e8
fffffff0270a1390: ldr	x9, [x8, #16]
fffffff0270a1394: cbnz	x9, 0xfffffff0270a13e8
fffffff0270a1398: mov	x9, #0x1                   	// #1
fffffff0270a139c: str	x9, [x8, #16]
fffffff0270a13a0: mov	x9, #0x8                   	// #8
fffffff0270a13a4: str	x9, [x8, #24]
fffffff0270a13a8: str	xzr, [x8, #72]
fffffff0270a13ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a13b0: cbz	x9, 0xfffffff0270a13d0
fffffff0270a13b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a13b8: str	x9, [x8, #32]
fffffff0270a13bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a13c0: str	x9, [x8, #40]
fffffff0270a13c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a13c8: str	x9, [x8, #48]
fffffff0270a13cc: b	0xfffffff0270a13e8                                     ; @0xfffffff0270a13e8
fffffff0270a13d0: mrs	x9, esr_el1
fffffff0270a13d4: str	x9, [x8, #32]
fffffff0270a13d8: mrs	x9, elr_el1
fffffff0270a13dc: str	x9, [x8, #40]
fffffff0270a13e0: mrs	x9, far_el1
fffffff0270a13e4: str	x9, [x8, #48]
fffffff0270a13e8: mov	x0, #0xdead                	// #57005
fffffff0270a13ec: wfe
fffffff0270a13f0: b	0xfffffff0270a13ec                                     ; @0xfffffff0270a13ec
fffffff0270a13f4: nop
fffffff0270a13f8: nop
fffffff0270a13fc: nop
fffffff0270a1400: adrp	x8, 0xfffffff0270a2000
fffffff0270a1404: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1408: ldr	x8, [x8]
fffffff0270a140c: cbz	x8, 0xfffffff0270a1468
fffffff0270a1410: ldr	x9, [x8, #16]
fffffff0270a1414: cbnz	x9, 0xfffffff0270a1468
fffffff0270a1418: mov	x9, #0x1                   	// #1
fffffff0270a141c: str	x9, [x8, #16]
fffffff0270a1420: mov	x9, #0x9                   	// #9
fffffff0270a1424: str	x9, [x8, #24]
fffffff0270a1428: str	xzr, [x8, #72]
fffffff0270a142c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1430: cbz	x9, 0xfffffff0270a1450
fffffff0270a1434: mrs	x9, s3_6_c15_c10_5
fffffff0270a1438: str	x9, [x8, #32]
fffffff0270a143c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1440: str	x9, [x8, #40]
fffffff0270a1444: mrs	x9, s3_6_c15_c10_7
fffffff0270a1448: str	x9, [x8, #48]
fffffff0270a144c: b	0xfffffff0270a1468                                     ; @0xfffffff0270a1468
fffffff0270a1450: mrs	x9, esr_el1
fffffff0270a1454: str	x9, [x8, #32]
fffffff0270a1458: mrs	x9, elr_el1
fffffff0270a145c: str	x9, [x8, #40]
fffffff0270a1460: mrs	x9, far_el1
fffffff0270a1464: str	x9, [x8, #48]
fffffff0270a1468: mov	x0, #0xdead                	// #57005
fffffff0270a146c: wfe
fffffff0270a1470: b	0xfffffff0270a146c                                     ; @0xfffffff0270a146c
fffffff0270a1474: nop
fffffff0270a1478: nop
fffffff0270a147c: nop
fffffff0270a1480: adrp	x8, 0xfffffff0270a2000
fffffff0270a1484: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1488: ldr	x8, [x8]
fffffff0270a148c: cbz	x8, 0xfffffff0270a14e8
fffffff0270a1490: ldr	x9, [x8, #16]
fffffff0270a1494: cbnz	x9, 0xfffffff0270a14e8
fffffff0270a1498: mov	x9, #0x1                   	// #1
fffffff0270a149c: str	x9, [x8, #16]
fffffff0270a14a0: mov	x9, #0xa                   	// #10
fffffff0270a14a4: str	x9, [x8, #24]
fffffff0270a14a8: str	xzr, [x8, #72]
fffffff0270a14ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a14b0: cbz	x9, 0xfffffff0270a14d0
fffffff0270a14b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a14b8: str	x9, [x8, #32]
fffffff0270a14bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a14c0: str	x9, [x8, #40]
fffffff0270a14c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a14c8: str	x9, [x8, #48]
fffffff0270a14cc: b	0xfffffff0270a14e8                                     ; @0xfffffff0270a14e8
fffffff0270a14d0: mrs	x9, esr_el1
fffffff0270a14d4: str	x9, [x8, #32]
fffffff0270a14d8: mrs	x9, elr_el1
fffffff0270a14dc: str	x9, [x8, #40]
fffffff0270a14e0: mrs	x9, far_el1
fffffff0270a14e4: str	x9, [x8, #48]
fffffff0270a14e8: mov	x0, #0xdead                	// #57005
fffffff0270a14ec: wfe
fffffff0270a14f0: b	0xfffffff0270a14ec                                     ; @0xfffffff0270a14ec
fffffff0270a14f4: nop
fffffff0270a14f8: nop
fffffff0270a14fc: nop
fffffff0270a1500: adrp	x8, 0xfffffff0270a2000
fffffff0270a1504: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1508: ldr	x8, [x8]
fffffff0270a150c: cbz	x8, 0xfffffff0270a1568
fffffff0270a1510: ldr	x9, [x8, #16]
fffffff0270a1514: cbnz	x9, 0xfffffff0270a1568
fffffff0270a1518: mov	x9, #0x1                   	// #1
fffffff0270a151c: str	x9, [x8, #16]
fffffff0270a1520: mov	x9, #0xb                   	// #11
fffffff0270a1524: str	x9, [x8, #24]
fffffff0270a1528: str	xzr, [x8, #72]
fffffff0270a152c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1530: cbz	x9, 0xfffffff0270a1550
fffffff0270a1534: mrs	x9, s3_6_c15_c10_5
fffffff0270a1538: str	x9, [x8, #32]
fffffff0270a153c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1540: str	x9, [x8, #40]
fffffff0270a1544: mrs	x9, s3_6_c15_c10_7
fffffff0270a1548: str	x9, [x8, #48]
fffffff0270a154c: b	0xfffffff0270a1568                                     ; @0xfffffff0270a1568
fffffff0270a1550: mrs	x9, esr_el1
fffffff0270a1554: str	x9, [x8, #32]
fffffff0270a1558: mrs	x9, elr_el1
fffffff0270a155c: str	x9, [x8, #40]
fffffff0270a1560: mrs	x9, far_el1
fffffff0270a1564: str	x9, [x8, #48]
fffffff0270a1568: mov	x0, #0xdead                	// #57005
fffffff0270a156c: wfe
fffffff0270a1570: b	0xfffffff0270a156c                                     ; @0xfffffff0270a156c
fffffff0270a1574: nop
fffffff0270a1578: nop
fffffff0270a157c: nop
fffffff0270a1580: adrp	x8, 0xfffffff0270a2000
fffffff0270a1584: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1588: ldr	x8, [x8]
fffffff0270a158c: cbz	x8, 0xfffffff0270a15e8
fffffff0270a1590: ldr	x9, [x8, #16]
fffffff0270a1594: cbnz	x9, 0xfffffff0270a15e8
fffffff0270a1598: mov	x9, #0x1                   	// #1
fffffff0270a159c: str	x9, [x8, #16]
fffffff0270a15a0: mov	x9, #0xc                   	// #12
fffffff0270a15a4: str	x9, [x8, #24]
fffffff0270a15a8: str	xzr, [x8, #72]
fffffff0270a15ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a15b0: cbz	x9, 0xfffffff0270a15d0
fffffff0270a15b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a15b8: str	x9, [x8, #32]
fffffff0270a15bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a15c0: str	x9, [x8, #40]
fffffff0270a15c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a15c8: str	x9, [x8, #48]
fffffff0270a15cc: b	0xfffffff0270a15e8                                     ; @0xfffffff0270a15e8
fffffff0270a15d0: mrs	x9, esr_el1
fffffff0270a15d4: str	x9, [x8, #32]
fffffff0270a15d8: mrs	x9, elr_el1
fffffff0270a15dc: str	x9, [x8, #40]
fffffff0270a15e0: mrs	x9, far_el1
fffffff0270a15e4: str	x9, [x8, #48]
fffffff0270a15e8: mov	x0, #0xdead                	// #57005
fffffff0270a15ec: wfe
fffffff0270a15f0: b	0xfffffff0270a15ec                                     ; @0xfffffff0270a15ec
fffffff0270a15f4: nop
fffffff0270a15f8: nop
fffffff0270a15fc: nop
fffffff0270a1600: adrp	x8, 0xfffffff0270a2000
fffffff0270a1604: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1608: ldr	x8, [x8]
fffffff0270a160c: cbz	x8, 0xfffffff0270a1668
fffffff0270a1610: ldr	x9, [x8, #16]
fffffff0270a1614: cbnz	x9, 0xfffffff0270a1668
fffffff0270a1618: mov	x9, #0x1                   	// #1
fffffff0270a161c: str	x9, [x8, #16]
fffffff0270a1620: mov	x9, #0xd                   	// #13
fffffff0270a1624: str	x9, [x8, #24]
fffffff0270a1628: str	xzr, [x8, #72]
fffffff0270a162c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1630: cbz	x9, 0xfffffff0270a1650
fffffff0270a1634: mrs	x9, s3_6_c15_c10_5
fffffff0270a1638: str	x9, [x8, #32]
fffffff0270a163c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1640: str	x9, [x8, #40]
fffffff0270a1644: mrs	x9, s3_6_c15_c10_7
fffffff0270a1648: str	x9, [x8, #48]
fffffff0270a164c: b	0xfffffff0270a1668                                     ; @0xfffffff0270a1668
fffffff0270a1650: mrs	x9, esr_el1
fffffff0270a1654: str	x9, [x8, #32]
fffffff0270a1658: mrs	x9, elr_el1
fffffff0270a165c: str	x9, [x8, #40]
fffffff0270a1660: mrs	x9, far_el1
fffffff0270a1664: str	x9, [x8, #48]
fffffff0270a1668: mov	x0, #0xdead                	// #57005
fffffff0270a166c: wfe
fffffff0270a1670: b	0xfffffff0270a166c                                     ; @0xfffffff0270a166c
fffffff0270a1674: nop
fffffff0270a1678: nop
fffffff0270a167c: nop
fffffff0270a1680: adrp	x8, 0xfffffff0270a2000
fffffff0270a1684: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1688: ldr	x8, [x8]
fffffff0270a168c: cbz	x8, 0xfffffff0270a16e8
fffffff0270a1690: ldr	x9, [x8, #16]
fffffff0270a1694: cbnz	x9, 0xfffffff0270a16e8
fffffff0270a1698: mov	x9, #0x1                   	// #1
fffffff0270a169c: str	x9, [x8, #16]
fffffff0270a16a0: mov	x9, #0xe                   	// #14
fffffff0270a16a4: str	x9, [x8, #24]
fffffff0270a16a8: str	xzr, [x8, #72]
fffffff0270a16ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a16b0: cbz	x9, 0xfffffff0270a16d0
fffffff0270a16b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a16b8: str	x9, [x8, #32]
fffffff0270a16bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a16c0: str	x9, [x8, #40]
fffffff0270a16c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a16c8: str	x9, [x8, #48]
fffffff0270a16cc: b	0xfffffff0270a16e8                                     ; @0xfffffff0270a16e8
fffffff0270a16d0: mrs	x9, esr_el1
fffffff0270a16d4: str	x9, [x8, #32]
fffffff0270a16d8: mrs	x9, elr_el1
fffffff0270a16dc: str	x9, [x8, #40]
fffffff0270a16e0: mrs	x9, far_el1
fffffff0270a16e4: str	x9, [x8, #48]
fffffff0270a16e8: mov	x0, #0xdead                	// #57005
fffffff0270a16ec: wfe
fffffff0270a16f0: b	0xfffffff0270a16ec                                     ; @0xfffffff0270a16ec
fffffff0270a16f4: nop
fffffff0270a16f8: nop
fffffff0270a16fc: nop
fffffff0270a1700: adrp	x8, 0xfffffff0270a2000
fffffff0270a1704: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1708: ldr	x8, [x8]
fffffff0270a170c: cbz	x8, 0xfffffff0270a1768
fffffff0270a1710: ldr	x9, [x8, #16]
fffffff0270a1714: cbnz	x9, 0xfffffff0270a1768
fffffff0270a1718: mov	x9, #0x1                   	// #1
fffffff0270a171c: str	x9, [x8, #16]
fffffff0270a1720: mov	x9, #0xf                   	// #15
fffffff0270a1724: str	x9, [x8, #24]
fffffff0270a1728: str	xzr, [x8, #72]
fffffff0270a172c: mrs	x9, s3_6_c15_c8_0
fffffff0270a1730: cbz	x9, 0xfffffff0270a1750
fffffff0270a1734: mrs	x9, s3_6_c15_c10_5
fffffff0270a1738: str	x9, [x8, #32]
fffffff0270a173c: mrs	x9, s3_6_c15_c10_6
fffffff0270a1740: str	x9, [x8, #40]
fffffff0270a1744: mrs	x9, s3_6_c15_c10_7
fffffff0270a1748: str	x9, [x8, #48]
fffffff0270a174c: b	0xfffffff0270a1768                                     ; @0xfffffff0270a1768
fffffff0270a1750: mrs	x9, esr_el1
fffffff0270a1754: str	x9, [x8, #32]
fffffff0270a1758: mrs	x9, elr_el1
fffffff0270a175c: str	x9, [x8, #40]
fffffff0270a1760: mrs	x9, far_el1
fffffff0270a1764: str	x9, [x8, #48]
fffffff0270a1768: mov	x0, #0xdead                	// #57005
fffffff0270a176c: wfe
fffffff0270a1770: b	0xfffffff0270a176c                                     ; @0xfffffff0270a176c
fffffff0270a1774: nop
fffffff0270a1778: nop
fffffff0270a177c: nop
fffffff0270a1780: adrp	x8, 0xfffffff0270a2000
fffffff0270a1784: add	x8, x8, #0x18                                        ; ADDR 0xfffffff0270a2018
fffffff0270a1788: ldr	x8, [x8]
fffffff0270a178c: cbz	x8, 0xfffffff0270a17e8
fffffff0270a1790: ldr	x9, [x8, #16]
fffffff0270a1794: cbnz	x9, 0xfffffff0270a17e8
fffffff0270a1798: mov	x9, #0x1                   	// #1
fffffff0270a179c: str	x9, [x8, #16]
fffffff0270a17a0: mov	x9, #0x10                  	// #16
fffffff0270a17a4: str	x9, [x8, #24]
fffffff0270a17a8: str	xzr, [x8, #72]
fffffff0270a17ac: mrs	x9, s3_6_c15_c8_0
fffffff0270a17b0: cbz	x9, 0xfffffff0270a17d0
fffffff0270a17b4: mrs	x9, s3_6_c15_c10_5
fffffff0270a17b8: str	x9, [x8, #32]
fffffff0270a17bc: mrs	x9, s3_6_c15_c10_6
fffffff0270a17c0: str	x9, [x8, #40]
fffffff0270a17c4: mrs	x9, s3_6_c15_c10_7
fffffff0270a17c8: str	x9, [x8, #48]
fffffff0270a17cc: b	0xfffffff0270a17e8                                     ; @0xfffffff0270a17e8
fffffff0270a17d0: mrs	x9, esr_el1
fffffff0270a17d4: str	x9, [x8, #32]
fffffff0270a17d8: mrs	x9, elr_el1
fffffff0270a17dc: str	x9, [x8, #40]
fffffff0270a17e0: mrs	x9, far_el1
fffffff0270a17e4: str	x9, [x8, #48]
fffffff0270a17e8: mov	x0, #0xdead                	// #57005
fffffff0270a17ec: wfe
fffffff0270a17f0: b	0xfffffff0270a17ec                                     ; @0xfffffff0270a17ec
