0x22a6a7bf8:  pacibsp
0x22a6a7bfc:  sub	sp, sp, #208                    ; =208
0x22a6a7c00:  stp	x24, x23, [sp, #144]
0x22a6a7c04:  stp	x22, x21, [sp, #160]
0x22a6a7c08:  stp	x20, x19, [sp, #176]
0x22a6a7c0c:  stp	x29, x30, [sp, #192]
0x22a6a7c10:  add	x29, sp, #192                   ; =192
0x22a6a7c14:  adrp	x8, #1035001856 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6a7c18:  ldr	x8, [x8, #1464]
0x22a6a7c1c:  ldr	x8, [x8]
0x22a6a7c20:  stur	x8, [x29, #-56]
0x22a6a7c24:  str	wzr, [sp, #20]
0x22a6a7c28:  adrp	x8, #1170665472 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6a7c2c:  ldr	w9, [x8, #504]
0x22a6a7c30:  orr	w9, w9, #0x2
0x22a6a7c34:  str	w9, [x8, #504]
0x22a6a7c38:  mov	w8, #8
0x22a6a7c3c:  stp	xzr, x8, [sp]
0x22a6a7c40:  adrp	x0, #1400832 ; @ 0x22a7fd000 _JVTLibDecoDispose+0x69e24
0x22a6a7c44:  add	x0, x0, #3050                   ; =3050
0x22a6a7c48:  mov	x1, sp
0x22a6a7c4c:  add	x2, sp, #8                      ; =8
0x22a6a7c50:  mov	x3, #0
0x22a6a7c54:  mov	x4, #0
0x22a6a7c58:  bl	#94587272 ; -> 0x2300dc5e0 _sysctlbyname_stub
0x22a6a7c5c:  mov	w8, #4
0x22a6a7c60:  str	x8, [sp, #8]
0x22a6a7c64:  adrp	x0, #1400832 ; @ 0x22a7fd000 _JVTLibDecoDispose+0x69e24
0x22a6a7c68:  add	x0, x0, #190                    ; =190
0x22a6a7c6c:  add	x1, sp, #20                     ; =20
0x22a6a7c70:  add	x2, sp, #8                      ; =8
0x22a6a7c74:  mov	x3, #0
0x22a6a7c78:  mov	x4, #0
0x22a6a7c7c:  bl	#94587236 ; -> 0x2300dc5e0 _sysctlbyname_stub
0x22a6a7c80:  cbnz	w0, #28 ; -> 0x22a6a7c9c _Filter8tapH_chroma_neon64+0x25e68
0x22a6a7c84:  ldr	x8, [sp, #8]
0x22a6a7c88:  cmp	x8, #4                          ; =4
0x22a6a7c8c:  b.ne	#16 ; -> 0x22a6a7c9c _Filter8tapH_chroma_neon64+0x25e68
0x22a6a7c90:  ldr	w8, [sp, #20]
0x22a6a7c94:  adrp	x9, #1170661376 ; @ 0x270315000 _TtC14IdentityLookup12StoreWrapper+0x80
0x22a6a7c98:  str	w8, [x9, #1960]
0x22a6a7c9c:  mov	w8, #4
0x22a6a7ca0:  str	x8, [sp, #8]
0x22a6a7ca4:  adrp	x0, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7ca8:  add	x0, x0, #3158                   ; =3158
0x22a6a7cac:  add	x1, sp, #20                     ; =20
0x22a6a7cb0:  add	x2, sp, #8                      ; =8
0x22a6a7cb4:  mov	x3, #0
0x22a6a7cb8:  mov	x4, #0
0x22a6a7cbc:  bl	#94587172 ; -> 0x2300dc5e0 _sysctlbyname_stub
0x22a6a7cc0:  mov	w8, #100
0x22a6a7cc4:  str	x8, [sp, #24]
0x22a6a7cc8:  adrp	x0, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7ccc:  add	x0, x0, #3172                   ; =3172
0x22a6a7cd0:  add	x1, sp, #36                     ; =36
0x22a6a7cd4:  add	x2, sp, #24                     ; =24
0x22a6a7cd8:  mov	x3, #0
0x22a6a7cdc:  mov	x4, #0
0x22a6a7ce0:  bl	#94587136 ; -> 0x2300dc5e0 _sysctlbyname_stub
0x22a6a7ce4:  cbz	w0, #12 ; -> 0x22a6a7cf0 _Filter8tapH_chroma_neon64+0x25ebc
0x22a6a7ce8:  mov	w8, #0
0x22a6a7cec:  b	#144 ; -> 0x22a6a7d7c _Filter8tapH_chroma_neon64+0x25f48
0x22a6a7cf0:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7cf4:  add	x1, x1, #3183                   ; =3183
0x22a6a7cf8:  add	x0, sp, #36                     ; =36
0x22a6a7cfc:  bl	#94609844 ; -> 0x2300e1eb0 __platform_strstr_stub
0x22a6a7d00:  cbz	x0, #12 ; -> 0x22a6a7d0c _Filter8tapH_chroma_neon64+0x25ed8
0x22a6a7d04:  mov	w8, #1
0x22a6a7d08:  b	#116 ; -> 0x22a6a7d7c _Filter8tapH_chroma_neon64+0x25f48
0x22a6a7d0c:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7d10:  add	x1, x1, #3190                   ; =3190
0x22a6a7d14:  add	x0, sp, #36                     ; =36
0x22a6a7d18:  bl	#94609816 ; -> 0x2300e1eb0 __platform_strstr_stub
0x22a6a7d1c:  cbz	x0, #12 ; -> 0x22a6a7d28 _Filter8tapH_chroma_neon64+0x25ef4
0x22a6a7d20:  mov	w8, #2
0x22a6a7d24:  b	#88 ; -> 0x22a6a7d7c _Filter8tapH_chroma_neon64+0x25f48
0x22a6a7d28:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7d2c:  add	x1, x1, #3195                   ; =3195
0x22a6a7d30:  add	x0, sp, #36                     ; =36
0x22a6a7d34:  bl	#94609788 ; -> 0x2300e1eb0 __platform_strstr_stub
0x22a6a7d38:  cbz	x0, #12 ; -> 0x22a6a7d44 _Filter8tapH_chroma_neon64+0x25f10
0x22a6a7d3c:  mov	w8, #3
0x22a6a7d40:  b	#60 ; -> 0x22a6a7d7c _Filter8tapH_chroma_neon64+0x25f48
0x22a6a7d44:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7d48:  add	x1, x1, #3202                   ; =3202
0x22a6a7d4c:  add	x0, sp, #36                     ; =36
0x22a6a7d50:  bl	#94609760 ; -> 0x2300e1eb0 __platform_strstr_stub
0x22a6a7d54:  cbz	x0, #12 ; -> 0x22a6a7d60 _Filter8tapH_chroma_neon64+0x25f2c
0x22a6a7d58:  mov	w8, #4
0x22a6a7d5c:  b	#32 ; -> 0x22a6a7d7c _Filter8tapH_chroma_neon64+0x25f48
0x22a6a7d60:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7d64:  add	x1, x1, #3208                   ; =3208
0x22a6a7d68:  add	x0, sp, #36                     ; =36
0x22a6a7d6c:  bl	#94609732 ; -> 0x2300e1eb0 __platform_strstr_stub
0x22a6a7d70:  cmp	x0, #0                          ; =0
0x22a6a7d74:  mov	w8, #5
0x22a6a7d78:  csel	w8, wzr, w8, eq
0x22a6a7d7c:  adrp	x22, #1170665472 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6a7d80:  str	w8, [x22, #516]
0x22a6a7d84:  bl	#2232 ; -> 0x22a6a863c _Filter8tapH_chroma_neon64+0x26808
0x22a6a7d88:  cmp	w0, #0                          ; =0
0x22a6a7d8c:  mov	w8, #13
0x22a6a7d90:  csel	w23, w8, wzr, ne
0x22a6a7d94:  adrp	x8, #1034158080 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6a7d98:  ldr	x8, [x8, #3528]
0x22a6a7d9c:  ldr	w0, [x8]
0x22a6a7da0:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7da4:  add	x1, x1, #3216                   ; =3216
0x22a6a7da8:  bl	#94589144 ; -> 0x2300dce80 _IORegistryEntryFromPath_stub
0x22a6a7dac:  cbz	w0, #328 ; -> 0x22a6a7ef4 _Filter8tapH_chroma_neon64+0x260c0
0x22a6a7db0:  mov	x19, x0
0x22a6a7db4:  adrp	x8, #1034076160 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6a7db8:  ldr	x8, [x8, #336]
0x22a6a7dbc:  ldr	x2, [x8]
0x22a6a7dc0:  adrp	x1, #1234608128 ; @ 0x274011000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x5030
0x22a6a7dc4:  add	x1, x1, #1104                   ; =1104
0x22a6a7dc8:  mov	w3, #0
0x22a6a7dcc:  bl	#94589092 ; -> 0x2300dce70 _IORegistryEntryCreateCFProperty_stub
0x22a6a7dd0:  cbz	x0, #216 ; -> 0x22a6a7ea8 _Filter8tapH_chroma_neon64+0x26074
0x22a6a7dd4:  mov	x20, x0
0x22a6a7dd8:  bl	#94587720 ; -> 0x2300dc920 _CFGetTypeID_stub
0x22a6a7ddc:  mov	x21, x0
0x22a6a7de0:  bl	#94587456 ; -> 0x2300dc820 _CFDataGetTypeID_stub
0x22a6a7de4:  cmp	x21, x0
0x22a6a7de8:  b.ne	#252 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a7dec:  mov	x0, x20
0x22a6a7df0:  bl	#94574656 ; -> 0x2300d9630 _CFDataGetLength_stub
0x22a6a7df4:  mov	x21, x0
0x22a6a7df8:  mov	x0, x20
0x22a6a7dfc:  bl	#94574628 ; -> 0x2300d9620 _CFDataGetBytePtr_stub
0x22a6a7e00:  cmp	x21, #12                        ; =12
0x22a6a7e04:  b.lt	#176 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e08:  ldrb	w8, [x0]
0x22a6a7e0c:  cmp	w8, #97                         ; =97
0x22a6a7e10:  b.ne	#164 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e14:  ldrb	w8, [x0, #1]
0x22a6a7e18:  cmp	w8, #114                        ; =114
0x22a6a7e1c:  b.ne	#152 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e20:  ldrb	w8, [x0, #2]
0x22a6a7e24:  cmp	w8, #109                        ; =109
0x22a6a7e28:  b.ne	#140 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e2c:  ldrb	w8, [x0, #3]
0x22a6a7e30:  cmp	w8, #45                         ; =45
0x22a6a7e34:  b.ne	#128 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e38:  ldrb	w8, [x0, #4]
0x22a6a7e3c:  cmp	w8, #105                        ; =105
0x22a6a7e40:  b.ne	#116 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e44:  ldrb	w8, [x0, #5]
0x22a6a7e48:  cmp	w8, #111                        ; =111
0x22a6a7e4c:  b.ne	#104 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e50:  ldrb	w8, [x0, #6]
0x22a6a7e54:  cmp	w8, #44                         ; =44
0x22a6a7e58:  b.ne	#92 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e5c:  ldrb	w8, [x0, #7]
0x22a6a7e60:  sub	w8, w8, #115                    ; =115
0x22a6a7e64:  cmp	w8, #1                          ; =1
0x22a6a7e68:  b.hi	#76 ; -> 0x22a6a7eb4 _Filter8tapH_chroma_neon64+0x26080
0x22a6a7e6c:  ldrb	w8, [x0, #8]
0x22a6a7e70:  cmp	w8, #54                         ; =54
0x22a6a7e74:  b.eq	#492 ; -> 0x22a6a8060 _Filter8tapH_chroma_neon64+0x2622c
0x22a6a7e78:  cmp	w8, #56                         ; =56
0x22a6a7e7c:  b.eq	#400 ; -> 0x22a6a800c _Filter8tapH_chroma_neon64+0x261d8
0x22a6a7e80:  cmp	w8, #55                         ; =55
0x22a6a7e84:  b.ne	#908 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a7e88:  ldrb	w8, [x0, #9]
0x22a6a7e8c:  cmp	w8, #48                         ; =48
0x22a6a7e90:  b.ne	#896 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a7e94:  ldrb	w8, [x0, #10]
0x22a6a7e98:  cmp	w8, #48                         ; =48
0x22a6a7e9c:  b.ne	#884 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a7ea0:  mov	w23, #7
0x22a6a7ea4:  b	#64 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a7ea8:  mov	x0, x19
0x22a6a7eac:  bl	#94583860 ; -> 0x2300dbae0 _IOObjectRelease_stub
0x22a6a7eb0:  b	#68 ; -> 0x22a6a7ef4 _Filter8tapH_chroma_neon64+0x260c0
0x22a6a7eb4:  cmp	x21, #14                        ; =14
0x22a6a7eb8:  b.lo	#24 ; -> 0x22a6a7ed0 _Filter8tapH_chroma_neon64+0x2609c
0x22a6a7ebc:  adrp	x1, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7ec0:  add	x1, x1, #3248                   ; =3248
0x22a6a7ec4:  mov	w2, #14
0x22a6a7ec8:  bl	#94594520 ; -> 0x2300de4a0 __platform_strlcpy_stub+0x10
0x22a6a7ecc:  cbz	w0, #312 ; -> 0x22a6a8004 _Filter8tapH_chroma_neon64+0x261d0
0x22a6a7ed0:  mov	w23, #13
0x22a6a7ed4:  bl	#1896 ; -> 0x22a6a863c _Filter8tapH_chroma_neon64+0x26808
0x22a6a7ed8:  cmp	w0, #0                          ; =0
0x22a6a7edc:  mov	w8, #254
0x22a6a7ee0:  csel	w23, w23, w8, ne
0x22a6a7ee4:  mov	x0, x19
0x22a6a7ee8:  bl	#94583800 ; -> 0x2300dbae0 _IOObjectRelease_stub
0x22a6a7eec:  mov	x0, x20
0x22a6a7ef0:  bl	#94560384 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6a7ef4:  adrp	x8, #1170665472 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6a7ef8:  str	w23, [x8, #508]
0x22a6a7efc:  mov	w8, #100
0x22a6a7f00:  str	x8, [sp, #24]
0x22a6a7f04:  adrp	x0, #1388544 ; @ 0x22a7fa000 _JVTLibDecoDispose+0x66e24
0x22a6a7f08:  add	x0, x0, #3263                   ; =3263
0x22a6a7f0c:  add	x1, sp, #36                     ; =36
0x22a6a7f10:  add	x2, sp, #24                     ; =24
0x22a6a7f14:  mov	x3, #0
0x22a6a7f18:  mov	x4, #0
0x22a6a7f1c:  bl	#94586564 ; -> 0x2300dc5e0 _sysctlbyname_stub
0x22a6a7f20:  cbnz	w0, #112 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f24:  ldr	x8, [sp, #24]
0x22a6a7f28:  cmp	x8, #4                          ; =4
0x22a6a7f2c:  b.lo	#100 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f30:  ldrb	w8, [sp, #36]
0x22a6a7f34:  and	w11, w8, #0xffffffdf
0x22a6a7f38:  ldrb	w10, [sp, #37]
0x22a6a7f3c:  ldrb	w9, [sp, #38]
0x22a6a7f40:  ldrb	w8, [sp, #39]
0x22a6a7f44:  cmp	w11, #74                        ; =74
0x22a6a7f48:  b.ne	#32 ; -> 0x22a6a7f68 _Filter8tapH_chroma_neon64+0x26134
0x22a6a7f4c:  cmp	w10, #52                        ; =52
0x22a6a7f50:  b.ne	#24 ; -> 0x22a6a7f68 _Filter8tapH_chroma_neon64+0x26134
0x22a6a7f54:  cmp	w9, #57                         ; =57
0x22a6a7f58:  b.ne	#16 ; -> 0x22a6a7f68 _Filter8tapH_chroma_neon64+0x26134
0x22a6a7f5c:  and	w12, w8, #0xfe
0x22a6a7f60:  cmp	w12, #48                        ; =48
0x22a6a7f64:  b.eq	#36 ; -> 0x22a6a7f88 _Filter8tapH_chroma_neon64+0x26154
0x22a6a7f68:  cmp	w11, #74                        ; =74
0x22a6a7f6c:  b.ne	#36 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f70:  cmp	w10, #53                        ; =53
0x22a6a7f74:  b.ne	#28 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f78:  cmp	w9, #57                         ; =57
0x22a6a7f7c:  b.ne	#20 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f80:  cmp	w8, #53                         ; =53
0x22a6a7f84:  b.ne	#12 ; -> 0x22a6a7f90 _Filter8tapH_chroma_neon64+0x2615c
0x22a6a7f88:  mov	w8, #1
0x22a6a7f8c:  b	#8 ; -> 0x22a6a7f94 _Filter8tapH_chroma_neon64+0x26160
0x22a6a7f90:  mov	w8, #0
0x22a6a7f94:  adrp	x9, #1170665472 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6a7f98:  strb	w8, [x9, #449]
0x22a6a7f9c:  ldr	w8, [x22, #516]
0x22a6a7fa0:  cmp	w8, #2                          ; =2
0x22a6a7fa4:  b.ne	#36 ; -> 0x22a6a7fc8 _Filter8tapH_chroma_neon64+0x26194
0x22a6a7fa8:  adrp	x0, #1234608128 ; @ 0x274011000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x5030
0x22a6a7fac:  add	x0, x0, #1136                   ; =1136
0x22a6a7fb0:  mov	x1, #0
0x22a6a7fb4:  bl	#94578812 ; -> 0x2300da830 _MGCopyAnswer_stub
0x22a6a7fb8:  bl	#94586744 ; -> 0x2300dc730 _CFBooleanGetValue_stub
0x22a6a7fbc:  cmp	w0, #0                          ; =0
0x22a6a7fc0:  cset	w8, ne
0x22a6a7fc4:  b	#8 ; -> 0x22a6a7fcc _Filter8tapH_chroma_neon64+0x26198
0x22a6a7fc8:  mov	w8, #0
0x22a6a7fcc:  adrp	x9, #1170665472 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6a7fd0:  strb	w8, [x9, #480]
0x22a6a7fd4:  ldur	x8, [x29, #-56]
0x22a6a7fd8:  adrp	x9, #1035001856 ; @ 0x2681b5000 _objc_lookUpImpOrForward_stub+0xed500
0x22a6a7fdc:  ldr	x9, [x9, #1464]
0x22a6a7fe0:  ldr	x9, [x9]
0x22a6a7fe4:  cmp	x9, x8
0x22a6a7fe8:  b.ne	#748 ; -> 0x22a6a82d4 _Filter8tapH_chroma_neon64+0x264a0
0x22a6a7fec:  ldp	x29, x30, [sp, #192]
0x22a6a7ff0:  ldp	x20, x19, [sp, #176]
0x22a6a7ff4:  ldp	x22, x21, [sp, #160]
0x22a6a7ff8:  ldp	x24, x23, [sp, #144]
0x22a6a7ffc:  add	sp, sp, #208                    ; =208
0x22a6a8000:  retab
0x22a6a8004:  mov	w23, #255
0x22a6a8008:  b	#-292 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a800c:  ldrb	w8, [x0, #9]
0x22a6a8010:  cmp	w8, #51                         ; =51
0x22a6a8014:  b.eq	#256 ; -> 0x22a6a8114 _Filter8tapH_chroma_neon64+0x262e0
0x22a6a8018:  cmp	w8, #49                         ; =49
0x22a6a801c:  b.eq	#188 ; -> 0x22a6a80d8 _Filter8tapH_chroma_neon64+0x262a4
0x22a6a8020:  cmp	w8, #48                         ; =48
0x22a6a8024:  b.ne	#492 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a8028:  ldrb	w8, [x0, #10]
0x22a6a802c:  mov	w23, #18
0x22a6a8030:  cmp	w8, #49                         ; =49
0x22a6a8034:  b.gt	#328 ; -> 0x22a6a817c _Filter8tapH_chroma_neon64+0x26348
0x22a6a8038:  cmp	w8, #48                         ; =48
0x22a6a803c:  b.eq	#312 ; -> 0x22a6a8174 _Filter8tapH_chroma_neon64+0x26340
0x22a6a8040:  cmp	w8, #49                         ; =49
0x22a6a8044:  b.ne	#-368 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8048:  ldrb	w8, [x0, #11]
0x22a6a804c:  sub	w9, w8, #48                     ; =48
0x22a6a8050:  cmp	w9, #3                          ; =3
0x22a6a8054:  b.hs	#624 ; -> 0x22a6a82c4 _Filter8tapH_chroma_neon64+0x26490
0x22a6a8058:  mov	w23, #9
0x22a6a805c:  b	#-376 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8060:  ldrb	w8, [x0, #9]
0x22a6a8064:  cmp	w8, #53                         ; =53
0x22a6a8068:  b.eq	#84 ; -> 0x22a6a80bc _Filter8tapH_chroma_neon64+0x26288
0x22a6a806c:  cmp	w8, #48                         ; =48
0x22a6a8070:  b.ne	#416 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a8074:  ldrb	w8, [x0, #10]
0x22a6a8078:  mov	w23, #18
0x22a6a807c:  cmp	w8, #51                         ; =51
0x22a6a8080:  b.gt	#192 ; -> 0x22a6a8140 _Filter8tapH_chroma_neon64+0x2630c
0x22a6a8084:  cmp	w8, #48                         ; =48
0x22a6a8088:  b.eq	#400 ; -> 0x22a6a8218 _Filter8tapH_chroma_neon64+0x263e4
0x22a6a808c:  cmp	w8, #50                         ; =50
0x22a6a8090:  b.eq	#432 ; -> 0x22a6a8240 _Filter8tapH_chroma_neon64+0x2640c
0x22a6a8094:  cmp	w8, #51                         ; =51
0x22a6a8098:  b.ne	#-452 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a809c:  ldrb	w8, [x0, #11]
0x22a6a80a0:  sub	w8, w8, #48                     ; =48
0x22a6a80a4:  cmp	w8, #4                          ; =4
0x22a6a80a8:  b.hi	#-468 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a80ac:  mov	w9, #23
0x22a6a80b0:  lsr	w8, w9, w8
0x22a6a80b4:  tbz	w8, #0, #-480 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a80b8:  b	#272 ; -> 0x22a6a81c8 _Filter8tapH_chroma_neon64+0x26394
0x22a6a80bc:  ldrb	w8, [x0, #10]
0x22a6a80c0:  cmp	w8, #48                         ; =48
0x22a6a80c4:  b.ne	#332 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a80c8:  ldrb	w8, [x0, #11]
0x22a6a80cc:  cmp	w8, #50                         ; =50
0x22a6a80d0:  b.eq	#288 ; -> 0x22a6a81f0 _Filter8tapH_chroma_neon64+0x263bc
0x22a6a80d4:  b	#316 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a80d8:  ldrb	w8, [x0, #10]
0x22a6a80dc:  mov	w23, #18
0x22a6a80e0:  cmp	w8, #50                         ; =50
0x22a6a80e4:  b.le	#188 ; -> 0x22a6a81a0 _Filter8tapH_chroma_neon64+0x2636c
0x22a6a80e8:  cmp	w8, #52                         ; =52
0x22a6a80ec:  b.gt	#228 ; -> 0x22a6a81d0 _Filter8tapH_chroma_neon64+0x2639c
0x22a6a80f0:  cmp	w8, #51                         ; =51
0x22a6a80f4:  b.eq	#396 ; -> 0x22a6a8280 _Filter8tapH_chroma_neon64+0x2644c
0x22a6a80f8:  cmp	w8, #52                         ; =52
0x22a6a80fc:  b.ne	#-552 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8100:  ldrb	w8, [x0, #11]
0x22a6a8104:  orr	w8, w8, #0x2
0x22a6a8108:  cmp	w8, #50                         ; =50
0x22a6a810c:  b.ne	#-568 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8110:  b	#336 ; -> 0x22a6a8260 _Filter8tapH_chroma_neon64+0x2642c
0x22a6a8114:  ldrb	w8, [x0, #10]
0x22a6a8118:  cmp	w8, #50                         ; =50
0x22a6a811c:  b.eq	#76 ; -> 0x22a6a8168 _Filter8tapH_chroma_neon64+0x26334
0x22a6a8120:  cmp	w8, #49                         ; =49
0x22a6a8124:  b.eq	#68 ; -> 0x22a6a8168 _Filter8tapH_chroma_neon64+0x26334
0x22a6a8128:  cmp	w8, #48                         ; =48
0x22a6a812c:  b.ne	#228 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a8130:  ldrb	w8, [x0, #11]
0x22a6a8134:  cmp	w8, #49                         ; =49
0x22a6a8138:  b.eq	#60 ; -> 0x22a6a8174 _Filter8tapH_chroma_neon64+0x26340
0x22a6a813c:  b	#212 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a8140:  cmp	w8, #52                         ; =52
0x22a6a8144:  b.eq	#232 ; -> 0x22a6a822c _Filter8tapH_chroma_neon64+0x263f8
0x22a6a8148:  cmp	w8, #53                         ; =53
0x22a6a814c:  b.eq	#264 ; -> 0x22a6a8254 _Filter8tapH_chroma_neon64+0x26420
0x22a6a8150:  cmp	w8, #54                         ; =54
0x22a6a8154:  b.ne	#-640 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8158:  ldrb	w8, [x0, #11]
0x22a6a815c:  cmp	w8, #48                         ; =48
0x22a6a8160:  b.ne	#-652 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8164:  b	#140 ; -> 0x22a6a81f0 _Filter8tapH_chroma_neon64+0x263bc
0x22a6a8168:  ldrb	w8, [x0, #11]
0x22a6a816c:  cmp	w8, #48                         ; =48
0x22a6a8170:  b.ne	#160 ; -> 0x22a6a8210 _Filter8tapH_chroma_neon64+0x263dc
0x22a6a8174:  mov	w23, #8
0x22a6a8178:  b	#-660 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a817c:  cmp	w8, #50                         ; =50
0x22a6a8180:  b.eq	#120 ; -> 0x22a6a81f8 _Filter8tapH_chroma_neon64+0x263c4
0x22a6a8184:  cmp	w8, #51                         ; =51
0x22a6a8188:  b.ne	#-692 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a818c:  ldrb	w8, [x0, #11]
0x22a6a8190:  cmp	w8, #48                         ; =48
0x22a6a8194:  b.ne	#-704 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8198:  mov	w23, #12
0x22a6a819c:  b	#-696 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a81a0:  cmp	w8, #48                         ; =48
0x22a6a81a4:  b.eq	#196 ; -> 0x22a6a8268 _Filter8tapH_chroma_neon64+0x26434
0x22a6a81a8:  cmp	w8, #49                         ; =49
0x22a6a81ac:  b.eq	#256 ; -> 0x22a6a82ac _Filter8tapH_chroma_neon64+0x26478
0x22a6a81b0:  cmp	w8, #50                         ; =50
0x22a6a81b4:  b.ne	#-736 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a81b8:  ldrb	w8, [x0, #11]
0x22a6a81bc:  orr	w8, w8, #0x2
0x22a6a81c0:  cmp	w8, #50                         ; =50
0x22a6a81c4:  b.ne	#-752 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a81c8:  mov	w23, #15
0x22a6a81cc:  b	#-744 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a81d0:  cmp	w8, #53                         ; =53
0x22a6a81d4:  b.eq	#196 ; -> 0x22a6a8298 _Filter8tapH_chroma_neon64+0x26464
0x22a6a81d8:  cmp	w8, #54                         ; =54
0x22a6a81dc:  b.ne	#-776 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a81e0:  ldrb	w8, [x0, #11]
0x22a6a81e4:  orr	w8, w8, #0x2
0x22a6a81e8:  cmp	w8, #50                         ; =50
0x22a6a81ec:  b.ne	#-792 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a81f0:  mov	w23, #19
0x22a6a81f4:  b	#-784 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a81f8:  ldrb	w8, [x0, #11]
0x22a6a81fc:  mov	w23, #11
0x22a6a8200:  cmp	w8, #48                         ; =48
0x22a6a8204:  b.eq	#-800 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8208:  cmp	w8, #55                         ; =55
0x22a6a820c:  b.eq	#-808 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8210:  mov	w23, #18
0x22a6a8214:  b	#-832 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8218:  ldrb	w8, [x0, #11]
0x22a6a821c:  sub	w8, w8, #48                     ; =48
0x22a6a8220:  cmp	w8, #3                          ; =3
0x22a6a8224:  b.hs	#-848 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8228:  b	#80 ; -> 0x22a6a8278 _Filter8tapH_chroma_neon64+0x26444
0x22a6a822c:  ldrb	w8, [x0, #11]
0x22a6a8230:  and	w8, w8, #0xfe
0x22a6a8234:  cmp	w8, #48                         ; =48
0x22a6a8238:  b.ne	#-868 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a823c:  b	#84 ; -> 0x22a6a8290 _Filter8tapH_chroma_neon64+0x2645c
0x22a6a8240:  ldrb	w8, [x0, #11]
0x22a6a8244:  sub	w8, w8, #48                     ; =48
0x22a6a8248:  cmp	w8, #3                          ; =3
0x22a6a824c:  b.hs	#-888 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8250:  b	#108 ; -> 0x22a6a82bc _Filter8tapH_chroma_neon64+0x26488
0x22a6a8254:  ldrb	w8, [x0, #11]
0x22a6a8258:  cmp	w8, #48                         ; =48
0x22a6a825c:  b.ne	#-904 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8260:  mov	w23, #17
0x22a6a8264:  b	#-896 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8268:  ldrb	w8, [x0, #11]
0x22a6a826c:  orr	w8, w8, #0x2
0x22a6a8270:  cmp	w8, #51                         ; =51
0x22a6a8274:  b.ne	#-928 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8278:  mov	w23, #13
0x22a6a827c:  b	#-920 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8280:  ldrb	w8, [x0, #11]
0x22a6a8284:  orr	w8, w8, #0x2
0x22a6a8288:  cmp	w8, #50                         ; =50
0x22a6a828c:  b.ne	#-952 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a8290:  mov	w23, #16
0x22a6a8294:  b	#-944 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a8298:  ldrb	w8, [x0, #11]
0x22a6a829c:  orr	w8, w8, #0x2
0x22a6a82a0:  cmp	w8, #50                         ; =50
0x22a6a82a4:  b.ne	#-976 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a82a8:  b	#-964 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a82ac:  ldrb	w8, [x0, #11]
0x22a6a82b0:  orr	w8, w8, #0x2
0x22a6a82b4:  cmp	w8, #50                         ; =50
0x22a6a82b8:  b.ne	#-996 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a82bc:  mov	w23, #14
0x22a6a82c0:  b	#-988 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a82c4:  cmp	w8, #53                         ; =53
0x22a6a82c8:  b.ne	#-1012 ; -> 0x22a6a7ed4 _Filter8tapH_chroma_neon64+0x260a0
0x22a6a82cc:  mov	w23, #10
0x22a6a82d0:  b	#-1004 ; -> 0x22a6a7ee4 _Filter8tapH_chroma_neon64+0x260b0
0x22a6a82d4:  bl	#94497148 ; -> 0x2300c6c50 ___stack_chk_fail_stub
