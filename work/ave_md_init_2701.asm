00000000fffffff0086331e4 <__ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History>:
fffffff0086331e4: hint	#34
fffffff0086331e8: pacibsp
fffffff0086331ec: sub	sp, sp, #176                    ; =176
fffffff0086331f0: stp	x26, x25, [sp, #96]
fffffff0086331f4: stp	x24, x23, [sp, #112]
fffffff0086331f8: stp	x22, x21, [sp, #128]
fffffff0086331fc: stp	x20, x19, [sp, #144]
fffffff008633200: stp	x29, x30, [sp, #160]
fffffff008633204: add	x29, sp, #160                   ; =160
fffffff008633208: mov	x22, x3
fffffff00863320c: mov	x21, x2
fffffff008633210: mov	x20, x1
fffffff008633214: mov	x19, x0
fffffff008633218: mov	w0, #96
fffffff00863321c: mov	w1, #6
fffffff008633220: bl	#407132	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008633224: cbz	w0, #92	 ; -> 0xfffffff008633280 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x9c
fffffff008633228: mov	w0, #96
fffffff00863322c: bl	#407192	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008633230: mov	x24, x0
fffffff008633234: bl	#891416	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008633238: mov	x23, x0
fffffff00863323c: mov	w0, #6
fffffff008633240: bl	#407228	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633244: ldr	x8, [x19, #8]
fffffff008633248: cbz	w24, #208	 ; -> 0xfffffff008633318 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x134
fffffff00863324c: stp	x21, x22, [sp, #64]
fffffff008633250: stp	x8, x20, [sp, #48]
fffffff008633254: adrp	x8, #-20299776
fffffff008633258: add	x8, x8, #1692                   ; =1692
fffffff00863325c: stp	x8, x19, [sp, #32]
fffffff008633260: adrp	x8, #-20271104
fffffff008633264: add	x8, x8, #3515                   ; =3515
fffffff008633268: stp	x0, x8, [sp, #16]
fffffff00863326c: mov	w8, #96
fffffff008633270: adrp	x0, #-20299776
fffffff008633274: add	x0, x0, #2069                   ; =2069
fffffff008633278: stp	x23, x8, [sp]
fffffff00863327c: bl	#1085036	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633280: cbz	x20, #228	 ; -> 0xfffffff008633364 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x180
fffffff008633284: cbz	x21, #224	 ; -> 0xfffffff008633364 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x180
fffffff008633288: cbz	x22, #220	 ; -> 0xfffffff008633364 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x180
fffffff00863328c: mov	x0, x19
fffffff008633290: mov	x1, x21
fffffff008633294: bl	#1040	 ; -> 0xfffffff0086336a4 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x4c0
fffffff008633298: cbz	w0, #328	 ; -> 0xfffffff0086333e0 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x1fc
fffffff00863329c: mov	x23, x0
fffffff0086332a0: mov	w0, #96
fffffff0086332a4: mov	w1, #4
fffffff0086332a8: bl	#406996	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086332ac: cbz	w0, #556	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff0086332b0: mov	w0, #96
fffffff0086332b4: bl	#407056	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086332b8: mov	x25, x0
fffffff0086332bc: bl	#891280	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086332c0: mov	x24, x0
fffffff0086332c4: mov	w0, #4
fffffff0086332c8: bl	#407092	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086332cc: ldr	x8, [x19, #8]
fffffff0086332d0: ldr	x9, [x21, #96]
fffffff0086332d4: cbz	w25, #740	 ; -> 0xfffffff0086335b8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x3d4
fffffff0086332d8: stp	x9, x23, [sp, #80]
fffffff0086332dc: adrp	x9, #-20295680
fffffff0086332e0: add	x9, x9, #2322                   ; =2322
fffffff0086332e4: stp	x8, x21, [sp, #64]
fffffff0086332e8: stp	x9, x19, [sp, #48]
fffffff0086332ec: mov	w8, #74
fffffff0086332f0: adrp	x9, #-20299776
fffffff0086332f4: add	x9, x9, #1692                   ; =1692
fffffff0086332f8: stp	x9, x8, [sp, #32]
fffffff0086332fc: adrp	x8, #-20271104
fffffff008633300: add	x8, x8, #3515                   ; =3515
fffffff008633304: stp	x0, x8, [sp, #16]
fffffff008633308: mov	w8, #96
fffffff00863330c: adrp	x0, #-20156416
fffffff008633310: add	x0, x0, #1588                   ; =1588
fffffff008633314: b	#348	 ; -> 0xfffffff008633470 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x28c
fffffff008633318: stp	x21, x22, [sp, #64]
fffffff00863331c: stp	x8, x20, [sp, #48]
fffffff008633320: adrp	x8, #-20299776
fffffff008633324: add	x8, x8, #1692                   ; =1692
fffffff008633328: stp	x8, x19, [sp, #32]
fffffff00863332c: adrp	x8, #-20271104
fffffff008633330: add	x8, x8, #3515                   ; =3515
fffffff008633334: stp	x0, x8, [sp, #16]
fffffff008633338: mov	w8, #96
fffffff00863333c: stp	x23, x8, [sp]
fffffff008633340: adrp	x0, #-20611072
fffffff008633344: add	x0, x0, #2064                   ; =2064
fffffff008633348: adrp	x1, #-8396800
fffffff00863334c: ldr	x1, [x1, #1024]
fffffff008633350: adrp	x3, #-19832832
fffffff008633354: add	x3, x3, #281                    ; =281
fffffff008633358: mov	w2, #0
fffffff00863335c: bl	#1084588	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633360: cbnz	x20, #-220	 ; -> 0xfffffff008633284 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0xa0
fffffff008633364: mov	w0, #96
fffffff008633368: mov	w1, #4
fffffff00863336c: bl	#406800	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008633370: cbz	w0, #356	 ; -> 0xfffffff0086334d4 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f0
fffffff008633374: mov	w0, #96
fffffff008633378: bl	#406860	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff00863337c: mov	x24, x0
fffffff008633380: bl	#891084	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008633384: mov	x23, x0
fffffff008633388: mov	w0, #4
fffffff00863338c: bl	#406896	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633390: ldr	x8, [x19, #8]
fffffff008633394: cbz	w24, #232	 ; -> 0xfffffff00863347c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x298
fffffff008633398: stp	x21, x22, [sp, #80]
fffffff00863339c: adrp	x9, #-20271104
fffffff0086333a0: add	x9, x9, #3854                   ; =3854
fffffff0086333a4: stp	x8, x20, [sp, #64]
fffffff0086333a8: stp	x9, x19, [sp, #48]
fffffff0086333ac: mov	w8, #67
fffffff0086333b0: adrp	x9, #-20299776
fffffff0086333b4: add	x9, x9, #1692                   ; =1692
fffffff0086333b8: stp	x9, x8, [sp, #32]
fffffff0086333bc: adrp	x8, #-20271104
fffffff0086333c0: add	x8, x8, #3515                   ; =3515
fffffff0086333c4: stp	x0, x8, [sp, #16]
fffffff0086333c8: mov	w8, #96
fffffff0086333cc: adrp	x0, #-20271104
fffffff0086333d0: add	x0, x0, #3788                   ; =3788
fffffff0086333d4: stp	x23, x8, [sp]
fffffff0086333d8: bl	#1084688	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086333dc: b	#248	 ; -> 0xfffffff0086334d4 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f0
fffffff0086333e0: ldr	x1, [x19, #8]
fffffff0086333e4: add	x8, x19, #25, lsl #12           ; =102400
fffffff0086333e8: add	x0, x8, #1024                   ; =1024
fffffff0086333ec: bl	#855336	 ; -> 0xfffffff008704114 __Z17AVE_SVESched_InitP15_S_AVE_SVESchedy
fffffff0086333f0: mov	x23, x0
fffffff0086333f4: cbz	w0, #548	 ; -> 0xfffffff008633618 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x434
fffffff0086333f8: mov	w0, #96
fffffff0086333fc: mov	w1, #4
fffffff008633400: bl	#406652	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008633404: cbz	w0, #212	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff008633408: mov	w0, #96
fffffff00863340c: bl	#406712	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008633410: mov	x25, x0
fffffff008633414: bl	#890936	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008633418: mov	x24, x0
fffffff00863341c: mov	w0, #4
fffffff008633420: bl	#406748	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633424: ldr	x8, [x19, #8]
fffffff008633428: ldr	x9, [x21, #96]
fffffff00863342c: mov	x10, x23
fffffff008633430: cbz	w25, #536	 ; -> 0xfffffff008633648 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x464
fffffff008633434: stp	x9, x10, [sp, #80]
fffffff008633438: adrp	x9, #-20295680
fffffff00863343c: add	x9, x9, #2322                   ; =2322
fffffff008633440: stp	x8, x21, [sp, #64]
fffffff008633444: stp	x9, x19, [sp, #48]
fffffff008633448: mov	w8, #79
fffffff00863344c: adrp	x9, #-20299776
fffffff008633450: add	x9, x9, #1692                   ; =1692
fffffff008633454: stp	x9, x8, [sp, #32]
fffffff008633458: adrp	x8, #-20271104
fffffff00863345c: add	x8, x8, #3515                   ; =3515
fffffff008633460: stp	x0, x8, [sp, #16]
fffffff008633464: mov	w8, #96
fffffff008633468: adrp	x0, #-20156416
fffffff00863346c: add	x0, x0, #1662                   ; =1662
fffffff008633470: stp	x24, x8, [sp]
fffffff008633474: bl	#1084532	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633478: b	#96	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff00863347c: stp	x21, x22, [sp, #80]
fffffff008633480: stp	x8, x20, [sp, #64]
fffffff008633484: adrp	x8, #-20271104
fffffff008633488: add	x8, x8, #3854                   ; =3854
fffffff00863348c: stp	x8, x19, [sp, #48]
fffffff008633490: mov	w8, #67
fffffff008633494: adrp	x9, #-20299776
fffffff008633498: add	x9, x9, #1692                   ; =1692
fffffff00863349c: stp	x9, x8, [sp, #32]
fffffff0086334a0: adrp	x8, #-20271104
fffffff0086334a4: add	x8, x8, #3515                   ; =3515
fffffff0086334a8: stp	x0, x8, [sp, #16]
fffffff0086334ac: mov	w8, #96
fffffff0086334b0: adrp	x3, #-19832832
fffffff0086334b4: add	x3, x3, #327                    ; =327
fffffff0086334b8: stp	x23, x8, [sp]
fffffff0086334bc: adrp	x0, #-20611072
fffffff0086334c0: add	x0, x0, #2064                   ; =2064
fffffff0086334c4: adrp	x1, #-8396800
fffffff0086334c8: ldr	x1, [x1, #1024]
fffffff0086334cc: mov	w2, #0
fffffff0086334d0: bl	#1084216	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086334d4: mov	w23, #-1001
fffffff0086334d8: mov	w0, #96
fffffff0086334dc: mov	w1, #6
fffffff0086334e0: bl	#406428	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086334e4: cbz	w0, #180	 ; -> 0xfffffff008633598 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x3b4
fffffff0086334e8: mov	w0, #96
fffffff0086334ec: bl	#406488	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086334f0: mov	x25, x0
fffffff0086334f4: bl	#890712	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086334f8: mov	x24, x0
fffffff0086334fc: mov	w0, #6
fffffff008633500: bl	#406524	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633504: ldr	x8, [x19, #8]
fffffff008633508: mov	x9, x23
fffffff00863350c: cbz	w25, #64	 ; -> 0xfffffff00863354c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x368
fffffff008633510: stp	x22, x9, [sp, #72]
fffffff008633514: stp	x20, x21, [sp, #56]
fffffff008633518: stp	x19, x8, [sp, #40]
fffffff00863351c: adrp	x8, #-20299776
fffffff008633520: add	x9, x8, #1692                   ; =1692
fffffff008633524: adrp	x8, #-20271104
fffffff008633528: add	x8, x8, #3515                   ; =3515
fffffff00863352c: stp	x8, x9, [sp, #24]
fffffff008633530: str	x0, [sp, #16]
fffffff008633534: mov	w8, #96
fffffff008633538: adrp	x0, #-20156416
fffffff00863353c: add	x0, x0, #1742                   ; =1742
fffffff008633540: stp	x24, x8, [sp]
fffffff008633544: bl	#1084324	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633548: b	#80	 ; -> 0xfffffff008633598 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x3b4
fffffff00863354c: stp	x22, x9, [sp, #72]
fffffff008633550: stp	x20, x21, [sp, #56]
fffffff008633554: stp	x19, x8, [sp, #40]
fffffff008633558: adrp	x8, #-20299776
fffffff00863355c: add	x9, x8, #1692                   ; =1692
fffffff008633560: adrp	x8, #-20271104
fffffff008633564: add	x8, x8, #3515                   ; =3515
fffffff008633568: stp	x8, x9, [sp, #24]
fffffff00863356c: mov	w8, #96
fffffff008633570: adrp	x3, #-19832832
fffffff008633574: add	x3, x3, #544                    ; =544
fffffff008633578: stp	x8, x0, [sp, #8]
fffffff00863357c: str	x24, [sp]
fffffff008633580: adrp	x0, #-20611072
fffffff008633584: add	x0, x0, #2064                   ; =2064
fffffff008633588: adrp	x1, #-8396800
fffffff00863358c: ldr	x1, [x1, #1024]
fffffff008633590: mov	w2, #0
fffffff008633594: bl	#1084020	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633598: mov	x0, x23
fffffff00863359c: ldp	x29, x30, [sp, #160]
fffffff0086335a0: ldp	x20, x19, [sp, #144]
fffffff0086335a4: ldp	x22, x21, [sp, #128]
fffffff0086335a8: ldp	x24, x23, [sp, #112]
fffffff0086335ac: ldp	x26, x25, [sp, #96]
fffffff0086335b0: add	sp, sp, #176                    ; =176
fffffff0086335b4: retab
fffffff0086335b8: mov	x10, x23
fffffff0086335bc: stp	x9, x10, [sp, #80]
fffffff0086335c0: stp	x8, x21, [sp, #64]
fffffff0086335c4: adrp	x8, #-20295680
fffffff0086335c8: add	x8, x8, #2322                   ; =2322
fffffff0086335cc: stp	x8, x19, [sp, #48]
fffffff0086335d0: mov	w8, #74
fffffff0086335d4: adrp	x9, #-20299776
fffffff0086335d8: add	x9, x9, #1692                   ; =1692
fffffff0086335dc: stp	x9, x8, [sp, #32]
fffffff0086335e0: adrp	x8, #-20271104
fffffff0086335e4: add	x8, x8, #3515                   ; =3515
fffffff0086335e8: stp	x0, x8, [sp, #16]
fffffff0086335ec: mov	w8, #96
fffffff0086335f0: adrp	x3, #-19832832
fffffff0086335f4: add	x3, x3, #392                    ; =392
fffffff0086335f8: stp	x24, x8, [sp]
fffffff0086335fc: adrp	x0, #-20611072
fffffff008633600: add	x0, x0, #2064                   ; =2064
fffffff008633604: adrp	x1, #-8396800
fffffff008633608: ldr	x1, [x1, #1024]
fffffff00863360c: mov	w2, #0
fffffff008633610: bl	#1083896	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633614: b	#-316	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff008633618: add	x8, x21, #736                   ; =736
fffffff00863361c: ldrsw	x9, [x19, #20]
fffffff008633620: lsl	x10, x9, #7
fffffff008633624: sub	x9, x10, x9, lsl #3
fffffff008633628: add	x10, x8, x9
fffffff00863362c: eor	x16, x8, x10
fffffff008633630: tst	x16, #0xffc0000000000000
fffffff008633634: b.eq	#8	 ; -> 0xfffffff00863363c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x458
fffffff008633638: movk	x10, #51362, lsl #48
fffffff00863363c: stp	x20, x21, [x19, #24]
fffffff008633640: stp	x22, x10, [x19, #40]
fffffff008633644: b	#-364	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff008633648: stp	x9, x10, [sp, #80]
fffffff00863364c: stp	x8, x21, [sp, #64]
fffffff008633650: adrp	x8, #-20295680
fffffff008633654: add	x8, x8, #2322                   ; =2322
fffffff008633658: stp	x8, x19, [sp, #48]
fffffff00863365c: mov	w8, #79
fffffff008633660: adrp	x9, #-20299776
fffffff008633664: add	x9, x9, #1692                   ; =1692
fffffff008633668: stp	x9, x8, [sp, #32]
fffffff00863366c: adrp	x8, #-20271104
fffffff008633670: add	x8, x8, #3515                   ; =3515
fffffff008633674: stp	x0, x8, [sp, #16]
fffffff008633678: mov	w8, #96
fffffff00863367c: adrp	x3, #-19832832
fffffff008633680: add	x3, x3, #465                    ; =465
fffffff008633684: stp	x24, x8, [sp]
fffffff008633688: adrp	x0, #-20611072
fffffff00863368c: add	x0, x0, #2064                   ; =2064
fffffff008633690: adrp	x1, #-8396800
fffffff008633694: ldr	x1, [x1, #1024]
fffffff008633698: mov	w2, #0
fffffff00863369c: bl	#1083756	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086336a0: b	#-456	 ; -> 0xfffffff0086334d8 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x2f4
fffffff0086336a4: hint	#34
fffffff0086336a8: pacibsp
fffffff0086336ac: sub	sp, sp, #144                    ; =144
fffffff0086336b0: stp	x26, x25, [sp, #64]
fffffff0086336b4: stp	x24, x23, [sp, #80]
fffffff0086336b8: stp	x22, x21, [sp, #96]
fffffff0086336bc: stp	x20, x19, [sp, #112]
fffffff0086336c0: stp	x29, x30, [sp, #128]
fffffff0086336c4: add	x29, sp, #128                   ; =128
fffffff0086336c8: mov	x20, x1
fffffff0086336cc: mov	x19, x0
fffffff0086336d0: mov	w0, #96
fffffff0086336d4: mov	w1, #6
fffffff0086336d8: bl	#405924	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086336dc: cbz	w0, #160	 ; -> 0xfffffff00863377c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x598
fffffff0086336e0: mov	w0, #96
fffffff0086336e4: bl	#405984	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086336e8: mov	x22, x0
fffffff0086336ec: bl	#890208	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086336f0: mov	x21, x0
fffffff0086336f4: mov	w0, #6
fffffff0086336f8: bl	#406020	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086336fc: ldr	x8, [x19, #8]
fffffff008633700: cbz	w22, #56	 ; -> 0xfffffff008633738 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x554
fffffff008633704: stp	x19, x8, [sp, #40]
fffffff008633708: adrp	x8, #-20156416
fffffff00863370c: add	x9, x8, #1792                   ; =1792
fffffff008633710: adrp	x8, #-20271104
fffffff008633714: add	x8, x8, #3515                   ; =3515
fffffff008633718: stp	x8, x9, [sp, #24]
fffffff00863371c: str	x0, [sp, #16]
fffffff008633720: mov	w8, #96
fffffff008633724: adrp	x0, #-20299776
fffffff008633728: add	x0, x0, #1935                   ; =1935
fffffff00863372c: stp	x21, x8, [sp]
fffffff008633730: bl	#1083832	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633734: b	#72	 ; -> 0xfffffff00863377c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x598
fffffff008633738: stp	x19, x8, [sp, #40]
fffffff00863373c: adrp	x8, #-20156416
fffffff008633740: add	x9, x8, #1792                   ; =1792
fffffff008633744: adrp	x8, #-20271104
fffffff008633748: add	x8, x8, #3515                   ; =3515
fffffff00863374c: stp	x8, x9, [sp, #24]
fffffff008633750: mov	w8, #96
fffffff008633754: stp	x8, x0, [sp, #8]
fffffff008633758: str	x21, [sp]
fffffff00863375c: adrp	x0, #-20611072
fffffff008633760: add	x0, x0, #2064                   ; =2064
fffffff008633764: adrp	x1, #-8396800
fffffff008633768: ldr	x1, [x1, #1024]
fffffff00863376c: adrp	x3, #-19832832
fffffff008633770: add	x3, x3, #669                    ; =669
fffffff008633774: mov	w2, #0
fffffff008633778: bl	#1083536	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff00863377c: mov	x22, #0
fffffff008633780: str	wzr, [x19, #112]
fffffff008633784: add	x23, x19, #128                  ; =128
fffffff008633788: mov	w24, #4
fffffff00863378c: mov	w25, #25824
fffffff008633790: mul	x8, x22, x25
fffffff008633794: add	x0, x23, x8
fffffff008633798: mov	x1, x20
fffffff00863379c: bl	#-507284	 ; -> 0xfffffff0085b7a08 __ZN13AVE_MD_LACost14PrepareTaskCmdEPK14_S_AVE_CmdInfoiP23_S_AVE_TaskInCmd_LACost+0x9cc
fffffff0086337a0: add	x22, x22, #1                    ; =1
fffffff0086337a4: subs	x24, x24, #1                    ; =1
fffffff0086337a8: b.ne	#-24	 ; -> 0xfffffff008633790 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x5ac
fffffff0086337ac: mov	x21, x0
fffffff0086337b0: mov	w0, #96
fffffff0086337b4: mov	w1, #6
fffffff0086337b8: bl	#405700	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086337bc: tbz	w0, #0, #164	 ; -> 0xfffffff008633860 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x67c
fffffff0086337c0: mov	w0, #96
fffffff0086337c4: bl	#405760	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086337c8: mov	x22, x0
fffffff0086337cc: bl	#889984	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086337d0: mov	x20, x0
fffffff0086337d4: mov	w0, #6
fffffff0086337d8: bl	#405796	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086337dc: ldr	x8, [x19, #8]
fffffff0086337e0: cbz	w22, #56	 ; -> 0xfffffff008633818 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x634
fffffff0086337e4: stp	x8, x21, [sp, #48]
fffffff0086337e8: adrp	x8, #-20156416
fffffff0086337ec: add	x8, x8, #1792                   ; =1792
fffffff0086337f0: stp	x8, x19, [sp, #32]
fffffff0086337f4: adrp	x8, #-20271104
fffffff0086337f8: add	x8, x8, #3515                   ; =3515
fffffff0086337fc: stp	x0, x8, [sp, #16]
fffffff008633800: mov	w8, #96
fffffff008633804: adrp	x0, #-20299776
fffffff008633808: add	x0, x0, #2023                   ; =2023
fffffff00863380c: stp	x20, x8, [sp]
fffffff008633810: bl	#1083608	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633814: b	#76	 ; -> 0xfffffff008633860 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x67c
fffffff008633818: mov	x9, x21
fffffff00863381c: stp	x8, x9, [sp, #48]
fffffff008633820: adrp	x8, #-20156416
fffffff008633824: add	x8, x8, #1792                   ; =1792
fffffff008633828: stp	x8, x19, [sp, #32]
fffffff00863382c: adrp	x8, #-20271104
fffffff008633830: add	x8, x8, #3515                   ; =3515
fffffff008633834: stp	x0, x8, [sp, #16]
fffffff008633838: mov	w8, #96
fffffff00863383c: stp	x20, x8, [sp]
fffffff008633840: adrp	x0, #-20611072
fffffff008633844: add	x0, x0, #2064                   ; =2064
fffffff008633848: adrp	x1, #-8396800
fffffff00863384c: ldr	x1, [x1, #1024]
fffffff008633850: adrp	x3, #-19832832
fffffff008633854: add	x3, x3, #706                    ; =706
fffffff008633858: mov	w2, #0
fffffff00863385c: bl	#1083308	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633860: mov	x0, x21
fffffff008633864: ldp	x29, x30, [sp, #128]
fffffff008633868: ldp	x20, x19, [sp, #112]
fffffff00863386c: ldp	x22, x21, [sp, #96]
fffffff008633870: ldp	x24, x23, [sp, #80]
fffffff008633874: ldp	x26, x25, [sp, #64]
fffffff008633878: add	sp, sp, #144                    ; =144
fffffff00863387c: retab
fffffff008633880: hint	#34
fffffff008633884: pacibsp
fffffff008633888: sub	sp, sp, #128                    ; =128
fffffff00863388c: stp	x24, x23, [sp, #64]
fffffff008633890: stp	x22, x21, [sp, #80]
fffffff008633894: stp	x20, x19, [sp, #96]
fffffff008633898: stp	x29, x30, [sp, #112]
fffffff00863389c: add	x29, sp, #112                   ; =112
fffffff0086338a0: mov	x19, x0
fffffff0086338a4: mov	w0, #96
fffffff0086338a8: mov	w1, #6
fffffff0086338ac: bl	#405456	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086338b0: cbz	w0, #160	 ; -> 0xfffffff008633950 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x76c
fffffff0086338b4: mov	w0, #96
fffffff0086338b8: bl	#405516	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086338bc: mov	x21, x0
fffffff0086338c0: bl	#889740	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086338c4: mov	x20, x0
fffffff0086338c8: mov	w0, #6
fffffff0086338cc: bl	#405552	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086338d0: ldr	x8, [x19, #8]
fffffff0086338d4: cbz	w21, #56	 ; -> 0xfffffff00863390c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x728
fffffff0086338d8: stp	x19, x8, [sp, #40]
fffffff0086338dc: adrp	x8, #-20299776
fffffff0086338e0: add	x9, x8, #1973                   ; =1973
fffffff0086338e4: adrp	x8, #-20271104
fffffff0086338e8: add	x8, x8, #3515                   ; =3515
fffffff0086338ec: stp	x8, x9, [sp, #24]
fffffff0086338f0: str	x0, [sp, #16]
fffffff0086338f4: mov	w8, #96
fffffff0086338f8: adrp	x0, #-20299776
fffffff0086338fc: add	x0, x0, #1935                   ; =1935
fffffff008633900: stp	x20, x8, [sp]
fffffff008633904: bl	#1083364	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633908: b	#72	 ; -> 0xfffffff008633950 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x76c
fffffff00863390c: stp	x19, x8, [sp, #40]
fffffff008633910: adrp	x8, #-20299776
fffffff008633914: add	x9, x8, #1973                   ; =1973
fffffff008633918: adrp	x8, #-20271104
fffffff00863391c: add	x8, x8, #3515                   ; =3515
fffffff008633920: stp	x8, x9, [sp, #24]
fffffff008633924: mov	w8, #96
fffffff008633928: stp	x8, x0, [sp, #8]
fffffff00863392c: str	x20, [sp]
fffffff008633930: adrp	x0, #-20611072
fffffff008633934: add	x0, x0, #2064                   ; =2064
fffffff008633938: adrp	x1, #-8396800
fffffff00863393c: ldr	x1, [x1, #1024]
fffffff008633940: adrp	x3, #-19832832
fffffff008633944: add	x3, x3, #593                    ; =593
fffffff008633948: mov	w2, #0
fffffff00863394c: bl	#1083068	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633950: mov	x0, x19
fffffff008633954: bl	#288	 ; -> 0xfffffff008633a74 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x890
fffffff008633958: add	x8, x19, #25, lsl #12           ; =102400
fffffff00863395c: add	x0, x8, #1024                   ; =1024
fffffff008633960: bl	#857332	 ; -> 0xfffffff008704e54 __Z19AVE_SVESched_ConfigP15_S_AVE_SVESchediP12_S_AVE_EUMapi+0x918
fffffff008633964: mov	x20, x0
fffffff008633968: mov	x21, #0
fffffff00863396c: str	xzr, [x19, #48]
fffffff008633970: add	x8, x19, #25, lsl #12           ; =102400
fffffff008633974: add	x22, x8, #1240                  ; =1240
fffffff008633978: mov	w23, #5
fffffff00863397c: add	x0, x22, x21, lsl #5
fffffff008633980: bl	#-763072	 ; -> 0xfffffff0085794c0 _AVE_ComposePosStr+0x14c
fffffff008633984: add	x21, x21, #1                    ; =1
fffffff008633988: subs	x23, x23, #1                    ; =1
fffffff00863398c: b.ne	#-16	 ; -> 0xfffffff00863397c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x798
fffffff008633990: add	x8, x19, #25, lsl #12           ; =102400
fffffff008633994: add	x8, x8, #1232                   ; =1232
fffffff008633998: str	wzr, [x8]
fffffff00863399c: add	x8, x19, #25, lsl #12           ; =102400
fffffff0086339a0: add	x0, x8, #1216                   ; =1216
fffffff0086339a4: bl	#-272588	 ; -> 0xfffffff0085f10d8 __Z22AVE_Enc_AlignDimension12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypePiS2_+0x23c
fffffff0086339a8: mov	w0, #96
fffffff0086339ac: mov	w1, #6
fffffff0086339b0: bl	#405196	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086339b4: tbz	w0, #0, #164	 ; -> 0xfffffff008633a58 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x874
fffffff0086339b8: mov	w0, #96
fffffff0086339bc: bl	#405256	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086339c0: mov	x22, x0
fffffff0086339c4: bl	#889480	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086339c8: mov	x21, x0
fffffff0086339cc: mov	w0, #6
fffffff0086339d0: bl	#405292	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086339d4: ldr	x8, [x19, #8]
fffffff0086339d8: cbz	w22, #56	 ; -> 0xfffffff008633a10 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x82c
fffffff0086339dc: stp	x8, x20, [sp, #48]
fffffff0086339e0: adrp	x8, #-20299776
fffffff0086339e4: add	x8, x8, #1973                   ; =1973
fffffff0086339e8: stp	x8, x19, [sp, #32]
fffffff0086339ec: adrp	x8, #-20271104
fffffff0086339f0: add	x8, x8, #3515                   ; =3515
fffffff0086339f4: stp	x0, x8, [sp, #16]
fffffff0086339f8: mov	w8, #96
fffffff0086339fc: adrp	x0, #-20299776
fffffff008633a00: add	x0, x0, #2023                   ; =2023
fffffff008633a04: stp	x21, x8, [sp]
fffffff008633a08: bl	#1083104	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633a0c: b	#76	 ; -> 0xfffffff008633a58 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x874
fffffff008633a10: mov	x9, x20
fffffff008633a14: stp	x8, x9, [sp, #48]
fffffff008633a18: adrp	x8, #-20299776
fffffff008633a1c: add	x8, x8, #1973                   ; =1973
fffffff008633a20: stp	x8, x19, [sp, #32]
fffffff008633a24: adrp	x8, #-20271104
fffffff008633a28: add	x8, x8, #3515                   ; =3515
fffffff008633a2c: stp	x0, x8, [sp, #16]
fffffff008633a30: mov	w8, #96
fffffff008633a34: stp	x21, x8, [sp]
fffffff008633a38: adrp	x0, #-20611072
fffffff008633a3c: add	x0, x0, #2064                   ; =2064
fffffff008633a40: adrp	x1, #-8396800
fffffff008633a44: ldr	x1, [x1, #1024]
fffffff008633a48: adrp	x3, #-19832832
fffffff008633a4c: add	x3, x3, #630                    ; =630
fffffff008633a50: mov	w2, #0
fffffff008633a54: bl	#1082804	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633a58: mov	x0, x20
fffffff008633a5c: ldp	x29, x30, [sp, #112]
fffffff008633a60: ldp	x20, x19, [sp, #96]
fffffff008633a64: ldp	x22, x21, [sp, #80]
fffffff008633a68: ldp	x24, x23, [sp, #64]
fffffff008633a6c: add	sp, sp, #128                    ; =128
fffffff008633a70: retab
fffffff008633a74: hint	#34
fffffff008633a78: pacibsp
fffffff008633a7c: sub	sp, sp, #128                    ; =128
fffffff008633a80: stp	x24, x23, [sp, #64]
fffffff008633a84: stp	x22, x21, [sp, #80]
fffffff008633a88: stp	x20, x19, [sp, #96]
fffffff008633a8c: stp	x29, x30, [sp, #112]
fffffff008633a90: add	x29, sp, #112                   ; =112
fffffff008633a94: mov	x19, x0
fffffff008633a98: mov	w0, #96
fffffff008633a9c: mov	w1, #6
fffffff008633aa0: bl	#404956	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008633aa4: cbz	w0, #160	 ; -> 0xfffffff008633b44 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x960
fffffff008633aa8: mov	w0, #96
fffffff008633aac: bl	#405016	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008633ab0: mov	x21, x0
fffffff008633ab4: bl	#889240	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008633ab8: mov	x20, x0
fffffff008633abc: mov	w0, #6
fffffff008633ac0: bl	#405052	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633ac4: ldr	x8, [x19, #8]
fffffff008633ac8: cbz	w21, #56	 ; -> 0xfffffff008633b00 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x91c
fffffff008633acc: stp	x19, x8, [sp, #40]
fffffff008633ad0: adrp	x8, #-20156416
fffffff008633ad4: add	x9, x8, #1803                   ; =1803
fffffff008633ad8: adrp	x8, #-20271104
fffffff008633adc: add	x8, x8, #3515                   ; =3515
fffffff008633ae0: stp	x8, x9, [sp, #24]
fffffff008633ae4: str	x0, [sp, #16]
fffffff008633ae8: mov	w8, #96
fffffff008633aec: adrp	x0, #-20299776
fffffff008633af0: add	x0, x0, #1935                   ; =1935
fffffff008633af4: stp	x20, x8, [sp]
fffffff008633af8: bl	#1082864	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633afc: b	#72	 ; -> 0xfffffff008633b44 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x960
fffffff008633b00: stp	x19, x8, [sp, #40]
fffffff008633b04: adrp	x8, #-20156416
fffffff008633b08: add	x9, x8, #1803                   ; =1803
fffffff008633b0c: adrp	x8, #-20271104
fffffff008633b10: add	x8, x8, #3515                   ; =3515
fffffff008633b14: stp	x8, x9, [sp, #24]
fffffff008633b18: mov	w8, #96
fffffff008633b1c: stp	x8, x0, [sp, #8]
fffffff008633b20: str	x20, [sp]
fffffff008633b24: adrp	x0, #-20611072
fffffff008633b28: add	x0, x0, #2064                   ; =2064
fffffff008633b2c: adrp	x1, #-8396800
fffffff008633b30: ldr	x1, [x1, #1024]
fffffff008633b34: adrp	x3, #-19832832
fffffff008633b38: add	x3, x3, #745                    ; =745
fffffff008633b3c: mov	w2, #0
fffffff008633b40: bl	#1082568	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633b44: ldr	w8, [x19, #112]
fffffff008633b48: cmp	w8, #1                          ; =1
fffffff008633b4c: b.lt	#68	 ; -> 0xfffffff008633b90 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x9ac
fffffff008633b50: mov	x21, #0
fffffff008633b54: add	x22, x19, #128                  ; =128
fffffff008633b58: mov	w23, #25824
fffffff008633b5c: mul	x8, x21, x23
fffffff008633b60: add	x0, x22, x8
fffffff008633b64: eor	x16, x22, x0
fffffff008633b68: tst	x16, #0xffc0000000000000
fffffff008633b6c: b.eq	#8	 ; -> 0xfffffff008633b74 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x990
fffffff008633b70: movk	x0, #51362, lsl #48
fffffff008633b74: bl	#-507640	 ; -> 0xfffffff0085b7c7c __ZN13AVE_MD_LACost14PrepareTaskCmdEPK14_S_AVE_CmdInfoiP23_S_AVE_TaskInCmd_LACost+0xc40
fffffff008633b78: add	x21, x21, #1                    ; =1
fffffff008633b7c: ldrsw	x8, [x19, #112]
fffffff008633b80: cmp	x21, x8
fffffff008633b84: b.lt	#-40	 ; -> 0xfffffff008633b5c __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x978
fffffff008633b88: mov	x20, x0
fffffff008633b8c: b	#8	 ; -> 0xfffffff008633b94 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0x9b0
fffffff008633b90: mov	w20, #0
fffffff008633b94: str	wzr, [x19, #112]
fffffff008633b98: mov	w0, #96
fffffff008633b9c: mov	w1, #6
fffffff008633ba0: bl	#404700	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff008633ba4: tbz	w0, #0, #164	 ; -> 0xfffffff008633c48 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0xa64
fffffff008633ba8: mov	w0, #96
fffffff008633bac: bl	#404760	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff008633bb0: mov	x22, x0
fffffff008633bb4: bl	#888984	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff008633bb8: mov	x21, x0
fffffff008633bbc: mov	w0, #6
fffffff008633bc0: bl	#404796	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff008633bc4: ldr	x8, [x19, #8]
fffffff008633bc8: cbz	w22, #56	 ; -> 0xfffffff008633c00 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0xa1c
fffffff008633bcc: stp	x8, x20, [sp, #48]
fffffff008633bd0: adrp	x8, #-20156416
fffffff008633bd4: add	x8, x8, #1803                   ; =1803
fffffff008633bd8: stp	x8, x19, [sp, #32]
fffffff008633bdc: adrp	x8, #-20271104
fffffff008633be0: add	x8, x8, #3515                   ; =3515
fffffff008633be4: stp	x0, x8, [sp, #16]
fffffff008633be8: mov	w8, #96
fffffff008633bec: adrp	x0, #-20299776
fffffff008633bf0: add	x0, x0, #2023                   ; =2023
fffffff008633bf4: stp	x21, x8, [sp]
fffffff008633bf8: bl	#1082608	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff008633bfc: b	#76	 ; -> 0xfffffff008633c48 __ZN6AVE_MD4InitEPK10_S_AVE_CfgPvP14_S_AVE_History+0xa64
fffffff008633c00: mov	x9, x20
fffffff008633c04: stp	x8, x9, [sp, #48]
fffffff008633c08: adrp	x8, #-20156416
fffffff008633c0c: add	x8, x8, #1803                   ; =1803
fffffff008633c10: stp	x8, x19, [sp, #32]
fffffff008633c14: adrp	x8, #-20271104
fffffff008633c18: add	x8, x8, #3515                   ; =3515
fffffff008633c1c: stp	x0, x8, [sp, #16]
fffffff008633c20: mov	w8, #96
fffffff008633c24: stp	x21, x8, [sp]
fffffff008633c28: adrp	x0, #-20611072
fffffff008633c2c: add	x0, x0, #2064                   ; =2064
fffffff008633c30: adrp	x1, #-8396800
fffffff008633c34: ldr	x1, [x1, #1024]
fffffff008633c38: adrp	x3, #-19832832
fffffff008633c3c: add	x3, x3, #782                    ; =782
fffffff008633c40: mov	w2, #0
fffffff008633c44: bl	#1082308	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff008633c48: mov	x0, x20
fffffff008633c4c: ldp	x29, x30, [sp, #112]
fffffff008633c50: ldp	x20, x19, [sp, #96]
fffffff008633c54: ldp	x22, x21, [sp, #80]
fffffff008633c58: ldp	x24, x23, [sp, #64]
fffffff008633c5c: add	sp, sp, #128                    ; =128
fffffff008633c60: retab

