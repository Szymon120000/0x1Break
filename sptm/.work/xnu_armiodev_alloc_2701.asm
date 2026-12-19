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
