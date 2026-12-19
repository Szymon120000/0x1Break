0xfffffff00871f780: stp	x8, x0, [sp, #8]
0xfffffff00871f784: str	x19, [sp]
0xfffffff00871f788: adrp	x0, #-21577728
0xfffffff00871f78c: add	x0, x0, #2064                   ; =2064
0xfffffff00871f790: adrp	x1, #-9363456
0xfffffff00871f794: ldr	x1, [x1, #1024]
0xfffffff00871f798: adrp	x3, #-20611072
0xfffffff00871f79c: add	x3, x3, #1673                   ; =1673
0xfffffff00871f7a0: mov	w2, #0
0xfffffff00871f7a4: bl	#116836 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871f7a8: mov	w0, #-1002
0xfffffff00871f7ac: ldp	x29, x30, [sp, #144]
0xfffffff00871f7b0: ldp	x20, x19, [sp, #128]
0xfffffff00871f7b4: ldp	x22, x21, [sp, #112]
0xfffffff00871f7b8: ldp	x24, x23, [sp, #96]
0xfffffff00871f7bc: add	sp, sp, #160                    ; =160
0xfffffff00871f7c0: retab
0xfffffff00871f7c4: stp	x24, x21, [sp, #64]
0xfffffff00871f7c8: stp	x8, x9, [sp, #48]
0xfffffff00871f7cc: mov	w8, #97
0xfffffff00871f7d0: adrp	x9, #-21266432
0xfffffff00871f7d4: add	x9, x9, #1692                   ; =1692
0xfffffff00871f7d8: stp	x9, x8, [sp, #32]
0xfffffff00871f7dc: adrp	x8, #-20983808
0xfffffff00871f7e0: add	x8, x8, #556                    ; =556
0xfffffff00871f7e4: stp	x0, x8, [sp, #16]
0xfffffff00871f7e8: mov	w8, #67
0xfffffff00871f7ec: stp	x22, x8, [sp]
0xfffffff00871f7f0: adrp	x0, #-21577728
0xfffffff00871f7f4: add	x0, x0, #2064                   ; =2064
0xfffffff00871f7f8: adrp	x1, #-9363456
0xfffffff00871f7fc: ldr	x1, [x1, #1024]
0xfffffff00871f800: adrp	x3, #-20611072
0xfffffff00871f804: add	x3, x3, #1741                   ; =1741
0xfffffff00871f808: mov	w2, #0
0xfffffff00871f80c: bl	#116732 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00871f810: b	#-208 ; -> 0xfffffff00871f740 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x2e8
0xfffffff00871f814: hint	#34
0xfffffff00871f818: ldr	w0, [x0, #8]
0xfffffff00871f81c: ret
0xfffffff00871f820: hint	#34
0xfffffff00871f824: ldr	w0, [x0, #12]
0xfffffff00871f828: ret
0xfffffff00871f82c: hint	#34
0xfffffff00871f830: ldr	w0, [x0, #16]
0xfffffff00871f834: ret
0xfffffff00871f838: hint	#34
0xfffffff00871f83c: ldr	w0, [x0, #20]
0xfffffff00871f840: ret
0xfffffff00871f844: hint	#34
0xfffffff00871f848: str	w1, [x0, #20]
0xfffffff00871f84c: ret
0xfffffff00871f850: hint	#34
0xfffffff00871f854: ldr	w0, [x0, #24]
0xfffffff00871f858: ret
0xfffffff00871f85c: hint	#34
0xfffffff00871f860: ldr	w0, [x0, #28]
0xfffffff00871f864: ret
0xfffffff00871f868: hint	#34
0xfffffff00871f86c: ldr	w8, [x0, #12]
0xfffffff00871f870: cmp	w8, #10                         ; =10
0xfffffff00871f874: b.gt	#20 ; -> 0xfffffff00871f888 __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x430
0xfffffff00871f878: ldr	x8, [x0]
0xfffffff00871f87c: ldr	x8, [x8, #16]
0xfffffff00871f880: add	x8, x8, #8                      ; =8
0xfffffff00871f884: b	#8 ; -> 0xfffffff00871f88c __ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi+0x434
0xfffffff00871f888: add	x8, x0, #32                     ; =32
0xfffffff00871f88c: ldr	w0, [x8]
0xfffffff00871f890: ret
0xfffffff00871f894: hint	#34
0xfffffff00871f898: ldr	x0, [x0, #40]
0xfffffff00871f89c: ret
