fffffff00aec7ae0: bti c
fffffff00aec7ae4: mov x8, x0
fffffff00aec7ae8: mov x0, x1
fffffff00aec7aec: mov x1, x2
fffffff00aec7af0: mov x2, x3
fffffff00aec7af4: mov x3, x4
fffffff00aec7af8: mov x4, x8
fffffff00aec7afc: b 0xfffffff00aec7b00                   ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xc88
fffffff00aec7b00: pacibsp
fffffff00aec7b04: sub sp, sp, #0xa0
fffffff00aec7b08: stp x26, x25, [sp, #80]
fffffff00aec7b0c: stp x24, x23, [sp, #96]
fffffff00aec7b10: stp x22, x21, [sp, #112]
fffffff00aec7b14: stp x20, x19, [sp, #128]
fffffff00aec7b18: stp x29, x30, [sp, #144]
fffffff00aec7b1c: add x29, sp, #0x90
fffffff00aec7b20: adrp x8, 0xfffffff00b300000            ; page @0xfffffff00b300000
fffffff00aec7b24: add x8, x8, #0x0                       ; ADDR @0xfffffff00b300000
fffffff00aec7b28: ldr x8, [x8]                           ; MEM @0xfffffff00b300000 = 0x0
fffffff00aec7b2c: str x8, [sp, #72]
fffffff00aec7b30: str x0, [sp, #24]
fffffff00aec7b34: str wzr, [sp, #12]
fffffff00aec7b38: cbz x0, 0xfffffff00aec7dac             ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xf34
fffffff00aec7b3c: mov x21, x4
fffffff00aec7b40: mov x19, x3
fffffff00aec7b44: mov x20, x2
fffffff00aec7b48: mov x23, x1
fffffff00aec7b4c: strb wzr, [sp, #64]
fffffff00aec7b50: movi v0.2d, #0x0
fffffff00aec7b54: stp q0, q0, [sp, #32]
fffffff00aec7b58: cbz x1, 0xfffffff00aec7ba4             ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xd2c
fffffff00aec7b5c: str x0, [sp, #16]
fffffff00aec7b60: add x0, sp, #0x10
fffffff00aec7b64: mov x1, x23
fffffff00aec7b68: bl 0xfffffff00aec7e24                  ; __ZN15IORegistryEntry11dealiasPathEPPKcPK15IORegistryPlane
fffffff00aec7b6c: cbz x0, 0xfffffff00aec7c3c             ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xdc4
fffffff00aec7b70: cbz x19, 0xfffffff00aec7b7c            ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xd04
fffffff00aec7b74: ldr w8, [x19]
fffffff00aec7b78: str w8, [sp, #12]
fffffff00aec7b7c: add x3, sp, #0xc
fffffff00aec7b80: mov x1, x23
fffffff00aec7b84: mov x2, x20
fffffff00aec7b88: mov x4, x21
fffffff00aec7b8c: bl 0xfffffff00aec7b00                  ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xc88
fffffff00aec7b90: mov x22, x0
fffffff00aec7b94: cbz x0, 0xfffffff00aec7c44             ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xdcc
fffffff00aec7b98: ldr x8, [sp, #16]
fffffff00aec7b9c: str x8, [sp, #24]
fffffff00aec7ba0: b 0xfffffff00aec7c48                   ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xdd0
fffffff00aec7ba4: mov x22, x0
fffffff00aec7ba8: mov w1, #0x3a
fffffff00aec7bac: bl 0xfffffff00a913b88                  ; kext_receipt+0x380
fffffff00aec7bb0: cbz x0, 0xfffffff00aec7dac             ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xf34
fffffff00aec7bb4: sub x8, x0, x22
fffffff00aec7bb8: cmp x8, #0x1f
fffffff00aec7bbc: b.gt 0xfffffff00aec7c34                ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xdbc
fffffff00aec7bc0: add x2, x8, #0x1
fffffff00aec7bc4: cmp x2, #0x22
fffffff00aec7bc8: b.cs 0xfffffff00aec7e20                ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xfa8
fffffff00aec7bcc: mov x24, x0
fffffff00aec7bd0: add x0, sp, #0x20
fffffff00aec7bd4: mov x1, x22
fffffff00aec7bd8: bl 0xfffffff00a913fe8                  ; kext_receipt+0x7e0
fffffff00aec7bdc: adrp x22, 0xfffffff00b366000           ; page @0xfffffff00b366000
fffffff00aec7be0: add x22, x22, #0x6d8                   ; ADDR @0xfffffff00b3666d8
fffffff00aec7be4: mov x0, x22
fffffff00aec7be8: bl 0xfffffff00a7e7eb8                  ; vfs_addtrigger+0xa24
fffffff00aec7bec: adrp x8, 0xfffffff00b3a7000            ; page @0xfffffff00b3a7000
fffffff00aec7bf0: ldr x0, [x8, #512]                     ; MEM @0xfffffff00b3a7200 = 0x0
fffffff00aec7bf4: mov x17, x0
fffffff00aec7bf8: ldr x16, [x0]
fffffff00aec7bfc: movk x17, #0xcda1, lsl #48
fffffff00aec7c00: autda x16, x17
fffffff00aec7c04: add x8, x16, #0x138
fffffff00aec7c08: ldr x9, [x16, #312]
fffffff00aec7c0c: add x1, sp, #0x20
fffffff00aec7c10: mov x17, x8
fffffff00aec7c14: movk x17, #0x2e3b, lsl #48
fffffff00aec7c18: blraa x9, x17
fffffff00aec7c1c: mov x23, x0
fffffff00aec7c20: mov x0, x22
fffffff00aec7c24: bl 0xfffffff00a7e8a68                  ; lck_rw_done
fffffff00aec7c28: add x0, x24, #0x1
fffffff00aec7c2c: str x0, [sp, #24]
fffffff00aec7c30: cbnz x23, 0xfffffff00aec7b5c           ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xce4
fffffff00aec7c34: mov x0, #0x0
fffffff00aec7c38: b 0xfffffff00aec7dac                   ; __Z16IODTFindSlotNameP15IORegistryEntryj+0xf34
fffffff00aec7c3c: mov x22, #0x0
