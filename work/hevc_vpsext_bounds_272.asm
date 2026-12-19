0xfffffff00860ef08: hint	#34
0xfffffff00860ef0c: pacibsp
0xfffffff00860ef10: sub	sp, sp, #160                    ; =160
0xfffffff00860ef14: stp	x24, x23, [sp, #96]
0xfffffff00860ef18: stp	x22, x21, [sp, #112]
0xfffffff00860ef1c: stp	x20, x19, [sp, #128]
0xfffffff00860ef20: stp	x29, x30, [sp, #144]
0xfffffff00860ef24: add	x29, sp, #144                   ; =144
0xfffffff00860ef28: mov	x20, x1
0xfffffff00860ef2c: mov	x19, x0
0xfffffff00860ef30: ldr	w8, [x1, #4]
0xfffffff00860ef34: cmp	w8, #64                         ; =64
0xfffffff00860ef38: b.hs	#200 ; -> 0xfffffff00860f000 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0xf8
0xfffffff00860ef3c: mov	w9, #6720
0xfffffff00860ef40: add	x23, x20, x9
0xfffffff00860ef44: ldr	w10, [x20, #3960]
0xfffffff00860ef48: ldrb	w9, [x23]
0xfffffff00860ef4c: add	w10, w10, w9
0xfffffff00860ef50: add	w10, w10, #1                    ; =1
0xfffffff00860ef54: cmp	w10, #65                        ; =65
0xfffffff00860ef58: b.hs	#276 ; -> 0xfffffff00860f06c __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x164
0xfffffff00860ef5c: mov	w11, #10821
0xfffffff00860ef60: add	x24, x20, x11
0xfffffff00860ef64: ldrb	w11, [x24]
0xfffffff00860ef68: add	w10, w10, w11
0xfffffff00860ef6c: cmp	w10, #64                        ; =64
0xfffffff00860ef70: b.hi	#364 ; -> 0xfffffff00860f0dc __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x1d4
0xfffffff00860ef74: mov	w10, #0
0xfffffff00860ef78: mov	w11, #6139
0xfffffff00860ef7c: add	x23, x20, x11
0xfffffff00860ef80: mov	w22, w10
0xfffffff00860ef84: ldrb	w10, [x23, w10, uxtw]
0xfffffff00860ef88: cmp	w10, #64                        ; =64
0xfffffff00860ef8c: b.hs	#544 ; -> 0xfffffff00860f1ac __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x2a4
0xfffffff00860ef90: add	w10, w22, #1                    ; =1
0xfffffff00860ef94: cmp	w10, w8
0xfffffff00860ef98: b.ls	#-24 ; -> 0xfffffff00860ef80 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x78
0xfffffff00860ef9c: cbz	w9, #92 ; -> 0xfffffff00860eff8 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0xf0
0xfffffff00860efa0: mov	x22, #0
0xfffffff00860efa4: mov	w10, #6721
0xfffffff00860efa8: add	x10, x20, x10
0xfffffff00860efac: cmp	w8, #1                          ; =1
0xfffffff00860efb0: csinc	w11, w8, wzr, hi
0xfffffff00860efb4: add	w11, w11, #1                    ; =1
0xfffffff00860efb8: sub	x11, x11, #1                    ; =1
0xfffffff00860efbc: cbz	w8, #48 ; -> 0xfffffff00860efec __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0xe4
0xfffffff00860efc0: mov	w23, #0
0xfffffff00860efc4: mov	x12, x11
0xfffffff00860efc8: mov	w13, #1
0xfffffff00860efcc: add	x14, x10, x22, lsl #6
0xfffffff00860efd0: ldrb	w14, [x14, x13]
0xfffffff00860efd4: add	w23, w23, w14
0xfffffff00860efd8: add	x13, x13, #1                    ; =1
0xfffffff00860efdc: subs	x12, x12, #1                    ; =1
0xfffffff00860efe0: b.ne	#-20 ; -> 0xfffffff00860efcc __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0xc4
0xfffffff00860efe4: cmp	w23, #65                        ; =65
0xfffffff00860efe8: b.hs	#808 ; -> 0xfffffff00860f310 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x408
0xfffffff00860efec: add	x22, x22, #1                    ; =1
0xfffffff00860eff0: cmp	x22, x9
0xfffffff00860eff4: b.ne	#-56 ; -> 0xfffffff00860efbc __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0xb4
0xfffffff00860eff8: mov	w0, #0
0xfffffff00860effc: b	#972 ; -> 0xfffffff00860f3c8 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4c0
0xfffffff00860f000: mov	w0, #116
0xfffffff00860f004: mov	w1, #4
0xfffffff00860f008: bl	#772320 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860f00c: cbz	w0, #952 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f010: mov	w0, #116
0xfffffff00860f014: bl	#772380 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860f018: mov	x22, x0
0xfffffff00860f01c: bl	#1257868 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860f020: mov	x21, x0
0xfffffff00860f024: mov	w0, #4
0xfffffff00860f028: bl	#772416 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860f02c: ldr	w8, [x20, #4]
0xfffffff00860f030: mov	w9, #64
0xfffffff00860f034: cbz	w22, #296 ; -> 0xfffffff00860f15c __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x254
0xfffffff00860f038: stp	x8, x9, [sp, #56]
0xfffffff00860f03c: adrp	x8, #-20021248
0xfffffff00860f040: add	x8, x8, #1813                   ; =1813
0xfffffff00860f044: mov	w9, #546
0xfffffff00860f048: stp	x8, x19, [sp, #40]
0xfffffff00860f04c: adrp	x8, #-20021248
0xfffffff00860f050: add	x8, x8, #1786                   ; =1786
0xfffffff00860f054: stp	x8, x9, [sp, #24]
0xfffffff00860f058: str	x0, [sp, #16]
0xfffffff00860f05c: mov	w8, #116
0xfffffff00860f060: adrp	x0, #-20021248
0xfffffff00860f064: add	x0, x0, #1702                   ; =1702
0xfffffff00860f068: b	#232 ; -> 0xfffffff00860f150 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x248
0xfffffff00860f06c: mov	w0, #116
0xfffffff00860f070: mov	w1, #4
0xfffffff00860f074: bl	#772212 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860f078: cbz	w0, #844 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f07c: mov	w0, #116
0xfffffff00860f080: bl	#772272 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860f084: mov	x22, x0
0xfffffff00860f088: bl	#1257760 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860f08c: mov	x21, x0
0xfffffff00860f090: mov	w0, #4
0xfffffff00860f094: bl	#772308 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860f098: ldr	w8, [x20, #3960]
0xfffffff00860f09c: ldrb	w9, [x23]
0xfffffff00860f0a0: mov	w10, #64
0xfffffff00860f0a4: cbz	w22, #376 ; -> 0xfffffff00860f21c __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x314
0xfffffff00860f0a8: stp	x9, x10, [sp, #64]
0xfffffff00860f0ac: stp	x19, x8, [sp, #48]
0xfffffff00860f0b0: adrp	x8, #-20021248
0xfffffff00860f0b4: add	x8, x8, #1933                   ; =1933
0xfffffff00860f0b8: mov	w9, #553
0xfffffff00860f0bc: stp	x9, x8, [sp, #32]
0xfffffff00860f0c0: adrp	x8, #-20021248
0xfffffff00860f0c4: add	x8, x8, #1786                   ; =1786
0xfffffff00860f0c8: stp	x0, x8, [sp, #16]
0xfffffff00860f0cc: mov	w8, #116
0xfffffff00860f0d0: adrp	x0, #-20021248
0xfffffff00860f0d4: add	x0, x0, #1852                   ; =1852
0xfffffff00860f0d8: b	#120 ; -> 0xfffffff00860f150 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x248
0xfffffff00860f0dc: mov	w0, #116
0xfffffff00860f0e0: mov	w1, #4
0xfffffff00860f0e4: bl	#772100 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860f0e8: cbz	w0, #732 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f0ec: mov	w0, #116
0xfffffff00860f0f0: bl	#772160 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860f0f4: mov	x22, x0
0xfffffff00860f0f8: bl	#1257648 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860f0fc: mov	x21, x0
0xfffffff00860f100: mov	w0, #4
0xfffffff00860f104: bl	#772196 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860f108: ldrb	w8, [x24]
0xfffffff00860f10c: ldr	w9, [x20, #3960]
0xfffffff00860f110: ldrb	w10, [x23]
0xfffffff00860f114: mov	w11, #64
0xfffffff00860f118: cbz	w22, #340 ; -> 0xfffffff00860f26c __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x364
0xfffffff00860f11c: stp	x10, x11, [sp, #72]
0xfffffff00860f120: stp	x8, x9, [sp, #56]
0xfffffff00860f124: adrp	x8, #-20021248
0xfffffff00860f128: add	x8, x8, #2109                   ; =2109
0xfffffff00860f12c: mov	w9, #561
0xfffffff00860f130: stp	x8, x19, [sp, #40]
0xfffffff00860f134: adrp	x8, #-20021248
0xfffffff00860f138: add	x8, x8, #1786                   ; =1786
0xfffffff00860f13c: stp	x8, x9, [sp, #24]
0xfffffff00860f140: str	x0, [sp, #16]
0xfffffff00860f144: mov	w8, #116
0xfffffff00860f148: adrp	x0, #-20021248
0xfffffff00860f14c: add	x0, x0, #2018                   ; =2018
0xfffffff00860f150: stp	x21, x8, [sp]
0xfffffff00860f154: bl	#1451268 ; -> 0xfffffff008771658 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff00860f158: b	#620 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f15c: stp	x8, x9, [sp, #56]
0xfffffff00860f160: adrp	x8, #-20021248
0xfffffff00860f164: add	x8, x8, #1813                   ; =1813
0xfffffff00860f168: mov	w9, #546
0xfffffff00860f16c: stp	x8, x19, [sp, #40]
0xfffffff00860f170: adrp	x8, #-20021248
0xfffffff00860f174: add	x8, x8, #1786                   ; =1786
0xfffffff00860f178: stp	x8, x9, [sp, #24]
0xfffffff00860f17c: mov	w8, #116
0xfffffff00860f180: stp	x8, x0, [sp, #8]
0xfffffff00860f184: str	x21, [sp]
0xfffffff00860f188: adrp	x0, #-20443136
0xfffffff00860f18c: add	x0, x0, #1232                   ; =1232
0xfffffff00860f190: adrp	x1, #-8183808
0xfffffff00860f194: ldr	x1, [x1, #3800]
0xfffffff00860f198: adrp	x3, #-19714048
0xfffffff00860f19c: add	x3, x3, #993                    ; =993
0xfffffff00860f1a0: mov	w2, #0
0xfffffff00860f1a4: bl	#1450964 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860f1a8: b	#540 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f1ac: mov	w0, #116
0xfffffff00860f1b0: mov	w1, #4
0xfffffff00860f1b4: bl	#771892 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860f1b8: cbz	w0, #524 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f1bc: mov	w0, #116
0xfffffff00860f1c0: bl	#771952 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860f1c4: mov	x21, x0
0xfffffff00860f1c8: bl	#1257440 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860f1cc: mov	x20, x0
0xfffffff00860f1d0: mov	w0, #4
0xfffffff00860f1d4: bl	#771988 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860f1d8: ldrb	w8, [x23, x22]
0xfffffff00860f1dc: mov	w9, #64
0xfffffff00860f1e0: cbz	w21, #224 ; -> 0xfffffff00860f2c0 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x3b8
0xfffffff00860f1e4: stp	x8, x9, [sp, #64]
0xfffffff00860f1e8: stp	x19, x22, [sp, #48]
0xfffffff00860f1ec: adrp	x8, #-20021248
0xfffffff00860f1f0: add	x8, x8, #2296                   ; =2296
0xfffffff00860f1f4: mov	w9, #569
0xfffffff00860f1f8: stp	x9, x8, [sp, #32]
0xfffffff00860f1fc: adrp	x8, #-20021248
0xfffffff00860f200: add	x8, x8, #1786                   ; =1786
0xfffffff00860f204: stp	x0, x8, [sp, #16]
0xfffffff00860f208: mov	w8, #116
0xfffffff00860f20c: adrp	x0, #-20021248
0xfffffff00860f210: add	x0, x0, #2215                   ; =2215
0xfffffff00860f214: stp	x20, x8, [sp]
0xfffffff00860f218: b	#-196 ; -> 0xfffffff00860f154 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x24c
0xfffffff00860f21c: stp	x9, x10, [sp, #64]
0xfffffff00860f220: stp	x19, x8, [sp, #48]
0xfffffff00860f224: adrp	x8, #-20021248
0xfffffff00860f228: add	x8, x8, #1933                   ; =1933
0xfffffff00860f22c: mov	w9, #553
0xfffffff00860f230: stp	x9, x8, [sp, #32]
0xfffffff00860f234: adrp	x8, #-20021248
0xfffffff00860f238: add	x8, x8, #1786                   ; =1786
0xfffffff00860f23c: stp	x0, x8, [sp, #16]
0xfffffff00860f240: mov	w8, #116
0xfffffff00860f244: stp	x21, x8, [sp]
0xfffffff00860f248: adrp	x0, #-20443136
0xfffffff00860f24c: add	x0, x0, #1232                   ; =1232
0xfffffff00860f250: adrp	x1, #-8183808
0xfffffff00860f254: ldr	x1, [x1, #3800]
0xfffffff00860f258: adrp	x3, #-19714048
0xfffffff00860f25c: add	x3, x3, #1076                   ; =1076
0xfffffff00860f260: mov	w2, #0
0xfffffff00860f264: bl	#1450772 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860f268: b	#348 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f26c: stp	x10, x11, [sp, #72]
0xfffffff00860f270: stp	x8, x9, [sp, #56]
0xfffffff00860f274: adrp	x8, #-20021248
0xfffffff00860f278: add	x8, x8, #2109                   ; =2109
0xfffffff00860f27c: mov	w9, #561
0xfffffff00860f280: stp	x8, x19, [sp, #40]
0xfffffff00860f284: adrp	x8, #-20021248
0xfffffff00860f288: add	x8, x8, #1786                   ; =1786
0xfffffff00860f28c: stp	x8, x9, [sp, #24]
0xfffffff00860f290: mov	w8, #116
0xfffffff00860f294: adrp	x3, #-19714048
0xfffffff00860f298: add	x3, x3, #1156                   ; =1156
0xfffffff00860f29c: stp	x8, x0, [sp, #8]
0xfffffff00860f2a0: str	x21, [sp]
0xfffffff00860f2a4: adrp	x0, #-20443136
0xfffffff00860f2a8: add	x0, x0, #1232                   ; =1232
0xfffffff00860f2ac: adrp	x1, #-8183808
0xfffffff00860f2b0: ldr	x1, [x1, #3800]
0xfffffff00860f2b4: mov	w2, #0
0xfffffff00860f2b8: bl	#1450688 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860f2bc: b	#264 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f2c0: stp	x8, x9, [sp, #64]
0xfffffff00860f2c4: stp	x19, x22, [sp, #48]
0xfffffff00860f2c8: adrp	x8, #-20021248
0xfffffff00860f2cc: add	x8, x8, #2296                   ; =2296
0xfffffff00860f2d0: mov	w9, #569
0xfffffff00860f2d4: stp	x9, x8, [sp, #32]
0xfffffff00860f2d8: adrp	x8, #-20021248
0xfffffff00860f2dc: add	x8, x8, #1786                   ; =1786
0xfffffff00860f2e0: stp	x0, x8, [sp, #16]
0xfffffff00860f2e4: mov	w8, #116
0xfffffff00860f2e8: stp	x20, x8, [sp]
0xfffffff00860f2ec: adrp	x0, #-20443136
0xfffffff00860f2f0: add	x0, x0, #1232                   ; =1232
0xfffffff00860f2f4: adrp	x1, #-8183808
0xfffffff00860f2f8: ldr	x1, [x1, #3800]
0xfffffff00860f2fc: adrp	x3, #-19714048
0xfffffff00860f300: add	x3, x3, #1246                   ; =1246
0xfffffff00860f304: mov	w2, #0
0xfffffff00860f308: bl	#1450608 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860f30c: b	#184 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f310: mov	w0, #116
0xfffffff00860f314: mov	w1, #4
0xfffffff00860f318: bl	#771536 ; -> 0xfffffff0086cb8e8 __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff00860f31c: cbz	w0, #168 ; -> 0xfffffff00860f3c4 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x4bc
0xfffffff00860f320: mov	w0, #116
0xfffffff00860f324: bl	#771596 ; -> 0xfffffff0086cb930 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff00860f328: mov	x21, x0
0xfffffff00860f32c: bl	#1257084 ; -> 0xfffffff0087421a8 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff00860f330: mov	x20, x0
0xfffffff00860f334: mov	w0, #4
0xfffffff00860f338: bl	#771632 ; -> 0xfffffff0086cb968 __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff00860f33c: mov	w8, #64
0xfffffff00860f340: cbz	w21, #56 ; -> 0xfffffff00860f378 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x470
0xfffffff00860f344: stp	x23, x8, [sp, #64]
0xfffffff00860f348: stp	x19, x22, [sp, #48]
0xfffffff00860f34c: adrp	x8, #-20021248
0xfffffff00860f350: add	x8, x8, #2425                   ; =2425
0xfffffff00860f354: mov	w9, #583
0xfffffff00860f358: stp	x9, x8, [sp, #32]
0xfffffff00860f35c: adrp	x8, #-20021248
0xfffffff00860f360: add	x8, x8, #1786                   ; =1786
0xfffffff00860f364: stp	x0, x8, [sp, #16]
0xfffffff00860f368: mov	w8, #116
0xfffffff00860f36c: adrp	x0, #-20021248
0xfffffff00860f370: add	x0, x0, #2332                   ; =2332
0xfffffff00860f374: b	#-352 ; -> 0xfffffff00860f214 __ZL26AVE_HEVC_CheckVPSExtBounds12_E_AVE_DevIDPK11_S_HEVC_VPS+0x30c
0xfffffff00860f378: stp	x23, x8, [sp, #64]
0xfffffff00860f37c: stp	x19, x22, [sp, #48]
0xfffffff00860f380: adrp	x8, #-20021248
0xfffffff00860f384: add	x8, x8, #2425                   ; =2425
0xfffffff00860f388: mov	w9, #583
0xfffffff00860f38c: stp	x9, x8, [sp, #32]
0xfffffff00860f390: adrp	x8, #-20021248
0xfffffff00860f394: add	x8, x8, #1786                   ; =1786
0xfffffff00860f398: stp	x0, x8, [sp, #16]
0xfffffff00860f39c: mov	w8, #116
0xfffffff00860f3a0: stp	x20, x8, [sp]
0xfffffff00860f3a4: adrp	x0, #-20443136
0xfffffff00860f3a8: add	x0, x0, #1232                   ; =1232
0xfffffff00860f3ac: adrp	x1, #-8183808
0xfffffff00860f3b0: ldr	x1, [x1, #3800]
0xfffffff00860f3b4: adrp	x3, #-19714048
0xfffffff00860f3b8: add	x3, x3, #1326                   ; =1326
0xfffffff00860f3bc: mov	w2, #0
0xfffffff00860f3c0: bl	#1450424 ; -> 0xfffffff008771578 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00860f3c4: mov	w0, #-1001
0xfffffff00860f3c8: ldp	x29, x30, [sp, #144]
0xfffffff00860f3cc: ldp	x20, x19, [sp, #128]
0xfffffff00860f3d0: ldp	x22, x21, [sp, #112]
0xfffffff00860f3d4: ldp	x24, x23, [sp, #96]
0xfffffff00860f3d8: add	sp, sp, #160                    ; =160
0xfffffff00860f3dc: retab
