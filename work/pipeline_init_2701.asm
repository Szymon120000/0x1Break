00000000fffffff0086f773c <__ZN12AVE_Pipeline4InitEyPv>:
fffffff0086f773c: hint	#34
fffffff0086f7740: pacibsp
fffffff0086f7744: sub	sp, sp, #144                    ; =144
fffffff0086f7748: stp	x24, x23, [sp, #80]
fffffff0086f774c: stp	x22, x21, [sp, #96]
fffffff0086f7750: stp	x20, x19, [sp, #112]
fffffff0086f7754: stp	x29, x30, [sp, #128]
fffffff0086f7758: add	x29, sp, #128                   ; =128
fffffff0086f775c: mov	x20, x2
fffffff0086f7760: mov	x19, x1
fffffff0086f7764: mov	x21, x0
fffffff0086f7768: mov	w0, #127
fffffff0086f776c: mov	w1, #6
fffffff0086f7770: bl	#-397044	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7774: cbz	w0, #84	 ; -> 0xfffffff0086f77c8 __ZN12AVE_Pipeline4InitEyPv+0x8c
fffffff0086f7778: mov	w0, #127
fffffff0086f777c: bl	#-396984	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7780: mov	x23, x0
fffffff0086f7784: bl	#87240	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7788: mov	x22, x0
fffffff0086f778c: mov	w0, #6
fffffff0086f7790: bl	#-396948	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7794: cbz	w23, #84	 ; -> 0xfffffff0086f77e8 __ZN12AVE_Pipeline4InitEyPv+0xac
fffffff0086f7798: stp	x19, x20, [sp, #40]
fffffff0086f779c: adrp	x8, #-21102592
fffffff0086f77a0: add	x9, x8, #1692                   ; =1692
fffffff0086f77a4: adrp	x8, #-20848640
fffffff0086f77a8: add	x8, x8, #533                    ; =533
fffffff0086f77ac: stp	x8, x9, [sp, #24]
fffffff0086f77b0: str	x0, [sp, #16]
fffffff0086f77b4: mov	w8, #127
fffffff0086f77b8: adrp	x0, #-20852736
fffffff0086f77bc: add	x0, x0, #2980                   ; =2980
fffffff0086f77c0: stp	x22, x8, [sp]
fffffff0086f77c4: bl	#280868	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f77c8: cbz	x20, #104	 ; -> 0xfffffff0086f7830 __ZN12AVE_Pipeline4InitEyPv+0xf4
fffffff0086f77cc: str	x19, [x21]
fffffff0086f77d0: str	x20, [x21, #16]
fffffff0086f77d4: bl	#-1477564	 ; -> 0xfffffff00858ec18 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x208
fffffff0086f77d8: str	x0, [x21, #8]
fffffff0086f77dc: cbz	x0, #188	 ; -> 0xfffffff0086f7898 __ZN12AVE_Pipeline4InitEyPv+0x15c
fffffff0086f77e0: mov	w21, #0
fffffff0086f77e4: b	#448	 ; -> 0xfffffff0086f79a4 __ZN12AVE_Pipeline4InitEyPv+0x268
fffffff0086f77e8: stp	x19, x20, [sp, #40]
fffffff0086f77ec: adrp	x8, #-21102592
fffffff0086f77f0: add	x9, x8, #1692                   ; =1692
fffffff0086f77f4: adrp	x8, #-20848640
fffffff0086f77f8: add	x8, x8, #533                    ; =533
fffffff0086f77fc: stp	x8, x9, [sp, #24]
fffffff0086f7800: mov	w8, #127
fffffff0086f7804: stp	x8, x0, [sp, #8]
fffffff0086f7808: str	x22, [sp]
fffffff0086f780c: adrp	x0, #-21413888
fffffff0086f7810: add	x0, x0, #2064                   ; =2064
fffffff0086f7814: adrp	x1, #-9199616
fffffff0086f7818: ldr	x1, [x1, #1024]
fffffff0086f781c: adrp	x3, #-20480000
fffffff0086f7820: add	x3, x3, #3897                   ; =3897
fffffff0086f7824: mov	w2, #0
fffffff0086f7828: bl	#280544	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f782c: cbnz	x20, #-96	 ; -> 0xfffffff0086f77cc __ZN12AVE_Pipeline4InitEyPv+0x90
fffffff0086f7830: mov	w0, #127
fffffff0086f7834: mov	w1, #4
fffffff0086f7838: bl	#-397244	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f783c: cbz	w0, #272	 ; -> 0xfffffff0086f794c __ZN12AVE_Pipeline4InitEyPv+0x210
fffffff0086f7840: mov	w0, #127
fffffff0086f7844: bl	#-397184	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7848: mov	x22, x0
fffffff0086f784c: bl	#87040	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7850: mov	x21, x0
fffffff0086f7854: mov	w0, #4
fffffff0086f7858: bl	#-397148	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f785c: cbz	w22, #168	 ; -> 0xfffffff0086f7904 __ZN12AVE_Pipeline4InitEyPv+0x1c8
fffffff0086f7860: stp	x19, xzr, [sp, #48]
fffffff0086f7864: adrp	x8, #-21004288
fffffff0086f7868: add	x8, x8, #3663                   ; =3663
fffffff0086f786c: mov	w9, #61
fffffff0086f7870: stp	x9, x8, [sp, #32]
fffffff0086f7874: adrp	x8, #-21102592
fffffff0086f7878: add	x8, x8, #1692                   ; =1692
fffffff0086f787c: stp	x0, x8, [sp, #16]
fffffff0086f7880: mov	w8, #127
fffffff0086f7884: adrp	x0, #-20852736
fffffff0086f7888: add	x0, x0, #3018                   ; =3018
fffffff0086f788c: stp	x21, x8, [sp]
fffffff0086f7890: bl	#280664	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7894: b	#184	 ; -> 0xfffffff0086f794c __ZN12AVE_Pipeline4InitEyPv+0x210
fffffff0086f7898: mov	w0, #127
fffffff0086f789c: mov	w1, #4
fffffff0086f78a0: bl	#-397348	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f78a4: cbz	w0, #252	 ; -> 0xfffffff0086f79a0 __ZN12AVE_Pipeline4InitEyPv+0x264
fffffff0086f78a8: mov	w0, #127
fffffff0086f78ac: bl	#-397288	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f78b0: mov	x22, x0
fffffff0086f78b4: bl	#86936	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f78b8: mov	x21, x0
fffffff0086f78bc: mov	w0, #4
fffffff0086f78c0: bl	#-397252	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f78c4: cbz	w22, #144	 ; -> 0xfffffff0086f7954 __ZN12AVE_Pipeline4InitEyPv+0x218
fffffff0086f78c8: stp	x20, xzr, [sp, #56]
fffffff0086f78cc: adrp	x8, #-20992000
fffffff0086f78d0: add	x8, x8, #2655                   ; =2655
fffffff0086f78d4: mov	w9, #68
fffffff0086f78d8: stp	x8, x19, [sp, #40]
fffffff0086f78dc: adrp	x8, #-21102592
fffffff0086f78e0: add	x8, x8, #1692                   ; =1692
fffffff0086f78e4: stp	x8, x9, [sp, #24]
fffffff0086f78e8: str	x0, [sp, #16]
fffffff0086f78ec: mov	w8, #127
fffffff0086f78f0: adrp	x0, #-20852736
fffffff0086f78f4: add	x0, x0, #3071                   ; =3071
fffffff0086f78f8: stp	x21, x8, [sp]
fffffff0086f78fc: bl	#280556	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7900: b	#160	 ; -> 0xfffffff0086f79a0 __ZN12AVE_Pipeline4InitEyPv+0x264
fffffff0086f7904: stp	x19, xzr, [sp, #48]
fffffff0086f7908: adrp	x8, #-21004288
fffffff0086f790c: add	x8, x8, #3663                   ; =3663
fffffff0086f7910: mov	w9, #61
fffffff0086f7914: stp	x9, x8, [sp, #32]
fffffff0086f7918: adrp	x8, #-21102592
fffffff0086f791c: add	x8, x8, #1692                   ; =1692
fffffff0086f7920: stp	x0, x8, [sp, #16]
fffffff0086f7924: mov	w8, #127
fffffff0086f7928: stp	x21, x8, [sp]
fffffff0086f792c: adrp	x0, #-21413888
fffffff0086f7930: add	x0, x0, #2064                   ; =2064
fffffff0086f7934: adrp	x1, #-9199616
fffffff0086f7938: ldr	x1, [x1, #1024]
fffffff0086f793c: adrp	x3, #-20480000
fffffff0086f7940: add	x3, x3, #3934                   ; =3934
fffffff0086f7944: mov	w2, #0
fffffff0086f7948: bl	#280256	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f794c: mov	w21, #-1001
fffffff0086f7950: b	#84	 ; -> 0xfffffff0086f79a4 __ZN12AVE_Pipeline4InitEyPv+0x268
fffffff0086f7954: stp	x20, xzr, [sp, #56]
fffffff0086f7958: adrp	x8, #-20992000
fffffff0086f795c: add	x8, x8, #2655                   ; =2655
fffffff0086f7960: mov	w9, #68
fffffff0086f7964: stp	x8, x19, [sp, #40]
fffffff0086f7968: adrp	x8, #-21102592
fffffff0086f796c: add	x8, x8, #1692                   ; =1692
fffffff0086f7970: stp	x8, x9, [sp, #24]
fffffff0086f7974: mov	w8, #127
fffffff0086f7978: stp	x8, x0, [sp, #8]
fffffff0086f797c: str	x21, [sp]
fffffff0086f7980: adrp	x0, #-21413888
fffffff0086f7984: add	x0, x0, #2064                   ; =2064
fffffff0086f7988: adrp	x1, #-9199616
fffffff0086f798c: ldr	x1, [x1, #1024]
fffffff0086f7990: adrp	x3, #-20480000
fffffff0086f7994: add	x3, x3, #3986                   ; =3986
fffffff0086f7998: mov	w2, #0
fffffff0086f799c: bl	#280172	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f79a0: mov	w21, #-1003
fffffff0086f79a4: mov	w0, #127
fffffff0086f79a8: mov	w1, #6
fffffff0086f79ac: bl	#-397616	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f79b0: cbz	w0, #160	 ; -> 0xfffffff0086f7a50 __ZN12AVE_Pipeline4InitEyPv+0x314
fffffff0086f79b4: mov	w0, #127
fffffff0086f79b8: bl	#-397556	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f79bc: mov	x23, x0
fffffff0086f79c0: bl	#86668	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f79c4: mov	x22, x0
fffffff0086f79c8: mov	w0, #6
fffffff0086f79cc: bl	#-397520	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f79d0: cbz	w23, #56	 ; -> 0xfffffff0086f7a08 __ZN12AVE_Pipeline4InitEyPv+0x2cc
fffffff0086f79d4: stp	x20, x21, [sp, #48]
fffffff0086f79d8: adrp	x8, #-21102592
fffffff0086f79dc: add	x8, x8, #1692                   ; =1692
fffffff0086f79e0: stp	x8, x19, [sp, #32]
fffffff0086f79e4: adrp	x8, #-20848640
fffffff0086f79e8: add	x8, x8, #533                    ; =533
fffffff0086f79ec: stp	x0, x8, [sp, #16]
fffffff0086f79f0: mov	w8, #127
fffffff0086f79f4: adrp	x0, #-20852736
fffffff0086f79f8: add	x0, x0, #3131                   ; =3131
fffffff0086f79fc: stp	x22, x8, [sp]
fffffff0086f7a00: bl	#280296	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7a04: b	#76	 ; -> 0xfffffff0086f7a50 __ZN12AVE_Pipeline4InitEyPv+0x314
fffffff0086f7a08: mov	x8, x21
fffffff0086f7a0c: stp	x20, x8, [sp, #48]
fffffff0086f7a10: adrp	x8, #-21102592
fffffff0086f7a14: add	x8, x8, #1692                   ; =1692
fffffff0086f7a18: stp	x8, x19, [sp, #32]
fffffff0086f7a1c: adrp	x8, #-20848640
fffffff0086f7a20: add	x8, x8, #533                    ; =533
fffffff0086f7a24: stp	x0, x8, [sp, #16]
fffffff0086f7a28: mov	w8, #127
fffffff0086f7a2c: stp	x22, x8, [sp]
fffffff0086f7a30: adrp	x0, #-21413888
fffffff0086f7a34: add	x0, x0, #2064                   ; =2064
fffffff0086f7a38: adrp	x1, #-9199616
fffffff0086f7a3c: ldr	x1, [x1, #1024]
fffffff0086f7a40: adrp	x3, #-20480000
fffffff0086f7a44: add	x3, x3, #4045                   ; =4045
fffffff0086f7a48: mov	w2, #0
fffffff0086f7a4c: bl	#279996	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f7a50: mov	x0, x21
fffffff0086f7a54: ldp	x29, x30, [sp, #128]
fffffff0086f7a58: ldp	x20, x19, [sp, #112]
fffffff0086f7a5c: ldp	x22, x21, [sp, #96]
fffffff0086f7a60: ldp	x24, x23, [sp, #80]
fffffff0086f7a64: add	sp, sp, #144                    ; =144
fffffff0086f7a68: retab
fffffff0086f7a6c: hint	#34
fffffff0086f7a70: pacibsp
fffffff0086f7a74: sub	sp, sp, #112                    ; =112
fffffff0086f7a78: stp	x22, x21, [sp, #64]
fffffff0086f7a7c: stp	x20, x19, [sp, #80]
fffffff0086f7a80: stp	x29, x30, [sp, #96]
fffffff0086f7a84: add	x29, sp, #96                    ; =96
fffffff0086f7a88: mov	x19, x0
fffffff0086f7a8c: mov	w0, #127
fffffff0086f7a90: mov	w1, #6
fffffff0086f7a94: bl	#-397848	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7a98: cbz	w0, #160	 ; -> 0xfffffff0086f7b38 __ZN12AVE_Pipeline4InitEyPv+0x3fc
fffffff0086f7a9c: mov	w0, #127
fffffff0086f7aa0: bl	#-397788	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7aa4: mov	x21, x0
fffffff0086f7aa8: bl	#86436	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7aac: mov	x20, x0
fffffff0086f7ab0: mov	w0, #6
fffffff0086f7ab4: bl	#-397752	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7ab8: ldr	x8, [x19]
fffffff0086f7abc: cbz	w21, #56	 ; -> 0xfffffff0086f7af4 __ZN12AVE_Pipeline4InitEyPv+0x3b8
fffffff0086f7ac0: stp	x19, x8, [sp, #40]
fffffff0086f7ac4: adrp	x8, #-20852736
fffffff0086f7ac8: add	x9, x8, #3434                   ; =3434
fffffff0086f7acc: adrp	x8, #-20848640
fffffff0086f7ad0: add	x8, x8, #533                    ; =533
fffffff0086f7ad4: stp	x8, x9, [sp, #24]
fffffff0086f7ad8: str	x0, [sp, #16]
fffffff0086f7adc: mov	w8, #127
fffffff0086f7ae0: adrp	x0, #-21102592
fffffff0086f7ae4: add	x0, x0, #1935                   ; =1935
fffffff0086f7ae8: stp	x20, x8, [sp]
fffffff0086f7aec: bl	#280060	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7af0: b	#72	 ; -> 0xfffffff0086f7b38 __ZN12AVE_Pipeline4InitEyPv+0x3fc
fffffff0086f7af4: stp	x19, x8, [sp, #40]
fffffff0086f7af8: adrp	x8, #-20852736
fffffff0086f7afc: add	x9, x8, #3434                   ; =3434
fffffff0086f7b00: adrp	x8, #-20848640
fffffff0086f7b04: add	x8, x8, #533                    ; =533
fffffff0086f7b08: stp	x8, x9, [sp, #24]
fffffff0086f7b0c: mov	w8, #127
fffffff0086f7b10: stp	x8, x0, [sp, #8]
fffffff0086f7b14: str	x20, [sp]
fffffff0086f7b18: adrp	x0, #-21413888
fffffff0086f7b1c: add	x0, x0, #2064                   ; =2064
fffffff0086f7b20: adrp	x1, #-9199616
fffffff0086f7b24: ldr	x1, [x1, #1024]
fffffff0086f7b28: adrp	x3, #-20475904
fffffff0086f7b2c: add	x3, x3, #687                    ; =687
fffffff0086f7b30: mov	w2, #0
fffffff0086f7b34: bl	#279764	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f7b38: ldr	x0, [x19, #8]
fffffff0086f7b3c: bl	#-1478248	 ; -> 0xfffffff00858ecd4 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x2c4
fffffff0086f7b40: ldr	w8, [x19, #28]
fffffff0086f7b44: cmp	w8, #1                          ; =1
fffffff0086f7b48: b.lt	#68	 ; -> 0xfffffff0086f7b8c __ZN12AVE_Pipeline4InitEyPv+0x450
fffffff0086f7b4c: mov	x20, #0
fffffff0086f7b50: add	x21, x19, #32                   ; =32
fffffff0086f7b54: ldr	x0, [x21, x20, lsl #3]
fffffff0086f7b58: cbz	x0, #40	 ; -> 0xfffffff0086f7b80 __ZN12AVE_Pipeline4InitEyPv+0x444
fffffff0086f7b5c: ldr	x16, [x0]
fffffff0086f7b60: mov	x17, x0
fffffff0086f7b64: movk	x17, #33523, lsl #48
fffffff0086f7b68: autda	x16, x17
fffffff0086f7b6c: ldr	x8, [x16, #8]!
fffffff0086f7b70: movk	x16, #41823, lsl #48
fffffff0086f7b74: blraa	x8, x16
fffffff0086f7b78: str	xzr, [x21, x20, lsl #3]
fffffff0086f7b7c: ldr	w8, [x19, #28]
fffffff0086f7b80: add	x20, x20, #1                    ; =1
fffffff0086f7b84: cmp	x20, w8, sxtw
fffffff0086f7b88: b.lt	#-52	 ; -> 0xfffffff0086f7b54 __ZN12AVE_Pipeline4InitEyPv+0x418
fffffff0086f7b8c: ldr	x0, [x19, #8]
fffffff0086f7b90: bl	#-1478268	 ; -> 0xfffffff00858ed14 __Z22AVE_MCTF_SMapSet_PrintPK16_S_AVE_MCTF_SMapijiPKci+0x304
fffffff0086f7b94: mov	w0, #127
fffffff0086f7b98: mov	w1, #6
fffffff0086f7b9c: bl	#-398112	 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
fffffff0086f7ba0: tbz	w0, #0, #160	 ; -> 0xfffffff0086f7c40 __ZN12AVE_Pipeline4InitEyPv+0x504
fffffff0086f7ba4: mov	w0, #127
fffffff0086f7ba8: bl	#-398052	 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
fffffff0086f7bac: mov	x21, x0
fffffff0086f7bb0: bl	#86172	 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
fffffff0086f7bb4: mov	x20, x0
fffffff0086f7bb8: mov	w0, #6
fffffff0086f7bbc: bl	#-398016	 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
fffffff0086f7bc0: ldr	x8, [x19]
fffffff0086f7bc4: cbz	w21, #56	 ; -> 0xfffffff0086f7bfc __ZN12AVE_Pipeline4InitEyPv+0x4c0
fffffff0086f7bc8: stp	x8, xzr, [sp, #48]
fffffff0086f7bcc: adrp	x8, #-20852736
fffffff0086f7bd0: add	x8, x8, #3434                   ; =3434
fffffff0086f7bd4: stp	x8, x19, [sp, #32]
fffffff0086f7bd8: adrp	x8, #-20848640
fffffff0086f7bdc: add	x8, x8, #533                    ; =533
fffffff0086f7be0: stp	x0, x8, [sp, #16]
fffffff0086f7be4: mov	w8, #127
fffffff0086f7be8: adrp	x0, #-21102592
fffffff0086f7bec: add	x0, x0, #2023                   ; =2023
fffffff0086f7bf0: stp	x20, x8, [sp]
fffffff0086f7bf4: bl	#279796	 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
fffffff0086f7bf8: b	#72	 ; -> 0xfffffff0086f7c40 __ZN12AVE_Pipeline4InitEyPv+0x504
fffffff0086f7bfc: stp	x8, xzr, [sp, #48]
fffffff0086f7c00: adrp	x8, #-20852736
fffffff0086f7c04: add	x8, x8, #3434                   ; =3434
fffffff0086f7c08: stp	x8, x19, [sp, #32]
fffffff0086f7c0c: adrp	x8, #-20848640
fffffff0086f7c10: add	x8, x8, #533                    ; =533
fffffff0086f7c14: stp	x0, x8, [sp, #16]
fffffff0086f7c18: mov	w8, #127
fffffff0086f7c1c: stp	x20, x8, [sp]
fffffff0086f7c20: adrp	x0, #-21413888
fffffff0086f7c24: add	x0, x0, #2064                   ; =2064
fffffff0086f7c28: adrp	x1, #-9199616
fffffff0086f7c2c: ldr	x1, [x1, #1024]
fffffff0086f7c30: adrp	x3, #-20475904
fffffff0086f7c34: add	x3, x3, #724                    ; =724
fffffff0086f7c38: mov	w2, #0
fffffff0086f7c3c: bl	#279500	 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
fffffff0086f7c40: mov	w0, #0
fffffff0086f7c44: ldp	x29, x30, [sp, #96]
fffffff0086f7c48: ldp	x20, x19, [sp, #80]
fffffff0086f7c4c: ldp	x22, x21, [sp, #64]
fffffff0086f7c50: add	sp, sp, #112                    ; =112
fffffff0086f7c54: retab

