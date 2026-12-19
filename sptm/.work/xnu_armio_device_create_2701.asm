fffffff0084b15d8: bti c
fffffff0084b15dc: pacibsp
fffffff0084b15e0: stp x24, x23, [sp, #-64]!
fffffff0084b15e4: stp x22, x21, [sp, #16]
fffffff0084b15e8: stp x20, x19, [sp, #32]
fffffff0084b15ec: stp x29, x30, [sp, #48]
fffffff0084b15f0: add x29, sp, #0x30
fffffff0084b15f4: mov x20, x1
fffffff0084b15f8: mov x19, x0
fffffff0084b15fc: ldr x16, [x0]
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
fffffff0084b16cc: ldr x16, [x19]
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
fffffff0084b1730: ldr x16, [x19]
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
fffffff0084b175c: ldr x16, [x0]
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
fffffff0084b1788: ldr x16, [x19]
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
fffffff0084b17c4: ldr x16, [x21]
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
