fffffff00af76e00: ldp x20, x19, [sp], #32
fffffff00af76e04: autibsp
fffffff00af76e08: ret
fffffff00af76e0c: pacibsp
fffffff00af76e10: stp x29, x30, [sp, #-16]!
fffffff00af76e14: mov x29, sp
fffffff00af76e18: adrp x1, 0xfffffff0070b7000            ; page @0xfffffff0070b7000
fffffff00af76e1c: add x1, x1, #0x116                     ; STR "IOSimpleReporter" @0xfffffff0070b7116
fffffff00af76e20: adrp x2, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af76e24: add x2, x2, #0xf50                     ; ADDR @0xfffffff00b367f50
fffffff00af76e28: mov w3, #0x88
fffffff00af76e2c: bl 0xfffffff00ae52b4c                  ; __ZN11OSMetaClassC2EPKcPKS_j
fffffff00af76e30: adrp x16, 0xfffffff007d60000           ; page @0xfffffff007d60000
fffffff00af76e34: add x16, x16, #0xd60                   ; ADDR @0xfffffff007d60d60
fffffff00af76e38: add x16, x16, #0x10                    ; ADDR @0xfffffff007d60d70
fffffff00af76e3c: mov x17, x0
fffffff00af76e40: movk x17, #0xcda1, lsl #48
fffffff00af76e44: pacda x16, x17
fffffff00af76e48: str x16, [x0]
fffffff00af76e4c: ldp x29, x30, [sp], #16
fffffff00af76e50: retab
fffffff00af76e54: pacibsp
fffffff00af76e58: stp x20, x19, [sp, #-32]!
fffffff00af76e5c: stp x29, x30, [sp, #16]
fffffff00af76e60: add x29, sp, #0x10
fffffff00af76e64: mov x19, x0
fffffff00af76e68: adrp x8, 0xfffffff007da5000            ; page @0xfffffff007da5000
fffffff00af76e6c: ldr w8, [x8, #3116]                    ; MEM @0xfffffff007da5c2c = 0x88
fffffff00af76e70: and x8, x8, #0xffffff
fffffff00af76e74: cmp x0, x8
fffffff00af76e78: b.ls 0xfffffff00af76e9c                ; IOSimpleReporter::IOSimpleReporter+0x250
fffffff00af76e7c: adrp x0, 0xfffffff007d50000            ; page @0xfffffff007d50000
fffffff00af76e80: add x0, x0, #0x1b8                     ; ADDR @0xfffffff007d501b8
fffffff00af76e84: mov x1, x19
fffffff00af76e88: mov w2, #0x1004
fffffff00af76e8c: movk w2, #0x4, lsl #16
fffffff00af76e90: mov x3, #0x0
fffffff00af76e94: bl 0xfffffff00a7e0968                  ; kalloc_type_assign_zone_fixed+0x2b4
fffffff00af76e98: b 0xfffffff00af76eac                   ; IOSimpleReporter::IOSimpleReporter+0x260
fffffff00af76e9c: adrp x0, 0xfffffff007da5000            ; page @0xfffffff007da5000
fffffff00af76ea0: add x0, x0, #0xc00                     ; ADDR @0xfffffff007da5c00
fffffff00af76ea4: mov w1, #0x4
fffffff00af76ea8: bl 0xfffffff00a7e0f24                  ; kalloc_data_require+0x178
fffffff00af76eac: adrp x8, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af76eb0: add x8, x8, #0xe18                     ; ADDR @0xfffffff00b367e18
fffffff00af76eb4: ldadd x19, x8, [x8]
fffffff00af76eb8: ldp x29, x30, [sp, #16]
fffffff00af76ebc: ldp x20, x19, [sp], #32
fffffff00af76ec0: retab
fffffff00af76ec4: bti c
fffffff00af76ec8: mov w8, #0x1
fffffff00af76ecc: str w8, [x0, #8]                       ; MEM @0xfffffff007da5c08
fffffff00af76ed0: str xzr, [x0, #64]                     ; MEM @0xfffffff007da5c40
fffffff00af76ed4: adrp x16, 0xfffffff007d60000           ; page @0xfffffff007d60000
fffffff00af76ed8: add x16, x16, #0xc58                   ; ADDR @0xfffffff007d60c58
fffffff00af76edc: add x16, x16, #0x10                    ; ADDR @0xfffffff007d60c68
fffffff00af76ee0: mov x17, x0
fffffff00af76ee4: movk x17, #0xcda1, lsl #48
fffffff00af76ee8: pacda x16, x17
fffffff00af76eec: str x16, [x0]                          ; MEM @0xfffffff007da5c00
fffffff00af76ef0: adrp x9, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af76ef4: add x9, x9, #0xed8                     ; ADDR @0xfffffff00b367ed8
fffffff00af76ef8: add x10, x9, #0x24                     ; ADDR @0xfffffff00b367efc
fffffff00af76efc: ldadd w8, w10, [x10]
fffffff00af76f00: cbnz w10, 0xfffffff00af76f0c           ; IOSimpleReporter::IOSimpleReporter+0x2c0
fffffff00af76f04: ldr x9, [x9, #16]                      ; MEM @0xfffffff00b367ee8 = 0x0
fffffff00af76f08: cbnz x9, 0xfffffff00af76ef8            ; IOSimpleReporter::IOSimpleReporter+0x2ac
fffffff00af76f0c: ret
fffffff00af76f10: bti c
fffffff00af76f14: mov w8, #0x1
fffffff00af76f18: str w8, [x0, #8]                       ; MEM @0xfffffff007da5c08
fffffff00af76f1c: str xzr, [x0, #64]                     ; MEM @0xfffffff007da5c40
fffffff00af76f20: adrp x16, 0xfffffff007d60000           ; page @0xfffffff007d60000
fffffff00af76f24: add x16, x16, #0xc58                   ; ADDR @0xfffffff007d60c58
fffffff00af76f28: add x16, x16, #0x10                    ; ADDR @0xfffffff007d60c68
fffffff00af76f2c: mov x17, x0
fffffff00af76f30: movk x17, #0xcda1, lsl #48
fffffff00af76f34: pacda x16, x17
fffffff00af76f38: str x16, [x0]                          ; MEM @0xfffffff007da5c00
fffffff00af76f3c: adrp x9, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af76f40: add x9, x9, #0xed8                     ; ADDR @0xfffffff00b367ed8
fffffff00af76f44: add x10, x9, #0x24                     ; ADDR @0xfffffff00b367efc
fffffff00af76f48: ldadd w8, w10, [x10]
fffffff00af76f4c: cbnz w10, 0xfffffff00af76f58           ; IOSimpleReporter::IOSimpleReporter+0x30c
fffffff00af76f50: ldr x9, [x9, #16]                      ; MEM @0xfffffff00b367ee8 = 0x0
fffffff00af76f54: cbnz x9, 0xfffffff00af76f44            ; IOSimpleReporter::IOSimpleReporter+0x2f8
fffffff00af76f58: ret
fffffff00af76f5c: pacibsp
fffffff00af76f60: stp x22, x21, [sp, #-48]!
fffffff00af76f64: stp x20, x19, [sp, #16]
fffffff00af76f68: stp x29, x30, [sp, #32]
fffffff00af76f6c: add x29, sp, #0x20
fffffff00af76f70: mov x19, x2
fffffff00af76f74: mov x20, x1
fffffff00af76f78: mov x21, x0
fffffff00af76f7c: adrp x0, 0xfffffff00b367000            ; page @0xfffffff00b367000
fffffff00af76f80: add x0, x0, #0xed8                     ; ADDR @0xfffffff00b367ed8
fffffff00af76f84: ldr x16, [x0]                          ; MEM @0xfffffff00b367ed8 = 0x0
fffffff00af76f88: mov x17, x0
fffffff00af76f8c: movk x17, #0xcda1, lsl #48
fffffff00af76f90: autda x16, x17
fffffff00af76f94: ldr x8, [x16, #104]!
fffffff00af76f98: movk x16, #0x1601, lsl #48
fffffff00af76f9c: blraa x8, x16
fffffff00af76fa0: cbz x0, 0xfffffff00af77000             ; IOSimpleReporter::IOSimpleReporter+0x3b4
fffffff00af76fa4: ldr x16, [x0]                          ; MEM @0xfffffff00b367ed8 = 0x0
fffffff00af76fa8: mov x17, x0
fffffff00af76fac: movk x17, #0xcda1, lsl #48
fffffff00af76fb0: autda x16, x17
fffffff00af76fb4: ldr x8, [x16, #232]!
fffffff00af76fb8: mov x22, x0
fffffff00af76fbc: mov x1, x21
fffffff00af76fc0: mov x2, x20
fffffff00af76fc4: mov x3, x19
fffffff00af76fc8: movk x16, #0x3fb7, lsl #48
fffffff00af76fcc: blraa x8, x16
fffffff00af76fd0: tbz w0, #0, 0xfffffff00af76fdc
fffffff00af76fd4: mov x0, x22
fffffff00af76fd8: b 0xfffffff00af77000                   ; IOSimpleReporter::IOSimpleReporter+0x3b4
fffffff00af76fdc: mov x0, x22
fffffff00af76fe0: mov x8, x22
fffffff00af76fe4: movk x8, #0xcda1, lsl #48
fffffff00af76fe8: ldr x16, [x22]                         ; MEM @0xfffffff00b367ed8 = 0x0
fffffff00af76fec: autda x16, x8
fffffff00af76ff0: ldr x8, [x16, #40]!
fffffff00af76ff4: movk x16, #0x3a87, lsl #48
fffffff00af76ff8: blraa x8, x16
fffffff00af76ffc: mov x0, #0x0
fffffff00af77000: ldp x29, x30, [sp, #32]
fffffff00af77004: ldp x20, x19, [sp, #16]
fffffff00af77008: ldp x22, x21, [sp], #48
fffffff00af7700c: retab
fffffff00af77010: pacibsp
fffffff00af77014: sub sp, sp, #0x60
fffffff00af77018: stp x22, x21, [sp, #48]
fffffff00af7701c: stp x20, x19, [sp, #64]
fffffff00af77020: stp x29, x30, [sp, #80]
fffffff00af77024: add x29, sp, #0x50
fffffff00af77028: mov x21, x2
fffffff00af7702c: mov x22, x1
fffffff00af77030: mov x19, x0
fffffff00af77034: mov w20, #0x2c2
fffffff00af77038: movk w20, #0xe000, lsl #16
fffffff00af7703c: movi v0.2d, #0x0
fffffff00af77040: stp q0, q0, [sp, #16]
fffffff00af77044: str wzr, [sp, #12]
fffffff00af77048: bl 0xfffffff00af75fac                  ; IOReporter::IOReporter+0xd28
fffffff00af7704c: ldr x16, [x19]
fffffff00af77050: mov x17, x19
fffffff00af77054: movk x17, #0xcda1, lsl #48
fffffff00af77058: autda x16, x17
fffffff00af7705c: ldr x8, [x16, #200]!
fffffff00af77060: add x2, sp, #0xc
fffffff00af77064: mov x0, x19
fffffff00af77068: mov x1, x22
fffffff00af7706c: movk x16, #0x55fd, lsl #48
fffffff00af77070: blraa x8, x16
fffffff00af77074: cbnz w0, 0xfffffff00af770d0            ; IOSimpleReporter::IOSimpleReporter+0x484
fffffff00af77078: mov x22, x19
fffffff00af7707c: movk x22, #0xcda1, lsl #48
fffffff00af77080: ldr w1, [sp, #12]
fffffff00af77084: ldr x16, [x19]
fffffff00af77088: autda x16, x22
fffffff00af7708c: ldr x8, [x16, #224]!
fffffff00af77090: add x2, sp, #0x10
fffffff00af77094: mov x0, x19
fffffff00af77098: movk x16, #0x735d, lsl #48
fffffff00af7709c: blraa x8, x16
fffffff00af770a0: cbnz w0, 0xfffffff00af770d0            ; IOSimpleReporter::IOSimpleReporter+0x484
fffffff00af770a4: str x21, [sp, #16]
fffffff00af770a8: ldr w1, [sp, #12]
fffffff00af770ac: ldr x16, [x19]
fffffff00af770b0: autda x16, x22
fffffff00af770b4: ldr x8, [x16, #184]!
fffffff00af770b8: add x2, sp, #0x10
fffffff00af770bc: mov x0, x19
fffffff00af770c0: mov x3, #0x0
fffffff00af770c4: movk x16, #0xea10, lsl #48
fffffff00af770c8: blraa x8, x16
fffffff00af770cc: mov x20, x0
fffffff00af770d0: strb wzr, [x19, #72]
fffffff00af770d4: ldr x0, [x19, #128]
fffffff00af770d8: ldr w19, [x19, #120]
fffffff00af770dc: bl 0xfffffff00a7ec1b0                  ; hw_lock_lock_contended+0x19c
fffffff00af770e0: mov x0, x19
fffffff00af770e4: bl 0xfffffff00a952904                  ; sched_perfcontrol_register_callbacks+0xe1c
fffffff00af770e8: mov x0, x20
fffffff00af770ec: ldp x29, x30, [sp, #80]
fffffff00af770f0: ldp x20, x19, [sp, #64]
fffffff00af770f4: ldp x22, x21, [sp, #48]
fffffff00af770f8: add sp, sp, #0x60
fffffff00af770fc: retab
fffffff00af77100: pacibsp
fffffff00af77104: sub sp, sp, #0x60
fffffff00af77108: stp x22, x21, [sp, #48]
fffffff00af7710c: stp x20, x19, [sp, #64]
fffffff00af77110: stp x29, x30, [sp, #80]
fffffff00af77114: add x29, sp, #0x50
fffffff00af77118: mov x21, x2
fffffff00af7711c: mov x22, x1
fffffff00af77120: mov x19, x0
fffffff00af77124: mov w20, #0x2c2
fffffff00af77128: movk w20, #0xe000, lsl #16
fffffff00af7712c: movi v0.2d, #0x0
fffffff00af77130: stp q0, q0, [sp, #16]
fffffff00af77134: str wzr, [sp, #12]
fffffff00af77138: bl 0xfffffff00af75fac                  ; IOReporter::IOReporter+0xd28
fffffff00af7713c: ldr x16, [x19]
fffffff00af77140: mov x17, x19
fffffff00af77144: movk x17, #0xcda1, lsl #48
fffffff00af77148: autda x16, x17
fffffff00af7714c: ldr x8, [x16, #200]!
fffffff00af77150: add x2, sp, #0xc
fffffff00af77154: mov x0, x19
fffffff00af77158: mov x1, x22
fffffff00af7715c: movk x16, #0x55fd, lsl #48
fffffff00af77160: blraa x8, x16
fffffff00af77164: cbnz w0, 0xfffffff00af771c8            ; IOSimpleReporter::IOSimpleReporter+0x57c
fffffff00af77168: mov x22, x19
fffffff00af7716c: movk x22, #0xcda1, lsl #48
fffffff00af77170: ldr w1, [sp, #12]
fffffff00af77174: ldr x16, [x19]
fffffff00af77178: autda x16, x22
fffffff00af7717c: ldr x8, [x16, #224]!
fffffff00af77180: add x2, sp, #0x10
fffffff00af77184: mov x0, x19
fffffff00af77188: movk x16, #0x735d, lsl #48
fffffff00af7718c: blraa x8, x16
fffffff00af77190: cbnz w0, 0xfffffff00af771c8            ; IOSimpleReporter::IOSimpleReporter+0x57c
fffffff00af77194: ldr x8, [sp, #16]
fffffff00af77198: add x8, x8, x21
fffffff00af7719c: str x8, [sp, #16]
fffffff00af771a0: ldr w1, [sp, #12]
fffffff00af771a4: ldr x16, [x19]
fffffff00af771a8: autda x16, x22
fffffff00af771ac: ldr x8, [x16, #184]!
fffffff00af771b0: add x2, sp, #0x10
fffffff00af771b4: mov x0, x19
fffffff00af771b8: mov x3, #0x0
fffffff00af771bc: movk x16, #0xea10, lsl #48
fffffff00af771c0: blraa x8, x16
fffffff00af771c4: mov x20, x0
fffffff00af771c8: strb wzr, [x19, #72]
fffffff00af771cc: ldr x0, [x19, #128]
fffffff00af771d0: ldr w19, [x19, #120]
fffffff00af771d4: bl 0xfffffff00a7ec1b0                  ; hw_lock_lock_contended+0x19c
fffffff00af771d8: mov x0, x19
fffffff00af771dc: bl 0xfffffff00a952904                  ; sched_perfcontrol_register_callbacks+0xe1c
fffffff00af771e0: mov x0, x20
fffffff00af771e4: ldp x29, x30, [sp, #80]
fffffff00af771e8: ldp x20, x19, [sp, #64]
fffffff00af771ec: ldp x22, x21, [sp, #48]
fffffff00af771f0: add sp, sp, #0x60
fffffff00af771f4: retab
fffffff00af771f8: pacibsp
fffffff00af771fc: sub sp, sp, #0x30
fffffff00af77200: stp x20, x19, [sp, #16]
fffffff00af77204: stp x29, x30, [sp, #32]
fffffff00af77208: add x29, sp, #0x20
fffffff00af7720c: mov x20, x1
fffffff00af77210: mov x19, x0
fffffff00af77214: str wzr, [sp, #12]
fffffff00af77218: bl 0xfffffff00af75fac                  ; IOReporter::IOReporter+0xd28
fffffff00af7721c: ldr x16, [x19]
fffffff00af77220: mov x17, x19
fffffff00af77224: movk x17, #0xcda1, lsl #48
fffffff00af77228: autda x16, x17
fffffff00af7722c: ldr x8, [x16, #200]!
fffffff00af77230: add x2, sp, #0xc
fffffff00af77234: mov x0, x19
fffffff00af77238: mov x1, x20
fffffff00af7723c: movk x16, #0x55fd, lsl #48
fffffff00af77240: blraa x8, x16
fffffff00af77244: cbz w0, 0xfffffff00af77250             ; IOSimpleReporter::IOSimpleReporter+0x604
fffffff00af77248: mov x20, #0x8000000000000000
fffffff00af7724c: b 0xfffffff00af7727c                   ; IOSimpleReporter::IOSimpleReporter+0x630
fffffff00af77250: mov x8, x19
fffffff00af77254: movk x8, #0xcda1, lsl #48
fffffff00af77258: ldr w1, [sp, #12]
fffffff00af7725c: ldr x16, [x19]
fffffff00af77260: autda x16, x8
fffffff00af77264: ldr x8, [x16, #192]!
fffffff00af77268: mov x0, x19
fffffff00af7726c: movk x16, #0x8b74, lsl #48
fffffff00af77270: blraa x8, x16
fffffff00af77274: cbz x0, 0xfffffff00af77248             ; IOSimpleReporter::IOSimpleReporter+0x5fc
fffffff00af77278: ldr x20, [x0]
fffffff00af7727c: strb wzr, [x19, #72]
fffffff00af77280: ldr x0, [x19, #128]
fffffff00af77284: ldr w19, [x19, #120]
fffffff00af77288: bl 0xfffffff00a7ec1b0                  ; hw_lock_lock_contended+0x19c
fffffff00af7728c: mov x0, x19
fffffff00af77290: bl 0xfffffff00a952904                  ; sched_perfcontrol_register_callbacks+0xe1c
fffffff00af77294: mov x0, x20
fffffff00af77298: ldp x29, x30, [sp, #32]
fffffff00af7729c: ldp x20, x19, [sp, #16]
fffffff00af772a0: add sp, sp, #0x30
fffffff00af772a4: retab
fffffff00af772a8: bti c
fffffff00af772ac: mov w8, w3
fffffff00af772b0: mov x9, #0x100000001
fffffff00af772b4: orr x3, x9, x8, lsl #16
fffffff00af772b8: b 0xfffffff00af76184                   ; IOReporter::IOReporter+0xf00
fffffff00af772bc: pacibsp
fffffff00af772c0: sub sp, sp, #0x60
fffffff00af772c4: stp x24, x23, [sp, #32]
fffffff00af772c8: stp x22, x21, [sp, #48]
fffffff00af772cc: stp x20, x19, [sp, #64]
fffffff00af772d0: stp x29, x30, [sp, #80]
fffffff00af772d4: add x29, sp, #0x50
fffffff00af772d8: mov x20, x0
fffffff00af772dc: mov w0, #0x2c2
fffffff00af772e0: movk w0, #0xe000, lsl #16
fffffff00af772e4: tbnz w1, #31, 0xfffffff00af77398
fffffff00af772e8: ldr w9, [x20, #56]
fffffff00af772ec: cmp w1, w9
fffffff00af772f0: b.ge 0xfffffff00af77398                ; IOSimpleReporter::IOSimpleReporter+0x74c
fffffff00af772f4: ldr w9, [x20, #52]
fffffff00af772f8: sub w10, w9, w2
fffffff00af772fc: ldrh w9, [x20, #48]
fffffff00af77300: sdiv w10, w10, w9
fffffff00af77304: cmp w1, w10
fffffff00af77308: b.le 0xfffffff00af77314                ; IOSimpleReporter::IOSimpleReporter+0x6c8
fffffff00af7730c: add w0, w0, #0x26
fffffff00af77310: b 0xfffffff00af77398                   ; IOSimpleReporter::IOSimpleReporter+0x74c
fffffff00af77314: movi v0.2d, #0x0
fffffff00af77318: stp q0, q0, [sp]
fffffff00af7731c: madd w19, w1, w9, w2
fffffff00af77320: ldr x16, [x20]
fffffff00af77324: mov x17, x20
fffffff00af77328: movk x17, #0xcda1, lsl #48
fffffff00af7732c: autda x16, x17
fffffff00af77330: ldr x9, [x16, #224]!
fffffff00af77334: mov x2, sp
fffffff00af77338: mov x0, x20
fffffff00af7733c: mov x1, x19
fffffff00af77340: mov x21, x3
fffffff00af77344: mov x23, x4
fffffff00af77348: mov x22, x5
fffffff00af7734c: movk x16, #0x735d, lsl #48
fffffff00af77350: blraa x9, x16
fffffff00af77354: cbnz w0, 0xfffffff00af77398            ; IOSimpleReporter::IOSimpleReporter+0x74c
fffffff00af77358: mov x12, x20
fffffff00af7735c: movk x12, #0xcda1, lsl #48
fffffff00af77360: ldp x11, x13, [sp, #8]
fffffff00af77364: add x10, x11, x23
fffffff00af77368: add x9, x13, x21
fffffff00af7736c: str x10, [sp, #8]
fffffff00af77370: stp x9, x22, [sp, #16]
fffffff00af77374: ldr x16, [x20]
fffffff00af77378: autda x16, x12
fffffff00af7737c: ldr x9, [x16, #184]!
fffffff00af77380: mov x2, sp
fffffff00af77384: mov x0, x20
fffffff00af77388: mov x1, x19
fffffff00af7738c: mov x3, #0x0
fffffff00af77390: movk x16, #0xea10, lsl #48
fffffff00af77394: blraa x9, x16
fffffff00af77398: ldp x29, x30, [sp, #80]
fffffff00af7739c: ldp x20, x19, [sp, #64]
fffffff00af773a0: ldp x22, x21, [sp, #48]
fffffff00af773a4: ldp x24, x23, [sp, #32]
fffffff00af773a8: add sp, sp, #0x60
fffffff00af773ac: retab
fffffff00af773b0: pacibsp
fffffff00af773b4: sub sp, sp, #0x60
fffffff00af773b8: stp x24, x23, [sp, #32]
fffffff00af773bc: stp x22, x21, [sp, #48]
fffffff00af773c0: stp x20, x19, [sp, #64]
fffffff00af773c4: stp x29, x30, [sp, #80]
fffffff00af773c8: add x29, sp, #0x50
fffffff00af773cc: mov x20, x0
fffffff00af773d0: mov w0, #0x2c2
fffffff00af773d4: movk w0, #0xe000, lsl #16
fffffff00af773d8: tbnz w1, #31, 0xfffffff00af77480
fffffff00af773dc: ldr w9, [x20, #56]
fffffff00af773e0: cmp w1, w9
fffffff00af773e4: b.ge 0xfffffff00af77480                ; IOSimpleReporter::IOSimpleReporter+0x834
fffffff00af773e8: ldr w9, [x20, #52]
fffffff00af773ec: sub w10, w9, w2
fffffff00af773f0: ldrh w9, [x20, #48]
fffffff00af773f4: sdiv w10, w10, w9
fffffff00af773f8: cmp w1, w10
fffffff00af773fc: b.le 0xfffffff00af77408                ; IOSimpleReporter::IOSimpleReporter+0x7bc
