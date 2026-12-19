0xfffffff008722e3c: hint	#34
0xfffffff008722e40: pacibsp
0xfffffff008722e44: sub	sp, sp, #224                    ; =224
0xfffffff008722e48: stp	x28, x27, [sp, #128]
0xfffffff008722e4c: stp	x26, x25, [sp, #144]
0xfffffff008722e50: stp	x24, x23, [sp, #160]
0xfffffff008722e54: stp	x22, x21, [sp, #176]
0xfffffff008722e58: stp	x20, x19, [sp, #192]
0xfffffff008722e5c: stp	x29, x30, [sp, #208]
0xfffffff008722e60: add	x29, sp, #208                   ; =208
0xfffffff008722e64: mov	x21, x2
0xfffffff008722e68: mov	x19, x1
0xfffffff008722e6c: mov	x28, x0
0xfffffff008722e70: mov	w0, #81
0xfffffff008722e74: mov	w1, #8
0xfffffff008722e78: bl	#-574972 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008722e7c: cbz	w0, #156 ; -> 0xfffffff008722f18 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0xdc
0xfffffff008722e80: mov	w0, #81
0xfffffff008722e84: bl	#-574912 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008722e88: mov	x23, x0
0xfffffff008722e8c: bl	#-90688 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008722e90: mov	x22, x0
0xfffffff008722e94: mov	w0, #8
0xfffffff008722e98: bl	#-574876 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008722e9c: cbz	w23, #56 ; -> 0xfffffff008722ed4 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x98
0xfffffff008722ea0: stp	x19, x21, [sp, #48]
0xfffffff008722ea4: adrp	x8, #-20996096
0xfffffff008722ea8: add	x8, x8, #1868                   ; =1868
0xfffffff008722eac: stp	x8, x28, [sp, #32]
0xfffffff008722eb0: adrp	x8, #-20996096
0xfffffff008722eb4: add	x8, x8, #610                    ; =610
0xfffffff008722eb8: stp	x0, x8, [sp, #16]
0xfffffff008722ebc: mov	w8, #81
0xfffffff008722ec0: adrp	x0, #-21164032
0xfffffff008722ec4: add	x0, x0, #1015                   ; =1015
0xfffffff008722ec8: stp	x22, x8, [sp]
0xfffffff008722ecc: bl	#102940 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008722ed0: b	#72 ; -> 0xfffffff008722f18 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0xdc
0xfffffff008722ed4: stp	x19, x21, [sp, #48]
0xfffffff008722ed8: adrp	x8, #-20996096
0xfffffff008722edc: add	x8, x8, #1868                   ; =1868
0xfffffff008722ee0: stp	x8, x28, [sp, #32]
0xfffffff008722ee4: adrp	x8, #-20996096
0xfffffff008722ee8: add	x8, x8, #610                    ; =610
0xfffffff008722eec: stp	x0, x8, [sp, #16]
0xfffffff008722ef0: mov	w8, #81
0xfffffff008722ef4: stp	x22, x8, [sp]
0xfffffff008722ef8: adrp	x0, #-21590016
0xfffffff008722efc: add	x0, x0, #2064                   ; =2064
0xfffffff008722f00: adrp	x1, #-9375744
0xfffffff008722f04: ldr	x1, [x1, #1024]
0xfffffff008722f08: adrp	x3, #-20623360
0xfffffff008722f0c: add	x3, x3, #3000                   ; =3000
0xfffffff008722f10: mov	w2, #0
0xfffffff008722f14: bl	#102644 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008722f18: ldr	x25, [x21, #48]
0xfffffff008722f1c: cbz	x25, #24 ; -> 0xfffffff008722f34 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0xf8
0xfffffff008722f20: ldr	w26, [x21, #56]
0xfffffff008722f24: cbz	w26, #16 ; -> 0xfffffff008722f34 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0xf8
0xfffffff008722f28: stp	x19, x28, [x29, #-96]
0xfffffff008722f2c: mov	x23, #0
0xfffffff008722f30: b	#184 ; -> 0xfffffff008722fe8 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x1ac
0xfffffff008722f34: ldr	x23, [x21, #64]
0xfffffff008722f38: cbz	x23, #164 ; -> 0xfffffff008722fdc __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x1a0
0xfffffff008722f3c: ldr	x16, [x23]
0xfffffff008722f40: mov	x17, x23
0xfffffff008722f44: movk	x17, #52641, lsl #48
0xfffffff008722f48: autda	x16, x17
0xfffffff008722f4c: ldr	x8, [x16, #216]!
0xfffffff008722f50: mov	x0, x23
0xfffffff008722f54: mov	w1, #0
0xfffffff008722f58: movk	x16, #62899, lsl #48
0xfffffff008722f5c: blraa	x8, x16
0xfffffff008722f60: cbz	w0, #440 ; -> 0xfffffff008723118 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x2dc
0xfffffff008722f64: mov	x22, x0
0xfffffff008722f68: mov	w0, #81
0xfffffff008722f6c: mov	w1, #4
0xfffffff008722f70: bl	#-575220 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008722f74: cbz	w0, #96 ; -> 0xfffffff008722fd4 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x198
0xfffffff008722f78: mov	w0, #81
0xfffffff008722f7c: bl	#-575160 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008722f80: mov	x24, x0
0xfffffff008722f84: bl	#-90936 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008722f88: mov	x23, x0
0xfffffff008722f8c: mov	w0, #4
0xfffffff008722f90: bl	#-575124 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008722f94: adrp	x8, #-21274624
0xfffffff008722f98: add	x8, x8, #2322                   ; =2322
0xfffffff008722f9c: cbz	w24, #916 ; -> 0xfffffff008723330 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x4f4
0xfffffff008722fa0: str	x8, [sp, #48]
0xfffffff008722fa4: mov	w8, #507
0xfffffff008722fa8: adrp	x9, #-20996096
0xfffffff008722fac: add	x9, x9, #1868                   ; =1868
0xfffffff008722fb0: stp	x9, x8, [sp, #32]
0xfffffff008722fb4: adrp	x8, #-20996096
0xfffffff008722fb8: add	x8, x8, #610                    ; =610
0xfffffff008722fbc: stp	x0, x8, [sp, #16]
0xfffffff008722fc0: mov	w8, #81
0xfffffff008722fc4: adrp	x0, #-20996096
0xfffffff008722fc8: add	x0, x0, #908                    ; =908
0xfffffff008722fcc: stp	x23, x8, [sp]
0xfffffff008722fd0: bl	#102680 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008722fd4: mov	w26, #0
0xfffffff008722fd8: b	#624 ; -> 0xfffffff008723248 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x40c
0xfffffff008722fdc: stp	x19, x28, [x29, #-96]
0xfffffff008722fe0: mov	x25, #0
0xfffffff008722fe4: mov	w26, #0
0xfffffff008722fe8: mov	x24, #0
0xfffffff008722fec: mov	w19, #11288
0xfffffff008722ff0: movk	w19, #1, lsl #16
0xfffffff008722ff4: ldr	x27, [x21, #88]
0xfffffff008722ff8: ldr	w28, [x21, #96]
0xfffffff008722ffc: cbz	x25, #136 ; -> 0xfffffff008723084 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x248
0xfffffff008723000: sub	w8, w19, #1                     ; =1
0xfffffff008723004: cmp	w26, w8
0xfffffff008723008: b.ls	#124 ; -> 0xfffffff008723084 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x248
0xfffffff00872300c: cbz	x27, #120 ; -> 0xfffffff008723084 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x248
0xfffffff008723010: cmp	w28, #335                       ; =335
0xfffffff008723014: b.ls	#112 ; -> 0xfffffff008723084 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x248
0xfffffff008723018: ldp	x2, x3, [x25]
0xfffffff00872301c: ldr	x4, [x25, #16]
0xfffffff008723020: mov	w19, #68
0xfffffff008723024: movk	w19, #11174, lsl #16
0xfffffff008723028: mov	w0, #68
0xfffffff00872302c: movk	w0, #11174, lsl #16
0xfffffff008723030: mov	w1, #7
0xfffffff008723034: mov	x5, #0
0xfffffff008723038: bl	#102464 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff00872303c: ldur	x28, [x29, #-88]
0xfffffff008723040: mov	x0, x28
0xfffffff008723044: mov	x1, x25
0xfffffff008723048: mov	x2, x27
0xfffffff00872304c: bl	#1024 ; -> 0xfffffff00872344c __ZN19AppleAVE2UserClient5StartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start
0xfffffff008723050: mov	x26, x0
0xfffffff008723054: bl	#-90964 ; -> 0xfffffff00870cd00 __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x534
0xfffffff008723058: mov	x22, x0
0xfffffff00872305c: ldp	x2, x3, [x25]
0xfffffff008723060: stp	x2, x3, [x27]
0xfffffff008723064: ldr	x4, [x25, #16]
0xfffffff008723068: str	x4, [x27, #16]
0xfffffff00872306c: str	w26, [x27, #24]
0xfffffff008723070: add	w0, w19, #4                     ; =4
0xfffffff008723074: mov	w1, #7
0xfffffff008723078: mov	x5, #0
0xfffffff00872307c: bl	#102396 ; -> 0xfffffff00873c078 __ZN11AVE_Surface9KernelMapEv.cold.1+0x6d0
0xfffffff008723080: b	#376 ; -> 0xfffffff0087231f8 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x3bc
0xfffffff008723084: mov	w22, #700
0xfffffff008723088: movk	w22, #57344, lsl #16
0xfffffff00872308c: mov	w0, #81
0xfffffff008723090: mov	w1, #4
0xfffffff008723094: bl	#-575512 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723098: cbz	w0, #120 ; -> 0xfffffff008723110 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x2d4
0xfffffff00872309c: mov	w0, #81
0xfffffff0087230a0: bl	#-575452 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087230a4: mov	x20, x0
0xfffffff0087230a8: bl	#-91228 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087230ac: str	x0, [sp, #104]
0xfffffff0087230b0: mov	w0, #4
0xfffffff0087230b4: bl	#-575416 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087230b8: mov	w8, #336
0xfffffff0087230bc: cbz	w20, #212 ; -> 0xfffffff008723190 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x354
0xfffffff0087230c0: stp	x28, x8, [sp, #88]
0xfffffff0087230c4: stp	x19, x27, [sp, #72]
0xfffffff0087230c8: adrp	x8, #-21000192
0xfffffff0087230cc: add	x10, x8, #1877                  ; =1877
0xfffffff0087230d0: stp	x25, x26, [sp, #56]
0xfffffff0087230d4: mov	w8, #534
0xfffffff0087230d8: adrp	x9, #-21000192
0xfffffff0087230dc: add	x9, x9, #1868                   ; =1868
0xfffffff0087230e0: stp	x8, x10, [sp, #40]
0xfffffff0087230e4: adrp	x8, #-21000192
0xfffffff0087230e8: add	x8, x8, #610                    ; =610
0xfffffff0087230ec: stp	x8, x9, [sp, #24]
0xfffffff0087230f0: str	x0, [sp, #16]
0xfffffff0087230f4: mov	w8, #81
0xfffffff0087230f8: adrp	x0, #-21000192
0xfffffff0087230fc: add	x0, x0, #1035                   ; =1035
0xfffffff008723100: str	x8, [sp, #8]
0xfffffff008723104: ldr	x8, [sp, #104]
0xfffffff008723108: str	x8, [sp]
0xfffffff00872310c: bl	#102364 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff008723110: mov	w26, #0
0xfffffff008723114: b	#224 ; -> 0xfffffff0087231f4 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x3b8
0xfffffff008723118: mov	x20, x23
0xfffffff00872311c: movk	x20, #52641, lsl #48
0xfffffff008723120: ldr	x16, [x23]
0xfffffff008723124: autda	x16, x20
0xfffffff008723128: ldr	x8, [x16, #232]!
0xfffffff00872312c: mov	x0, x23
0xfffffff008723130: mov	w1, #4096
0xfffffff008723134: movk	x16, #16086, lsl #48
0xfffffff008723138: blraa	x8, x16
0xfffffff00872313c: cbz	x0, #580 ; -> 0xfffffff008723380 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x544
0xfffffff008723140: mov	x24, x0
0xfffffff008723144: stp	x19, x28, [x29, #-96]
0xfffffff008723148: ldr	x16, [x0]
0xfffffff00872314c: mov	x17, x0
0xfffffff008723150: movk	x17, #52641, lsl #48
0xfffffff008723154: autda	x16, x17
0xfffffff008723158: ldr	x8, [x16, #120]!
0xfffffff00872315c: movk	x16, #13558, lsl #48
0xfffffff008723160: blraa	x8, x16
0xfffffff008723164: mov	x25, x0
0xfffffff008723168: ldr	x16, [x24]
0xfffffff00872316c: mov	x17, x24
0xfffffff008723170: movk	x17, #52641, lsl #48
0xfffffff008723174: autda	x16, x17
0xfffffff008723178: ldr	x8, [x16, #136]!
0xfffffff00872317c: mov	x0, x24
0xfffffff008723180: movk	x16, #64785, lsl #48
0xfffffff008723184: blraa	x8, x16
0xfffffff008723188: mov	x26, x0
0xfffffff00872318c: b	#-416 ; -> 0xfffffff008722fec __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x1b0
0xfffffff008723190: stp	x28, x8, [sp, #88]
0xfffffff008723194: stp	x19, x27, [sp, #72]
0xfffffff008723198: stp	x25, x26, [sp, #56]
0xfffffff00872319c: adrp	x8, #-21000192
0xfffffff0087231a0: add	x10, x8, #1877                  ; =1877
0xfffffff0087231a4: mov	w8, #534
0xfffffff0087231a8: adrp	x9, #-21000192
0xfffffff0087231ac: add	x9, x9, #1868                   ; =1868
0xfffffff0087231b0: stp	x8, x10, [sp, #40]
0xfffffff0087231b4: adrp	x8, #-21000192
0xfffffff0087231b8: add	x8, x8, #610                    ; =610
0xfffffff0087231bc: stp	x8, x9, [sp, #24]
0xfffffff0087231c0: mov	w8, #81
0xfffffff0087231c4: adrp	x3, #-20627456
0xfffffff0087231c8: add	x3, x3, #3144                   ; =3144
0xfffffff0087231cc: stp	x8, x0, [sp, #8]
0xfffffff0087231d0: ldr	x8, [sp, #104]
0xfffffff0087231d4: str	x8, [sp]
0xfffffff0087231d8: adrp	x0, #-21594112
0xfffffff0087231dc: add	x0, x0, #2064                   ; =2064
0xfffffff0087231e0: adrp	x1, #-9379840
0xfffffff0087231e4: ldr	x1, [x1, #1024]
0xfffffff0087231e8: mov	w2, #0
0xfffffff0087231ec: bl	#101916 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff0087231f0: mov	w26, #0
0xfffffff0087231f4: ldur	x28, [x29, #-88]
0xfffffff0087231f8: ldur	x19, [x29, #-96]
0xfffffff0087231fc: cbz	x24, #36 ; -> 0xfffffff008723220 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x3e4
0xfffffff008723200: ldr	x16, [x24]
0xfffffff008723204: mov	x17, x24
0xfffffff008723208: movk	x17, #52641, lsl #48
0xfffffff00872320c: autda	x16, x17
0xfffffff008723210: ldr	x8, [x16, #40]!
0xfffffff008723214: mov	x0, x24
0xfffffff008723218: movk	x16, #14983, lsl #48
0xfffffff00872321c: blraa	x8, x16
0xfffffff008723220: cbz	x23, #40 ; -> 0xfffffff008723248 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x40c
0xfffffff008723224: mov	x20, x23
0xfffffff008723228: movk	x20, #52641, lsl #48
0xfffffff00872322c: ldr	x16, [x23]
0xfffffff008723230: autda	x16, x20
0xfffffff008723234: ldr	x8, [x16, #224]!
0xfffffff008723238: mov	x0, x23
0xfffffff00872323c: mov	w1, #0
0xfffffff008723240: movk	x16, #37509, lsl #48
0xfffffff008723244: blraa	x8, x16
0xfffffff008723248: cmp	w22, #0                         ; =0
0xfffffff00872324c: mov	w8, #4
0xfffffff008723250: mov	w9, #8
0xfffffff008723254: csel	w24, w9, w8, eq
0xfffffff008723258: mov	w0, #81
0xfffffff00872325c: mov	x1, x24
0xfffffff008723260: bl	#-575972 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723264: cbz	w0, #168 ; -> 0xfffffff00872330c __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x4d0
0xfffffff008723268: mov	w0, #81
0xfffffff00872326c: bl	#-575912 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff008723270: mov	x20, x0
0xfffffff008723274: bl	#-91688 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff008723278: mov	x23, x0
0xfffffff00872327c: mov	x0, x24
0xfffffff008723280: bl	#-575876 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff008723284: cbz	w20, #60 ; -> 0xfffffff0087232c0 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x484
0xfffffff008723288: stp	x22, x26, [sp, #64]
0xfffffff00872328c: stp	x19, x21, [sp, #48]
0xfffffff008723290: adrp	x8, #-21000192
0xfffffff008723294: add	x8, x8, #1868                   ; =1868
0xfffffff008723298: stp	x8, x28, [sp, #32]
0xfffffff00872329c: adrp	x8, #-21000192
0xfffffff0087232a0: add	x8, x8, #610                    ; =610
0xfffffff0087232a4: stp	x0, x8, [sp, #16]
0xfffffff0087232a8: mov	w8, #81
0xfffffff0087232ac: adrp	x0, #-21000192
0xfffffff0087232b0: add	x0, x0, #1224                   ; =1224
0xfffffff0087232b4: stp	x23, x8, [sp]
0xfffffff0087232b8: bl	#101936 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087232bc: b	#80 ; -> 0xfffffff00872330c __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x4d0
0xfffffff0087232c0: mov	x8, x22
0xfffffff0087232c4: stp	x8, x26, [sp, #64]
0xfffffff0087232c8: stp	x19, x21, [sp, #48]
0xfffffff0087232cc: adrp	x8, #-21000192
0xfffffff0087232d0: add	x8, x8, #1868                   ; =1868
0xfffffff0087232d4: stp	x8, x28, [sp, #32]
0xfffffff0087232d8: adrp	x8, #-21000192
0xfffffff0087232dc: add	x8, x8, #610                    ; =610
0xfffffff0087232e0: stp	x0, x8, [sp, #16]
0xfffffff0087232e4: mov	w8, #81
0xfffffff0087232e8: stp	x23, x8, [sp]
0xfffffff0087232ec: adrp	x0, #-21594112
0xfffffff0087232f0: add	x0, x0, #2064                   ; =2064
0xfffffff0087232f4: adrp	x1, #-9379840
0xfffffff0087232f8: ldr	x1, [x1, #1024]
0xfffffff0087232fc: adrp	x3, #-20627456
0xfffffff008723300: add	x3, x3, #3212                   ; =3212
0xfffffff008723304: mov	w2, #0
0xfffffff008723308: bl	#101632 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff00872330c: mov	x0, x22
0xfffffff008723310: ldp	x29, x30, [sp, #208]
0xfffffff008723314: ldp	x20, x19, [sp, #192]
0xfffffff008723318: ldp	x22, x21, [sp, #176]
0xfffffff00872331c: ldp	x24, x23, [sp, #160]
0xfffffff008723320: ldp	x26, x25, [sp, #144]
0xfffffff008723324: ldp	x28, x27, [sp, #128]
0xfffffff008723328: add	sp, sp, #224                    ; =224
0xfffffff00872332c: retab
0xfffffff008723330: str	x8, [sp, #48]
0xfffffff008723334: mov	w8, #507
0xfffffff008723338: adrp	x9, #-21000192
0xfffffff00872333c: add	x9, x9, #1868                   ; =1868
0xfffffff008723340: stp	x9, x8, [sp, #32]
0xfffffff008723344: adrp	x8, #-21000192
0xfffffff008723348: add	x8, x8, #610                    ; =610
0xfffffff00872334c: stp	x0, x8, [sp, #16]
0xfffffff008723350: mov	w8, #81
0xfffffff008723354: stp	x23, x8, [sp]
0xfffffff008723358: adrp	x0, #-21594112
0xfffffff00872335c: add	x0, x0, #2064                   ; =2064
0xfffffff008723360: adrp	x1, #-9379840
0xfffffff008723364: ldr	x1, [x1, #1024]
0xfffffff008723368: adrp	x3, #-20627456
0xfffffff00872336c: add	x3, x3, #3038                   ; =3038
0xfffffff008723370: mov	w2, #0
0xfffffff008723374: bl	#101524 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723378: mov	w26, #0
0xfffffff00872337c: b	#-308 ; -> 0xfffffff008723248 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x40c
0xfffffff008723380: mov	w22, #700
0xfffffff008723384: movk	w22, #57344, lsl #16
0xfffffff008723388: mov	w0, #81
0xfffffff00872338c: mov	w1, #4
0xfffffff008723390: bl	#-576276 ; -> 0xfffffff00869687c __ZN7AVE_IPC5PrintEjiPKci+0x3c4
0xfffffff008723394: cbz	w0, #96 ; -> 0xfffffff0087233f4 __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x5b8
0xfffffff008723398: mov	w0, #81
0xfffffff00872339c: bl	#-576216 ; -> 0xfffffff0086968c4 __ZN7AVE_IPC5PrintEjiPKci+0x40c
0xfffffff0087233a0: mov	x25, x0
0xfffffff0087233a4: bl	#-91992 ; -> 0xfffffff00870cc4c __Z19AVE_RetrieveDevInfoP12_E_AVE_DevIDPyPi+0x480
0xfffffff0087233a8: mov	x24, x0
0xfffffff0087233ac: mov	w0, #4
0xfffffff0087233b0: bl	#-576180 ; -> 0xfffffff0086968fc __ZN7AVE_IPC5PrintEjiPKci+0x444
0xfffffff0087233b4: adrp	x8, #-21000192
0xfffffff0087233b8: add	x8, x8, #1016                   ; =1016
0xfffffff0087233bc: cbz	w25, #64 ; -> 0xfffffff0087233fc __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x5c0
0xfffffff0087233c0: str	x8, [sp, #48]
0xfffffff0087233c4: mov	w8, #520
0xfffffff0087233c8: adrp	x9, #-21000192
0xfffffff0087233cc: add	x9, x9, #1868                   ; =1868
0xfffffff0087233d0: stp	x9, x8, [sp, #32]
0xfffffff0087233d4: adrp	x8, #-21000192
0xfffffff0087233d8: add	x8, x8, #610                    ; =610
0xfffffff0087233dc: stp	x0, x8, [sp, #16]
0xfffffff0087233e0: mov	w8, #81
0xfffffff0087233e4: adrp	x0, #-21000192
0xfffffff0087233e8: add	x0, x0, #964                    ; =964
0xfffffff0087233ec: stp	x24, x8, [sp]
0xfffffff0087233f0: bl	#101624 ; -> 0xfffffff00873c0e8 __ZN11AVE_Surface9KernelMapEv.cold.1+0x740
0xfffffff0087233f4: mov	w26, #0
0xfffffff0087233f8: b	#-460 ; -> 0xfffffff00872322c __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x3f0
0xfffffff0087233fc: str	x8, [sp, #48]
0xfffffff008723400: mov	w8, #520
0xfffffff008723404: adrp	x9, #-21000192
0xfffffff008723408: add	x9, x9, #1868                   ; =1868
0xfffffff00872340c: stp	x9, x8, [sp, #32]
0xfffffff008723410: adrp	x8, #-21000192
0xfffffff008723414: add	x8, x8, #610                    ; =610
0xfffffff008723418: stp	x0, x8, [sp, #16]
0xfffffff00872341c: mov	w8, #81
0xfffffff008723420: stp	x24, x8, [sp]
0xfffffff008723424: adrp	x0, #-21594112
0xfffffff008723428: add	x0, x0, #2064                   ; =2064
0xfffffff00872342c: adrp	x1, #-9379840
0xfffffff008723430: ldr	x1, [x1, #1024]
0xfffffff008723434: adrp	x3, #-20627456
0xfffffff008723438: add	x3, x3, #3093                   ; =3093
0xfffffff00872343c: mov	w2, #0
0xfffffff008723440: bl	#101320 ; -> 0xfffffff00873c008 __ZN11AVE_Surface9KernelMapEv.cold.1+0x660
0xfffffff008723444: mov	w26, #0
0xfffffff008723448: b	#-540 ; -> 0xfffffff00872322c __ZN19AppleAVE2UserClient8IO_StartEPS_PvP25IOExternalMethodArguments+0x3f0
