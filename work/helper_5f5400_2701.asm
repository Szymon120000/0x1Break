0xfffffff0085f5400: add	x0, x0, #2064                   ; =2064
0xfffffff0085f5404: adrp	x1, #-8142848
0xfffffff0085f5408: ldr	x1, [x1, #1024]
0xfffffff0085f540c: mov	w2, #0
0xfffffff0085f5410: adrp	x3, #-19632128
0xfffffff0085f5414: add	x3, x3, #1280                   ; =1280
0xfffffff0085f5418: bl	#1338352 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f541c: add	x22, x22, #1                    ; =1
0xfffffff0085f5420: ldrsw	x8, [x21]
0xfffffff0085f5424: cmp	x22, x8
0xfffffff0085f5428: b.lt	#-304 ; -> 0xfffffff0085f52f8 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x190
0xfffffff0085f542c: mov	w0, #0
0xfffffff0085f5430: ldur	x8, [x29, #-88]
0xfffffff0085f5434: adrp	x9, #-8142848
0xfffffff0085f5438: ldr	x9, [x9, #1016]
0xfffffff0085f543c: ldr	x9, [x9]
0xfffffff0085f5440: cmp	x9, x8
0xfffffff0085f5444: b.ne	#36 ; -> 0xfffffff0085f5468 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x300
0xfffffff0085f5448: ldp	x29, x30, [sp, #208]
0xfffffff0085f544c: ldp	x20, x19, [sp, #192]
0xfffffff0085f5450: ldp	x22, x21, [sp, #176]
0xfffffff0085f5454: ldp	x24, x23, [sp, #160]
0xfffffff0085f5458: ldp	x26, x25, [sp, #144]
0xfffffff0085f545c: ldp	x28, x27, [sp, #128]
0xfffffff0085f5460: add	sp, sp, #224                    ; =224
0xfffffff0085f5464: retab
0xfffffff0085f5468: bl	#1338240 ; -> 0xfffffff00873bfe8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x640
0xfffffff0085f546c: hint	#34
0xfffffff0085f5470: mov	w8, #80
0xfffffff0085f5474: smull	x8, w0, w8
0xfffffff0085f5478: adrp	x9, #-8204288
0xfffffff0085f547c: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5480: cmp	x8, w8, sxtw
0xfffffff0085f5484: add	x10, x9, w8, sxtw
0xfffffff0085f5488: add	x16, x9, x8
0xfffffff0085f548c: movk	x16, #11181, lsl #48
0xfffffff0085f5490: csel	x10, x10, x16, eq
0xfffffff0085f5494: cmp	w0, #36                         ; =36
0xfffffff0085f5498: csel	x0, x10, xzr, lt
0xfffffff0085f549c: ret
0xfffffff0085f54a0: hint	#34
0xfffffff0085f54a4: cmp	w0, #35                         ; =35
0xfffffff0085f54a8: b.le	#12 ; -> 0xfffffff0085f54b4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x34c
0xfffffff0085f54ac: mov	x0, #0
0xfffffff0085f54b0: ret
0xfffffff0085f54b4: mov	w8, #80
0xfffffff0085f54b8: smull	x8, w0, w8
0xfffffff0085f54bc: adrp	x9, #-8204288
0xfffffff0085f54c0: add	x9, x9, #1456                   ; =1456
0xfffffff0085f54c4: add	x8, x8, #16                     ; =16
0xfffffff0085f54c8: cmp	x8, w8, sxtw
0xfffffff0085f54cc: add	x10, x9, w8, sxtw
0xfffffff0085f54d0: add	x16, x9, x8
0xfffffff0085f54d4: movk	x16, #11181, lsl #48
0xfffffff0085f54d8: csel	x10, x10, x16, eq
0xfffffff0085f54dc: ldr	x0, [x10]
0xfffffff0085f54e0: ret
0xfffffff0085f54e4: hint	#34
0xfffffff0085f54e8: cmp	w0, #35                         ; =35
0xfffffff0085f54ec: b.le	#12 ; -> 0xfffffff0085f54f8 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x390
0xfffffff0085f54f0: mov	x0, #0
0xfffffff0085f54f4: ret
0xfffffff0085f54f8: mov	w8, #80
0xfffffff0085f54fc: smull	x8, w0, w8
0xfffffff0085f5500: add	x8, x8, #16                     ; =16
0xfffffff0085f5504: adrp	x9, #-8204288
0xfffffff0085f5508: add	x9, x9, #1456                   ; =1456
0xfffffff0085f550c: cmp	x8, w8, sxtw
0xfffffff0085f5510: add	x10, x9, w8, sxtw
0xfffffff0085f5514: add	x16, x9, x8
0xfffffff0085f5518: movk	x16, #11181, lsl #48
0xfffffff0085f551c: csel	x10, x10, x16, eq
0xfffffff0085f5520: ldr	x8, [x10]
0xfffffff0085f5524: ldr	x0, [x8, #32]
0xfffffff0085f5528: ret
0xfffffff0085f552c: hint	#34
0xfffffff0085f5530: cmp	w0, #35                         ; =35
0xfffffff0085f5534: b.le	#12 ; -> 0xfffffff0085f5540 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x3d8
0xfffffff0085f5538: mov	x0, #0
0xfffffff0085f553c: ret
0xfffffff0085f5540: mov	w8, #80
0xfffffff0085f5544: smull	x8, w0, w8
0xfffffff0085f5548: add	x8, x8, #16                     ; =16
0xfffffff0085f554c: adrp	x9, #-8204288
0xfffffff0085f5550: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5554: cmp	x8, w8, sxtw
0xfffffff0085f5558: add	x10, x9, w8, sxtw
0xfffffff0085f555c: add	x16, x9, x8
0xfffffff0085f5560: movk	x16, #11181, lsl #48
0xfffffff0085f5564: csel	x10, x10, x16, eq
0xfffffff0085f5568: ldr	x8, [x10]
0xfffffff0085f556c: ldr	x0, [x8, #16]
0xfffffff0085f5570: ret
0xfffffff0085f5574: hint	#34
0xfffffff0085f5578: cmp	w0, #35                         ; =35
0xfffffff0085f557c: b.le	#12 ; -> 0xfffffff0085f5588 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x420
0xfffffff0085f5580: mov	x0, #0
0xfffffff0085f5584: ret
0xfffffff0085f5588: mov	w8, #80
0xfffffff0085f558c: smull	x8, w0, w8
0xfffffff0085f5590: add	x8, x8, #16                     ; =16
0xfffffff0085f5594: adrp	x9, #-8204288
0xfffffff0085f5598: add	x9, x9, #1456                   ; =1456
0xfffffff0085f559c: cmp	x8, w8, sxtw
0xfffffff0085f55a0: add	x10, x9, w8, sxtw
0xfffffff0085f55a4: add	x16, x9, x8
0xfffffff0085f55a8: movk	x16, #11181, lsl #48
0xfffffff0085f55ac: csel	x10, x10, x16, eq
0xfffffff0085f55b0: ldr	x8, [x10]
0xfffffff0085f55b4: ldr	x0, [x8, #24]
0xfffffff0085f55b8: ret
0xfffffff0085f55bc: hint	#34
0xfffffff0085f55c0: cmp	w0, #35                         ; =35
0xfffffff0085f55c4: b.le	#12 ; -> 0xfffffff0085f55d0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x468
0xfffffff0085f55c8: mov	x0, #0
0xfffffff0085f55cc: ret
0xfffffff0085f55d0: mov	w8, #80
0xfffffff0085f55d4: smull	x8, w0, w8
0xfffffff0085f55d8: add	x8, x8, #16                     ; =16
0xfffffff0085f55dc: adrp	x9, #-8204288
0xfffffff0085f55e0: add	x9, x9, #1456                   ; =1456
0xfffffff0085f55e4: cmp	x8, w8, sxtw
0xfffffff0085f55e8: add	x10, x9, w8, sxtw
0xfffffff0085f55ec: add	x16, x9, x8
0xfffffff0085f55f0: movk	x16, #11181, lsl #48
0xfffffff0085f55f4: csel	x10, x10, x16, eq
0xfffffff0085f55f8: ldr	x8, [x10]
0xfffffff0085f55fc: ldr	x0, [x8, #40]
0xfffffff0085f5600: ret
0xfffffff0085f5604: hint	#34
0xfffffff0085f5608: cmp	w0, #2                          ; =2
0xfffffff0085f560c: b.le	#36 ; -> 0xfffffff0085f5630 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x4c8
0xfffffff0085f5610: cmp	w0, #3                          ; =3
0xfffffff0085f5614: b.eq	#52 ; -> 0xfffffff0085f5648 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x4e0
0xfffffff0085f5618: cmp	w0, #4                          ; =4
0xfffffff0085f561c: b.eq	#52 ; -> 0xfffffff0085f5650 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x4e8
0xfffffff0085f5620: cmp	w0, #5                          ; =5
0xfffffff0085f5624: b.ne	#72 ; -> 0xfffffff0085f566c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x504
0xfffffff0085f5628: mov	w0, #0
0xfffffff0085f562c: ret
0xfffffff0085f5630: cmp	w0, #1                          ; =1
0xfffffff0085f5634: b.eq	#36 ; -> 0xfffffff0085f5658 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x4f0
0xfffffff0085f5638: cmp	w0, #2                          ; =2
0xfffffff0085f563c: b.ne	#48 ; -> 0xfffffff0085f566c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x504
0xfffffff0085f5640: mov	w0, #3
0xfffffff0085f5644: ret
0xfffffff0085f5648: mov	w0, #2
0xfffffff0085f564c: ret
0xfffffff0085f5650: mov	w0, #1
0xfffffff0085f5654: ret
0xfffffff0085f5658: sub	w8, w1, #1                      ; =1
0xfffffff0085f565c: add	w9, w1, #3                      ; =3
0xfffffff0085f5660: cmp	w8, #3                          ; =3
0xfffffff0085f5664: csinv	w0, w9, wzr, lo
0xfffffff0085f5668: ret
0xfffffff0085f566c: mov	w0, #-1
0xfffffff0085f5670: ret
0xfffffff0085f5674: hint	#34
0xfffffff0085f5678: cmp	w0, #35                         ; =35
0xfffffff0085f567c: b.le	#12 ; -> 0xfffffff0085f5688 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x520
0xfffffff0085f5680: mov	x0, #0
0xfffffff0085f5684: ret
0xfffffff0085f5688: pacibsp
0xfffffff0085f568c: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5690: stp	x29, x30, [sp, #16]
0xfffffff0085f5694: add	x29, sp, #16                    ; =16
0xfffffff0085f5698: mov	x19, x0
0xfffffff0085f569c: mov	x0, x1
0xfffffff0085f56a0: mov	x1, x2
0xfffffff0085f56a4: bl	#-160 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f56a8: tbnz	w0, #31, #56 ; -> 0xfffffff0085f56e0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x578
0xfffffff0085f56ac: mov	w8, #80
0xfffffff0085f56b0: smull	x8, w19, w8
0xfffffff0085f56b4: add	x8, x8, w0, uxtw #3
0xfffffff0085f56b8: adrp	x9, #-8204288
0xfffffff0085f56bc: add	x9, x9, #1456                   ; =1456
0xfffffff0085f56c0: add	x8, x8, #24                     ; =24
0xfffffff0085f56c4: cmp	x8, w8, sxtw
0xfffffff0085f56c8: add	x10, x9, w8, sxtw
0xfffffff0085f56cc: add	x16, x9, x8
0xfffffff0085f56d0: movk	x16, #11181, lsl #48
0xfffffff0085f56d4: csel	x10, x10, x16, eq
0xfffffff0085f56d8: ldr	x0, [x10]
0xfffffff0085f56dc: b	#8 ; -> 0xfffffff0085f56e4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x57c
0xfffffff0085f56e0: mov	x0, #0
0xfffffff0085f56e4: ldp	x29, x30, [sp, #16]
0xfffffff0085f56e8: ldp	x20, x19, [sp], #32
0xfffffff0085f56ec: autibsp
0xfffffff0085f56f0: ret
0xfffffff0085f56f4: hint	#34
0xfffffff0085f56f8: cmp	w0, #35                         ; =35
0xfffffff0085f56fc: b.le	#12 ; -> 0xfffffff0085f5708 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x5a0
0xfffffff0085f5700: mov	x0, #0
0xfffffff0085f5704: ret
0xfffffff0085f5708: pacibsp
0xfffffff0085f570c: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5710: stp	x29, x30, [sp, #16]
0xfffffff0085f5714: add	x29, sp, #16                    ; =16
0xfffffff0085f5718: mov	x19, x0
0xfffffff0085f571c: mov	x0, x1
0xfffffff0085f5720: mov	x1, x2
0xfffffff0085f5724: bl	#-288 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f5728: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5768 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x600
0xfffffff0085f572c: mov	w8, #80
0xfffffff0085f5730: smull	x8, w19, w8
0xfffffff0085f5734: add	x8, x8, w0, uxtw #3
0xfffffff0085f5738: adrp	x9, #-8204288
0xfffffff0085f573c: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5740: add	x8, x8, #24                     ; =24
0xfffffff0085f5744: cmp	x8, w8, sxtw
0xfffffff0085f5748: add	x10, x9, w8, sxtw
0xfffffff0085f574c: add	x16, x9, x8
0xfffffff0085f5750: movk	x16, #11181, lsl #48
0xfffffff0085f5754: csel	x10, x10, x16, eq
0xfffffff0085f5758: ldr	x8, [x10]
0xfffffff0085f575c: cbz	x8, #12 ; -> 0xfffffff0085f5768 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x600
0xfffffff0085f5760: ldr	x0, [x8, #24]
0xfffffff0085f5764: b	#8 ; -> 0xfffffff0085f576c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x604
0xfffffff0085f5768: mov	x0, #0
0xfffffff0085f576c: ldp	x29, x30, [sp, #16]
0xfffffff0085f5770: ldp	x20, x19, [sp], #32
0xfffffff0085f5774: autibsp
0xfffffff0085f5778: ret
0xfffffff0085f577c: hint	#34
0xfffffff0085f5780: cmp	w0, #35                         ; =35
0xfffffff0085f5784: b.le	#12 ; -> 0xfffffff0085f5790 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x628
0xfffffff0085f5788: mov	x0, #0
0xfffffff0085f578c: ret
0xfffffff0085f5790: pacibsp
0xfffffff0085f5794: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5798: stp	x29, x30, [sp, #16]
0xfffffff0085f579c: add	x29, sp, #16                    ; =16
0xfffffff0085f57a0: mov	x19, x0
0xfffffff0085f57a4: mov	x0, x1
0xfffffff0085f57a8: mov	x1, x2
0xfffffff0085f57ac: bl	#-424 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f57b0: tbnz	w0, #31, #64 ; -> 0xfffffff0085f57f0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x688
0xfffffff0085f57b4: mov	w8, #80
0xfffffff0085f57b8: smull	x8, w19, w8
0xfffffff0085f57bc: add	x8, x8, w0, uxtw #3
0xfffffff0085f57c0: adrp	x9, #-8204288
0xfffffff0085f57c4: add	x9, x9, #1456                   ; =1456
0xfffffff0085f57c8: add	x8, x8, #24                     ; =24
0xfffffff0085f57cc: cmp	x8, w8, sxtw
0xfffffff0085f57d0: add	x10, x9, w8, sxtw
0xfffffff0085f57d4: add	x16, x9, x8
0xfffffff0085f57d8: movk	x16, #11181, lsl #48
0xfffffff0085f57dc: csel	x10, x10, x16, eq
0xfffffff0085f57e0: ldr	x8, [x10]
0xfffffff0085f57e4: cbz	x8, #12 ; -> 0xfffffff0085f57f0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x688
0xfffffff0085f57e8: ldr	x0, [x8, #32]
0xfffffff0085f57ec: b	#8 ; -> 0xfffffff0085f57f4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x68c
0xfffffff0085f57f0: mov	x0, #0
0xfffffff0085f57f4: ldp	x29, x30, [sp, #16]
0xfffffff0085f57f8: ldp	x20, x19, [sp], #32
0xfffffff0085f57fc: autibsp
0xfffffff0085f5800: ret
0xfffffff0085f5804: hint	#34
0xfffffff0085f5808: cmp	w0, #35                         ; =35
0xfffffff0085f580c: b.le	#12 ; -> 0xfffffff0085f5818 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x6b0
0xfffffff0085f5810: mov	x0, #0
0xfffffff0085f5814: ret
0xfffffff0085f5818: pacibsp
0xfffffff0085f581c: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5820: stp	x29, x30, [sp, #16]
0xfffffff0085f5824: add	x29, sp, #16                    ; =16
0xfffffff0085f5828: mov	x19, x0
0xfffffff0085f582c: mov	x0, x1
0xfffffff0085f5830: mov	x1, x2
0xfffffff0085f5834: bl	#-560 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f5838: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5878 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x710
0xfffffff0085f583c: mov	w8, #80
0xfffffff0085f5840: smull	x8, w19, w8
0xfffffff0085f5844: add	x8, x8, w0, uxtw #3
0xfffffff0085f5848: adrp	x9, #-8204288
0xfffffff0085f584c: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5850: add	x8, x8, #24                     ; =24
0xfffffff0085f5854: cmp	x8, w8, sxtw
0xfffffff0085f5858: add	x10, x9, w8, sxtw
0xfffffff0085f585c: add	x16, x9, x8
0xfffffff0085f5860: movk	x16, #11181, lsl #48
0xfffffff0085f5864: csel	x10, x10, x16, eq
0xfffffff0085f5868: ldr	x8, [x10]
0xfffffff0085f586c: cbz	x8, #12 ; -> 0xfffffff0085f5878 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x710
0xfffffff0085f5870: ldr	x0, [x8, #40]
0xfffffff0085f5874: b	#8 ; -> 0xfffffff0085f587c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x714
0xfffffff0085f5878: mov	x0, #0
0xfffffff0085f587c: ldp	x29, x30, [sp, #16]
0xfffffff0085f5880: ldp	x20, x19, [sp], #32
0xfffffff0085f5884: autibsp
0xfffffff0085f5888: ret
0xfffffff0085f588c: hint	#34
0xfffffff0085f5890: cmp	w0, #35                         ; =35
0xfffffff0085f5894: b.le	#12 ; -> 0xfffffff0085f58a0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x738
0xfffffff0085f5898: mov	x0, #0
0xfffffff0085f589c: ret
0xfffffff0085f58a0: pacibsp
0xfffffff0085f58a4: stp	x20, x19, [sp, #-32]!
0xfffffff0085f58a8: stp	x29, x30, [sp, #16]
0xfffffff0085f58ac: add	x29, sp, #16                    ; =16
0xfffffff0085f58b0: mov	x19, x0
0xfffffff0085f58b4: mov	x0, x1
0xfffffff0085f58b8: mov	x1, x2
0xfffffff0085f58bc: bl	#-696 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f58c0: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5900 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x798
0xfffffff0085f58c4: mov	w8, #80
0xfffffff0085f58c8: smull	x8, w19, w8
0xfffffff0085f58cc: add	x8, x8, w0, uxtw #3
0xfffffff0085f58d0: adrp	x9, #-8204288
0xfffffff0085f58d4: add	x9, x9, #1456                   ; =1456
0xfffffff0085f58d8: add	x8, x8, #24                     ; =24
0xfffffff0085f58dc: cmp	x8, w8, sxtw
0xfffffff0085f58e0: add	x10, x9, w8, sxtw
0xfffffff0085f58e4: add	x16, x9, x8
0xfffffff0085f58e8: movk	x16, #11181, lsl #48
0xfffffff0085f58ec: csel	x10, x10, x16, eq
0xfffffff0085f58f0: ldr	x8, [x10]
0xfffffff0085f58f4: cbz	x8, #12 ; -> 0xfffffff0085f5900 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x798
0xfffffff0085f58f8: ldr	x0, [x8, #48]
0xfffffff0085f58fc: b	#8 ; -> 0xfffffff0085f5904 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x79c
0xfffffff0085f5900: mov	x0, #0
0xfffffff0085f5904: ldp	x29, x30, [sp, #16]
0xfffffff0085f5908: ldp	x20, x19, [sp], #32
0xfffffff0085f590c: autibsp
0xfffffff0085f5910: ret
0xfffffff0085f5914: hint	#34
0xfffffff0085f5918: cmp	w0, #35                         ; =35
0xfffffff0085f591c: b.le	#12 ; -> 0xfffffff0085f5928 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x7c0
0xfffffff0085f5920: mov	x0, #0
0xfffffff0085f5924: ret
0xfffffff0085f5928: pacibsp
0xfffffff0085f592c: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5930: stp	x29, x30, [sp, #16]
0xfffffff0085f5934: add	x29, sp, #16                    ; =16
0xfffffff0085f5938: mov	x19, x0
0xfffffff0085f593c: mov	x0, x1
0xfffffff0085f5940: mov	x1, x2
0xfffffff0085f5944: bl	#-832 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f5948: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5988 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x820
0xfffffff0085f594c: mov	w8, #80
0xfffffff0085f5950: smull	x8, w19, w8
0xfffffff0085f5954: add	x8, x8, w0, uxtw #3
0xfffffff0085f5958: adrp	x9, #-8204288
0xfffffff0085f595c: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5960: add	x8, x8, #24                     ; =24
0xfffffff0085f5964: cmp	x8, w8, sxtw
0xfffffff0085f5968: add	x10, x9, w8, sxtw
0xfffffff0085f596c: add	x16, x9, x8
0xfffffff0085f5970: movk	x16, #11181, lsl #48
0xfffffff0085f5974: csel	x10, x10, x16, eq
0xfffffff0085f5978: ldr	x8, [x10]
0xfffffff0085f597c: cbz	x8, #12 ; -> 0xfffffff0085f5988 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x820
0xfffffff0085f5980: ldr	x0, [x8, #56]
0xfffffff0085f5984: b	#8 ; -> 0xfffffff0085f598c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x824
0xfffffff0085f5988: mov	x0, #0
0xfffffff0085f598c: ldp	x29, x30, [sp, #16]
0xfffffff0085f5990: ldp	x20, x19, [sp], #32
0xfffffff0085f5994: autibsp
0xfffffff0085f5998: ret
0xfffffff0085f599c: hint	#34
0xfffffff0085f59a0: cmp	w0, #35                         ; =35
0xfffffff0085f59a4: b.le	#12 ; -> 0xfffffff0085f59b0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x848
0xfffffff0085f59a8: mov	x0, #0
0xfffffff0085f59ac: ret
0xfffffff0085f59b0: pacibsp
0xfffffff0085f59b4: stp	x20, x19, [sp, #-32]!
0xfffffff0085f59b8: stp	x29, x30, [sp, #16]
0xfffffff0085f59bc: add	x29, sp, #16                    ; =16
0xfffffff0085f59c0: mov	x19, x0
0xfffffff0085f59c4: mov	x0, x1
0xfffffff0085f59c8: mov	x1, x2
0xfffffff0085f59cc: bl	#-968 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f59d0: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5a10 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x8a8
0xfffffff0085f59d4: mov	w8, #80
0xfffffff0085f59d8: smull	x8, w19, w8
0xfffffff0085f59dc: add	x8, x8, w0, uxtw #3
0xfffffff0085f59e0: adrp	x9, #-8204288
0xfffffff0085f59e4: add	x9, x9, #1456                   ; =1456
0xfffffff0085f59e8: add	x8, x8, #24                     ; =24
0xfffffff0085f59ec: cmp	x8, w8, sxtw
0xfffffff0085f59f0: add	x10, x9, w8, sxtw
0xfffffff0085f59f4: add	x16, x9, x8
0xfffffff0085f59f8: movk	x16, #11181, lsl #48
0xfffffff0085f59fc: csel	x10, x10, x16, eq
0xfffffff0085f5a00: ldr	x8, [x10]
0xfffffff0085f5a04: cbz	x8, #12 ; -> 0xfffffff0085f5a10 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x8a8
0xfffffff0085f5a08: ldr	x0, [x8, #64]
0xfffffff0085f5a0c: b	#8 ; -> 0xfffffff0085f5a14 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x8ac
0xfffffff0085f5a10: mov	x0, #0
0xfffffff0085f5a14: ldp	x29, x30, [sp, #16]
0xfffffff0085f5a18: ldp	x20, x19, [sp], #32
0xfffffff0085f5a1c: autibsp
0xfffffff0085f5a20: ret
0xfffffff0085f5a24: hint	#34
0xfffffff0085f5a28: cmp	w0, #35                         ; =35
0xfffffff0085f5a2c: b.le	#12 ; -> 0xfffffff0085f5a38 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x8d0
0xfffffff0085f5a30: mov	x0, #0
0xfffffff0085f5a34: ret
0xfffffff0085f5a38: pacibsp
0xfffffff0085f5a3c: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5a40: stp	x29, x30, [sp, #16]
0xfffffff0085f5a44: add	x29, sp, #16                    ; =16
0xfffffff0085f5a48: mov	x19, x0
0xfffffff0085f5a4c: mov	x0, x1
0xfffffff0085f5a50: mov	x1, x2
0xfffffff0085f5a54: bl	#-1104 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f5a58: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5a98 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x930
0xfffffff0085f5a5c: mov	w8, #80
0xfffffff0085f5a60: smull	x8, w19, w8
0xfffffff0085f5a64: add	x8, x8, w0, uxtw #3
0xfffffff0085f5a68: adrp	x9, #-8204288
0xfffffff0085f5a6c: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5a70: add	x8, x8, #24                     ; =24
0xfffffff0085f5a74: cmp	x8, w8, sxtw
0xfffffff0085f5a78: add	x10, x9, w8, sxtw
0xfffffff0085f5a7c: add	x16, x9, x8
0xfffffff0085f5a80: movk	x16, #11181, lsl #48
0xfffffff0085f5a84: csel	x10, x10, x16, eq
0xfffffff0085f5a88: ldr	x8, [x10]
0xfffffff0085f5a8c: cbz	x8, #12 ; -> 0xfffffff0085f5a98 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x930
0xfffffff0085f5a90: ldr	x0, [x8, #72]
0xfffffff0085f5a94: b	#8 ; -> 0xfffffff0085f5a9c __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x934
0xfffffff0085f5a98: mov	x0, #0
0xfffffff0085f5a9c: ldp	x29, x30, [sp, #16]
0xfffffff0085f5aa0: ldp	x20, x19, [sp], #32
0xfffffff0085f5aa4: autibsp
0xfffffff0085f5aa8: ret
0xfffffff0085f5aac: hint	#34
0xfffffff0085f5ab0: cmp	w0, #35                         ; =35
0xfffffff0085f5ab4: b.le	#12 ; -> 0xfffffff0085f5ac0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x958
0xfffffff0085f5ab8: mov	x0, #0
0xfffffff0085f5abc: ret
0xfffffff0085f5ac0: pacibsp
0xfffffff0085f5ac4: stp	x20, x19, [sp, #-32]!
0xfffffff0085f5ac8: stp	x29, x30, [sp, #16]
0xfffffff0085f5acc: add	x29, sp, #16                    ; =16
0xfffffff0085f5ad0: mov	x19, x0
0xfffffff0085f5ad4: mov	x0, x1
0xfffffff0085f5ad8: mov	x1, x2
0xfffffff0085f5adc: bl	#-1240 ; -> 0xfffffff0085f5604 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x49c
0xfffffff0085f5ae0: tbnz	w0, #31, #64 ; -> 0xfffffff0085f5b20 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x9b8
0xfffffff0085f5ae4: mov	w8, #80
0xfffffff0085f5ae8: smull	x8, w19, w8
0xfffffff0085f5aec: add	x8, x8, w0, uxtw #3
0xfffffff0085f5af0: adrp	x9, #-8204288
0xfffffff0085f5af4: add	x9, x9, #1456                   ; =1456
0xfffffff0085f5af8: add	x8, x8, #24                     ; =24
0xfffffff0085f5afc: cmp	x8, w8, sxtw
0xfffffff0085f5b00: add	x10, x9, w8, sxtw
0xfffffff0085f5b04: add	x16, x9, x8
0xfffffff0085f5b08: movk	x16, #11181, lsl #48
0xfffffff0085f5b0c: csel	x10, x10, x16, eq
0xfffffff0085f5b10: ldr	x8, [x10]
0xfffffff0085f5b14: cbz	x8, #12 ; -> 0xfffffff0085f5b20 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x9b8
0xfffffff0085f5b18: ldr	x0, [x8, #80]
0xfffffff0085f5b1c: b	#8 ; -> 0xfffffff0085f5b24 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0x9bc
0xfffffff0085f5b20: mov	x0, #0
0xfffffff0085f5b24: ldp	x29, x30, [sp, #16]
0xfffffff0085f5b28: ldp	x20, x19, [sp], #32
0xfffffff0085f5b2c: autibsp
0xfffffff0085f5b30: ret
0xfffffff0085f5b34: hint	#34
0xfffffff0085f5b38: pacibsp
0xfffffff0085f5b3c: sub	sp, sp, #112                    ; =112
0xfffffff0085f5b40: stp	x22, x21, [sp, #64]
0xfffffff0085f5b44: stp	x20, x19, [sp, #80]
0xfffffff0085f5b48: stp	x29, x30, [sp, #96]
0xfffffff0085f5b4c: add	x29, sp, #96                    ; =96
0xfffffff0085f5b50: mov	x20, x1
0xfffffff0085f5b54: mov	x19, x0
0xfffffff0085f5b58: mov	w0, #30
0xfffffff0085f5b5c: mov	w1, #7
0xfffffff0085f5b60: bl	#658716 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f5b64: cbz	w0, #132 ; -> 0xfffffff0085f5be8 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xa80
0xfffffff0085f5b68: mov	w0, #30
0xfffffff0085f5b6c: bl	#658776 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f5b70: mov	x22, x0
0xfffffff0085f5b74: bl	#1143000 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f5b78: mov	x21, x0
0xfffffff0085f5b7c: mov	w0, #7
0xfffffff0085f5b80: bl	#658812 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f5b84: cbz	w22, #44 ; -> 0xfffffff0085f5bb0 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xa48
0xfffffff0085f5b88: stp	x19, x20, [sp, #32]
0xfffffff0085f5b8c: adrp	x8, #-19931136
0xfffffff0085f5b90: add	x8, x8, #652                    ; =652
0xfffffff0085f5b94: stp	x0, x8, [sp, #16]
0xfffffff0085f5b98: mov	w8, #30
0xfffffff0085f5b9c: stp	x21, x8, [sp]
0xfffffff0085f5ba0: adrp	x0, #-20045824
0xfffffff0085f5ba4: add	x0, x0, #3663                   ; =3663
0xfffffff0085f5ba8: bl	#1336640 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f5bac: b	#60 ; -> 0xfffffff0085f5be8 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xa80
0xfffffff0085f5bb0: stp	x19, x20, [sp, #32]
0xfffffff0085f5bb4: adrp	x8, #-19931136
0xfffffff0085f5bb8: add	x8, x8, #652                    ; =652
0xfffffff0085f5bbc: stp	x0, x8, [sp, #16]
0xfffffff0085f5bc0: mov	w8, #30
0xfffffff0085f5bc4: stp	x21, x8, [sp]
0xfffffff0085f5bc8: adrp	x0, #-20357120
0xfffffff0085f5bcc: add	x0, x0, #2064                   ; =2064
0xfffffff0085f5bd0: adrp	x1, #-8142848
0xfffffff0085f5bd4: ldr	x1, [x1, #1024]
0xfffffff0085f5bd8: adrp	x3, #-19632128
0xfffffff0085f5bdc: add	x3, x3, #1364                   ; =1364
0xfffffff0085f5be0: mov	w2, #0
0xfffffff0085f5be4: bl	#1336356 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f5be8: add	x0, x19, #8                     ; =8
0xfffffff0085f5bec: mov	w1, #520
0xfffffff0085f5bf0: bl	#1336408 ; -> 0xfffffff00873c048 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6a0
0xfffffff0085f5bf4: str	x20, [x19]
0xfffffff0085f5bf8: mov	w0, #30
0xfffffff0085f5bfc: mov	w1, #7
0xfffffff0085f5c00: bl	#658556 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f5c04: cbz	w0, #140 ; -> 0xfffffff0085f5c90 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xb28
0xfffffff0085f5c08: mov	w0, #30
0xfffffff0085f5c0c: bl	#658616 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f5c10: mov	x22, x0
0xfffffff0085f5c14: bl	#1142840 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f5c18: mov	x21, x0
0xfffffff0085f5c1c: mov	w0, #7
0xfffffff0085f5c20: bl	#658652 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f5c24: cbz	w22, #48 ; -> 0xfffffff0085f5c54 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xaec
0xfffffff0085f5c28: stp	x20, xzr, [sp, #40]
0xfffffff0085f5c2c: adrp	x8, #-19931136
0xfffffff0085f5c30: add	x8, x8, #652                    ; =652
0xfffffff0085f5c34: stp	x8, x19, [sp, #24]
0xfffffff0085f5c38: str	x0, [sp, #16]
0xfffffff0085f5c3c: mov	w8, #30
0xfffffff0085f5c40: adrp	x0, #-20045824
0xfffffff0085f5c44: add	x0, x0, #3719                   ; =3719
0xfffffff0085f5c48: stp	x21, x8, [sp]
0xfffffff0085f5c4c: bl	#1336476 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f5c50: b	#64 ; -> 0xfffffff0085f5c90 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xb28
0xfffffff0085f5c54: stp	x20, xzr, [sp, #40]
0xfffffff0085f5c58: adrp	x8, #-19931136
0xfffffff0085f5c5c: add	x8, x8, #652                    ; =652
0xfffffff0085f5c60: stp	x8, x19, [sp, #24]
0xfffffff0085f5c64: mov	w8, #30
0xfffffff0085f5c68: stp	x8, x0, [sp, #8]
0xfffffff0085f5c6c: str	x21, [sp]
0xfffffff0085f5c70: adrp	x0, #-20357120
0xfffffff0085f5c74: add	x0, x0, #2064                   ; =2064
0xfffffff0085f5c78: adrp	x1, #-8142848
0xfffffff0085f5c7c: ldr	x1, [x1, #1024]
0xfffffff0085f5c80: adrp	x3, #-19632128
0xfffffff0085f5c84: add	x3, x3, #1397                   ; =1397
0xfffffff0085f5c88: mov	w2, #0
0xfffffff0085f5c8c: bl	#1336188 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f5c90: mov	w0, #0
0xfffffff0085f5c94: ldp	x29, x30, [sp, #96]
0xfffffff0085f5c98: ldp	x20, x19, [sp, #80]
0xfffffff0085f5c9c: ldp	x22, x21, [sp, #64]
0xfffffff0085f5ca0: add	sp, sp, #112                    ; =112
0xfffffff0085f5ca4: retab
0xfffffff0085f5ca8: hint	#34
0xfffffff0085f5cac: pacibsp
0xfffffff0085f5cb0: sub	sp, sp, #112                    ; =112
0xfffffff0085f5cb4: stp	x22, x21, [sp, #64]
0xfffffff0085f5cb8: stp	x20, x19, [sp, #80]
0xfffffff0085f5cbc: stp	x29, x30, [sp, #96]
0xfffffff0085f5cc0: add	x29, sp, #96                    ; =96
0xfffffff0085f5cc4: mov	x19, x0
0xfffffff0085f5cc8: mov	w0, #30
0xfffffff0085f5ccc: mov	w1, #7
0xfffffff0085f5cd0: bl	#658348 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f5cd4: cbz	w0, #132 ; -> 0xfffffff0085f5d58 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xbf0
0xfffffff0085f5cd8: mov	w0, #30
0xfffffff0085f5cdc: bl	#658408 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f5ce0: mov	x21, x0
0xfffffff0085f5ce4: bl	#1142632 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f5ce8: mov	x20, x0
0xfffffff0085f5cec: mov	w0, #7
0xfffffff0085f5cf0: bl	#658444 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f5cf4: cbz	w21, #44 ; -> 0xfffffff0085f5d20 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xbb8
0xfffffff0085f5cf8: stp	x19, xzr, [sp, #32]
0xfffffff0085f5cfc: adrp	x8, #-19931136
0xfffffff0085f5d00: add	x8, x8, #674                    ; =674
0xfffffff0085f5d04: stp	x0, x8, [sp, #16]
0xfffffff0085f5d08: mov	w8, #30
0xfffffff0085f5d0c: stp	x20, x8, [sp]
0xfffffff0085f5d10: adrp	x0, #-20045824
0xfffffff0085f5d14: add	x0, x0, #3663                   ; =3663
0xfffffff0085f5d18: bl	#1336272 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f5d1c: b	#60 ; -> 0xfffffff0085f5d58 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xbf0
0xfffffff0085f5d20: stp	x19, xzr, [sp, #32]
0xfffffff0085f5d24: adrp	x8, #-19931136
0xfffffff0085f5d28: add	x8, x8, #674                    ; =674
0xfffffff0085f5d2c: stp	x0, x8, [sp, #16]
0xfffffff0085f5d30: mov	w8, #30
0xfffffff0085f5d34: stp	x20, x8, [sp]
0xfffffff0085f5d38: adrp	x0, #-20357120
0xfffffff0085f5d3c: add	x0, x0, #2064                   ; =2064
0xfffffff0085f5d40: adrp	x1, #-8142848
0xfffffff0085f5d44: ldr	x1, [x1, #1024]
0xfffffff0085f5d48: adrp	x3, #-19632128
0xfffffff0085f5d4c: add	x3, x3, #1432                   ; =1432
0xfffffff0085f5d50: mov	w2, #0
0xfffffff0085f5d54: bl	#1335988 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f5d58: ldr	x22, [x19]
0xfffffff0085f5d5c: mov	w0, #30
0xfffffff0085f5d60: mov	w1, #7
0xfffffff0085f5d64: bl	#658200 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff0085f5d68: cbz	w0, #140 ; -> 0xfffffff0085f5df4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xc8c
0xfffffff0085f5d6c: mov	w0, #30
0xfffffff0085f5d70: bl	#658260 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0085f5d74: mov	x21, x0
0xfffffff0085f5d78: bl	#1142484 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0085f5d7c: mov	x20, x0
0xfffffff0085f5d80: mov	w0, #7
0xfffffff0085f5d84: bl	#658296 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0085f5d88: cbz	w21, #48 ; -> 0xfffffff0085f5db8 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xc50
0xfffffff0085f5d8c: stp	x22, xzr, [sp, #40]
0xfffffff0085f5d90: adrp	x8, #-19931136
0xfffffff0085f5d94: add	x8, x8, #674                    ; =674
0xfffffff0085f5d98: stp	x8, x19, [sp, #24]
0xfffffff0085f5d9c: str	x0, [sp, #16]
0xfffffff0085f5da0: mov	w8, #30
0xfffffff0085f5da4: adrp	x0, #-20045824
0xfffffff0085f5da8: add	x0, x0, #3719                   ; =3719
0xfffffff0085f5dac: stp	x20, x8, [sp]
0xfffffff0085f5db0: bl	#1336120 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0085f5db4: b	#64 ; -> 0xfffffff0085f5df4 __Z28AVE_DevCap_SearchRange_PrintPK25_S_AVE_DevCap_SearchRangejiPKci+0xc8c
0xfffffff0085f5db8: stp	x22, xzr, [sp, #40]
0xfffffff0085f5dbc: adrp	x8, #-19931136
0xfffffff0085f5dc0: add	x8, x8, #674                    ; =674
0xfffffff0085f5dc4: stp	x8, x19, [sp, #24]
0xfffffff0085f5dc8: mov	w8, #30
0xfffffff0085f5dcc: stp	x8, x0, [sp, #8]
0xfffffff0085f5dd0: str	x20, [sp]
0xfffffff0085f5dd4: adrp	x0, #-20357120
0xfffffff0085f5dd8: add	x0, x0, #2064                   ; =2064
0xfffffff0085f5ddc: adrp	x1, #-8142848
0xfffffff0085f5de0: ldr	x1, [x1, #1024]
0xfffffff0085f5de4: adrp	x3, #-19632128
0xfffffff0085f5de8: add	x3, x3, #1465                   ; =1465
0xfffffff0085f5dec: mov	w2, #0
0xfffffff0085f5df0: bl	#1335832 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0085f5df4: mov	w0, #0
0xfffffff0085f5df8: ldp	x29, x30, [sp, #96]
0xfffffff0085f5dfc: ldp	x20, x19, [sp, #80]
0xfffffff0085f5e00: ldp	x22, x21, [sp, #64]
0xfffffff0085f5e04: add	sp, sp, #112                    ; =112
0xfffffff0085f5e08: retab
