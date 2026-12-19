fffffff0096af000: sub sp, sp, #0x20
fffffff0096af004: stp x29, x30, [sp, #16]
fffffff0096af008: add x29, sp, #0x10
fffffff0096af00c: adrp x8, 0xfffffff0077b7000            ; page @0xfffffff0077b7000
fffffff0096af010: add x8, x8, #0xe53                     ; STR "_handleDCSErrors" @0xfffffff0077b7e53
fffffff0096af014: mov w9, #0x51a
fffffff0096af018: bl 0xfffffff0096a7630                  ; AppleH16PlatformErrorHandler::AppleH16PlatformErrorHandler+0x60
fffffff0096af01c: bti c
fffffff0096af020: pacibsp
fffffff0096af024: sub sp, sp, #0x30
fffffff0096af028: stp x29, x30, [sp, #32]
fffffff0096af02c: add x29, sp, #0x20
fffffff0096af030: mov w8, #0x91b
fffffff0096af034: bl 0xfffffff0096a764c                  ; AppleH16PlatformErrorHandler::AppleH16PlatformErrorHandler+0x7c
fffffff0096af038: bti c
fffffff0096af03c: pacibsp
fffffff0096af040: sub sp, sp, #0x30
fffffff0096af044: stp x29, x30, [sp, #32]
fffffff0096af048: add x29, sp, #0x20
fffffff0096af04c: mov w8, #0x92c
fffffff0096af050: bl 0xfffffff0096a764c                  ; AppleH16PlatformErrorHandler::AppleH16PlatformErrorHandler+0x7c
fffffff0096af054: bti c
fffffff0096af058: pacibsp
fffffff0096af05c: sub sp, sp, #0x40
fffffff0096af060: stp x29, x30, [sp, #48]
fffffff0096af064: add x29, sp, #0x30
fffffff0096af068: ldr x16, [x0]
fffffff0096af06c: autda x16, x1
fffffff0096af070: ldr x8, [x16, #160]!
fffffff0096af074: movk x16, #0xbb9b, lsl #48
fffffff0096af078: blraa x8, x16
fffffff0096af07c: mov w8, #0x2ca
fffffff0096af080: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af084: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af088: stp x9, x8, [sp, #32]
fffffff0096af08c: mov w9, #0x10
fffffff0096af090: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af094: add x10, x10, #0x10e                   ; STR "start" @0xfffffff0077b910e
fffffff0096af098: stp x0, x9, [sp, #16]
fffffff0096af09c: stp x10, x8, [sp]
fffffff0096af0a0: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af0a4: add x0, x0, #0x845                     ; STR ""%s:%d: " "AppleH16MemCacheController::start:pram length %d expected %d" @%s:%d" @0xfffffff0077b9845
fffffff0096af0a8: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af0ac: bti c
fffffff0096af0b0: pacibsp
fffffff0096af0b4: sub sp, sp, #0x30
fffffff0096af0b8: stp x29, x30, [sp, #32]
fffffff0096af0bc: add x29, sp, #0x20
fffffff0096af0c0: mov w8, #0x2c2
fffffff0096af0c4: mov x0, x30
fffffff0096af0c8: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af0cc: mov x30, x0
fffffff0096af0d0: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af0d4: add x0, x0, #0x802                     ; STR ""%s:%d: " "AppleH16MemCacheController::start:no pram range" @%s:%d" @0xfffffff0077b9802
fffffff0096af0d8: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af0dc: bti c
fffffff0096af0e0: pacibsp
fffffff0096af0e4: sub sp, sp, #0x30
fffffff0096af0e8: stp x29, x30, [sp, #32]
fffffff0096af0ec: add x29, sp, #0x20
fffffff0096af0f0: mov w8, #0x2bb
fffffff0096af0f4: mov x0, x30
fffffff0096af0f8: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af0fc: mov x30, x0
fffffff0096af100: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af104: add x0, x0, #0x7b7                     ; STR ""%s:%d: " "AppleT8110MemCacheController::start:no pram service" @%s:%d" @0xfffffff0077b97b7
fffffff0096af108: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af10c: bti c
fffffff0096af110: pacibsp
fffffff0096af114: sub sp, sp, #0x40
fffffff0096af118: stp x29, x30, [sp, #48]
fffffff0096af11c: add x29, sp, #0x30
fffffff0096af120: mov w8, #0x2f0
fffffff0096af124: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af128: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af12c: stp x9, x8, [sp, #24]
fffffff0096af130: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af134: add x10, x10, #0xa07                   ; STR "tempData->getLength() == sizeof(plane2dsidGrp)" @0xfffffff0077b9a07
fffffff0096af138: adrp x11, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af13c: add x11, x11, #0x9cb                   ; STR "virtual bool AppleH16MemCacheController::start(IOService *)" @0xfffffff0077b99cb
fffffff0096af140: bl 0xfffffff0096ade5c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0xe4
fffffff0096af144: bti c
fffffff0096af148: pacibsp
fffffff0096af14c: sub sp, sp, #0x30
fffffff0096af150: stp x29, x30, [sp, #32]
fffffff0096af154: add x29, sp, #0x20
fffffff0096af158: mov w8, #0x2af
fffffff0096af15c: mov x0, x30
fffffff0096af160: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af164: mov x30, x0
fffffff0096af168: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af16c: add x0, x0, #0x757                     ; STR ""%s:%d: " "AppleH16MemCacheController::start:failed to find config-data in DT mode" @%s:%d" @0xfffffff0077b9757
fffffff0096af170: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af174: bti c
fffffff0096af178: pacibsp
fffffff0096af17c: sub sp, sp, #0x30
fffffff0096af180: stp x29, x30, [sp, #32]
fffffff0096af184: add x29, sp, #0x20
fffffff0096af188: mov w8, #0x297
fffffff0096af18c: mov x0, x30
fffffff0096af190: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af194: mov x30, x0
fffffff0096af198: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af19c: add x0, x0, #0x633                     ; STR ""%s:%d: " "Cache Policy Manager is missing\n" @%s:%d" @0xfffffff0077b9633
fffffff0096af1a0: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af1a4: bti c
fffffff0096af1a8: pacibsp
fffffff0096af1ac: sub sp, sp, #0x30
fffffff0096af1b0: stp x29, x30, [sp, #32]
fffffff0096af1b4: add x29, sp, #0x20
fffffff0096af1b8: ldr w8, [x0]                           ; MEM @0xfffffff0077b9633 = 0x203a64253a732522
fffffff0096af1bc: mov w9, #0x27c
fffffff0096af1c0: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af1c4: add x10, x10, #0x2c3                   ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af1c8: stp x10, x9, [sp, #8]
fffffff0096af1cc: str x8, [sp]
fffffff0096af1d0: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af1d4: add x0, x0, #0x59c                     ; STR ""Failed to allocate memory for DRAM config. Channel count: %d\n" @%s:%d" @0xfffffff0077b959c
fffffff0096af1d8: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af1dc: bti c
fffffff0096af1e0: pacibsp
fffffff0096af1e4: sub sp, sp, #0x30
fffffff0096af1e8: stp x29, x30, [sp, #32]
fffffff0096af1ec: add x29, sp, #0x20
fffffff0096af1f0: mov w8, #0x267
fffffff0096af1f4: mov x0, x30
fffffff0096af1f8: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af1fc: mov x30, x0
fffffff0096af200: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af204: add x0, x0, #0x4f1                     ; STR ""%s:%d: " "Failed to get PMGR SOC CLUSTER register map" @%s:%d" @0xfffffff0077b94f1
fffffff0096af208: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af20c: bti c
fffffff0096af210: pacibsp
fffffff0096af214: sub sp, sp, #0x30
fffffff0096af218: stp x29, x30, [sp, #32]
fffffff0096af21c: add x29, sp, #0x20
fffffff0096af220: mov w8, #0x25a
fffffff0096af224: mov x0, x30
fffffff0096af228: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af22c: mov x30, x0
fffffff0096af230: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af234: add x0, x0, #0x33d                     ; STR ""%s:%d: " "AppleH16MemCacheController::start: failed to get AMCC PLANE register map" @%s:%d" @0xfffffff0077b933d
fffffff0096af238: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af23c: bti c
fffffff0096af240: pacibsp
fffffff0096af244: sub sp, sp, #0x30
fffffff0096af248: stp x29, x30, [sp, #32]
fffffff0096af24c: add x29, sp, #0x20
fffffff0096af250: mov w8, #0x24f
fffffff0096af254: mov x0, x30
fffffff0096af258: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af25c: mov x30, x0
fffffff0096af260: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af264: add x0, x0, #0x3e7                     ; STR ""%s:%d: " "AppleH16MemCacheController::start:failed to get DCS register map" @%s:%d" @0xfffffff0077b93e7
fffffff0096af268: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af26c: bti c
fffffff0096af270: pacibsp
fffffff0096af274: sub sp, sp, #0x30
fffffff0096af278: stp x29, x30, [sp, #32]
fffffff0096af27c: add x29, sp, #0x20
fffffff0096af280: mov w8, #0x243
fffffff0096af284: mov x0, x30
fffffff0096af288: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af28c: mov x30, x0
fffffff0096af290: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af294: add x0, x0, #0x33d                     ; STR ""%s:%d: " "AppleH16MemCacheController::start: failed to get AMCC PLANE register map" @%s:%d" @0xfffffff0077b933d
fffffff0096af298: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af29c: bti c
fffffff0096af2a0: pacibsp
fffffff0096af2a4: sub sp, sp, #0x30
fffffff0096af2a8: stp x29, x30, [sp, #32]
fffffff0096af2ac: add x29, sp, #0x20
fffffff0096af2b0: mov w8, #0x237
fffffff0096af2b4: mov x0, x30
fffffff0096af2b8: bl 0xfffffff0096addf8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x80
fffffff0096af2bc: mov x30, x0
fffffff0096af2c0: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af2c4: add x0, x0, #0x264                     ; STR ""%s:%d: " "AppleH16MemCacheController::start:failed to get AMCC Non Plane register map" @%s:%d" @0xfffffff0077b9264
fffffff0096af2c8: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af2cc: bti c
fffffff0096af2d0: pacibsp
fffffff0096af2d4: sub sp, sp, #0x30
fffffff0096af2d8: stp x29, x30, [sp, #32]
fffffff0096af2dc: add x29, sp, #0x20
fffffff0096af2e0: ldr w8, [x0, #4]                       ; MEM @0xfffffff0077b9268 = 0x41222022203a6425
fffffff0096af2e4: mov w9, #0x74b
fffffff0096af2e8: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af2ec: add x10, x10, #0x2c3                   ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af2f0: stp x10, x9, [sp, #8]
fffffff0096af2f4: str x8, [sp]
fffffff0096af2f8: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af2fc: add x0, x0, #0xa83                     ; STR ""Unknown amcx type %d\n" @%s:%d" @0xfffffff0077baa83
fffffff0096af300: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af304: bti c
fffffff0096af308: pacibsp
fffffff0096af30c: sub sp, sp, #0x40
fffffff0096af310: stp x29, x30, [sp, #48]
fffffff0096af314: add x29, sp, #0x30
fffffff0096af318: mov w8, #0x721
fffffff0096af31c: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af320: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af324: stp x9, x8, [sp, #24]
fffffff0096af328: adrp x10, 0xfffffff0077ba000           ; page @0xfffffff0077ba000
fffffff0096af32c: add x10, x10, #0xa1e                   ; STR "_mccReporterAMCPerfCountersBytes && _mccReporterAMCPerfCountersCounts && _mccReporterAMCDsidGrpStats" @0xfffffff0077baa1e
fffffff0096af330: adrp x11, 0xfffffff0077ba000           ; page @0xfffffff0077ba000
fffffff0096af334: add x11, x11, #0x9e6                   ; STR "void AppleH16MemCacheController::_mccInitPerfCounters()" @0xfffffff0077ba9e6
fffffff0096af338: bl 0xfffffff0096ade5c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0xe4
fffffff0096af33c: bti c
fffffff0096af340: pacibsp
fffffff0096af344: sub sp, sp, #0x30
fffffff0096af348: stp x29, x30, [sp, #32]
fffffff0096af34c: add x29, sp, #0x20
fffffff0096af350: mov w8, #0x394
fffffff0096af354: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af358: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af35c: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af360: add x10, x10, #0xabe                   ; STR "callPlatformFunction" @0xfffffff0077b9abe
fffffff0096af364: stp x9, x8, [sp, #16]
fffffff0096af368: stp x10, x8, [sp]
fffffff0096af36c: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af370: add x0, x0, #0xb62                     ; STR ""%s:%d: " "AmccMui.AmccMui.MuiSsbCtrl.muissbidletmrval is 0 at AWAKE exit" @%s:%d" @0xfffffff0077b9b62
fffffff0096af374: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af378: bti c
fffffff0096af37c: pacibsp
fffffff0096af380: sub sp, sp, #0x50
fffffff0096af384: stp x20, x19, [sp, #48]
fffffff0096af388: stp x29, x30, [sp, #64]
fffffff0096af38c: add x29, sp, #0x40
fffffff0096af390: bl 0xfffffff0096ade7c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x104
fffffff0096af394: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af398: add x8, x8, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af39c: mov w9, #0x472
fffffff0096af3a0: stp x8, x9, [sp, #32]
fffffff0096af3a4: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af3a8: add x8, x8, #0xef0                     ; STR "_mccDummyAllocSramBuf" @0xfffffff0077b9ef0
fffffff0096af3ac: stp x19, x0, [sp, #16]
fffffff0096af3b0: stp x8, x9, [sp]
fffffff0096af3b4: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af3b8: add x0, x0, #0xf06                     ; STR ""%s:%d: " "SRAM buffer allocation failed. Status:0x%x Error:0x%x\n" @%s:%d" @0xfffffff0077b9f06
fffffff0096af3bc: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af3c0: bti c
fffffff0096af3c4: pacibsp
fffffff0096af3c8: sub sp, sp, #0x50
fffffff0096af3cc: stp x20, x19, [sp, #48]
fffffff0096af3d0: stp x29, x30, [sp, #64]
fffffff0096af3d4: add x29, sp, #0x40
fffffff0096af3d8: bl 0xfffffff0096ade7c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x104
fffffff0096af3dc: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af3e0: add x8, x8, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af3e4: mov w9, #0x4a4
fffffff0096af3e8: stp x8, x9, [sp, #32]
fffffff0096af3ec: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af3f0: add x8, x8, #0xf9e                     ; STR "_mccDummyDeAllocSramBuf" @0xfffffff0077b9f9e
fffffff0096af3f4: stp x19, x0, [sp, #16]
fffffff0096af3f8: stp x8, x9, [sp]
fffffff0096af3fc: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af400: add x0, x0, #0xfb6                     ; STR ""%s:%d: " "SRAM buffer de-allocation failed. Status:0x%x Error:0x%x\n" @%s:%d" @0xfffffff0077b9fb6
fffffff0096af404: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af408: bti c
fffffff0096af40c: pacibsp
fffffff0096af410: sub sp, sp, #0x40
fffffff0096af414: stp x29, x30, [sp, #48]
fffffff0096af418: add x29, sp, #0x30
fffffff0096af41c: mov w8, #0x422
fffffff0096af420: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af424: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af428: mov w10, #0xc
fffffff0096af42c: adrp x11, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af430: add x11, x11, #0xdf9                   ; STR "mccEnableCacheMode" @0xfffffff0077b9df9
fffffff0096af434: stp x9, x8, [sp, #24]
fffffff0096af438: stp x8, x10, [sp, #8]
fffffff0096af43c: str x11, [sp]
fffffff0096af440: adrp x0, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af444: add x0, x0, #0xe32                     ; STR ""%s:%d: " "way_count greater than %d\n" @%s:%d" @0xfffffff0077b9e32
fffffff0096af448: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af44c: bti c
fffffff0096af450: pacibsp
fffffff0096af454: sub sp, sp, #0x30
fffffff0096af458: stp x29, x30, [sp, #32]
fffffff0096af45c: add x29, sp, #0x20
fffffff0096af460: mov w8, #0x4ef
fffffff0096af464: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af468: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af46c: adrp x10, 0xfffffff0077ba000           ; page @0xfffffff0077ba000
fffffff0096af470: add x10, x10, #0x12e                   ; STR "_mccSelectDynamicCacheMode_block_invoke" @0xfffffff0077ba12e
fffffff0096af474: stp x9, x8, [sp, #16]
fffffff0096af478: stp x10, x8, [sp]
fffffff0096af47c: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af480: add x0, x0, #0x247                     ; STR ""%s:%d: " "AppleH16MemCacheController::_mccSelectDynamicCacheMode: way_count greater than kT8110MCC_MAX_WAY_ON_CNT\n" @%s:%d" @0xfffffff0077ba247
fffffff0096af484: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af488: bti c
fffffff0096af48c: pacibsp
fffffff0096af490: sub sp, sp, #0x20
fffffff0096af494: stp x29, x30, [sp, #16]
fffffff0096af498: add x29, sp, #0x10
fffffff0096af49c: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af4a0: add x8, x8, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af4a4: mov w9, #0x58d
fffffff0096af4a8: stp x8, x9, [sp]
fffffff0096af4ac: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af4b0: add x0, x0, #0x5a1                     ; STR ""Missing config engine script to disable DRAM access" @%s:%d" @0xfffffff0077ba5a1
fffffff0096af4b4: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af4b8: bti c
fffffff0096af4bc: pacibsp
fffffff0096af4c0: sub sp, sp, #0x30
fffffff0096af4c4: stp x29, x30, [sp, #32]
fffffff0096af4c8: add x29, sp, #0x20
fffffff0096af4cc: mov w8, #0x5b9
fffffff0096af4d0: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af4d4: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af4d8: adrp x10, 0xfffffff0077ba000           ; page @0xfffffff0077ba000
fffffff0096af4dc: add x10, x10, #0x643                   ; STR "reg_val == readback_val" @0xfffffff0077ba643
fffffff0096af4e0: bl 0xfffffff0096ade3c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0xc4
fffffff0096af4e4: bti c
fffffff0096af4e8: pacibsp
fffffff0096af4ec: sub sp, sp, #0x20
fffffff0096af4f0: stp x29, x30, [sp, #16]
fffffff0096af4f4: add x29, sp, #0x10
fffffff0096af4f8: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af4fc: add x8, x8, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af500: mov w9, #0x5af
fffffff0096af504: stp x8, x9, [sp]
fffffff0096af508: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af50c: add x0, x0, #0x61c                     ; STR ""Invalid op in setMuiSsbCtrl()" @%s:%d" @0xfffffff0077ba61c
fffffff0096af510: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af514: bti c
fffffff0096af518: pacibsp
fffffff0096af51c: sub sp, sp, #0x20
fffffff0096af520: stp x29, x30, [sp, #16]
fffffff0096af524: add x29, sp, #0x10
fffffff0096af528: adrp x8, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af52c: add x8, x8, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af530: mov w9, #0x5e8
fffffff0096af534: stp x8, x9, [sp]
fffffff0096af538: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af53c: add x0, x0, #0x706                     ; STR ""Invalid WA phase" @%s:%d" @0xfffffff0077ba706
fffffff0096af540: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af544: bti c
fffffff0096af548: pacibsp
fffffff0096af54c: sub sp, sp, #0x30
fffffff0096af550: stp x29, x30, [sp, #32]
fffffff0096af554: add x29, sp, #0x20
fffffff0096af558: ldr w8, [x0]                           ; MEM @0xfffffff0077ba706 = 0x64696c61766e4922
fffffff0096af55c: mov w9, #0x6f1
fffffff0096af560: bl 0xfffffff0096ade14                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x9c
fffffff0096af564: bti c
fffffff0096af568: pacibsp
fffffff0096af56c: sub sp, sp, #0x30
fffffff0096af570: stp x29, x30, [sp, #32]
fffffff0096af574: add x29, sp, #0x20
fffffff0096af578: ldr w8, [x0]                           ; MEM @0xfffffff0077ba706 = 0x64696c61766e4922
fffffff0096af57c: mov w9, #0x6ce
fffffff0096af580: bl 0xfffffff0096ade14                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x9c
fffffff0096af584: bti c
fffffff0096af588: pacibsp
fffffff0096af58c: sub sp, sp, #0x30
fffffff0096af590: stp x29, x30, [sp, #32]
fffffff0096af594: add x29, sp, #0x20
fffffff0096af598: ldr x8, [x0, #120]                     ; MEM @0xfffffff0077ba77e = 0x6f72616b726f5764
fffffff0096af59c: mov w9, #0x8dd
fffffff0096af5a0: adrp x10, 0xfffffff0077b9000           ; page @0xfffffff0077b9000
fffffff0096af5a4: add x10, x10, #0x2c3                   ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af5a8: stp x10, x9, [sp, #8]
fffffff0096af5ac: str x8, [sp]
fffffff0096af5b0: adrp x0, 0xfffffff0077ba000            ; page @0xfffffff0077ba000
fffffff0096af5b4: add x0, x0, #0xd55                     ; STR ""Failed to clear DCS perf counter '%s' clear bit\n" @%s:%d" @0xfffffff0077bad55
fffffff0096af5b8: bl 0xfffffff0096af9d8                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1c60
fffffff0096af5bc: bti c
fffffff0096af5c0: pacibsp
fffffff0096af5c4: sub sp, sp, #0x30
fffffff0096af5c8: stp x29, x30, [sp, #32]
fffffff0096af5cc: add x29, sp, #0x20
fffffff0096af5d0: mov w8, #0x9e8
fffffff0096af5d4: adrp x9, 0xfffffff0077b9000            ; page @0xfffffff0077b9000
fffffff0096af5d8: add x9, x9, #0x2c3                     ; STR "AppleH16MemCacheController.cpp" @0xfffffff0077b92c3
fffffff0096af5dc: adrp x10, 0xfffffff0077bb000           ; page @0xfffffff0077bb000
fffffff0096af5e0: add x10, x10, #0x13e                   ; STR "dsConfigEntry->quotaGroup < AMCC_DSID_QUOTA_GRP_CNT_COUNT" @0xfffffff0077bb13e
fffffff0096af5e4: bl 0xfffffff0096ade3c                  ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0xc4
fffffff0096af5e8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af5ec: add x17, x17, #0x1e0                   ; ADDR @0xfffffff00809c1e0
fffffff0096af5f0: ldr x16, [x17]                         ; MEM @0xfffffff00809c1e0 = 0x8011000003ebc444
fffffff0096af5f4: braa x16, x17
fffffff0096af5f8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af5fc: add x17, x17, #0x1e8                   ; ADDR @0xfffffff00809c1e8
fffffff0096af600: ldr x16, [x17]                         ; MEM @0xfffffff00809c1e8 = 0x8011000003ebc45c
fffffff0096af604: braa x16, x17
fffffff0096af608: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af60c: add x17, x17, #0x1f0                   ; ADDR @0xfffffff00809c1f0
fffffff0096af610: ldr x16, [x17]                         ; MEM @0xfffffff00809c1f0 = 0x8011000003ebc20c
fffffff0096af614: braa x16, x17
fffffff0096af618: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af61c: add x17, x17, #0x1f8                   ; ADDR @0xfffffff00809c1f8
fffffff0096af620: ldr x16, [x17]                         ; MEM @0xfffffff00809c1f8 = 0x8011000003ebcf48
fffffff0096af624: braa x16, x17
fffffff0096af628: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af62c: add x17, x17, #0x200                   ; ADDR @0xfffffff00809c200
fffffff0096af630: ldr x16, [x17]                         ; MEM @0xfffffff00809c200 = 0x8011000003ebcf58
fffffff0096af634: braa x16, x17
fffffff0096af638: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af63c: add x17, x17, #0x208                   ; ADDR @0xfffffff00809c208
fffffff0096af640: ldr x16, [x17]                         ; MEM @0xfffffff00809c208 = 0x801100000394a2e8
fffffff0096af644: braa x16, x17
fffffff0096af648: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af64c: add x17, x17, #0x210                   ; ADDR @0xfffffff00809c210
fffffff0096af650: ldr x16, [x17]                         ; MEM @0xfffffff00809c210 = 0x801100000394a370
fffffff0096af654: braa x16, x17
fffffff0096af658: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af65c: add x17, x17, #0x218                   ; ADDR @0xfffffff00809c218
fffffff0096af660: ldr x16, [x17]                         ; MEM @0xfffffff00809c218 = 0x8011000003f984c8
fffffff0096af664: braa x16, x17
fffffff0096af668: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af66c: add x17, x17, #0x220                   ; ADDR @0xfffffff00809c220
fffffff0096af670: ldr x16, [x17]                         ; MEM @0xfffffff00809c220 = 0x8011000003e521f4
fffffff0096af674: braa x16, x17
fffffff0096af678: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af67c: add x17, x17, #0x228                   ; ADDR @0xfffffff00809c228
fffffff0096af680: ldr x16, [x17]                         ; MEM @0xfffffff00809c228 = 0x8011000003e52190
fffffff0096af684: braa x16, x17
fffffff0096af688: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af68c: add x17, x17, #0x230                   ; ADDR @0xfffffff00809c230
fffffff0096af690: ldr x16, [x17]                         ; MEM @0xfffffff00809c230 = 0x801100000394f5a4
fffffff0096af694: braa x16, x17
fffffff0096af698: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af69c: add x17, x17, #0x238                   ; ADDR @0xfffffff00809c238
fffffff0096af6a0: ldr x16, [x17]                         ; MEM @0xfffffff00809c238 = 0x8011000003fce0d8
fffffff0096af6a4: braa x16, x17
fffffff0096af6a8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6ac: add x17, x17, #0x240                   ; ADDR @0xfffffff00809c240
fffffff0096af6b0: ldr x16, [x17]                         ; MEM @0xfffffff00809c240 = 0x80110000014ad2cc
fffffff0096af6b4: braa x16, x17
fffffff0096af6b8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6bc: add x17, x17, #0x248                   ; ADDR @0xfffffff00809c248
fffffff0096af6c0: ldr x16, [x17]                         ; MEM @0xfffffff00809c248 = 0x80110000014ad33c
fffffff0096af6c4: braa x16, x17
fffffff0096af6c8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6cc: add x17, x17, #0x250                   ; ADDR @0xfffffff00809c250
fffffff0096af6d0: ldr x16, [x17]                         ; MEM @0xfffffff00809c250 = 0x8011000003f71c88
fffffff0096af6d4: braa x16, x17
fffffff0096af6d8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6dc: add x17, x17, #0x258                   ; ADDR @0xfffffff00809c258
fffffff0096af6e0: ldr x16, [x17]                         ; MEM @0xfffffff00809c258 = 0x8011000003f71b58
fffffff0096af6e4: braa x16, x17
fffffff0096af6e8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6ec: add x17, x17, #0x260                   ; ADDR @0xfffffff00809c260
fffffff0096af6f0: ldr x16, [x17]                         ; MEM @0xfffffff00809c260 = 0x8011000003f717e4
fffffff0096af6f4: braa x16, x17
fffffff0096af6f8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af6fc: add x17, x17, #0x268                   ; ADDR @0xfffffff00809c268
fffffff0096af700: ldr x16, [x17]                         ; MEM @0xfffffff00809c268 = 0x8011000003f718c4
fffffff0096af704: braa x16, x17
fffffff0096af708: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af70c: add x17, x17, #0x270                   ; ADDR @0xfffffff00809c270
fffffff0096af710: ldr x16, [x17]                         ; MEM @0xfffffff00809c270 = 0x8011000003f71594
fffffff0096af714: braa x16, x17
fffffff0096af718: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af71c: add x17, x17, #0x278                   ; ADDR @0xfffffff00809c278
fffffff0096af720: ldr x16, [x17]                         ; MEM @0xfffffff00809c278 = 0x8011000003f166c8
fffffff0096af724: braa x16, x17
fffffff0096af728: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af72c: add x17, x17, #0x280                   ; ADDR @0xfffffff00809c280
fffffff0096af730: ldr x16, [x17]                         ; MEM @0xfffffff00809c280 = 0x8011000003f36068
fffffff0096af734: braa x16, x17
fffffff0096af738: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af73c: add x17, x17, #0x288                   ; ADDR @0xfffffff00809c288
fffffff0096af740: ldr x16, [x17]                         ; MEM @0xfffffff00809c288 = 0x8011000003e4eb4c
fffffff0096af744: braa x16, x17
fffffff0096af748: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af74c: add x17, x17, #0x290                   ; ADDR @0xfffffff00809c290
fffffff0096af750: ldr x16, [x17]                         ; MEM @0xfffffff00809c290 = 0x8011000003e4f6d4
fffffff0096af754: braa x16, x17
fffffff0096af758: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af75c: add x17, x17, #0x298                   ; ADDR @0xfffffff00809c298
fffffff0096af760: ldr x16, [x17]                         ; MEM @0xfffffff00809c298 = 0x80110000014dac08
fffffff0096af764: braa x16, x17
fffffff0096af768: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af76c: add x17, x17, #0x2a0                   ; ADDR @0xfffffff00809c2a0
fffffff0096af770: ldr x16, [x17]                         ; MEM @0xfffffff00809c2a0 = 0x80110000014daf0c
fffffff0096af774: braa x16, x17
fffffff0096af778: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af77c: add x17, x17, #0x2a8                   ; ADDR @0xfffffff00809c2a8
fffffff0096af780: ldr x16, [x17]                         ; MEM @0xfffffff00809c2a8 = 0x8011000003f19b30
fffffff0096af784: braa x16, x17
fffffff0096af788: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af78c: add x17, x17, #0x2b0                   ; ADDR @0xfffffff00809c2b0
fffffff0096af790: ldr x16, [x17]                         ; MEM @0xfffffff00809c2b0 = 0x8011000003f77bf4
fffffff0096af794: braa x16, x17
fffffff0096af798: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af79c: add x17, x17, #0x2b8                   ; ADDR @0xfffffff00809c2b8
fffffff0096af7a0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2b8 = 0x8011000003ec3b00
fffffff0096af7a4: braa x16, x17
fffffff0096af7a8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7ac: add x17, x17, #0x2c0                   ; ADDR @0xfffffff00809c2c0
fffffff0096af7b0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2c0 = 0x8011000003e4ecf4
fffffff0096af7b4: braa x16, x17
fffffff0096af7b8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7bc: add x17, x17, #0x2c8                   ; ADDR @0xfffffff00809c2c8
fffffff0096af7c0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2c8 = 0x80110000014a6cac
fffffff0096af7c4: braa x16, x17
fffffff0096af7c8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7cc: add x17, x17, #0x2d0                   ; ADDR @0xfffffff00809c2d0
fffffff0096af7d0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2d0 = 0x80110000014a6b64
fffffff0096af7d4: braa x16, x17
fffffff0096af7d8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7dc: add x17, x17, #0x2d8                   ; ADDR @0xfffffff00809c2d8
fffffff0096af7e0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2d8 = 0x80110000014a68f0
fffffff0096af7e4: braa x16, x17
fffffff0096af7e8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7ec: add x17, x17, #0x2e0                   ; ADDR @0xfffffff00809c2e0
fffffff0096af7f0: ldr x16, [x17]                         ; MEM @0xfffffff00809c2e0 = 0x80110000014a6960
fffffff0096af7f4: braa x16, x17
fffffff0096af7f8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af7fc: add x17, x17, #0x2e8                   ; ADDR @0xfffffff00809c2e8
fffffff0096af800: ldr x16, [x17]                         ; MEM @0xfffffff00809c2e8 = 0x8011000003f72f5c
fffffff0096af804: braa x16, x17
fffffff0096af808: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af80c: add x17, x17, #0x2f0                   ; ADDR @0xfffffff00809c2f0
fffffff0096af810: ldr x16, [x17]                         ; MEM @0xfffffff00809c2f0 = 0x8011000003f731f8
fffffff0096af814: braa x16, x17
fffffff0096af818: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af81c: add x17, x17, #0x2f8                   ; ADDR @0xfffffff00809c2f8
fffffff0096af820: ldr x16, [x17]                         ; MEM @0xfffffff00809c2f8 = 0x8011000003f73010
fffffff0096af824: braa x16, x17
fffffff0096af828: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af82c: add x17, x17, #0x300                   ; ADDR @0xfffffff00809c300
fffffff0096af830: ldr x16, [x17]                         ; MEM @0xfffffff00809c300 = 0x8011000001a8b310
fffffff0096af834: braa x16, x17
fffffff0096af838: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af83c: add x17, x17, #0x308                   ; ADDR @0xfffffff00809c308
fffffff0096af840: ldr x16, [x17]                         ; MEM @0xfffffff00809c308 = 0x8011000001a8b2fc
fffffff0096af844: braa x16, x17
fffffff0096af848: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af84c: add x17, x17, #0x310                   ; ADDR @0xfffffff00809c310
fffffff0096af850: ldr x16, [x17]                         ; MEM @0xfffffff00809c310 = 0x80110000014cbe9c
fffffff0096af854: braa x16, x17
fffffff0096af858: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af85c: add x17, x17, #0x318                   ; ADDR @0xfffffff00809c318
fffffff0096af860: ldr x16, [x17]                         ; MEM @0xfffffff00809c318 = 0x80110000014cbfa8
fffffff0096af864: braa x16, x17
fffffff0096af868: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af86c: add x17, x17, #0x320                   ; ADDR @0xfffffff00809c320
fffffff0096af870: ldr x16, [x17]                         ; MEM @0xfffffff00809c320 = 0x80110000014c883c
fffffff0096af874: braa x16, x17
fffffff0096af878: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af87c: add x17, x17, #0x328                   ; ADDR @0xfffffff00809c328
fffffff0096af880: ldr x16, [x17]                         ; MEM @0xfffffff00809c328 = 0x80110000014c778c
fffffff0096af884: braa x16, x17
fffffff0096af888: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af88c: add x17, x17, #0x330                   ; ADDR @0xfffffff00809c330
fffffff0096af890: ldr x16, [x17]                         ; MEM @0xfffffff00809c330 = 0x80110000014c77c4
fffffff0096af894: braa x16, x17
fffffff0096af898: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af89c: add x17, x17, #0x338                   ; ADDR @0xfffffff00809c338
fffffff0096af8a0: ldr x16, [x17]                         ; MEM @0xfffffff00809c338 = 0x8011000003f1d218
fffffff0096af8a4: braa x16, x17
fffffff0096af8a8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8ac: add x17, x17, #0x340                   ; ADDR @0xfffffff00809c340
fffffff0096af8b0: ldr x16, [x17]                         ; MEM @0xfffffff00809c340 = 0x8011000003e8aa08
fffffff0096af8b4: braa x16, x17
fffffff0096af8b8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8bc: add x17, x17, #0x348                   ; ADDR @0xfffffff00809c348
fffffff0096af8c0: ldr x16, [x17]                         ; MEM @0xfffffff00809c348 = 0x8011000003eecdac
fffffff0096af8c4: braa x16, x17
fffffff0096af8c8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8cc: add x17, x17, #0x350                   ; ADDR @0xfffffff00809c350
fffffff0096af8d0: ldr x16, [x17]                         ; MEM @0xfffffff00809c350 = 0x8011000003ee90bc
fffffff0096af8d4: braa x16, x17
fffffff0096af8d8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8dc: add x17, x17, #0x358                   ; ADDR @0xfffffff00809c358
fffffff0096af8e0: ldr x16, [x17]                         ; MEM @0xfffffff00809c358 = 0x8011000003eeca08
fffffff0096af8e4: braa x16, x17
fffffff0096af8e8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8ec: add x17, x17, #0x360                   ; ADDR @0xfffffff00809c360
fffffff0096af8f0: ldr x16, [x17]                         ; MEM @0xfffffff00809c360 = 0x8011000003eec79c
fffffff0096af8f4: braa x16, x17
fffffff0096af8f8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af8fc: add x17, x17, #0x368                   ; ADDR @0xfffffff00809c368
fffffff0096af900: ldr x16, [x17]                         ; MEM @0xfffffff00809c368 = 0x8011000003eec5c0
fffffff0096af904: braa x16, x17
fffffff0096af908: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af90c: add x17, x17, #0x370                   ; ADDR @0xfffffff00809c370
fffffff0096af910: ldr x16, [x17]                         ; MEM @0xfffffff00809c370 = 0x8011000003ee6408
fffffff0096af914: braa x16, x17
fffffff0096af918: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af91c: add x17, x17, #0x378                   ; ADDR @0xfffffff00809c378
fffffff0096af920: ldr x16, [x17]                         ; MEM @0xfffffff00809c378 = 0x8011000003ee6460
fffffff0096af924: braa x16, x17
fffffff0096af928: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af92c: add x17, x17, #0x380                   ; STR "d" @0xfffffff00809c380
fffffff0096af930: ldr x16, [x17]                         ; MEM @0xfffffff00809c380 = 0x8011000003e50064
fffffff0096af934: braa x16, x17
fffffff0096af938: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af93c: add x17, x17, #0x388                   ; ADDR @0xfffffff00809c388
fffffff0096af940: ldr x16, [x17]                         ; MEM @0xfffffff00809c388 = 0x80110000040055dc
fffffff0096af944: braa x16, x17
fffffff0096af948: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af94c: add x17, x17, #0x390                   ; ADDR @0xfffffff00809c390
fffffff0096af950: ldr x16, [x17]                         ; MEM @0xfffffff00809c390 = 0x8011000003e98f60
fffffff0096af954: braa x16, x17
fffffff0096af958: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af95c: add x17, x17, #0x398                   ; ADDR @0xfffffff00809c398
fffffff0096af960: ldr x16, [x17]                         ; MEM @0xfffffff00809c398 = 0x801100000401ecc0
fffffff0096af964: braa x16, x17
fffffff0096af968: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af96c: add x17, x17, #0x3a0                   ; ADDR @0xfffffff00809c3a0
fffffff0096af970: ldr x16, [x17]                         ; MEM @0xfffffff00809c3a0 = 0x801100000381be8c
fffffff0096af974: braa x16, x17
fffffff0096af978: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af97c: add x17, x17, #0x3a8                   ; ADDR @0xfffffff00809c3a8
fffffff0096af980: ldr x16, [x17]                         ; MEM @0xfffffff00809c3a8 = 0x80110000037dcfc4
fffffff0096af984: braa x16, x17
fffffff0096af988: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af98c: add x17, x17, #0x3b0                   ; ADDR @0xfffffff00809c3b0
fffffff0096af990: ldr x16, [x17]                         ; MEM @0xfffffff00809c3b0 = 0x8011000003c989e4
fffffff0096af994: braa x16, x17
fffffff0096af998: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af99c: add x17, x17, #0x3b8                   ; ADDR @0xfffffff00809c3b8
fffffff0096af9a0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3b8 = 0x8011000003fd088c
fffffff0096af9a4: braa x16, x17
fffffff0096af9a8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9ac: add x17, x17, #0x3c0                   ; ADDR @0xfffffff00809c3c0
fffffff0096af9b0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3c0 = 0x8011000003976250
fffffff0096af9b4: braa x16, x17
fffffff0096af9b8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9bc: add x17, x17, #0x3c8                   ; ADDR @0xfffffff00809c3c8
fffffff0096af9c0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3c8 = 0x801100000401eb10
fffffff0096af9c4: braa x16, x17
fffffff0096af9c8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9cc: add x17, x17, #0x3d0                   ; ADDR @0xfffffff00809c3d0
fffffff0096af9d0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3d0 = 0x801100000394e9a4
fffffff0096af9d4: braa x16, x17
fffffff0096af9d8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9dc: add x17, x17, #0x3d8                   ; STR "`a" @0xfffffff00809c3d8
fffffff0096af9e0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3d8 = 0x8011000004006160
fffffff0096af9e4: braa x16, x17
fffffff0096af9e8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9ec: add x17, x17, #0x3e0                   ; ADDR @0xfffffff00809c3e0
fffffff0096af9f0: ldr x16, [x17]                         ; MEM @0xfffffff00809c3e0 = 0x801100000393eb84
fffffff0096af9f4: braa x16, x17
fffffff0096af9f8: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096af9fc: add x17, x17, #0x3e8                   ; ADDR @0xfffffff00809c3e8
fffffff0096afa00: ldr x16, [x17]                         ; MEM @0xfffffff00809c3e8 = 0x8011000003d2788c
fffffff0096afa04: braa x16, x17
fffffff0096afa08: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096afa0c: add x17, x17, #0x3f0                   ; ADDR @0xfffffff00809c3f0
fffffff0096afa10: ldr x16, [x17]                         ; MEM @0xfffffff00809c3f0 = 0x801100000402c51c
fffffff0096afa14: braa x16, x17
fffffff0096afa18: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096afa1c: add x17, x17, #0x3f8                   ; ADDR @0xfffffff00809c3f8
fffffff0096afa20: ldr x16, [x17]                         ; MEM @0xfffffff00809c3f8 = 0x801100000378d530
fffffff0096afa24: braa x16, x17
fffffff0096afa28: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096afa2c: add x17, x17, #0x400                   ; ADDR @0xfffffff00809c400
fffffff0096afa30: ldr x16, [x17]                         ; MEM @0xfffffff00809c400 = 0x801100000378d5b0
fffffff0096afa34: braa x16, x17
fffffff0096afa38: adrp x17, 0xfffffff00809c000           ; page @0xfffffff00809c000
fffffff0096afa3c: add x17, x17, #0x408                   ; ADDR @0xfffffff00809c408
fffffff0096afa40: ldr x16, [x17]                         ; MEM @0xfffffff00809c408 = 0x8011000003d00868
fffffff0096afa44: braa x16, x17
fffffff0096afa50: bti c
fffffff0096afa54: mov w8, #0x3f800000
fffffff0096afa58: str w8, [x0, #12]                      ; MEM @0xfffffff0077bad61
fffffff0096afa5c: mov w8, #0x42180000
fffffff0096afa60: str w8, [x0]                           ; MEM @0xfffffff0077bad55
fffffff0096afa64: mov w0, #0x1
fffffff0096afa68: ret
fffffff0096afa6c: bti c
fffffff0096afa70: adrp x8, 0xfffffff0077c0000            ; page @0xfffffff0077c0000
fffffff0096afa74: ldr q0, [x8, #752]                     ; MEM @0xfffffff0077c02f0 = 0x42180000
fffffff0096afa78: str q0, [x0]
fffffff0096afa7c: str x1, [x0, #24]
fffffff0096afa80: ret
fffffff0096afa84: bti c
fffffff0096afa88: pacibsp
fffffff0096afa8c: stp x20, x19, [sp, #-32]!
fffffff0096afa90: stp x29, x30, [sp, #16]
fffffff0096afa94: add x29, sp, #0x10
fffffff0096afa98: mov x19, x0
fffffff0096afa9c: str x1, [x0, #24]
fffffff0096afaa0: ldrb w9, [x2, #380]
fffffff0096afaa4: tst w9, #0x1
fffffff0096afaa8: mov w8, #0x42180000
fffffff0096afaac: fmov s0, w8
fffffff0096afab0: fmov s1, #5.000000000000000000e-01
fffffff0096afab4: fcsel s3, s1, s0, ne
fffffff0096afab8: ldr x10, [x2]
fffffff0096afabc: adrp x8, 0xfffffff00b476000            ; page @0xfffffff00b476000
fffffff0096afac0: add x8, x8, #0x4e8                     ; ADDR @0xfffffff00b4764e8
fffffff0096afac4: ldr s4, [x8, #1340]                    ; MEM @0xfffffff00b476a24 = 0x0
fffffff0096afac8: ucvtf s0, x10
fffffff0096afacc: adrp x10, 0xfffffff0077c0000           ; page @0xfffffff0077c0000
fffffff0096afad0: ldr s2, [x10, #768]                    ; MEM @0xfffffff0077c0300 = 0x3727c5ac
fffffff0096afad4: fcmp s4, s2
fffffff0096afad8: b.mi 0xfffffff0096afaf8                ; AppleMemCacheFlushFunction::AppleMemCacheFlushFunction+0x1d80
fffffff0096afadc: fadd s4, s4, s0
fffffff0096afae0: fdiv s4, s0, s4
fffffff0096afae4: fmov s5, #1.000000000000000000e+00
fffffff0096afae8: fsub s5, s5, s4
fffffff0096afaec: ldr s6, [x19]
fffffff0096afaf0: fmul s5, s5, s6
fffffff0096afaf4: fmadd s3, s4, s3, s5
fffffff0096afaf8: fcmp s3, s1
fffffff0096afafc: cset w10, gt
