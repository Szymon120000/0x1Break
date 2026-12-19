
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd645ad8 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator>:
2bd645ad8:     	hint	#27
2bd645adc:     	sub	sp, sp, #272
2bd645ae0:     	stp	x28, x27, [sp, #176]
2bd645ae4:     	stp	x26, x25, [sp, #192]
2bd645ae8:     	stp	x24, x23, [sp, #208]
2bd645aec:     	stp	x22, x21, [sp, #224]
2bd645af0:     	stp	x20, x19, [sp, #240]
2bd645af4:     	stp	x29, x30, [sp, #256]
2bd645af8:     	add	x29, sp, #256
2bd645afc:     	mov	x28, x3
2bd645b00:     	mov	x23, x2
2bd645b04:     	stp	x1, xzr, [x29, #-104]
2bd645b08:     	mov	x19, x0
2bd645b0c:     	lsr	x24, x2, #32
2bd645b10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645b14:     	mov	x20, x0
2bd645b18:     	mov	w0, #11
2bd645b1c:     	mov	w1, #6
2bd645b20:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd645b24:     	cbz	w0, 0x2bd645bf0 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x118>
2bd645b28:     	mov	w0, #11
2bd645b2c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd645b30:     	mov	x26, x0
2bd645b34:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645b38:     	mov	x25, x0
2bd645b3c:     	mov	w0, #6
2bd645b40:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645b44:     	cbz	w26, 0x2bd645bb4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0xdc>
2bd645b48:     	stp	x28, xzr, [sp, #64]
2bd645b4c:     	mov	x27, x20
2bd645b50:     	mov	x20, x23
2bd645b54:     	stp	x20, x24, [sp, #48]
2bd645b58:     	ldur	x22, [x29, #-104]
2bd645b5c:     	stp	x19, x22, [sp, #32]
2bd645b60:     	adrp	x21, #1449984
2bd645b64:     	add	x21, x21, #3945
2bd645b68:     	stp	x0, x21, [sp, #16]
2bd645b6c:     	mov	w26, #11
2bd645b70:     	adrp	x0, #1400832
2bd645b74:     	add	x0, x0, #2552
2bd645b78:     	stp	x25, x26, [sp]
2bd645b7c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd645b80:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645b84:     	mov	x25, x0
2bd645b88:     	mov	w0, #6
2bd645b8c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645b90:     	stp	x28, xzr, [sp, #64]
2bd645b94:     	stp	x20, x24, [sp, #48]
2bd645b98:     	mov	x20, x27
2bd645b9c:     	stp	x19, x22, [sp, #32]
2bd645ba0:     	stp	x0, x21, [sp, #16]
2bd645ba4:     	adrp	x1, #1400832
2bd645ba8:     	add	x1, x1, #2598
2bd645bac:     	str	x26, [sp, #8]
2bd645bb0:     	b	0x2bd645be4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x10c>
2bd645bb4:     	stp	x28, xzr, [sp, #64]
2bd645bb8:     	mov	x8, x23
2bd645bbc:     	stp	x8, x24, [sp, #48]
2bd645bc0:     	ldur	x8, [x29, #-104]
2bd645bc4:     	stp	x19, x8, [sp, #32]
2bd645bc8:     	adrp	x8, #1449984
2bd645bcc:     	add	x8, x8, #3945
2bd645bd0:     	stp	x0, x8, [sp, #16]
2bd645bd4:     	mov	w8, #11
2bd645bd8:     	adrp	x1, #1400832
2bd645bdc:     	add	x1, x1, #2598
2bd645be0:     	str	x8, [sp, #8]
2bd645be4:     	str	x25, [sp]
2bd645be8:     	mov	w0, #3
2bd645bec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd645bf0:     	stur	x24, [x29, #-112]
2bd645bf4:     	cbz	x19, 0x2bd645d74 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x29c>
2bd645bf8:     	ldur	x8, [x29, #-104]
2bd645bfc:     	cbz	x8, 0x2bd645d74 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x29c>
2bd645c00:     	cmp	w23, #1
2bd645c04:     	b.lt	0x2bd645d74 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x29c>
2bd645c08:     	cmp	w24, #0
2bd645c0c:     	b.le	0x2bd645d74 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x29c>
2bd645c10:     	mov	x0, x19
2bd645c14:     	bl	0x2c0109100 <_vsnprintf+0x2c0109100>
2bd645c18:     	cbz	x0, 0x2bd645e34 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x35c>
2bd645c1c:     	mov	x27, x0
2bd645c20:     	mov	w22, #4
2bd645c24:     	movk	w22, #11174, lsl #16
2bd645c28:     	stp	w23, w24, [x29, #-96]
2bd645c2c:     	ldr	x0, [x0]
2bd645c30:     	bl	0x2bd5faeac <__Z14AVE_Mutex_LockPv>
2bd645c34:     	ldr	x25, [x27, #64]
2bd645c38:     	and	x3, x23, #0x7fffffff
2bd645c3c:     	mov	w0, #4
2bd645c40:     	movk	w0, #11174, lsl #16
2bd645c44:     	mov	w1, #6
2bd645c48:     	mov	x2, x25
2bd645c4c:     	mov	x4, x24
2bd645c50:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd645c54:     	ldur	x8, [x29, #-104]
2bd645c58:     	str	x8, [x27, #16]
2bd645c5c:     	str	x28, [x27, #128]
2bd645c60:     	mov	w8, #1
2bd645c64:     	str	w8, [x27, #40]
2bd645c68:     	sub	x1, x29, #96
2bd645c6c:     	mov	x0, x27
2bd645c70:     	bl	0x2bd611e58 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension>
2bd645c74:     	mov	x26, x0
2bd645c78:     	cbz	w0, 0x2bd645f50 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x478>
2bd645c7c:     	mov	w0, #11
2bd645c80:     	mov	w1, #4
2bd645c84:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd645c88:     	cbz	w0, 0x2bd645fbc <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x4e4>
2bd645c8c:     	mov	x21, x28
2bd645c90:     	mov	w0, #11
2bd645c94:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd645c98:     	mov	x28, x0
2bd645c9c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645ca0:     	stur	x0, [x29, #-120]
2bd645ca4:     	mov	w0, #4
2bd645ca8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645cac:     	cbz	w28, 0x2bd645f60 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x488>
2bd645cb0:     	stp	x20, x25, [sp, #120]
2bd645cb4:     	mov	x20, x26
2bd645cb8:     	stp	x27, x20, [sp, #96]
2bd645cbc:     	stp	x21, x25, [sp, #80]
2bd645cc0:     	mov	x25, x24
2bd645cc4:     	mov	x24, x21
2bd645cc8:     	mov	x21, x23
2bd645ccc:     	stp	x21, x25, [sp, #64]
2bd645cd0:     	ldur	x22, [x29, #-104]
2bd645cd4:     	stp	x19, x22, [sp, #48]
2bd645cd8:     	adrp	x8, #1363968
2bd645cdc:     	add	x8, x8, #3586
2bd645ce0:     	mov	w9, #304
2bd645ce4:     	stp	x9, x8, [sp, #32]
2bd645ce8:     	adrp	x8, #1449984
2bd645cec:     	add	x8, x8, #3945
2bd645cf0:     	stp	x0, x8, [sp, #16]
2bd645cf4:     	mov	w8, #11
2bd645cf8:     	adrp	x0, #1454080
2bd645cfc:     	add	x0, x0, #13
2bd645d00:     	str	x8, [sp, #8]
2bd645d04:     	ldur	x8, [x29, #-120]
2bd645d08:     	str	x8, [sp]
2bd645d0c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd645d10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645d14:     	mov	x28, x0
2bd645d18:     	mov	w0, #4
2bd645d1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645d20:     	stp	x27, x20, [sp, #96]
2bd645d24:     	ldp	x20, x8, [sp, #120]
2bd645d28:     	stp	x24, x8, [sp, #80]
2bd645d2c:     	stp	x21, x25, [sp, #64]
2bd645d30:     	stp	x19, x22, [sp, #48]
2bd645d34:     	mov	w22, #4
2bd645d38:     	movk	w22, #11174, lsl #16
2bd645d3c:     	adrp	x8, #1363968
2bd645d40:     	add	x9, x8, #3586
2bd645d44:     	mov	w8, #304
2bd645d48:     	stp	x8, x9, [sp, #32]
2bd645d4c:     	adrp	x8, #1449984
2bd645d50:     	add	x8, x8, #3945
2bd645d54:     	stp	x0, x8, [sp, #16]
2bd645d58:     	adrp	x1, #1454080
2bd645d5c:     	add	x1, x1, #86
2bd645d60:     	mov	w8, #11
2bd645d64:     	stp	x28, x8, [sp]
2bd645d68:     	mov	x28, x24
2bd645d6c:     	ldr	x25, [sp, #128]
2bd645d70:     	b	0x2bd645fb4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x4dc>
2bd645d74:     	mov	w0, #11
2bd645d78:     	mov	w1, #4
2bd645d7c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd645d80:     	cbz	w0, 0x2bd645f44 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x46c>
2bd645d84:     	mov	w0, #11
2bd645d88:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd645d8c:     	mov	x26, x0
2bd645d90:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645d94:     	mov	x25, x0
2bd645d98:     	mov	w0, #4
2bd645d9c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645da0:     	cbz	w26, 0x2bd645ef4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x41c>
2bd645da4:     	stp	xzr, xzr, [sp, #88]
2bd645da8:     	stp	x24, x28, [sp, #72]
2bd645dac:     	mov	x26, x20
2bd645db0:     	mov	x20, x23
2bd645db4:     	str	x20, [sp, #64]
2bd645db8:     	ldur	x22, [x29, #-104]
2bd645dbc:     	stp	x19, x22, [sp, #48]
2bd645dc0:     	adrp	x8, #1400832
2bd645dc4:     	add	x8, x8, #2710
2bd645dc8:     	mov	w9, #278
2bd645dcc:     	stp	x9, x8, [sp, #32]
2bd645dd0:     	adrp	x27, #1449984
2bd645dd4:     	add	x27, x27, #3945
2bd645dd8:     	stp	x0, x27, [sp, #16]
2bd645ddc:     	mov	w21, #11
2bd645de0:     	adrp	x0, #1400832
2bd645de4:     	add	x0, x0, #2643
2bd645de8:     	stp	x25, x21, [sp]
2bd645dec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd645df0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645df4:     	mov	x25, x0
2bd645df8:     	mov	w0, #4
2bd645dfc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645e00:     	stp	xzr, xzr, [sp, #88]
2bd645e04:     	stp	x24, x28, [sp, #72]
2bd645e08:     	stp	x22, x20, [sp, #56]
2bd645e0c:     	mov	x20, x26
2bd645e10:     	adrp	x8, #1400832
2bd645e14:     	add	x8, x8, #2710
2bd645e18:     	stp	x8, x19, [sp, #40]
2bd645e1c:     	mov	w8, #278
2bd645e20:     	stp	x27, x8, [sp, #24]
2bd645e24:     	stp	x21, x0, [sp, #8]
2bd645e28:     	adrp	x1, #1400832
2bd645e2c:     	add	x1, x1, #2798
2bd645e30:     	b	0x2bd645f38 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x460>
2bd645e34:     	mov	w0, #11
2bd645e38:     	mov	w1, #4
2bd645e3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd645e40:     	cbz	w0, 0x2bd646038 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x560>
2bd645e44:     	mov	w0, #11
2bd645e48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd645e4c:     	mov	x26, x0
2bd645e50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645e54:     	mov	x25, x0
2bd645e58:     	mov	w0, #4
2bd645e5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645e60:     	cbz	w26, 0x2bd645fe8 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x510>
2bd645e64:     	stp	xzr, xzr, [sp, #88]
2bd645e68:     	stp	x24, x28, [sp, #72]
2bd645e6c:     	mov	x26, x20
2bd645e70:     	mov	x20, x23
2bd645e74:     	str	x20, [sp, #64]
2bd645e78:     	ldur	x22, [x29, #-104]
2bd645e7c:     	stp	x19, x22, [sp, #48]
2bd645e80:     	adrp	x8, #1396736
2bd645e84:     	add	x8, x8, #3458
2bd645e88:     	mov	w9, #284
2bd645e8c:     	stp	x9, x8, [sp, #32]
2bd645e90:     	adrp	x27, #1449984
2bd645e94:     	add	x27, x27, #3945
2bd645e98:     	stp	x0, x27, [sp, #16]
2bd645e9c:     	mov	w21, #11
2bd645ea0:     	adrp	x0, #1449984
2bd645ea4:     	add	x0, x0, #3974
2bd645ea8:     	stp	x25, x21, [sp]
2bd645eac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd645eb0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd645eb4:     	mov	x25, x0
2bd645eb8:     	mov	w0, #4
2bd645ebc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd645ec0:     	stp	xzr, xzr, [sp, #88]
2bd645ec4:     	stp	x24, x28, [sp, #72]
2bd645ec8:     	stp	x22, x20, [sp, #56]
2bd645ecc:     	mov	x20, x26
2bd645ed0:     	adrp	x8, #1396736
2bd645ed4:     	add	x8, x8, #3458
2bd645ed8:     	stp	x8, x19, [sp, #40]
2bd645edc:     	mov	w8, #284
2bd645ee0:     	stp	x27, x8, [sp, #24]
2bd645ee4:     	stp	x21, x0, [sp, #8]
2bd645ee8:     	adrp	x1, #1449984
2bd645eec:     	add	x1, x1, #4042
2bd645ef0:     	b	0x2bd64602c <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x554>
2bd645ef4:     	stp	xzr, xzr, [sp, #88]
2bd645ef8:     	stp	x24, x28, [sp, #72]
2bd645efc:     	mov	x8, x23
2bd645f00:     	str	x8, [sp, #64]
2bd645f04:     	ldur	x8, [x29, #-104]
2bd645f08:     	stp	x19, x8, [sp, #48]
2bd645f0c:     	adrp	x8, #1400832
2bd645f10:     	add	x8, x8, #2710
2bd645f14:     	mov	w9, #278
2bd645f18:     	stp	x9, x8, [sp, #32]
2bd645f1c:     	adrp	x8, #1449984
2bd645f20:     	add	x8, x8, #3945
2bd645f24:     	stp	x0, x8, [sp, #16]
2bd645f28:     	mov	w8, #11
2bd645f2c:     	adrp	x1, #1400832
2bd645f30:     	add	x1, x1, #2798
2bd645f34:     	str	x8, [sp, #8]
2bd645f38:     	str	x25, [sp]
2bd645f3c:     	mov	w0, #3
2bd645f40:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd645f44:     	mov	x25, #0
2bd645f48:     	mov	w26, #-1001
2bd645f4c:     	b	0x2bd646040 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x568>
2bd645f50:     	ldr	x0, [x27, #128]
2bd645f54:     	cbz	x0, 0x2bd645fc4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x4ec>
2bd645f58:     	bl	0x2c00ef8e0 <_vsnprintf+0x2c00ef8e0>
2bd645f5c:     	b	0x2bd645fc4 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x4ec>
2bd645f60:     	mov	x8, x26
2bd645f64:     	stp	x27, x8, [sp, #96]
2bd645f68:     	stp	x21, x25, [sp, #80]
2bd645f6c:     	mov	x28, x21
2bd645f70:     	mov	x8, x23
2bd645f74:     	stp	x8, x24, [sp, #64]
2bd645f78:     	ldur	x8, [x29, #-104]
2bd645f7c:     	stp	x19, x8, [sp, #48]
2bd645f80:     	adrp	x8, #1363968
2bd645f84:     	add	x8, x8, #3586
2bd645f88:     	mov	w9, #304
2bd645f8c:     	stp	x9, x8, [sp, #32]
2bd645f90:     	adrp	x8, #1449984
2bd645f94:     	add	x8, x8, #3945
2bd645f98:     	stp	x0, x8, [sp, #16]
2bd645f9c:     	mov	w8, #11
2bd645fa0:     	adrp	x1, #1454080
2bd645fa4:     	add	x1, x1, #86
2bd645fa8:     	str	x8, [sp, #8]
2bd645fac:     	ldur	x8, [x29, #-120]
2bd645fb0:     	str	x8, [sp]
2bd645fb4:     	mov	w0, #3
2bd645fb8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd645fbc:     	str	xzr, [x27, #16]
2bd645fc0:     	str	xzr, [x27, #128]
2bd645fc4:     	sxtw	x4, w26
2bd645fc8:     	add	w0, w22, #4
2bd645fcc:     	mov	w1, #6
2bd645fd0:     	mov	x2, x25
2bd645fd4:     	mov	x3, #0
2bd645fd8:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd645fdc:     	ldr	x0, [x27]
2bd645fe0:     	bl	0x2bd5faee0 <__Z16AVE_Mutex_UnlockPv>
2bd645fe4:     	b	0x2bd646040 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x568>
2bd645fe8:     	stp	xzr, xzr, [sp, #88]
2bd645fec:     	stp	x24, x28, [sp, #72]
2bd645ff0:     	mov	x8, x23
2bd645ff4:     	str	x8, [sp, #64]
2bd645ff8:     	ldur	x8, [x29, #-104]
2bd645ffc:     	stp	x19, x8, [sp, #48]
2bd646000:     	adrp	x8, #1392640
2bd646004:     	add	x8, x8, #3458
2bd646008:     	mov	w9, #284
2bd64600c:     	stp	x9, x8, [sp, #32]
2bd646010:     	adrp	x8, #1445888
2bd646014:     	add	x8, x8, #3945
2bd646018:     	stp	x0, x8, [sp, #16]
2bd64601c:     	mov	w8, #11
2bd646020:     	adrp	x1, #1445888
2bd646024:     	add	x1, x1, #4042
2bd646028:     	str	x8, [sp, #8]
2bd64602c:     	str	x25, [sp]
2bd646030:     	mov	w0, #3
2bd646034:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd646038:     	mov	x25, #0
2bd64603c:     	mov	w26, #-1000
2bd646040:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd646044:     	sub	x20, x0, x20
2bd646048:     	mov	w8, #50000
2bd64604c:     	cmp	x20, x8
2bd646050:     	mov	w8, #5
2bd646054:     	cinc	w8, w8, lt
2bd646058:     	cmp	w26, #0
2bd64605c:     	mov	w9, #4
2bd646060:     	csel	w27, w8, w9, eq
2bd646064:     	mov	x0, x26
2bd646068:     	bl	0x2bd5fb01c <__Z20AVE_RetCode2OSStatusi>
2bd64606c:     	mov	x24, x0
2bd646070:     	mov	w0, #11
2bd646074:     	mov	x1, x27
2bd646078:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64607c:     	cbz	w0, 0x2bd646164 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x68c>
2bd646080:     	mov	w0, #11
2bd646084:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd646088:     	mov	x21, x0
2bd64608c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd646090:     	mov	x22, x0
2bd646094:     	mov	x0, x27
2bd646098:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64609c:     	cbz	w21, 0x2bd646120 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x648>
2bd6460a0:     	stp	x26, x24, [sp, #88]
2bd6460a4:     	stp	x25, x20, [sp, #72]
2bd6460a8:     	str	x28, [sp, #64]
2bd6460ac:     	ldur	x21, [x29, #-112]
2bd6460b0:     	stp	x23, x21, [sp, #48]
2bd6460b4:     	ldur	x8, [x29, #-104]
2bd6460b8:     	stp	x19, x8, [sp, #32]
2bd6460bc:     	adrp	x8, #1445888
2bd6460c0:     	add	x8, x8, #3945
2bd6460c4:     	stp	x0, x8, [sp, #16]
2bd6460c8:     	mov	w8, #11
2bd6460cc:     	adrp	x0, #1396736
2bd6460d0:     	add	x0, x0, #3140
2bd6460d4:     	stp	x22, x8, [sp]
2bd6460d8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6460dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6460e0:     	mov	x22, x0
2bd6460e4:     	mov	x0, x27
2bd6460e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6460ec:     	stp	x26, x24, [sp, #88]
2bd6460f0:     	stp	x25, x20, [sp, #72]
2bd6460f4:     	stp	x21, x28, [sp, #56]
2bd6460f8:     	str	x23, [sp, #48]
2bd6460fc:     	ldur	x8, [x29, #-104]
2bd646100:     	stp	x19, x8, [sp, #32]
2bd646104:     	adrp	x8, #1445888
2bd646108:     	add	x8, x8, #3945
2bd64610c:     	stp	x0, x8, [sp, #16]
2bd646110:     	adrp	x1, #1396736
2bd646114:     	add	x1, x1, #3196
2bd646118:     	mov	w8, #11
2bd64611c:     	b	0x2bd646158 <__ZL28AVE_Plugin_HEVC_StartSessionP20OpaqueVTVideoEncoderP27OpaqueVTVideoEncoderSession17CMVideoDimensionsPK13__CFAllocator+0x680>
2bd646120:     	mov	x8, x24
2bd646124:     	stp	x26, x8, [sp, #88]
2bd646128:     	stp	x25, x20, [sp, #72]
2bd64612c:     	str	x28, [sp, #64]
2bd646130:     	ldur	x8, [x29, #-112]
2bd646134:     	stp	x23, x8, [sp, #48]
2bd646138:     	ldur	x8, [x29, #-104]
2bd64613c:     	stp	x19, x8, [sp, #32]
2bd646140:     	adrp	x8, #1445888
2bd646144:     	add	x8, x8, #3945
2bd646148:     	stp	x0, x8, [sp, #16]
2bd64614c:     	mov	w8, #11
2bd646150:     	adrp	x1, #1396736
2bd646154:     	add	x1, x1, #3196
2bd646158:     	stp	x22, x8, [sp]
2bd64615c:     	mov	w0, #3
2bd646160:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd646164:     	mov	x0, x24
2bd646168:     	ldp	x29, x30, [sp, #256]
2bd64616c:     	ldp	x20, x19, [sp, #240]
2bd646170:     	ldp	x22, x21, [sp, #224]
2bd646174:     	ldp	x24, x23, [sp, #208]
2bd646178:     	ldp	x26, x25, [sp, #192]
2bd64617c:     	ldp	x28, x27, [sp, #176]
2bd646180:     	add	sp, sp, #272
2bd646184:     	<unknown>
