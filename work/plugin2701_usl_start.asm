
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd62e980 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg>:
2bd62e980:     	hint	#27
2bd62e984:     	stp	x28, x27, [sp, #-96]!
2bd62e988:     	stp	x26, x25, [sp, #16]
2bd62e98c:     	stp	x24, x23, [sp, #32]
2bd62e990:     	stp	x22, x21, [sp, #48]
2bd62e994:     	stp	x20, x19, [sp, #64]
2bd62e998:     	stp	x29, x30, [sp, #80]
2bd62e99c:     	add	x29, sp, #80
2bd62e9a0:     	mov	w9, #12144
2bd62e9a4:     	movk	w9, #1, lsl #16
2bd62e9a8:     	adrp	x17, #301568000
2bd62e9ac:     	add	x17, x17, #1936
2bd62e9b0:     	ldr	x16, [x17]
2bd62e9b4:     	<unknown>
2bd62e9b8:     	sub	sp, sp, #18, lsl #12
2bd62e9bc:     	sub	sp, sp, #3952
2bd62e9c0:     	stp	x7, x2, [sp, #208]
2bd62e9c4:     	str	x6, [sp, #224]
2bd62e9c8:     	mov	x27, x5
2bd62e9cc:     	mov	x20, x4
2bd62e9d0:     	mov	x24, x3
2bd62e9d4:     	mov	x28, x1
2bd62e9d8:     	mov	x19, x0
2bd62e9dc:     	ldr	x8, [x29, #24]
2bd62e9e0:     	str	x8, [sp, #192]
2bd62e9e4:     	ldr	x8, [x29, #16]
2bd62e9e8:     	str	x8, [sp, #200]
2bd62e9ec:     	adrp	x8, #178933760
2bd62e9f0:     	ldr	x8, [x8, #3984]
2bd62e9f4:     	ldr	x8, [x8]
2bd62e9f8:     	stur	x8, [x29, #-104]
2bd62e9fc:     	mov	w8, #-1
2bd62ea00:     	str	w8, [sp, #588]
2bd62ea04:     	add	x26, sp, #832
2bd62ea08:     	add	x0, sp, #832
2bd62ea0c:     	mov	w1, #11288
2bd62ea10:     	movk	w1, #1, lsl #16
2bd62ea14:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd62ea18:     	movi.2d	v0, #0000000000000000
2bd62ea1c:     	stp	q0, q0, [sp, #544]
2bd62ea20:     	stp	q0, q0, [sp, #512]
2bd62ea24:     	stp	q0, q0, [sp, #480]
2bd62ea28:     	stp	q0, q0, [sp, #448]
2bd62ea2c:     	stp	q0, q0, [sp, #416]
2bd62ea30:     	stp	q0, q0, [sp, #384]
2bd62ea34:     	stp	q0, q0, [sp, #352]
2bd62ea38:     	stp	q0, q0, [sp, #320]
2bd62ea3c:     	stp	q0, q0, [sp, #288]
2bd62ea40:     	stp	q0, q0, [sp, #256]
2bd62ea44:     	str	q0, [sp, #240]
2bd62ea48:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd62ea4c:     	mov	x25, x0
2bd62ea50:     	mov	w0, #40
2bd62ea54:     	mov	w1, #7
2bd62ea58:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62ea5c:     	str	x28, [sp, #232]
2bd62ea60:     	cbz	w0, 0x2bd62eb94 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x214>
2bd62ea64:     	mov	w0, #40
2bd62ea68:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62ea6c:     	mov	x23, x0
2bd62ea70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ea74:     	mov	x22, x0
2bd62ea78:     	mov	w0, #7
2bd62ea7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ea80:     	cbz	w23, 0x2bd62eb44 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1c4>
2bd62ea84:     	mov	x23, x20
2bd62ea88:     	mov	x21, x19
2bd62ea8c:     	mov	x19, x24
2bd62ea90:     	ldp	x24, x26, [sp, #192]
2bd62ea94:     	stp	x26, x24, [sp, #96]
2bd62ea98:     	str	x25, [sp, #184]
2bd62ea9c:     	mov	x8, x28
2bd62eaa0:     	ldp	x28, x25, [sp, #208]
2bd62eaa4:     	mov	x20, x27
2bd62eaa8:     	ldr	x27, [sp, #224]
2bd62eaac:     	stp	x27, x28, [sp, #80]
2bd62eab0:     	stp	x23, x20, [sp, #64]
2bd62eab4:     	stp	x25, x19, [sp, #48]
2bd62eab8:     	stp	x21, x8, [sp, #32]
2bd62eabc:     	adrp	x8, #1744896
2bd62eac0:     	add	x8, x8, #2450
2bd62eac4:     	stp	x0, x8, [sp, #16]
2bd62eac8:     	mov	w8, #40
2bd62eacc:     	adrp	x0, #1744896
2bd62ead0:     	add	x0, x0, #2393
2bd62ead4:     	stp	x22, x8, [sp]
2bd62ead8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62eadc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62eae0:     	mov	x22, x0
2bd62eae4:     	mov	w0, #7
2bd62eae8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62eaec:     	stp	x26, x24, [sp, #96]
2bd62eaf0:     	mov	x24, x19
2bd62eaf4:     	mov	x19, x21
2bd62eaf8:     	add	x26, sp, #832
2bd62eafc:     	stp	x27, x28, [sp, #80]
2bd62eb00:     	mov	x27, x20
2bd62eb04:     	stp	x23, x20, [sp, #64]
2bd62eb08:     	mov	x20, x23
2bd62eb0c:     	stp	x25, x24, [sp, #48]
2bd62eb10:     	ldr	x25, [sp, #184]
2bd62eb14:     	ldr	x8, [sp, #232]
2bd62eb18:     	stp	x21, x8, [sp, #32]
2bd62eb1c:     	adrp	x8, #1744896
2bd62eb20:     	add	x8, x8, #2450
2bd62eb24:     	stp	x0, x8, [sp, #16]
2bd62eb28:     	adrp	x1, #1744896
2bd62eb2c:     	add	x1, x1, #2468
2bd62eb30:     	mov	w8, #40
2bd62eb34:     	stp	x22, x8, [sp]
2bd62eb38:     	mov	w0, #3
2bd62eb3c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62eb40:     	b	0x2bd62eb90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x210>
2bd62eb44:     	ldp	x9, x8, [sp, #192]
2bd62eb48:     	stp	x8, x9, [sp, #96]
2bd62eb4c:     	ldr	x9, [sp, #208]
2bd62eb50:     	ldr	x8, [sp, #224]
2bd62eb54:     	stp	x8, x9, [sp, #80]
2bd62eb58:     	mov	x8, x27
2bd62eb5c:     	stp	x20, x8, [sp, #64]
2bd62eb60:     	ldr	x8, [sp, #216]
2bd62eb64:     	stp	x8, x24, [sp, #48]
2bd62eb68:     	stp	x19, x28, [sp, #32]
2bd62eb6c:     	adrp	x8, #1744896
2bd62eb70:     	add	x8, x8, #2450
2bd62eb74:     	stp	x0, x8, [sp, #16]
2bd62eb78:     	mov	w8, #40
2bd62eb7c:     	adrp	x1, #1744896
2bd62eb80:     	add	x1, x1, #2468
2bd62eb84:     	stp	x22, x8, [sp]
2bd62eb88:     	mov	w0, #3
2bd62eb8c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62eb90:     	ldr	x28, [sp, #232]
2bd62eb94:     	cbz	x19, 0x2bd62ec88 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x308>
2bd62eb98:     	cbz	x28, 0x2bd62ec88 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x308>
2bd62eb9c:     	ldr	x1, [x28]
2bd62eba0:     	cbz	x1, 0x2bd62ed44 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x3c4>
2bd62eba4:     	ldr	x8, [x28, #8]
2bd62eba8:     	cbz	x8, 0x2bd62ed44 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x3c4>
2bd62ebac:     	ldr	x8, [x28, #16]
2bd62ebb0:     	cbz	x8, 0x2bd62ed44 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x3c4>
2bd62ebb4:     	ldr	w8, [x1, #88]
2bd62ebb8:     	cmp	w8, #3
2bd62ebbc:     	b.eq	0x2bd62efb4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x634>
2bd62ebc0:     	cmp	w8, #2
2bd62ebc4:     	b.eq	0x2bd62ee9c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x51c>
2bd62ebc8:     	cmp	w8, #1
2bd62ebcc:     	b.ne	0x2bd62f05c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x6dc>
2bd62ebd0:     	ldr	x8, [x28, #3864]
2bd62ebd4:     	cbnz	x8, 0x2bd62efbc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x63c>
2bd62ebd8:     	mov	w0, #40
2bd62ebdc:     	mov	w1, #4
2bd62ebe0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62ebe4:     	cbz	w0, 0x2bd62f1d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x858>
2bd62ebe8:     	mov	w0, #40
2bd62ebec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62ebf0:     	mov	x23, x0
2bd62ebf4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ebf8:     	mov	x22, x0
2bd62ebfc:     	mov	w0, #4
2bd62ec00:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ec04:     	cbz	w23, 0x2bd62fa10 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1090>
2bd62ec08:     	adrp	x21, #1744896
2bd62ec0c:     	add	x21, x21, #1698
2bd62ec10:     	mov	w23, #736
2bd62ec14:     	stp	x23, x21, [sp, #32]
2bd62ec18:     	mov	x28, x20
2bd62ec1c:     	mov	x20, x19
2bd62ec20:     	mov	x19, x24
2bd62ec24:     	adrp	x24, #1744896
2bd62ec28:     	add	x24, x24, #2450
2bd62ec2c:     	stp	x0, x24, [sp, #16]
2bd62ec30:     	mov	x25, x27
2bd62ec34:     	mov	w27, #40
2bd62ec38:     	stp	x22, x27, [sp]
2bd62ec3c:     	adrp	x0, #1744896
2bd62ec40:     	add	x0, x0, #1609
2bd62ec44:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62ec48:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ec4c:     	mov	x22, x0
2bd62ec50:     	mov	w0, #4
2bd62ec54:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ec58:     	stp	x23, x21, [sp, #32]
2bd62ec5c:     	stp	x0, x24, [sp, #16]
2bd62ec60:     	mov	x24, x19
2bd62ec64:     	mov	x19, x20
2bd62ec68:     	mov	x20, x28
2bd62ec6c:     	stp	x22, x27, [sp]
2bd62ec70:     	mov	x27, x25
2bd62ec74:     	adrp	x1, #1744896
2bd62ec78:     	add	x1, x1, #1738
2bd62ec7c:     	mov	w0, #3
2bd62ec80:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ec84:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62ec88:     	mov	w0, #40
2bd62ec8c:     	mov	w1, #4
2bd62ec90:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62ec94:     	cbz	w0, 0x2bd62f1d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x858>
2bd62ec98:     	mov	w0, #40
2bd62ec9c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62eca0:     	mov	x23, x0
2bd62eca4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62eca8:     	mov	x22, x0
2bd62ecac:     	mov	w0, #4
2bd62ecb0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ecb4:     	cbz	w23, 0x2bd62ee18 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x498>
2bd62ecb8:     	stp	x19, x28, [sp, #48]
2bd62ecbc:     	mov	x21, x28
2bd62ecc0:     	adrp	x26, #1744896
2bd62ecc4:     	add	x26, x26, #1441
2bd62ecc8:     	mov	w23, #723
2bd62eccc:     	stp	x23, x26, [sp, #32]
2bd62ecd0:     	mov	x28, x20
2bd62ecd4:     	mov	x20, x19
2bd62ecd8:     	mov	x19, x24
2bd62ecdc:     	adrp	x24, #1744896
2bd62ece0:     	add	x24, x24, #2450
2bd62ece4:     	stp	x0, x24, [sp, #16]
2bd62ece8:     	mov	x25, x27
2bd62ecec:     	mov	w27, #40
2bd62ecf0:     	adrp	x0, #1544192
2bd62ecf4:     	add	x0, x0, #1065
2bd62ecf8:     	stp	x22, x27, [sp]
2bd62ecfc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62ed00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ed04:     	mov	x22, x0
2bd62ed08:     	mov	w0, #4
2bd62ed0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ed10:     	stp	x20, x21, [sp, #48]
2bd62ed14:     	stp	x23, x26, [sp, #32]
2bd62ed18:     	stp	x0, x24, [sp, #16]
2bd62ed1c:     	mov	x24, x19
2bd62ed20:     	mov	x19, x20
2bd62ed24:     	mov	x20, x28
2bd62ed28:     	adrp	x1, #1544192
2bd62ed2c:     	add	x1, x1, #1173
2bd62ed30:     	stp	x22, x27, [sp]
2bd62ed34:     	mov	x27, x25
2bd62ed38:     	mov	w0, #3
2bd62ed3c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ed40:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62ed44:     	mov	w0, #40
2bd62ed48:     	mov	w1, #4
2bd62ed4c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62ed50:     	cbz	w0, 0x2bd62f1d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x858>
2bd62ed54:     	mov	w0, #40
2bd62ed58:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62ed5c:     	mov	x23, x0
2bd62ed60:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ed64:     	mov	x22, x0
2bd62ed68:     	mov	w0, #4
2bd62ed6c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ed70:     	ldp	x8, x9, [x28]
2bd62ed74:     	ldr	x10, [x28, #16]
2bd62ed78:     	cbz	w23, 0x2bd62ee54 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x4d4>
2bd62ed7c:     	mov	x21, x28
2bd62ed80:     	stp	x9, x10, [sp, #56]
2bd62ed84:     	adrp	x26, #1744896
2bd62ed88:     	add	x26, x26, #1483
2bd62ed8c:     	mov	w23, #728
2bd62ed90:     	stp	x26, x8, [sp, #40]
2bd62ed94:     	mov	x28, x20
2bd62ed98:     	mov	x20, x19
2bd62ed9c:     	mov	x19, x24
2bd62eda0:     	adrp	x24, #1744896
2bd62eda4:     	add	x24, x24, #2450
2bd62eda8:     	stp	x24, x23, [sp, #24]
2bd62edac:     	str	x0, [sp, #16]
2bd62edb0:     	mov	x25, x27
2bd62edb4:     	mov	w27, #40
2bd62edb8:     	adrp	x0, #1740800
2bd62edbc:     	add	x0, x0, #1221
2bd62edc0:     	stp	x22, x27, [sp]
2bd62edc4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62edc8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62edcc:     	mov	x22, x0
2bd62edd0:     	mov	w0, #4
2bd62edd4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62edd8:     	ldr	q0, [x21]
2bd62eddc:     	ldr	x8, [x21, #16]
2bd62ede0:     	str	x8, [sp, #64]
2bd62ede4:     	str	q0, [sp, #48]
2bd62ede8:     	stp	x23, x26, [sp, #32]
2bd62edec:     	stp	x0, x24, [sp, #16]
2bd62edf0:     	mov	x24, x19
2bd62edf4:     	mov	x19, x20
2bd62edf8:     	mov	x20, x28
2bd62edfc:     	adrp	x1, #1740800
2bd62ee00:     	add	x1, x1, #1275
2bd62ee04:     	stp	x22, x27, [sp]
2bd62ee08:     	mov	x27, x25
2bd62ee0c:     	mov	w0, #3
2bd62ee10:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ee14:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62ee18:     	stp	x19, x28, [sp, #48]
2bd62ee1c:     	adrp	x8, #1744896
2bd62ee20:     	add	x8, x8, #1441
2bd62ee24:     	mov	w9, #723
2bd62ee28:     	stp	x9, x8, [sp, #32]
2bd62ee2c:     	adrp	x8, #1744896
2bd62ee30:     	add	x8, x8, #2450
2bd62ee34:     	stp	x0, x8, [sp, #16]
2bd62ee38:     	mov	w8, #40
2bd62ee3c:     	adrp	x1, #1544192
2bd62ee40:     	add	x1, x1, #1173
2bd62ee44:     	stp	x22, x8, [sp]
2bd62ee48:     	mov	w0, #3
2bd62ee4c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ee50:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62ee54:     	stp	x9, x10, [sp, #56]
2bd62ee58:     	str	x8, [sp, #48]
2bd62ee5c:     	adrp	x8, #1744896
2bd62ee60:     	add	x8, x8, #1483
2bd62ee64:     	mov	w9, #728
2bd62ee68:     	stp	x9, x8, [sp, #32]
2bd62ee6c:     	adrp	x8, #1744896
2bd62ee70:     	add	x8, x8, #2450
2bd62ee74:     	stp	x0, x8, [sp, #16]
2bd62ee78:     	mov	w8, #40
2bd62ee7c:     	adrp	x1, #1740800
2bd62ee80:     	add	x1, x1, #1275
2bd62ee84:     	stp	x22, x8, [sp]
2bd62ee88:     	mov	w0, #3
2bd62ee8c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ee90:     	mov	w22, #-1001
2bd62ee94:     	ldr	x28, [sp, #232]
2bd62ee98:     	b	0x2bd62f1dc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x85c>
2bd62ee9c:     	ldr	x8, [x28, #3872]
2bd62eea0:     	cbz	x8, 0x2bd62eec4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x544>
2bd62eea4:     	ldr	x8, [x28, #3880]
2bd62eea8:     	cbz	x8, 0x2bd62eec4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x544>
2bd62eeac:     	ldr	x8, [x28, #3896]
2bd62eeb0:     	cbz	x8, 0x2bd62eec4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x544>
2bd62eeb4:     	ldr	x8, [x28, #3912]
2bd62eeb8:     	cbz	x8, 0x2bd62eec4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x544>
2bd62eebc:     	ldr	x8, [x28, #3920]
2bd62eec0:     	cbnz	x8, 0x2bd62efbc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x63c>
2bd62eec4:     	mov	w0, #40
2bd62eec8:     	mov	w1, #4
2bd62eecc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62eed0:     	cbz	w0, 0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62eed4:     	mov	w0, #40
2bd62eed8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62eedc:     	mov	x23, x0
2bd62eee0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62eee4:     	mov	x22, x0
2bd62eee8:     	mov	w0, #4
2bd62eeec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62eef0:     	ldr	x8, [x28, #3872]
2bd62eef4:     	ldr	x9, [x28, #3880]
2bd62eef8:     	ldr	x10, [x28, #3896]
2bd62eefc:     	ldr	x11, [x28, #3912]
2bd62ef00:     	ldr	x12, [x28, #3920]
2bd62ef04:     	cbz	w23, 0x2bd62f7e8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xe68>
2bd62ef08:     	mov	x21, x28
2bd62ef0c:     	stp	x11, x12, [sp, #72]
2bd62ef10:     	stp	x9, x10, [sp, #56]
2bd62ef14:     	adrp	x26, #1744896
2bd62ef18:     	add	x26, x26, #1886
2bd62ef1c:     	mov	w23, #749
2bd62ef20:     	stp	x26, x8, [sp, #40]
2bd62ef24:     	mov	x28, x20
2bd62ef28:     	mov	x20, x19
2bd62ef2c:     	mov	x19, x24
2bd62ef30:     	adrp	x24, #1744896
2bd62ef34:     	add	x24, x24, #2450
2bd62ef38:     	stp	x24, x23, [sp, #24]
2bd62ef3c:     	str	x0, [sp, #16]
2bd62ef40:     	mov	x25, x27
2bd62ef44:     	mov	w27, #40
2bd62ef48:     	adrp	x0, #1744896
2bd62ef4c:     	add	x0, x0, #1826
2bd62ef50:     	stp	x22, x27, [sp]
2bd62ef54:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62ef58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62ef5c:     	mov	x22, x0
2bd62ef60:     	mov	w0, #4
2bd62ef64:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62ef68:     	ldr	q0, [x21, #3872]
2bd62ef6c:     	ldr	x8, [x21, #3896]
2bd62ef70:     	ldr	x9, [x21, #3912]
2bd62ef74:     	ldr	x10, [x21, #3920]
2bd62ef78:     	stp	x9, x10, [sp, #72]
2bd62ef7c:     	str	x8, [sp, #64]
2bd62ef80:     	str	q0, [sp, #48]
2bd62ef84:     	stp	x23, x26, [sp, #32]
2bd62ef88:     	stp	x0, x24, [sp, #16]
2bd62ef8c:     	mov	x24, x19
2bd62ef90:     	mov	x19, x20
2bd62ef94:     	mov	x20, x28
2bd62ef98:     	adrp	x1, #1744896
2bd62ef9c:     	add	x1, x1, #2088
2bd62efa0:     	stp	x22, x27, [sp]
2bd62efa4:     	mov	x27, x25
2bd62efa8:     	mov	w0, #3
2bd62efac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62efb0:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62efb4:     	ldr	x8, [x28, #3928]
2bd62efb8:     	cbz	x8, 0x2bd62f128 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x7a8>
2bd62efbc:     	add	x21, x19, #18, lsl #12
2bd62efc0:     	ldr	x8, [sp, #224]
2bd62efc4:     	str	x8, [x21, #2664]
2bd62efc8:     	add	x0, x19, #384
2bd62efcc:     	str	x0, [sp, #168]
2bd62efd0:     	mov	w2, #1472
2bd62efd4:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62efd8:     	mov	w8, #5664
2bd62efdc:     	add	x22, x19, x8
2bd62efe0:     	ldr	x1, [x28, #8]
2bd62efe4:     	mov	x0, x22
2bd62efe8:     	mov	w2, #276
2bd62efec:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62eff0:     	mov	w8, #5940
2bd62eff4:     	add	x0, x19, x8
2bd62eff8:     	ldr	x1, [x28, #16]
2bd62effc:     	str	x0, [sp, #160]
2bd62f000:     	mov	w2, #708
2bd62f004:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f008:     	ldr	x8, [x28]
2bd62f00c:     	ldr	w8, [x8, #88]
2bd62f010:     	cmp	w8, #3
2bd62f014:     	str	x21, [sp, #176]
2bd62f018:     	b.eq	0x2bd62f43c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xabc>
2bd62f01c:     	cmp	w8, #2
2bd62f020:     	b.eq	0x2bd62f370 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x9f0>
2bd62f024:     	cmp	w8, #1
2bd62f028:     	b.ne	0x2bd62f648 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xcc8>
2bd62f02c:     	mov	w8, #6648
2bd62f030:     	add	x8, x19, x8
2bd62f034:     	ldr	x9, [x28, #3864]
2bd62f038:     	ldp	q0, q1, [x9]
2bd62f03c:     	ldp	q2, q3, [x9, #32]
2bd62f040:     	stp	q2, q3, [x8, #32]
2bd62f044:     	stp	q0, q1, [x8]
2bd62f048:     	ldp	q0, q1, [x9, #64]
2bd62f04c:     	ldp	q2, q3, [x9, #96]
2bd62f050:     	stp	q2, q3, [x8, #96]
2bd62f054:     	stp	q0, q1, [x8, #64]
2bd62f058:     	b	0x2bd62f458 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xad8>
2bd62f05c:     	mov	w0, #40
2bd62f060:     	mov	w1, #4
2bd62f064:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f068:     	cbz	w0, 0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f06c:     	mov	w0, #40
2bd62f070:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f074:     	mov	x23, x0
2bd62f078:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f07c:     	mov	x22, x0
2bd62f080:     	mov	w0, #4
2bd62f084:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f088:     	ldr	x8, [x28]
2bd62f08c:     	ldr	w8, [x8, #88]
2bd62f090:     	cbz	w23, 0x2bd62f7ac <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xe2c>
2bd62f094:     	mov	x21, x28
2bd62f098:     	adrp	x26, #1458176
2bd62f09c:     	add	x26, x26, #1566
2bd62f0a0:     	mov	w23, #763
2bd62f0a4:     	stp	x26, x8, [sp, #40]
2bd62f0a8:     	mov	x28, x20
2bd62f0ac:     	mov	x20, x19
2bd62f0b0:     	mov	x19, x24
2bd62f0b4:     	adrp	x24, #1740800
2bd62f0b8:     	add	x24, x24, #2450
2bd62f0bc:     	stp	x24, x23, [sp, #24]
2bd62f0c0:     	str	x0, [sp, #16]
2bd62f0c4:     	mov	x25, x27
2bd62f0c8:     	mov	w27, #40
2bd62f0cc:     	adrp	x0, #1740800
2bd62f0d0:     	add	x0, x0, #2187
2bd62f0d4:     	stp	x22, x27, [sp]
2bd62f0d8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f0dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f0e0:     	mov	x22, x0
2bd62f0e4:     	mov	w0, #4
2bd62f0e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f0ec:     	ldr	x8, [x21]
2bd62f0f0:     	ldr	w8, [x8, #88]
2bd62f0f4:     	stp	x26, x8, [sp, #40]
2bd62f0f8:     	stp	x24, x23, [sp, #24]
2bd62f0fc:     	mov	x24, x19
2bd62f100:     	mov	x19, x20
2bd62f104:     	mov	x20, x28
2bd62f108:     	stp	x27, x0, [sp, #8]
2bd62f10c:     	adrp	x1, #1740800
2bd62f110:     	add	x1, x1, #2236
2bd62f114:     	mov	x27, x25
2bd62f118:     	str	x22, [sp]
2bd62f11c:     	mov	w0, #3
2bd62f120:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f124:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f128:     	mov	w0, #40
2bd62f12c:     	mov	w1, #4
2bd62f130:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f134:     	cbz	w0, 0x2bd62f1d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x858>
2bd62f138:     	mov	w0, #40
2bd62f13c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f140:     	mov	x23, x0
2bd62f144:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f148:     	mov	x22, x0
2bd62f14c:     	mov	w0, #4
2bd62f150:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f154:     	cbz	w23, 0x2bd62f9d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1058>
2bd62f158:     	adrp	x21, #1740800
2bd62f15c:     	add	x21, x21, #2147
2bd62f160:     	mov	w23, #757
2bd62f164:     	stp	x23, x21, [sp, #32]
2bd62f168:     	mov	x28, x20
2bd62f16c:     	mov	x20, x19
2bd62f170:     	mov	x19, x24
2bd62f174:     	adrp	x24, #1740800
2bd62f178:     	add	x24, x24, #2450
2bd62f17c:     	stp	x0, x24, [sp, #16]
2bd62f180:     	mov	x25, x27
2bd62f184:     	mov	w27, #40
2bd62f188:     	stp	x22, x27, [sp]
2bd62f18c:     	adrp	x0, #1740800
2bd62f190:     	add	x0, x0, #1609
2bd62f194:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f198:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f19c:     	mov	x22, x0
2bd62f1a0:     	mov	w0, #4
2bd62f1a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f1a8:     	stp	x23, x21, [sp, #32]
2bd62f1ac:     	stp	x0, x24, [sp, #16]
2bd62f1b0:     	mov	x24, x19
2bd62f1b4:     	mov	x19, x20
2bd62f1b8:     	mov	x20, x28
2bd62f1bc:     	stp	x22, x27, [sp]
2bd62f1c0:     	mov	x27, x25
2bd62f1c4:     	adrp	x1, #1740800
2bd62f1c8:     	add	x1, x1, #1738
2bd62f1cc:     	mov	w0, #3
2bd62f1d0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f1d4:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62f1d8:     	mov	w22, #-1001
2bd62f1dc:     	ldr	x8, [x28, #3936]
2bd62f1e0:     	str	x8, [sp, #592]
2bd62f1e4:     	add	x1, sp, #592
2bd62f1e8:     	mov	x0, x19
2bd62f1ec:     	mov	w2, #0
2bd62f1f0:     	bl	0x2bd67ec20 <__Z16AVE_USL_Drv_StopPvP23AppleAVEVA_StopSettingsb>
2bd62f1f4:     	mov	w0, #40
2bd62f1f8:     	mov	w1, #7
2bd62f1fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f200:     	cbz	w0, 0x2bd62f330 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x9b0>
2bd62f204:     	mov	w0, #40
2bd62f208:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f20c:     	mov	x23, x0
2bd62f210:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f214:     	mov	x28, x0
2bd62f218:     	mov	w0, #7
2bd62f21c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f220:     	mov	x8, x22
2bd62f224:     	cbz	w23, 0x2bd62f2dc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x95c>
2bd62f228:     	str	x8, [sp, #112]
2bd62f22c:     	ldp	x9, x8, [sp, #192]
2bd62f230:     	stp	x8, x9, [sp, #96]
2bd62f234:     	ldr	x9, [sp, #208]
2bd62f238:     	ldr	x8, [sp, #224]
2bd62f23c:     	stp	x8, x9, [sp, #80]
2bd62f240:     	mov	x8, x27
2bd62f244:     	stp	x20, x8, [sp, #64]
2bd62f248:     	ldr	x8, [sp, #216]
2bd62f24c:     	stp	x8, x24, [sp, #48]
2bd62f250:     	ldr	x8, [sp, #232]
2bd62f254:     	stp	x19, x8, [sp, #32]
2bd62f258:     	adrp	x21, #1740800
2bd62f25c:     	add	x21, x21, #2450
2bd62f260:     	stp	x0, x21, [sp, #16]
2bd62f264:     	mov	w8, #40
2bd62f268:     	adrp	x0, #1744896
2bd62f26c:     	add	x0, x0, #287
2bd62f270:     	stp	x28, x8, [sp]
2bd62f274:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f278:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f27c:     	mov	x28, x0
2bd62f280:     	mov	w0, #7
2bd62f284:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f288:     	mov	x8, x22
2bd62f28c:     	str	x8, [sp, #112]
2bd62f290:     	ldp	x9, x8, [sp, #192]
2bd62f294:     	stp	x8, x9, [sp, #96]
2bd62f298:     	ldr	x9, [sp, #208]
2bd62f29c:     	ldr	x8, [sp, #224]
2bd62f2a0:     	stp	x8, x9, [sp, #80]
2bd62f2a4:     	mov	x8, x27
2bd62f2a8:     	stp	x20, x8, [sp, #64]
2bd62f2ac:     	ldr	x8, [sp, #216]
2bd62f2b0:     	stp	x8, x24, [sp, #48]
2bd62f2b4:     	ldr	x8, [sp, #232]
2bd62f2b8:     	stp	x19, x8, [sp, #32]
2bd62f2bc:     	stp	x0, x21, [sp, #16]
2bd62f2c0:     	mov	w8, #40
2bd62f2c4:     	adrp	x1, #1744896
2bd62f2c8:     	add	x1, x1, #346
2bd62f2cc:     	stp	x28, x8, [sp]
2bd62f2d0:     	mov	w0, #3
2bd62f2d4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f2d8:     	b	0x2bd62f330 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x9b0>
2bd62f2dc:     	str	x8, [sp, #112]
2bd62f2e0:     	ldp	x9, x8, [sp, #192]
2bd62f2e4:     	stp	x8, x9, [sp, #96]
2bd62f2e8:     	ldr	x9, [sp, #208]
2bd62f2ec:     	ldr	x8, [sp, #224]
2bd62f2f0:     	stp	x8, x9, [sp, #80]
2bd62f2f4:     	mov	x8, x27
2bd62f2f8:     	stp	x20, x8, [sp, #64]
2bd62f2fc:     	ldr	x8, [sp, #216]
2bd62f300:     	stp	x8, x24, [sp, #48]
2bd62f304:     	ldr	x8, [sp, #232]
2bd62f308:     	stp	x19, x8, [sp, #32]
2bd62f30c:     	adrp	x8, #1740800
2bd62f310:     	add	x8, x8, #2450
2bd62f314:     	stp	x0, x8, [sp, #16]
2bd62f318:     	mov	w8, #40
2bd62f31c:     	adrp	x1, #1744896
2bd62f320:     	add	x1, x1, #346
2bd62f324:     	stp	x28, x8, [sp]
2bd62f328:     	mov	w0, #3
2bd62f32c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f330:     	ldur	x8, [x29, #-104]
2bd62f334:     	adrp	x9, #178929664
2bd62f338:     	ldr	x9, [x9, #3984]
2bd62f33c:     	ldr	x9, [x9]
2bd62f340:     	cmp	x9, x8
2bd62f344:     	b.ne	0x2bd630754 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1dd4>
2bd62f348:     	mov	x0, x22
2bd62f34c:     	add	sp, sp, #18, lsl #12
2bd62f350:     	add	sp, sp, #3952
2bd62f354:     	ldp	x29, x30, [sp, #80]
2bd62f358:     	ldp	x20, x19, [sp, #64]
2bd62f35c:     	ldp	x22, x21, [sp, #48]
2bd62f360:     	ldp	x24, x23, [sp, #32]
2bd62f364:     	ldp	x26, x25, [sp, #16]
2bd62f368:     	ldp	x28, x27, [sp], #96
2bd62f36c:     	<unknown>
2bd62f370:     	stp	x24, x22, [sp, #144]
2bd62f374:     	str	x25, [sp, #184]
2bd62f378:     	stp	x27, x20, [sp, #128]
2bd62f37c:     	mov	w8, #6648
2bd62f380:     	ldr	x1, [x28, #3872]
2bd62f384:     	add	x0, x19, x8
2bd62f388:     	mov	w2, #10960
2bd62f38c:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f390:     	mov	x27, #0
2bd62f394:     	add	x22, x28, #3880
2bd62f398:     	add	x23, x28, #3896
2bd62f39c:     	mov	w8, #17608
2bd62f3a0:     	add	x24, x19, x8
2bd62f3a4:     	mov	w8, #32176
2bd62f3a8:     	add	x21, x19, x8
2bd62f3ac:     	mov	w8, #1
2bd62f3b0:     	mov	w26, #8576
2bd62f3b4:     	mov	w25, #7284
2bd62f3b8:     	mov	x28, x8
2bd62f3bc:     	ldr	x1, [x22, x27, lsl #3]
2bd62f3c0:     	cbz	x1, 0x2bd62f3d4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xa54>
2bd62f3c4:     	mul	x8, x27, x25
2bd62f3c8:     	add	x0, x24, x8
2bd62f3cc:     	mov	w2, #7284
2bd62f3d0:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f3d4:     	ldr	x1, [x23, x27, lsl #3]
2bd62f3d8:     	cbz	x1, 0x2bd62f3ec <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xa6c>
2bd62f3dc:     	mul	x8, x27, x26
2bd62f3e0:     	add	x0, x21, x8
2bd62f3e4:     	mov	w2, #8576
2bd62f3e8:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f3ec:     	mov	w8, #0
2bd62f3f0:     	mov	w27, #1
2bd62f3f4:     	tbnz	w28, #0, 0x2bd62f3b8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xa38>
2bd62f3f8:     	mov	w8, #49328
2bd62f3fc:     	ldr	x28, [sp, #232]
2bd62f400:     	ldr	x1, [x28, #3912]
2bd62f404:     	add	x0, x19, x8
2bd62f408:     	mov	w2, #3016
2bd62f40c:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f410:     	mov	w8, #52344
2bd62f414:     	ldr	x1, [x28, #3920]
2bd62f418:     	add	x0, x19, x8
2bd62f41c:     	mov	w2, #24024
2bd62f420:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f424:     	ldp	x20, x24, [sp, #136]
2bd62f428:     	ldr	x27, [sp, #128]
2bd62f42c:     	ldp	x21, x25, [sp, #176]
2bd62f430:     	add	x26, sp, #832
2bd62f434:     	ldr	x22, [sp, #152]
2bd62f438:     	b	0x2bd62f458 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xad8>
2bd62f43c:     	mov	w8, #6648
2bd62f440:     	add	x8, x19, x8
2bd62f444:     	ldr	x9, [x28, #3928]
2bd62f448:     	ldp	q0, q1, [x9]
2bd62f44c:     	ldr	x9, [x9, #32]
2bd62f450:     	str	x9, [x19, #6680]
2bd62f454:     	stp	q0, q1, [x8]
2bd62f458:     	add	x23, x19, #1856
2bd62f45c:     	add	x1, x28, #56
2bd62f460:     	mov	x0, x23
2bd62f464:     	mov	w2, #3808
2bd62f468:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f46c:     	ldur	q0, [x28, #40]
2bd62f470:     	str	q0, [x21, #2688]
2bd62f474:     	ldr	w8, [x19, #8]
2bd62f478:     	cmp	w8, #1
2bd62f47c:     	str	x23, [sp, #184]
2bd62f480:     	b.ne	0x2bd62f4a0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xb20>
2bd62f484:     	ldr	x9, [x28]
2bd62f488:     	ldr	w9, [x9, #88]
2bd62f48c:     	sub	w9, w9, #1
2bd62f490:     	cmp	w9, #2
2bd62f494:     	b.hi	0x2bd62f4a0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xb20>
2bd62f498:     	ldr	w23, [x28, #68]
2bd62f49c:     	b	0x2bd62f4a4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xb24>
2bd62f4a0:     	mov	w23, #0
2bd62f4a4:     	ldr	x9, [x21, #2640]
2bd62f4a8:     	cbz	x9, 0x2bd62f5f8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xc78>
2bd62f4ac:     	str	xzr, [sp, #592]
2bd62f4b0:     	mov	x21, x19
2bd62f4b4:     	ldr	x0, [x21, #40]!
2bd62f4b8:     	add	x2, sp, #592
2bd62f4bc:     	mov	w1, #7528
2bd62f4c0:     	movk	w1, #1, lsl #16
2bd62f4c4:     	bl	0x2bd6588e4 <__ZN7AVE_DAL5AllocEiPm>
2bd62f4c8:     	ldr	x0, [x21]
2bd62f4cc:     	ldr	x1, [sp, #592]
2bd62f4d0:     	add	x2, sp, #588
2bd62f4d4:     	bl	0x2bd66498c <__ZN7AVE_DAL8Addr2IdxEmPi>
2bd62f4d8:     	ldr	x22, [sp, #592]
2bd62f4dc:     	cbz	x22, 0x2bd62f714 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xd94>
2bd62f4e0:     	add	x0, x22, #8
2bd62f4e4:     	mov	w1, #7520
2bd62f4e8:     	movk	w1, #1, lsl #16
2bd62f4ec:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd62f4f0:     	ldr	w8, [sp, #588]
2bd62f4f4:     	mov	w9, #5
2bd62f4f8:     	stp	w8, w9, [x22]
2bd62f4fc:     	ldr	w9, [x19, #60]
2bd62f500:     	str	w9, [x22, #40]
2bd62f504:     	ldr	x9, [sp, #232]
2bd62f508:     	ldr	x9, [x9, #3936]
2bd62f50c:     	mov	w10, #33376
2bd62f510:     	add	x10, x22, x10
2bd62f514:     	str	x9, [x10]
2bd62f518:     	ldr	x10, [sp, #176]
2bd62f51c:     	ldr	x9, [x10, #2664]
2bd62f520:     	cmp	x9, #0
2bd62f524:     	cset	w9, ne
2bd62f528:     	strb	w9, [x22, #16]
2bd62f52c:     	ldr	w9, [x10, #2672]
2bd62f530:     	str	w9, [x22, #20]
2bd62f534:     	movi.2d	v0, #0000000000000000
2bd62f538:     	str	xzr, [sp, #704]
2bd62f53c:     	stp	q0, q0, [sp, #672]
2bd62f540:     	stp	q0, q0, [sp, #640]
2bd62f544:     	stp	q0, q0, [sp, #608]
2bd62f548:     	str	q0, [sp, #592]
2bd62f54c:     	str	w8, [sp, #592]
2bd62f550:     	ldr	x0, [x10, #2656]
2bd62f554:     	add	x1, sp, #592
2bd62f558:     	bl	0x2bd65a35c <__ZN10Connection16writePacketBlockEP6Packet>
2bd62f55c:     	cbz	w0, 0x2bd62f82c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xeac>
2bd62f560:     	mov	w0, #3
2bd62f564:     	mov	w1, #4
2bd62f568:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f56c:     	cbz	w0, 0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62f570:     	mov	w0, #3
2bd62f574:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f578:     	mov	x28, x0
2bd62f57c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f580:     	mov	x22, x0
2bd62f584:     	mov	w0, #4
2bd62f588:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f58c:     	cbz	w28, 0x2bd62fa88 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1108>
2bd62f590:     	adrp	x21, #1638400
2bd62f594:     	add	x21, x21, #58
2bd62f598:     	mov	w8, #1001
2bd62f59c:     	stp	x8, x21, [sp, #32]
2bd62f5a0:     	adrp	x23, #1740800
2bd62f5a4:     	add	x23, x23, #2450
2bd62f5a8:     	stp	x0, x23, [sp, #16]
2bd62f5ac:     	mov	w8, #3
2bd62f5b0:     	stp	x22, x8, [sp]
2bd62f5b4:     	adrp	x0, #1740800
2bd62f5b8:     	add	x0, x0, #3002
2bd62f5bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f5c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f5c4:     	mov	x22, x0
2bd62f5c8:     	mov	w0, #4
2bd62f5cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f5d0:     	mov	w8, #1001
2bd62f5d4:     	stp	x8, x21, [sp, #32]
2bd62f5d8:     	stp	x0, x23, [sp, #16]
2bd62f5dc:     	mov	w8, #3
2bd62f5e0:     	stp	x22, x8, [sp]
2bd62f5e4:     	adrp	x1, #1740800
2bd62f5e8:     	add	x1, x1, #3107
2bd62f5ec:     	mov	w0, #3
2bd62f5f0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f5f4:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62f5f8:     	movi.2d	v0, #0000000000000000
2bd62f5fc:     	stp	q0, q0, [sp, #800]
2bd62f600:     	stp	q0, q0, [sp, #768]
2bd62f604:     	stp	q0, q0, [sp, #736]
2bd62f608:     	stp	q0, q0, [sp, #704]
2bd62f60c:     	stp	q0, q0, [sp, #672]
2bd62f610:     	stp	q0, q0, [sp, #640]
2bd62f614:     	stp	q0, q0, [sp, #608]
2bd62f618:     	mov	w9, #48
2bd62f61c:     	str	q0, [sp, #592]
2bd62f620:     	cmp	w8, #2
2bd62f624:     	str	x22, [sp, #152]
2bd62f628:     	b.le	0x2bd62f9c0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1040>
2bd62f62c:     	cmp	w8, #3
2bd62f630:     	b.eq	0x2bd62fbec <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x126c>
2bd62f634:     	cmp	w8, #4
2bd62f638:     	b.eq	0x2bd62f9d0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1050>
2bd62f63c:     	cmp	w8, #5
2bd62f640:     	b.eq	0x2bd62f9d0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1050>
2bd62f644:     	b	0x2bd62fcb8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1338>
2bd62f648:     	mov	w0, #3
2bd62f64c:     	mov	w1, #4
2bd62f650:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f654:     	cbz	w0, 0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f658:     	mov	w0, #3
2bd62f65c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f660:     	mov	x23, x0
2bd62f664:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f668:     	mov	x22, x0
2bd62f66c:     	mov	w0, #4
2bd62f670:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f674:     	ldr	x8, [x28]
2bd62f678:     	ldr	w8, [x8, #88]
2bd62f67c:     	cbz	w23, 0x2bd62fa48 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x10c8>
2bd62f680:     	mov	x21, x28
2bd62f684:     	adrp	x26, #1458176
2bd62f688:     	add	x26, x26, #1566
2bd62f68c:     	mov	w23, #824
2bd62f690:     	stp	x26, x8, [sp, #40]
2bd62f694:     	mov	x28, x20
2bd62f698:     	mov	x20, x19
2bd62f69c:     	mov	x19, x24
2bd62f6a0:     	adrp	x24, #1740800
2bd62f6a4:     	add	x24, x24, #2450
2bd62f6a8:     	stp	x24, x23, [sp, #24]
2bd62f6ac:     	str	x0, [sp, #16]
2bd62f6b0:     	mov	x25, x27
2bd62f6b4:     	mov	w27, #3
2bd62f6b8:     	adrp	x0, #1740800
2bd62f6bc:     	add	x0, x0, #2524
2bd62f6c0:     	stp	x22, x27, [sp]
2bd62f6c4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f6c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f6cc:     	mov	x22, x0
2bd62f6d0:     	mov	w0, #4
2bd62f6d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f6d8:     	ldr	x8, [x21]
2bd62f6dc:     	ldr	w8, [x8, #88]
2bd62f6e0:     	stp	x26, x8, [sp, #40]
2bd62f6e4:     	stp	x24, x23, [sp, #24]
2bd62f6e8:     	mov	x24, x19
2bd62f6ec:     	mov	x19, x20
2bd62f6f0:     	mov	x20, x28
2bd62f6f4:     	stp	x27, x0, [sp, #8]
2bd62f6f8:     	adrp	x1, #1740800
2bd62f6fc:     	add	x1, x1, #2614
2bd62f700:     	mov	x27, x25
2bd62f704:     	str	x22, [sp]
2bd62f708:     	mov	w0, #3
2bd62f70c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f710:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f714:     	mov	w0, #3
2bd62f718:     	mov	w1, #4
2bd62f71c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f720:     	cbz	w0, 0x2bd6300f0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1770>
2bd62f724:     	mov	w0, #3
2bd62f728:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f72c:     	mov	x28, x0
2bd62f730:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f734:     	mov	x22, x0
2bd62f738:     	mov	w0, #4
2bd62f73c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f740:     	cbz	w28, 0x2bd62fac4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1144>
2bd62f744:     	adrp	x21, #1740800
2bd62f748:     	add	x21, x21, #2944
2bd62f74c:     	mov	w8, #981
2bd62f750:     	stp	x8, x21, [sp, #32]
2bd62f754:     	adrp	x23, #1740800
2bd62f758:     	add	x23, x23, #2450
2bd62f75c:     	stp	x0, x23, [sp, #16]
2bd62f760:     	mov	w8, #3
2bd62f764:     	stp	x22, x8, [sp]
2bd62f768:     	adrp	x0, #1740800
2bd62f76c:     	add	x0, x0, #2891
2bd62f770:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f774:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f778:     	mov	x22, x0
2bd62f77c:     	mov	w0, #4
2bd62f780:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f784:     	mov	w8, #981
2bd62f788:     	stp	x8, x21, [sp, #32]
2bd62f78c:     	stp	x0, x23, [sp, #16]
2bd62f790:     	mov	w8, #3
2bd62f794:     	stp	x22, x8, [sp]
2bd62f798:     	adrp	x1, #1740800
2bd62f79c:     	add	x1, x1, #2950
2bd62f7a0:     	mov	w0, #3
2bd62f7a4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f7a8:     	b	0x2bd6300f0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1770>
2bd62f7ac:     	str	x8, [sp, #48]
2bd62f7b0:     	adrp	x8, #1458176
2bd62f7b4:     	add	x8, x8, #1566
2bd62f7b8:     	mov	w9, #763
2bd62f7bc:     	stp	x9, x8, [sp, #32]
2bd62f7c0:     	adrp	x8, #1740800
2bd62f7c4:     	add	x8, x8, #2450
2bd62f7c8:     	stp	x0, x8, [sp, #16]
2bd62f7cc:     	mov	w8, #40
2bd62f7d0:     	adrp	x1, #1740800
2bd62f7d4:     	add	x1, x1, #2236
2bd62f7d8:     	stp	x22, x8, [sp]
2bd62f7dc:     	mov	w0, #3
2bd62f7e0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f7e4:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f7e8:     	stp	x11, x12, [sp, #72]
2bd62f7ec:     	stp	x9, x10, [sp, #56]
2bd62f7f0:     	str	x8, [sp, #48]
2bd62f7f4:     	adrp	x8, #1740800
2bd62f7f8:     	add	x8, x8, #1886
2bd62f7fc:     	mov	w9, #749
2bd62f800:     	stp	x9, x8, [sp, #32]
2bd62f804:     	adrp	x8, #1740800
2bd62f808:     	add	x8, x8, #2450
2bd62f80c:     	stp	x0, x8, [sp, #16]
2bd62f810:     	mov	w8, #40
2bd62f814:     	adrp	x1, #1740800
2bd62f818:     	add	x1, x1, #2088
2bd62f81c:     	stp	x22, x8, [sp]
2bd62f820:     	mov	w0, #3
2bd62f824:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f828:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62f82c:     	ldr	x8, [x19]
2bd62f830:     	str	x8, [sp, #832]
2bd62f834:     	add	x21, sp, #832
2bd62f838:     	adrp	x8, #1540096
2bd62f83c:     	add	x8, x8, #2228
2bd62f840:     	ldr	x9, [sp, #208]
2bd62f844:     	cmp	x9, #0
2bd62f848:     	csel	x8, x8, x9, eq
2bd62f84c:     	str	x8, [sp]
2bd62f850:     	adrp	x2, #1724416
2bd62f854:     	add	x2, x2, #2475
2bd62f858:     	add	x0, x21, #44
2bd62f85c:     	mov	w1, #512
2bd62f860:     	bl	0x2bd5fadd8 <_AVE_SNPrintf>
2bd62f864:     	ldr	w8, [sp, #588]
2bd62f868:     	add	x9, x21, #18, lsl #12
2bd62f86c:     	add	x9, x9, #3088
2bd62f870:     	str	w8, [x9]
2bd62f874:     	add	x8, x21, #556
2bd62f878:     	mov	w9, #6424
2bd62f87c:     	add	x9, x19, x9
2bd62f880:     	ldp	q0, q1, [x9, #32]
2bd62f884:     	stp	q0, q1, [x8, #32]
2bd62f888:     	ldp	q1, q0, [x9]
2bd62f88c:     	stp	q1, q0, [x8]
2bd62f890:     	ldr	w8, [x19, #6488]
2bd62f894:     	str	w8, [sp, #1452]
2bd62f898:     	add	x8, x21, #692
2bd62f89c:     	mov	w9, #6492
2bd62f8a0:     	add	x9, x19, x9
2bd62f8a4:     	ldp	q0, q1, [x9, #32]
2bd62f8a8:     	stp	q0, q1, [x8, #32]
2bd62f8ac:     	ldp	q1, q0, [x9]
2bd62f8b0:     	stp	q1, q0, [x8]
2bd62f8b4:     	ldr	w8, [x19, #6556]
2bd62f8b8:     	str	w8, [sp, #1588]
2bd62f8bc:     	mov	w8, #35200
2bd62f8c0:     	movk	w8, #1800, lsl #16
2bd62f8c4:     	str	x8, [sp, #856]
2bd62f8c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f8cc:     	str	x0, [sp, #864]
2bd62f8d0:     	add	x0, x26, #832
2bd62f8d4:     	ldr	x1, [sp, #168]
2bd62f8d8:     	mov	w2, #10448
2bd62f8dc:     	movk	w2, #1, lsl #16
2bd62f8e0:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd62f8e4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f8e8:     	mov	w8, #33400
2bd62f8ec:     	add	x8, x22, x8
2bd62f8f0:     	str	x0, [x8]
2bd62f8f4:     	ldr	x0, [x19, #40]
2bd62f8f8:     	add	x1, sp, #832
2bd62f8fc:     	add	x2, sp, #240
2bd62f900:     	bl	0x2bd658460 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>
2bd62f904:     	mov	x22, x0
2bd62f908:     	cbz	w0, 0x2bd62fafc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x117c>
2bd62f90c:     	ldr	x8, [sp, #176]
2bd62f910:     	ldr	x0, [x8, #2656]
2bd62f914:     	bl	0x2bd765984 <__ZN10Connection19dropLastPacketBlockEv>
2bd62f918:     	mov	w0, #40
2bd62f91c:     	mov	w1, #4
2bd62f920:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62f924:     	cbz	w0, 0x2bd6300e4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1764>
2bd62f928:     	mov	w0, #40
2bd62f92c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62f930:     	mov	x28, x0
2bd62f934:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f938:     	mov	x25, x0
2bd62f93c:     	mov	w0, #4
2bd62f940:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f944:     	mov	x8, x22
2bd62f948:     	cbz	w28, 0x2bd6300ac <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x172c>
2bd62f94c:     	str	x8, [sp, #48]
2bd62f950:     	adrp	x21, #1454080
2bd62f954:     	add	x21, x21, #3586
2bd62f958:     	mov	w8, #1028
2bd62f95c:     	stp	x8, x21, [sp, #32]
2bd62f960:     	adrp	x23, #1740800
2bd62f964:     	add	x23, x23, #2450
2bd62f968:     	stp	x0, x23, [sp, #16]
2bd62f96c:     	mov	w8, #40
2bd62f970:     	adrp	x0, #1740800
2bd62f974:     	add	x0, x0, #3211
2bd62f978:     	stp	x25, x8, [sp]
2bd62f97c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62f980:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62f984:     	mov	x28, x0
2bd62f988:     	mov	w0, #4
2bd62f98c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62f990:     	mov	x8, x22
2bd62f994:     	stp	x21, x8, [sp, #40]
2bd62f998:     	mov	w8, #1028
2bd62f99c:     	stp	x23, x8, [sp, #24]
2bd62f9a0:     	mov	w8, #40
2bd62f9a4:     	adrp	x1, #1740800
2bd62f9a8:     	add	x1, x1, #3256
2bd62f9ac:     	stp	x8, x0, [sp, #8]
2bd62f9b0:     	str	x28, [sp]
2bd62f9b4:     	mov	w0, #3
2bd62f9b8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62f9bc:     	b	0x2bd6300e4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1764>
2bd62f9c0:     	cmp	w8, #1
2bd62f9c4:     	b.eq	0x2bd62fbf4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1274>
2bd62f9c8:     	cmp	w8, #2
2bd62f9cc:     	b.ne	0x2bd62fcb8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1338>
2bd62f9d0:     	bl	0x2bd749c8c <__Z31AVE_MCTF_DecideInputQueueMaxCntv>
2bd62f9d4:     	b	0x2bd62fcb4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1334>
2bd62f9d8:     	adrp	x8, #1740800
2bd62f9dc:     	add	x8, x8, #2147
2bd62f9e0:     	mov	w9, #757
2bd62f9e4:     	stp	x9, x8, [sp, #32]
2bd62f9e8:     	adrp	x8, #1740800
2bd62f9ec:     	add	x8, x8, #2450
2bd62f9f0:     	stp	x0, x8, [sp, #16]
2bd62f9f4:     	mov	w8, #40
2bd62f9f8:     	stp	x22, x8, [sp]
2bd62f9fc:     	adrp	x1, #1740800
2bd62fa00:     	add	x1, x1, #1738
2bd62fa04:     	mov	w0, #3
2bd62fa08:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fa0c:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62fa10:     	adrp	x8, #1740800
2bd62fa14:     	add	x8, x8, #1698
2bd62fa18:     	mov	w9, #736
2bd62fa1c:     	stp	x9, x8, [sp, #32]
2bd62fa20:     	adrp	x8, #1740800
2bd62fa24:     	add	x8, x8, #2450
2bd62fa28:     	stp	x0, x8, [sp, #16]
2bd62fa2c:     	mov	w8, #40
2bd62fa30:     	stp	x22, x8, [sp]
2bd62fa34:     	adrp	x1, #1740800
2bd62fa38:     	add	x1, x1, #1738
2bd62fa3c:     	mov	w0, #3
2bd62fa40:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fa44:     	b	0x2bd62ee90 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x510>
2bd62fa48:     	str	x8, [sp, #48]
2bd62fa4c:     	adrp	x8, #1458176
2bd62fa50:     	add	x8, x8, #1566
2bd62fa54:     	mov	w9, #824
2bd62fa58:     	stp	x9, x8, [sp, #32]
2bd62fa5c:     	adrp	x8, #1740800
2bd62fa60:     	add	x8, x8, #2450
2bd62fa64:     	stp	x0, x8, [sp, #16]
2bd62fa68:     	mov	w8, #3
2bd62fa6c:     	adrp	x1, #1740800
2bd62fa70:     	add	x1, x1, #2614
2bd62fa74:     	stp	x22, x8, [sp]
2bd62fa78:     	mov	w0, #3
2bd62fa7c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fa80:     	mov	w22, #-1001
2bd62fa84:     	b	0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd62fa88:     	adrp	x8, #1638400
2bd62fa8c:     	add	x8, x8, #58
2bd62fa90:     	mov	w9, #1001
2bd62fa94:     	stp	x9, x8, [sp, #32]
2bd62fa98:     	adrp	x8, #1740800
2bd62fa9c:     	add	x8, x8, #2450
2bd62faa0:     	stp	x0, x8, [sp, #16]
2bd62faa4:     	mov	w8, #3
2bd62faa8:     	stp	x22, x8, [sp]
2bd62faac:     	adrp	x1, #1740800
2bd62fab0:     	add	x1, x1, #3107
2bd62fab4:     	mov	w0, #3
2bd62fab8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fabc:     	mov	w22, #-1000
2bd62fac0:     	b	0x2bd62ee94 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x514>
2bd62fac4:     	adrp	x8, #1740800
2bd62fac8:     	add	x8, x8, #2944
2bd62facc:     	mov	w9, #981
2bd62fad0:     	stp	x9, x8, [sp, #32]
2bd62fad4:     	adrp	x8, #1740800
2bd62fad8:     	add	x8, x8, #2450
2bd62fadc:     	stp	x0, x8, [sp, #16]
2bd62fae0:     	mov	w8, #3
2bd62fae4:     	stp	x22, x8, [sp]
2bd62fae8:     	adrp	x1, #1740800
2bd62faec:     	add	x1, x1, #2950
2bd62faf0:     	mov	w0, #3
2bd62faf4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62faf8:     	b	0x2bd6300f0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1770>
2bd62fafc:     	str	xzr, [sp, #704]
2bd62fb00:     	movi.2d	v0, #0000000000000000
2bd62fb04:     	stp	q0, q0, [sp, #672]
2bd62fb08:     	stp	q0, q0, [sp, #640]
2bd62fb0c:     	stp	q0, q0, [sp, #608]
2bd62fb10:     	str	q0, [sp, #592]
2bd62fb14:     	ldr	x8, [sp, #176]
2bd62fb18:     	ldr	x0, [x8, #2648]
2bd62fb1c:     	add	x1, sp, #592
2bd62fb20:     	mov	w2, #3584
2bd62fb24:     	movk	w2, #1831, lsl #16
2bd62fb28:     	bl	0x2bd659b54 <__ZN10Connection15readPacketBlockEP6Packetx>
2bd62fb2c:     	ldr	w8, [sp, #592]
2bd62fb30:     	ldr	w9, [sp, #588]
2bd62fb34:     	cmp	w8, w9
2bd62fb38:     	b.ne	0x2bd62fc14 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1294>
2bd62fb3c:     	ldr	w8, [sp, #624]
2bd62fb40:     	cbz	w8, 0x2bd6300f8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1778>
2bd62fb44:     	mov	w0, #3
2bd62fb48:     	mov	w1, #4
2bd62fb4c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62fb50:     	cbz	w0, 0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62fb54:     	mov	w0, #3
2bd62fb58:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62fb5c:     	mov	x28, x0
2bd62fb60:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fb64:     	mov	x22, x0
2bd62fb68:     	mov	w0, #4
2bd62fb6c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fb70:     	ldr	w8, [sp, #624]
2bd62fb74:     	cbz	w28, 0x2bd630208 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1888>
2bd62fb78:     	str	x8, [sp, #48]
2bd62fb7c:     	adrp	x21, #1740800
2bd62fb80:     	add	x21, x21, #3516
2bd62fb84:     	mov	w8, #1040
2bd62fb88:     	stp	x8, x21, [sp, #32]
2bd62fb8c:     	adrp	x23, #1740800
2bd62fb90:     	add	x23, x23, #2450
2bd62fb94:     	stp	x0, x23, [sp, #16]
2bd62fb98:     	mov	w8, #3
2bd62fb9c:     	adrp	x0, #1740800
2bd62fba0:     	add	x0, x0, #3457
2bd62fba4:     	stp	x22, x8, [sp]
2bd62fba8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62fbac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fbb0:     	mov	x22, x0
2bd62fbb4:     	mov	w0, #4
2bd62fbb8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fbbc:     	ldr	w8, [sp, #624]
2bd62fbc0:     	stp	x21, x8, [sp, #40]
2bd62fbc4:     	mov	w8, #1040
2bd62fbc8:     	stp	x23, x8, [sp, #24]
2bd62fbcc:     	mov	w8, #3
2bd62fbd0:     	adrp	x1, #1740800
2bd62fbd4:     	add	x1, x1, #3538
2bd62fbd8:     	stp	x8, x0, [sp, #8]
2bd62fbdc:     	str	x22, [sp]
2bd62fbe0:     	mov	w0, #3
2bd62fbe4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fbe8:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62fbec:     	bl	0x2bd749c8c <__Z31AVE_MCTF_DecideInputQueueMaxCntv>
2bd62fbf0:     	b	0x2bd62fcb4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1334>
2bd62fbf4:     	ldr	w0, [x19, #472]
2bd62fbf8:     	ldr	w1, [x19, #476]
2bd62fbfc:     	ldr	w2, [x19, #480]
2bd62fc00:     	ldr	w3, [x19, #484]
2bd62fc04:     	ldrb	w8, [x19, #1401]
2bd62fc08:     	tbnz	w8, #2, 0x2bd62fcac <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x132c>
2bd62fc0c:     	mov	w4, #-1
2bd62fc10:     	b	0x2bd62fcb0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1330>
2bd62fc14:     	mov	w0, #3
2bd62fc18:     	mov	w1, #4
2bd62fc1c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62fc20:     	cbz	w0, 0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62fc24:     	mov	w0, #3
2bd62fc28:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62fc2c:     	mov	x28, x0
2bd62fc30:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fc34:     	mov	x22, x0
2bd62fc38:     	mov	w0, #4
2bd62fc3c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fc40:     	cbz	w28, 0x2bd6301d0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1850>
2bd62fc44:     	adrp	x21, #1740800
2bd62fc48:     	add	x21, x21, #3366
2bd62fc4c:     	mov	w8, #1039
2bd62fc50:     	stp	x8, x21, [sp, #32]
2bd62fc54:     	adrp	x23, #1740800
2bd62fc58:     	add	x23, x23, #2450
2bd62fc5c:     	stp	x0, x23, [sp, #16]
2bd62fc60:     	mov	w8, #3
2bd62fc64:     	stp	x22, x8, [sp]
2bd62fc68:     	adrp	x0, #1740800
2bd62fc6c:     	add	x0, x0, #3300
2bd62fc70:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62fc74:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fc78:     	mov	x22, x0
2bd62fc7c:     	mov	w0, #4
2bd62fc80:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fc84:     	mov	w8, #1039
2bd62fc88:     	stp	x8, x21, [sp, #32]
2bd62fc8c:     	stp	x0, x23, [sp, #16]
2bd62fc90:     	mov	w8, #3
2bd62fc94:     	stp	x22, x8, [sp]
2bd62fc98:     	adrp	x1, #1740800
2bd62fc9c:     	add	x1, x1, #3392
2bd62fca0:     	mov	w0, #3
2bd62fca4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fca8:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd62fcac:     	ldr	w4, [x19, #1440]
2bd62fcb0:     	bl	0x2bd64af78 <__Z30AVE_Enc_DecideInputQueueMaxCnt14_E_AVE_EncType14_E_AVE_EncModeiii>
2bd62fcb4:     	mov	x9, x0
2bd62fcb8:     	ldr	x0, [x19, #40]
2bd62fcbc:     	mov	x21, x9
2bd62fcc0:     	add	w1, w9, #1
2bd62fcc4:     	mov	w2, #7528
2bd62fcc8:     	movk	w2, #1, lsl #16
2bd62fccc:     	bl	0x2bd6243b8 <__ZN7AVE_DAL8SetUpIPCEii>
2bd62fcd0:     	cbz	w0, 0x2bd62fd9c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x141c>
2bd62fcd4:     	mov	x22, x0
2bd62fcd8:     	mov	w0, #14
2bd62fcdc:     	mov	w1, #4
2bd62fce0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62fce4:     	cbz	w0, 0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd62fce8:     	mov	w0, #14
2bd62fcec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62fcf0:     	mov	x23, x0
2bd62fcf4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fcf8:     	mov	x28, x0
2bd62fcfc:     	mov	w0, #4
2bd62fd00:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fd04:     	ldr	x8, [x19]
2bd62fd08:     	cbz	w23, 0x2bd62fedc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x155c>
2bd62fd0c:     	stp	x8, x22, [sp, #56]
2bd62fd10:     	adrp	x21, #1454080
2bd62fd14:     	add	x21, x21, #3586
2bd62fd18:     	mov	x26, x24
2bd62fd1c:     	mov	x24, x20
2bd62fd20:     	mov	w20, #885
2bd62fd24:     	stp	x21, x19, [sp, #40]
2bd62fd28:     	mov	x25, x27
2bd62fd2c:     	adrp	x27, #1740800
2bd62fd30:     	add	x27, x27, #2450
2bd62fd34:     	stp	x27, x20, [sp, #24]
2bd62fd38:     	str	x0, [sp, #16]
2bd62fd3c:     	mov	w8, #14
2bd62fd40:     	adrp	x0, #1740800
2bd62fd44:     	add	x0, x0, #2703
2bd62fd48:     	stp	x28, x8, [sp]
2bd62fd4c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd62fd50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd62fd54:     	mov	x23, x0
2bd62fd58:     	mov	w0, #4
2bd62fd5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd62fd60:     	ldr	x8, [x19]
2bd62fd64:     	stp	x8, x22, [sp, #56]
2bd62fd68:     	stp	x21, x19, [sp, #40]
2bd62fd6c:     	stp	x27, x20, [sp, #24]
2bd62fd70:     	mov	x20, x24
2bd62fd74:     	mov	x27, x25
2bd62fd78:     	adrp	x1, #1740800
2bd62fd7c:     	add	x1, x1, #2761
2bd62fd80:     	mov	w8, #14
2bd62fd84:     	stp	x8, x0, [sp, #8]
2bd62fd88:     	mov	x24, x26
2bd62fd8c:     	str	x23, [sp]
2bd62fd90:     	mov	w0, #3
2bd62fd94:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62fd98:     	b	0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd62fd9c:     	str	w23, [sp, #144]
2bd62fda0:     	mov	x1, #2042
2bd62fda4:     	movk	x1, #45301, lsl #16
2bd62fda8:     	movk	x1, #3136, lsl #32
2bd62fdac:     	movk	x1, #258, lsl #48
2bd62fdb0:     	mov	w0, #232
2bd62fdb4:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd62fdb8:     	mov	x23, x0
2bd62fdbc:     	mov	x1, x21
2bd62fdc0:     	bl	0x2bd624d3c <__ZN10ConnectionC1Ej>
2bd62fdc4:     	ldr	x22, [sp, #176]
2bd62fdc8:     	str	x23, [x22, #2656]
2bd62fdcc:     	mov	w0, #232
2bd62fdd0:     	mov	x1, #2042
2bd62fdd4:     	movk	x1, #45301, lsl #16
2bd62fdd8:     	movk	x1, #3136, lsl #32
2bd62fddc:     	movk	x1, #258, lsl #48
2bd62fde0:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd62fde4:     	mov	x23, x0
2bd62fde8:     	mov	x1, x21
2bd62fdec:     	bl	0x2bd624d3c <__ZN10ConnectionC1Ej>
2bd62fdf0:     	add	x10, sp, #592
2bd62fdf4:     	str	x23, [x22, #2648]
2bd62fdf8:     	ldr	x8, [x22, #2656]
2bd62fdfc:     	str	x8, [sp, #592]
2bd62fe00:     	str	x23, [sp, #600]
2bd62fe04:     	ldur	q0, [x19, #40]
2bd62fe08:     	str	q0, [sp, #608]
2bd62fe0c:     	str	x24, [sp, #624]
2bd62fe10:     	str	x20, [sp, #664]
2bd62fe14:     	ldr	x8, [sp, #216]
2bd62fe18:     	mov	x21, x22
2bd62fe1c:     	cbz	x8, 0x2bd62fe30 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x14b0>
2bd62fe20:     	ldr	x8, [sp, #216]
2bd62fe24:     	ldp	q0, q1, [x8]
2bd62fe28:     	stur	q0, [x10, #40]
2bd62fe2c:     	stur	q1, [x10, #56]
2bd62fe30:     	add	x9, x10, #192
2bd62fe34:     	add	x8, x10, #128
2bd62fe38:     	ldr	x11, [sp, #168]
2bd62fe3c:     	str	x11, [sp, #672]
2bd62fe40:     	ldr	x11, [sp, #184]
2bd62fe44:     	str	x11, [sp, #680]
2bd62fe48:     	ldr	x11, [sp, #152]
2bd62fe4c:     	str	x11, [sp, #688]
2bd62fe50:     	ldr	x11, [sp, #160]
2bd62fe54:     	str	x11, [sp, #696]
2bd62fe58:     	ldur	q0, [x28, #24]
2bd62fe5c:     	str	q0, [sp, #704]
2bd62fe60:     	ldr	x11, [x28]
2bd62fe64:     	ldr	w11, [x11, #88]
2bd62fe68:     	cmp	w11, #1
2bd62fe6c:     	b.eq	0x2bd62ff38 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x15b8>
2bd62fe70:     	cmp	w11, #3
2bd62fe74:     	b.eq	0x2bd62ff20 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x15a0>
2bd62fe78:     	cmp	w11, #2
2bd62fe7c:     	b.ne	0x2bd62ffe0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1660>
2bd62fe80:     	add	x8, x10, #184
2bd62fe84:     	add	x9, x10, #176
2bd62fe88:     	str	xzr, [sp, #784]
2bd62fe8c:     	mov	w10, #6648
2bd62fe90:     	add	x10, x19, x10
2bd62fe94:     	str	xzr, [sp, #720]
2bd62fe98:     	str	x10, [sp, #728]
2bd62fe9c:     	mov	w10, #17608
2bd62fea0:     	add	x10, x19, x10
2bd62fea4:     	mov	w11, #32176
2bd62fea8:     	add	x11, x19, x11
2bd62feac:     	mov	w12, #24892
2bd62feb0:     	add	x12, x19, x12
2bd62feb4:     	str	x10, [sp, #736]
2bd62feb8:     	str	x12, [sp, #744]
2bd62febc:     	mov	w10, #40752
2bd62fec0:     	add	x10, x19, x10
2bd62fec4:     	mov	w12, #49328
2bd62fec8:     	str	x11, [sp, #752]
2bd62fecc:     	str	x10, [sp, #760]
2bd62fed0:     	add	x10, x19, x12
2bd62fed4:     	mov	w11, #52344
2bd62fed8:     	b	0x2bd62ff40 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x15c0>
2bd62fedc:     	mov	x9, x22
2bd62fee0:     	stp	x8, x9, [sp, #56]
2bd62fee4:     	adrp	x8, #1454080
2bd62fee8:     	add	x8, x8, #3586
2bd62feec:     	mov	w9, #885
2bd62fef0:     	stp	x8, x19, [sp, #40]
2bd62fef4:     	adrp	x8, #1740800
2bd62fef8:     	add	x8, x8, #2450
2bd62fefc:     	stp	x8, x9, [sp, #24]
2bd62ff00:     	mov	w8, #14
2bd62ff04:     	adrp	x1, #1740800
2bd62ff08:     	add	x1, x1, #2761
2bd62ff0c:     	stp	x8, x0, [sp, #8]
2bd62ff10:     	str	x28, [sp]
2bd62ff14:     	mov	w0, #3
2bd62ff18:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd62ff1c:     	b	0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd62ff20:     	mov	x10, #0
2bd62ff24:     	mov	x0, x9
2bd62ff28:     	mov	w11, #6648
2bd62ff2c:     	mov	x9, x8
2bd62ff30:     	mov	x8, x0
2bd62ff34:     	b	0x2bd62ff40 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x15c0>
2bd62ff38:     	mov	x10, #0
2bd62ff3c:     	mov	w11, #6648
2bd62ff40:     	mov	x22, #23356
2bd62ff44:     	movk	x22, #39711, lsl #16
2bd62ff48:     	movk	x22, #3136, lsl #32
2bd62ff4c:     	movk	x22, #271, lsl #48
2bd62ff50:     	str	x10, [x9]
2bd62ff54:     	add	x9, x19, x11
2bd62ff58:     	str	x9, [x8]
2bd62ff5c:     	ldr	w8, [x19, #28]
2bd62ff60:     	ldr	x9, [x19]
2bd62ff64:     	ldr	w10, [x19, #8]
2bd62ff68:     	str	w8, [sp, #796]
2bd62ff6c:     	str	w10, [sp, #792]
2bd62ff70:     	str	x9, [sp, #800]
2bd62ff74:     	ldr	x8, [sp, #224]
2bd62ff78:     	str	x8, [sp, #808]
2bd62ff7c:     	ldr	q0, [x21, #2688]
2bd62ff80:     	str	q0, [sp, #816]
2bd62ff84:     	mov	w0, #60416
2bd62ff88:     	mov	x1, x22
2bd62ff8c:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd62ff90:     	mov	x23, x0
2bd62ff94:     	add	x1, sp, #592
2bd62ff98:     	bl	0x2bd624dac <__ZN29H264VideoEncoderFrameReceiverC1EP38H264VideoEncoderFrameReceiverInterface>
2bd62ff9c:     	str	x23, [x21, #2640]
2bd62ffa0:     	mov	x21, x19
2bd62ffa4:     	ldr	x0, [x21, #40]!
2bd62ffa8:     	ldr	w2, [x21, #1384]
2bd62ffac:     	mov	x1, x27
2bd62ffb0:     	bl	0x2bd6498b0 <__ZN7AVE_DAL20UpdatePriorityPolicyEii>
2bd62ffb4:     	ldr	x8, [sp, #176]
2bd62ffb8:     	add	x8, x8, #2640
2bd62ffbc:     	ldr	x0, [x21]
2bd62ffc0:     	ldr	x2, [x8]
2bd62ffc4:     	adrp	x16, #188416
2bd62ffc8:     	add	x16, x16, #4076
2bd62ffcc:     	<unknown>
2bd62ffd0:     	mov	x1, x16
2bd62ffd4:     	bl	0x2bd656744 <__ZN7AVE_DAL11SetCallbackEPFiPviiiiES0_>
2bd62ffd8:     	ldr	w23, [sp, #144]
2bd62ffdc:     	b	0x2bd62f4ac <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0xb2c>
2bd62ffe0:     	mov	w0, #3
2bd62ffe4:     	mov	w1, #4
2bd62ffe8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd62ffec:     	cbz	w0, 0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd62fff0:     	mov	w0, #3
2bd62fff4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd62fff8:     	mov	x23, x0
2bd62fffc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630000:     	mov	x22, x0
2bd630004:     	mov	w0, #4
2bd630008:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63000c:     	ldr	x8, [x28]
2bd630010:     	ldr	w8, [x8, #88]
2bd630014:     	cbz	w23, 0x2bd630194 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1814>
2bd630018:     	mov	x21, x28
2bd63001c:     	adrp	x26, #1454080
2bd630020:     	add	x26, x26, #1566
2bd630024:     	mov	w23, #949
2bd630028:     	stp	x26, x8, [sp, #40]
2bd63002c:     	mov	x28, x20
2bd630030:     	mov	x20, x19
2bd630034:     	mov	x19, x24
2bd630038:     	adrp	x24, #1736704
2bd63003c:     	add	x24, x24, #2450
2bd630040:     	stp	x24, x23, [sp, #24]
2bd630044:     	str	x0, [sp, #16]
2bd630048:     	mov	x25, x27
2bd63004c:     	mov	w27, #3
2bd630050:     	adrp	x0, #1736704
2bd630054:     	add	x0, x0, #2524
2bd630058:     	stp	x22, x27, [sp]
2bd63005c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd630060:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630064:     	mov	x22, x0
2bd630068:     	mov	w0, #4
2bd63006c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd630070:     	ldr	x8, [x21]
2bd630074:     	ldr	w8, [x8, #88]
2bd630078:     	stp	x26, x8, [sp, #40]
2bd63007c:     	stp	x24, x23, [sp, #24]
2bd630080:     	mov	x24, x19
2bd630084:     	mov	x19, x20
2bd630088:     	mov	x20, x28
2bd63008c:     	stp	x27, x0, [sp, #8]
2bd630090:     	adrp	x1, #1736704
2bd630094:     	add	x1, x1, #2614
2bd630098:     	mov	x27, x25
2bd63009c:     	str	x22, [sp]
2bd6300a0:     	mov	w0, #3
2bd6300a4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6300a8:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd6300ac:     	str	x8, [sp, #48]
2bd6300b0:     	adrp	x8, #1449984
2bd6300b4:     	add	x8, x8, #3586
2bd6300b8:     	mov	w9, #1028
2bd6300bc:     	stp	x9, x8, [sp, #32]
2bd6300c0:     	adrp	x8, #1736704
2bd6300c4:     	add	x8, x8, #2450
2bd6300c8:     	stp	x0, x8, [sp, #16]
2bd6300cc:     	mov	w8, #40
2bd6300d0:     	adrp	x1, #1736704
2bd6300d4:     	add	x1, x1, #3256
2bd6300d8:     	stp	x25, x8, [sp]
2bd6300dc:     	mov	w0, #3
2bd6300e0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6300e4:     	cmn	w22, #1003
2bd6300e8:     	ldr	x28, [sp, #232]
2bd6300ec:     	b.ne	0x2bd62f1dc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x85c>
2bd6300f0:     	mov	w22, #-1003
2bd6300f4:     	b	0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd6300f8:     	cbz	w0, 0x2bd630244 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x18c4>
2bd6300fc:     	mov	w0, #3
2bd630100:     	mov	w1, #4
2bd630104:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd630108:     	cbz	w0, 0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd63010c:     	mov	w0, #3
2bd630110:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd630114:     	mov	x28, x0
2bd630118:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63011c:     	mov	x22, x0
2bd630120:     	mov	w0, #4
2bd630124:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd630128:     	cbz	w28, 0x2bd63032c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x19ac>
2bd63012c:     	adrp	x21, #1634304
2bd630130:     	add	x21, x21, #58
2bd630134:     	mov	w8, #1041
2bd630138:     	stp	x8, x21, [sp, #32]
2bd63013c:     	adrp	x23, #1736704
2bd630140:     	add	x23, x23, #2450
2bd630144:     	stp	x0, x23, [sp, #16]
2bd630148:     	mov	w8, #3
2bd63014c:     	stp	x22, x8, [sp]
2bd630150:     	adrp	x0, #1736704
2bd630154:     	add	x0, x0, #3596
2bd630158:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63015c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630160:     	mov	x22, x0
2bd630164:     	mov	w0, #4
2bd630168:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63016c:     	mov	w8, #1041
2bd630170:     	stp	x8, x21, [sp, #32]
2bd630174:     	stp	x0, x23, [sp, #16]
2bd630178:     	mov	w8, #3
2bd63017c:     	stp	x22, x8, [sp]
2bd630180:     	adrp	x1, #1736704
2bd630184:     	add	x1, x1, #3690
2bd630188:     	mov	w0, #3
2bd63018c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630190:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd630194:     	str	x8, [sp, #48]
2bd630198:     	adrp	x8, #1454080
2bd63019c:     	add	x8, x8, #1566
2bd6301a0:     	mov	w9, #949
2bd6301a4:     	stp	x9, x8, [sp, #32]
2bd6301a8:     	adrp	x8, #1736704
2bd6301ac:     	add	x8, x8, #2450
2bd6301b0:     	stp	x0, x8, [sp, #16]
2bd6301b4:     	mov	w8, #3
2bd6301b8:     	adrp	x1, #1736704
2bd6301bc:     	add	x1, x1, #2614
2bd6301c0:     	stp	x22, x8, [sp]
2bd6301c4:     	mov	w0, #3
2bd6301c8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6301cc:     	b	0x2bd62fa80 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1100>
2bd6301d0:     	adrp	x8, #1736704
2bd6301d4:     	add	x8, x8, #3366
2bd6301d8:     	mov	w9, #1039
2bd6301dc:     	stp	x9, x8, [sp, #32]
2bd6301e0:     	adrp	x8, #1736704
2bd6301e4:     	add	x8, x8, #2450
2bd6301e8:     	stp	x0, x8, [sp, #16]
2bd6301ec:     	mov	w8, #3
2bd6301f0:     	stp	x22, x8, [sp]
2bd6301f4:     	adrp	x1, #1736704
2bd6301f8:     	add	x1, x1, #3392
2bd6301fc:     	mov	w0, #3
2bd630200:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630204:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd630208:     	str	x8, [sp, #48]
2bd63020c:     	adrp	x8, #1736704
2bd630210:     	add	x8, x8, #3516
2bd630214:     	mov	w9, #1040
2bd630218:     	stp	x9, x8, [sp, #32]
2bd63021c:     	adrp	x8, #1736704
2bd630220:     	add	x8, x8, #2450
2bd630224:     	stp	x0, x8, [sp, #16]
2bd630228:     	mov	w8, #3
2bd63022c:     	adrp	x1, #1736704
2bd630230:     	add	x1, x1, #3538
2bd630234:     	stp	x22, x8, [sp]
2bd630238:     	mov	w0, #3
2bd63023c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630240:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd630244:     	ldr	w2, [sp, #272]
2bd630248:     	ldr	w3, [sp, #276]
2bd63024c:     	ldr	x8, [sp, #176]
2bd630250:     	str	w2, [x8, #2676]
2bd630254:     	str	w3, [x8, #2680]
2bd630258:     	ldr	w0, [x25, #72]
2bd63025c:     	mov	x1, x23
2bd630260:     	bl	0x2bd680aa8 <__Z28AVE_Perf_DecideInputQueueNumiiii>
2bd630264:     	mov	x22, x0
2bd630268:     	ldr	x8, [sp, #176]
2bd63026c:     	ldr	x0, [x8, #2656]
2bd630270:     	mov	x1, x22
2bd630274:     	bl	0x2bd680e7c <__ZN10Connection14connectionSizeEj>
2bd630278:     	cbz	w0, 0x2bd630364 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x19e4>
2bd63027c:     	mov	w0, #3
2bd630280:     	mov	w1, #4
2bd630284:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd630288:     	cbz	w0, 0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd63028c:     	mov	w0, #3
2bd630290:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd630294:     	mov	x28, x0
2bd630298:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63029c:     	str	x0, [sp, #184]
2bd6302a0:     	mov	w0, #4
2bd6302a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6302a8:     	mov	x26, x24
2bd6302ac:     	cbz	w28, 0x2bd630438 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1ab8>
2bd6302b0:     	adrp	x21, #1449984
2bd6302b4:     	add	x21, x21, #3586
2bd6302b8:     	mov	w8, #1053
2bd6302bc:     	stp	x21, x22, [sp, #40]
2bd6302c0:     	adrp	x23, #1736704
2bd6302c4:     	add	x23, x23, #2450
2bd6302c8:     	stp	x23, x8, [sp, #24]
2bd6302cc:     	str	x0, [sp, #16]
2bd6302d0:     	mov	w8, #3
2bd6302d4:     	adrp	x0, #1736704
2bd6302d8:     	add	x0, x0, #3783
2bd6302dc:     	str	x8, [sp, #8]
2bd6302e0:     	ldr	x8, [sp, #184]
2bd6302e4:     	str	x8, [sp]
2bd6302e8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6302ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6302f0:     	mov	x28, x0
2bd6302f4:     	mov	x24, x26
2bd6302f8:     	mov	w0, #4
2bd6302fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd630300:     	stp	x21, x22, [sp, #40]
2bd630304:     	mov	w8, #1053
2bd630308:     	stp	x23, x8, [sp, #24]
2bd63030c:     	mov	w8, #3
2bd630310:     	adrp	x1, #1736704
2bd630314:     	add	x1, x1, #3869
2bd630318:     	stp	x8, x0, [sp, #8]
2bd63031c:     	str	x28, [sp]
2bd630320:     	mov	w0, #3
2bd630324:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630328:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd63032c:     	adrp	x8, #1634304
2bd630330:     	add	x8, x8, #58
2bd630334:     	mov	w9, #1041
2bd630338:     	stp	x9, x8, [sp, #32]
2bd63033c:     	adrp	x8, #1736704
2bd630340:     	add	x8, x8, #2450
2bd630344:     	stp	x0, x8, [sp, #16]
2bd630348:     	mov	w8, #3
2bd63034c:     	stp	x22, x8, [sp]
2bd630350:     	adrp	x1, #1736704
2bd630354:     	add	x1, x1, #3690
2bd630358:     	mov	w0, #3
2bd63035c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630360:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd630364:     	ldr	x8, [sp, #176]
2bd630368:     	ldr	x0, [x8, #2648]
2bd63036c:     	mov	x1, x22
2bd630370:     	bl	0x2bd680e7c <__ZN10Connection14connectionSizeEj>
2bd630374:     	mov	x25, x27
2bd630378:     	mov	x8, x24
2bd63037c:     	mov	x24, x20
2bd630380:     	mov	x26, x8
2bd630384:     	cbz	w0, 0x2bd63047c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1afc>
2bd630388:     	mov	w0, #3
2bd63038c:     	mov	w1, #4
2bd630390:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd630394:     	cbz	w0, 0x2bd6305b0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1c30>
2bd630398:     	mov	w0, #3
2bd63039c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6303a0:     	mov	x28, x0
2bd6303a4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6303a8:     	mov	x20, x0
2bd6303ac:     	mov	w0, #4
2bd6303b0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6303b4:     	cbz	w28, 0x2bd6305c4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1c44>
2bd6303b8:     	mov	x8, x22
2bd6303bc:     	str	x8, [sp, #48]
2bd6303c0:     	adrp	x21, #1449984
2bd6303c4:     	add	x21, x21, #3586
2bd6303c8:     	mov	w8, #1055
2bd6303cc:     	stp	x8, x21, [sp, #32]
2bd6303d0:     	adrp	x23, #1736704
2bd6303d4:     	add	x23, x23, #2450
2bd6303d8:     	stp	x0, x23, [sp, #16]
2bd6303dc:     	mov	w8, #3
2bd6303e0:     	adrp	x0, #1736704
2bd6303e4:     	add	x0, x0, #3954
2bd6303e8:     	stp	x20, x8, [sp]
2bd6303ec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6303f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6303f4:     	mov	x28, x0
2bd6303f8:     	mov	x20, x24
2bd6303fc:     	mov	x24, x26
2bd630400:     	mov	x27, x25
2bd630404:     	mov	w0, #4
2bd630408:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63040c:     	stp	x21, x22, [sp, #40]
2bd630410:     	mov	w8, #1055
2bd630414:     	stp	x23, x8, [sp, #24]
2bd630418:     	mov	w8, #3
2bd63041c:     	adrp	x1, #1736704
2bd630420:     	add	x1, x1, #4041
2bd630424:     	stp	x8, x0, [sp, #8]
2bd630428:     	str	x28, [sp]
2bd63042c:     	mov	w0, #3
2bd630430:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630434:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd630438:     	adrp	x8, #1449984
2bd63043c:     	add	x8, x8, #3586
2bd630440:     	mov	w9, #1053
2bd630444:     	stp	x8, x22, [sp, #40]
2bd630448:     	adrp	x8, #1736704
2bd63044c:     	add	x8, x8, #2450
2bd630450:     	stp	x8, x9, [sp, #24]
2bd630454:     	mov	w8, #3
2bd630458:     	adrp	x1, #1736704
2bd63045c:     	add	x1, x1, #3869
2bd630460:     	stp	x8, x0, [sp, #8]
2bd630464:     	ldr	x8, [sp, #184]
2bd630468:     	str	x8, [sp]
2bd63046c:     	mov	w0, #3
2bd630470:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630474:     	mov	x24, x26
2bd630478:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd63047c:     	ldr	x8, [sp, #192]
2bd630480:     	cbz	x8, 0x2bd630498 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1b18>
2bd630484:     	add	x8, sp, #240
2bd630488:     	add	x1, x8, #40
2bd63048c:     	ldr	x0, [sp, #192]
2bd630490:     	mov	w2, #296
2bd630494:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd630498:     	ldr	x8, [sp, #200]
2bd63049c:     	cbz	x8, 0x2bd6304a8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1b28>
2bd6304a0:     	ldr	x8, [sp, #200]
2bd6304a4:     	str	w22, [x8]
2bd6304a8:     	mov	x0, x19
2bd6304ac:     	add	x2, x19, #64
2bd6304b0:     	ldr	x1, [sp, #168]
2bd6304b4:     	mov	x3, x22
2bd6304b8:     	bl	0x2bd6810e4 <__Z23AVE_USL_CalcSurfaceInfoP14_S_AVE_USL_DrvP35AVE_SessionSettings_UserKernel_DataP22_S_AVE_USurfaceInfoSeti>
2bd6304bc:     	ldr	x8, [sp, #232]
2bd6304c0:     	ldr	x8, [x8]
2bd6304c4:     	ldrb	w8, [x8, #1350]
2bd6304c8:     	tbz	w8, #0, 0x2bd6304d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1b58>
2bd6304cc:     	ldr	x8, [sp, #176]
2bd6304d0:     	ldr	x8, [x8, #2704]
2bd6304d4:     	cbz	x8, 0x2bd630624 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1ca4>
2bd6304d8:     	mov	x2, x19
2bd6304dc:     	ldr	x1, [x2], #144
2bd6304e0:     	add	x0, x19, #64
2bd6304e4:     	bl	0x2bd680fb0 <__Z21AVE_CreateInUSurfacesP22_S_AVE_USurfaceInfoSetyP20_S_AVE_USurfaceInSet>
2bd6304e8:     	mov	x22, x0
2bd6304ec:     	cbz	w0, 0x2bd63060c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1c8c>
2bd6304f0:     	mov	w0, #40
2bd6304f4:     	mov	w1, #4
2bd6304f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6304fc:     	cbz	w0, 0x2bd630744 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1dc4>
2bd630500:     	mov	w0, #40
2bd630504:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd630508:     	mov	x28, x0
2bd63050c:     	mov	x20, x19
2bd630510:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630514:     	mov	x27, x0
2bd630518:     	mov	w0, #4
2bd63051c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd630520:     	ldr	x8, [x20]
2bd630524:     	mov	x9, x22
2bd630528:     	cbz	w28, 0x2bd63070c <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1d8c>
2bd63052c:     	stp	x8, x9, [sp, #48]
2bd630530:     	adrp	x21, #1449984
2bd630534:     	add	x21, x21, #3586
2bd630538:     	mov	w8, #1090
2bd63053c:     	stp	x8, x21, [sp, #32]
2bd630540:     	adrp	x23, #1736704
2bd630544:     	add	x23, x23, #2450
2bd630548:     	stp	x0, x23, [sp, #16]
2bd63054c:     	mov	w8, #40
2bd630550:     	adrp	x0, #1740800
2bd630554:     	add	x0, x0, #168
2bd630558:     	stp	x27, x8, [sp]
2bd63055c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd630560:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630564:     	mov	x28, x0
2bd630568:     	mov	x20, x24
2bd63056c:     	mov	x24, x26
2bd630570:     	mov	x27, x25
2bd630574:     	mov	w0, #4
2bd630578:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63057c:     	ldr	x8, [x19]
2bd630580:     	mov	x9, x22
2bd630584:     	stp	x8, x9, [sp, #48]
2bd630588:     	mov	w8, #1090
2bd63058c:     	stp	x8, x21, [sp, #32]
2bd630590:     	stp	x0, x23, [sp, #16]
2bd630594:     	mov	w8, #40
2bd630598:     	adrp	x1, #1740800
2bd63059c:     	add	x1, x1, #228
2bd6305a0:     	stp	x28, x8, [sp]
2bd6305a4:     	mov	w0, #3
2bd6305a8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6305ac:     	b	0x2bd6300e4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1764>
2bd6305b0:     	mov	w22, #-1000
2bd6305b4:     	mov	x20, x24
2bd6305b8:     	mov	x24, x26
2bd6305bc:     	mov	x27, x25
2bd6305c0:     	b	0x2bd62ee94 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x514>
2bd6305c4:     	adrp	x8, #1449984
2bd6305c8:     	add	x8, x8, #3586
2bd6305cc:     	mov	w9, #1055
2bd6305d0:     	stp	x8, x22, [sp, #40]
2bd6305d4:     	adrp	x8, #1736704
2bd6305d8:     	add	x8, x8, #2450
2bd6305dc:     	stp	x8, x9, [sp, #24]
2bd6305e0:     	mov	w8, #3
2bd6305e4:     	adrp	x1, #1736704
2bd6305e8:     	add	x1, x1, #4041
2bd6305ec:     	stp	x8, x0, [sp, #8]
2bd6305f0:     	str	x20, [sp]
2bd6305f4:     	mov	w0, #3
2bd6305f8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6305fc:     	mov	x20, x24
2bd630600:     	mov	x24, x26
2bd630604:     	mov	x27, x25
2bd630608:     	b	0x2bd62fabc <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x113c>
2bd63060c:     	mov	w8, #1
2bd630610:     	strb	w8, [x19, #56]
2bd630614:     	mov	x20, x24
2bd630618:     	mov	x24, x26
2bd63061c:     	mov	x27, x25
2bd630620:     	b	0x2bd62f1f4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x874>
2bd630624:     	ldp	w1, w0, [x19, #80]
2bd630628:     	ldr	x8, [sp, #176]
2bd63062c:     	add	x2, x8, #2704
2bd630630:     	bl	0x2bd6777ac <__Z30AVE_PixelBuf_CreateSurfacePooliiPP19__CVPixelBufferPool>
2bd630634:     	mov	x22, x0
2bd630638:     	cbz	w0, 0x2bd6304d8 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1b58>
2bd63063c:     	mov	w0, #40
2bd630640:     	mov	w1, #4
2bd630644:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd630648:     	cbz	w0, 0x2bd630744 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1dc4>
2bd63064c:     	mov	w0, #40
2bd630650:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd630654:     	mov	x28, x0
2bd630658:     	mov	x20, x19
2bd63065c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd630660:     	mov	x27, x0
2bd630664:     	mov	w0, #4
2bd630668:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63066c:     	ldp	w9, w8, [x20, #80]
2bd630670:     	ldr	x10, [x20]
2bd630674:     	mov	x11, x22
2bd630678:     	cbz	w28, 0x2bd630758 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1dd8>
2bd63067c:     	stp	x10, x11, [sp, #64]
2bd630680:     	stp	x8, x9, [sp, #48]
2bd630684:     	adrp	x23, #1449984
2bd630688:     	add	x23, x23, #3586
2bd63068c:     	mov	w8, #1083
2bd630690:     	stp	x8, x23, [sp, #32]
2bd630694:     	adrp	x21, #1736704
2bd630698:     	add	x21, x21, #2450
2bd63069c:     	stp	x0, x21, [sp, #16]
2bd6306a0:     	mov	w8, #40
2bd6306a4:     	adrp	x0, #1740800
2bd6306a8:     	add	x0, x0, #31
2bd6306ac:     	stp	x27, x8, [sp]
2bd6306b0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6306b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6306b8:     	mov	x28, x0
2bd6306bc:     	mov	x20, x24
2bd6306c0:     	mov	x24, x26
2bd6306c4:     	mov	x27, x25
2bd6306c8:     	mov	w0, #4
2bd6306cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6306d0:     	ldr	x8, [x19]
2bd6306d4:     	mov	x9, x22
2bd6306d8:     	ldp	w11, w10, [x19, #80]
2bd6306dc:     	stp	x8, x9, [sp, #64]
2bd6306e0:     	stp	x10, x11, [sp, #48]
2bd6306e4:     	mov	w8, #1083
2bd6306e8:     	stp	x8, x23, [sp, #32]
2bd6306ec:     	stp	x0, x21, [sp, #16]
2bd6306f0:     	mov	w8, #40
2bd6306f4:     	adrp	x1, #1740800
2bd6306f8:     	add	x1, x1, #100
2bd6306fc:     	stp	x28, x8, [sp]
2bd630700:     	mov	w0, #3
2bd630704:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630708:     	b	0x2bd6300e4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1764>
2bd63070c:     	stp	x8, x9, [sp, #48]
2bd630710:     	adrp	x8, #1449984
2bd630714:     	add	x8, x8, #3586
2bd630718:     	mov	w9, #1090
2bd63071c:     	stp	x9, x8, [sp, #32]
2bd630720:     	adrp	x8, #1736704
2bd630724:     	add	x8, x8, #2450
2bd630728:     	stp	x0, x8, [sp, #16]
2bd63072c:     	mov	w8, #40
2bd630730:     	adrp	x1, #1740800
2bd630734:     	add	x1, x1, #228
2bd630738:     	stp	x27, x8, [sp]
2bd63073c:     	mov	w0, #3
2bd630740:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630744:     	mov	x20, x24
2bd630748:     	mov	x24, x26
2bd63074c:     	mov	x27, x25
2bd630750:     	b	0x2bd6300e4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1764>
2bd630754:     	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
2bd630758:     	stp	x10, x11, [sp, #64]
2bd63075c:     	stp	x8, x9, [sp, #48]
2bd630760:     	adrp	x8, #1449984
2bd630764:     	add	x8, x8, #3586
2bd630768:     	mov	w9, #1083
2bd63076c:     	stp	x9, x8, [sp, #32]
2bd630770:     	adrp	x8, #1736704
2bd630774:     	add	x8, x8, #2450
2bd630778:     	stp	x0, x8, [sp, #16]
2bd63077c:     	mov	w8, #40
2bd630780:     	adrp	x1, #1740800
2bd630784:     	add	x1, x1, #100
2bd630788:     	stp	x27, x8, [sp]
2bd63078c:     	mov	w0, #3
2bd630790:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd630794:     	b	0x2bd630744 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1dc4>
2bd630798:     	mov	x19, x0
2bd63079c:     	mov	x0, x23
2bd6307a0:     	mov	x1, x22
2bd6307a4:     	b	0x2bd6307c4 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1e44>
2bd6307a8:     	b	0x2bd6307ac <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1e2c>
2bd6307ac:     	mov	x19, x0
2bd6307b0:     	mov	x0, x23
2bd6307b4:     	mov	x1, #2042
2bd6307b8:     	movk	x1, #45301, lsl #16
2bd6307bc:     	movk	x1, #3136, lsl #32
2bd6307c0:     	movk	x1, #258, lsl #48
2bd6307c4:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd6307c8:     	b	0x2bd6307d0 <__Z17AVE_USL_Drv_StartPvP23AppleAVEVA_InitSettingsP32H264VideoEncoderSessionCallbacksS_PK13__CFAllocatorbP24OpaqueVTMultiPassStoragePKcPiP14_S_AVE_DLB_Cfg+0x1e50>
2bd6307cc:     	mov	x19, x0
2bd6307d0:     	mov	x0, x19
2bd6307d4:     	bl	0x2c00e6200 <_vsnprintf+0x2c00e6200>
