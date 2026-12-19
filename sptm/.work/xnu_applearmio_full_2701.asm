fffffff0084b1000: mov x17, x0
fffffff0084b1004: movk x17, #0xcda1, lsl #48
fffffff0084b1008: autda x16, x17
fffffff0084b100c: ldr x8, [x16, #136]!
fffffff0084b1010: movk x16, #0xf7b7, lsl #48
fffffff0084b1014: blraa x8, x16
fffffff0084b1018: mov x20, x0
fffffff0084b101c: cbnz w0, 0xfffffff0084b1040            ; __ZN16VictimUserClient10clearFreqsEv+0x6c
fffffff0084b1020: ldr x0, [x19, #240]
fffffff0084b1024: cbz x0, 0xfffffff0084b1040             ; __ZN16VictimUserClient10clearFreqsEv+0x6c
fffffff0084b1028: ldr w8, [x19, #232]
fffffff0084b102c: str xzr, [x19, #240]
fffffff0084b1030: lsl x1, x8, #4
fffffff0084b1034: bl 0xfffffff0084fc04c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xf0
fffffff0084b1038: str xzr, [x19, #240]
fffffff0084b103c: str wzr, [x19, #232]
fffffff0084b1040: mov x0, x20
fffffff0084b1044: ldp x29, x30, [sp, #16]
fffffff0084b1048: ldp x20, x19, [sp], #32
fffffff0084b104c: retab
fffffff0084b1050: bti c
fffffff0084b1054: pacibsp
fffffff0084b1058: stp x20, x19, [sp, #-32]!
fffffff0084b105c: stp x29, x30, [sp, #16]
fffffff0084b1060: add x29, sp, #0x10
fffffff0084b1064: mov x19, x0
fffffff0084b1068: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b106c: add x0, x0, #0xa99                     ; DATA __PRELINK_TEXT,__text @0xfffffff007163a99+0x157a99
fffffff0084b1070: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084b1074: ldr x0, [x19, #240]
fffffff0084b1078: cbz x0, 0xfffffff0084b108c             ; __ZN16VictimUserClient4stopEP9IOService+0x3c
fffffff0084b107c: ldr w8, [x19, #232]
fffffff0084b1080: str xzr, [x19, #240]
fffffff0084b1084: lsl x1, x8, #4
fffffff0084b1088: bl 0xfffffff0084fc04c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xf0
fffffff0084b108c: mov x0, x19
fffffff0084b1090: bl 0xfffffff0084b0568                  ; __ZN16VictimUserClient16deregisterVictimEv
fffffff0084b1094: ldr x0, [x19, #216]
fffffff0084b1098: cbz x0, 0xfffffff0084b1138             ; __ZN16VictimUserClient4stopEP9IOService+0xe8
fffffff0084b109c: ldr x16, [x0]
fffffff0084b10a0: mov x17, x0
fffffff0084b10a4: movk x17, #0xcda1, lsl #48
fffffff0084b10a8: autda x16, x17
fffffff0084b10ac: mov x17, #0x100
fffffff0084b10b0: add x16, x16, x17
fffffff0084b10b4: ldr x8, [x16]
fffffff0084b10b8: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b10bc: add x1, x1, #0x4c0                     ; STR "function-sac" @0xfffffff0071634c0
fffffff0084b10c0: movk x16, #0x1262, lsl #48
fffffff0084b10c4: blraa x8, x16
fffffff0084b10c8: ldr x0, [x19, #216]
fffffff0084b10cc: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b10d0: ldr x8, [x8, #2272]                    ; MEM @0xfffffff007e138e0 = 0x10000004364878
fffffff0084b10d4: ldr x1, [x8]
fffffff0084b10d8: ldr x16, [x0]
fffffff0084b10dc: mov x17, x0
fffffff0084b10e0: movk x17, #0xcda1, lsl #48
fffffff0084b10e4: autda x16, x17
fffffff0084b10e8: mov x17, x16
fffffff0084b10ec: xpacd x17
fffffff0084b10f0: cmp x16, x17
fffffff0084b10f4: b.eq 0xfffffff0084b10fc                ; __ZN16VictimUserClient4stopEP9IOService+0xac
fffffff0084b10f8: brk #0xc472
fffffff0084b10fc: add x8, x16, #0x1d8
fffffff0084b1100: ldr x9, [x16, #472]
fffffff0084b1104: mov x17, x8
fffffff0084b1108: movk x17, #0x5d96, lsl #48
fffffff0084b110c: blraa x9, x17
fffffff0084b1110: ldr x0, [x19, #216]
fffffff0084b1114: cbz x0, 0xfffffff0084b1134             ; __ZN16VictimUserClient4stopEP9IOService+0xe4
fffffff0084b1118: ldr x16, [x0]
fffffff0084b111c: mov x17, x0
fffffff0084b1120: movk x17, #0xcda1, lsl #48
fffffff0084b1124: autda x16, x17
fffffff0084b1128: ldr x8, [x16, #40]!
fffffff0084b112c: movk x16, #0x3a87, lsl #48
fffffff0084b1130: blraa x8, x16
fffffff0084b1134: str xzr, [x19, #216]
fffffff0084b1138: ldp x29, x30, [sp, #16]
fffffff0084b113c: ldp x20, x19, [sp], #32
fffffff0084b1140: retab
fffffff0084b1144: bti c
fffffff0084b1148: pacibsp
fffffff0084b114c: stp x20, x19, [sp, #-32]!
fffffff0084b1150: stp x29, x30, [sp, #16]
fffffff0084b1154: add x29, sp, #0x10
fffffff0084b1158: mov x19, x0
fffffff0084b115c: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1160: add x0, x0, #0xab1                     ; DATA __PRELINK_TEXT,__text @0xfffffff007163ab1+0x157ab1
fffffff0084b1164: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084b1168: ldr x16, [x19]
fffffff0084b116c: mov x17, x19
fffffff0084b1170: movk x17, #0xcda1, lsl #48
fffffff0084b1174: autda x16, x17
fffffff0084b1178: mov x17, #0x2f0
fffffff0084b117c: add x16, x16, x17
fffffff0084b1180: ldr x8, [x16]
fffffff0084b1184: mov x0, x19
fffffff0084b1188: mov w1, #0x0
fffffff0084b118c: movk x16, #0x5ec5, lsl #48
fffffff0084b1190: blraa x8, x16
fffffff0084b1194: cmp w0, #0x0
fffffff0084b1198: mov w8, #0x2bc
fffffff0084b119c: movk w8, #0xe000, lsl #16
fffffff0084b11a0: csel w0, wzr, w8, ne
fffffff0084b11a4: ldp x29, x30, [sp, #16]
fffffff0084b11a8: ldp x20, x19, [sp], #32
fffffff0084b11ac: retab
fffffff0084b11b0: bti c
fffffff0084b11b4: pacibsp
fffffff0084b11b8: stp x20, x19, [sp, #-32]!
fffffff0084b11bc: stp x29, x30, [sp, #16]
fffffff0084b11c0: add x29, sp, #0x10
fffffff0084b11c4: mov x19, x0
fffffff0084b11c8: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b11cc: add x0, x0, #0xad0                     ; DATA __PRELINK_TEXT,__text @0xfffffff007163ad0+0x157ad0
fffffff0084b11d0: bl 0xfffffff0084fc0ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x190
fffffff0084b11d4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b11d8: ldr x8, [x8, #2048]                    ; MEM @0xfffffff007e13800 = 0x10000000d5e630
fffffff0084b11dc: add x1, x8, #0x578
fffffff0084b11e0: ldr x16, [x8, #1400]
fffffff0084b11e4: mov x0, x19
fffffff0084b11e8: ldp x29, x30, [sp, #16]
fffffff0084b11ec: ldp x20, x19, [sp], #32
fffffff0084b11f0: autibsp
fffffff0084b11f4: eor x17, x30, x30, lsl #1
fffffff0084b11f8: tbz x17, #62, 0xfffffff0084b1200
fffffff0084b11fc: brk #0xc471
fffffff0084b1200: mov x17, x1
fffffff0084b1204: movk x17, #0xea14, lsl #48
fffffff0084b1208: braa x16, x17
fffffff0084b120c: bti c
fffffff0084b1210: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b1214: bti c
fffffff0084b1218: pacibsp
fffffff0084b121c: stp x29, x30, [sp, #-16]!
fffffff0084b1220: mov x29, sp
fffffff0084b1224: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b1228: add x0, x0, #0xc60                     ; ADDR @0xfffffff00b3fbc60
fffffff0084b122c: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1230: add x1, x1, #0x16b                     ; STR "VictimUserClient" @0xfffffff00716316b
fffffff0084b1234: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b1238: ldr x2, [x2, #1840]                    ; MEM @0xfffffff007e13730 = 0x10000004364160
fffffff0084b123c: mov w3, #0x118
fffffff0084b1240: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b1244: adrp x16, 0xfffffff007dfd000           ; page @0xfffffff007dfd000
fffffff0084b1248: add x16, x16, #0xf88                   ; ADDR @0xfffffff007dfdf88
fffffff0084b124c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfdf98
fffffff0084b1250: mov x17, x0
fffffff0084b1254: movk x17, #0xcda1, lsl #48
fffffff0084b1258: pacda x16, x17
fffffff0084b125c: str x16, [x0]                          ; MEM @0xfffffff00b3fbc60
fffffff0084b1260: ldp x29, x30, [sp], #16
fffffff0084b1264: retab
fffffff0084b1268: bti c
fffffff0084b126c: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b1270: add x0, x0, #0xc60                     ; ADDR @0xfffffff00b3fbc60
fffffff0084b1274: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b1278: bti c
fffffff0084b127c: pacibsp
fffffff0084b1280: stp x29, x30, [sp, #-16]!
fffffff0084b1284: mov x29, sp
fffffff0084b1288: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b128c: add x1, x1, #0xaee                     ; STR "AppleARMIO" @0xfffffff007163aee
fffffff0084b1290: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b1294: ldr x2, [x2, #1832]                    ; MEM @0xfffffff007e13728 = 0x10000004363248
fffffff0084b1298: mov w3, #0xd8
fffffff0084b129c: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b12a0: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b12a4: add x16, x16, #0x6c8                   ; ADDR @0xfffffff007dfe6c8
fffffff0084b12a8: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe6d8
fffffff0084b12ac: mov x17, x0
fffffff0084b12b0: movk x17, #0xcda1, lsl #48
fffffff0084b12b4: pacda x16, x17
fffffff0084b12b8: str x16, [x0]                          ; MEM @0xfffffff00b3fbc60
fffffff0084b12bc: ldp x29, x30, [sp], #16
fffffff0084b12c0: retab
fffffff0084b12c4: bti c
fffffff0084b12c8: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b12cc: bti c
fffffff0084b12d0: pacibsp
fffffff0084b12d4: stp x29, x30, [sp, #-16]!
fffffff0084b12d8: mov x29, sp
fffffff0084b12dc: bl 0xfffffff0084fc39c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x440
fffffff0084b12e0: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b12e4: add x16, x16, #0xc8                    ; ADDR @0xfffffff007dfe0c8
fffffff0084b12e8: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe0d8
fffffff0084b12ec: mov x17, x0
fffffff0084b12f0: movk x17, #0xcda1, lsl #48
fffffff0084b12f4: pacda x16, x17
fffffff0084b12f8: str x16, [x0]                          ; MEM @0xfffffff00b3fbc60
fffffff0084b12fc: ldp x29, x30, [sp], #16
fffffff0084b1300: retab
fffffff0084b1304: bti c
fffffff0084b1308: pacibsp
fffffff0084b130c: stp x29, x30, [sp, #-16]!
fffffff0084b1310: mov x29, sp
fffffff0084b1314: bl 0xfffffff0084fc39c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x440
fffffff0084b1318: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b131c: add x16, x16, #0xc8                    ; ADDR @0xfffffff007dfe0c8
fffffff0084b1320: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe0d8
fffffff0084b1324: mov x17, x0
fffffff0084b1328: movk x17, #0xcda1, lsl #48
fffffff0084b132c: pacda x16, x17
fffffff0084b1330: str x16, [x0]                          ; MEM @0xfffffff00b3fbc60
fffffff0084b1334: ldp x29, x30, [sp], #16
fffffff0084b1338: retab
fffffff0084b133c: bti c
fffffff0084b1340: b 0xfffffff0084fc3ac                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x450
fffffff0084b1344: bti c
fffffff0084b1348: b 0xfffffff0084fc3ac                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x450
fffffff0084b134c: bti c
fffffff0084b1350: pacibsp
fffffff0084b1354: stp x20, x19, [sp, #-32]!
fffffff0084b1358: stp x29, x30, [sp, #16]
fffffff0084b135c: add x29, sp, #0x10
fffffff0084b1360: mov x19, x0
fffffff0084b1364: bl 0xfffffff0084fc3ac                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x450
fffffff0084b1368: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b136c: add x0, x0, #0xe20                     ; ADDR @0xfffffff007e11e20
fffffff0084b1370: mov x1, x19
fffffff0084b1374: mov w2, #0xd8
fffffff0084b1378: ldp x29, x30, [sp, #16]
fffffff0084b137c: ldp x20, x19, [sp], #32
fffffff0084b1380: autibsp
fffffff0084b1384: eor x16, x30, x30, lsl #1
fffffff0084b1388: tbz x16, #62, 0xfffffff0084b1390
fffffff0084b138c: brk #0xc471
fffffff0084b1390: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b1394: bti c
fffffff0084b1398: mov x2, x1
fffffff0084b139c: mov x1, x0
fffffff0084b13a0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b13a4: add x0, x0, #0xe20                     ; ADDR @0xfffffff007e11e20
fffffff0084b13a8: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b13ac: bti c
fffffff0084b13b0: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b13b4: add x0, x0, #0xc88                     ; ADDR @0xfffffff00b3fbc88
fffffff0084b13b8: ret
fffffff0084b13bc: bti c
fffffff0084b13c0: pacibsp
fffffff0084b13c4: stp x29, x30, [sp, #-16]!
fffffff0084b13c8: mov x29, sp
fffffff0084b13cc: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b13d0: add x1, x1, #0xaee                     ; STR "AppleARMIO" @0xfffffff007163aee
fffffff0084b13d4: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b13d8: ldr x2, [x2, #1832]                    ; MEM @0xfffffff007e13728 = 0x10000004363248
fffffff0084b13dc: mov w3, #0xd8
fffffff0084b13e0: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b13e4: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b13e8: add x16, x16, #0x6c8                   ; ADDR @0xfffffff007dfe6c8
fffffff0084b13ec: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe6d8
fffffff0084b13f0: mov x17, x0
fffffff0084b13f4: movk x17, #0xcda1, lsl #48
fffffff0084b13f8: pacda x16, x17
fffffff0084b13fc: str x16, [x0]                          ; MEM @0xfffffff00b3fbc88
fffffff0084b1400: ldp x29, x30, [sp], #16
fffffff0084b1404: retab
fffffff0084b1408: bti c
fffffff0084b140c: mov x0, #0x0
fffffff0084b1410: ret
fffffff0084b1414: bti c
fffffff0084b1418: mov x1, x0
fffffff0084b141c: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b1420: add x0, x0, #0xe20                     ; ADDR @0xfffffff007e11e20
fffffff0084b1424: b 0xfffffff0084fc20c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b1428: bti c
fffffff0084b142c: pacibsp
fffffff0084b1430: stp x22, x21, [sp, #-48]!
fffffff0084b1434: stp x20, x19, [sp, #16]
fffffff0084b1438: stp x29, x30, [sp, #32]
fffffff0084b143c: add x29, sp, #0x20
fffffff0084b1440: mov x21, x1
fffffff0084b1444: mov x19, x0
fffffff0084b1448: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b144c: ldr x8, [x8, #2040]                    ; MEM @0xfffffff007e137f8 = 0x10000000d563c0
fffffff0084b1450: add x9, x8, #0x2c0
fffffff0084b1454: ldr x8, [x8, #704]
fffffff0084b1458: mov x17, x9
fffffff0084b145c: movk x17, #0x3c68, lsl #48
fffffff0084b1460: blraa x8, x17
fffffff0084b1464: mov x20, x0
fffffff0084b1468: cbz w0, 0xfffffff0084b14a4             ; VictimUserClient::VictimUserClient+0x264
fffffff0084b146c: str x21, [x19, #144]                   ; MEM @0xfffffff007e11eb0
fffffff0084b1470: str wzr, [x19, #212]                   ; MEM @0xfffffff007e11ef4
fffffff0084b1474: ldr x16, [x19]                         ; MEM @0xfffffff007e11e20 = 0x0
fffffff0084b1478: mov x17, x19
fffffff0084b147c: movk x17, #0xcda1, lsl #48
fffffff0084b1480: autda x16, x17
fffffff0084b1484: mov x17, #0x480
fffffff0084b1488: add x16, x16, x17
fffffff0084b148c: ldr x8, [x16]
fffffff0084b1490: mov x0, x19
fffffff0084b1494: movk x16, #0xe8de, lsl #48
fffffff0084b1498: blraa x8, x16
fffffff0084b149c: mov x0, x19
fffffff0084b14a0: bl 0xfffffff0084fc95c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa00
fffffff0084b14a4: mov x0, x20
fffffff0084b14a8: ldp x29, x30, [sp, #32]
fffffff0084b14ac: ldp x20, x19, [sp, #16]
fffffff0084b14b0: ldp x22, x21, [sp], #48
fffffff0084b14b4: retab
fffffff0084b14b8: bti c
fffffff0084b14bc: mov x0, x1
fffffff0084b14c0: mov x1, x2
fffffff0084b14c4: b 0xfffffff0084b14c8                   ; VictimUserClient::VictimUserClient+0x288
fffffff0084b14c8: bti c
fffffff0084b14cc: pacibsp
fffffff0084b14d0: stp x22, x21, [sp, #-48]!
fffffff0084b14d4: stp x20, x19, [sp, #16]
fffffff0084b14d8: stp x29, x30, [sp, #32]
fffffff0084b14dc: add x29, sp, #0x20
fffffff0084b14e0: mov x20, x1
fffffff0084b14e4: mov x21, x0
fffffff0084b14e8: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b14ec: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b14f0: mov w1, #0x108
fffffff0084b14f4: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b14f8: mov x19, x0
fffffff0084b14fc: adrp x22, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b1500: add x22, x22, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b1504: mov x1, x22
fffffff0084b1508: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b150c: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b1510: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b1514: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b1518: mov x17, x0
fffffff0084b151c: movk x17, #0xcda1, lsl #48
fffffff0084b1520: pacda x16, x17
fffffff0084b1524: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b1528: mov x0, x22
fffffff0084b152c: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b1530: mov x17, x19
fffffff0084b1534: ldr x16, [x19]                         ; MEM @0xfffffff007e11e60 = 0x0
fffffff0084b1538: movk x17, #0xcda1, lsl #48
fffffff0084b153c: autda x16, x17
fffffff0084b1540: mov x17, x16
fffffff0084b1544: xpacd x17
fffffff0084b1548: cmp x16, x17
fffffff0084b154c: b.eq 0xfffffff0084b1554                ; VictimUserClient::VictimUserClient+0x314
fffffff0084b1550: brk #0xc472
fffffff0084b1554: add x8, x16, #0x540
fffffff0084b1558: ldr x9, [x16, #1344]
fffffff0084b155c: mov x0, x19
fffffff0084b1560: mov x1, x21
fffffff0084b1564: mov x2, x20
fffffff0084b1568: mov x17, x8
fffffff0084b156c: movk x17, #0xb10b, lsl #48
fffffff0084b1570: blraa x9, x17
fffffff0084b1574: tbnz w0, #0, 0xfffffff0084b159c
fffffff0084b1578: mov x8, x19
fffffff0084b157c: movk x8, #0xcda1, lsl #48
fffffff0084b1580: ldr x16, [x19]                         ; MEM @0xfffffff007e11e60 = 0x0
fffffff0084b1584: autda x16, x8
fffffff0084b1588: ldr x8, [x16, #112]!
fffffff0084b158c: mov x0, x19
fffffff0084b1590: movk x16, #0xedc5, lsl #48
fffffff0084b1594: blraa x8, x16
fffffff0084b1598: mov x19, #0x0
fffffff0084b159c: mov x0, x19
fffffff0084b15a0: ldp x29, x30, [sp, #32]
fffffff0084b15a4: ldp x20, x19, [sp, #16]
fffffff0084b15a8: ldp x22, x21, [sp], #48
fffffff0084b15ac: retab
fffffff0084b15b0: bti c
fffffff0084b15b4: ret
fffffff0084b15b8: bti c
fffffff0084b15bc: adrp x0, 0xfffffff007161000            ; page @0xfffffff007161000
fffffff0084b15c0: add x0, x0, #0xd89                     ; DATA __PRELINK_TEXT,__text @0xfffffff007161d89+0x155d89
fffffff0084b15c4: ret
fffffff0084b15c8: bti c
fffffff0084b15cc: adrp x0, 0xfffffff007161000            ; page @0xfffffff007161000
fffffff0084b15d0: add x0, x0, #0xd89                     ; DATA __PRELINK_TEXT,__text @0xfffffff007161d89+0x155d89
fffffff0084b15d4: ret
fffffff0084b15d8: bti c
fffffff0084b15dc: pacibsp
fffffff0084b15e0: stp x24, x23, [sp, #-64]!
fffffff0084b15e4: stp x22, x21, [sp, #16]
fffffff0084b15e8: stp x20, x19, [sp, #32]
fffffff0084b15ec: stp x29, x30, [sp, #48]
fffffff0084b15f0: add x29, sp, #0x30
fffffff0084b15f4: mov x20, x1
fffffff0084b15f8: mov x19, x0
fffffff0084b15fc: ldr x16, [x0]                          ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b1600: mov x22, x0
fffffff0084b1604: movk x22, #0xcda1, lsl #48
fffffff0084b1608: mov x17, x0
fffffff0084b160c: movk x17, #0xcda1, lsl #48
fffffff0084b1610: autda x16, x17
fffffff0084b1614: mov x17, #0x5b0
fffffff0084b1618: add x16, x16, x17
fffffff0084b161c: ldr x8, [x16]
fffffff0084b1620: movk x16, #0x413, lsl #48
fffffff0084b1624: blraa x8, x16
fffffff0084b1628: mov x2, x0
fffffff0084b162c: mov x0, x20
fffffff0084b1630: mov w1, #0x0
fffffff0084b1634: bl 0xfffffff0084fc2ac                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x350
fffffff0084b1638: cbz x0, 0xfffffff0084b16cc             ; VictimUserClient::VictimUserClient+0x48c
fffffff0084b163c: mov x21, x0
fffffff0084b1640: mov x23, x0
fffffff0084b1644: movk x23, #0xcda1, lsl #48
fffffff0084b1648: ldr x16, [x0]
fffffff0084b164c: mov x17, x0
fffffff0084b1650: movk x17, #0xcda1, lsl #48
fffffff0084b1654: autda x16, x17
fffffff0084b1658: ldr x8, [x16, #136]!
fffffff0084b165c: movk x16, #0x1ac8, lsl #48
fffffff0084b1660: blraa x8, x16
fffffff0084b1664: cbz x0, 0xfffffff0084b16b4             ; VictimUserClient::VictimUserClient+0x474
fffffff0084b1668: adrp x24, 0xfffffff007e13000           ; page @0xfffffff007e13000
fffffff0084b166c: ldr x24, [x24, #2192]                  ; MEM @0xfffffff007e13890 = 0x100000043647e8
fffffff0084b1670: ldr x1, [x24]
fffffff0084b1674: ldr x16, [x0]
fffffff0084b1678: mov x17, x0
fffffff0084b167c: movk x17, #0xcda1, lsl #48
fffffff0084b1680: autda x16, x17
fffffff0084b1684: mov x17, #0x1e0
fffffff0084b1688: add x16, x16, x17
fffffff0084b168c: ldr x8, [x16]
fffffff0084b1690: movk x16, #0x80d9, lsl #48
fffffff0084b1694: blraa x8, x16
fffffff0084b1698: ldr x16, [x21]
fffffff0084b169c: autda x16, x23
fffffff0084b16a0: ldr x8, [x16, #136]!
fffffff0084b16a4: mov x0, x21
fffffff0084b16a8: movk x16, #0x1ac8, lsl #48
fffffff0084b16ac: blraa x8, x16
fffffff0084b16b0: cbnz x0, 0xfffffff0084b1670            ; VictimUserClient::VictimUserClient+0x430
fffffff0084b16b4: ldr x16, [x21]
fffffff0084b16b8: autda x16, x23
fffffff0084b16bc: ldr x8, [x16, #40]!
fffffff0084b16c0: mov x0, x21
fffffff0084b16c4: movk x16, #0x3a87, lsl #48
fffffff0084b16c8: blraa x8, x16
fffffff0084b16cc: ldr x16, [x19]                         ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b16d0: autda x16, x22
fffffff0084b16d4: mov x17, #0x5b8
fffffff0084b16d8: add x16, x16, x17
fffffff0084b16dc: ldr x8, [x16]
fffffff0084b16e0: mov x0, x19
fffffff0084b16e4: movk x16, #0x5c13, lsl #48
fffffff0084b16e8: blraa x8, x16
fffffff0084b16ec: mov x2, x0
fffffff0084b16f0: mov x0, x20
fffffff0084b16f4: mov w1, #0x2
fffffff0084b16f8: bl 0xfffffff0084fc2ac                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x350
fffffff0084b16fc: cbz x0, 0xfffffff0084b1864             ; VictimUserClient::VictimUserClient+0x624
fffffff0084b1700: mov x20, x0
fffffff0084b1704: mov x23, x0
fffffff0084b1708: movk x23, #0xcda1, lsl #48
fffffff0084b170c: ldr x16, [x0]
fffffff0084b1710: mov x17, x0
fffffff0084b1714: movk x17, #0xcda1, lsl #48
fffffff0084b1718: autda x16, x17
fffffff0084b171c: ldr x8, [x16, #136]!
fffffff0084b1720: movk x16, #0x1ac8, lsl #48
fffffff0084b1724: blraa x8, x16
fffffff0084b1728: cbz x0, 0xfffffff0084b1820             ; VictimUserClient::VictimUserClient+0x5e0
fffffff0084b172c: mov x2, x0
fffffff0084b1730: ldr x16, [x19]                         ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b1734: autda x16, x22
fffffff0084b1738: mov x17, #0x598
fffffff0084b173c: add x16, x16, x17
fffffff0084b1740: ldr x8, [x16]
fffffff0084b1744: mov x0, x19
fffffff0084b1748: mov x1, x19
fffffff0084b174c: movk x16, #0xc630, lsl #48
fffffff0084b1750: blraa x8, x16
fffffff0084b1754: cbz x0, 0xfffffff0084b1800             ; VictimUserClient::VictimUserClient+0x5c0
fffffff0084b1758: mov x21, x0
fffffff0084b175c: ldr x16, [x0]                          ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b1760: mov x17, x0
fffffff0084b1764: movk x17, #0xcda1, lsl #48
fffffff0084b1768: autda x16, x17
fffffff0084b176c: mov x17, #0x360
fffffff0084b1770: add x16, x16, x17
fffffff0084b1774: ldr x8, [x16]
fffffff0084b1778: mov x1, x19
fffffff0084b177c: movk x16, #0x9be9, lsl #48
fffffff0084b1780: blraa x8, x16
fffffff0084b1784: mov x17, x22
fffffff0084b1788: ldr x16, [x19]                         ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b178c: autda x16, x17
fffffff0084b1790: mov x17, x16
fffffff0084b1794: xpacd x17
fffffff0084b1798: cmp x16, x17
fffffff0084b179c: b.eq 0xfffffff0084b17a4                ; VictimUserClient::VictimUserClient+0x564
fffffff0084b17a0: brk #0xc472
fffffff0084b17a4: add x8, x16, #0x5a0
fffffff0084b17a8: ldr x9, [x16, #1440]
fffffff0084b17ac: mov x0, x19
fffffff0084b17b0: mov x1, x21
fffffff0084b17b4: mov x17, x8
fffffff0084b17b8: movk x17, #0xa9f0, lsl #48
fffffff0084b17bc: blraa x9, x17
fffffff0084b17c0: mov x17, x21
fffffff0084b17c4: ldr x16, [x21]                         ; MEM @0xfffffff007161d89 = 0x6b203d3d20637200
fffffff0084b17c8: movk x17, #0xcda1, lsl #48
fffffff0084b17cc: autda x16, x17
fffffff0084b17d0: mov x17, x16
fffffff0084b17d4: xpacd x17
fffffff0084b17d8: cmp x16, x17
fffffff0084b17dc: b.eq 0xfffffff0084b17e4                ; VictimUserClient::VictimUserClient+0x5a4
fffffff0084b17e0: brk #0xc472
fffffff0084b17e4: add x8, x16, #0x2a0
fffffff0084b17e8: ldr x9, [x16, #672]
fffffff0084b17ec: mov x0, x21
fffffff0084b17f0: mov w1, #0x0
fffffff0084b17f4: mov x17, x8
fffffff0084b17f8: movk x17, #0x7d59, lsl #48
fffffff0084b17fc: blraa x9, x17
fffffff0084b1800: ldr x16, [x20]
fffffff0084b1804: autda x16, x23
fffffff0084b1808: ldr x8, [x16, #136]!
fffffff0084b180c: mov x0, x20
fffffff0084b1810: movk x16, #0x1ac8, lsl #48
fffffff0084b1814: blraa x8, x16
fffffff0084b1818: mov x2, x0
fffffff0084b181c: cbnz x0, 0xfffffff0084b1730            ; VictimUserClient::VictimUserClient+0x4f0
fffffff0084b1820: ldr x16, [x20]
fffffff0084b1824: autda x16, x23
fffffff0084b1828: ldr x8, [x16, #40]!
fffffff0084b182c: mov x1, x16
fffffff0084b1830: mov x16, x8
fffffff0084b1834: mov x0, x20
fffffff0084b1838: ldp x29, x30, [sp, #48]
fffffff0084b183c: ldp x20, x19, [sp, #32]
fffffff0084b1840: ldp x22, x21, [sp, #16]
fffffff0084b1844: ldp x24, x23, [sp], #64
fffffff0084b1848: autibsp
fffffff0084b184c: eor x17, x30, x30, lsl #1
fffffff0084b1850: tbz x17, #62, 0xfffffff0084b1858
fffffff0084b1854: brk #0xc471
fffffff0084b1858: mov x17, x1
fffffff0084b185c: movk x17, #0x3a87, lsl #48
fffffff0084b1860: braa x16, x17
fffffff0084b1864: ldp x29, x30, [sp, #48]
fffffff0084b1868: ldp x20, x19, [sp, #32]
fffffff0084b186c: ldp x22, x21, [sp, #16]
fffffff0084b1870: ldp x24, x23, [sp], #64
fffffff0084b1874: retab
fffffff0084b1878: bti c
fffffff0084b187c: pacibsp
fffffff0084b1880: stp x22, x21, [sp, #-48]!
fffffff0084b1884: stp x20, x19, [sp, #16]
fffffff0084b1888: stp x29, x30, [sp, #32]
fffffff0084b188c: add x29, sp, #0x20
fffffff0084b1890: mov x19, x3
fffffff0084b1894: mov x20, x2
fffffff0084b1898: mov x21, x1
fffffff0084b189c: mov x0, x1
fffffff0084b18a0: mov x1, x2
fffffff0084b18a4: mov x2, x3
fffffff0084b18a8: bl 0xfffffff0084fc27c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x320
fffffff0084b18ac: tbz w0, #0, 0xfffffff0084b18c4
fffffff0084b18b0: mov w0, #0x1
fffffff0084b18b4: ldp x29, x30, [sp, #32]
fffffff0084b18b8: ldp x20, x19, [sp, #16]
fffffff0084b18bc: ldp x22, x21, [sp], #48
fffffff0084b18c0: retab
fffffff0084b18c4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b18c8: ldr x8, [x8, #2064]                    ; MEM @0xfffffff007e13810 = 0x10000000d546c0
fffffff0084b18cc: add x3, x8, #0x210
fffffff0084b18d0: ldr x16, [x8, #528]
fffffff0084b18d4: mov x0, x21
fffffff0084b18d8: mov x1, x20
fffffff0084b18dc: mov x2, x19
fffffff0084b18e0: ldp x29, x30, [sp, #32]
fffffff0084b18e4: ldp x20, x19, [sp, #16]
fffffff0084b18e8: ldp x22, x21, [sp], #48
fffffff0084b18ec: autibsp
fffffff0084b18f0: eor x17, x30, x30, lsl #1
fffffff0084b18f4: tbz x17, #62, 0xfffffff0084b18fc
fffffff0084b18f8: brk #0xc471
fffffff0084b18fc: mov x17, x3
fffffff0084b1900: movk x17, #0x617d, lsl #48
fffffff0084b1904: braa x16, x17
fffffff0084b1908: bti c
fffffff0084b190c: pacibsp
fffffff0084b1910: stp x20, x19, [sp, #-32]!
fffffff0084b1914: stp x29, x30, [sp, #16]
fffffff0084b1918: add x29, sp, #0x10
fffffff0084b191c: mov x19, x1
fffffff0084b1920: mov x20, x0
fffffff0084b1924: ldr x16, [x1]
fffffff0084b1928: mov x17, x1
fffffff0084b192c: movk x17, #0xcda1, lsl #48
fffffff0084b1930: autda x16, x17
fffffff0084b1934: mov x17, #0x3d8
fffffff0084b1938: add x16, x16, x17
fffffff0084b193c: ldr x8, [x16]
fffffff0084b1940: mov x0, x1
fffffff0084b1944: movk x16, #0xe213, lsl #48
fffffff0084b1948: blraa x8, x16
fffffff0084b194c: cbnz x0, 0xfffffff0084b1990            ; VictimUserClient::VictimUserClient+0x750
fffffff0084b1950: ldr x0, [x20, #144]
fffffff0084b1954: ldr x16, [x0]
fffffff0084b1958: mov x17, x0
fffffff0084b195c: movk x17, #0xcda1, lsl #48
fffffff0084b1960: autda x16, x17
fffffff0084b1964: mov x17, #0x3c8
fffffff0084b1968: add x16, x16, x17
fffffff0084b196c: ldr x8, [x16]
fffffff0084b1970: mov w1, #0x0
fffffff0084b1974: movk x16, #0x6c99, lsl #48
fffffff0084b1978: blraa x8, x16
fffffff0084b197c: mov x2, x0
fffffff0084b1980: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084b1984: add x1, x1, #0x2ae                     ; STR "reg" @0xfffffff0071622ae
fffffff0084b1988: mov x0, x19
fffffff0084b198c: bl 0xfffffff0084fc29c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x340
fffffff0084b1990: mov w0, #0x0
fffffff0084b1994: ldp x29, x30, [sp, #16]
fffffff0084b1998: ldp x20, x19, [sp], #32
fffffff0084b199c: retab
fffffff0084b19a0: bti c
fffffff0084b19a4: mov w0, #0x0
fffffff0084b19a8: ret
fffffff0084b19ac: bti c
fffffff0084b19b0: pacibsp
fffffff0084b19b4: stp x20, x19, [sp, #-32]!
fffffff0084b19b8: stp x29, x30, [sp, #16]
fffffff0084b19bc: add x29, sp, #0x10
fffffff0084b19c0: mov x19, x1
fffffff0084b19c4: mov x20, x0
fffffff0084b19c8: ldr x0, [x0, #192]
fffffff0084b19cc: cbz x0, 0xfffffff0084b19f8             ; VictimUserClient::VictimUserClient+0x7b8
fffffff0084b19d0: ldr x16, [x0]
fffffff0084b19d4: mov x17, x0
fffffff0084b19d8: movk x17, #0xcda1, lsl #48
fffffff0084b19dc: autda x16, x17
fffffff0084b19e0: ldr x8, [x16, #128]!
fffffff0084b19e4: mov x1, x19
fffffff0084b19e8: mov x2, #0x0
fffffff0084b19ec: mov x3, #0x0
fffffff0084b19f0: movk x16, #0x7547, lsl #48
fffffff0084b19f4: blraa x8, x16
fffffff0084b19f8: ldr x20, [x20, #184]
fffffff0084b19fc: cbz x20, 0xfffffff0084b1a2c            ; VictimUserClient::VictimUserClient+0x7ec
fffffff0084b1a00: ldr x16, [x20]
fffffff0084b1a04: mov x17, x20
fffffff0084b1a08: movk x17, #0xcda1, lsl #48
fffffff0084b1a0c: autda x16, x17
fffffff0084b1a10: ldr x8, [x16, #128]!
fffffff0084b1a14: mov x0, x20
fffffff0084b1a18: mov x1, x19
fffffff0084b1a1c: mov x2, #0x0
fffffff0084b1a20: mov x3, #0x0
fffffff0084b1a24: movk x16, #0x7547, lsl #48
fffffff0084b1a28: blraa x8, x16
fffffff0084b1a2c: cmp x20, #0x0
fffffff0084b1a30: cset w0, ne
fffffff0084b1a34: ldp x29, x30, [sp, #16]
fffffff0084b1a38: ldp x20, x19, [sp], #32
fffffff0084b1a3c: retab
fffffff0084b1a40: bti c
fffffff0084b1a44: str x1, [x0, #192]
fffffff0084b1a48: ret
fffffff0084b1a4c: bti c
fffffff0084b1a50: ldr w8, [x0, #212]
fffffff0084b1a54: cmp w8, #0x0
fffffff0084b1a58: ccmp w1, w8, #0x0, ne
fffffff0084b1a5c: b.ls 0xfffffff0084b1a9c                ; VictimUserClient::VictimUserClient+0x85c
fffffff0084b1a60: ldr w9, [x0, #208]
fffffff0084b1a64: add w9, w9, w8
fffffff0084b1a68: cmp w1, w9
fffffff0084b1a6c: b.cs 0xfffffff0084b1a9c                ; VictimUserClient::VictimUserClient+0x85c
fffffff0084b1a70: ldr x9, [x0, #200]
fffffff0084b1a74: sub w8, w1, w8
fffffff0084b1a78: mov w10, #0x48
fffffff0084b1a7c: umull x8, w8, w10
fffffff0084b1a80: add x8, x8, #0x28
fffffff0084b1a84: cmp x8, w8, sxtw
fffffff0084b1a88: add x10, x9, w8, sxtw
fffffff0084b1a8c: add x16, x9, x8
fffffff0084b1a90: movk x16, #0x2bad, lsl #48
fffffff0084b1a94: csel x10, x10, x16, eq
fffffff0084b1a98: b 0xfffffff0084b1ac4                   ; VictimUserClient::VictimUserClient+0x884
fffffff0084b1a9c: ldr w8, [x0, #160]
fffffff0084b1aa0: cmp w1, w8
fffffff0084b1aa4: b.cs 0xfffffff0084b1acc                ; VictimUserClient::VictimUserClient+0x88c
fffffff0084b1aa8: ldr x8, [x0, #168]
fffffff0084b1aac: ubfiz x9, x1, #3, #32
fffffff0084b1ab0: cmp x9, w9, sxtw
fffffff0084b1ab4: add x10, x8, w9, sxtw
fffffff0084b1ab8: add x16, x8, x9
fffffff0084b1abc: movk x16, #0x2bad, lsl #48
fffffff0084b1ac0: csel x10, x10, x16, eq
fffffff0084b1ac4: ldr x0, [x10]
fffffff0084b1ac8: ret
fffffff0084b1acc: mov x0, #0x0
fffffff0084b1ad0: ret
fffffff0084b1ad4: bti c
fffffff0084b1ad8: ldr w8, [x0, #212]
fffffff0084b1adc: cmp w8, #0x0
fffffff0084b1ae0: ccmp w1, w8, #0x0, ne
fffffff0084b1ae4: b.ls 0xfffffff0084b1b20                ; VictimUserClient::VictimUserClient+0x8e0
fffffff0084b1ae8: ldr w9, [x0, #208]
fffffff0084b1aec: add w9, w9, w8
fffffff0084b1af0: cmp w1, w9
fffffff0084b1af4: b.cs 0xfffffff0084b1b20                ; VictimUserClient::VictimUserClient+0x8e0
fffffff0084b1af8: ldr x9, [x0, #200]
fffffff0084b1afc: sub w8, w1, w8
fffffff0084b1b00: mov w10, #0x48
fffffff0084b1b04: umull x8, w8, w10
fffffff0084b1b08: cmp x8, w8, sxtw
fffffff0084b1b0c: add x10, x9, w8, sxtw
fffffff0084b1b10: add x16, x9, x8
fffffff0084b1b14: movk x16, #0x2bad, lsl #48
fffffff0084b1b18: csel x10, x10, x16, eq
fffffff0084b1b1c: b 0xfffffff0084b1b48                   ; VictimUserClient::VictimUserClient+0x908
fffffff0084b1b20: ldr w8, [x0, #160]
fffffff0084b1b24: cmp w1, w8
fffffff0084b1b28: b.cs 0xfffffff0084b1b50                ; VictimUserClient::VictimUserClient+0x910
fffffff0084b1b2c: ldr x8, [x0, #176]
fffffff0084b1b30: ubfiz x9, x1, #3, #32
fffffff0084b1b34: cmp x9, w9, sxtw
fffffff0084b1b38: add x10, x8, w9, sxtw
fffffff0084b1b3c: add x16, x8, x9
fffffff0084b1b40: movk x16, #0x2bad, lsl #48
fffffff0084b1b44: csel x10, x10, x16, eq
fffffff0084b1b48: ldr x0, [x10]
fffffff0084b1b4c: ret
fffffff0084b1b50: mov x0, #0x0
fffffff0084b1b54: ret
fffffff0084b1b58: bti c
fffffff0084b1b5c: pacibsp
fffffff0084b1b60: stp x22, x21, [sp, #-48]!
fffffff0084b1b64: stp x20, x19, [sp, #16]
fffffff0084b1b68: stp x29, x30, [sp, #32]
fffffff0084b1b6c: add x29, sp, #0x20
fffffff0084b1b70: mov x19, x3
fffffff0084b1b74: mov x20, x2
fffffff0084b1b78: mov x21, x0
fffffff0084b1b7c: mov x0, x1
fffffff0084b1b80: bl 0xfffffff0084fc83c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8e0
fffffff0084b1b84: mov x22, x0
fffffff0084b1b88: ldr x16, [x21]
fffffff0084b1b8c: mov x17, x21
fffffff0084b1b90: movk x17, #0xcda1, lsl #48
fffffff0084b1b94: autda x16, x17
fffffff0084b1b98: mov x17, #0x560
fffffff0084b1b9c: add x16, x16, x17
fffffff0084b1ba0: ldr x8, [x16]
fffffff0084b1ba4: mov x0, x21
fffffff0084b1ba8: mov x1, x22
fffffff0084b1bac: mov x2, x20
fffffff0084b1bb0: mov x3, x19
fffffff0084b1bb4: movk x16, #0xf202, lsl #48
fffffff0084b1bb8: blraa x8, x16
fffffff0084b1bbc: mov x19, x0
fffffff0084b1bc0: ldr x16, [x22]                         ; MEM @0xfffffff0071622ae = 0x2d67657200676572
fffffff0084b1bc4: mov x17, x22
fffffff0084b1bc8: movk x17, #0xcda1, lsl #48
fffffff0084b1bcc: autda x16, x17
fffffff0084b1bd0: ldr x8, [x16, #40]!
fffffff0084b1bd4: mov x0, x22
fffffff0084b1bd8: movk x16, #0x3a87, lsl #48
fffffff0084b1bdc: blraa x8, x16
fffffff0084b1be0: mov x0, x19
fffffff0084b1be4: ldp x29, x30, [sp, #32]
fffffff0084b1be8: ldp x20, x19, [sp, #16]
fffffff0084b1bec: ldp x22, x21, [sp], #48
fffffff0084b1bf0: retab
fffffff0084b1bf4: bti c
fffffff0084b1bf8: ldr w8, [x0, #212]
fffffff0084b1bfc: cmp w8, #0x0
fffffff0084b1c00: ccmp w3, #0x0, #0x4, ne
fffffff0084b1c04: b.ne 0xfffffff0084b1c44                ; VictimUserClient::VictimUserClient+0xa04
fffffff0084b1c08: ldr w11, [x0, #160]
fffffff0084b1c0c: cbz w11, 0xfffffff0084b1c3c            ; VictimUserClient::VictimUserClient+0x9fc
fffffff0084b1c10: mov x8, #0x0
fffffff0084b1c14: mov x9, #0x0
fffffff0084b1c18: ldr x10, [x0, #168]
fffffff0084b1c1c: lsl x11, x11, #3
fffffff0084b1c20: ldr x12, [x10, x9, lsl #3]
fffffff0084b1c24: cmp x12, x1
fffffff0084b1c28: b.eq 0xfffffff0084b1cd8                ; VictimUserClient::VictimUserClient+0xa98
fffffff0084b1c2c: add x9, x9, #0x1
fffffff0084b1c30: add x8, x8, #0x8
fffffff0084b1c34: cmp x11, x8
fffffff0084b1c38: b.ne 0xfffffff0084b1c20                ; VictimUserClient::VictimUserClient+0x9e0
fffffff0084b1c3c: mov x0, #0x0
fffffff0084b1c40: ret
fffffff0084b1c44: mov x9, #0x0
fffffff0084b1c48: mov w10, w3
fffffff0084b1c4c: mov w11, #0x48
fffffff0084b1c50: ldr w12, [x2, x9, lsl #2]
fffffff0084b1c54: subs w13, w12, w8
fffffff0084b1c58: b.cc 0xfffffff0084b1cc0                ; VictimUserClient::VictimUserClient+0xa80
fffffff0084b1c5c: ldr w12, [x0, #208]
fffffff0084b1c60: cmp w13, w12
fffffff0084b1c64: b.cs 0xfffffff0084b1cc0                ; VictimUserClient::VictimUserClient+0xa80
fffffff0084b1c68: mov x12, #0x0
fffffff0084b1c6c: ldr x14, [x0, #200]
fffffff0084b1c70: umull x15, w13, w11
fffffff0084b1c74: cmp x15, w15, sxtw
fffffff0084b1c78: add x13, x14, w15, sxtw
fffffff0084b1c7c: add x16, x14, x15
fffffff0084b1c80: movk x16, #0x2bad, lsl #48
fffffff0084b1c84: csel x13, x13, x16, eq
fffffff0084b1c88: add x14, x13, #0x28
fffffff0084b1c8c: mov w15, #0x4
fffffff0084b1c90: lsl x16, x12, #3
fffffff0084b1c94: cmp x16, w16, sxtw
fffffff0084b1c98: add x17, x14, w16, sxtw
fffffff0084b1c9c: add x16, x14, x16
fffffff0084b1ca0: movk x16, #0x2bad, lsl #48
fffffff0084b1ca4: csel x17, x17, x16, eq
fffffff0084b1ca8: ldr x16, [x17]
fffffff0084b1cac: cmp x16, x1
fffffff0084b1cb0: b.eq 0xfffffff0084b1cd0                ; VictimUserClient::VictimUserClient+0xa90
fffffff0084b1cb4: add x12, x12, #0x1
fffffff0084b1cb8: subs x15, x15, #0x1
fffffff0084b1cbc: b.ne 0xfffffff0084b1c90                ; VictimUserClient::VictimUserClient+0xa50
fffffff0084b1cc0: add x9, x9, #0x1
fffffff0084b1cc4: cmp x9, x10
fffffff0084b1cc8: b.ne 0xfffffff0084b1c50                ; VictimUserClient::VictimUserClient+0xa10
fffffff0084b1ccc: b 0xfffffff0084b1c08                   ; VictimUserClient::VictimUserClient+0x9c8
fffffff0084b1cd0: ldr x0, [x13]
fffffff0084b1cd4: ret
fffffff0084b1cd8: ldr x9, [x0, #176]
fffffff0084b1cdc: add x8, x9, x8
fffffff0084b1ce0: ldr x0, [x8]
fffffff0084b1ce4: ret
fffffff0084b1ce8: bti c
fffffff0084b1cec: mov w0, #0x2c7
fffffff0084b1cf0: movk w0, #0xe000, lsl #16
fffffff0084b1cf4: ret
fffffff0084b1cf8: bti c
fffffff0084b1cfc: mov w0, #0x2c7
fffffff0084b1d00: movk w0, #0xe000, lsl #16
fffffff0084b1d04: ret
fffffff0084b1d08: bti c
fffffff0084b1d0c: mov w0, #0x2c7
fffffff0084b1d10: movk w0, #0xe000, lsl #16
fffffff0084b1d14: ret
fffffff0084b1d18: bti c
fffffff0084b1d1c: mov w0, #0x2c7
fffffff0084b1d20: movk w0, #0xe000, lsl #16
fffffff0084b1d24: ret
fffffff0084b1d28: bti c
fffffff0084b1d2c: mov w0, #0x2c7
fffffff0084b1d30: movk w0, #0xe000, lsl #16
fffffff0084b1d34: ret
fffffff0084b1d38: bti c
fffffff0084b1d3c: mov w0, #0x2c7
fffffff0084b1d40: movk w0, #0xe000, lsl #16
fffffff0084b1d44: ret
fffffff0084b1d48: bti c
fffffff0084b1d4c: pacibsp
fffffff0084b1d50: sub sp, sp, #0xa0
fffffff0084b1d54: stp x28, x27, [sp, #64]
fffffff0084b1d58: stp x26, x25, [sp, #80]
fffffff0084b1d5c: stp x24, x23, [sp, #96]
fffffff0084b1d60: stp x22, x21, [sp, #112]
fffffff0084b1d64: stp x20, x19, [sp, #128]
fffffff0084b1d68: stp x29, x30, [sp, #144]
fffffff0084b1d6c: add x29, sp, #0x90
fffffff0084b1d70: mov x19, x3
fffffff0084b1d74: mov x25, x2
fffffff0084b1d78: mov x21, x1
fffffff0084b1d7c: mov x20, x0
fffffff0084b1d80: ldr x0, [x0, #144]
fffffff0084b1d84: ldr x16, [x0]
fffffff0084b1d88: mov x17, x0
fffffff0084b1d8c: movk x17, #0xcda1, lsl #48
fffffff0084b1d90: autda x16, x17
fffffff0084b1d94: mov x17, #0x118
fffffff0084b1d98: add x16, x16, x17
fffffff0084b1d9c: ldr x8, [x16]
fffffff0084b1da0: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1da4: add x1, x1, #0xb25                     ; STR "clock-frequencies" @0xfffffff007163b25
fffffff0084b1da8: movk x16, #0x37a5, lsl #48
fffffff0084b1dac: blraa x8, x16
fffffff0084b1db0: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b1db4: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084b1db8: ldr x24, [x8]
fffffff0084b1dbc: mov x1, x24
fffffff0084b1dc0: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b1dc4: mov x22, x0
fffffff0084b1dc8: ldr x0, [x20, #144]
fffffff0084b1dcc: mov x17, x0
fffffff0084b1dd0: ldr x16, [x0]
fffffff0084b1dd4: movk x17, #0xcda1, lsl #48
fffffff0084b1dd8: autda x16, x17
fffffff0084b1ddc: mov x17, x16
fffffff0084b1de0: xpacd x17
fffffff0084b1de4: cmp x16, x17
fffffff0084b1de8: b.eq 0xfffffff0084b1df0                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0xa8
fffffff0084b1dec: brk #0xc472
fffffff0084b1df0: add x8, x16, #0x118
fffffff0084b1df4: ldr x9, [x16, #280]
fffffff0084b1df8: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1dfc: add x1, x1, #0xb37                     ; STR "clock-frequencies-nclk" @0xfffffff007163b37
fffffff0084b1e00: mov x17, x8
fffffff0084b1e04: movk x17, #0x37a5, lsl #48
fffffff0084b1e08: blraa x9, x17
fffffff0084b1e0c: mov x1, x24
fffffff0084b1e10: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b1e14: mov x23, x0
fffffff0084b1e18: cbz w25, 0xfffffff0084b1f60            ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x218
fffffff0084b1e1c: mov w8, #0x6
fffffff0084b1e20: str w8, [x20, #160]
fffffff0084b1e24: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b1e28: add x0, x0, #0x9a0                     ; ADDR @0xfffffff007e119a0
fffffff0084b1e2c: mov w1, #0x30
fffffff0084b1e30: bl 0xfffffff0084fc11c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1c0
fffffff0084b1e34: str x0, [x20, #168]
fffffff0084b1e38: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1e3c: add x0, x0, #0xb64                     ; STR "fclk" @0xfffffff007163b64
fffffff0084b1e40: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1e44: ldr x8, [x20, #168]
fffffff0084b1e48: str x0, [x8]
fffffff0084b1e4c: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1e50: add x0, x0, #0xb69                     ; STR "aclk" @0xfffffff007163b69
fffffff0084b1e54: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1e58: ldr x8, [x20, #168]
fffffff0084b1e5c: str x0, [x8, #8]
fffffff0084b1e60: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1e64: add x0, x0, #0xb6e                     ; STR "hclk" @0xfffffff007163b6e
fffffff0084b1e68: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1e6c: ldr x8, [x20, #168]
fffffff0084b1e70: str x0, [x8, #16]
fffffff0084b1e74: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1e78: add x0, x0, #0xb73                     ; STR "pclk" @0xfffffff007163b73
fffffff0084b1e7c: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1e80: ldr x8, [x20, #168]
fffffff0084b1e84: str x0, [x8, #24]
fffffff0084b1e88: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1e8c: add x0, x0, #0xb78                     ; STR "nclk" @0xfffffff007163b78
fffffff0084b1e90: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1e94: ldr x8, [x20, #168]
fffffff0084b1e98: str x0, [x8, #32]
fffffff0084b1e9c: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1ea0: add x0, x0, #0xb7d                     ; STR "usbphyclk" @0xfffffff007163b7d
fffffff0084b1ea4: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b1ea8: ldr x8, [x20, #168]
fffffff0084b1eac: str x0, [x8, #40]
fffffff0084b1eb0: ldr w8, [x20, #160]
fffffff0084b1eb4: lsl x0, x8, #3
fffffff0084b1eb8: bl 0xfffffff0084fc0fc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1a0
fffffff0084b1ebc: str x0, [x20, #176]
fffffff0084b1ec0: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b1ec4: ldr x8, [x8, #2280]                    ; MEM @0xfffffff007e138e8 = 0x10000004364be0
fffffff0084b1ec8: ldr x9, [x8, #120]
fffffff0084b1ecc: str x9, [x0]
fffffff0084b1ed0: ldr x9, [x8, #168]
fffffff0084b1ed4: str x9, [x0, #8]
fffffff0084b1ed8: ldr x9, [x8, #96]
fffffff0084b1edc: str x9, [x0, #16]
fffffff0084b1ee0: ldr x9, [x8, #144]
fffffff0084b1ee4: str x9, [x0, #24]
fffffff0084b1ee8: ldr x8, [x8, #192]
fffffff0084b1eec: stp x8, xzr, [x0, #32]
fffffff0084b1ef0: ldr x0, [x20, #144]
fffffff0084b1ef4: ldr x16, [x0]
fffffff0084b1ef8: mov x17, x0
fffffff0084b1efc: movk x17, #0xcda1, lsl #48
fffffff0084b1f00: autda x16, x17
fffffff0084b1f04: mov x17, x16
fffffff0084b1f08: xpacd x17
fffffff0084b1f0c: cmp x16, x17
fffffff0084b1f10: b.eq 0xfffffff0084b1f18                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x1d0
fffffff0084b1f14: brk #0xc472
fffffff0084b1f18: add x8, x16, #0x118
fffffff0084b1f1c: ldr x9, [x16, #280]
fffffff0084b1f20: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b1f24: add x1, x1, #0xb87                     ; STR "usbphy-frequency" @0xfffffff007163b87
fffffff0084b1f28: mov x17, x8
fffffff0084b1f2c: movk x17, #0x37a5, lsl #48
fffffff0084b1f30: blraa x9, x17
fffffff0084b1f34: mov x1, x24
fffffff0084b1f38: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b1f3c: cbnz x0, 0xfffffff0084b1f60            ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x218
fffffff0084b1f40: mov x17, #0xcda1
fffffff0084b1f44: autda x16, x17
fffffff0084b1f48: ldr x8, [x16, #216]!
fffffff0084b1f4c: movk x16, #0xd240, lsl #48
fffffff0084b1f50: blraa x8, x16
fffffff0084b1f54: ldr w8, [x0]
fffffff0084b1f58: ldr x9, [x20, #176]
fffffff0084b1f5c: str x8, [x9, #40]
fffffff0084b1f60: cmp x22, #0x0
fffffff0084b1f64: ccmp x23, #0x0, #0x4, ne
fffffff0084b1f68: b.ne 0xfffffff0084b1f74                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x22c
fffffff0084b1f6c: mov x22, #0x0
fffffff0084b1f70: b 0xfffffff0084b2134                   ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3ec
fffffff0084b1f74: ldr x16, [x22]
fffffff0084b1f78: mov x26, x22
fffffff0084b1f7c: movk x26, #0xcda1, lsl #48
fffffff0084b1f80: mov x17, x22
fffffff0084b1f84: movk x17, #0xcda1, lsl #48
fffffff0084b1f88: autda x16, x17
fffffff0084b1f8c: ldr x8, [x16, #216]!
fffffff0084b1f90: mov x0, x22
fffffff0084b1f94: movk x16, #0xd240, lsl #48
fffffff0084b1f98: blraa x8, x16
fffffff0084b1f9c: mov x24, x0
fffffff0084b1fa0: ldr x16, [x23]
fffffff0084b1fa4: mov x27, x23
fffffff0084b1fa8: movk x27, #0xcda1, lsl #48
fffffff0084b1fac: mov x17, x23
fffffff0084b1fb0: movk x17, #0xcda1, lsl #48
fffffff0084b1fb4: autda x16, x17
fffffff0084b1fb8: ldr x8, [x16, #216]!
fffffff0084b1fbc: mov x0, x23
fffffff0084b1fc0: movk x16, #0xd240, lsl #48
fffffff0084b1fc4: blraa x8, x16
fffffff0084b1fc8: mov x25, x0
fffffff0084b1fcc: ldr x16, [x22]
fffffff0084b1fd0: mov x17, x22
fffffff0084b1fd4: movk x17, #0xcda1, lsl #48
fffffff0084b1fd8: autda x16, x17
fffffff0084b1fdc: ldr x8, [x16, #160]!
fffffff0084b1fe0: mov x0, x22
fffffff0084b1fe4: movk x16, #0xbb9b, lsl #48
fffffff0084b1fe8: blraa x8, x16
fffffff0084b1fec: tst w0, #0x3
fffffff0084b1ff0: b.ne 0xfffffff0084b2188                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x440
fffffff0084b1ff4: ldr x16, [x22]
fffffff0084b1ff8: autda x16, x26
fffffff0084b1ffc: ldr x8, [x16, #160]!
fffffff0084b2000: mov x0, x22
fffffff0084b2004: movk x16, #0xbb9b, lsl #48
fffffff0084b2008: blraa x8, x16
fffffff0084b200c: mov x28, x0
fffffff0084b2010: ldr x16, [x23]
fffffff0084b2014: autda x16, x27
fffffff0084b2018: ldr x8, [x16, #160]!
fffffff0084b201c: mov x0, x23
fffffff0084b2020: movk x16, #0xbb9b, lsl #48
fffffff0084b2024: blraa x8, x16
fffffff0084b2028: cmp w28, w0
fffffff0084b202c: b.ne 0xfffffff0084b2188                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x440
fffffff0084b2030: str x21, [sp, #48]
fffffff0084b2034: str w19, [sp, #60]
fffffff0084b2038: ldr x16, [x22]
fffffff0084b203c: autda x16, x26
fffffff0084b2040: ldr x8, [x16, #160]!
fffffff0084b2044: mov x0, x22
fffffff0084b2048: movk x16, #0xbb9b, lsl #48
fffffff0084b204c: blraa x8, x16
fffffff0084b2050: mov x23, x0
fffffff0084b2054: lsr w27, w0, #2
fffffff0084b2058: add x8, x27, w27, uxtw #3
fffffff0084b205c: lsl x26, x8, #3
fffffff0084b2060: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b2064: add x0, x0, #0x9f0                     ; ADDR @0xfffffff007e119f0
fffffff0084b2068: mov x1, x26
fffffff0084b206c: bl 0xfffffff0084fc11c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1c0
fffffff0084b2070: cbz x0, 0xfffffff0084b219c             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x454
fffffff0084b2074: mov x22, x0
fffffff0084b2078: mov x1, x26
fffffff0084b207c: bl 0xfffffff0084fca4c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xaf0
fffffff0084b2080: cmp w23, #0x4
fffffff0084b2084: b.cc 0xfffffff0084b211c                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3d4
fffffff0084b2088: mov x23, #0x0
fffffff0084b208c: adrp x26, 0xfffffff007163000           ; page @0xfffffff007163000
fffffff0084b2090: add x26, x26, #0xb73                   ; STR "pclk" @0xfffffff007163b73
fffffff0084b2094: adrp x28, 0xfffffff007163000           ; page @0xfffffff007163000
fffffff0084b2098: add x28, x28, #0xc24                   ; STR "sclk" @0xfffffff007163c24
fffffff0084b209c: adrp x19, 0xfffffff007163000           ; page @0xfffffff007163000
fffffff0084b20a0: add x19, x19, #0xb78                   ; STR "nclk" @0xfffffff007163b78
fffffff0084b20a4: add x8, x23, x23, lsl #3
fffffff0084b20a8: lsl x8, x8, #3
fffffff0084b20ac: cmp x8, w8, sxtw
fffffff0084b20b0: add x21, x22, w8, sxtw
fffffff0084b20b4: add x16, x22, x8
fffffff0084b20b8: movk x16, #0x2bad, lsl #48
fffffff0084b20bc: csel x21, x21, x16, eq
fffffff0084b20c0: ldr w8, [x24, x23, lsl #2]
fffffff0084b20c4: str x8, [x21]
fffffff0084b20c8: ldr w8, [x25, x23, lsl #2]
fffffff0084b20cc: cmp w8, #0x1
fffffff0084b20d0: b.gt 0xfffffff0084b20e8                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3a0
fffffff0084b20d4: cbz w8, 0xfffffff0084b2110             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3c8
fffffff0084b20d8: mov x0, x26
fffffff0084b20dc: cmp w8, #0x1
fffffff0084b20e0: b.ne 0xfffffff0084b2158                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x410
fffffff0084b20e4: b 0xfffffff0084b2104                   ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3bc
fffffff0084b20e8: cmp w8, #0x3
fffffff0084b20ec: b.eq 0xfffffff0084b2100                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3b8
fffffff0084b20f0: cmp w8, #0x2
fffffff0084b20f4: b.ne 0xfffffff0084b2158                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x410
fffffff0084b20f8: mov x0, x19
fffffff0084b20fc: b 0xfffffff0084b2104                   ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3bc
fffffff0084b2100: mov x0, x28
fffffff0084b2104: str x0, [x21, #8]
fffffff0084b2108: bl 0xfffffff0084fc84c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8f0
fffffff0084b210c: str x0, [x21, #40]
fffffff0084b2110: add x23, x23, #0x1
fffffff0084b2114: cmp x27, x23
fffffff0084b2118: b.ne 0xfffffff0084b20a4                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x35c
fffffff0084b211c: ldr x8, [sp, #48]
fffffff0084b2120: cbz x8, 0xfffffff0084b2128             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x3e0
fffffff0084b2124: str w27, [x8]
fffffff0084b2128: str x22, [x20, #200]
fffffff0084b212c: ldr w8, [sp, #60]
fffffff0084b2130: stp w27, w8, [x20, #208]
fffffff0084b2134: mov x0, x22
fffffff0084b2138: ldp x29, x30, [sp, #144]
fffffff0084b213c: ldp x20, x19, [sp, #128]
fffffff0084b2140: ldp x22, x21, [sp, #112]
fffffff0084b2144: ldp x24, x23, [sp, #96]
fffffff0084b2148: ldp x26, x25, [sp, #80]
fffffff0084b214c: ldp x28, x27, [sp, #64]
fffffff0084b2150: add sp, sp, #0xa0
fffffff0084b2154: retab
fffffff0084b2158: ldr w8, [x25, x23, lsl #2]
fffffff0084b215c: mov w9, #0x12a
fffffff0084b2160: str x9, [sp, #32]
fffffff0084b2164: adrp x9, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2168: add x9, x9, #0xbcd                     ; STR "AppleARMIO.cpp" @0xfffffff007163bcd
fffffff0084b216c: adrp x10, 0xfffffff007163000           ; page @0xfffffff007163000
fffffff0084b2170: add x10, x10, #0xc84                   ; STR "getIODeviceClocks" @0xfffffff007163c84
fffffff0084b2174: stp x8, x9, [sp, #16]
fffffff0084b2178: stp x10, x23, [sp]
fffffff0084b217c: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2180: add x0, x0, #0xc29                     ; STR ""%s clockFrequenciesNCLK[x%x] = %d is unknown: incompatible iBoot and AppleARMIO\n" @%s:%d" @0xfffffff007163c29
fffffff0084b2184: bl 0xfffffff0084fcc1c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xcc0
fffffff0084b2188: mov x0, x22
fffffff0084b218c: mov x1, x26
fffffff0084b2190: mov x2, x23
fffffff0084b2194: mov x3, x27
fffffff0084b2198: bl 0xfffffff0084f8ba4                  ; __ZN10AppleARMIO17getIODeviceClocksEPjbj.cold.1
fffffff0084b219c: mov w8, #0x116
fffffff0084b21a0: adrp x9, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b21a4: add x9, x9, #0xbcd                     ; STR "AppleARMIO.cpp" @0xfffffff007163bcd
fffffff0084b21a8: stp x9, x8, [sp, #8]
fffffff0084b21ac: str x27, [sp]
fffffff0084b21b0: adrp x0, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b21b4: add x0, x0, #0xbf9                     ; STR ""ioDeviceClocks NULL size was %d\n" @%s:%d" @0xfffffff007163bf9
fffffff0084b21b8: bl 0xfffffff0084fcc1c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xcc0
fffffff0084b21bc: bti c
fffffff0084b21c0: pacibsp
fffffff0084b21c4: stp x29, x30, [sp, #-16]!
fffffff0084b21c8: mov x29, sp
fffffff0084b21cc: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b21d0: add x1, x1, #0xc96                     ; STR "AppleARMIODevice" @0xfffffff007163c96
fffffff0084b21d4: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b21d8: ldr x2, [x2, #2016]                    ; MEM @0xfffffff007e137e0 = 0x10000004364758
fffffff0084b21dc: mov w3, #0x108
fffffff0084b21e0: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b21e4: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b21e8: add x16, x16, #0xd20                   ; ADDR @0xfffffff007dfed20
fffffff0084b21ec: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfed30
fffffff0084b21f0: mov x17, x0
fffffff0084b21f4: movk x17, #0xcda1, lsl #48
fffffff0084b21f8: pacda x16, x17
fffffff0084b21fc: str x16, [x0]                          ; MEM @0xfffffff007163bf9
fffffff0084b2200: ldp x29, x30, [sp], #16
fffffff0084b2204: retab
fffffff0084b2208: bti c
fffffff0084b220c: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b2210: bti c
fffffff0084b2214: pacibsp
fffffff0084b2218: stp x29, x30, [sp, #-16]!
fffffff0084b221c: mov x29, sp
fffffff0084b2220: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b2224: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2228: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b222c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2230: mov x17, x0
fffffff0084b2234: movk x17, #0xcda1, lsl #48
fffffff0084b2238: pacda x16, x17
fffffff0084b223c: str x16, [x0]                          ; MEM @0xfffffff007163bf9
fffffff0084b2240: ldp x29, x30, [sp], #16
fffffff0084b2244: retab
fffffff0084b2248: bti c
fffffff0084b224c: pacibsp
fffffff0084b2250: stp x29, x30, [sp, #-16]!
fffffff0084b2254: mov x29, sp
fffffff0084b2258: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b225c: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2260: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b2264: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2268: mov x17, x0
fffffff0084b226c: movk x17, #0xcda1, lsl #48
fffffff0084b2270: pacda x16, x17
fffffff0084b2274: str x16, [x0]                          ; MEM @0xfffffff007163bf9
fffffff0084b2278: ldp x29, x30, [sp], #16
fffffff0084b227c: retab
fffffff0084b2280: bti c
fffffff0084b2284: b 0xfffffff0084fc9cc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa70
fffffff0084b2288: bti c
fffffff0084b228c: b 0xfffffff0084fc9cc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa70
fffffff0084b2290: bti c
fffffff0084b2294: pacibsp
fffffff0084b2298: stp x20, x19, [sp, #-32]!
fffffff0084b229c: stp x29, x30, [sp, #16]
fffffff0084b22a0: add x29, sp, #0x10
fffffff0084b22a4: mov x19, x0
fffffff0084b22a8: bl 0xfffffff0084fc9cc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa70
fffffff0084b22ac: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b22b0: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b22b4: mov x1, x19
fffffff0084b22b8: mov w2, #0x108
fffffff0084b22bc: ldp x29, x30, [sp, #16]
fffffff0084b22c0: ldp x20, x19, [sp], #32
fffffff0084b22c4: autibsp
fffffff0084b22c8: eor x16, x30, x30, lsl #1
fffffff0084b22cc: tbz x16, #62, 0xfffffff0084b22d4
fffffff0084b22d0: brk #0xc471
fffffff0084b22d4: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b22d8: bti c
fffffff0084b22dc: mov x2, x1
fffffff0084b22e0: mov x1, x0
fffffff0084b22e4: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b22e8: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b22ec: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b22f0: bti c
fffffff0084b22f4: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b22f8: add x0, x0, #0xcb0                     ; ADDR @0xfffffff00b3fbcb0
fffffff0084b22fc: ret
fffffff0084b2300: bti c
fffffff0084b2304: pacibsp
fffffff0084b2308: stp x29, x30, [sp, #-16]!
fffffff0084b230c: mov x29, sp
fffffff0084b2310: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2314: add x1, x1, #0xc96                     ; STR "AppleARMIODevice" @0xfffffff007163c96
fffffff0084b2318: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b231c: ldr x2, [x2, #2016]                    ; MEM @0xfffffff007e137e0 = 0x10000004364758
fffffff0084b2320: mov w3, #0x108
fffffff0084b2324: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b2328: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b232c: add x16, x16, #0xd20                   ; ADDR @0xfffffff007dfed20
fffffff0084b2330: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfed30
fffffff0084b2334: mov x17, x0
fffffff0084b2338: movk x17, #0xcda1, lsl #48
fffffff0084b233c: pacda x16, x17
fffffff0084b2340: str x16, [x0]                          ; MEM @0xfffffff00b3fbcb0
fffffff0084b2344: ldp x29, x30, [sp], #16
fffffff0084b2348: retab
fffffff0084b234c: bti c
fffffff0084b2350: pacibsp
fffffff0084b2354: stp x20, x19, [sp, #-32]!
fffffff0084b2358: stp x29, x30, [sp, #16]
fffffff0084b235c: add x29, sp, #0x10
fffffff0084b2360: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b2364: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b2368: mov w1, #0x108
fffffff0084b236c: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b2370: mov x19, x0
fffffff0084b2374: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2378: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b237c: mov x1, x20
fffffff0084b2380: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b2384: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2388: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b238c: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2390: mov x17, x0
fffffff0084b2394: movk x17, #0xcda1, lsl #48
fffffff0084b2398: pacda x16, x17
fffffff0084b239c: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b23a0: mov x0, x20
fffffff0084b23a4: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b23a8: mov x0, x19
fffffff0084b23ac: ldp x29, x30, [sp, #16]
fffffff0084b23b0: ldp x20, x19, [sp], #32
fffffff0084b23b4: retab
fffffff0084b23b8: bti c
fffffff0084b23bc: mov x1, x0
fffffff0084b23c0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b23c4: add x0, x0, #0xe60                     ; ADDR @0xfffffff007e11e60
fffffff0084b23c8: b 0xfffffff0084fc20c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b23cc: bti c
fffffff0084b23d0: pacibsp
fffffff0084b23d4: stp x20, x19, [sp, #-32]!
fffffff0084b23d8: stp x29, x30, [sp, #16]
fffffff0084b23dc: add x29, sp, #0x10
fffffff0084b23e0: mov x19, x0
fffffff0084b23e4: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b23e8: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b23ec: mov x1, x20
fffffff0084b23f0: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b23f4: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b23f8: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b23fc: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b2400: mov x17, x0
fffffff0084b2404: movk x17, #0xcda1, lsl #48
fffffff0084b2408: pacda x16, x17
fffffff0084b240c: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b2410: mov x0, x20
fffffff0084b2414: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b2418: mov x0, x19
fffffff0084b241c: ldp x29, x30, [sp, #16]
fffffff0084b2420: ldp x20, x19, [sp], #32
fffffff0084b2424: retab
fffffff0084b2428: bti c
fffffff0084b242c: pacibsp
fffffff0084b2430: stp x20, x19, [sp, #-32]!
fffffff0084b2434: stp x29, x30, [sp, #16]
fffffff0084b2438: add x29, sp, #0x10
fffffff0084b243c: mov x19, x0
fffffff0084b2440: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2444: add x20, x20, #0xcb0                   ; ADDR @0xfffffff00b3fbcb0
fffffff0084b2448: mov x1, x20
fffffff0084b244c: bl 0xfffffff0084fc9bc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa60
fffffff0084b2450: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b2454: add x16, x16, #0x760                   ; ADDR @0xfffffff007dfe760
fffffff0084b2458: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe770
fffffff0084b245c: mov x17, x0
fffffff0084b2460: movk x17, #0xcda1, lsl #48
fffffff0084b2464: pacda x16, x17
fffffff0084b2468: str x16, [x0]                          ; MEM @0xfffffff007e11e60
fffffff0084b246c: mov x0, x20
fffffff0084b2470: bl 0xfffffff0084fc9dc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xa80
fffffff0084b2474: mov x0, x19
fffffff0084b2478: ldp x29, x30, [sp, #16]
fffffff0084b247c: ldp x20, x19, [sp], #32
fffffff0084b2480: retab
fffffff0084b2484: bti c
fffffff0084b2488: ldr w3, [x0, #144]                     ; MEM @0xfffffff007e11ef0 = 0x2000000015fff1
fffffff0084b248c: cmp w1, w3
fffffff0084b2490: b.cs 0xfffffff0084b24e8                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x7a0
fffffff0084b2494: ldr x2, [x0, #152]                     ; MEM @0xfffffff007e11ef8 = 0x0
fffffff0084b2498: ubfiz x8, x1, #2, #32
fffffff0084b249c: cmp x8, w8, sxtw
fffffff0084b24a0: add x9, x2, w8, sxtw
fffffff0084b24a4: add x16, x2, x8
fffffff0084b24a8: movk x16, #0x2bad, lsl #48
fffffff0084b24ac: csel x9, x9, x16, eq
fffffff0084b24b0: ldr x0, [x0, #136]                     ; MEM @0xfffffff007e11ee8 = 0x0
fffffff0084b24b4: ldr w1, [x9]
fffffff0084b24b8: ldr x16, [x0]
fffffff0084b24bc: mov x17, x0
fffffff0084b24c0: movk x17, #0xcda1, lsl #48
fffffff0084b24c4: autda x16, x17
fffffff0084b24c8: mov x17, #0x548
fffffff0084b24cc: add x16, x16, x17
fffffff0084b24d0: ldr x8, [x16]
fffffff0084b24d4: mov x4, x16
fffffff0084b24d8: mov x16, x8
fffffff0084b24dc: mov x17, x4
fffffff0084b24e0: movk x17, #0x3b40, lsl #48
fffffff0084b24e4: braa x16, x17
fffffff0084b24e8: mov x0, #0x0
fffffff0084b24ec: ret
fffffff0084b24f0: bti c
fffffff0084b24f4: ldr w3, [x0, #144]
fffffff0084b24f8: cmp w1, w3
fffffff0084b24fc: b.cs 0xfffffff0084b2554                ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x80c
fffffff0084b2500: ldr x2, [x0, #152]
fffffff0084b2504: ubfiz x8, x1, #2, #32
fffffff0084b2508: cmp x8, w8, sxtw
fffffff0084b250c: add x9, x2, w8, sxtw
fffffff0084b2510: add x16, x2, x8
fffffff0084b2514: movk x16, #0x2bad, lsl #48
fffffff0084b2518: csel x9, x9, x16, eq
fffffff0084b251c: ldr x0, [x0, #136]
fffffff0084b2520: ldr w1, [x9]
fffffff0084b2524: ldr x16, [x0]
fffffff0084b2528: mov x17, x0
fffffff0084b252c: movk x17, #0xcda1, lsl #48
fffffff0084b2530: autda x16, x17
fffffff0084b2534: mov x17, #0x550
fffffff0084b2538: add x16, x16, x17
fffffff0084b253c: ldr x8, [x16]
fffffff0084b2540: mov x4, x16
fffffff0084b2544: mov x16, x8
fffffff0084b2548: mov x17, x4
fffffff0084b254c: movk x17, #0x7545, lsl #48
fffffff0084b2550: braa x16, x17
fffffff0084b2554: mov x0, #0x0
fffffff0084b2558: ret
fffffff0084b255c: bti c
fffffff0084b2560: cbz x1, 0xfffffff0084b25a4             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x85c
fffffff0084b2564: ldr x8, [x0, #136]
fffffff0084b2568: ldr x2, [x0, #152]
fffffff0084b256c: ldr w3, [x0, #144]
fffffff0084b2570: ldr x16, [x8]
fffffff0084b2574: mov x17, x8
fffffff0084b2578: movk x17, #0xcda1, lsl #48
fffffff0084b257c: autda x16, x17
fffffff0084b2580: mov x17, #0x558
fffffff0084b2584: add x16, x16, x17
fffffff0084b2588: ldr x9, [x16]
fffffff0084b258c: mov x4, x16
fffffff0084b2590: mov x16, x9
fffffff0084b2594: mov x0, x8
fffffff0084b2598: mov x17, x4
fffffff0084b259c: movk x17, #0x94bd, lsl #48
fffffff0084b25a0: braa x16, x17
fffffff0084b25a4: mov x0, #0x0
fffffff0084b25a8: ret
fffffff0084b25ac: bti c
fffffff0084b25b0: cbz x1, 0xfffffff0084b25f4             ; __ZN10AppleARMIO17getIODeviceClocksEPjbj+0x8ac
fffffff0084b25b4: ldr x8, [x0, #136]
fffffff0084b25b8: ldr x2, [x0, #152]
fffffff0084b25bc: ldr w3, [x0, #144]
fffffff0084b25c0: ldr x16, [x8]
fffffff0084b25c4: mov x17, x8
fffffff0084b25c8: movk x17, #0xcda1, lsl #48
fffffff0084b25cc: autda x16, x17
fffffff0084b25d0: mov x17, #0x560
fffffff0084b25d4: add x16, x16, x17
fffffff0084b25d8: ldr x9, [x16]
fffffff0084b25dc: mov x4, x16
fffffff0084b25e0: mov x16, x9
fffffff0084b25e4: mov x0, x8
fffffff0084b25e8: mov x17, x4
fffffff0084b25ec: movk x17, #0xf202, lsl #48
fffffff0084b25f0: braa x16, x17
fffffff0084b25f4: mov x0, #0x0
fffffff0084b25f8: ret
fffffff0084b25fc: bti c
fffffff0084b2600: ldr w8, [x0, #160]
fffffff0084b2604: cmp w2, w8
fffffff0084b2608: b.cs 0xfffffff0084b269c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0xa0
fffffff0084b260c: sub w8, w1, #0x5
fffffff0084b2610: cmp w8, #0x3
fffffff0084b2614: b.cs 0xfffffff0084b26a8                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0xac
fffffff0084b2618: ubfiz x8, x8, #2, #32
fffffff0084b261c: adrp x9, 0xfffffff00715f000            ; page @0xfffffff00715f000
fffffff0084b2620: add x9, x9, #0x780                     ; DATA __PRELINK_TEXT,__text @0xfffffff00715f780+0x153780
fffffff0084b2624: cmp x8, w8, sxtw
fffffff0084b2628: add x10, x9, w8, sxtw
fffffff0084b262c: add x16, x9, x8
fffffff0084b2630: movk x16, #0x2bad, lsl #48
fffffff0084b2634: csel x10, x10, x16, eq
fffffff0084b2638: ldr x8, [x0, #168]
fffffff0084b263c: ubfiz x9, x2, #2, #32
fffffff0084b2640: cmp x9, w9, sxtw
fffffff0084b2644: add x11, x8, w9, sxtw
fffffff0084b2648: add x16, x8, x9
fffffff0084b264c: movk x16, #0x2bad, lsl #48
fffffff0084b2650: csel x11, x11, x16, eq
fffffff0084b2654: ldr w2, [x10]
fffffff0084b2658: ldr x0, [x0, #136]
fffffff0084b265c: ldr w1, [x11]
fffffff0084b2660: ldr x16, [x0]
fffffff0084b2664: mov x17, x0
fffffff0084b2668: movk x17, #0xcda1, lsl #48
fffffff0084b266c: autda x16, x17
fffffff0084b2670: mov x17, #0x568
fffffff0084b2674: add x16, x16, x17
fffffff0084b2678: ldr x8, [x16]
fffffff0084b267c: mov x3, x16
fffffff0084b2680: mov x16, x8
fffffff0084b2684: eor x17, x30, x30, lsl #1
fffffff0084b2688: tbz x17, #62, 0xfffffff0084b2690
fffffff0084b268c: brk #0xc471
fffffff0084b2690: mov x17, x3
fffffff0084b2694: movk x17, #0x61db, lsl #48
fffffff0084b2698: braa x16, x17
fffffff0084b269c: mov w0, #0x2c7
fffffff0084b26a0: movk w0, #0xe000, lsl #16
fffffff0084b26a4: ret
fffffff0084b26a8: pacibsp
fffffff0084b26ac: stp x29, x30, [sp, #-16]!
fffffff0084b26b0: mov x29, sp
fffffff0084b26b4: bl 0xfffffff0084f8c2c                  ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj.cold.1
fffffff0084b26b8: bti c
fffffff0084b26bc: ldr w8, [x0, #232]
fffffff0084b26c0: cmp w1, w8
fffffff0084b26c4: b.cs 0xfffffff0084b2734                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x138
fffffff0084b26c8: ldr x8, [x0, #224]
fffffff0084b26cc: ubfiz x9, x1, #2, #32
fffffff0084b26d0: cmp x9, w9, sxtw
fffffff0084b26d4: add x10, x8, w9, sxtw
fffffff0084b26d8: add x16, x8, x9
fffffff0084b26dc: movk x16, #0x2bad, lsl #48
fffffff0084b26e0: csel x10, x10, x16, eq
fffffff0084b26e4: ldr w9, [x10]
fffffff0084b26e8: lsr w8, w9, #28
fffffff0084b26ec: cmn w2, #0x1
fffffff0084b26f0: csel w3, w8, w2, eq
fffffff0084b26f4: ldr x8, [x0, #136]
fffffff0084b26f8: ldr x2, [x0, #240]
fffffff0084b26fc: ldr x16, [x8]
fffffff0084b2700: mov x17, x8
fffffff0084b2704: movk x17, #0xcda1, lsl #48
fffffff0084b2708: autda x16, x17
fffffff0084b270c: mov x17, #0x588
fffffff0084b2710: add x16, x16, x17
fffffff0084b2714: ldr x10, [x16]
fffffff0084b2718: mov x4, x16
fffffff0084b271c: and w1, w9, #0xfffffff
fffffff0084b2720: mov x16, x10
fffffff0084b2724: mov x0, x8
fffffff0084b2728: mov x17, x4
fffffff0084b272c: movk x17, #0xb37c, lsl #48
fffffff0084b2730: braa x16, x17
fffffff0084b2734: mov w0, #0x2c7
fffffff0084b2738: movk w0, #0xe000, lsl #16
fffffff0084b273c: ret
fffffff0084b2740: bti c
fffffff0084b2744: ldr w8, [x0, #216]
fffffff0084b2748: cmp w2, w8
fffffff0084b274c: b.cs 0xfffffff0084b27d0                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x1d4
fffffff0084b2750: cmp w1, #0x0
fffffff0084b2754: mov w8, #0x80000000
fffffff0084b2758: csel w8, wzr, w8, eq
fffffff0084b275c: ldr x9, [x0, #208]
fffffff0084b2760: ubfiz x10, x2, #2, #32
fffffff0084b2764: cmp x10, w10, sxtw
fffffff0084b2768: add x11, x9, w10, sxtw
fffffff0084b276c: add x16, x9, x10
fffffff0084b2770: movk x16, #0x2bad, lsl #48
fffffff0084b2774: csel x11, x11, x16, eq
fffffff0084b2778: bfxil w8, w3, #0, #31
fffffff0084b277c: ldr w10, [x11]
fffffff0084b2780: lsr w9, w10, #28
fffffff0084b2784: cmn w4, #0x1
fffffff0084b2788: csel w4, w9, w4, eq
fffffff0084b278c: ldr x9, [x0, #136]
fffffff0084b2790: ldr x3, [x0, #240]
fffffff0084b2794: ldr x16, [x9]
fffffff0084b2798: mov x17, x9
fffffff0084b279c: movk x17, #0xcda1, lsl #48
fffffff0084b27a0: autda x16, x17
fffffff0084b27a4: mov x17, #0x580
fffffff0084b27a8: add x16, x16, x17
fffffff0084b27ac: ldr x11, [x16]
fffffff0084b27b0: mov x5, x16
fffffff0084b27b4: and w1, w10, #0xfffffff
fffffff0084b27b8: mov x16, x11
fffffff0084b27bc: mov x0, x9
fffffff0084b27c0: mov x2, x8
fffffff0084b27c4: mov x17, x5
fffffff0084b27c8: movk x17, #0xd7c0, lsl #48
fffffff0084b27cc: braa x16, x17
fffffff0084b27d0: mov w0, #0x2c7
fffffff0084b27d4: movk w0, #0xe000, lsl #16
fffffff0084b27d8: ret
fffffff0084b27dc: bti c
fffffff0084b27e0: ldr w9, [x0, #216]
fffffff0084b27e4: cmp w2, w9
fffffff0084b27e8: b.cs 0xfffffff0084b2858                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x25c
fffffff0084b27ec: mov x8, x1
fffffff0084b27f0: ldr x9, [x0, #208]
fffffff0084b27f4: ubfiz x10, x2, #2, #32
fffffff0084b27f8: cmp x10, w10, sxtw
fffffff0084b27fc: add x11, x9, w10, sxtw
fffffff0084b2800: add x16, x9, x10
fffffff0084b2804: movk x16, #0x2bad, lsl #48
fffffff0084b2808: csel x11, x11, x16, eq
fffffff0084b280c: ldr w9, [x11]
fffffff0084b2810: lsr w10, w9, #28
fffffff0084b2814: cmn w3, #0x1
fffffff0084b2818: csel w3, w10, w3, eq
fffffff0084b281c: ldr x0, [x0, #136]
fffffff0084b2820: ldr x16, [x0]
fffffff0084b2824: mov x17, x0
fffffff0084b2828: movk x17, #0xcda1, lsl #48
fffffff0084b282c: autda x16, x17
fffffff0084b2830: mov x17, #0x590
fffffff0084b2834: add x16, x16, x17
fffffff0084b2838: ldr x10, [x16]
fffffff0084b283c: mov x4, x16
fffffff0084b2840: and w1, w9, #0xfffffff
fffffff0084b2844: mov x16, x10
fffffff0084b2848: mov x2, x8
fffffff0084b284c: mov x17, x4
fffffff0084b2850: movk x17, #0xfe9f, lsl #48
fffffff0084b2854: braa x16, x17
fffffff0084b2858: mov w0, #0x2c7
fffffff0084b285c: movk w0, #0xe000, lsl #16
fffffff0084b2860: ret
fffffff0084b2864: bti c
fffffff0084b2868: ldr w8, [x0, #160]
fffffff0084b286c: cmp w2, w8
fffffff0084b2870: b.cs 0xfffffff0084b2968                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x36c
fffffff0084b2874: pacibsp
fffffff0084b2878: stp x22, x21, [sp, #-48]!
fffffff0084b287c: stp x20, x19, [sp, #16]
fffffff0084b2880: stp x29, x30, [sp, #32]
fffffff0084b2884: add x29, sp, #0x20
fffffff0084b2888: mov x21, x2
fffffff0084b288c: mov x19, x1
fffffff0084b2890: mov x20, x0
fffffff0084b2894: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2898: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b289c: ldrb w8, [x8, #1]
fffffff0084b28a0: tbz w8, #2, 0xfffffff0084b28f4
fffffff0084b28a4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b28a8: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b28ac: ldr w8, [x8]
fffffff0084b28b0: tst w8, #0xfffffff7
fffffff0084b28b4: b.eq 0xfffffff0084b28f4                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x2f8
fffffff0084b28b8: mov w4, w19
fffffff0084b28bc: ldr x8, [x20, #168]
fffffff0084b28c0: mov w2, w21
fffffff0084b28c4: mov x9, x21
fffffff0084b28c8: ubfiz x9, x9, #2, #32
fffffff0084b28cc: cmp x9, w9, sxtw
fffffff0084b28d0: add x10, x8, w9, sxtw
fffffff0084b28d4: add x16, x8, x9
fffffff0084b28d8: movk x16, #0x2bad, lsl #48
fffffff0084b28dc: csel x10, x10, x16, eq
fffffff0084b28e0: ldr w3, [x10]
fffffff0084b28e4: mov w0, #0x5070000
fffffff0084b28e8: mov x1, x20
fffffff0084b28ec: mov x5, #0x0
fffffff0084b28f0: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b28f4: ldr x8, [x20, #168]
fffffff0084b28f8: ubfiz x9, x21, #2, #32
fffffff0084b28fc: cmp x9, w9, sxtw
fffffff0084b2900: add x10, x8, w9, sxtw
fffffff0084b2904: add x16, x8, x9
fffffff0084b2908: movk x16, #0x2bad, lsl #48
fffffff0084b290c: csel x10, x10, x16, eq
fffffff0084b2910: ldr x0, [x20, #136]
fffffff0084b2914: ldr w1, [x10]
fffffff0084b2918: ldr x16, [x0]
fffffff0084b291c: mov x17, x0
fffffff0084b2920: movk x17, #0xcda1, lsl #48
fffffff0084b2924: autda x16, x17
fffffff0084b2928: mov x17, #0x568
fffffff0084b292c: add x16, x16, x17
fffffff0084b2930: ldr x8, [x16]
fffffff0084b2934: mov x3, x16
fffffff0084b2938: mov x16, x8
fffffff0084b293c: mov x2, x19
fffffff0084b2940: ldp x29, x30, [sp, #32]
fffffff0084b2944: ldp x20, x19, [sp, #16]
fffffff0084b2948: ldp x22, x21, [sp], #48
fffffff0084b294c: autibsp
fffffff0084b2950: eor x17, x30, x30, lsl #1
fffffff0084b2954: tbz x17, #62, 0xfffffff0084b295c
fffffff0084b2958: brk #0xc471
fffffff0084b295c: mov x17, x3
fffffff0084b2960: movk x17, #0x61db, lsl #48
fffffff0084b2964: braa x16, x17
fffffff0084b2968: mov w0, #0x2c7
fffffff0084b296c: movk w0, #0xe000, lsl #16
fffffff0084b2970: ret
fffffff0084b2974: bti c
fffffff0084b2978: ldr w8, [x0, #176]
fffffff0084b297c: cmp w3, w8
fffffff0084b2980: b.cs 0xfffffff0084b2a84                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x488
fffffff0084b2984: pacibsp
fffffff0084b2988: stp x22, x21, [sp, #-48]!
fffffff0084b298c: stp x20, x19, [sp, #16]
fffffff0084b2990: stp x29, x30, [sp, #32]
fffffff0084b2994: add x29, sp, #0x20
fffffff0084b2998: mov x21, x3
fffffff0084b299c: mov x19, x2
fffffff0084b29a0: mov x20, x1
fffffff0084b29a4: mov x22, x0
fffffff0084b29a8: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b29ac: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b29b0: ldrb w8, [x8, #1]
fffffff0084b29b4: tbz w8, #2, 0xfffffff0084b2a0c
fffffff0084b29b8: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b29bc: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b29c0: ldr w8, [x8]
fffffff0084b29c4: tst w8, #0xfffffff7
fffffff0084b29c8: b.eq 0xfffffff0084b2a0c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x410
fffffff0084b29cc: mov w4, w20
fffffff0084b29d0: ldr x8, [x22, #184]
fffffff0084b29d4: mov w2, w21
fffffff0084b29d8: mov x9, x21
fffffff0084b29dc: ubfiz x9, x9, #2, #32
fffffff0084b29e0: cmp x9, w9, sxtw
fffffff0084b29e4: add x10, x8, w9, sxtw
fffffff0084b29e8: add x16, x8, x9
fffffff0084b29ec: movk x16, #0x2bad, lsl #48
fffffff0084b29f0: csel x10, x10, x16, eq
fffffff0084b29f4: ldr w3, [x10]
fffffff0084b29f8: mov w0, #0x4
fffffff0084b29fc: movk w0, #0x507, lsl #16
fffffff0084b2a00: mov x1, x22
fffffff0084b2a04: mov x5, #0x0
fffffff0084b2a08: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b2a0c: ldr x8, [x22, #184]
fffffff0084b2a10: ubfiz x9, x21, #2, #32
fffffff0084b2a14: cmp x9, w9, sxtw
fffffff0084b2a18: add x10, x8, w9, sxtw
fffffff0084b2a1c: add x16, x8, x9
fffffff0084b2a20: movk x16, #0x2bad, lsl #48
fffffff0084b2a24: csel x10, x10, x16, eq
fffffff0084b2a28: ldr x0, [x22, #136]
fffffff0084b2a2c: ldr w1, [x10]
fffffff0084b2a30: ldr x16, [x0]
fffffff0084b2a34: mov x17, x0
fffffff0084b2a38: movk x17, #0xcda1, lsl #48
fffffff0084b2a3c: autda x16, x17
fffffff0084b2a40: mov x17, #0x570
fffffff0084b2a44: add x16, x16, x17
fffffff0084b2a48: ldr x8, [x16]
fffffff0084b2a4c: mov x4, x16
fffffff0084b2a50: mov x16, x8
fffffff0084b2a54: mov x2, x20
fffffff0084b2a58: mov x3, x19
fffffff0084b2a5c: ldp x29, x30, [sp, #32]
fffffff0084b2a60: ldp x20, x19, [sp, #16]
fffffff0084b2a64: ldp x22, x21, [sp], #48
fffffff0084b2a68: autibsp
fffffff0084b2a6c: eor x17, x30, x30, lsl #1
fffffff0084b2a70: tbz x17, #62, 0xfffffff0084b2a78
fffffff0084b2a74: brk #0xc471
fffffff0084b2a78: mov x17, x4
fffffff0084b2a7c: movk x17, #0x17da, lsl #48
fffffff0084b2a80: braa x16, x17
fffffff0084b2a84: mov w0, #0x2c7
fffffff0084b2a88: movk w0, #0xe000, lsl #16
fffffff0084b2a8c: ret
fffffff0084b2a90: bti c
fffffff0084b2a94: ldr w8, [x0, #192]
fffffff0084b2a98: cmp w2, w8
fffffff0084b2a9c: b.cs 0xfffffff0084b2af8                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x4fc
fffffff0084b2aa0: pacibsp
fffffff0084b2aa4: stp x22, x21, [sp, #-48]!
fffffff0084b2aa8: stp x20, x19, [sp, #16]
fffffff0084b2aac: stp x29, x30, [sp, #32]
fffffff0084b2ab0: add x29, sp, #0x20
fffffff0084b2ab4: mov x19, x1
fffffff0084b2ab8: mov x20, x0
fffffff0084b2abc: ldr x8, [x0, #200]
fffffff0084b2ac0: add x8, x8, #0x4
fffffff0084b2ac4: cbz w2, 0xfffffff0084b2b04             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x508
fffffff0084b2ac8: ldr w9, [x8]
fffffff0084b2acc: add w9, w9, #0x1
fffffff0084b2ad0: ubfiz x9, x9, #2, #32
fffffff0084b2ad4: cmp x9, w9, sxtw
fffffff0084b2ad8: add x21, x8, w9, sxtw
fffffff0084b2adc: add x16, x8, x9
fffffff0084b2ae0: movk x16, #0x2bad, lsl #48
fffffff0084b2ae4: csel x21, x21, x16, eq
fffffff0084b2ae8: mov x8, x21
fffffff0084b2aec: sub w2, w2, #0x1
fffffff0084b2af0: cbnz w2, 0xfffffff0084b2ac8            ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x4cc
fffffff0084b2af4: b 0xfffffff0084b2b08                   ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x50c
fffffff0084b2af8: mov w0, #0x2c7
fffffff0084b2afc: movk w0, #0xe000, lsl #16
fffffff0084b2b00: ret
fffffff0084b2b04: mov x21, x8
fffffff0084b2b08: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2b0c: ldr x8, [x8, #2208]                    ; MEM @0xfffffff007e138a0 = 0x100000042ebad8
fffffff0084b2b10: ldrb w8, [x8, #1]
fffffff0084b2b14: tbz w8, #2, 0xfffffff0084b2b4c
fffffff0084b2b18: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2b1c: ldr x8, [x8, #2304]                    ; MEM @0xfffffff007e13900 = 0x10000004364a20
fffffff0084b2b20: ldr w8, [x8]
fffffff0084b2b24: tst w8, #0xfffffff7
fffffff0084b2b28: b.eq 0xfffffff0084b2b4c                ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x550
fffffff0084b2b2c: mov w4, w19
fffffff0084b2b30: mov w0, #0x8
fffffff0084b2b34: movk w0, #0x507, lsl #16
fffffff0084b2b38: mov x1, x20
fffffff0084b2b3c: mov w2, #0xffffffff
fffffff0084b2b40: mov x3, #0x0
fffffff0084b2b44: mov x5, #0x0
fffffff0084b2b48: bl 0xfffffff0084fcadc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xb80
fffffff0084b2b4c: ldr x0, [x20, #136]
fffffff0084b2b50: ldr x16, [x0]
fffffff0084b2b54: mov x17, x0
fffffff0084b2b58: movk x17, #0xcda1, lsl #48
fffffff0084b2b5c: autda x16, x17
fffffff0084b2b60: mov x17, #0x578
fffffff0084b2b64: add x16, x16, x17
fffffff0084b2b68: ldr x8, [x16]
fffffff0084b2b6c: mov x3, x16
fffffff0084b2b70: mov x16, x8
fffffff0084b2b74: mov x1, x21
fffffff0084b2b78: mov x2, x19
fffffff0084b2b7c: ldp x29, x30, [sp, #32]
fffffff0084b2b80: ldp x20, x19, [sp, #16]
fffffff0084b2b84: ldp x22, x21, [sp], #48
fffffff0084b2b88: autibsp
fffffff0084b2b8c: eor x17, x30, x30, lsl #1
fffffff0084b2b90: tbz x17, #62, 0xfffffff0084b2b98
fffffff0084b2b94: brk #0xc471
fffffff0084b2b98: mov x17, x3
fffffff0084b2b9c: movk x17, #0x1565, lsl #48
fffffff0084b2ba0: braa x16, x17
fffffff0084b2ba4: bti c
fffffff0084b2ba8: pacibsp
fffffff0084b2bac: stp x22, x21, [sp, #-48]!
fffffff0084b2bb0: stp x20, x19, [sp, #16]
fffffff0084b2bb4: stp x29, x30, [sp, #32]
fffffff0084b2bb8: add x29, sp, #0x20
fffffff0084b2bbc: mov x19, x2
fffffff0084b2bc0: mov x20, x1
fffffff0084b2bc4: mov x21, x0
fffffff0084b2bc8: bl 0xfffffff0084fc27c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x320
fffffff0084b2bcc: tbz w0, #0, 0xfffffff0084b2be4
fffffff0084b2bd0: mov w0, #0x1
fffffff0084b2bd4: ldp x29, x30, [sp, #32]
fffffff0084b2bd8: ldp x20, x19, [sp, #16]
fffffff0084b2bdc: ldp x22, x21, [sp], #48
fffffff0084b2be0: retab
fffffff0084b2be4: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2be8: ldr x8, [x8, #2064]                    ; MEM @0xfffffff007e13810 = 0x10000000d546c0
fffffff0084b2bec: add x3, x8, #0x210
fffffff0084b2bf0: ldr x16, [x8, #528]
fffffff0084b2bf4: mov x0, x21
fffffff0084b2bf8: mov x1, x20
fffffff0084b2bfc: mov x2, x19
fffffff0084b2c00: ldp x29, x30, [sp, #32]
fffffff0084b2c04: ldp x20, x19, [sp, #16]
fffffff0084b2c08: ldp x22, x21, [sp], #48
fffffff0084b2c0c: autibsp
fffffff0084b2c10: eor x17, x30, x30, lsl #1
fffffff0084b2c14: tbz x17, #62, 0xfffffff0084b2c1c
fffffff0084b2c18: brk #0xc471
fffffff0084b2c1c: mov x17, x3
fffffff0084b2c20: movk x17, #0x617d, lsl #48
fffffff0084b2c24: braa x16, x17
fffffff0084b2c28: bti c
fffffff0084b2c2c: ret
fffffff0084b2c30: bti c
fffffff0084b2c34: pacibsp
fffffff0084b2c38: stp x22, x21, [sp, #-48]!
fffffff0084b2c3c: stp x20, x19, [sp, #16]
fffffff0084b2c40: stp x29, x30, [sp, #32]
fffffff0084b2c44: add x29, sp, #0x20
fffffff0084b2c48: mov x19, x0
fffffff0084b2c4c: ldr x16, [x0]
fffffff0084b2c50: mov x17, x0
fffffff0084b2c54: movk x17, #0xcda1, lsl #48
fffffff0084b2c58: autda x16, x17
fffffff0084b2c5c: mov x17, #0x3d8
fffffff0084b2c60: add x16, x16, x17
fffffff0084b2c64: ldr x8, [x16]
fffffff0084b2c68: movk x16, #0xe213, lsl #48
fffffff0084b2c6c: blraa x8, x16
fffffff0084b2c70: cbnz x0, 0xfffffff0084b2cfc            ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x700
fffffff0084b2c74: adrp x21, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b2c78: add x21, x21, #0xc88                   ; ADDR @0xfffffff00b3fbc88
fffffff0084b2c7c: mov x20, x19
fffffff0084b2c80: ldr x16, [x20]
fffffff0084b2c84: mov x17, x20
fffffff0084b2c88: movk x17, #0xcda1, lsl #48
fffffff0084b2c8c: autda x16, x17
fffffff0084b2c90: mov x17, #0x370
fffffff0084b2c94: add x16, x16, x17
fffffff0084b2c98: ldr x8, [x16]
fffffff0084b2c9c: mov x0, x20
fffffff0084b2ca0: movk x16, #0x93b7, lsl #48
fffffff0084b2ca4: blraa x8, x16
fffffff0084b2ca8: cbz x0, 0xfffffff0084b2d10             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x714
fffffff0084b2cac: mov x20, x0
fffffff0084b2cb0: mov x1, x21
fffffff0084b2cb4: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2cb8: cbz x0, 0xfffffff0084b2c80             ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x684
fffffff0084b2cbc: ldr x16, [x20]
fffffff0084b2cc0: mov x17, x20
fffffff0084b2cc4: movk x17, #0xcda1, lsl #48
fffffff0084b2cc8: autda x16, x17
fffffff0084b2ccc: mov x17, #0x3c8
fffffff0084b2cd0: add x16, x16, x17
fffffff0084b2cd4: ldr x8, [x16]
fffffff0084b2cd8: mov x0, x20
fffffff0084b2cdc: mov w1, #0x0
fffffff0084b2ce0: movk x16, #0x6c99, lsl #48
fffffff0084b2ce4: blraa x8, x16
fffffff0084b2ce8: mov x2, x0
fffffff0084b2cec: adrp x1, 0xfffffff007162000            ; page @0xfffffff007162000
fffffff0084b2cf0: add x1, x1, #0x2ae                     ; STR "reg" @0xfffffff0071622ae
fffffff0084b2cf4: mov x0, x19
fffffff0084b2cf8: bl 0xfffffff0084fc29c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x340
fffffff0084b2cfc: mov w0, #0x0
fffffff0084b2d00: ldp x29, x30, [sp, #32]
fffffff0084b2d04: ldp x20, x19, [sp, #16]
fffffff0084b2d08: ldp x22, x21, [sp], #48
fffffff0084b2d0c: retab
fffffff0084b2d10: mov w0, #0x2bc
fffffff0084b2d14: movk w0, #0xe000, lsl #16
fffffff0084b2d18: b 0xfffffff0084b2d00                   ; __ZN16AppleARMIODevice19setDevicePowerStateENS_16DevicePowerStateEj+0x704
fffffff0084b2d1c: bti c
fffffff0084b2d20: pacibsp
fffffff0084b2d24: stp x20, x19, [sp, #-32]!
fffffff0084b2d28: stp x29, x30, [sp, #16]
fffffff0084b2d2c: add x29, sp, #0x10
fffffff0084b2d30: mov x19, x1
fffffff0084b2d34: mov x20, x0
fffffff0084b2d38: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2d3c: ldr x8, [x8, #2192]                    ; MEM @0xfffffff007e13890 = 0x100000043647e8
fffffff0084b2d40: ldr x2, [x8]
fffffff0084b2d44: ldr x16, [x0]
fffffff0084b2d48: mov x17, x0
fffffff0084b2d4c: movk x17, #0xcda1, lsl #48
fffffff0084b2d50: autda x16, x17
fffffff0084b2d54: mov x17, #0x130
fffffff0084b2d58: add x16, x16, x17
fffffff0084b2d5c: ldr x8, [x16]
fffffff0084b2d60: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2d64: add x1, x1, #0xd19                     ; STR "dma-coherent" @0xfffffff007163d19
fffffff0084b2d68: mov w3, #0x3
fffffff0084b2d6c: movk x16, #0xa20f, lsl #48
fffffff0084b2d70: blraa x8, x16
fffffff0084b2d74: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2d78: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084b2d7c: ldr x1, [x8]
fffffff0084b2d80: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2d84: cbz x0, 0xfffffff0084b2dd0             ; __ZN16AppleARMIODevice13isDMACoherentEj+0xb4
fffffff0084b2d88: lsl w1, w19, #2
fffffff0084b2d8c: ldr x16, [x0]
fffffff0084b2d90: mov x17, x0
fffffff0084b2d94: movk x17, #0xcda1, lsl #48
fffffff0084b2d98: autda x16, x17
fffffff0084b2d9c: ldr x8, [x16, #224]!
fffffff0084b2da0: mov w2, #0x4
fffffff0084b2da4: movk x16, #0xaf97, lsl #48
fffffff0084b2da8: blraa x8, x16
fffffff0084b2dac: cbz x0, 0xfffffff0084b2dc0             ; __ZN16AppleARMIODevice13isDMACoherentEj+0xa4
fffffff0084b2db0: ldr w8, [x0]
fffffff0084b2db4: cbz w8, 0xfffffff0084b2dc0             ; __ZN16AppleARMIODevice13isDMACoherentEj+0xa4
fffffff0084b2db8: mov w0, #0x1
fffffff0084b2dbc: b 0xfffffff0084b2dc4                   ; __ZN16AppleARMIODevice13isDMACoherentEj+0xa8
fffffff0084b2dc0: mov w0, #0x0
fffffff0084b2dc4: ldp x29, x30, [sp, #16]
fffffff0084b2dc8: ldp x20, x19, [sp], #32
fffffff0084b2dcc: retab
fffffff0084b2dd0: ldr x0, [x20, #136]
fffffff0084b2dd4: ldr x16, [x0]
fffffff0084b2dd8: mov x17, x0
fffffff0084b2ddc: movk x17, #0xcda1, lsl #48
fffffff0084b2de0: autda x16, x17
fffffff0084b2de4: mov x17, #0x5d0
fffffff0084b2de8: add x16, x16, x17
fffffff0084b2dec: ldr x8, [x16]
fffffff0084b2df0: mov x3, x16
fffffff0084b2df4: mov x16, x8
fffffff0084b2df8: mov x1, x20
fffffff0084b2dfc: mov x2, x19
fffffff0084b2e00: ldp x29, x30, [sp, #16]
fffffff0084b2e04: ldp x20, x19, [sp], #32
fffffff0084b2e08: autibsp
fffffff0084b2e0c: eor x17, x30, x30, lsl #1
fffffff0084b2e10: tbz x17, #62, 0xfffffff0084b2e18
fffffff0084b2e14: brk #0xc471
fffffff0084b2e18: mov x17, x3
fffffff0084b2e1c: movk x17, #0x74d5, lsl #48
fffffff0084b2e20: braa x16, x17
fffffff0084b2e24: bti c
fffffff0084b2e28: pacibsp
fffffff0084b2e2c: stp x24, x23, [sp, #-64]!
fffffff0084b2e30: stp x22, x21, [sp, #16]
fffffff0084b2e34: stp x20, x19, [sp, #32]
fffffff0084b2e38: stp x29, x30, [sp, #48]
fffffff0084b2e3c: add x29, sp, #0x30
fffffff0084b2e40: mov x8, x2
fffffff0084b2e44: mov x21, x1
fffffff0084b2e48: mov x20, x0
fffffff0084b2e4c: adrp x9, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2e50: ldr x9, [x9, #2152]                    ; MEM @0xfffffff007e13868 = 0x10000000d8d208
fffffff0084b2e54: add x10, x9, #0x260
fffffff0084b2e58: ldr x9, [x9, #608]
fffffff0084b2e5c: adrp x11, 0xfffffff007e13000           ; page @0xfffffff007e13000
fffffff0084b2e60: ldr x11, [x11, #2192]                  ; MEM @0xfffffff007e13890 = 0x100000043647e8
fffffff0084b2e64: ldr x2, [x11]
fffffff0084b2e68: mov x1, x8
fffffff0084b2e6c: mov x17, x10
fffffff0084b2e70: movk x17, #0x550c, lsl #48
fffffff0084b2e74: blraa x9, x17
fffffff0084b2e78: mov x19, x0
fffffff0084b2e7c: cbz w0, 0xfffffff0084b3384             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b2e80: str x21, [x20, #136]
fffffff0084b2e84: ldr x16, [x20]
fffffff0084b2e88: mov x24, x20
fffffff0084b2e8c: movk x24, #0xcda1, lsl #48
fffffff0084b2e90: mov x17, x20
fffffff0084b2e94: movk x17, #0xcda1, lsl #48
fffffff0084b2e98: autda x16, x17
fffffff0084b2e9c: mov x17, #0x118
fffffff0084b2ea0: add x16, x16, x17
fffffff0084b2ea4: ldr x8, [x16]
fffffff0084b2ea8: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2eac: add x1, x1, #0xd26                     ; STR "clock-ids" @0xfffffff007163d26
fffffff0084b2eb0: mov x0, x20
fffffff0084b2eb4: movk x16, #0x37a5, lsl #48
fffffff0084b2eb8: blraa x8, x16
fffffff0084b2ebc: adrp x8, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b2ec0: ldr x8, [x8, #1952]                    ; MEM @0xfffffff007e137a0 = 0x10000000d8d798
fffffff0084b2ec4: ldr x21, [x8]
fffffff0084b2ec8: mov x1, x21
fffffff0084b2ecc: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2ed0: cbz x0, 0xfffffff0084b2f40             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x11c
fffffff0084b2ed4: mov x22, x0
fffffff0084b2ed8: ldr x16, [x0]
fffffff0084b2edc: mov x17, x0
fffffff0084b2ee0: movk x17, #0xcda1, lsl #48
fffffff0084b2ee4: autda x16, x17
fffffff0084b2ee8: ldr x8, [x16, #32]!
fffffff0084b2eec: movk x16, #0x2e4a, lsl #48
fffffff0084b2ef0: blraa x8, x16
fffffff0084b2ef4: ldr x16, [x22]
fffffff0084b2ef8: mov x17, x22
fffffff0084b2efc: movk x17, #0xcda1, lsl #48
fffffff0084b2f00: autda x16, x17
fffffff0084b2f04: ldr x8, [x16, #160]!
fffffff0084b2f08: mov x0, x22
fffffff0084b2f0c: movk x16, #0xbb9b, lsl #48
fffffff0084b2f10: blraa x8, x16
fffffff0084b2f14: lsr w8, w0, #2
fffffff0084b2f18: str w8, [x20, #144]
fffffff0084b2f1c: ldr x16, [x22]
fffffff0084b2f20: mov x17, x22
fffffff0084b2f24: movk x17, #0xcda1, lsl #48
fffffff0084b2f28: autda x16, x17
fffffff0084b2f2c: ldr x8, [x16, #216]!
fffffff0084b2f30: mov x0, x22
fffffff0084b2f34: movk x16, #0xd240, lsl #48
fffffff0084b2f38: blraa x8, x16
fffffff0084b2f3c: str x0, [x20, #152]
fffffff0084b2f40: ldr x16, [x20]
fffffff0084b2f44: autda x16, x24
fffffff0084b2f48: mov x17, #0x118
fffffff0084b2f4c: add x16, x16, x17
fffffff0084b2f50: ldr x8, [x16]
fffffff0084b2f54: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2f58: add x1, x1, #0xd30                     ; STR "clock-gates" @0xfffffff007163d30
fffffff0084b2f5c: mov x0, x20
fffffff0084b2f60: movk x16, #0x37a5, lsl #48
fffffff0084b2f64: blraa x8, x16
fffffff0084b2f68: mov x1, x21
fffffff0084b2f6c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b2f70: cbz x0, 0xfffffff0084b2fe0             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x1bc
fffffff0084b2f74: mov x22, x0
fffffff0084b2f78: ldr x16, [x0]
fffffff0084b2f7c: mov x17, x0
fffffff0084b2f80: movk x17, #0xcda1, lsl #48
fffffff0084b2f84: autda x16, x17
fffffff0084b2f88: ldr x8, [x16, #32]!
fffffff0084b2f8c: movk x16, #0x2e4a, lsl #48
fffffff0084b2f90: blraa x8, x16
fffffff0084b2f94: ldr x16, [x22]
fffffff0084b2f98: mov x17, x22
fffffff0084b2f9c: movk x17, #0xcda1, lsl #48
fffffff0084b2fa0: autda x16, x17
fffffff0084b2fa4: ldr x8, [x16, #160]!
fffffff0084b2fa8: mov x0, x22
fffffff0084b2fac: movk x16, #0xbb9b, lsl #48
fffffff0084b2fb0: blraa x8, x16
fffffff0084b2fb4: lsr w8, w0, #2
fffffff0084b2fb8: str w8, [x20, #160]
fffffff0084b2fbc: ldr x16, [x22]
fffffff0084b2fc0: mov x17, x22
fffffff0084b2fc4: movk x17, #0xcda1, lsl #48
fffffff0084b2fc8: autda x16, x17
fffffff0084b2fcc: ldr x8, [x16, #216]!
fffffff0084b2fd0: mov x0, x22
fffffff0084b2fd4: movk x16, #0xd240, lsl #48
fffffff0084b2fd8: blraa x8, x16
fffffff0084b2fdc: str x0, [x20, #168]
fffffff0084b2fe0: ldr x16, [x20]
fffffff0084b2fe4: autda x16, x24
fffffff0084b2fe8: mov x17, #0x118
fffffff0084b2fec: add x16, x16, x17
fffffff0084b2ff0: ldr x8, [x16]
fffffff0084b2ff4: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b2ff8: add x1, x1, #0xd3c                     ; STR "service-gates" @0xfffffff007163d3c
fffffff0084b2ffc: mov x0, x20
fffffff0084b3000: movk x16, #0x37a5, lsl #48
fffffff0084b3004: blraa x8, x16
fffffff0084b3008: mov x1, x21
fffffff0084b300c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3010: cbz x0, 0xfffffff0084b3080             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x25c
fffffff0084b3014: mov x22, x0
fffffff0084b3018: ldr x16, [x0]
fffffff0084b301c: mov x17, x0
fffffff0084b3020: movk x17, #0xcda1, lsl #48
fffffff0084b3024: autda x16, x17
fffffff0084b3028: ldr x8, [x16, #32]!
fffffff0084b302c: movk x16, #0x2e4a, lsl #48
fffffff0084b3030: blraa x8, x16
fffffff0084b3034: ldr x16, [x22]
fffffff0084b3038: mov x17, x22
fffffff0084b303c: movk x17, #0xcda1, lsl #48
fffffff0084b3040: autda x16, x17
fffffff0084b3044: ldr x8, [x16, #160]!
fffffff0084b3048: mov x0, x22
fffffff0084b304c: movk x16, #0xbb9b, lsl #48
fffffff0084b3050: blraa x8, x16
fffffff0084b3054: lsr w8, w0, #2
fffffff0084b3058: str w8, [x20, #216]
fffffff0084b305c: ldr x16, [x22]
fffffff0084b3060: mov x17, x22
fffffff0084b3064: movk x17, #0xcda1, lsl #48
fffffff0084b3068: autda x16, x17
fffffff0084b306c: ldr x8, [x16, #216]!
fffffff0084b3070: mov x0, x22
fffffff0084b3074: movk x16, #0xd240, lsl #48
fffffff0084b3078: blraa x8, x16
fffffff0084b307c: str x0, [x20, #208]
fffffff0084b3080: ldr x16, [x20]
fffffff0084b3084: autda x16, x24
fffffff0084b3088: mov x17, #0x118
fffffff0084b308c: add x16, x16, x17
fffffff0084b3090: ldr x8, [x16]
fffffff0084b3094: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3098: add x1, x1, #0xd4a                     ; STR "service-reset" @0xfffffff007163d4a
fffffff0084b309c: mov x0, x20
fffffff0084b30a0: movk x16, #0x37a5, lsl #48
fffffff0084b30a4: blraa x8, x16
fffffff0084b30a8: mov x1, x21
fffffff0084b30ac: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b30b0: cbz x0, 0xfffffff0084b3120             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x2fc
fffffff0084b30b4: mov x22, x0
fffffff0084b30b8: ldr x16, [x0]
fffffff0084b30bc: mov x17, x0
fffffff0084b30c0: movk x17, #0xcda1, lsl #48
fffffff0084b30c4: autda x16, x17
fffffff0084b30c8: ldr x8, [x16, #32]!
fffffff0084b30cc: movk x16, #0x2e4a, lsl #48
fffffff0084b30d0: blraa x8, x16
fffffff0084b30d4: ldr x16, [x22]
fffffff0084b30d8: mov x17, x22
fffffff0084b30dc: movk x17, #0xcda1, lsl #48
fffffff0084b30e0: autda x16, x17
fffffff0084b30e4: ldr x8, [x16, #160]!
fffffff0084b30e8: mov x0, x22
fffffff0084b30ec: movk x16, #0xbb9b, lsl #48
fffffff0084b30f0: blraa x8, x16
fffffff0084b30f4: lsr w8, w0, #2
fffffff0084b30f8: str w8, [x20, #232]
fffffff0084b30fc: ldr x16, [x22]
fffffff0084b3100: mov x17, x22
fffffff0084b3104: movk x17, #0xcda1, lsl #48
fffffff0084b3108: autda x16, x17
fffffff0084b310c: ldr x8, [x16, #216]!
fffffff0084b3110: mov x0, x22
fffffff0084b3114: movk x16, #0xd240, lsl #48
fffffff0084b3118: blraa x8, x16
fffffff0084b311c: str x0, [x20, #224]
fffffff0084b3120: ldr x16, [x20]
fffffff0084b3124: autda x16, x24
fffffff0084b3128: mov x17, #0x118
fffffff0084b312c: add x16, x16, x17
fffffff0084b3130: ldr x8, [x16]
fffffff0084b3134: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3138: add x1, x1, #0xd58                     ; STR "service-name" @0xfffffff007163d58
fffffff0084b313c: mov x0, x20
fffffff0084b3140: movk x16, #0x37a5, lsl #48
fffffff0084b3144: blraa x8, x16
fffffff0084b3148: mov x1, x21
fffffff0084b314c: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3150: cbz x0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b3154: mov x22, x0
fffffff0084b3158: ldr x16, [x0]
fffffff0084b315c: mov x17, x0
fffffff0084b3160: movk x17, #0xcda1, lsl #48
fffffff0084b3164: autda x16, x17
fffffff0084b3168: ldr x8, [x16, #32]!
fffffff0084b316c: movk x16, #0x2e4a, lsl #48
fffffff0084b3170: blraa x8, x16
fffffff0084b3174: ldr x16, [x22]
fffffff0084b3178: mov x17, x22
fffffff0084b317c: movk x17, #0xcda1, lsl #48
fffffff0084b3180: autda x16, x17
fffffff0084b3184: ldr x8, [x16, #160]!
fffffff0084b3188: mov x0, x22
fffffff0084b318c: movk x16, #0xbb9b, lsl #48
fffffff0084b3190: blraa x8, x16
fffffff0084b3194: str w0, [x20, #248]
fffffff0084b3198: cbz w0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b319c: mov w1, w0
fffffff0084b31a0: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b31a4: add x0, x0, #0xa40                     ; ADDR @0xfffffff007e11a40
fffffff0084b31a8: bl 0xfffffff0084fc11c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x1c0
fffffff0084b31ac: str x0, [x20, #240]
fffffff0084b31b0: cbz x0, 0xfffffff0084b31e8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x3c4
fffffff0084b31b4: mov x23, x0
fffffff0084b31b8: mov x8, x22
fffffff0084b31bc: movk x8, #0xcda1, lsl #48
fffffff0084b31c0: ldr x16, [x22]
fffffff0084b31c4: autda x16, x8
fffffff0084b31c8: ldr x8, [x16, #216]!
fffffff0084b31cc: mov x0, x22
fffffff0084b31d0: movk x16, #0xd240, lsl #48
fffffff0084b31d4: blraa x8, x16
fffffff0084b31d8: mov x1, x0
fffffff0084b31dc: ldr w2, [x20, #248]
fffffff0084b31e0: mov x0, x23
fffffff0084b31e4: bl 0xfffffff0084fcb1c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0xbc0
fffffff0084b31e8: ldr x16, [x20]
fffffff0084b31ec: autda x16, x24
fffffff0084b31f0: mov x17, #0x118
fffffff0084b31f4: add x16, x16, x17
fffffff0084b31f8: ldr x8, [x16]
fffffff0084b31fc: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3200: add x1, x1, #0xd6f                     ; STR "power-gates" @0xfffffff007163d6f
fffffff0084b3204: mov x0, x20
fffffff0084b3208: movk x16, #0x37a5, lsl #48
fffffff0084b320c: blraa x8, x16
fffffff0084b3210: mov x1, x21
fffffff0084b3214: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b3218: cbz x0, 0xfffffff0084b3288             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x464
fffffff0084b321c: mov x22, x0
fffffff0084b3220: ldr x16, [x0]
fffffff0084b3224: mov x17, x0
fffffff0084b3228: movk x17, #0xcda1, lsl #48
fffffff0084b322c: autda x16, x17
fffffff0084b3230: ldr x8, [x16, #32]!
fffffff0084b3234: movk x16, #0x2e4a, lsl #48
fffffff0084b3238: blraa x8, x16
fffffff0084b323c: ldr x16, [x22]
fffffff0084b3240: mov x17, x22
fffffff0084b3244: movk x17, #0xcda1, lsl #48
fffffff0084b3248: autda x16, x17
fffffff0084b324c: ldr x8, [x16, #160]!
fffffff0084b3250: mov x0, x22
fffffff0084b3254: movk x16, #0xbb9b, lsl #48
fffffff0084b3258: blraa x8, x16
fffffff0084b325c: lsr w8, w0, #2
fffffff0084b3260: str w8, [x20, #176]
fffffff0084b3264: ldr x16, [x22]
fffffff0084b3268: mov x17, x22
fffffff0084b326c: movk x17, #0xcda1, lsl #48
fffffff0084b3270: autda x16, x17
fffffff0084b3274: ldr x8, [x16, #216]!
fffffff0084b3278: mov x0, x22
fffffff0084b327c: movk x16, #0xd240, lsl #48
fffffff0084b3280: blraa x8, x16
fffffff0084b3284: str x0, [x20, #184]
fffffff0084b3288: ldr x16, [x20]
fffffff0084b328c: autda x16, x24
fffffff0084b3290: mov x17, #0x118
fffffff0084b3294: add x16, x16, x17
fffffff0084b3298: ldr x8, [x16]
fffffff0084b329c: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b32a0: add x1, x1, #0xd7b                     ; STR "pin-groups" @0xfffffff007163d7b
fffffff0084b32a4: mov x0, x20
fffffff0084b32a8: movk x16, #0x37a5, lsl #48
fffffff0084b32ac: blraa x8, x16
fffffff0084b32b0: mov x1, x21
fffffff0084b32b4: bl 0xfffffff0084fc58c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x630
fffffff0084b32b8: cbz x0, 0xfffffff0084b3384             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b32bc: mov x21, x0
fffffff0084b32c0: ldr x16, [x0]
fffffff0084b32c4: mov x17, x0
fffffff0084b32c8: movk x17, #0xcda1, lsl #48
fffffff0084b32cc: autda x16, x17
fffffff0084b32d0: ldr x8, [x16, #160]!
fffffff0084b32d4: movk x16, #0xbb9b, lsl #48
fffffff0084b32d8: blraa x8, x16
fffffff0084b32dc: cmp w0, #0x4
fffffff0084b32e0: b.cc 0xfffffff0084b3384                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b32e4: mov x22, x0
fffffff0084b32e8: mov x23, x21
fffffff0084b32ec: movk x23, #0xcda1, lsl #48
fffffff0084b32f0: ldr x16, [x21]
fffffff0084b32f4: autda x16, x23
fffffff0084b32f8: ldr x8, [x16, #216]!
fffffff0084b32fc: mov x0, x21
fffffff0084b3300: movk x16, #0xd240, lsl #48
fffffff0084b3304: blraa x8, x16
fffffff0084b3308: str x0, [x20, #200]
fffffff0084b330c: ldr w8, [x0]
fffffff0084b3310: str w8, [x20, #192]
fffffff0084b3314: cbz w8, 0xfffffff0084b3360             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x53c
fffffff0084b3318: add x9, x0, #0x4
fffffff0084b331c: lsr w10, w22, #2
fffffff0084b3320: sub w10, w10, #0x1
fffffff0084b3324: cbz w10, 0xfffffff0084b3358            ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x534
fffffff0084b3328: sub w10, w10, #0x1
fffffff0084b332c: ldr w11, [x9]
fffffff0084b3330: cmp w10, w11
fffffff0084b3334: b.hi 0xfffffff0084b337c                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x558
fffffff0084b3338: sub w10, w10, w11
fffffff0084b333c: lsl x11, x11, #2
fffffff0084b3340: cmp x11, w11, sxtw
fffffff0084b3344: add x12, x9, w11, sxtw
fffffff0084b3348: add x16, x9, x11
fffffff0084b334c: movk x16, #0x2bad, lsl #48
fffffff0084b3350: csel x12, x12, x16, eq
fffffff0084b3354: mov x9, x12
fffffff0084b3358: subs w8, w8, #0x1
fffffff0084b335c: b.ne 0xfffffff0084b3324                ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x500
fffffff0084b3360: ldr x16, [x21]
fffffff0084b3364: autda x16, x23
fffffff0084b3368: ldr x8, [x16, #32]!
fffffff0084b336c: mov x0, x21
fffffff0084b3370: movk x16, #0x2e4a, lsl #48
fffffff0084b3374: blraa x8, x16
fffffff0084b3378: b 0xfffffff0084b3384                   ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x560
fffffff0084b337c: str xzr, [x20, #200]
fffffff0084b3380: str wzr, [x20, #192]
fffffff0084b3384: mov x0, x19
fffffff0084b3388: ldp x29, x30, [sp, #48]
fffffff0084b338c: ldp x20, x19, [sp, #32]
fffffff0084b3390: ldp x22, x21, [sp, #16]
fffffff0084b3394: ldp x24, x23, [sp], #64
fffffff0084b3398: retab
fffffff0084b339c: bti c
fffffff0084b33a0: pacibsp
fffffff0084b33a4: stp x20, x19, [sp, #-32]!
fffffff0084b33a8: stp x29, x30, [sp, #16]
fffffff0084b33ac: add x29, sp, #0x10
fffffff0084b33b0: mov x19, x1
fffffff0084b33b4: ldr x16, [x0]
fffffff0084b33b8: mov x17, x0
fffffff0084b33bc: movk x17, #0xcda1, lsl #48
fffffff0084b33c0: autda x16, x17
fffffff0084b33c4: mov x17, #0x548
fffffff0084b33c8: add x16, x16, x17
fffffff0084b33cc: ldr x8, [x16]
fffffff0084b33d0: mov x1, x2
fffffff0084b33d4: movk x16, #0x60d3, lsl #48
fffffff0084b33d8: blraa x8, x16
fffffff0084b33dc: cbz x0, 0xfffffff0084b3404             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x5e0
fffffff0084b33e0: mov x20, x0
fffffff0084b33e4: ldr x16, [x0]
fffffff0084b33e8: mov x17, x0
fffffff0084b33ec: movk x17, #0xcda1, lsl #48
fffffff0084b33f0: autda x16, x17
fffffff0084b33f4: ldr x8, [x16, #32]!
fffffff0084b33f8: movk x16, #0x2e4a, lsl #48
fffffff0084b33fc: blraa x8, x16
fffffff0084b3400: str x20, [x19]
fffffff0084b3404: mov w0, #0x0
fffffff0084b3408: ldp x29, x30, [sp, #16]
fffffff0084b340c: ldp x20, x19, [sp], #32
fffffff0084b3410: retab
fffffff0084b3414: bti c
fffffff0084b3418: cbz x2, 0xfffffff0084b3470             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x64c
fffffff0084b341c: pacibsp
fffffff0084b3420: stp x20, x19, [sp, #-32]!
fffffff0084b3424: stp x29, x30, [sp, #16]
fffffff0084b3428: add x29, sp, #0x10
fffffff0084b342c: mov x19, x2
fffffff0084b3430: ldr x16, [x0]
fffffff0084b3434: mov x17, x0
fffffff0084b3438: movk x17, #0xcda1, lsl #48
fffffff0084b343c: autda x16, x17
fffffff0084b3440: mov x17, #0x550
fffffff0084b3444: add x16, x16, x17
fffffff0084b3448: ldr x8, [x16]
fffffff0084b344c: movk x16, #0xa91c, lsl #48
fffffff0084b3450: blraa x8, x16
fffffff0084b3454: mov x8, x0
fffffff0084b3458: mov w0, #0x0
fffffff0084b345c: str x8, [x19]
fffffff0084b3460: ldp x29, x30, [sp, #16]
fffffff0084b3464: ldp x20, x19, [sp], #32
fffffff0084b3468: autibsp
fffffff0084b346c: ret
fffffff0084b3470: mov w0, #0x2c2
fffffff0084b3474: movk w0, #0xe000, lsl #16
fffffff0084b3478: ret
fffffff0084b347c: bti c
fffffff0084b3480: cbz x2, 0xfffffff0084b34d8             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x6b4
fffffff0084b3484: pacibsp
fffffff0084b3488: stp x20, x19, [sp, #-32]!
fffffff0084b348c: stp x29, x30, [sp, #16]
fffffff0084b3490: add x29, sp, #0x10
fffffff0084b3494: mov x19, x2
fffffff0084b3498: ldr x16, [x0]
fffffff0084b349c: mov x17, x0
fffffff0084b34a0: movk x17, #0xcda1, lsl #48
fffffff0084b34a4: autda x16, x17
fffffff0084b34a8: mov x17, #0x558
fffffff0084b34ac: add x16, x16, x17
fffffff0084b34b0: ldr x8, [x16]
fffffff0084b34b4: movk x16, #0x7fe3, lsl #48
fffffff0084b34b8: blraa x8, x16
fffffff0084b34bc: mov x8, x0
fffffff0084b34c0: mov w0, #0x0
fffffff0084b34c4: str x8, [x19]
fffffff0084b34c8: ldp x29, x30, [sp, #16]
fffffff0084b34cc: ldp x20, x19, [sp], #32
fffffff0084b34d0: autibsp
fffffff0084b34d4: ret
fffffff0084b34d8: mov w0, #0x2c2
fffffff0084b34dc: movk w0, #0xe000, lsl #16
fffffff0084b34e0: ret
fffffff0084b34e4: bti c
fffffff0084b34e8: cbz x2, 0xfffffff0084b3584             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x760
fffffff0084b34ec: pacibsp
fffffff0084b34f0: stp x22, x21, [sp, #-48]!
fffffff0084b34f4: stp x20, x19, [sp, #16]
fffffff0084b34f8: stp x29, x30, [sp, #32]
fffffff0084b34fc: add x29, sp, #0x20
fffffff0084b3500: mov x19, x2
fffffff0084b3504: mov x21, x0
fffffff0084b3508: mov x0, x1
fffffff0084b350c: bl 0xfffffff0084fc82c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x8d0
fffffff0084b3510: mov x20, x0
fffffff0084b3514: ldr x16, [x21]
fffffff0084b3518: mov x17, x21
fffffff0084b351c: movk x17, #0xcda1, lsl #48
fffffff0084b3520: autda x16, x17
fffffff0084b3524: mov x17, #0x560
fffffff0084b3528: add x16, x16, x17
fffffff0084b352c: ldr x8, [x16]
fffffff0084b3530: mov x0, x21
fffffff0084b3534: mov x1, x20
fffffff0084b3538: movk x16, #0x88f6, lsl #48
fffffff0084b353c: blraa x8, x16
fffffff0084b3540: mov x21, x0
fffffff0084b3544: cbz x20, 0xfffffff0084b3568            ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x744
fffffff0084b3548: ldr x16, [x20]
fffffff0084b354c: mov x17, x20
fffffff0084b3550: movk x17, #0xcda1, lsl #48
fffffff0084b3554: autda x16, x17
fffffff0084b3558: ldr x8, [x16, #40]!
fffffff0084b355c: mov x0, x20
fffffff0084b3560: movk x16, #0x3a87, lsl #48
fffffff0084b3564: blraa x8, x16
fffffff0084b3568: mov w0, #0x0
fffffff0084b356c: str x21, [x19]
fffffff0084b3570: ldp x29, x30, [sp, #32]
fffffff0084b3574: ldp x20, x19, [sp, #16]
fffffff0084b3578: ldp x22, x21, [sp], #48
fffffff0084b357c: autibsp
fffffff0084b3580: ret
fffffff0084b3584: mov w0, #0x2c2
fffffff0084b3588: movk w0, #0xe000, lsl #16
fffffff0084b358c: ret
fffffff0084b3590: bti c
fffffff0084b3594: ldr x16, [x0]
fffffff0084b3598: mov x17, x0
fffffff0084b359c: movk x17, #0xcda1, lsl #48
fffffff0084b35a0: autda x16, x17
fffffff0084b35a4: mov x17, #0x568
fffffff0084b35a8: add x16, x16, x17
fffffff0084b35ac: ldr x8, [x16]
fffffff0084b35b0: mov x3, x16
fffffff0084b35b4: mov x16, x8
fffffff0084b35b8: mov x17, x3
fffffff0084b35bc: movk x17, #0xd07d, lsl #48
fffffff0084b35c0: braa x16, x17
fffffff0084b35c4: bti c
fffffff0084b35c8: ldr x16, [x0]
fffffff0084b35cc: mov x17, x0
fffffff0084b35d0: movk x17, #0xcda1, lsl #48
fffffff0084b35d4: autda x16, x17
fffffff0084b35d8: mov x17, #0x570
fffffff0084b35dc: add x16, x16, x17
fffffff0084b35e0: ldr x8, [x16]
fffffff0084b35e4: mov x4, x16
fffffff0084b35e8: mov x16, x8
fffffff0084b35ec: mov x17, x4
fffffff0084b35f0: movk x17, #0xa515, lsl #48
fffffff0084b35f4: braa x16, x17
fffffff0084b35f8: bti c
fffffff0084b35fc: ldr x16, [x0]
fffffff0084b3600: mov x17, x0
fffffff0084b3604: movk x17, #0xcda1, lsl #48
fffffff0084b3608: autda x16, x17
fffffff0084b360c: mov x17, #0x578
fffffff0084b3610: add x16, x16, x17
fffffff0084b3614: ldr x8, [x16]
fffffff0084b3618: mov x3, x16
fffffff0084b361c: mov x16, x8
fffffff0084b3620: mov x17, x3
fffffff0084b3624: movk x17, #0x5a6f, lsl #48
fffffff0084b3628: braa x16, x17
fffffff0084b362c: bti c
fffffff0084b3630: ldr x16, [x0]
fffffff0084b3634: mov x17, x0
fffffff0084b3638: movk x17, #0xcda1, lsl #48
fffffff0084b363c: autda x16, x17
fffffff0084b3640: mov x17, #0x580
fffffff0084b3644: add x16, x16, x17
fffffff0084b3648: ldr x8, [x16]
fffffff0084b364c: mov x3, x16
fffffff0084b3650: mov x16, x8
fffffff0084b3654: mov x17, x3
fffffff0084b3658: movk x17, #0x23bd, lsl #48
fffffff0084b365c: braa x16, x17
fffffff0084b3660: bti c
fffffff0084b3664: ldr x16, [x0]
fffffff0084b3668: mov x17, x0
fffffff0084b366c: movk x17, #0xcda1, lsl #48
fffffff0084b3670: autda x16, x17
fffffff0084b3674: mov x17, #0x588
fffffff0084b3678: add x16, x16, x17
fffffff0084b367c: ldr x8, [x16]
fffffff0084b3680: mov x5, x16
fffffff0084b3684: mov x16, x8
fffffff0084b3688: mov x17, x5
fffffff0084b368c: movk x17, #0x5e87, lsl #48
fffffff0084b3690: braa x16, x17
fffffff0084b3694: bti c
fffffff0084b3698: ldr x16, [x0]
fffffff0084b369c: mov x17, x0
fffffff0084b36a0: movk x17, #0xcda1, lsl #48
fffffff0084b36a4: autda x16, x17
fffffff0084b36a8: mov x17, #0x590
fffffff0084b36ac: add x16, x16, x17
fffffff0084b36b0: ldr x8, [x16]
fffffff0084b36b4: mov x3, x16
fffffff0084b36b8: mov x16, x8
fffffff0084b36bc: mov x17, x3
fffffff0084b36c0: movk x17, #0x5648, lsl #48
fffffff0084b36c4: braa x16, x17
fffffff0084b36c8: bti c
fffffff0084b36cc: ldr x16, [x0]
fffffff0084b36d0: mov x17, x0
fffffff0084b36d4: movk x17, #0xcda1, lsl #48
fffffff0084b36d8: autda x16, x17
fffffff0084b36dc: mov x17, #0x598
fffffff0084b36e0: add x16, x16, x17
fffffff0084b36e4: ldr x8, [x16]
fffffff0084b36e8: mov x4, x16
fffffff0084b36ec: mov x16, x8
fffffff0084b36f0: mov x17, x4
fffffff0084b36f4: movk x17, #0xa032, lsl #48
fffffff0084b36f8: braa x16, x17
fffffff0084b36fc: bti c
fffffff0084b3700: cbz x2, 0xfffffff0084b3758             ; __ZN16AppleARMIODevice22initDeviceWithProviderEP10AppleARMIOP15IORegistryEntry+0x934
fffffff0084b3704: pacibsp
fffffff0084b3708: stp x20, x19, [sp, #-32]!
fffffff0084b370c: stp x29, x30, [sp, #16]
fffffff0084b3710: add x29, sp, #0x10
fffffff0084b3714: mov x19, x2
fffffff0084b3718: ldr x16, [x0]
fffffff0084b371c: mov x17, x0
fffffff0084b3720: movk x17, #0xcda1, lsl #48
fffffff0084b3724: autda x16, x17
fffffff0084b3728: mov x17, #0x5a0
fffffff0084b372c: add x16, x16, x17
fffffff0084b3730: ldr x8, [x16]
fffffff0084b3734: movk x16, #0x800f, lsl #48
fffffff0084b3738: blraa x8, x16
fffffff0084b373c: mov x8, x0
fffffff0084b3740: mov w0, #0x0
fffffff0084b3744: strb w8, [x19]
fffffff0084b3748: ldp x29, x30, [sp, #16]
fffffff0084b374c: ldp x20, x19, [sp], #32
fffffff0084b3750: autibsp
fffffff0084b3754: ret
fffffff0084b3758: mov w0, #0x2c2
fffffff0084b375c: movk w0, #0xe000, lsl #16
fffffff0084b3760: ret
fffffff0084b3764: bti c
fffffff0084b3768: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b376c: bti c
fffffff0084b3770: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b3774: bti c
fffffff0084b3778: pacibsp
fffffff0084b377c: stp x29, x30, [sp, #-16]!
fffffff0084b3780: mov x29, sp
fffffff0084b3784: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b3788: add x0, x0, #0xc88                     ; ADDR @0xfffffff00b3fbc88
fffffff0084b378c: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3790: add x1, x1, #0xaee                     ; STR "AppleARMIO" @0xfffffff007163aee
fffffff0084b3794: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b3798: ldr x2, [x2, #1832]                    ; MEM @0xfffffff007e13728 = 0x10000004363248
fffffff0084b379c: mov w3, #0xd8
fffffff0084b37a0: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b37a4: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b37a8: add x16, x16, #0x6c8                   ; ADDR @0xfffffff007dfe6c8
fffffff0084b37ac: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfe6d8
fffffff0084b37b0: mov x17, x0
fffffff0084b37b4: movk x17, #0xcda1, lsl #48
fffffff0084b37b8: pacda x16, x17
fffffff0084b37bc: str x16, [x0]                          ; MEM @0xfffffff00b3fbc88
fffffff0084b37c0: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b37c4: add x0, x0, #0xcb0                     ; ADDR @0xfffffff00b3fbcb0
fffffff0084b37c8: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b37cc: add x1, x1, #0xc96                     ; STR "AppleARMIODevice" @0xfffffff007163c96
fffffff0084b37d0: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b37d4: ldr x2, [x2, #2016]                    ; MEM @0xfffffff007e137e0 = 0x10000004364758
fffffff0084b37d8: mov w3, #0x108
fffffff0084b37dc: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b37e0: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b37e4: add x16, x16, #0xd20                   ; ADDR @0xfffffff007dfed20
fffffff0084b37e8: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfed30
fffffff0084b37ec: mov x17, x0
fffffff0084b37f0: movk x17, #0xcda1, lsl #48
fffffff0084b37f4: pacda x16, x17
fffffff0084b37f8: str x16, [x0]                          ; MEM @0xfffffff00b3fbcb0
fffffff0084b37fc: ldp x29, x30, [sp], #16
fffffff0084b3800: retab
fffffff0084b3804: bti c
fffffff0084b3808: pacibsp
fffffff0084b380c: stp x29, x30, [sp, #-16]!
fffffff0084b3810: mov x29, sp
fffffff0084b3814: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b3818: add x0, x0, #0xcb0                     ; ADDR @0xfffffff00b3fbcb0
fffffff0084b381c: bl 0xfffffff0084fc36c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b3820: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b3824: add x0, x0, #0xc88                     ; ADDR @0xfffffff00b3fbc88
fffffff0084b3828: ldp x29, x30, [sp], #16
fffffff0084b382c: autibsp
fffffff0084b3830: eor x16, x30, x30, lsl #1
fffffff0084b3834: tbz x16, #62, 0xfffffff0084b383c
fffffff0084b3838: brk #0xc471
fffffff0084b383c: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b3840: bti c
fffffff0084b3844: pacibsp
fffffff0084b3848: stp x29, x30, [sp, #-16]!
fffffff0084b384c: mov x29, sp
fffffff0084b3850: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3854: add x1, x1, #0xd86                     ; STR "AppleMCCUserClient" @0xfffffff007163d86
fffffff0084b3858: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b385c: ldr x2, [x2, #1840]                    ; MEM @0xfffffff007e13730 = 0x10000004364160
fffffff0084b3860: mov w3, #0xe0
fffffff0084b3864: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b3868: adrp x16, 0xfffffff007dff000           ; page @0xfffffff007dff000
fffffff0084b386c: add x16, x16, #0x3a0                   ; ADDR @0xfffffff007dff3a0
fffffff0084b3870: add x16, x16, #0x10                    ; ADDR @0xfffffff007dff3b0
fffffff0084b3874: mov x17, x0
fffffff0084b3878: movk x17, #0xcda1, lsl #48
fffffff0084b387c: pacda x16, x17
fffffff0084b3880: str x16, [x0]                          ; MEM @0xfffffff00b3fbc88
fffffff0084b3884: ldp x29, x30, [sp], #16
fffffff0084b3888: retab
fffffff0084b388c: bti c
fffffff0084b3890: b 0xfffffff0084fc36c                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x410
fffffff0084b3894: bti c
fffffff0084b3898: pacibsp
fffffff0084b389c: stp x29, x30, [sp, #-16]!
fffffff0084b38a0: mov x29, sp
fffffff0084b38a4: bl 0xfffffff0084fc3ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x490
fffffff0084b38a8: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b38ac: add x16, x16, #0xdb8                   ; ADDR @0xfffffff007dfedb8
fffffff0084b38b0: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfedc8
fffffff0084b38b4: mov x17, x0
fffffff0084b38b8: movk x17, #0xcda1, lsl #48
fffffff0084b38bc: pacda x16, x17
fffffff0084b38c0: str x16, [x0]                          ; MEM @0xfffffff00b3fbc88
fffffff0084b38c4: ldp x29, x30, [sp], #16
fffffff0084b38c8: retab
fffffff0084b38cc: bti c
fffffff0084b38d0: pacibsp
fffffff0084b38d4: stp x29, x30, [sp, #-16]!
fffffff0084b38d8: mov x29, sp
fffffff0084b38dc: bl 0xfffffff0084fc3ec                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x490
fffffff0084b38e0: adrp x16, 0xfffffff007dfe000           ; page @0xfffffff007dfe000
fffffff0084b38e4: add x16, x16, #0xdb8                   ; ADDR @0xfffffff007dfedb8
fffffff0084b38e8: add x16, x16, #0x10                    ; ADDR @0xfffffff007dfedc8
fffffff0084b38ec: mov x17, x0
fffffff0084b38f0: movk x17, #0xcda1, lsl #48
fffffff0084b38f4: pacda x16, x17
fffffff0084b38f8: str x16, [x0]                          ; MEM @0xfffffff00b3fbc88
fffffff0084b38fc: ldp x29, x30, [sp], #16
fffffff0084b3900: retab
fffffff0084b3904: bti c
fffffff0084b3908: b 0xfffffff0084fc3fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x4a0
fffffff0084b390c: bti c
fffffff0084b3910: b 0xfffffff0084fc3fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x4a0
fffffff0084b3914: bti c
fffffff0084b3918: pacibsp
fffffff0084b391c: stp x20, x19, [sp, #-32]!
fffffff0084b3920: stp x29, x30, [sp, #16]
fffffff0084b3924: add x29, sp, #0x10
fffffff0084b3928: mov x19, x0
fffffff0084b392c: bl 0xfffffff0084fc3fc                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x4a0
fffffff0084b3930: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b3934: add x0, x0, #0xea0                     ; ADDR @0xfffffff007e11ea0
fffffff0084b3938: mov x1, x19
fffffff0084b393c: mov w2, #0xe0
fffffff0084b3940: ldp x29, x30, [sp, #16]
fffffff0084b3944: ldp x20, x19, [sp], #32
fffffff0084b3948: autibsp
fffffff0084b394c: eor x16, x30, x30, lsl #1
fffffff0084b3950: tbz x16, #62, 0xfffffff0084b3958
fffffff0084b3954: brk #0xc471
fffffff0084b3958: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b395c: bti c
fffffff0084b3960: mov x2, x1
fffffff0084b3964: mov x1, x0
fffffff0084b3968: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b396c: add x0, x0, #0xea0                     ; ADDR @0xfffffff007e11ea0
fffffff0084b3970: b 0xfffffff0084fc1fc                   ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2a0
fffffff0084b3974: bti c
fffffff0084b3978: adrp x0, 0xfffffff00b3fb000            ; page @0xfffffff00b3fb000
fffffff0084b397c: add x0, x0, #0xcd8                     ; ADDR @0xfffffff00b3fbcd8
fffffff0084b3980: ret
fffffff0084b3984: bti c
fffffff0084b3988: pacibsp
fffffff0084b398c: stp x29, x30, [sp, #-16]!
fffffff0084b3990: mov x29, sp
fffffff0084b3994: adrp x1, 0xfffffff007163000            ; page @0xfffffff007163000
fffffff0084b3998: add x1, x1, #0xd86                     ; STR "AppleMCCUserClient" @0xfffffff007163d86
fffffff0084b399c: adrp x2, 0xfffffff007e13000            ; page @0xfffffff007e13000
fffffff0084b39a0: ldr x2, [x2, #1840]                    ; MEM @0xfffffff007e13730 = 0x10000004364160
fffffff0084b39a4: mov w3, #0xe0
fffffff0084b39a8: bl 0xfffffff0084fc35c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x400
fffffff0084b39ac: adrp x16, 0xfffffff007dff000           ; page @0xfffffff007dff000
fffffff0084b39b0: add x16, x16, #0x3a0                   ; ADDR @0xfffffff007dff3a0
fffffff0084b39b4: add x16, x16, #0x10                    ; ADDR @0xfffffff007dff3b0
fffffff0084b39b8: mov x17, x0
fffffff0084b39bc: movk x17, #0xcda1, lsl #48
fffffff0084b39c0: pacda x16, x17
fffffff0084b39c4: str x16, [x0]                          ; MEM @0xfffffff00b3fbcd8
fffffff0084b39c8: ldp x29, x30, [sp], #16
fffffff0084b39cc: retab
fffffff0084b39d0: bti c
fffffff0084b39d4: pacibsp
fffffff0084b39d8: stp x20, x19, [sp, #-32]!
fffffff0084b39dc: stp x29, x30, [sp, #16]
fffffff0084b39e0: add x29, sp, #0x10
fffffff0084b39e4: adrp x0, 0xfffffff007e11000            ; page @0xfffffff007e11000
fffffff0084b39e8: add x0, x0, #0xea0                     ; ADDR @0xfffffff007e11ea0
fffffff0084b39ec: mov w1, #0xe0
fffffff0084b39f0: bl 0xfffffff0084fc20c                  ; __ZN24MemCacheManagerInterface24getQuotaGrpRequestedSizeEj.cold.1+0x2b0
fffffff0084b39f4: mov x19, x0
fffffff0084b39f8: adrp x20, 0xfffffff00b3fb000           ; page @0xfffffff00b3fb000
fffffff0084b39fc: add x20, x20, #0xcd8                   ; ADDR @0xfffffff00b3fbcd8
