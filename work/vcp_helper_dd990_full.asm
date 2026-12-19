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
0x22a6ddb14:  retab
0x22a6ddb18:  ldr	w9, [x8, #508]
0x22a6ddb1c:  mov	w28, #4
0x22a6ddb20:  mov	w13, #4
0x22a6ddb24:  cmp	w9, #12                         ; =12
0x22a6ddb28:  b.hi	#20 ; -> 0x22a6ddb3c _Filter8tapH_chroma_neon64+0x5bd08
0x22a6ddb2c:  mov	w13, #0
0x22a6ddb30:  ldr	w9, [x8, #508]
0x22a6ddb34:  cmp	w9, #10                         ; =10
0x22a6ddb38:  csel	w28, w28, wzr, hi
0x22a6ddb3c:  cbz	w25, #100 ; -> 0x22a6ddba0 _Filter8tapH_chroma_neon64+0x5bd6c
0x22a6ddb40:  mov	w9, #0
0x22a6ddb44:  mov	w24, #0
0x22a6ddb48:  mov	w12, #0
0x22a6ddb4c:  mov	w10, #0
0x22a6ddb50:  cmp	w25, #1                         ; =1
0x22a6ddb54:  mov	w25, #0
0x22a6ddb58:  b.ne	#136 ; -> 0x22a6ddbe0 _Filter8tapH_chroma_neon64+0x5bdac
0x22a6ddb5c:  ldr	w10, [x8, #508]
0x22a6ddb60:  cmp	w10, #17                        ; =17
0x22a6ddb64:  mov	w10, #192
0x22a6ddb68:  mov	w11, #128
0x22a6ddb6c:  csel	w10, w11, w10, hi
0x22a6ddb70:  sub	w10, w10, w27
0x22a6ddb74:  bic	w12, w10, w10, asr #31
0x22a6ddb78:  ldr	w10, [x8, #508]
0x22a6ddb7c:  cmp	w10, #17                        ; =17
0x22a6ddb80:  mov	w10, #96
0x22a6ddb84:  mov	w11, #64
0x22a6ddb88:  csel	w10, w11, w10, hi
0x22a6ddb8c:  sub	w10, w10, w26
0x22a6ddb90:  bic	w10, w10, w10, asr #31
0x22a6ddb94:  mov	x25, x9
0x22a6ddb98:  mov	x24, x9
0x22a6ddb9c:  b	#68 ; -> 0x22a6ddbe0 _Filter8tapH_chroma_neon64+0x5bdac
0x22a6ddba0:  mov	x24, x25
0x22a6ddba4:  b	#20 ; -> 0x22a6ddbb8 _Filter8tapH_chroma_neon64+0x5bd84
0x22a6ddba8:  mov	w24, #6
0x22a6ddbac:  mov	w25, #2
0x22a6ddbb0:  mov	w13, #2
0x22a6ddbb4:  mov	x28, x9
0x22a6ddbb8:  ldr	w9, [x8, #508]
0x22a6ddbbc:  cmp	w9, #17                         ; =17
0x22a6ddbc0:  mov	w9, #160
0x22a6ddbc4:  mov	w10, #128
0x22a6ddbc8:  csel	w9, w10, w9, hi
0x22a6ddbcc:  sub	w9, w9, w27
0x22a6ddbd0:  bic	w12, w9, w9, asr #31
0x22a6ddbd4:  mov	w9, #64
0x22a6ddbd8:  sub	w9, w9, w26
0x22a6ddbdc:  bic	w10, w9, w9, asr #31
0x22a6ddbe0:  stp	w13, w12, [sp, #12]
0x22a6ddbe4:  str	w10, [sp, #20]
0x22a6ddbe8:  ldr	w8, [x8, #508]
0x22a6ddbec:  cmp	w8, #12                         ; =12
0x22a6ddbf0:  b.hi	#68 ; -> 0x22a6ddc34 _Filter8tapH_chroma_neon64+0x5be00
0x22a6ddbf4:  mov	w8, #3
0x22a6ddbf8:  str	w8, [sp, #40]
0x22a6ddbfc:  add	x2, sp, #40                     ; =40
0x22a6ddc00:  mov	x0, #0
0x22a6ddc04:  mov	w1, #3
0x22a6ddc08:  bl	#94367032 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddc0c:  cbz	x0, #40 ; -> 0x22a6ddc34 _Filter8tapH_chroma_neon64+0x5be00
0x22a6ddc10:  mov	x26, x0
0x22a6ddc14:  adrp	x8, #1033936896 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6ddc18:  ldr	x8, [x8, #4064]
0x22a6ddc1c:  ldr	x1, [x8]
0x22a6ddc20:  mov	x0, x22
0x22a6ddc24:  mov	x2, x26
0x22a6ddc28:  bl	#94366920 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddc2c:  mov	x0, x26
0x22a6ddc30:  bl	#94339904 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddc34:  adrp	x8, #1033936896 ; @ 0x2680e7000 _objc_lookUpImpOrForward_stub+0x1f500
0x22a6ddc38:  ldr	x8, [x8, #4088]
0x22a6ddc3c:  ldr	x26, [x8]
0x22a6ddc40:  str	w24, [sp, #40]
0x22a6ddc44:  add	x2, sp, #40                     ; =40
0x22a6ddc48:  mov	x0, #0
0x22a6ddc4c:  mov	w1, #3
0x22a6ddc50:  bl	#94366960 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddc54:  cbz	x0, #32 ; -> 0x22a6ddc74 _Filter8tapH_chroma_neon64+0x5be40
0x22a6ddc58:  mov	x27, x0
0x22a6ddc5c:  mov	x0, x22
0x22a6ddc60:  mov	x1, x26
0x22a6ddc64:  mov	x2, x27
0x22a6ddc68:  bl	#94366856 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddc6c:  mov	x0, x27
0x22a6ddc70:  bl	#94339840 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddc74:  adrp	x8, #1033940992 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6ddc78:  ldr	x8, [x8, #24]
0x22a6ddc7c:  ldr	x27, [x8]
0x22a6ddc80:  str	w28, [sp, #40]
0x22a6ddc84:  add	x2, sp, #40                     ; =40
0x22a6ddc88:  mov	x0, #0
0x22a6ddc8c:  mov	w1, #3
0x22a6ddc90:  bl	#94366896 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddc94:  ldr	x24, [sp, #24]
0x22a6ddc98:  cbz	x0, #32 ; -> 0x22a6ddcb8 _Filter8tapH_chroma_neon64+0x5be84
0x22a6ddc9c:  mov	x28, x0
0x22a6ddca0:  mov	x0, x22
0x22a6ddca4:  mov	x1, x27
0x22a6ddca8:  mov	x2, x28
0x22a6ddcac:  bl	#94366788 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddcb0:  mov	x0, x28
0x22a6ddcb4:  bl	#94339772 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddcb8:  str	w25, [sp, #40]
0x22a6ddcbc:  add	x2, sp, #40                     ; =40
0x22a6ddcc0:  mov	x0, #0
0x22a6ddcc4:  mov	w1, #3
0x22a6ddcc8:  bl	#94366840 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddccc:  cbz	x0, #32 ; -> 0x22a6ddcec _Filter8tapH_chroma_neon64+0x5beb8
0x22a6ddcd0:  mov	x25, x0
0x22a6ddcd4:  mov	x0, x23
0x22a6ddcd8:  mov	x1, x26
0x22a6ddcdc:  mov	x2, x25
0x22a6ddce0:  bl	#94366736 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddce4:  mov	x0, x25
0x22a6ddce8:  bl	#94339720 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddcec:  ldr	w8, [sp, #12]
0x22a6ddcf0:  str	w8, [sp, #40]
0x22a6ddcf4:  add	x2, sp, #40                     ; =40
0x22a6ddcf8:  mov	x0, #0
0x22a6ddcfc:  mov	w1, #3
0x22a6ddd00:  bl	#94366784 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddd04:  ldr	w28, [sp, #36]
0x22a6ddd08:  cbz	x0, #32 ; -> 0x22a6ddd28 _Filter8tapH_chroma_neon64+0x5bef4
0x22a6ddd0c:  mov	x25, x0
0x22a6ddd10:  mov	x0, x23
0x22a6ddd14:  mov	x1, x27
0x22a6ddd18:  mov	x2, x25
0x22a6ddd1c:  bl	#94366676 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddd20:  mov	x0, x25
0x22a6ddd24:  bl	#94339660 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddd28:  mov	x0, x21
0x22a6ddd2c:  mov	x1, x22
0x22a6ddd30:  bl	#94366048 ; -> 0x2300dc690 _CFArrayAppendValue_stub
0x22a6ddd34:  mov	x0, x21
0x22a6ddd38:  mov	x1, x23
0x22a6ddd3c:  bl	#94366036 ; -> 0x2300dc690 _CFArrayAppendValue_stub
0x22a6ddd40:  cbz	x24, #64 ; -> 0x22a6ddd80 _Filter8tapH_chroma_neon64+0x5bf4c
0x22a6ddd44:  str	x24, [sp, #40]
0x22a6ddd48:  add	x2, sp, #40                     ; =40
0x22a6ddd4c:  mov	x0, #0
0x22a6ddd50:  mov	w1, #4
0x22a6ddd54:  bl	#94366700 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddd58:  cbz	x0, #40 ; -> 0x22a6ddd80 _Filter8tapH_chroma_neon64+0x5bf4c
0x22a6ddd5c:  mov	x24, x0
0x22a6ddd60:  adrp	x8, #1033940992 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6ddd64:  ldr	x8, [x8, #56]
0x22a6ddd68:  ldr	x1, [x8]
0x22a6ddd6c:  mov	x0, x20
0x22a6ddd70:  mov	x2, x24
0x22a6ddd74:  bl	#94366588 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6ddd78:  mov	x0, x24
0x22a6ddd7c:  bl	#94339572 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddd80:  adrp	x8, #1033875456 ; @ 0x2680d8000 _objc_lookUpImpOrForward_stub+0x10500
0x22a6ddd84:  ldr	x8, [x8, #3520]
0x22a6ddd88:  ldr	x1, [x8]
0x22a6ddd8c:  mov	x0, x20
0x22a6ddd90:  mov	x2, x21
0x22a6ddd94:  bl	#94357884 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6ddd98:  adrp	x8, #1033875456 ; @ 0x2680d8000 _objc_lookUpImpOrForward_stub+0x10500
0x22a6ddd9c:  ldr	x8, [x8, #3136]
0x22a6ddda0:  ldr	x1, [x8]
0x22a6ddda4:  mov	x0, x19
0x22a6ddda8:  mov	x2, x20
0x22a6dddac:  bl	#94357860 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6dddb0:  ldr	w8, [sp, #16]
0x22a6dddb4:  cbz	w8, #64 ; -> 0x22a6dddf4 _Filter8tapH_chroma_neon64+0x5bfc0
0x22a6dddb8:  str	w8, [sp, #40]
0x22a6dddbc:  add	x2, sp, #40                     ; =40
0x22a6dddc0:  mov	x0, #0
0x22a6dddc4:  mov	w1, #3
0x22a6dddc8:  bl	#94366584 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dddcc:  cbz	x0, #40 ; -> 0x22a6dddf4 _Filter8tapH_chroma_neon64+0x5bfc0
0x22a6dddd0:  mov	x24, x0
0x22a6dddd4:  adrp	x8, #1033875456 ; @ 0x2680d8000 _objc_lookUpImpOrForward_stub+0x10500
0x22a6dddd8:  ldr	x8, [x8, #3064]
0x22a6ddddc:  ldr	x1, [x8]
0x22a6ddde0:  mov	x0, x19
0x22a6ddde4:  mov	x2, x24
0x22a6ddde8:  bl	#94366472 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dddec:  mov	x0, x24
0x22a6dddf0:  bl	#94339456 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dddf4:  ldr	w8, [sp, #20]
0x22a6dddf8:  cbz	w8, #64 ; -> 0x22a6dde38 _Filter8tapH_chroma_neon64+0x5c004
0x22a6dddfc:  str	w8, [sp, #40]
0x22a6dde00:  add	x2, sp, #40                     ; =40
0x22a6dde04:  mov	x0, #0
0x22a6dde08:  mov	w1, #3
0x22a6dde0c:  bl	#94366516 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6dde10:  cbz	x0, #40 ; -> 0x22a6dde38 _Filter8tapH_chroma_neon64+0x5c004
0x22a6dde14:  mov	x24, x0
0x22a6dde18:  adrp	x8, #1033875456 ; @ 0x2680d8000 _objc_lookUpImpOrForward_stub+0x10500
0x22a6dde1c:  ldr	x8, [x8, #3040]
0x22a6dde20:  ldr	x1, [x8]
0x22a6dde24:  mov	x0, x19
0x22a6dde28:  mov	x2, x24
0x22a6dde2c:  bl	#94366404 ; -> 0x2300dc8f0 _CFDictionarySetValue_stub
0x22a6dde30:  mov	x0, x24
0x22a6dde34:  bl	#94339388 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dde38:  mov	x0, x22
0x22a6dde3c:  bl	#94339380 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6dde40:  cbnz	x23, #-904 ; -> 0x22a6ddab8 _Filter8tapH_chroma_neon64+0x5bc84
0x22a6dde44:  b	#-900 ; -> 0x22a6ddac0 _Filter8tapH_chroma_neon64+0x5bc8c
0x22a6dde48:  adrp	x0, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dde4c:  add	x0, x0, #496                    ; =496
0x22a6dde50:  adrp	x16, #-221184 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a6dde54:  add	x16, x16, #3064                 ; =3064
0x22a6dde58:  paciza	x16
0x22a6dde5c:  mov	x2, x16
0x22a6dde60:  mov	x1, #0
0x22a6dde64:  bl	#94387804 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a6dde68:  b	#-1012 ; -> 0x22a6dda74 _Filter8tapH_chroma_neon64+0x5bc40
