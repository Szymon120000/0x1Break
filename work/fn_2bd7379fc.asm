00000002bd7379fc <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii>:
2bd7379fc:     	hint	#27
2bd737a00:     	sub	sp, sp, #208
2bd737a04:     	stp	x28, x27, [sp, #112]
2bd737a08:     	stp	x26, x25, [sp, #128]
2bd737a0c:     	stp	x24, x23, [sp, #144]
2bd737a10:     	stp	x22, x21, [sp, #160]
2bd737a14:     	stp	x20, x19, [sp, #176]
2bd737a18:     	stp	x29, x30, [sp, #192]
2bd737a1c:     	add	x29, sp, #192
2bd737a20:     	mov	x23, x4
2bd737a24:     	mov	x22, x3
2bd737a28:     	mov	x28, x2
2bd737a2c:     	mov	x20, x1
2bd737a30:     	mov	x19, x0
2bd737a34:     	mov	w0, #19
2bd737a38:     	mov	w1, #6
2bd737a3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd737a40:     	cbz	w0, 0x2bd737b10 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x114>
2bd737a44:     	mov	w0, #19
2bd737a48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737a4c:     	mov	x25, x0
2bd737a50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737a54:     	mov	x24, x0
2bd737a58:     	mov	w0, #6
2bd737a5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737a60:     	cbz	w25, 0x2bd737ac8 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xcc>
2bd737a64:     	stp	x22, x23, [sp, #64]
2bd737a68:     	stp	x20, x28, [sp, #48]
2bd737a6c:     	adrp	x25, #466944
2bd737a70:     	add	x25, x25, #2015
2bd737a74:     	stp	x25, x19, [sp, #32]
2bd737a78:     	adrp	x26, #532480
2bd737a7c:     	add	x26, x26, #398
2bd737a80:     	stp	x0, x26, [sp, #16]
2bd737a84:     	mov	w27, #19
2bd737a88:     	adrp	x0, #528384
2bd737a8c:     	add	x0, x0, #1784
2bd737a90:     	stp	x24, x27, [sp]
2bd737a94:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737a98:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737a9c:     	mov	x24, x0
2bd737aa0:     	mov	w0, #6
2bd737aa4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737aa8:     	stp	x22, x23, [sp, #64]
2bd737aac:     	stp	x20, x28, [sp, #48]
2bd737ab0:     	stp	x25, x19, [sp, #32]
2bd737ab4:     	stp	x0, x26, [sp, #16]
2bd737ab8:     	adrp	x1, #528384
2bd737abc:     	add	x1, x1, #1831
2bd737ac0:     	str	x27, [sp, #8]
2bd737ac4:     	b	0x2bd737b04 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x108>
2bd737ac8:     	mov	x8, x23
2bd737acc:     	mov	x9, x22
2bd737ad0:     	stp	x9, x8, [sp, #64]
2bd737ad4:     	mov	x8, x28
2bd737ad8:     	stp	x20, x8, [sp, #48]
2bd737adc:     	adrp	x8, #466944
2bd737ae0:     	add	x8, x8, #2015
2bd737ae4:     	stp	x8, x19, [sp, #32]
2bd737ae8:     	adrp	x8, #532480
2bd737aec:     	add	x8, x8, #398
2bd737af0:     	stp	x0, x8, [sp, #16]
2bd737af4:     	mov	w8, #19
2bd737af8:     	adrp	x1, #528384
2bd737afc:     	add	x1, x1, #1831
2bd737b00:     	str	x8, [sp, #8]
2bd737b04:     	str	x24, [sp]
2bd737b08:     	mov	w0, #3
2bd737b0c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd737b10:     	mov	w21, #20
2bd737b14:     	movk	w21, #11174, lsl #16
2bd737b18:     	mov	w0, #20
2bd737b1c:     	movk	w0, #11174, lsl #16
2bd737b20:     	mov	x1, x20
2bd737b24:     	mov	w2, #1
2bd737b28:     	mov	x3, #0
2bd737b2c:     	mov	x4, #0
2bd737b30:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd737b34:     	adrp	x8, #229376
2bd737b38:     	add	x8, x8, #1104
2bd737b3c:     	ldr	w24, [x8, w28, uxtw #2]
2bd737b40:     	adrp	x0, #528384
2bd737b44:     	add	x0, x0, #1877
2bd737b48:     	mov	w1, #1
2bd737b4c:     	bl	0x2c00e63e0 <_vsnprintf+0x2c00e63e0>
2bd737b50:     	str	x0, [x19, #24]
2bd737b54:     	cbz	x0, 0x2bd737c50 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x254>
2bd737b58:     	adrp	x1, #528384
2bd737b5c:     	add	x1, x1, #2096
2bd737b60:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd737b64:     	cbz	x0, 0x2bd737d2c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x330>
2bd737b68:     	mov	x8, x0
2bd737b6c:     	mov	x0, x24
2bd737b70:     	mov	x1, x22
2bd737b74:     	mov	x2, x23
2bd737b78:     	<unknown>
2bd737b7c:     	str	x0, [x19, #32]
2bd737b80:     	cbnz	x0, 0x2bd737ef0 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4f4>
2bd737b84:     	mov	w0, #19
2bd737b88:     	mov	w1, #5
2bd737b8c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd737b90:     	cbz	w0, 0x2bd737ef0 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4f4>
2bd737b94:     	mov	w0, #19
2bd737b98:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737b9c:     	mov	x26, x0
2bd737ba0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737ba4:     	mov	x25, x0
2bd737ba8:     	mov	w0, #5
2bd737bac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737bb0:     	cbz	w26, 0x2bd737ea4 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4a8>
2bd737bb4:     	mov	x21, x23
2bd737bb8:     	mov	x27, x24
2bd737bbc:     	mov	x24, x22
2bd737bc0:     	mov	x26, x28
2bd737bc4:     	stp	x24, x21, [sp, #72]
2bd737bc8:     	stp	x20, x26, [sp, #56]
2bd737bcc:     	mov	w8, #89
2bd737bd0:     	adrp	x9, #466944
2bd737bd4:     	add	x9, x9, #2015
2bd737bd8:     	stp	x8, x19, [sp, #40]
2bd737bdc:     	adrp	x8, #532480
2bd737be0:     	add	x8, x8, #398
2bd737be4:     	stp	x8, x9, [sp, #24]
2bd737be8:     	str	x0, [sp, #16]
2bd737bec:     	mov	w8, #19
2bd737bf0:     	adrp	x0, #528384
2bd737bf4:     	add	x0, x0, #2269
2bd737bf8:     	stp	x25, x8, [sp]
2bd737bfc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737c00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737c04:     	mov	x25, x0
2bd737c08:     	mov	w0, #5
2bd737c0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737c10:     	stp	x24, x21, [sp, #72]
2bd737c14:     	mov	w21, #20
2bd737c18:     	movk	w21, #11174, lsl #16
2bd737c1c:     	mov	x24, x27
2bd737c20:     	stp	x20, x26, [sp, #56]
2bd737c24:     	mov	w8, #89
2bd737c28:     	stp	x8, x19, [sp, #40]
2bd737c2c:     	adrp	x8, #466944
2bd737c30:     	add	x9, x8, #2015
2bd737c34:     	adrp	x8, #532480
2bd737c38:     	add	x8, x8, #398
2bd737c3c:     	stp	x8, x9, [sp, #24]
2bd737c40:     	str	x0, [sp, #16]
2bd737c44:     	adrp	x1, #528384
2bd737c48:     	add	x1, x1, #2337
2bd737c4c:     	b	0x2bd737e08 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x40c>
2bd737c50:     	mov	w0, #19
2bd737c54:     	mov	w1, #5
2bd737c58:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd737c5c:     	cbz	w0, 0x2bd73841c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xa20>
2bd737c60:     	mov	w0, #19
2bd737c64:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737c68:     	mov	x26, x0
2bd737c6c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737c70:     	mov	x24, x0
2bd737c74:     	mov	w0, #5
2bd737c78:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737c7c:     	mov	x25, x0
2bd737c80:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737c84:     	cbz	w26, 0x2bd737e10 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x414>
2bd737c88:     	mov	x26, x23
2bd737c8c:     	stp	x26, x0, [sp, #80]
2bd737c90:     	mov	x27, x22
2bd737c94:     	mov	x21, x28
2bd737c98:     	stp	x21, x27, [sp, #64]
2bd737c9c:     	stp	x19, x20, [sp, #48]
2bd737ca0:     	mov	w8, #72
2bd737ca4:     	adrp	x9, #466944
2bd737ca8:     	add	x9, x9, #2015
2bd737cac:     	stp	x9, x8, [sp, #32]
2bd737cb0:     	adrp	x8, #532480
2bd737cb4:     	add	x8, x8, #398
2bd737cb8:     	stp	x25, x8, [sp, #16]
2bd737cbc:     	mov	w8, #19
2bd737cc0:     	adrp	x0, #528384
2bd737cc4:     	add	x0, x0, #1953
2bd737cc8:     	stp	x24, x8, [sp]
2bd737ccc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737cd0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737cd4:     	mov	x24, x0
2bd737cd8:     	mov	w0, #5
2bd737cdc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737ce0:     	mov	x25, x0
2bd737ce4:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737ce8:     	stp	x26, x0, [sp, #80]
2bd737cec:     	stp	x21, x27, [sp, #64]
2bd737cf0:     	mov	w21, #20
2bd737cf4:     	movk	w21, #11174, lsl #16
2bd737cf8:     	stp	x19, x20, [sp, #48]
2bd737cfc:     	mov	w8, #72
2bd737d00:     	str	x8, [sp, #40]
2bd737d04:     	adrp	x8, #466944
2bd737d08:     	add	x9, x8, #2015
2bd737d0c:     	adrp	x8, #532480
2bd737d10:     	add	x8, x8, #398
2bd737d14:     	stp	x8, x9, [sp, #24]
2bd737d18:     	str	x25, [sp, #16]
2bd737d1c:     	adrp	x1, #528384
2bd737d20:     	add	x1, x1, #2025
2bd737d24:     	mov	w8, #19
2bd737d28:     	b	0x2bd737e50 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x454>
2bd737d2c:     	mov	w0, #19
2bd737d30:     	mov	w1, #5
2bd737d34:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd737d38:     	cbz	w0, 0x2bd737ef0 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4f4>
2bd737d3c:     	mov	w0, #19
2bd737d40:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737d44:     	mov	x27, x0
2bd737d48:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737d4c:     	mov	x25, x0
2bd737d50:     	mov	w0, #5
2bd737d54:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737d58:     	mov	x26, x0
2bd737d5c:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737d60:     	cbz	w27, 0x2bd737e60 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x464>
2bd737d64:     	mov	x21, x23
2bd737d68:     	stp	x21, x0, [sp, #80]
2bd737d6c:     	mov	x27, x22
2bd737d70:     	stur	w24, [x29, #-84]
2bd737d74:     	mov	x24, x28
2bd737d78:     	stp	x24, x27, [sp, #64]
2bd737d7c:     	stp	x19, x20, [sp, #48]
2bd737d80:     	mov	w8, #81
2bd737d84:     	adrp	x9, #466944
2bd737d88:     	add	x9, x9, #2015
2bd737d8c:     	stp	x9, x8, [sp, #32]
2bd737d90:     	adrp	x8, #532480
2bd737d94:     	add	x8, x8, #398
2bd737d98:     	stp	x26, x8, [sp, #16]
2bd737d9c:     	mov	w8, #19
2bd737da0:     	adrp	x0, #528384
2bd737da4:     	add	x0, x0, #2116
2bd737da8:     	stp	x25, x8, [sp]
2bd737dac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737db0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737db4:     	mov	x25, x0
2bd737db8:     	mov	w0, #5
2bd737dbc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737dc0:     	mov	x26, x0
2bd737dc4:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737dc8:     	stp	x21, x0, [sp, #80]
2bd737dcc:     	mov	w21, #20
2bd737dd0:     	movk	w21, #11174, lsl #16
2bd737dd4:     	stp	x24, x27, [sp, #64]
2bd737dd8:     	ldur	w24, [x29, #-84]
2bd737ddc:     	stp	x19, x20, [sp, #48]
2bd737de0:     	mov	w8, #81
2bd737de4:     	str	x8, [sp, #40]
2bd737de8:     	adrp	x8, #466944
2bd737dec:     	add	x9, x8, #2015
2bd737df0:     	adrp	x8, #532480
2bd737df4:     	add	x8, x8, #398
2bd737df8:     	stp	x8, x9, [sp, #24]
2bd737dfc:     	str	x26, [sp, #16]
2bd737e00:     	adrp	x1, #528384
2bd737e04:     	add	x1, x1, #2193
2bd737e08:     	mov	w8, #19
2bd737e0c:     	b	0x2bd737ee4 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4e8>
2bd737e10:     	mov	x8, x23
2bd737e14:     	stp	x8, x0, [sp, #80]
2bd737e18:     	mov	x8, x22
2bd737e1c:     	mov	x9, x28
2bd737e20:     	stp	x9, x8, [sp, #64]
2bd737e24:     	stp	x19, x20, [sp, #48]
2bd737e28:     	mov	w8, #72
2bd737e2c:     	adrp	x9, #466944
2bd737e30:     	add	x9, x9, #2015
2bd737e34:     	stp	x9, x8, [sp, #32]
2bd737e38:     	adrp	x8, #532480
2bd737e3c:     	add	x8, x8, #398
2bd737e40:     	stp	x25, x8, [sp, #16]
2bd737e44:     	mov	w8, #19
2bd737e48:     	adrp	x1, #528384
2bd737e4c:     	add	x1, x1, #2025
2bd737e50:     	stp	x24, x8, [sp]
2bd737e54:     	mov	w0, #3
2bd737e58:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd737e5c:     	b	0x2bd73841c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xa20>
2bd737e60:     	mov	x8, x23
2bd737e64:     	stp	x8, x0, [sp, #80]
2bd737e68:     	mov	x8, x22
2bd737e6c:     	mov	x9, x28
2bd737e70:     	stp	x9, x8, [sp, #64]
2bd737e74:     	stp	x19, x20, [sp, #48]
2bd737e78:     	mov	w8, #81
2bd737e7c:     	adrp	x9, #466944
2bd737e80:     	add	x9, x9, #2015
2bd737e84:     	stp	x9, x8, [sp, #32]
2bd737e88:     	adrp	x8, #532480
2bd737e8c:     	add	x8, x8, #398
2bd737e90:     	stp	x26, x8, [sp, #16]
2bd737e94:     	mov	w8, #19
2bd737e98:     	adrp	x1, #528384
2bd737e9c:     	add	x1, x1, #2193
2bd737ea0:     	b	0x2bd737ee4 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x4e8>
2bd737ea4:     	mov	x8, x23
2bd737ea8:     	str	x8, [sp, #80]
2bd737eac:     	mov	x8, x22
2bd737eb0:     	mov	x9, x28
2bd737eb4:     	stp	x9, x8, [sp, #64]
2bd737eb8:     	stp	x19, x20, [sp, #48]
2bd737ebc:     	mov	w8, #89
2bd737ec0:     	adrp	x9, #466944
2bd737ec4:     	add	x9, x9, #2015
2bd737ec8:     	stp	x9, x8, [sp, #32]
2bd737ecc:     	adrp	x8, #532480
2bd737ed0:     	add	x8, x8, #398
2bd737ed4:     	stp	x0, x8, [sp, #16]
2bd737ed8:     	mov	w8, #19
2bd737edc:     	adrp	x1, #528384
2bd737ee0:     	add	x1, x1, #2337
2bd737ee4:     	stp	x25, x8, [sp]
2bd737ee8:     	mov	w0, #3
2bd737eec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd737ef0:     	ldr	x0, [x19, #24]
2bd737ef4:     	adrp	x1, #528384
2bd737ef8:     	add	x1, x1, #2404
2bd737efc:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd737f00:     	str	x0, [x19, #40]
2bd737f04:     	cbnz	x0, 0x2bd738038 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x63c>
2bd737f08:     	mov	w0, #19
2bd737f0c:     	mov	w1, #5
2bd737f10:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd737f14:     	cbz	w0, 0x2bd738038 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x63c>
2bd737f18:     	mov	w0, #19
2bd737f1c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737f20:     	mov	x27, x0
2bd737f24:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737f28:     	mov	x25, x0
2bd737f2c:     	mov	w0, #5
2bd737f30:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737f34:     	mov	x26, x0
2bd737f38:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737f3c:     	cbz	w27, 0x2bd737fec <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x5f0>
2bd737f40:     	mov	x21, x23
2bd737f44:     	stp	x21, x0, [sp, #80]
2bd737f48:     	stur	w24, [x29, #-84]
2bd737f4c:     	mov	x24, x22
2bd737f50:     	mov	x27, x28
2bd737f54:     	stp	x27, x24, [sp, #64]
2bd737f58:     	stp	x19, x20, [sp, #48]
2bd737f5c:     	mov	w8, #98
2bd737f60:     	adrp	x9, #466944
2bd737f64:     	add	x9, x9, #2015
2bd737f68:     	stp	x9, x8, [sp, #32]
2bd737f6c:     	adrp	x8, #532480
2bd737f70:     	add	x8, x8, #398
2bd737f74:     	stp	x26, x8, [sp, #16]
2bd737f78:     	mov	w8, #19
2bd737f7c:     	adrp	x0, #528384
2bd737f80:     	add	x0, x0, #2116
2bd737f84:     	stp	x25, x8, [sp]
2bd737f88:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737f8c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737f90:     	mov	x25, x0
2bd737f94:     	mov	w0, #5
2bd737f98:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737f9c:     	mov	x26, x0
2bd737fa0:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737fa4:     	stp	x21, x0, [sp, #80]
2bd737fa8:     	mov	w21, #20
2bd737fac:     	movk	w21, #11174, lsl #16
2bd737fb0:     	str	x24, [sp, #72]
2bd737fb4:     	ldur	w24, [x29, #-84]
2bd737fb8:     	stp	x20, x27, [sp, #56]
2bd737fbc:     	mov	w8, #98
2bd737fc0:     	stp	x8, x19, [sp, #40]
2bd737fc4:     	adrp	x8, #466944
2bd737fc8:     	add	x9, x8, #2015
2bd737fcc:     	adrp	x8, #532480
2bd737fd0:     	add	x8, x8, #398
2bd737fd4:     	stp	x8, x9, [sp, #24]
2bd737fd8:     	str	x26, [sp, #16]
2bd737fdc:     	adrp	x1, #528384
2bd737fe0:     	add	x1, x1, #2193
2bd737fe4:     	mov	w8, #19
2bd737fe8:     	b	0x2bd73802c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x630>
2bd737fec:     	mov	x8, x23
2bd737ff0:     	stp	x8, x0, [sp, #80]
2bd737ff4:     	mov	x8, x22
2bd737ff8:     	mov	x9, x28
2bd737ffc:     	stp	x9, x8, [sp, #64]
2bd738000:     	stp	x19, x20, [sp, #48]
2bd738004:     	mov	w8, #98
2bd738008:     	adrp	x9, #462848
2bd73800c:     	add	x9, x9, #2015
2bd738010:     	stp	x9, x8, [sp, #32]
2bd738014:     	adrp	x8, #528384
2bd738018:     	add	x8, x8, #398
2bd73801c:     	stp	x26, x8, [sp, #16]
2bd738020:     	mov	w8, #19
2bd738024:     	adrp	x1, #524288
2bd738028:     	add	x1, x1, #2193
2bd73802c:     	stp	x25, x8, [sp]
2bd738030:     	mov	w0, #3
2bd738034:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd738038:     	ldr	x0, [x19, #24]
2bd73803c:     	adrp	x1, #524288
2bd738040:     	add	x1, x1, #2430
2bd738044:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd738048:     	str	x0, [x19, #48]
2bd73804c:     	cbnz	x0, 0x2bd738180 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x784>
2bd738050:     	mov	w0, #19
2bd738054:     	mov	w1, #5
2bd738058:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd73805c:     	cbz	w0, 0x2bd738180 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x784>
2bd738060:     	mov	w0, #19
2bd738064:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd738068:     	mov	x27, x0
2bd73806c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738070:     	mov	x25, x0
2bd738074:     	mov	w0, #5
2bd738078:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd73807c:     	mov	x26, x0
2bd738080:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd738084:     	cbz	w27, 0x2bd738134 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x738>
2bd738088:     	mov	x21, x23
2bd73808c:     	stp	x21, x0, [sp, #80]
2bd738090:     	stur	w24, [x29, #-84]
2bd738094:     	mov	x24, x22
2bd738098:     	mov	x27, x28
2bd73809c:     	stp	x27, x24, [sp, #64]
2bd7380a0:     	stp	x19, x20, [sp, #48]
2bd7380a4:     	mov	w8, #106
2bd7380a8:     	adrp	x9, #462848
2bd7380ac:     	add	x9, x9, #2015
2bd7380b0:     	stp	x9, x8, [sp, #32]
2bd7380b4:     	adrp	x8, #528384
2bd7380b8:     	add	x8, x8, #398
2bd7380bc:     	stp	x26, x8, [sp, #16]
2bd7380c0:     	mov	w8, #19
2bd7380c4:     	adrp	x0, #524288
2bd7380c8:     	add	x0, x0, #2116
2bd7380cc:     	stp	x25, x8, [sp]
2bd7380d0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7380d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7380d8:     	mov	x25, x0
2bd7380dc:     	mov	w0, #5
2bd7380e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7380e4:     	mov	x26, x0
2bd7380e8:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd7380ec:     	stp	x21, x0, [sp, #80]
2bd7380f0:     	mov	w21, #20
2bd7380f4:     	movk	w21, #11174, lsl #16
2bd7380f8:     	str	x24, [sp, #72]
2bd7380fc:     	ldur	w24, [x29, #-84]
2bd738100:     	stp	x20, x27, [sp, #56]
2bd738104:     	mov	w8, #106
2bd738108:     	stp	x8, x19, [sp, #40]
2bd73810c:     	adrp	x8, #462848
2bd738110:     	add	x9, x8, #2015
2bd738114:     	adrp	x8, #528384
2bd738118:     	add	x8, x8, #398
2bd73811c:     	stp	x8, x9, [sp, #24]
2bd738120:     	str	x26, [sp, #16]
2bd738124:     	adrp	x1, #524288
2bd738128:     	add	x1, x1, #2193
2bd73812c:     	mov	w8, #19
2bd738130:     	b	0x2bd738174 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x778>
2bd738134:     	mov	x8, x23
2bd738138:     	stp	x8, x0, [sp, #80]
2bd73813c:     	mov	x8, x22
2bd738140:     	mov	x9, x28
2bd738144:     	stp	x9, x8, [sp, #64]
2bd738148:     	stp	x19, x20, [sp, #48]
2bd73814c:     	mov	w8, #106
2bd738150:     	adrp	x9, #462848
2bd738154:     	add	x9, x9, #2015
2bd738158:     	stp	x9, x8, [sp, #32]
2bd73815c:     	adrp	x8, #528384
2bd738160:     	add	x8, x8, #398
2bd738164:     	stp	x26, x8, [sp, #16]
2bd738168:     	mov	w8, #19
2bd73816c:     	adrp	x1, #524288
2bd738170:     	add	x1, x1, #2193
2bd738174:     	stp	x25, x8, [sp]
2bd738178:     	mov	w0, #3
2bd73817c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd738180:     	ldr	x0, [x19, #24]
2bd738184:     	adrp	x1, #524288
2bd738188:     	add	x1, x1, #2457
2bd73818c:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd738190:     	str	x0, [x19, #56]
2bd738194:     	cbnz	x0, 0x2bd7382c8 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x8cc>
2bd738198:     	mov	w0, #19
2bd73819c:     	mov	w1, #5
2bd7381a0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7381a4:     	cbz	w0, 0x2bd7382c8 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x8cc>
2bd7381a8:     	mov	w0, #19
2bd7381ac:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7381b0:     	mov	x27, x0
2bd7381b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7381b8:     	mov	x25, x0
2bd7381bc:     	mov	w0, #5
2bd7381c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7381c4:     	mov	x26, x0
2bd7381c8:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd7381cc:     	cbz	w27, 0x2bd73827c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x880>
2bd7381d0:     	mov	x21, x23
2bd7381d4:     	stp	x21, x0, [sp, #80]
2bd7381d8:     	stur	w24, [x29, #-84]
2bd7381dc:     	mov	x24, x22
2bd7381e0:     	mov	x27, x28
2bd7381e4:     	stp	x27, x24, [sp, #64]
2bd7381e8:     	stp	x19, x20, [sp, #48]
2bd7381ec:     	mov	w8, #114
2bd7381f0:     	adrp	x9, #462848
2bd7381f4:     	add	x9, x9, #2015
2bd7381f8:     	stp	x9, x8, [sp, #32]
2bd7381fc:     	adrp	x8, #528384
2bd738200:     	add	x8, x8, #398
2bd738204:     	stp	x26, x8, [sp, #16]
2bd738208:     	mov	w8, #19
2bd73820c:     	adrp	x0, #524288
2bd738210:     	add	x0, x0, #2116
2bd738214:     	stp	x25, x8, [sp]
2bd738218:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd73821c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738220:     	mov	x25, x0
2bd738224:     	mov	w0, #5
2bd738228:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd73822c:     	mov	x26, x0
2bd738230:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd738234:     	stp	x21, x0, [sp, #80]
2bd738238:     	mov	w21, #20
2bd73823c:     	movk	w21, #11174, lsl #16
2bd738240:     	str	x24, [sp, #72]
2bd738244:     	ldur	w24, [x29, #-84]
2bd738248:     	stp	x20, x27, [sp, #56]
2bd73824c:     	mov	w8, #114
2bd738250:     	stp	x8, x19, [sp, #40]
2bd738254:     	adrp	x8, #462848
2bd738258:     	add	x9, x8, #2015
2bd73825c:     	adrp	x8, #528384
2bd738260:     	add	x8, x8, #398
2bd738264:     	stp	x8, x9, [sp, #24]
2bd738268:     	str	x26, [sp, #16]
2bd73826c:     	adrp	x1, #524288
2bd738270:     	add	x1, x1, #2193
2bd738274:     	mov	w8, #19
2bd738278:     	b	0x2bd7382bc <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x8c0>
2bd73827c:     	mov	x8, x23
2bd738280:     	stp	x8, x0, [sp, #80]
2bd738284:     	mov	x8, x22
2bd738288:     	mov	x9, x28
2bd73828c:     	stp	x9, x8, [sp, #64]
2bd738290:     	stp	x19, x20, [sp, #48]
2bd738294:     	mov	w8, #114
2bd738298:     	adrp	x9, #462848
2bd73829c:     	add	x9, x9, #2015
2bd7382a0:     	stp	x9, x8, [sp, #32]
2bd7382a4:     	adrp	x8, #528384
2bd7382a8:     	add	x8, x8, #398
2bd7382ac:     	stp	x26, x8, [sp, #16]
2bd7382b0:     	mov	w8, #19
2bd7382b4:     	adrp	x1, #524288
2bd7382b8:     	add	x1, x1, #2193
2bd7382bc:     	stp	x25, x8, [sp]
2bd7382c0:     	mov	w0, #3
2bd7382c4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7382c8:     	ldr	x0, [x19, #24]
2bd7382cc:     	adrp	x1, #524288
2bd7382d0:     	add	x1, x1, #2487
2bd7382d4:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd7382d8:     	str	x0, [x19, #64]
2bd7382dc:     	cbnz	x0, 0x2bd738410 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xa14>
2bd7382e0:     	mov	w0, #19
2bd7382e4:     	mov	w1, #5
2bd7382e8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7382ec:     	cbz	w0, 0x2bd738410 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xa14>
2bd7382f0:     	mov	w0, #19
2bd7382f4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7382f8:     	mov	x27, x0
2bd7382fc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738300:     	mov	x25, x0
2bd738304:     	mov	w0, #5
2bd738308:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd73830c:     	mov	x26, x0
2bd738310:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd738314:     	cbz	w27, 0x2bd7383c4 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0x9c8>
2bd738318:     	mov	x21, x23
2bd73831c:     	stp	x21, x0, [sp, #80]
2bd738320:     	stur	w24, [x29, #-84]
2bd738324:     	mov	x24, x22
2bd738328:     	mov	x27, x28
2bd73832c:     	stp	x27, x24, [sp, #64]
2bd738330:     	stp	x19, x20, [sp, #48]
2bd738334:     	mov	w8, #122
2bd738338:     	adrp	x9, #462848
2bd73833c:     	add	x9, x9, #2015
2bd738340:     	stp	x9, x8, [sp, #32]
2bd738344:     	adrp	x8, #528384
2bd738348:     	add	x8, x8, #398
2bd73834c:     	stp	x26, x8, [sp, #16]
2bd738350:     	mov	w8, #19
2bd738354:     	adrp	x0, #524288
2bd738358:     	add	x0, x0, #2116
2bd73835c:     	stp	x25, x8, [sp]
2bd738360:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd738364:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738368:     	mov	x25, x0
2bd73836c:     	mov	w0, #5
2bd738370:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd738374:     	mov	x26, x0
2bd738378:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd73837c:     	stp	x21, x0, [sp, #80]
2bd738380:     	mov	w21, #20
2bd738384:     	movk	w21, #11174, lsl #16
2bd738388:     	str	x24, [sp, #72]
2bd73838c:     	ldur	w24, [x29, #-84]
2bd738390:     	stp	x20, x27, [sp, #56]
2bd738394:     	mov	w8, #122
2bd738398:     	stp	x8, x19, [sp, #40]
2bd73839c:     	adrp	x8, #462848
2bd7383a0:     	add	x9, x8, #2015
2bd7383a4:     	adrp	x8, #528384
2bd7383a8:     	add	x8, x8, #398
2bd7383ac:     	stp	x8, x9, [sp, #24]
2bd7383b0:     	str	x26, [sp, #16]
2bd7383b4:     	adrp	x1, #524288
2bd7383b8:     	add	x1, x1, #2193
2bd7383bc:     	mov	w8, #19
2bd7383c0:     	b	0x2bd738404 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xa08>
2bd7383c4:     	mov	x8, x23
2bd7383c8:     	stp	x8, x0, [sp, #80]
2bd7383cc:     	mov	x8, x22
2bd7383d0:     	mov	x9, x28
2bd7383d4:     	stp	x9, x8, [sp, #64]
2bd7383d8:     	stp	x19, x20, [sp, #48]
2bd7383dc:     	mov	w8, #122
2bd7383e0:     	adrp	x9, #462848
2bd7383e4:     	add	x9, x9, #2015
2bd7383e8:     	stp	x9, x8, [sp, #32]
2bd7383ec:     	adrp	x8, #528384
2bd7383f0:     	add	x8, x8, #398
2bd7383f4:     	stp	x26, x8, [sp, #16]
2bd7383f8:     	mov	w8, #19
2bd7383fc:     	adrp	x1, #524288
2bd738400:     	add	x1, x1, #2193
2bd738404:     	stp	x25, x8, [sp]
2bd738408:     	mov	w0, #3
2bd73840c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd738410:     	str	x20, [x19]
2bd738414:     	stp	w28, w22, [x19, #8]
2bd738418:     	stp	w23, w24, [x19, #16]
2bd73841c:     	add	w0, w21, #4
2bd738420:     	mov	x1, x20
2bd738424:     	mov	w2, #1
2bd738428:     	mov	x3, #0
2bd73842c:     	mov	x4, #0
2bd738430:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd738434:     	mov	w0, #19
2bd738438:     	mov	w1, #6
2bd73843c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd738440:     	cbz	w0, 0x2bd73850c <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xb10>
2bd738444:     	mov	w0, #19
2bd738448:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd73844c:     	mov	x25, x0
2bd738450:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738454:     	mov	x24, x0
2bd738458:     	mov	w0, #6
2bd73845c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd738460:     	cbz	w25, 0x2bd7384d0 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xad4>
2bd738464:     	stp	x23, xzr, [sp, #72]
2bd738468:     	stp	x28, x22, [sp, #56]
2bd73846c:     	stp	x19, x20, [sp, #40]
2bd738470:     	adrp	x25, #462848
2bd738474:     	add	x25, x25, #2015
2bd738478:     	adrp	x26, #528384
2bd73847c:     	add	x26, x26, #398
2bd738480:     	stp	x26, x25, [sp, #24]
2bd738484:     	str	x0, [sp, #16]
2bd738488:     	mov	w27, #19
2bd73848c:     	adrp	x0, #524288
2bd738490:     	add	x0, x0, #2516
2bd738494:     	stp	x24, x27, [sp]
2bd738498:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd73849c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7384a0:     	mov	x21, x0
2bd7384a4:     	mov	w0, #6
2bd7384a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7384ac:     	stp	x23, xzr, [sp, #72]
2bd7384b0:     	stp	x28, x22, [sp, #56]
2bd7384b4:     	stp	x19, x20, [sp, #40]
2bd7384b8:     	stp	x26, x25, [sp, #24]
2bd7384bc:     	stp	x27, x0, [sp, #8]
2bd7384c0:     	adrp	x1, #524288
2bd7384c4:     	add	x1, x1, #2565
2bd7384c8:     	str	x21, [sp]
2bd7384cc:     	b	0x2bd738504 <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii+0xb08>
2bd7384d0:     	stp	x23, xzr, [sp, #72]
2bd7384d4:     	stp	x28, x22, [sp, #56]
2bd7384d8:     	stp	x19, x20, [sp, #40]
2bd7384dc:     	adrp	x8, #462848
2bd7384e0:     	add	x9, x8, #2015
2bd7384e4:     	adrp	x8, #528384
2bd7384e8:     	add	x8, x8, #398
2bd7384ec:     	stp	x8, x9, [sp, #24]
2bd7384f0:     	mov	w8, #19
2bd7384f4:     	adrp	x1, #524288
2bd7384f8:     	add	x1, x1, #2565
2bd7384fc:     	stp	x8, x0, [sp, #8]
2bd738500:     	str	x24, [sp]
2bd738504:     	mov	w0, #3
2bd738508:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd73850c:     	mov	w0, #0
2bd738510:     	ldp	x29, x30, [sp, #192]
2bd738514:     	ldp	x20, x19, [sp, #176]
2bd738518:     	ldp	x22, x21, [sp, #160]
2bd73851c:     	ldp	x24, x23, [sp, #144]
2bd738520:     	ldp	x26, x25, [sp, #128]
2bd738524:     	ldp	x28, x27, [sp, #112]
2bd738528:     	add	sp, sp, #208
2bd73852c:     	<unknown>

