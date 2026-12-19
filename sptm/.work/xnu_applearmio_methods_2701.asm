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
