fffffff0096a4388: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a438c: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4390: add x16, x16, #0xc78                   ; ADDR @0xfffffff008099c78
fffffff0096a4394: add x16, x16, #0x10                    ; ADDR @0xfffffff008099c88
fffffff0096a4398: mov x17, x0
fffffff0096a439c: movk x17, #0xcda1, lsl #48
fffffff0096a43a0: pacda x16, x17
fffffff0096a43a4: str x16, [x0]
fffffff0096a43a8: ldp x29, x30, [sp], #16
fffffff0096a43ac: retab
fffffff0096a43b0: bti c
fffffff0096a43b4: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a43b8: add x0, x0, #0x260                     ; ADDR @0xfffffff00b46b260
fffffff0096a43bc: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a43c0: bti c
fffffff0096a43c4: pacibsp
fffffff0096a43c8: stp x29, x30, [sp, #-16]!
fffffff0096a43cc: mov x29, sp
fffffff0096a43d0: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a43d4: add x1, x1, #0xfd8                     ; STR "AppleH16PlatformErrorHandler" @0xfffffff0077b5fd8
fffffff0096a43d8: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a43dc: ldr x2, [x2, #1088]                    ; MEM @0xfffffff00809c440 = 0x10000004364758
fffffff0096a43e0: mov w3, #0x268
fffffff0096a43e4: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a43e8: adrp x16, 0xfffffff00809a000           ; page @0xfffffff00809a000
fffffff0096a43ec: add x16, x16, #0x268                   ; ADDR @0xfffffff00809a268
fffffff0096a43f0: add x16, x16, #0x10                    ; ADDR @0xfffffff00809a278
fffffff0096a43f4: mov x17, x0
fffffff0096a43f8: movk x17, #0xcda1, lsl #48
fffffff0096a43fc: pacda x16, x17
fffffff0096a4400: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4404: ldp x29, x30, [sp], #16
fffffff0096a4408: retab
fffffff0096a440c: bti c
fffffff0096a4410: b 0xfffffff0096af748                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19d0
fffffff0096a4414: bti c
fffffff0096a4418: pacibsp
fffffff0096a441c: stp x29, x30, [sp, #-16]!
fffffff0096a4420: mov x29, sp
fffffff0096a4424: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4428: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a442c: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a4430: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4434: mov x17, x0
fffffff0096a4438: movk x17, #0xcda1, lsl #48
fffffff0096a443c: pacda x16, x17
fffffff0096a4440: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4444: str wzr, [x0, #136]                    ; MEM @0xfffffff00b46b2e8
fffffff0096a4448: ldp x29, x30, [sp], #16
fffffff0096a444c: retab
fffffff0096a4450: bti c
fffffff0096a4454: pacibsp
fffffff0096a4458: stp x29, x30, [sp, #-16]!
fffffff0096a445c: mov x29, sp
fffffff0096a4460: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4464: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4468: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a446c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4470: mov x17, x0
fffffff0096a4474: movk x17, #0xcda1, lsl #48
fffffff0096a4478: pacda x16, x17
fffffff0096a447c: str x16, [x0]                          ; MEM @0xfffffff00b46b260
fffffff0096a4480: str wzr, [x0, #136]                    ; MEM @0xfffffff00b46b2e8
fffffff0096a4484: ldp x29, x30, [sp], #16
fffffff0096a4488: retab
fffffff0096a448c: bti c
fffffff0096a4490: b 0xfffffff0096af918                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a4494: bti c
fffffff0096a4498: b 0xfffffff0096af918                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a449c: bti c
fffffff0096a44a0: pacibsp
fffffff0096a44a4: stp x20, x19, [sp, #-32]!
fffffff0096a44a8: stp x29, x30, [sp, #16]
fffffff0096a44ac: add x29, sp, #0x10
fffffff0096a44b0: mov x19, x0
fffffff0096a44b4: bl 0xfffffff0096af918                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1ba0
fffffff0096a44b8: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a44bc: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a44c0: mov x1, x19
fffffff0096a44c4: mov w2, #0x268
fffffff0096a44c8: ldp x29, x30, [sp, #16]
fffffff0096a44cc: ldp x20, x19, [sp], #32
fffffff0096a44d0: autibsp
fffffff0096a44d4: eor x16, x30, x30, lsl #1
fffffff0096a44d8: tbz x16, #62, 0xfffffff0096a44e0
fffffff0096a44dc: brk #0xc471
fffffff0096a44e0: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a44e4: bti c
fffffff0096a44e8: mov x2, x1
fffffff0096a44ec: mov x1, x0
fffffff0096a44f0: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a44f4: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a44f8: b 0xfffffff0096af668                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x18f0
fffffff0096a44fc: bti c
fffffff0096a4500: adrp x0, 0xfffffff00b46b000            ; page @0xfffffff00b46b000
fffffff0096a4504: add x0, x0, #0x288                     ; ADDR @0xfffffff00b46b288
fffffff0096a4508: ret
fffffff0096a450c: bti c
fffffff0096a4510: pacibsp
fffffff0096a4514: stp x29, x30, [sp, #-16]!
fffffff0096a4518: mov x29, sp
fffffff0096a451c: adrp x1, 0xfffffff0077b5000            ; page @0xfffffff0077b5000
fffffff0096a4520: add x1, x1, #0xfd8                     ; STR "AppleH16PlatformErrorHandler" @0xfffffff0077b5fd8
fffffff0096a4524: adrp x2, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4528: ldr x2, [x2, #1088]                    ; MEM @0xfffffff00809c440 = 0x10000004364758
fffffff0096a452c: mov w3, #0x268
fffffff0096a4530: bl 0xfffffff0096af738                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x19c0
fffffff0096a4534: adrp x16, 0xfffffff00809a000           ; page @0xfffffff00809a000
fffffff0096a4538: add x16, x16, #0x268                   ; ADDR @0xfffffff00809a268
fffffff0096a453c: add x16, x16, #0x10                    ; ADDR @0xfffffff00809a278
fffffff0096a4540: mov x17, x0
fffffff0096a4544: movk x17, #0xcda1, lsl #48
fffffff0096a4548: pacda x16, x17
fffffff0096a454c: str x16, [x0]                          ; MEM @0xfffffff00b46b288
fffffff0096a4550: ldp x29, x30, [sp], #16
fffffff0096a4554: retab
fffffff0096a4558: bti c
fffffff0096a455c: pacibsp
fffffff0096a4560: stp x20, x19, [sp, #-32]!
fffffff0096a4564: stp x29, x30, [sp, #16]
fffffff0096a4568: add x29, sp, #0x10
fffffff0096a456c: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a4570: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a4574: mov w1, #0x268
fffffff0096a4578: bl 0xfffffff0096af678                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a457c: mov x19, x0
fffffff0096a4580: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a4584: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a4588: mov x1, x20
fffffff0096a458c: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4590: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4594: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a4598: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a459c: mov x17, x0
fffffff0096a45a0: movk x17, #0xcda1, lsl #48
fffffff0096a45a4: pacda x16, x17
fffffff0096a45a8: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a45ac: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a45b0: mov x0, x20
fffffff0096a45b4: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a45b8: mov x0, x19
fffffff0096a45bc: ldp x29, x30, [sp, #16]
fffffff0096a45c0: ldp x20, x19, [sp], #32
fffffff0096a45c4: retab
fffffff0096a45c8: bti c
fffffff0096a45cc: mov x1, x0
fffffff0096a45d0: adrp x0, 0xfffffff00809c000            ; page @0xfffffff00809c000
fffffff0096a45d4: add x0, x0, #0x0                       ; ADDR @0xfffffff00809c000
fffffff0096a45d8: b 0xfffffff0096af678                   ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1900
fffffff0096a45dc: bti c
fffffff0096a45e0: pacibsp
fffffff0096a45e4: stp x20, x19, [sp, #-32]!
fffffff0096a45e8: stp x29, x30, [sp, #16]
fffffff0096a45ec: add x29, sp, #0x10
fffffff0096a45f0: mov x19, x0
fffffff0096a45f4: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a45f8: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a45fc: mov x1, x20
fffffff0096a4600: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4604: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4608: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a460c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4610: mov x17, x0
fffffff0096a4614: movk x17, #0xcda1, lsl #48
fffffff0096a4618: pacda x16, x17
fffffff0096a461c: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a4620: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a4624: mov x0, x20
fffffff0096a4628: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a462c: mov x0, x19
fffffff0096a4630: ldp x29, x30, [sp, #16]
fffffff0096a4634: ldp x20, x19, [sp], #32
fffffff0096a4638: retab
fffffff0096a463c: bti c
fffffff0096a4640: pacibsp
fffffff0096a4644: stp x20, x19, [sp, #-32]!
fffffff0096a4648: stp x29, x30, [sp, #16]
fffffff0096a464c: add x29, sp, #0x10
fffffff0096a4650: mov x19, x0
fffffff0096a4654: adrp x20, 0xfffffff00b46b000           ; page @0xfffffff00b46b000
fffffff0096a4658: add x20, x20, #0x288                   ; ADDR @0xfffffff00b46b288
fffffff0096a465c: mov x1, x20
fffffff0096a4660: bl 0xfffffff0096af908                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1b90
fffffff0096a4664: adrp x16, 0xfffffff008099000           ; page @0xfffffff008099000
fffffff0096a4668: add x16, x16, #0xd10                   ; ADDR @0xfffffff008099d10
fffffff0096a466c: add x16, x16, #0x10                    ; ADDR @0xfffffff008099d20
fffffff0096a4670: mov x17, x0
fffffff0096a4674: movk x17, #0xcda1, lsl #48
fffffff0096a4678: pacda x16, x17
fffffff0096a467c: str x16, [x0]                          ; MEM @0xfffffff00809c000
fffffff0096a4680: str wzr, [x0, #136]                    ; MEM @0xfffffff00809c088
fffffff0096a4684: mov x0, x20
fffffff0096a4688: bl 0xfffffff0096af928                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1bb0
fffffff0096a468c: mov x0, x19
fffffff0096a4690: ldp x29, x30, [sp, #16]
fffffff0096a4694: ldp x20, x19, [sp], #32
fffffff0096a4698: retab
fffffff0096a469c: bti c
fffffff0096a46a0: pacibsp
fffffff0096a46a4: sub sp, sp, #0xa0
fffffff0096a46a8: stp x20, x19, [sp, #128]
fffffff0096a46ac: stp x29, x30, [sp, #144]
fffffff0096a46b0: add x29, sp, #0x90
fffffff0096a46b4: add x8, x0, #0x110                     ; STR "`r{" @0xfffffff00809c110
fffffff0096a46b8: ldr x13, [x8, w1, uxtw #3]
fffffff0096a46bc: ldr w8, [x13, #1864]
fffffff0096a46c0: ldr w9, [x13, #1868]
fffffff0096a46c4: ldr w10, [x13, #1872]
fffffff0096a46c8: ldr w11, [x13, #1876]
fffffff0096a46cc: lsr x14, x11, #22
fffffff0096a46d0: ldr w12, [x13, #1916]
fffffff0096a46d4: ldr w15, [x13, #1908]
fffffff0096a46d8: ldr w17, [x13, #1896]
fffffff0096a46dc: mov x13, x8
fffffff0096a46e0: bfi x13, x14, #32, #10
fffffff0096a46e4: lsr x16, x9, #8
fffffff0096a46e8: ubfx x14, x9, #8, #6
fffffff0096a46ec: mov w7, #0x1
fffffff0096a46f0: lsl x16, x7, x16
fffffff0096a46f4: mov x5, #0xa26a
fffffff0096a46f8: movk x5, #0x5500, lsl #16
fffffff0096a46fc: movk x5, #0x40, lsl #32
