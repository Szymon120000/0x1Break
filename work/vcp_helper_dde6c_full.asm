0x22a6dde6c:  pacibsp
0x22a6dde70:  sub	sp, sp, #64                     ; =64
0x22a6dde74:  stp	x22, x21, [sp, #16]
0x22a6dde78:  stp	x20, x19, [sp, #32]
0x22a6dde7c:  stp	x29, x30, [sp, #48]
0x22a6dde80:  add	x29, sp, #48                    ; =48
0x22a6dde84:  mov	x20, x0
0x22a6dde88:  mov	w8, #12406
0x22a6dde8c:  movk	w8, #13362, lsl #16
0x22a6dde90:  ldrb	w9, [x0, #2585]
0x22a6dde94:  cmp	w9, #1                          ; =1
0x22a6dde98:  b.ne	#16 ; -> 0x22a6ddea8 _Filter8tapH_chroma_neon64+0x5c074
0x22a6dde9c:  sub	w9, w8, #16                     ; =16
0x22a6ddea0:  cmp	w1, #0                          ; =0
0x22a6ddea4:  b	#24 ; -> 0x22a6ddebc _Filter8tapH_chroma_neon64+0x5c088
0x22a6ddea8:  ldr	x9, [x20, #80]
0x22a6ddeac:  ldr	w9, [x9, #992]
0x22a6ddeb0:  mov	w10, #24888
0x22a6ddeb4:  movk	w10, #30256, lsl #16
0x22a6ddeb8:  cmp	w9, w10
0x22a6ddebc:  csel	w21, w8, w9, eq
0x22a6ddec0:  adrp	x2, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6ddec4:  ldr	x2, [x2, #840]
0x22a6ddec8:  adrp	x3, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6ddecc:  ldr	x3, [x3, #856]
0x22a6dded0:  mov	x0, #0
0x22a6dded4:  mov	x1, #0
0x22a6dded8:  bl	#94357576 ; -> 0x2300da720 _CFDictionaryCreateMutable_stub
0x22a6ddedc:  mov	x19, x0
0x22a6ddee0:  str	w21, [sp, #4]
0x22a6ddee4:  add	x2, sp, #4                      ; =4
0x22a6ddee8:  mov	x0, #0
0x22a6ddeec:  mov	w1, #3
0x22a6ddef0:  bl	#94366288 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddef4:  cbz	x0, #36 ; -> 0x22a6ddf18 _Filter8tapH_chroma_neon64+0x5c0e4
0x22a6ddef8:  mov	x21, x0
0x22a6ddefc:  adrp	x1, #1234386944 ; @ 0x274011000 __OBJC_CLASS_RO_$_VCSymptomReporter+0x5030
0x22a6ddf00:  add	x1, x1, #1456                   ; =1456
0x22a6ddf04:  mov	x0, x19
0x22a6ddf08:  mov	x2, x21
0x22a6ddf0c:  bl	#94357508 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6ddf10:  mov	x0, x21
0x22a6ddf14:  bl	#94339164 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddf18:  ldr	w8, [x20, #148]
0x22a6ddf1c:  cmp	w8, #1                          ; =1
0x22a6ddf20:  ldr	w8, [x20, #264]
0x22a6ddf24:  cinc	w8, w8, eq
0x22a6ddf28:  str	w8, [sp, #8]
0x22a6ddf2c:  add	x2, sp, #8                      ; =8
0x22a6ddf30:  mov	x0, #0
0x22a6ddf34:  mov	w1, #3
0x22a6ddf38:  bl	#94366216 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddf3c:  cbz	x0, #40 ; -> 0x22a6ddf64 _Filter8tapH_chroma_neon64+0x5c130
0x22a6ddf40:  mov	x21, x0
0x22a6ddf44:  adrp	x8, #1034006528 ; @ 0x2680f8000 _objc_lookUpImpOrForward_stub+0x30500
0x22a6ddf48:  ldr	x8, [x8, #2664]
0x22a6ddf4c:  ldr	x1, [x8]
0x22a6ddf50:  mov	x0, x19
0x22a6ddf54:  mov	x2, x21
0x22a6ddf58:  bl	#94357432 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6ddf5c:  mov	x0, x21
0x22a6ddf60:  bl	#94339088 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6ddf64:  adrp	x8, #1034006528 ; @ 0x2680f8000 _objc_lookUpImpOrForward_stub+0x30500
0x22a6ddf68:  ldr	x8, [x8, #2656]
0x22a6ddf6c:  ldr	x21, [x8]
0x22a6ddf70:  ldr	x8, [x20, #80]
0x22a6ddf74:  ldr	x0, [x8]
0x22a6ddf78:  ldr	x16, [x0]
0x22a6ddf7c:  mov	x17, x0
0x22a6ddf80:  movk	x17, #29700, lsl #48
0x22a6ddf84:  autda	x16, x17
0x22a6ddf88:  ldr	x8, [x16]
0x22a6ddf8c:  movk	x16, #58682, lsl #48
0x22a6ddf90:  blraa	x8, x16
0x22a6ddf94:  adrp	x8, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6ddf98:  ldr	x8, [x8, #408]
0x22a6ddf9c:  adrp	x9, #1033854976 ; @ 0x2680d3000 _objc_lookUpImpOrForward_stub+0xb500
0x22a6ddfa0:  ldr	x9, [x9, #392]
0x22a6ddfa4:  cmp	w0, #0                          ; =0
0x22a6ddfa8:  csel	x8, x8, x9, ne
0x22a6ddfac:  ldr	x2, [x8]
0x22a6ddfb0:  mov	x0, x19
0x22a6ddfb4:  mov	x1, x21
0x22a6ddfb8:  bl	#94357336 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6ddfbc:  ldr	x8, [x20, #80]
0x22a6ddfc0:  ldr	x8, [x8, #1016]
0x22a6ddfc4:  cbz	x8, #64 ; -> 0x22a6de004 _Filter8tapH_chroma_neon64+0x5c1d0
0x22a6ddfc8:  str	w8, [sp, #12]
0x22a6ddfcc:  add	x2, sp, #12                     ; =12
0x22a6ddfd0:  mov	x0, #0
0x22a6ddfd4:  mov	w1, #3
0x22a6ddfd8:  bl	#94366056 ; -> 0x2300dc940 _CFNumberCreate_stub
0x22a6ddfdc:  cbz	x0, #40 ; -> 0x22a6de004 _Filter8tapH_chroma_neon64+0x5c1d0
0x22a6ddfe0:  mov	x20, x0
0x22a6ddfe4:  adrp	x8, #1033940992 ; @ 0x2680e8000 _objc_lookUpImpOrForward_stub+0x20500
0x22a6ddfe8:  ldr	x8, [x8, #56]
0x22a6ddfec:  ldr	x1, [x8]
0x22a6ddff0:  mov	x0, x19
0x22a6ddff4:  mov	x2, x20
0x22a6ddff8:  bl	#94357272 ; -> 0x2300da710 _CFDictionaryAddValue_stub
0x22a6ddffc:  mov	x0, x20
0x22a6de000:  bl	#94338928 ; -> 0x2300d5f70 _CFRelease_stub
0x22a6de004:  mov	x0, x19
0x22a6de008:  ldp	x29, x30, [sp, #48]
0x22a6de00c:  ldp	x20, x19, [sp, #32]
0x22a6de010:  ldp	x22, x21, [sp, #16]
0x22a6de014:  add	sp, sp, #64                     ; =64
0x22a6de018:  retab
