0x22a6dd990:  pacibsp
0x22a6dd994:  sub	sp, sp, #144                    ; =144
0x22a6dd998:  stp	x28, x27, [sp, #48]
0x22a6dd99c:  stp	x26, x25, [sp, #64]
0x22a6dd9a0:  stp	x24, x23, [sp, #80]
0x22a6dd9a4:  stp	x22, x21, [sp, #96]
0x22a6dd9a8:  stp	x20, x19, [sp, #112]
0x22a6dd9ac:  stp	x29, x30, [sp, #128]
0x22a6dd9b0:  add	x29, sp, #128                   ; =128
0x22a6dd9b4:  mov	x24, x3
0x22a6dd9b8:  mov	x25, x2
0x22a6dd9bc:  mov	x26, x1
0x22a6dd9c0:  mov	x27, x0
0x22a6dd9c4:  adrp	x21, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6dd9c8:  ldr	x21, [x21, #840]
0x22a6dd9cc:  adrp	x23, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6dd9d0:  ldr	x23, [x23, #856]
0x22a6dd9d4:  mov	x0, #0
0x22a6dd9d8:  mov	x1, #0
0x22a6dd9dc:  mov	x2, x21
0x22a6dd9e0:  mov	x3, x23
0x22a6dd9e4:  bl	#94358844 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6dd9e8:  mov	x19, x0
0x22a6dd9ec:  mov	x0, #0
0x22a6dd9f0:  mov	x1, #0
0x22a6dd9f4:  mov	x2, x21
0x22a6dd9f8:  mov	x3, x23
0x22a6dd9fc:  bl	#94358820 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6dda00:  mov	x20, x0
0x22a6dda04:  mov	x0, #0
0x22a6dda08:  mov	x1, #0
0x22a6dda0c:  mov	x2, x21
0x22a6dda10:  mov	x3, x23
0x22a6dda14:  bl	#94358796 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6dda18:  mov	x22, x0
0x22a6dda1c:  mov	x0, #0
0x22a6dda20:  mov	x1, #0
0x22a6dda24:  mov	x2, x21
0x22a6dda28:  mov	x3, x23
0x22a6dda2c:  bl	#94358772 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6dda30:  mov	x23, x0
0x22a6dda34:  adrp	x2, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6dda38:  ldr	x2, [x2, #824]
0x22a6dda3c:  mov	x0, #0
0x22a6dda40:  mov	x1, #0
0x22a6dda44:  bl	#94366844 ; -> 0x2300dc6c0 _CFArrayCreateMutable_stub
0x22a6dda48:  mov	x21, x0
0x22a6dda4c:  cmp	x19, #0                         ; =0
0x22a6dda50:  ccmp	x20, #0, #4, ne
0x22a6dda54:  ccmp	x22, #0, #4, ne
0x22a6dda58:  ccmp	x0, #0, #4, ne
0x22a6dda5c:  cset	w28, ne
0x22a6dda60:  b.eq	#80 ; -> 0x22a6ddab0 _Filter8tapH_chroma_neon64+0x5bc7c
0x22a6dda64:  adrp	x8, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dda68:  ldr	x8, [x8, #496]
0x22a6dda6c:  cmn	x8, #1                          ; =1
0x22a6dda70:  b.ne	#984 ; -> 0x22a6dde48 _Filter8tapH_chroma_neon64+0x5c014
0x22a6dda74:  adrp	x8, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dda78:  ldr	w9, [x8, #508]
0x22a6dda7c:  cmp	w9, #18                         ; =18
0x22a6dda80:  str	w28, [sp, #36]
0x22a6dda84:  str	x24, [sp, #24]
0x22a6dda88:  b.lo	#144 ; -> 0x22a6ddb18 _Filter8tapH_chroma_neon64+0x5bce4
0x22a6dda8c:  mov	w9, #4
0x22a6dda90:  cbz	w25, #280 ; -> 0x22a6ddba8 _Filter8tapH_chroma_neon64+0x5bd74
0x22a6dda94:  mov	w13, #4
0x22a6dda98:  mov	w28, #4
0x22a6dda9c:  cmp	w25, #1                         ; =1
0x22a6ddaa0:  b.eq	#188 ; -> 0x22a6ddb5c _Filter8tapH_chroma_neon64+0x5bd28
0x22a6ddaa4:  mov	w28, #0
0x22a6ddaa8:  mov	w13, #0
0x22a6ddaac:  b	#144 ; -> 0x22a6ddb3c _Filter8tapH_chroma_neon64+0x5bd08
0x22a6ddab0:  cbnz	x22, #904 ; -> 0x22a6dde38 _Filter8tapH_chroma_neon64+0x5c004
0x22a6ddab4:  cbz	x23, #12 ; -> 0x22a6ddac0 _Filter8tapH_chroma_neon64+0x5bc8c
0x22a6ddab8:  mov	x0, x23
0x22a6ddabc:  bl	#94340276 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddac0:  cbz	x20, #12 ; -> 0x22a6ddacc _Filter8tapH_chroma_neon64+0x5bc98
0x22a6ddac4:  mov	x0, x20
0x22a6ddac8:  bl	#94340264 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddacc:  cbz	x21, #12 ; -> 0x22a6ddad8 _Filter8tapH_chroma_neon64+0x5bca4
0x22a6ddad0:  mov	x0, x21
0x22a6ddad4:  bl	#94340252 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddad8:  cmp	x19, #0                         ; =0
0x22a6ddadc:  csinc	w8, w28, wzr, ne
0x22a6ddae0:  cmp	w28, #0                         ; =0
0x22a6ddae4:  csel	x0, x19, xzr, ne
0x22a6ddae8:  tbnz	w8, #0, #16 ; -> 0x22a6ddaf8 _Filter8tapH_chroma_neon64+0x5bcc4
0x22a6ddaec:  mov	x0, x19
0x22a6ddaf0:  bl	#94340224 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddaf4:  mov	x0, #0
0x22a6ddaf8:  ldp	x29, x30, [sp, #128]
0x22a6ddafc:  ldp	x20, x19, [sp, #112]
0x22a6ddb00:  ldp	x22, x21, [sp, #96]
0x22a6ddb04:  ldp	x24, x23, [sp, #80]
0x22a6ddb08:  ldp	x26, x25, [sp, #64]
0x22a6ddb0c:  ldp	x28, x27, [sp, #48]
0x22a6ddb10:  add	sp, sp, #144                    ; =144
