### 00000002bd675dd0
00000002bd675dd0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC>:
2bd675dd0:     	hint	#27
2bd675dd4:     	sub	sp, sp, #144
2bd675dd8:     	stp	x26, x25, [sp, #64]
2bd675ddc:     	stp	x24, x23, [sp, #80]
2bd675de0:     	stp	x22, x21, [sp, #96]
2bd675de4:     	stp	x20, x19, [sp, #112]
2bd675de8:     	stp	x29, x30, [sp, #128]
2bd675dec:     	add	x29, sp, #128
2bd675df0:     	mov	x19, x0
2bd675df4:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd675df8:     	ldr	w8, [x0, #900]
2bd675dfc:     	cmp	w8, #3
2bd675e00:     	b.hi	0x2bd675e08 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x38>
2bd675e04:     	str	w8, [x19, #1952]
2bd675e08:     	ldr	w8, [x0, #896]
2bd675e0c:     	tbnz	w8, #31, 0x2bd675e14 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x44>
2bd675e10:     	str	w8, [x19, #1948]
2bd675e14:     	ldr	w8, [x0, #908]
2bd675e18:     	cmp	w8, #1
2bd675e1c:     	b.lt	0x2bd675e24 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x54>
2bd675e20:     	str	w8, [x19, #1984]
2bd675e24:     	mov	w8, #28692
2bd675e28:     	ldr	w9, [x0, #944]
2bd675e2c:     	cmp	w9, #1
2bd675e30:     	b.lt	0x2bd675e38 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x68>
2bd675e34:     	str	w9, [x19, #2004]
2bd675e38:     	ldr	w9, [x0, #948]
2bd675e3c:     	cmp	w9, #1
2bd675e40:     	b.lt	0x2bd675e48 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x78>
2bd675e44:     	str	w9, [x19, #2008]
2bd675e48:     	add	x22, x19, x8
2bd675e4c:     	ldr	w8, [x0, #952]
2bd675e50:     	cmp	w8, #1
2bd675e54:     	b.lt	0x2bd675e5c <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x8c>
2bd675e58:     	str	w8, [x19, #2012]
2bd675e5c:     	ldr	w8, [x19, #1952]
2bd675e60:     	cmp	w8, #1
2bd675e64:     	b.lt	0x2bd675f1c <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x14c>
2bd675e68:     	ldr	w8, [x19, #1748]
2bd675e6c:     	cmp	w8, #20
2bd675e70:     	b.eq	0x2bd675e80 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0xb0>
2bd675e74:     	ldr	x8, [x19, #688]
2bd675e78:     	orr	x8, x8, #0x1000
2bd675e7c:     	str	x8, [x19, #688]
2bd675e80:     	mov	w0, #30
2bd675e84:     	mov	w1, #6
2bd675e88:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd675e8c:     	cbz	w0, 0x2bd675fe4 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x214>
2bd675e90:     	add	x8, x19, #19, lsl #12
2bd675e94:     	add	x23, x8, #204
2bd675e98:     	mov	w0, #30
2bd675e9c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675ea0:     	mov	x21, x0
2bd675ea4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675ea8:     	mov	x20, x0
2bd675eac:     	mov	w0, #6
2bd675eb0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675eb4:     	ldr	w8, [x19, #1952]
2bd675eb8:     	ldr	w9, [x23]
2bd675ebc:     	cbz	w21, 0x2bd675f9c <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x1cc>
2bd675ec0:     	stp	x8, x9, [sp, #40]
2bd675ec4:     	mov	w21, #5847
2bd675ec8:     	adrp	x24, #1282048
2bd675ecc:     	add	x24, x24, #244
2bd675ed0:     	stp	x24, x21, [sp, #24]
2bd675ed4:     	str	x0, [sp, #16]
2bd675ed8:     	mov	w25, #30
2bd675edc:     	adrp	x0, #1191936
2bd675ee0:     	add	x0, x0, #145
2bd675ee4:     	stp	x20, x25, [sp]
2bd675ee8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd675eec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675ef0:     	mov	x20, x0
2bd675ef4:     	mov	w0, #6
2bd675ef8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675efc:     	ldr	w8, [x19, #1952]
2bd675f00:     	ldr	w9, [x23]
2bd675f04:     	stp	x8, x9, [sp, #40]
2bd675f08:     	stp	x24, x21, [sp, #24]
2bd675f0c:     	stp	x25, x0, [sp, #8]
2bd675f10:     	adrp	x1, #1191936
2bd675f14:     	add	x1, x1, #231
2bd675f18:     	b	0x2bd675fc0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x1f0>
2bd675f1c:     	adrp	x8, #1011712
2bd675f20:     	ldr	d0, [x8, #3640]
2bd675f24:     	str	d0, [x19, #1952]
2bd675f28:     	mov	w8, #1
2bd675f2c:     	str	w8, [x19, #1984]
2bd675f30:     	ldr	w8, [x19, #1936]
2bd675f34:     	and	w8, w8, #0xfffffbff
2bd675f38:     	str	w8, [x19, #1936]
2bd675f3c:     	mov	w0, #30
2bd675f40:     	mov	w1, #6
2bd675f44:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd675f48:     	cbz	w0, 0x2bd675fe4 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x214>
2bd675f4c:     	mov	w0, #30
2bd675f50:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675f54:     	mov	x21, x0
2bd675f58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675f5c:     	mov	x20, x0
2bd675f60:     	mov	w0, #6
2bd675f64:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675f68:     	cbz	w21, 0x2bd675fc8 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x1f8>
2bd675f6c:     	mov	w21, #30
2bd675f70:     	stp	x21, x0, [sp, #8]
2bd675f74:     	str	x20, [sp]
2bd675f78:     	adrp	x0, #1191936
2bd675f7c:     	add	x0, x0, #1049
2bd675f80:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd675f84:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675f88:     	mov	x20, x0
2bd675f8c:     	mov	w0, #6
2bd675f90:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675f94:     	stp	x21, x0, [sp, #8]
2bd675f98:     	b	0x2bd675fd0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x200>
2bd675f9c:     	stp	x8, x9, [sp, #40]
2bd675fa0:     	mov	w9, #5847
2bd675fa4:     	adrp	x8, #1282048
2bd675fa8:     	add	x8, x8, #244
2bd675fac:     	stp	x8, x9, [sp, #24]
2bd675fb0:     	mov	w8, #30
2bd675fb4:     	adrp	x1, #1191936
2bd675fb8:     	add	x1, x1, #231
2bd675fbc:     	stp	x8, x0, [sp, #8]
2bd675fc0:     	str	x20, [sp]
2bd675fc4:     	b	0x2bd675fdc <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x20c>
2bd675fc8:     	mov	w8, #30
2bd675fcc:     	stp	x8, x0, [sp, #8]
2bd675fd0:     	str	x20, [sp]
2bd675fd4:     	adrp	x1, #1191936
2bd675fd8:     	add	x1, x1, #1099
2bd675fdc:     	mov	w0, #3
2bd675fe0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd675fe4:     	ldr	w8, [x19, #1760]
2bd675fe8:     	sub	w8, w8, #26
2bd675fec:     	str	w8, [x22]
2bd675ff0:     	ldrb	w8, [x19, #2038]
2bd675ff4:     	tbz	w8, #0, 0x2bd676004 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x234>
2bd675ff8:     	mov	w8, #1
2bd675ffc:     	strb	w8, [x22, #6]
2bd676000:     	strb	wzr, [x19, #2185]
2bd676004:     	ldr	x8, [x19, #688]
2bd676008:     	tbz	w8, #9, 0x2bd676064 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC+0x294>
2bd67600c:     	mov	w9, #3
2bd676010:     	str	w9, [x19, #1748]
2bd676014:     	orr	x8, x8, #0x1000
2bd676018:     	str	x8, [x19, #688]
2bd67601c:     	str	wzr, [x19, #2160]
2bd676020:     	str	wzr, [x19, #2056]
2bd676024:     	ldr	w8, [x19, #1936]
2bd676028:     	and	w8, w8, #0xfffffbff
2bd67602c:     	str	w8, [x19, #1936]
2bd676030:     	strb	wzr, [x22, #6]
2bd676034:     	ldr	w8, [x19, #14596]
2bd676038:     	lsl	w9, w8, #1
2bd67603c:     	sub	w8, w9, w8, lsl #3
2bd676040:     	str	w8, [x19, #2052]
2bd676044:     	str	w8, [x19, #2048]
2bd676048:     	str	w8, [x19, #1768]
2bd67604c:     	str	w8, [x19, #1764]
2bd676050:     	str	w8, [x19, #1760]
2bd676054:     	ldr	x8, [x19, #2048]
2bd676058:     	str	x8, [x19, #1848]
2bd67605c:     	str	wzr, [x19, #2036]
2bd676060:     	str	wzr, [x19, #2244]
2bd676064:     	ldp	x29, x30, [sp, #128]
2bd676068:     	ldp	x20, x19, [sp, #112]
2bd67606c:     	ldp	x22, x21, [sp, #96]
2bd676070:     	ldp	x24, x23, [sp, #80]
2bd676074:     	ldp	x26, x25, [sp, #64]
2bd676078:     	add	sp, sp, #144
2bd67607c:     	<unknown>
### 00000002bd63bccc
00000002bd63bccc <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy>:
2bd63bccc:     	hint	#27
2bd63bcd0:     	sub	sp, sp, #176
2bd63bcd4:     	stp	x28, x27, [sp, #80]
2bd63bcd8:     	stp	x26, x25, [sp, #96]
2bd63bcdc:     	stp	x24, x23, [sp, #112]
2bd63bce0:     	stp	x22, x21, [sp, #128]
2bd63bce4:     	stp	x20, x19, [sp, #144]
2bd63bce8:     	stp	x29, x30, [sp, #160]
2bd63bcec:     	add	x29, sp, #160
2bd63bcf0:     	mov	x20, x1
2bd63bcf4:     	mov	x19, x0
2bd63bcf8:     	add	x8, x0, #17, lsl #12
2bd63bcfc:     	add	x26, x8, #3244
2bd63bd00:     	add	x25, x0, #776
2bd63bd04:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63bd08:     	mov	x21, x0
2bd63bd0c:     	mov	w0, #12
2bd63bd10:     	mov	w1, #6
2bd63bd14:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63bd18:     	cbz	w0, 0x2bd63bdac <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0xe0>
2bd63bd1c:     	mov	w0, #12
2bd63bd20:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63bd24:     	mov	x23, x0
2bd63bd28:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63bd2c:     	mov	x22, x0
2bd63bd30:     	mov	w0, #6
2bd63bd34:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63bd38:     	cbz	w23, 0x2bd63bd80 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0xb4>
2bd63bd3c:     	stp	x19, x20, [sp, #32]
2bd63bd40:     	adrp	x23, #1503232
2bd63bd44:     	add	x23, x23, #3264
2bd63bd48:     	stp	x0, x23, [sp, #16]
2bd63bd4c:     	mov	w24, #12
2bd63bd50:     	stp	x22, x24, [sp]
2bd63bd54:     	adrp	x0, #1417216
2bd63bd58:     	add	x0, x0, #540
2bd63bd5c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63bd60:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63bd64:     	mov	x22, x0
2bd63bd68:     	mov	w0, #6
2bd63bd6c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63bd70:     	stp	x19, x20, [sp, #32]
2bd63bd74:     	stp	x0, x23, [sp, #16]
2bd63bd78:     	str	x24, [sp, #8]
2bd63bd7c:     	b	0x2bd63bd98 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0xcc>
2bd63bd80:     	stp	x19, x20, [sp, #32]
2bd63bd84:     	adrp	x8, #1503232
2bd63bd88:     	add	x8, x8, #3264
2bd63bd8c:     	stp	x0, x8, [sp, #16]
2bd63bd90:     	mov	w8, #12
2bd63bd94:     	str	x8, [sp, #8]
2bd63bd98:     	str	x22, [sp]
2bd63bd9c:     	adrp	x1, #1417216
2bd63bda0:     	add	x1, x1, #576
2bd63bda4:     	mov	w0, #3
2bd63bda8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63bdac:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd63bdb0:     	mov	x24, x0
2bd63bdb4:     	str	wzr, [x19, #2540]
2bd63bdb8:     	mov	w8, #2
2bd63bdbc:     	str	w8, [x26]
2bd63bdc0:     	mov	w8, #-1
2bd63bdc4:     	str	w8, [x19, #1952]
2bd63bdc8:     	mov	w8, #1
2bd63bdcc:     	str	w8, [x19, #792]
2bd63bdd0:     	adrp	x8, #1261568
2bd63bdd4:     	ldr	q0, [x8, #16]
2bd63bdd8:     	str	q0, [x25]
2bd63bddc:     	ldr	w8, [x0, #412]
2bd63bde0:     	str	w8, [x19, #728]
2bd63bde4:     	ldr	w8, [x19, #32]
2bd63bde8:     	and	w9, w20, #0x800
2bd63bdec:     	orr	w0, w8, w9
2bd63bdf0:     	add	x2, x19, #136
2bd63bdf4:     	mov	w1, #2
2bd63bdf8:     	bl	0x2bd60c41c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv>
2bd63bdfc:     	cbz	w0, 0x2bd63be98 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x1cc>
2bd63be00:     	mov	x22, x0
2bd63be04:     	mov	w0, #12
2bd63be08:     	mov	w1, #4
2bd63be0c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63be10:     	cbz	w0, 0x2bd63c064 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x398>
2bd63be14:     	mov	w0, #12
2bd63be18:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63be1c:     	mov	x24, x0
2bd63be20:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63be24:     	mov	x23, x0
2bd63be28:     	mov	w0, #4
2bd63be2c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63be30:     	cbz	w24, 0x2bd63c024 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x358>
2bd63be34:     	stp	xzr, x22, [sp, #56]
2bd63be38:     	adrp	x24, #1404928
2bd63be3c:     	add	x24, x24, #3586
2bd63be40:     	mov	w25, #9483
2bd63be44:     	stp	x24, x19, [sp, #40]
2bd63be48:     	adrp	x27, #1503232
2bd63be4c:     	add	x27, x27, #3264
2bd63be50:     	stp	x27, x25, [sp, #24]
2bd63be54:     	str	x0, [sp, #16]
2bd63be58:     	mov	w28, #12
2bd63be5c:     	adrp	x0, #1503232
2bd63be60:     	add	x0, x0, #3288
2bd63be64:     	stp	x23, x28, [sp]
2bd63be68:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63be6c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63be70:     	mov	x23, x0
2bd63be74:     	mov	w0, #4
2bd63be78:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63be7c:     	stp	xzr, x22, [sp, #56]
2bd63be80:     	stp	x24, x19, [sp, #40]
2bd63be84:     	stp	x27, x25, [sp, #24]
2bd63be88:     	stp	x28, x0, [sp, #8]
2bd63be8c:     	adrp	x1, #1503232
2bd63be90:     	add	x1, x1, #3345
2bd63be94:     	b	0x2bd63c058 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x38c>
2bd63be98:     	mov	x22, #25569
2bd63be9c:     	movk	x22, #11526, lsl #16
2bd63bea0:     	movk	x22, #3136, lsl #32
2bd63bea4:     	movk	x22, #258, lsl #48
2bd63bea8:     	ldr	x0, [x19, #136]
2bd63beac:     	bl	0x2bd60d278 <__Z22AVE_USL_Drv_GetDevInfoPv>
2bd63beb0:     	str	x0, [x19, #72]
2bd63beb4:     	bl	0x2bd60d284 <__ZNK11AVE_DevInfo8GetDevIDEv>
2bd63beb8:     	str	w0, [x19, #80]
2bd63bebc:     	ldr	x0, [x19, #72]
2bd63bec0:     	bl	0x2bd60d270 <__ZNK11AVE_DevInfo14GetDevRevisionEv>
2bd63bec4:     	str	w0, [x19, #84]
2bd63bec8:     	ldr	x0, [x19, #136]
2bd63becc:     	bl	0x2bd60d264 <__Z23AVE_USL_Drv_GetClientIDPv>
2bd63bed0:     	str	x0, [x19, #64]
2bd63bed4:     	ldr	w0, [x19, #80]
2bd63bed8:     	bl	0x2bd5fae8c <_AVE_DevCap_Find>
2bd63bedc:     	ldr	w8, [x0, #4]
2bd63bee0:     	str	w8, [x19, #88]
2bd63bee4:     	ldr	x23, [x19, #64]
2bd63bee8:     	add	x8, x19, #18, lsl #12
2bd63beec:     	add	x0, x8, #664
2bd63bef0:     	mov	x1, x23
2bd63bef4:     	bl	0x2bd6483fc <__Z22AVE_Prop_Cfg_HEVC_InitP20_S_AVE_Prop_Cfg_HEVCy>
2bd63bef8:     	mov	w0, #80
2bd63befc:     	mov	x1, x22
2bd63bf00:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd63bf04:     	mov	x25, x0
2bd63bf08:     	bl	0x2bd6486d4 <__ZN7AVE_FPSC1Ev>
2bd63bf0c:     	stur	x25, [x26, #68]
2bd63bf10:     	mov	x0, x25
2bd63bf14:     	mov	x1, x23
2bd63bf18:     	mov	w2, #30
2bd63bf1c:     	mov	w3, #0
2bd63bf20:     	mov	w4, #0
2bd63bf24:     	bl	0x2bd647f34 <__ZN7AVE_FPS4InitEyiii>
2bd63bf28:     	ldr	x0, [x19, #64]
2bd63bf2c:     	ldr	w1, [x24, #1552]
2bd63bf30:     	add	x2, x26, #76
2bd63bf34:     	bl	0x2bd60b6f0 <__Z20AVE_TimeStats_CreateyiPP16_S_AVE_TimeStats>
2bd63bf38:     	ldur	x0, [x26, #76]
2bd63bf3c:     	mov	w1, #0
2bd63bf40:     	mov	x2, x21
2bd63bf44:     	bl	0x2bd5fb43c <__Z26AVE_TimeStats_AddStartTimeP16_S_AVE_TimeStats20_E_AVE_TimeStats_Posx>
2bd63bf48:     	ldr	x0, [x19, #64]
2bd63bf4c:     	add	x8, x19, #17, lsl #12
2bd63bf50:     	add	x1, x8, #3328
2bd63bf54:     	bl	0x2bd60bbb0 <__Z15AVE_Dump_CreateyPP11_S_AVE_Dump>
2bd63bf58:     	mov	w8, #30565
2bd63bf5c:     	str	w8, [x26, #8]
2bd63bf60:     	ldr	w0, [x19, #80]
2bd63bf64:     	ldr	x1, [x19, #64]
2bd63bf68:     	ldr	w2, [x26, #1524]
2bd63bf6c:     	add	x4, x19, #96
2bd63bf70:     	mov	w3, #3
2bd63bf74:     	bl	0x2bd63c68c <__Z28AVE_Prop_HEVC_CreatePropDict12_E_AVE_DevIDyiiPPK14__CFDictionary>
2bd63bf78:     	cbz	w0, 0x2bd63c0cc <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x400>
2bd63bf7c:     	mov	x22, x0
2bd63bf80:     	mov	w0, #12
2bd63bf84:     	mov	w1, #4
2bd63bf88:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63bf8c:     	cbz	w0, 0x2bd63c068 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x39c>
2bd63bf90:     	mov	w0, #12
2bd63bf94:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63bf98:     	mov	x25, x0
2bd63bf9c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63bfa0:     	mov	x24, x0
2bd63bfa4:     	mov	w0, #4
2bd63bfa8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63bfac:     	cbz	w25, 0x2bd63c22c <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x560>
2bd63bfb0:     	mov	x25, x22
2bd63bfb4:     	stp	x23, x25, [sp, #56]
2bd63bfb8:     	adrp	x8, #1404928
2bd63bfbc:     	add	x8, x8, #3586
2bd63bfc0:     	mov	w9, #9521
2bd63bfc4:     	stp	x8, x19, [sp, #40]
2bd63bfc8:     	adrp	x27, #1503232
2bd63bfcc:     	add	x27, x27, #3264
2bd63bfd0:     	stp	x27, x9, [sp, #24]
2bd63bfd4:     	str	x0, [sp, #16]
2bd63bfd8:     	mov	w28, #12
2bd63bfdc:     	adrp	x0, #1417216
2bd63bfe0:     	add	x0, x0, #722
2bd63bfe4:     	stp	x24, x28, [sp]
2bd63bfe8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63bfec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63bff0:     	mov	x24, x0
2bd63bff4:     	mov	w0, #4
2bd63bff8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63bffc:     	stp	x23, x25, [sp, #56]
2bd63c000:     	adrp	x8, #1400832
2bd63c004:     	add	x8, x8, #3586
2bd63c008:     	stp	x8, x19, [sp, #40]
2bd63c00c:     	mov	w8, #9521
2bd63c010:     	stp	x27, x8, [sp, #24]
2bd63c014:     	stp	x28, x0, [sp, #8]
2bd63c018:     	adrp	x1, #1413120
2bd63c01c:     	add	x1, x1, #796
2bd63c020:     	b	0x2bd63c260 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x594>
2bd63c024:     	mov	x8, x22
2bd63c028:     	stp	xzr, x8, [sp, #56]
2bd63c02c:     	adrp	x8, #1400832
2bd63c030:     	add	x8, x8, #3586
2bd63c034:     	mov	w9, #9483
2bd63c038:     	stp	x8, x19, [sp, #40]
2bd63c03c:     	adrp	x8, #1499136
2bd63c040:     	add	x8, x8, #3264
2bd63c044:     	stp	x8, x9, [sp, #24]
2bd63c048:     	mov	w8, #12
2bd63c04c:     	adrp	x1, #1499136
2bd63c050:     	add	x1, x1, #3345
2bd63c054:     	stp	x8, x0, [sp, #8]
2bd63c058:     	str	x23, [sp]
2bd63c05c:     	mov	w0, #3
2bd63c060:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63c064:     	mov	x23, #0
2bd63c068:     	add	x1, x19, #96
2bd63c06c:     	mov	w0, #3
2bd63c070:     	bl	0x2bd6e1ca8 <__Z29AVE_Prop_HEVC_DestroyPropDictiPPK14__CFDictionary>
2bd63c074:     	ldur	x0, [x26, #68]
2bd63c078:     	cbz	x0, 0x2bd63c098 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x3cc>
2bd63c07c:     	bl	0x2bd66f624 <__ZN7AVE_FPSD1Ev>
2bd63c080:     	mov	x1, #25569
2bd63c084:     	movk	x1, #11526, lsl #16
2bd63c088:     	movk	x1, #3136, lsl #32
2bd63c08c:     	movk	x1, #258, lsl #48
2bd63c090:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd63c094:     	stur	xzr, [x26, #68]
2bd63c098:     	ldur	x0, [x26, #100]
2bd63c09c:     	cbz	x0, 0x2bd63c0c4 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x3f8>
2bd63c0a0:     	bl	0x2bd649528 <__ZN7AVE_SEID1Ev>
2bd63c0a4:     	mov	x1, #20947
2bd63c0a8:     	movk	x1, #7435, lsl #16
2bd63c0ac:     	movk	x1, #3136, lsl #32
2bd63c0b0:     	movk	x1, #266, lsl #48
2bd63c0b4:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd63c0b8:     	mov	w24, #0
2bd63c0bc:     	stur	xzr, [x26, #100]
2bd63c0c0:     	b	0x2bd63c120 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x454>
2bd63c0c4:     	mov	w24, #0
2bd63c0c8:     	b	0x2bd63c120 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x454>
2bd63c0cc:     	mov	x22, #20947
2bd63c0d0:     	movk	x22, #7435, lsl #16
2bd63c0d4:     	movk	x22, #3136, lsl #32
2bd63c0d8:     	movk	x22, #266, lsl #48
2bd63c0dc:     	ldr	x8, [x19, #688]
2bd63c0e0:     	orr	x8, x8, x20
2bd63c0e4:     	str	x8, [x19, #688]
2bd63c0e8:     	mov	w0, #80
2bd63c0ec:     	mov	x1, x22
2bd63c0f0:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd63c0f4:     	mov	x24, x0
2bd63c0f8:     	bl	0x2bd63c648 <__ZN7AVE_SEIC1Ev>
2bd63c0fc:     	stur	x24, [x26, #100]
2bd63c100:     	ldur	x22, [x26, #76]
2bd63c104:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63c108:     	mov	x2, x0
2bd63c10c:     	mov	x0, x22
2bd63c110:     	mov	w1, #0
2bd63c114:     	bl	0x2bd5fbf24 <__Z24AVE_TimeStats_AddEndTimeP16_S_AVE_TimeStats20_E_AVE_TimeStats_Posx>
2bd63c118:     	mov	w22, #0
2bd63c11c:     	mov	w24, #1
2bd63c120:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63c124:     	sub	x26, x0, x21
2bd63c128:     	mov	w8, #16960
2bd63c12c:     	movk	w8, #15, lsl #16
2bd63c130:     	cmp	x26, x8
2bd63c134:     	mov	w8, #5
2bd63c138:     	cinc	w8, w8, lt
2bd63c13c:     	cmp	w24, #0
2bd63c140:     	mov	w9, #4
2bd63c144:     	csel	w21, w8, w9, ne
2bd63c148:     	mov	w0, #12
2bd63c14c:     	mov	x1, x21
2bd63c150:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63c154:     	cbz	w0, 0x2bd63c208 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x53c>
2bd63c158:     	mov	w0, #12
2bd63c15c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63c160:     	mov	x25, x0
2bd63c164:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63c168:     	mov	x24, x0
2bd63c16c:     	mov	x0, x21
2bd63c170:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63c174:     	cbz	w25, 0x2bd63c1d4 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x508>
2bd63c178:     	mov	x25, x22
2bd63c17c:     	stp	x26, x25, [sp, #56]
2bd63c180:     	stp	x20, x23, [sp, #40]
2bd63c184:     	adrp	x27, #1499136
2bd63c188:     	add	x27, x27, #3264
2bd63c18c:     	stp	x27, x19, [sp, #24]
2bd63c190:     	str	x0, [sp, #16]
2bd63c194:     	mov	w28, #12
2bd63c198:     	adrp	x0, #1413120
2bd63c19c:     	add	x0, x0, #869
2bd63c1a0:     	stp	x24, x28, [sp]
2bd63c1a4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63c1a8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63c1ac:     	mov	x24, x0
2bd63c1b0:     	mov	x0, x21
2bd63c1b4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63c1b8:     	stp	x26, x25, [sp, #56]
2bd63c1bc:     	stp	x20, x23, [sp, #40]
2bd63c1c0:     	stp	x27, x19, [sp, #24]
2bd63c1c4:     	stp	x28, x0, [sp, #8]
2bd63c1c8:     	adrp	x1, #1413120
2bd63c1cc:     	add	x1, x1, #917
2bd63c1d0:     	b	0x2bd63c1fc <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x530>
2bd63c1d4:     	mov	x8, x22
2bd63c1d8:     	stp	x26, x8, [sp, #56]
2bd63c1dc:     	stp	x20, x23, [sp, #40]
2bd63c1e0:     	adrp	x8, #1499136
2bd63c1e4:     	add	x8, x8, #3264
2bd63c1e8:     	stp	x8, x19, [sp, #24]
2bd63c1ec:     	mov	w8, #12
2bd63c1f0:     	adrp	x1, #1413120
2bd63c1f4:     	add	x1, x1, #917
2bd63c1f8:     	stp	x8, x0, [sp, #8]
2bd63c1fc:     	str	x24, [sp]
2bd63c200:     	mov	w0, #3
2bd63c204:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63c208:     	mov	x0, x22
2bd63c20c:     	ldp	x29, x30, [sp, #160]
2bd63c210:     	ldp	x20, x19, [sp, #144]
2bd63c214:     	ldp	x22, x21, [sp, #128]
2bd63c218:     	ldp	x24, x23, [sp, #112]
2bd63c21c:     	ldp	x26, x25, [sp, #96]
2bd63c220:     	ldp	x28, x27, [sp, #80]
2bd63c224:     	add	sp, sp, #176
2bd63c228:     	<unknown>
2bd63c22c:     	mov	x8, x22
2bd63c230:     	stp	x23, x8, [sp, #56]
2bd63c234:     	adrp	x8, #1400832
2bd63c238:     	add	x8, x8, #3586
2bd63c23c:     	mov	w9, #9521
2bd63c240:     	stp	x8, x19, [sp, #40]
2bd63c244:     	adrp	x8, #1499136
2bd63c248:     	add	x8, x8, #3264
2bd63c24c:     	stp	x8, x9, [sp, #24]
2bd63c250:     	mov	w8, #12
2bd63c254:     	adrp	x1, #1413120
2bd63c258:     	add	x1, x1, #796
2bd63c25c:     	stp	x8, x0, [sp, #8]
2bd63c260:     	str	x24, [sp]
2bd63c264:     	mov	w0, #3
2bd63c268:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63c26c:     	b	0x2bd63c068 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x39c>
2bd63c270:     	mov	x19, x0
2bd63c274:     	mov	x0, x24
2bd63c278:     	b	0x2bd63c284 <__Z23AVE_Session_HEVC_CreateP19_S_AVE_Session_HEVCy+0x5b8>
2bd63c27c:     	mov	x19, x0
2bd63c280:     	mov	x0, x25
2bd63c284:     	mov	x1, x22
2bd63c288:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd63c28c:     	mov	x0, x19
2bd63c290:     	bl	0x2c00e6200 <_vsnprintf+0x2c00e6200>
### 00000002bd66bf2c
00000002bd66bf2c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC>:
2bd66bf2c:     	hint	#27
2bd66bf30:     	stp	x26, x25, [sp, #-80]!
2bd66bf34:     	stp	x24, x23, [sp, #16]
2bd66bf38:     	stp	x22, x21, [sp, #32]
2bd66bf3c:     	stp	x20, x19, [sp, #48]
2bd66bf40:     	stp	x29, x30, [sp, #64]
2bd66bf44:     	add	x29, sp, #64
2bd66bf48:     	sub	sp, sp, #4016
2bd66bf4c:     	mov	x19, x0
2bd66bf50:     	adrp	x8, #178683904
2bd66bf54:     	ldr	x8, [x8, #3984]
2bd66bf58:     	ldr	x8, [x8]
2bd66bf5c:     	stur	x8, [x29, #-72]
2bd66bf60:     	mov	w0, #12
2bd66bf64:     	mov	w1, #6
2bd66bf68:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bf6c:     	cbz	w0, 0x2bd66bff8 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xcc>
2bd66bf70:     	mov	w0, #12
2bd66bf74:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bf78:     	mov	x21, x0
2bd66bf7c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bf80:     	mov	x20, x0
2bd66bf84:     	mov	w0, #6
2bd66bf88:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bf8c:     	cbz	w21, 0x2bd66bfd0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xa4>
2bd66bf90:     	adrp	x21, #1306624
2bd66bf94:     	add	x21, x21, #3032
2bd66bf98:     	stp	x21, x19, [sp, #24]
2bd66bf9c:     	mov	w22, #12
2bd66bfa0:     	stp	x22, x0, [sp, #8]
2bd66bfa4:     	str	x20, [sp]
2bd66bfa8:     	adrp	x0, #1208320
2bd66bfac:     	add	x0, x0, #2652
2bd66bfb0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66bfb4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bfb8:     	mov	x20, x0
2bd66bfbc:     	mov	w0, #6
2bd66bfc0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bfc4:     	stp	x21, x19, [sp, #24]
2bd66bfc8:     	stp	x22, x0, [sp, #8]
2bd66bfcc:     	b	0x2bd66bfe4 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0xb8>
2bd66bfd0:     	adrp	x8, #1306624
2bd66bfd4:     	add	x8, x8, #3032
2bd66bfd8:     	stp	x8, x19, [sp, #24]
2bd66bfdc:     	mov	w8, #12
2bd66bfe0:     	stp	x8, x0, [sp, #8]
2bd66bfe4:     	str	x20, [sp]
2bd66bfe8:     	adrp	x1, #1208320
2bd66bfec:     	add	x1, x1, #2702
2bd66bff0:     	mov	w0, #3
2bd66bff4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bff8:     	cbz	x19, 0x2bd66c0d0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x1a4>
2bd66bffc:     	add	x21, x19, #17, lsl #12
2bd66c000:     	ldr	w8, [x21, #3252]
2bd66c004:     	mov	w9, #30566
2bd66c008:     	cmp	w8, w9
2bd66c00c:     	b.ne	0x2bd66c29c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x370>
2bd66c010:     	add	x22, sp, #64
2bd66c014:     	add	x8, x22, #3864
2bd66c018:     	movi.2d	v0, #0000000000000000
2bd66c01c:     	stp	q0, q0, [x8, #32]
2bd66c020:     	stp	q0, q0, [x8]
2bd66c024:     	str	xzr, [sp, #3992]
2bd66c028:     	mov	x0, x19
2bd66c02c:     	bl	0x2bd673f0c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC>
2bd66c030:     	cbz	w0, 0x2bd66c15c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x230>
2bd66c034:     	mov	x20, x0
2bd66c038:     	mov	w0, #12
2bd66c03c:     	mov	w1, #4
2bd66c040:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c044:     	cbz	w0, 0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c048:     	mov	w0, #12
2bd66c04c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c050:     	mov	x22, x0
2bd66c054:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c058:     	mov	x21, x0
2bd66c05c:     	mov	w0, #4
2bd66c060:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c064:     	ldr	x8, [x19, #64]
2bd66c068:     	cbz	w22, 0x2bd66c2ec <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3c0>
2bd66c06c:     	stp	x19, x8, [sp, #48]
2bd66c070:     	adrp	x22, #1208320
2bd66c074:     	add	x22, x22, #1409
2bd66c078:     	mov	w23, #8589
2bd66c07c:     	stp	x23, x22, [sp, #32]
2bd66c080:     	adrp	x24, #1302528
2bd66c084:     	add	x24, x24, #3032
2bd66c088:     	stp	x0, x24, [sp, #16]
2bd66c08c:     	mov	w25, #12
2bd66c090:     	adrp	x0, #1208320
2bd66c094:     	add	x0, x0, #2883
2bd66c098:     	stp	x21, x25, [sp]
2bd66c09c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c0a0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c0a4:     	mov	x21, x0
2bd66c0a8:     	mov	w0, #4
2bd66c0ac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c0b0:     	ldr	x8, [x19, #64]
2bd66c0b4:     	stp	x19, x8, [sp, #48]
2bd66c0b8:     	stp	x23, x22, [sp, #32]
2bd66c0bc:     	stp	x0, x24, [sp, #16]
2bd66c0c0:     	adrp	x1, #1208320
2bd66c0c4:     	add	x1, x1, #2943
2bd66c0c8:     	str	x25, [sp, #8]
2bd66c0cc:     	b	0x2bd66c31c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3f0>
2bd66c0d0:     	mov	w0, #12
2bd66c0d4:     	mov	w1, #4
2bd66c0d8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c0dc:     	cbz	w0, 0x2bd66c2e4 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3b8>
2bd66c0e0:     	mov	w0, #12
2bd66c0e4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c0e8:     	mov	x21, x0
2bd66c0ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c0f0:     	mov	x20, x0
2bd66c0f4:     	mov	w0, #4
2bd66c0f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c0fc:     	cbz	w21, 0x2bd66c2ac <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x380>
2bd66c100:     	adrp	x21, #1204224
2bd66c104:     	add	x21, x21, #2777
2bd66c108:     	mov	w22, #8578
2bd66c10c:     	stp	x21, xzr, [sp, #40]
2bd66c110:     	adrp	x23, #1302528
2bd66c114:     	add	x23, x23, #3032
2bd66c118:     	stp	x23, x22, [sp, #24]
2bd66c11c:     	str	x0, [sp, #16]
2bd66c120:     	mov	w24, #12
2bd66c124:     	adrp	x0, #1204224
2bd66c128:     	add	x0, x0, #2730
2bd66c12c:     	stp	x20, x24, [sp]
2bd66c130:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c134:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c138:     	mov	x20, x0
2bd66c13c:     	mov	w0, #4
2bd66c140:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c144:     	stp	x21, xzr, [sp, #40]
2bd66c148:     	stp	x23, x22, [sp, #24]
2bd66c14c:     	stp	x24, x0, [sp, #8]
2bd66c150:     	adrp	x1, #1204224
2bd66c154:     	add	x1, x1, #2792
2bd66c158:     	b	0x2bd66c2d8 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x3ac>
2bd66c15c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c160:     	mov	x20, x0
2bd66c164:     	add	x8, x19, #688
2bd66c168:     	add	x9, x19, #2160
2bd66c16c:     	stp	x8, x9, [sp, #64]
2bd66c170:     	add	x8, x19, #2436
2bd66c174:     	str	x8, [sp, #80]
2bd66c178:     	add	x8, x21, #3320
2bd66c17c:     	ldr	q0, [x8]
2bd66c180:     	stur	q0, [sp, #88]
2bd66c184:     	add	x8, x21, #3336
2bd66c188:     	ldr	q0, [x8]
2bd66c18c:     	stur	q0, [sp, #104]
2bd66c190:     	add	x8, x19, #3144
2bd66c194:     	str	x8, [sp, #3936]
2bd66c198:     	mov	w8, #14104
2bd66c19c:     	add	x8, x19, x8
2bd66c1a0:     	add	x9, x19, #7, lsl #12
2bd66c1a4:     	str	x8, [sp, #3944]
2bd66c1a8:     	str	x9, [sp, #3960]
2bd66c1ac:     	mov	w8, #21388
2bd66c1b0:     	add	x8, x19, x8
2bd66c1b4:     	str	x8, [sp, #3952]
2bd66c1b8:     	adrp	x8, #1056768
2bd66c1bc:     	dup.2d	v0, x19
2bd66c1c0:     	ldr	q1, [x8, #3968]
2bd66c1c4:     	add.2d	v0, v0, v1
2bd66c1c8:     	str	q0, [sp, #3968]
2bd66c1cc:     	mov	w8, #48840
2bd66c1d0:     	add	x8, x19, x8
2bd66c1d4:     	str	x8, [sp, #3984]
2bd66c1d8:     	add	x0, x22, #56
2bd66c1dc:     	add	x8, x19, #18, lsl #12
2bd66c1e0:     	add	x1, x8, #664
2bd66c1e4:     	mov	w2, #3808
2bd66c1e8:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd66c1ec:     	str	x20, [sp, #4000]
2bd66c1f0:     	ldr	x0, [x19, #136]
2bd66c1f4:     	add	x1, sp, #64
2bd66c1f8:     	add	x2, x19, #176
2bd66c1fc:     	bl	0x2bd6197c0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc>
2bd66c200:     	cbz	w0, 0x2bd66c29c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x370>
2bd66c204:     	mov	w0, #12
2bd66c208:     	mov	w1, #4
2bd66c20c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c210:     	cbz	w0, 0x2bd66c368 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x43c>
2bd66c214:     	mov	w0, #12
2bd66c218:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c21c:     	mov	x21, x0
2bd66c220:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c224:     	mov	x20, x0
2bd66c228:     	mov	w0, #4
2bd66c22c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c230:     	ldr	x8, [x19, #64]
2bd66c234:     	cbz	w21, 0x2bd66c32c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x400>
2bd66c238:     	stp	x19, x8, [sp, #48]
2bd66c23c:     	adrp	x21, #1208320
2bd66c240:     	add	x21, x21, #1008
2bd66c244:     	mov	w22, #8598
2bd66c248:     	stp	x22, x21, [sp, #32]
2bd66c24c:     	adrp	x23, #1302528
2bd66c250:     	add	x23, x23, #3032
2bd66c254:     	stp	x0, x23, [sp, #16]
2bd66c258:     	mov	w24, #12
2bd66c25c:     	adrp	x0, #1208320
2bd66c260:     	add	x0, x0, #3002
2bd66c264:     	stp	x20, x24, [sp]
2bd66c268:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c26c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c270:     	mov	x20, x0
2bd66c274:     	mov	w0, #4
2bd66c278:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c27c:     	ldr	x8, [x19, #64]
2bd66c280:     	stp	x19, x8, [sp, #48]
2bd66c284:     	stp	x22, x21, [sp, #32]
2bd66c288:     	stp	x0, x23, [sp, #16]
2bd66c28c:     	adrp	x1, #1208320
2bd66c290:     	add	x1, x1, #3054
2bd66c294:     	str	x24, [sp, #8]
2bd66c298:     	b	0x2bd66c35c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x430>
2bd66c29c:     	mov	w20, #0
2bd66c2a0:     	mov	w8, #30567
2bd66c2a4:     	str	w8, [x21, #3252]
2bd66c2a8:     	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c2ac:     	adrp	x8, #1204224
2bd66c2b0:     	add	x8, x8, #2777
2bd66c2b4:     	mov	w9, #8578
2bd66c2b8:     	stp	x8, xzr, [sp, #40]
2bd66c2bc:     	adrp	x8, #1302528
2bd66c2c0:     	add	x8, x8, #3032
2bd66c2c4:     	stp	x8, x9, [sp, #24]
2bd66c2c8:     	mov	w8, #12
2bd66c2cc:     	adrp	x1, #1204224
2bd66c2d0:     	add	x1, x1, #2792
2bd66c2d4:     	stp	x8, x0, [sp, #8]
2bd66c2d8:     	str	x20, [sp]
2bd66c2dc:     	mov	w0, #3
2bd66c2e0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c2e4:     	mov	w20, #-1001
2bd66c2e8:     	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c2ec:     	stp	x19, x8, [sp, #48]
2bd66c2f0:     	adrp	x8, #1208320
2bd66c2f4:     	add	x8, x8, #1409
2bd66c2f8:     	mov	w9, #8589
2bd66c2fc:     	stp	x9, x8, [sp, #32]
2bd66c300:     	adrp	x8, #1302528
2bd66c304:     	add	x8, x8, #3032
2bd66c308:     	stp	x0, x8, [sp, #16]
2bd66c30c:     	mov	w8, #12
2bd66c310:     	adrp	x1, #1208320
2bd66c314:     	add	x1, x1, #2943
2bd66c318:     	str	x8, [sp, #8]
2bd66c31c:     	str	x21, [sp]
2bd66c320:     	mov	w0, #3
2bd66c324:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c328:     	b	0x2bd66c36c <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x440>
2bd66c32c:     	stp	x19, x8, [sp, #48]
2bd66c330:     	adrp	x8, #1208320
2bd66c334:     	add	x8, x8, #1008
2bd66c338:     	mov	w9, #8598
2bd66c33c:     	stp	x9, x8, [sp, #32]
2bd66c340:     	adrp	x8, #1302528
2bd66c344:     	add	x8, x8, #3032
2bd66c348:     	stp	x0, x8, [sp, #16]
2bd66c34c:     	mov	w8, #12
2bd66c350:     	adrp	x1, #1208320
2bd66c354:     	add	x1, x1, #3054
2bd66c358:     	str	x8, [sp, #8]
2bd66c35c:     	str	x20, [sp]
2bd66c360:     	mov	w0, #3
2bd66c364:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c368:     	mov	w20, #-1000
2bd66c36c:     	mov	w0, #12
2bd66c370:     	mov	w1, #6
2bd66c374:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66c378:     	cbz	w0, 0x2bd66c410 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4e4>
2bd66c37c:     	mov	w0, #12
2bd66c380:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66c384:     	mov	x22, x0
2bd66c388:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c38c:     	mov	x21, x0
2bd66c390:     	mov	w0, #6
2bd66c394:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c398:     	cbz	w22, 0x2bd66c3e0 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4b4>
2bd66c39c:     	stp	x19, x20, [sp, #32]
2bd66c3a0:     	adrp	x22, #1302528
2bd66c3a4:     	add	x22, x22, #3032
2bd66c3a8:     	stp	x0, x22, [sp, #16]
2bd66c3ac:     	mov	w23, #12
2bd66c3b0:     	stp	x21, x23, [sp]
2bd66c3b4:     	adrp	x0, #1204224
2bd66c3b8:     	add	x0, x0, #2949
2bd66c3bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66c3c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66c3c4:     	mov	x21, x0
2bd66c3c8:     	mov	w0, #6
2bd66c3cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66c3d0:     	stp	x19, x20, [sp, #32]
2bd66c3d4:     	stp	x0, x22, [sp, #16]
2bd66c3d8:     	str	x23, [sp, #8]
2bd66c3dc:     	b	0x2bd66c3fc <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x4d0>
2bd66c3e0:     	mov	x8, x20
2bd66c3e4:     	stp	x19, x8, [sp, #32]
2bd66c3e8:     	adrp	x8, #1302528
2bd66c3ec:     	add	x8, x8, #3032
2bd66c3f0:     	stp	x0, x8, [sp, #16]
2bd66c3f4:     	mov	w8, #12
2bd66c3f8:     	str	x8, [sp, #8]
2bd66c3fc:     	str	x21, [sp]
2bd66c400:     	adrp	x1, #1204224
2bd66c404:     	add	x1, x1, #2980
2bd66c408:     	mov	w0, #3
2bd66c40c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66c410:     	ldur	x8, [x29, #-72]
2bd66c414:     	adrp	x9, #178679808
2bd66c418:     	ldr	x9, [x9, #3984]
2bd66c41c:     	ldr	x9, [x9]
2bd66c420:     	cmp	x9, x8
2bd66c424:     	b.ne	0x2bd66c448 <__Z24AVE_Session_HEVC_PrepareP19_S_AVE_Session_HEVC+0x51c>
2bd66c428:     	mov	x0, x20
2bd66c42c:     	add	sp, sp, #4016
2bd66c430:     	ldp	x29, x30, [sp, #64]
2bd66c434:     	ldp	x20, x19, [sp, #48]
2bd66c438:     	ldp	x22, x21, [sp, #32]
2bd66c43c:     	ldp	x24, x23, [sp, #16]
2bd66c440:     	ldp	x26, x25, [sp], #80
2bd66c444:     	<unknown>
2bd66c448:     	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
### 00000002bd61df10
00000002bd61df10 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC>:
2bd61df10:     	hint	#27
2bd61df14:     	sub	sp, sp, #176
2bd61df18:     	stp	d11, d10, [sp, #48]
2bd61df1c:     	stp	d9, d8, [sp, #64]
2bd61df20:     	stp	x28, x27, [sp, #80]
2bd61df24:     	stp	x26, x25, [sp, #96]
2bd61df28:     	stp	x24, x23, [sp, #112]
2bd61df2c:     	stp	x22, x21, [sp, #128]
2bd61df30:     	stp	x20, x19, [sp, #144]
2bd61df34:     	stp	x29, x30, [sp, #160]
2bd61df38:     	add	x29, sp, #160
2bd61df3c:     	mov	x19, x0
2bd61df40:     	mov	w27, #45832
2bd61df44:     	mov	w25, #37156
2bd61df48:     	mov	w23, #28678
2bd61df4c:     	mov	w24, #21036
2bd61df50:     	mov	w22, #14110
2bd61df54:     	mov	w26, #7012
2bd61df58:     	mov	w0, #12
2bd61df5c:     	mov	w1, #7
2bd61df60:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61df64:     	cbz	w0, 0x2bd61dfd4 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0xc4>
2bd61df68:     	mov	w0, #12
2bd61df6c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61df70:     	mov	x21, x0
2bd61df74:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61df78:     	mov	x20, x0
2bd61df7c:     	mov	w0, #7
2bd61df80:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61df84:     	cbz	w21, 0x2bd61dfb8 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0xa8>
2bd61df88:     	mov	w21, #12
2bd61df8c:     	stp	x21, x0, [sp, #8]
2bd61df90:     	str	x20, [sp]
2bd61df94:     	adrp	x0, #1626112
2bd61df98:     	add	x0, x0, #3811
2bd61df9c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61dfa0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61dfa4:     	mov	x20, x0
2bd61dfa8:     	mov	w0, #7
2bd61dfac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61dfb0:     	stp	x21, x0, [sp, #8]
2bd61dfb4:     	b	0x2bd61dfc0 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0xb0>
2bd61dfb8:     	mov	w8, #12
2bd61dfbc:     	stp	x8, x0, [sp, #8]
2bd61dfc0:     	str	x20, [sp]
2bd61dfc4:     	adrp	x1, #1626112
2bd61dfc8:     	add	x1, x1, #3861
2bd61dfcc:     	mov	w0, #3
2bd61dfd0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61dfd4:     	add	x21, x19, x27
2bd61dfd8:     	ldr	x8, [x19, #720]
2bd61dfdc:     	add	x9, x19, x25
2bd61dfe0:     	str	x9, [sp, #40]
2bd61dfe4:     	and	x8, x8, #0xffffffffffffffef
2bd61dfe8:     	str	x8, [x19, #720]
2bd61dfec:     	add	x23, x19, x23
2bd61dff0:     	mov	w11, #1
2bd61dff4:     	str	w11, [x19, #2004]
2bd61dff8:     	add	x24, x19, x24
2bd61dffc:     	movi.2s	v0, #1
2bd61e000:     	str	d0, [x19, #2008]
2bd61e004:     	add	x25, x19, x22
2bd61e008:     	add	x27, x19, x26
2bd61e00c:     	ldr	x8, [x19, #688]
2bd61e010:     	add	x26, x19, #1948
2bd61e014:     	orr	x8, x8, #0x1000
2bd61e018:     	str	x8, [x19, #688]
2bd61e01c:     	mov	x8, #10
2bd61e020:     	movk	x8, #925, lsl #32
2bd61e024:     	str	x8, [x19, #1712]
2bd61e028:     	ldr	w8, [x19, #1992]
2bd61e02c:     	and	w8, w8, #0xfffffffe
2bd61e030:     	str	w8, [x19, #1992]
2bd61e034:     	strh	wzr, [x19, #2444]
2bd61e038:     	mov	w8, #6
2bd61e03c:     	str	w8, [x19, #2452]
2bd61e040:     	str	xzr, [x19, #2512]
2bd61e044:     	str	xzr, [x19, #2528]
2bd61e048:     	str	xzr, [x19, #2520]
2bd61e04c:     	str	wzr, [x19, #2536]
2bd61e050:     	ldr	x8, [x19, #1704]
2bd61e054:     	ldr	w9, [x19, #88]
2bd61e058:     	cmp	w9, #29
2bd61e05c:     	b.lt	0x2bd61e074 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0x164>
2bd61e060:     	mov	w10, #80
2bd61e064:     	orr	x8, x8, x10
2bd61e068:     	str	x8, [sp, #32]
2bd61e06c:     	str	x8, [x19, #1704]
2bd61e070:     	b	0x2bd61e07c <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0x16c>
2bd61e074:     	orr	x8, x8, #0x40
2bd61e078:     	str	x8, [sp, #32]
2bd61e07c:     	mov	x10, #0
2bd61e080:     	mov	w8, #-1
2bd61e084:     	str	w8, [x19, #2508]
2bd61e088:     	strh	wzr, [x19, #2502]
2bd61e08c:     	ldr	x8, [x19, #696]
2bd61e090:     	mov	x12, #-323
2bd61e094:     	and	x8, x8, x12
2bd61e098:     	ldr	w12, [x19, #704]
2bd61e09c:     	and	w12, w12, #0xfffffffd
2bd61e0a0:     	str	w12, [x19, #704]
2bd61e0a4:     	str	w11, [x19, #2456]
2bd61e0a8:     	strb	wzr, [x19, #2504]
2bd61e0ac:     	ldr	w11, [x19, #2036]
2bd61e0b0:     	str	w11, [sp, #28]
2bd61e0b4:     	strb	wzr, [x19, #2576]
2bd61e0b8:     	add	x11, x19, #2600
2bd61e0bc:     	movi.2d	v0, #0000000000000000
2bd61e0c0:     	stp	q0, q0, [x11]
2bd61e0c4:     	stp	q0, q0, [x11, #32]
2bd61e0c8:     	stp	q0, q0, [x11, #64]
2bd61e0cc:     	stp	q0, q0, [x11, #96]
2bd61e0d0:     	stp	q0, q0, [x11, #128]
2bd61e0d4:     	stp	q0, q0, [x11, #160]
2bd61e0d8:     	stp	q0, q0, [x11, #192]
2bd61e0dc:     	stp	q0, q0, [x11, #224]
2bd61e0e0:     	stp	q0, q0, [x11, #256]
2bd61e0e4:     	adrp	x12, #1368064
2bd61e0e8:     	ldr	d0, [x12, #3592]
2bd61e0ec:     	mov	w12, #6
2bd61e0f0:     	str	wzr, [x19, #2892]
2bd61e0f4:     	add	x13, x10, x10, lsl #1
2bd61e0f8:     	lsl	x13, x13, #4
2bd61e0fc:     	str	d0, [x11, x13]
2bd61e100:     	add	x10, x10, #1
2bd61e104:     	subs	x12, x12, #1
2bd61e108:     	b.ne	0x2bd61e0f4 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0x1e4>
2bd61e10c:     	adrp	x10, #1368064
2bd61e110:     	ldr	d0, [x10, #3600]
2bd61e114:     	str	d0, [x19, #2592]
2bd61e118:     	mov	w28, #1
2bd61e11c:     	str	w28, [x19, #2888]
2bd61e120:     	strb	w28, [x19, #2906]
2bd61e124:     	mov	w22, #-1
2bd61e128:     	str	w22, [x19, #2908]
2bd61e12c:     	add	x10, x19, #2556
2bd61e130:     	mov	x11, #-1
2bd61e134:     	stp	x11, x11, [x10]
2bd61e138:     	str	w11, [x19, #2572]
2bd61e13c:     	str	wzr, [x19, #2160]
2bd61e140:     	ldr	w10, [x19, #1936]
2bd61e144:     	orr	w10, w10, #0x700
2bd61e148:     	str	w10, [x19, #1936]
2bd61e14c:     	cmp	w9, #5
2bd61e150:     	mov	w9, #4
2bd61e154:     	csel	w9, w9, wzr, gt
2bd61e158:     	str	w9, [x19, #2084]
2bd61e15c:     	str	wzr, [x19, #2088]
2bd61e160:     	str	wzr, [x19, #2068]
2bd61e164:     	strb	wzr, [x19, #2164]
2bd61e168:     	adrp	x9, #1368064
2bd61e16c:     	ldr	d8, [x9, #3608]
2bd61e170:     	str	d8, [x19, #856]
2bd61e174:     	ldr	w20, [x19, #752]
2bd61e178:     	str	w20, [x19, #864]
2bd61e17c:     	adrp	x9, #1368064
2bd61e180:     	ldr	d0, [x9, #3616]
2bd61e184:     	str	d0, [x19, #2208]
2bd61e188:     	str	wzr, [x19, #2220]
2bd61e18c:     	str	w28, [x19, #1984]
2bd61e190:     	mov	w9, #256
2bd61e194:     	strh	w9, [x19, #2184]
2bd61e198:     	strh	wzr, [x19, #2218]
2bd61e19c:     	mov	w9, #5
2bd61e1a0:     	strb	w9, [x19, #2240]
2bd61e1a4:     	str	w28, [x19, #2244]
2bd61e1a8:     	add	x9, x19, #2428
2bd61e1ac:     	mov	w10, #8
2bd61e1b0:     	str	x10, [x9]
2bd61e1b4:     	mov	w9, #2
2bd61e1b8:     	str	w9, [x19, #2236]
2bd61e1bc:     	movi.2d	v0, #0xffffffffffffffff
2bd61e1c0:     	str	d0, [x19, #2112]
2bd61e1c4:     	strb	wzr, [x19, #2424]
2bd61e1c8:     	strb	w28, [x19, #2165]
2bd61e1cc:     	mov	w9, #66
2bd61e1d0:     	orr	x8, x8, x9
2bd61e1d4:     	str	x8, [x19, #696]
2bd61e1d8:     	adrp	x1, #1380352
2bd61e1dc:     	add	x1, x1, #48
2bd61e1e0:     	add	x0, x19, #2228
2bd61e1e4:     	mov	w2, #8
2bd61e1e8:     	bl	0x2c00f6a40 <_vsnprintf+0x2c00f6a40>
2bd61e1ec:     	str	w28, [x19, #2464]
2bd61e1f0:     	ldr	w8, [x19, #748]
2bd61e1f4:     	mul	w8, w8, w20
2bd61e1f8:     	scvtf	d0, w8
2bd61e1fc:     	fmov	d1, #1.50000000
2bd61e200:     	fmul	d0, d0, d1
2bd61e204:     	adrp	x8, #1376256
2bd61e208:     	ldr	d1, [x8, #3632]
2bd61e20c:     	fmul	d0, d0, d1
2bd61e210:     	fmov	d1, #30.00000000
2bd61e214:     	fmul	d0, d0, d1
2bd61e218:     	fcvtzs	w8, d0
2bd61e21c:     	str	w8, [x19, #1752]
2bd61e220:     	mov	w8, #30
2bd61e224:     	str	w8, [x19, #1728]
2bd61e228:     	str	wzr, [x19, #1964]
2bd61e22c:     	fmov.2d	v0, #-1.00000000
2bd61e230:     	str	q0, [x19, #1968]
2bd61e234:     	str	wzr, [x19, #1824]
2bd61e238:     	mov	x8, #4607182418800017408
2bd61e23c:     	str	x8, [x19, #1832]
2bd61e240:     	mov	x8, #4602678819172646912
2bd61e244:     	str	x8, [x19, #1840]
2bd61e248:     	str	xzr, [x19, #1736]
2bd61e24c:     	mov	x8, #-43
2bd61e250:     	ldr	x9, [sp, #32]
2bd61e254:     	and	x8, x9, x8
2bd61e258:     	str	x8, [x19, #1704]
2bd61e25c:     	adrp	x8, #1376256
2bd61e260:     	ldr	q0, [x8, #3888]
2bd61e264:     	str	q0, [x26]
2bd61e268:     	str	wzr, [x19, #736]
2bd61e26c:     	str	wzr, [x19, #2588]
2bd61e270:     	str	w22, [x19, #708]
2bd61e274:     	mvni.2s	v0, #12
2bd61e278:     	str	d0, [x19, #1848]
2bd61e27c:     	adrp	x8, #1368064
2bd61e280:     	ldr	q0, [x8, #3728]
2bd61e284:     	str	q0, [x26, #96]
2bd61e288:     	mov	w8, #30857
2bd61e28c:     	movk	w8, #62462, lsl #16
2bd61e290:     	ldr	w9, [sp, #28]
2bd61e294:     	and	w8, w9, w8
2bd61e298:     	mov	w9, #1910
2bd61e29c:     	orr	w8, w8, w9
2bd61e2a0:     	str	w8, [x19, #2036]
2bd61e2a4:     	movi.2s	v0, #26
2bd61e2a8:     	str	d0, [x19, #1760]
2bd61e2ac:     	mov	w8, #26
2bd61e2b0:     	str	w8, [x19, #1768]
2bd61e2b4:     	str	xzr, [x19, #1808]
2bd61e2b8:     	movi.2d	v0, #0000000000000000
2bd61e2bc:     	str	q0, [x19, #1792]
2bd61e2c0:     	str	q0, [x19, #1776]
2bd61e2c4:     	movi.2s	v0, #1
2bd61e2c8:     	str	d0, [x19, #2024]
2bd61e2cc:     	str	w28, [x19, #2032]
2bd61e2d0:     	adrp	x8, #1368064
2bd61e2d4:     	ldr	d10, [x8, #3640]
2bd61e2d8:     	str	d10, [x19, #1744]
2bd61e2dc:     	str	wzr, [x19, #3060]
2bd61e2e0:     	strb	wzr, [x19, #2912]
2bd61e2e4:     	mov	w8, #256
2bd61e2e8:     	strh	w8, [x19, #3144]
2bd61e2ec:     	strb	w28, [x19, #3146]
2bd61e2f0:     	str	wzr, [x19, #3152]
2bd61e2f4:     	strb	wzr, [x19, #3156]
2bd61e2f8:     	mov	w8, #7016
2bd61e2fc:     	mov	w9, #7044
2bd61e300:     	add	x22, x19, x9
2bd61e304:     	adrp	x20, #1380352
2bd61e308:     	add	x20, x20, #64
2bd61e30c:     	add	x0, x19, x8
2bd61e310:     	mov	x1, x20
2bd61e314:     	mov	w2, #28
2bd61e318:     	bl	0x2c00f6a40 <_vsnprintf+0x2c00f6a40>
2bd61e31c:     	strb	wzr, [x27]
2bd61e320:     	strb	wzr, [x27, #1120]
2bd61e324:     	movi.2d	v0, #0000000000000000
2bd61e328:     	stp	q0, q0, [x22]
2bd61e32c:     	stp	q0, q0, [x22, #32]
2bd61e330:     	mov	w8, #24
2bd61e334:     	str	x8, [x19, #1720]
2bd61e338:     	adrp	x8, #1376256
2bd61e33c:     	ldr	d9, [x8, #3640]
2bd61e340:     	str	d9, [x19, #8136]
2bd61e344:     	strb	wzr, [x27, #1132]
2bd61e348:     	str	wzr, [x19, #8152]
2bd61e34c:     	strb	wzr, [x27, #1224]
2bd61e350:     	str	d10, [x19, #3160]
2bd61e354:     	str	w28, [x19, #3168]
2bd61e358:     	strh	w28, [x19, #3204]
2bd61e35c:     	add	x8, x26, #1258
2bd61e360:     	mov	w9, #16843009
2bd61e364:     	str	w9, [x8]
2bd61e368:     	add	x8, x26, #1262
2bd61e36c:     	adrp	x10, #1376256
2bd61e370:     	ldr	d0, [x10, #3648]
2bd61e374:     	str	s0, [x8]
2bd61e378:     	str	w28, [x19, #3220]
2bd61e37c:     	add	x8, x19, #3508
2bd61e380:     	str	w9, [x19, #3556]
2bd61e384:     	strh	w9, [x19, #3560]
2bd61e388:     	mov	x9, #72340172838076673
2bd61e38c:     	stur	x9, [x8, #22]
2bd61e390:     	stp	x9, x9, [x8, #8]
2bd61e394:     	str	x9, [x8]
2bd61e398:     	strb	wzr, [x25]
2bd61e39c:     	str	wzr, [x19, #14112]
2bd61e3a0:     	strb	wzr, [x25, #6]
2bd61e3a4:     	str	d10, [x19, #14120]
2bd61e3a8:     	str	w28, [x19, #14128]
2bd61e3ac:     	adrp	x8, #1376256
2bd61e3b0:     	ldr	d1, [x8, #3656]
2bd61e3b4:     	str	s1, [x19, #14164]
2bd61e3b8:     	str	s0, [x25, #60]
2bd61e3bc:     	str	w28, [x19, #14180]
2bd61e3c0:     	strb	wzr, [x25, #438]
2bd61e3c4:     	adrp	x8, #1368064
2bd61e3c8:     	ldr	d0, [x8, #3624]
2bd61e3cc:     	str	d0, [x19, #2168]
2bd61e3d0:     	str	d8, [x19, #14552]
2bd61e3d4:     	mov	w8, #8
2bd61e3d8:     	strb	w8, [x19, #756]
2bd61e3dc:     	str	wzr, [x19, #14596]
2bd61e3e0:     	adrp	x8, #1376256
2bd61e3e4:     	ldr	d0, [x8, #3664]
2bd61e3e8:     	str	d0, [x19, #14600]
2bd61e3ec:     	mov	w8, #14612
2bd61e3f0:     	mov	w9, #14640
2bd61e3f4:     	add	x22, x19, x9
2bd61e3f8:     	strb	wzr, [x25, #498]
2bd61e3fc:     	add	x0, x19, x8
2bd61e400:     	mov	x1, x20
2bd61e404:     	mov	w2, #28
2bd61e408:     	bl	0x2c00f6a40 <_vsnprintf+0x2c00f6a40>
2bd61e40c:     	add	x8, x25, #590
2bd61e410:     	movi.2d	v0, #0000000000000000
2bd61e414:     	stur	q0, [x22, #44]
2bd61e418:     	str	q0, [x19, #14672]
2bd61e41c:     	str	q0, [x19, #14656]
2bd61e420:     	str	q0, [x19, #14640]
2bd61e424:     	adrp	x9, #1376256
2bd61e428:     	ldr	q0, [x9, #3904]
2bd61e42c:     	str	q0, [x8]
2bd61e430:     	str	wzr, [x19, #14716]
2bd61e434:     	strb	wzr, [x25, #610]
2bd61e438:     	mov	w8, #256
2bd61e43c:     	strh	w8, [x24]
2bd61e440:     	strb	wzr, [x24, #2]
2bd61e444:     	movi.2s	v0, #7
2bd61e448:     	str	d0, [x19, #21040]
2bd61e44c:     	str	w28, [x24, #12]
2bd61e450:     	strh	w28, [x24, #20]
2bd61e454:     	strh	w28, [x24, #156]
2bd61e458:     	strh	wzr, [x24, #160]
2bd61e45c:     	str	wzr, [x24, #164]
2bd61e460:     	strh	w8, [x24, #176]
2bd61e464:     	mov	w8, #5
2bd61e468:     	str	w8, [x24, #180]
2bd61e46c:     	strb	w28, [x24, #188]
2bd61e470:     	movi.2s	v0, #2
2bd61e474:     	str	d0, [x24, #192]
2bd61e478:     	mov	w8, #2
2bd61e47c:     	str	w8, [x24, #200]
2bd61e480:     	strb	wzr, [x24, #204]
2bd61e484:     	strb	wzr, [x24, #236]
2bd61e488:     	str	d9, [x24, #240]
2bd61e48c:     	strb	wzr, [x24, #248]
2bd61e490:     	adrp	x8, #1376256
2bd61e494:     	ldr	d0, [x8, #3672]
2bd61e498:     	str	s0, [x24, #256]
2bd61e49c:     	strb	w28, [x24, #260]
2bd61e4a0:     	add	x8, x24, #264
2bd61e4a4:     	adrp	x9, #1376256
2bd61e4a8:     	ldr	q0, [x9, #3920]
2bd61e4ac:     	str	q0, [x8]
2bd61e4b0:     	add	x8, x24, #280
2bd61e4b4:     	adrp	x9, #1376256
2bd61e4b8:     	ldr	q0, [x9, #3936]
2bd61e4bc:     	str	q0, [x8]
2bd61e4c0:     	mov	w8, #48827
2bd61e4c4:     	str	w8, [x24, #296]
2bd61e4c8:     	strb	wzr, [x24, #300]
2bd61e4cc:     	strb	wzr, [x24, #219]
2bd61e4d0:     	strb	wzr, [x24, #328]
2bd61e4d4:     	mov	w8, #24
2bd61e4d8:     	str	x8, [x19, #1720]
2bd61e4dc:     	ldr	w8, [x19, #2540]
2bd61e4e0:     	cmp	w8, #20
2bd61e4e4:     	b.eq	0x2bd61e4f0 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0x5e0>
2bd61e4e8:     	cmp	w8, #37
2bd61e4ec:     	b.ne	0x2bd61e4f8 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC+0x5e8>
2bd61e4f0:     	mov	w8, #152
2bd61e4f4:     	str	x8, [x19, #1720]
2bd61e4f8:     	mov	w8, #28684
2bd61e4fc:     	str	wzr, [x23]
2bd61e500:     	add	x8, x19, x8
2bd61e504:     	str	xzr, [x8]
2bd61e508:     	stur	xzr, [x8, #6]
2bd61e50c:     	adrp	x8, #1376256
2bd61e510:     	ldr	q0, [x8, #3952]
2bd61e514:     	str	q0, [x19, #28704]
2bd61e518:     	str	q0, [x19, #28736]
2bd61e51c:     	mvni.4s	v0, #12
2bd61e520:     	str	q0, [x19, #28720]
2bd61e524:     	str	q0, [x19, #28752]
2bd61e528:     	stur	wzr, [x23, #91]
2bd61e52c:     	mov	w8, #1
2bd61e530:     	strb	w8, [x23, #95]
2bd61e534:     	add	x9, x23, #2159
2bd61e538:     	movi.2s	v0, #1, lsl #8
2bd61e53c:     	str	s0, [x9]
2bd61e540:     	strb	wzr, [x23, #2165]
2bd61e544:     	strb	w8, [x23, #20]
2bd61e548:     	mov	w9, #2
2bd61e54c:     	stur	w9, [x23, #22]
2bd61e550:     	ldr	x10, [sp, #40]
2bd61e554:     	strb	wzr, [x10, #17]
2bd61e558:     	strb	wzr, [x23, #90]
2bd61e55c:     	str	w9, [x10, #20]
2bd61e560:     	str	wzr, [x10]
2bd61e564:     	strb	wzr, [x10, #4]
2bd61e568:     	strh	w8, [x21]
2bd61e56c:     	strb	wzr, [x21, #2]
2bd61e570:     	str	w9, [x21, #8]
2bd61e574:     	strb	wzr, [x21, #912]
2bd61e578:     	strb	wzr, [x21, #929]
2bd61e57c:     	str	wzr, [x21, #16]
2bd61e580:     	strb	wzr, [x21, #20]
2bd61e584:     	str	wzr, [x21, #24]
2bd61e588:     	adrp	x9, #1376256
2bd61e58c:     	ldr	d0, [x9, #3680]
2bd61e590:     	str	s0, [x21, #260]
2bd61e594:     	strh	wzr, [x21, #264]
2bd61e598:     	strh	wzr, [x21, #396]
2bd61e59c:     	add	x9, x21, #925
2bd61e5a0:     	strh	wzr, [x9]
2bd61e5a4:     	mov	w9, #3
2bd61e5a8:     	str	w9, [x21, #832]
2bd61e5ac:     	add	x9, x19, #796
2bd61e5b0:     	mov	x10, #-1
2bd61e5b4:     	str	x10, [x9]
2bd61e5b8:     	strb	w8, [x21, #398]
2bd61e5bc:     	str	wzr, [x19, #712]
2bd61e5c0:     	str	wzr, [x19, #732]
2bd61e5c4:     	ldp	x29, x30, [sp, #160]
2bd61e5c8:     	ldp	x20, x19, [sp, #144]
2bd61e5cc:     	ldp	x22, x21, [sp, #128]
2bd61e5d0:     	ldp	x24, x23, [sp, #112]
2bd61e5d4:     	ldp	x26, x25, [sp, #96]
2bd61e5d8:     	ldp	x28, x27, [sp, #80]
2bd61e5dc:     	ldp	d9, d8, [sp, #64]
2bd61e5e0:     	ldp	d11, d10, [sp, #48]
2bd61e5e4:     	add	sp, sp, #176
2bd61e5e8:     	<unknown>
### 00000002bd64e3b0
00000002bd64e3b0 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb>:
2bd64e3b0:     	hint	#27
2bd64e3b4:     	sub	sp, sp, #80
2bd64e3b8:     	stp	x22, x21, [sp, #32]
2bd64e3bc:     	stp	x20, x19, [sp, #48]
2bd64e3c0:     	stp	x29, x30, [sp, #64]
2bd64e3c4:     	add	x29, sp, #64
2bd64e3c8:     	mov	x20, x1
2bd64e3cc:     	mov	x19, x0
2bd64e3d0:     	mov	w0, #12
2bd64e3d4:     	mov	w1, #7
2bd64e3d8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64e3dc:     	cbz	w0, 0x2bd64e44c <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x9c>
2bd64e3e0:     	mov	w0, #12
2bd64e3e4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64e3e8:     	mov	x22, x0
2bd64e3ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64e3f0:     	mov	x21, x0
2bd64e3f4:     	mov	w0, #7
2bd64e3f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64e3fc:     	cbz	w22, 0x2bd64e430 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x80>
2bd64e400:     	mov	w22, #12
2bd64e404:     	stp	x22, x0, [sp, #8]
2bd64e408:     	str	x21, [sp]
2bd64e40c:     	adrp	x0, #1429504
2bd64e410:     	add	x0, x0, #185
2bd64e414:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64e418:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64e41c:     	mov	x21, x0
2bd64e420:     	mov	w0, #7
2bd64e424:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64e428:     	stp	x22, x0, [sp, #8]
2bd64e42c:     	b	0x2bd64e438 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x88>
2bd64e430:     	mov	w8, #12
2bd64e434:     	stp	x8, x0, [sp, #8]
2bd64e438:     	str	x21, [sp]
2bd64e43c:     	adrp	x1, #1429504
2bd64e440:     	add	x1, x1, #244
2bd64e444:     	mov	w0, #3
2bd64e448:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64e44c:     	ldr	w8, [x19, #2540]
2bd64e450:     	cmp	w8, #19
2bd64e454:     	b.gt	0x2bd64e468 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0xb8>
2bd64e458:     	cbz	w8, 0x2bd64e47c <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0xcc>
2bd64e45c:     	cmp	w8, #1
2bd64e460:     	b.ne	0x2bd64e490 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0xe0>
2bd64e464:     	b	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e468:     	cmp	w8, #20
2bd64e46c:     	b.eq	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e470:     	cmp	w8, #37
2bd64e474:     	b.ne	0x2bd64e490 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0xe0>
2bd64e478:     	b	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e47c:     	ldr	w8, [x19, #1748]
2bd64e480:     	cmp	w8, #2
2bd64e484:     	b.eq	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e488:     	cmp	w8, #4
2bd64e48c:     	b.eq	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e490:     	cbz	w20, 0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e494:     	ldr	w8, [x19, #708]
2bd64e498:     	cmp	w8, #1
2bd64e49c:     	b.ne	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e4a0:     	ldr	w8, [x19, #40]
2bd64e4a4:     	cmp	w8, #2
2bd64e4a8:     	b.eq	0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e4ac:     	ldrb	w8, [x19, #1704]
2bd64e4b0:     	tbz	w8, #3, 0x2bd64e4e4 <__ZL31AVE_SetEncoderBasedOnFirstFrameP19_S_AVE_Session_HEVCb+0x134>
2bd64e4b4:     	add	x8, x19, #3, lsl #12
2bd64e4b8:     	strb	wzr, [x19, #3144]
2bd64e4bc:     	strb	wzr, [x8, #2260]
2bd64e4c0:     	mov	w9, #65536
2bd64e4c4:     	str	w9, [x19, #2188]
2bd64e4c8:     	mov	w9, #2
2bd64e4cc:     	str	w9, [x19, #2208]
2bd64e4d0:     	adrp	x9, #1179648
2bd64e4d4:     	ldr	d0, [x9, #3696]
2bd64e4d8:     	str	d0, [x19, #2464]
2bd64e4dc:     	mov	w9, #1
2bd64e4e0:     	strb	w9, [x8, #2432]
2bd64e4e4:     	ldp	x29, x30, [sp, #64]
2bd64e4e8:     	ldp	x20, x19, [sp, #48]
2bd64e4ec:     	ldp	x22, x21, [sp, #32]
2bd64e4f0:     	add	sp, sp, #80
2bd64e4f4:     	<unknown>
### 00000002bd7111b0
00000002bd7111b0 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv>:
2bd7111b0:     	hint	#27
2bd7111b4:     	sub	sp, sp, #208
2bd7111b8:     	stp	x28, x27, [sp, #112]
2bd7111bc:     	stp	x26, x25, [sp, #128]
2bd7111c0:     	stp	x24, x23, [sp, #144]
2bd7111c4:     	stp	x22, x21, [sp, #160]
2bd7111c8:     	stp	x20, x19, [sp, #176]
2bd7111cc:     	stp	x29, x30, [sp, #192]
2bd7111d0:     	add	x29, sp, #192
2bd7111d4:     	mov	x22, x3
2bd7111d8:     	mov	x21, x2
2bd7111dc:     	mov	x20, x1
2bd7111e0:     	mov	x19, x0
2bd7111e4:     	stur	wzr, [x29, #-84]
2bd7111e8:     	cbz	x0, 0x2bd71123c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd7111ec:     	cbz	x20, 0x2bd71123c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd7111f0:     	cbz	x21, 0x2bd71123c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd7111f4:     	cbz	x22, 0x2bd71123c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd7111f8:     	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd7111fc:     	mov	x23, x0
2bd711200:     	mov	x0, x22
2bd711204:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd711208:     	cmp	x23, x0
2bd71120c:     	b.ne	0x2bd7112d4 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x124>
2bd711210:     	ldr	x1, [x20]
2bd711214:     	sub	x2, x29, #84
2bd711218:     	mov	x0, #0
2bd71121c:     	bl	0x2bd634874 <__Z15AVE_DW_GetInt32PKcS0_Pi>
2bd711220:     	cbz	w0, 0x2bd7113e4 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x234>
2bd711224:     	sub	x2, x29, #84
2bd711228:     	mov	x0, x22
2bd71122c:     	mov	w1, #3
2bd711230:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd711234:     	mov	w25, #1
2bd711238:     	b	0x2bd7113e8 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x238>
2bd71123c:     	mov	w0, #30
2bd711240:     	mov	w1, #4
2bd711244:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd711248:     	cbz	w0, 0x2bd7113dc <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x22c>
2bd71124c:     	mov	w0, #30
2bd711250:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd711254:     	mov	x24, x0
2bd711258:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71125c:     	mov	x23, x0
2bd711260:     	mov	w0, #4
2bd711264:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711268:     	cbz	w24, 0x2bd71139c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x1ec>
2bd71126c:     	stp	x21, x22, [sp, #64]
2bd711270:     	stp	x19, x20, [sp, #48]
2bd711274:     	adrp	x24, #569344
2bd711278:     	add	x24, x24, #3789
2bd71127c:     	mov	w25, #13737
2bd711280:     	stp	x25, x24, [sp, #32]
2bd711284:     	adrp	x26, #667648
2bd711288:     	add	x26, x26, #1019
2bd71128c:     	stp	x0, x26, [sp, #16]
2bd711290:     	mov	w27, #30
2bd711294:     	adrp	x0, #532480
2bd711298:     	add	x0, x0, #2616
2bd71129c:     	stp	x23, x27, [sp]
2bd7112a0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7112a4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7112a8:     	mov	x23, x0
2bd7112ac:     	mov	w0, #4
2bd7112b0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7112b4:     	stp	x21, x22, [sp, #64]
2bd7112b8:     	stp	x19, x20, [sp, #48]
2bd7112bc:     	stp	x25, x24, [sp, #32]
2bd7112c0:     	stp	x0, x26, [sp, #16]
2bd7112c4:     	adrp	x1, #532480
2bd7112c8:     	add	x1, x1, #2725
2bd7112cc:     	str	x27, [sp, #8]
2bd7112d0:     	b	0x2bd7113d0 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x220>
2bd7112d4:     	mov	w0, #30
2bd7112d8:     	mov	w1, #4
2bd7112dc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7112e0:     	cbz	w0, 0x2bd7115d4 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x424>
2bd7112e4:     	mov	w0, #30
2bd7112e8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7112ec:     	mov	x25, x0
2bd7112f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7112f4:     	mov	x23, x0
2bd7112f8:     	mov	w0, #4
2bd7112fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711300:     	mov	x24, x0
2bd711304:     	ldr	x26, [x19, #64]
2bd711308:     	mov	x0, x22
2bd71130c:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd711310:     	cbz	w25, 0x2bd711590 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x3e0>
2bd711314:     	stp	x22, x0, [sp, #80]
2bd711318:     	stp	x20, x21, [sp, #64]
2bd71131c:     	stp	x19, x26, [sp, #48]
2bd711320:     	adrp	x8, #569344
2bd711324:     	add	x8, x8, #3931
2bd711328:     	mov	w26, #13747
2bd71132c:     	stp	x26, x8, [sp, #32]
2bd711330:     	adrp	x27, #667648
2bd711334:     	add	x27, x27, #1019
2bd711338:     	stp	x24, x27, [sp, #16]
2bd71133c:     	mov	w28, #30
2bd711340:     	adrp	x0, #569344
2bd711344:     	add	x0, x0, #3862
2bd711348:     	stp	x23, x28, [sp]
2bd71134c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd711350:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711354:     	mov	x23, x0
2bd711358:     	mov	w0, #4
2bd71135c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711360:     	mov	x24, x0
2bd711364:     	ldr	x25, [x19, #64]
2bd711368:     	mov	x0, x22
2bd71136c:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd711370:     	stp	x22, x0, [sp, #80]
2bd711374:     	stp	x20, x21, [sp, #64]
2bd711378:     	stp	x19, x25, [sp, #48]
2bd71137c:     	adrp	x8, #569344
2bd711380:     	add	x8, x8, #3931
2bd711384:     	stp	x26, x8, [sp, #32]
2bd711388:     	stp	x24, x27, [sp, #16]
2bd71138c:     	adrp	x1, #569344
2bd711390:     	add	x1, x1, #3974
2bd711394:     	str	x28, [sp, #8]
2bd711398:     	b	0x2bd7115c8 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x418>
2bd71139c:     	stp	x21, x22, [sp, #64]
2bd7113a0:     	stp	x19, x20, [sp, #48]
2bd7113a4:     	adrp	x8, #569344
2bd7113a8:     	add	x8, x8, #3789
2bd7113ac:     	mov	w9, #13737
2bd7113b0:     	stp	x9, x8, [sp, #32]
2bd7113b4:     	adrp	x8, #667648
2bd7113b8:     	add	x8, x8, #1019
2bd7113bc:     	stp	x0, x8, [sp, #16]
2bd7113c0:     	mov	w8, #30
2bd7113c4:     	adrp	x1, #532480
2bd7113c8:     	add	x1, x1, #2725
2bd7113cc:     	str	x8, [sp, #8]
2bd7113d0:     	str	x23, [sp]
2bd7113d4:     	mov	w0, #3
2bd7113d8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7113dc:     	mov	w21, #-1001
2bd7113e0:     	b	0x2bd711814 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x664>
2bd7113e4:     	mov	w25, #0
2bd7113e8:     	ldur	w8, [x29, #-84]
2bd7113ec:     	tbnz	w8, #31, 0x2bd7114c4 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x314>
2bd7113f0:     	add	x9, x19, #18, lsl #12
2bd7113f4:     	add	x26, x9, #3372
2bd7113f8:     	ldr	w9, [x26]
2bd7113fc:     	tbnz	w9, #31, 0x2bd711574 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x3c4>
2bd711400:     	cmp	w8, w9
2bd711404:     	b.eq	0x2bd711574 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x3c4>
2bd711408:     	mov	w0, #30
2bd71140c:     	mov	w1, #4
2bd711410:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd711414:     	cbz	w0, 0x2bd711694 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x4e4>
2bd711418:     	mov	w0, #30
2bd71141c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd711420:     	mov	x24, x0
2bd711424:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711428:     	mov	x23, x0
2bd71142c:     	mov	w0, #4
2bd711430:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711434:     	ldr	x8, [x19, #64]
2bd711438:     	ldur	w9, [x29, #-84]
2bd71143c:     	ldr	w10, [x26]
2bd711440:     	cbz	w24, 0x2bd711650 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x4a0>
2bd711444:     	stp	x9, x10, [sp, #88]
2bd711448:     	stp	x21, x22, [sp, #72]
2bd71144c:     	stp	x8, x20, [sp, #56]
2bd711450:     	adrp	x24, #667648
2bd711454:     	add	x24, x24, #1058
2bd711458:     	mov	w25, #13767
2bd71145c:     	stp	x24, x19, [sp, #40]
2bd711460:     	adrp	x27, #667648
2bd711464:     	add	x27, x27, #1019
2bd711468:     	stp	x27, x25, [sp, #24]
2bd71146c:     	str	x0, [sp, #16]
2bd711470:     	mov	w28, #30
2bd711474:     	adrp	x0, #593920
2bd711478:     	add	x0, x0, #1439
2bd71147c:     	stp	x23, x28, [sp]
2bd711480:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd711484:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711488:     	mov	x23, x0
2bd71148c:     	mov	w0, #4
2bd711490:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711494:     	ldr	x8, [x19, #64]
2bd711498:     	ldur	w9, [x29, #-84]
2bd71149c:     	ldr	w10, [x26]
2bd7114a0:     	stp	x9, x10, [sp, #88]
2bd7114a4:     	stp	x21, x22, [sp, #72]
2bd7114a8:     	stp	x8, x20, [sp, #56]
2bd7114ac:     	stp	x24, x19, [sp, #40]
2bd7114b0:     	stp	x27, x25, [sp, #24]
2bd7114b4:     	stp	x28, x0, [sp, #8]
2bd7114b8:     	adrp	x1, #593920
2bd7114bc:     	add	x1, x1, #1557
2bd7114c0:     	b	0x2bd711688 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x4d8>
2bd7114c4:     	mov	w0, #30
2bd7114c8:     	mov	w1, #4
2bd7114cc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7114d0:     	cbz	w0, 0x2bd711648 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x498>
2bd7114d4:     	mov	w0, #30
2bd7114d8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7114dc:     	mov	x24, x0
2bd7114e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7114e4:     	mov	x23, x0
2bd7114e8:     	mov	w0, #4
2bd7114ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7114f0:     	ldr	x8, [x19, #64]
2bd7114f4:     	ldur	w9, [x29, #-84]
2bd7114f8:     	cbz	w24, 0x2bd711604 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x454>
2bd7114fc:     	stp	x22, x9, [sp, #80]
2bd711500:     	stp	x20, x21, [sp, #64]
2bd711504:     	stp	x19, x8, [sp, #48]
2bd711508:     	adrp	x24, #667648
2bd71150c:     	add	x24, x24, #1042
2bd711510:     	mov	w25, #13762
2bd711514:     	stp	x25, x24, [sp, #32]
2bd711518:     	adrp	x26, #667648
2bd71151c:     	add	x26, x26, #1019
2bd711520:     	stp	x0, x26, [sp, #16]
2bd711524:     	mov	w27, #30
2bd711528:     	adrp	x0, #577536
2bd71152c:     	add	x0, x0, #247
2bd711530:     	stp	x23, x27, [sp]
2bd711534:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd711538:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71153c:     	mov	x23, x0
2bd711540:     	mov	w0, #4
2bd711544:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711548:     	ldr	x8, [x19, #64]
2bd71154c:     	ldur	w9, [x29, #-84]
2bd711550:     	stp	x22, x9, [sp, #80]
2bd711554:     	stp	x20, x21, [sp, #64]
2bd711558:     	stp	x19, x8, [sp, #48]
2bd71155c:     	stp	x25, x24, [sp, #32]
2bd711560:     	stp	x0, x26, [sp, #16]
2bd711564:     	adrp	x1, #577536
2bd711568:     	add	x1, x1, #322
2bd71156c:     	str	x27, [sp, #8]
2bd711570:     	b	0x2bd71163c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x48c>
2bd711574:     	str	w8, [x26]
2bd711578:     	cmp	w8, #19
2bd71157c:     	b.gt	0x2bd7115dc <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x42c>
2bd711580:     	cbz	w8, 0x2bd7115ec <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x43c>
2bd711584:     	cmp	w8, #1
2bd711588:     	b.eq	0x2bd7115f8 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x448>
2bd71158c:     	b	0x2bd71169c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x4ec>
2bd711590:     	stp	x22, x0, [sp, #80]
2bd711594:     	stp	x20, x21, [sp, #64]
2bd711598:     	stp	x19, x26, [sp, #48]
2bd71159c:     	adrp	x8, #569344
2bd7115a0:     	add	x8, x8, #3931
2bd7115a4:     	mov	w9, #13747
2bd7115a8:     	stp	x9, x8, [sp, #32]
2bd7115ac:     	adrp	x8, #667648
2bd7115b0:     	add	x8, x8, #1019
2bd7115b4:     	stp	x24, x8, [sp, #16]
2bd7115b8:     	mov	w8, #30
2bd7115bc:     	adrp	x1, #569344
2bd7115c0:     	add	x1, x1, #3974
2bd7115c4:     	str	x8, [sp, #8]
2bd7115c8:     	str	x23, [sp]
2bd7115cc:     	mov	w0, #3
2bd7115d0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7115d4:     	mov	w21, #-2003
2bd7115d8:     	b	0x2bd711814 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x664>
2bd7115dc:     	cmp	w8, #20
2bd7115e0:     	b.eq	0x2bd7115f8 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x448>
2bd7115e4:     	cmp	w8, #37
2bd7115e8:     	b.ne	0x2bd71169c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x4ec>
2bd7115ec:     	mov	w21, #0
2bd7115f0:     	str	wzr, [x19, #2540]
2bd7115f4:     	b	0x2bd711758 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x5a8>
2bd7115f8:     	mov	w21, #0
2bd7115fc:     	str	w8, [x19, #2540]
2bd711600:     	b	0x2bd711758 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x5a8>
2bd711604:     	stp	x22, x9, [sp, #80]
2bd711608:     	stp	x20, x21, [sp, #64]
2bd71160c:     	stp	x19, x8, [sp, #48]
2bd711610:     	adrp	x8, #667648
2bd711614:     	add	x8, x8, #1042
2bd711618:     	mov	w9, #13762
2bd71161c:     	stp	x9, x8, [sp, #32]
2bd711620:     	adrp	x8, #667648
2bd711624:     	add	x8, x8, #1019
2bd711628:     	stp	x0, x8, [sp, #16]
2bd71162c:     	mov	w8, #30
2bd711630:     	adrp	x1, #577536
2bd711634:     	add	x1, x1, #322
2bd711638:     	str	x8, [sp, #8]
2bd71163c:     	str	x23, [sp]
2bd711640:     	mov	w0, #3
2bd711644:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711648:     	mov	w21, #-2004
2bd71164c:     	b	0x2bd711814 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x664>
2bd711650:     	stp	x9, x10, [sp, #88]
2bd711654:     	stp	x21, x22, [sp, #72]
2bd711658:     	stp	x8, x20, [sp, #56]
2bd71165c:     	adrp	x8, #667648
2bd711660:     	add	x8, x8, #1058
2bd711664:     	mov	w9, #13767
2bd711668:     	stp	x8, x19, [sp, #40]
2bd71166c:     	adrp	x8, #667648
2bd711670:     	add	x8, x8, #1019
2bd711674:     	stp	x8, x9, [sp, #24]
2bd711678:     	mov	w8, #30
2bd71167c:     	adrp	x1, #593920
2bd711680:     	add	x1, x1, #1557
2bd711684:     	stp	x8, x0, [sp, #8]
2bd711688:     	str	x23, [sp]
2bd71168c:     	mov	w0, #3
2bd711690:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711694:     	mov	w21, #-1002
2bd711698:     	b	0x2bd711814 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x664>
2bd71169c:     	mov	w0, #30
2bd7116a0:     	mov	w1, #4
2bd7116a4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7116a8:     	cbz	w0, 0x2bd711754 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x5a4>
2bd7116ac:     	mov	w0, #30
2bd7116b0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7116b4:     	mov	x24, x0
2bd7116b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7116bc:     	mov	x23, x0
2bd7116c0:     	mov	w0, #4
2bd7116c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7116c8:     	ldur	w8, [x29, #-84]
2bd7116cc:     	ldr	x9, [x19, #64]
2bd7116d0:     	cbz	w24, 0x2bd71172c <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x57c>
2bd7116d4:     	stp	x21, x22, [sp, #56]
2bd7116d8:     	stp	x9, x20, [sp, #40]
2bd7116dc:     	stp	x8, x19, [sp, #24]
2bd7116e0:     	str	x0, [sp, #16]
2bd7116e4:     	mov	w24, #30
2bd7116e8:     	adrp	x0, #593920
2bd7116ec:     	add	x0, x0, #1631
2bd7116f0:     	stp	x23, x24, [sp]
2bd7116f4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7116f8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7116fc:     	mov	x23, x0
2bd711700:     	mov	w0, #4
2bd711704:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711708:     	ldr	x8, [x19, #64]
2bd71170c:     	ldur	w9, [x29, #-84]
2bd711710:     	stp	x21, x22, [sp, #56]
2bd711714:     	stp	x8, x20, [sp, #40]
2bd711718:     	stp	x9, x19, [sp, #24]
2bd71171c:     	stp	x24, x0, [sp, #8]
2bd711720:     	adrp	x1, #593920
2bd711724:     	add	x1, x1, #1713
2bd711728:     	b	0x2bd711748 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x598>
2bd71172c:     	stp	x21, x22, [sp, #56]
2bd711730:     	stp	x9, x20, [sp, #40]
2bd711734:     	stp	x8, x19, [sp, #24]
2bd711738:     	mov	w8, #30
2bd71173c:     	adrp	x1, #593920
2bd711740:     	add	x1, x1, #1713
2bd711744:     	stp	x8, x0, [sp, #8]
2bd711748:     	str	x23, [sp]
2bd71174c:     	mov	w0, #3
2bd711750:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711754:     	mov	w21, #-2004
2bd711758:     	mov	w0, #30
2bd71175c:     	mov	w1, #7
2bd711760:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd711764:     	cbz	w0, 0x2bd711814 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x664>
2bd711768:     	mov	w0, #30
2bd71176c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd711770:     	mov	x23, x0
2bd711774:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711778:     	mov	x22, x0
2bd71177c:     	mov	w0, #7
2bd711780:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711784:     	ldr	x8, [x19, #64]
2bd711788:     	ldr	x9, [x20]
2bd71178c:     	ldur	w10, [x29, #-84]
2bd711790:     	cbz	w23, 0x2bd7117ec <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x63c>
2bd711794:     	stp	x25, x10, [sp, #48]
2bd711798:     	stp	x8, x9, [sp, #32]
2bd71179c:     	stp	x0, x19, [sp, #16]
2bd7117a0:     	mov	w23, #30
2bd7117a4:     	adrp	x0, #569344
2bd7117a8:     	add	x0, x0, #4042
2bd7117ac:     	stp	x22, x23, [sp]
2bd7117b0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7117b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7117b8:     	mov	x22, x0
2bd7117bc:     	mov	w0, #7
2bd7117c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7117c4:     	ldr	x8, [x19, #64]
2bd7117c8:     	ldr	x9, [x20]
2bd7117cc:     	ldur	w10, [x29, #-84]
2bd7117d0:     	stp	x25, x10, [sp, #48]
2bd7117d4:     	stp	x8, x9, [sp, #32]
2bd7117d8:     	stp	x0, x19, [sp, #16]
2bd7117dc:     	adrp	x1, #569344
2bd7117e0:     	add	x1, x1, #4085
2bd7117e4:     	str	x23, [sp, #8]
2bd7117e8:     	b	0x2bd711808 <__Z22AVE_Prop_HEVC_SetUsagePvS_PK10__CFStringPKv+0x658>
2bd7117ec:     	stp	x25, x10, [sp, #48]
2bd7117f0:     	stp	x8, x9, [sp, #32]
2bd7117f4:     	stp	x0, x19, [sp, #16]
2bd7117f8:     	mov	w8, #30
2bd7117fc:     	adrp	x1, #569344
2bd711800:     	add	x1, x1, #4085
2bd711804:     	str	x8, [sp, #8]
2bd711808:     	str	x22, [sp]
2bd71180c:     	mov	w0, #3
2bd711810:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711814:     	mov	x0, x21
2bd711818:     	ldp	x29, x30, [sp, #192]
2bd71181c:     	ldp	x20, x19, [sp, #176]
2bd711820:     	ldp	x22, x21, [sp, #160]
2bd711824:     	ldp	x24, x23, [sp, #144]
2bd711828:     	ldp	x26, x25, [sp, #128]
2bd71182c:     	ldp	x28, x27, [sp, #112]
2bd711830:     	add	sp, sp, #208
2bd711834:     	<unknown>
### 00000002bd711838
00000002bd711838 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_>:
2bd711838:     	hint	#27
2bd71183c:     	sub	sp, sp, #208
2bd711840:     	stp	x28, x27, [sp, #112]
2bd711844:     	stp	x26, x25, [sp, #128]
2bd711848:     	stp	x24, x23, [sp, #144]
2bd71184c:     	stp	x22, x21, [sp, #160]
2bd711850:     	stp	x20, x19, [sp, #176]
2bd711854:     	stp	x29, x30, [sp, #192]
2bd711858:     	add	x29, sp, #192
2bd71185c:     	mov	x23, x4
2bd711860:     	mov	x22, x3
2bd711864:     	mov	x21, x2
2bd711868:     	mov	x20, x1
2bd71186c:     	mov	x19, x0
2bd711870:     	cbz	x0, 0x2bd711944 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x10c>
2bd711874:     	cbz	x20, 0x2bd711944 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x10c>
2bd711878:     	cbz	x22, 0x2bd711944 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x10c>
2bd71187c:     	cbz	x23, 0x2bd711944 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x10c>
2bd711880:     	add	x8, x19, #18, lsl #12
2bd711884:     	add	x8, x8, #3372
2bd711888:     	ldr	w8, [x8]
2bd71188c:     	bic	w8, w8, w8, asr #31
2bd711890:     	stur	w8, [x29, #-84]
2bd711894:     	sub	x2, x29, #84
2bd711898:     	mov	x0, x21
2bd71189c:     	mov	w1, #3
2bd7118a0:     	bl	0x2c00fab60 <_vsnprintf+0x2c00fab60>
2bd7118a4:     	cbz	x0, 0x2bd7119e0 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x1a8>
2bd7118a8:     	mov	x24, x0
2bd7118ac:     	str	x0, [x23]
2bd7118b0:     	mov	w0, #30
2bd7118b4:     	mov	w1, #7
2bd7118b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7118bc:     	cbz	w0, 0x2bd711b54 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x31c>
2bd7118c0:     	mov	w0, #30
2bd7118c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7118c8:     	mov	x22, x0
2bd7118cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7118d0:     	mov	x21, x0
2bd7118d4:     	mov	w0, #7
2bd7118d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7118dc:     	ldr	x8, [x19, #64]
2bd7118e0:     	ldr	x9, [x20]
2bd7118e4:     	ldur	w10, [x29, #-84]
2bd7118e8:     	cbz	w22, 0x2bd711adc <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x2a4>
2bd7118ec:     	stp	x10, x24, [sp, #48]
2bd7118f0:     	stp	x8, x9, [sp, #32]
2bd7118f4:     	stp	x0, x19, [sp, #16]
2bd7118f8:     	mov	w22, #30
2bd7118fc:     	adrp	x0, #573440
2bd711900:     	add	x0, x0, #341
2bd711904:     	stp	x21, x22, [sp]
2bd711908:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71190c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711910:     	mov	x21, x0
2bd711914:     	mov	w0, #7
2bd711918:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71191c:     	ldr	x8, [x19, #64]
2bd711920:     	ldr	x9, [x20]
2bd711924:     	ldur	w10, [x29, #-84]
2bd711928:     	stp	x10, x24, [sp, #48]
2bd71192c:     	stp	x8, x9, [sp, #32]
2bd711930:     	stp	x0, x19, [sp, #16]
2bd711934:     	adrp	x1, #573440
2bd711938:     	add	x1, x1, #384
2bd71193c:     	str	x22, [sp, #8]
2bd711940:     	b	0x2bd711af8 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x2c0>
2bd711944:     	mov	w0, #30
2bd711948:     	mov	w1, #4
2bd71194c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd711950:     	cbz	w0, 0x2bd711ad4 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x29c>
2bd711954:     	mov	w0, #30
2bd711958:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71195c:     	mov	x25, x0
2bd711960:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711964:     	mov	x24, x0
2bd711968:     	mov	w0, #4
2bd71196c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711970:     	cbz	w25, 0x2bd711a94 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x25c>
2bd711974:     	stp	x22, x23, [sp, #72]
2bd711978:     	stp	x20, x21, [sp, #56]
2bd71197c:     	adrp	x25, #569344
2bd711980:     	add	x25, x25, #3789
2bd711984:     	mov	w26, #13831
2bd711988:     	stp	x25, x19, [sp, #40]
2bd71198c:     	adrp	x27, #667648
2bd711990:     	add	x27, x27, #1113
2bd711994:     	stp	x27, x26, [sp, #24]
2bd711998:     	str	x0, [sp, #16]
2bd71199c:     	mov	w28, #30
2bd7119a0:     	adrp	x0, #573440
2bd7119a4:     	add	x0, x0, #31
2bd7119a8:     	stp	x24, x28, [sp]
2bd7119ac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7119b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7119b4:     	mov	x24, x0
2bd7119b8:     	mov	w0, #4
2bd7119bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7119c0:     	stp	x22, x23, [sp, #72]
2bd7119c4:     	stp	x20, x21, [sp, #56]
2bd7119c8:     	stp	x25, x19, [sp, #40]
2bd7119cc:     	stp	x27, x26, [sp, #24]
2bd7119d0:     	stp	x28, x0, [sp, #8]
2bd7119d4:     	adrp	x1, #573440
2bd7119d8:     	add	x1, x1, #119
2bd7119dc:     	b	0x2bd711ac8 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x290>
2bd7119e0:     	mov	w0, #30
2bd7119e4:     	mov	w1, #4
2bd7119e8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7119ec:     	cbz	w0, 0x2bd711b50 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x318>
2bd7119f0:     	mov	w0, #30
2bd7119f4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7119f8:     	mov	x25, x0
2bd7119fc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711a00:     	mov	x24, x0
2bd711a04:     	mov	w0, #4
2bd711a08:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711a0c:     	ldr	x8, [x19, #64]
2bd711a10:     	ldur	w9, [x29, #-84]
2bd711a14:     	cbz	w25, 0x2bd711b0c <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x2d4>
2bd711a18:     	stp	x23, x9, [sp, #88]
2bd711a1c:     	stp	x21, x22, [sp, #72]
2bd711a20:     	stp	x8, x20, [sp, #56]
2bd711a24:     	adrp	x25, #573440
2bd711a28:     	add	x25, x25, #252
2bd711a2c:     	mov	w26, #13849
2bd711a30:     	stp	x25, x19, [sp, #40]
2bd711a34:     	adrp	x27, #667648
2bd711a38:     	add	x27, x27, #1113
2bd711a3c:     	stp	x27, x26, [sp, #24]
2bd711a40:     	str	x0, [sp, #16]
2bd711a44:     	mov	w28, #30
2bd711a48:     	adrp	x0, #573440
2bd711a4c:     	add	x0, x0, #177
2bd711a50:     	stp	x24, x28, [sp]
2bd711a54:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd711a58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd711a5c:     	mov	x24, x0
2bd711a60:     	mov	w0, #4
2bd711a64:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd711a68:     	ldr	x8, [x19, #64]
2bd711a6c:     	ldur	w9, [x29, #-84]
2bd711a70:     	stp	x23, x9, [sp, #88]
2bd711a74:     	stp	x21, x22, [sp, #72]
2bd711a78:     	stp	x8, x20, [sp, #56]
2bd711a7c:     	stp	x25, x19, [sp, #40]
2bd711a80:     	stp	x27, x26, [sp, #24]
2bd711a84:     	stp	x28, x0, [sp, #8]
2bd711a88:     	adrp	x1, #573440
2bd711a8c:     	add	x1, x1, #267
2bd711a90:     	b	0x2bd711b44 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x30c>
2bd711a94:     	stp	x22, x23, [sp, #72]
2bd711a98:     	stp	x20, x21, [sp, #56]
2bd711a9c:     	adrp	x8, #569344
2bd711aa0:     	add	x8, x8, #3789
2bd711aa4:     	mov	w9, #13831
2bd711aa8:     	stp	x8, x19, [sp, #40]
2bd711aac:     	adrp	x8, #667648
2bd711ab0:     	add	x8, x8, #1113
2bd711ab4:     	stp	x8, x9, [sp, #24]
2bd711ab8:     	mov	w8, #30
2bd711abc:     	adrp	x1, #573440
2bd711ac0:     	add	x1, x1, #119
2bd711ac4:     	stp	x8, x0, [sp, #8]
2bd711ac8:     	str	x24, [sp]
2bd711acc:     	mov	w0, #3
2bd711ad0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711ad4:     	mov	w0, #-1001
2bd711ad8:     	b	0x2bd711b54 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x31c>
2bd711adc:     	stp	x10, x24, [sp, #48]
2bd711ae0:     	stp	x8, x9, [sp, #32]
2bd711ae4:     	stp	x0, x19, [sp, #16]
2bd711ae8:     	mov	w8, #30
2bd711aec:     	adrp	x1, #573440
2bd711af0:     	add	x1, x1, #384
2bd711af4:     	str	x8, [sp, #8]
2bd711af8:     	str	x21, [sp]
2bd711afc:     	mov	w0, #3
2bd711b00:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711b04:     	mov	w0, #0
2bd711b08:     	b	0x2bd711b54 <__Z22AVE_Prop_HEVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x31c>
2bd711b0c:     	stp	x23, x9, [sp, #88]
2bd711b10:     	stp	x21, x22, [sp, #72]
2bd711b14:     	stp	x8, x20, [sp, #56]
2bd711b18:     	adrp	x8, #573440
2bd711b1c:     	add	x8, x8, #252
2bd711b20:     	mov	w9, #13849
2bd711b24:     	stp	x8, x19, [sp, #40]
2bd711b28:     	adrp	x8, #667648
2bd711b2c:     	add	x8, x8, #1113
2bd711b30:     	stp	x8, x9, [sp, #24]
2bd711b34:     	mov	w8, #30
2bd711b38:     	adrp	x1, #573440
2bd711b3c:     	add	x1, x1, #267
2bd711b40:     	stp	x8, x0, [sp, #8]
2bd711b44:     	str	x24, [sp]
2bd711b48:     	mov	w0, #3
2bd711b4c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd711b50:     	mov	w0, #-1003
2bd711b54:     	ldp	x29, x30, [sp, #192]
2bd711b58:     	ldp	x20, x19, [sp, #176]
2bd711b5c:     	ldp	x22, x21, [sp, #160]
2bd711b60:     	ldp	x24, x23, [sp, #144]
2bd711b64:     	ldp	x26, x25, [sp, #128]
2bd711b68:     	ldp	x28, x27, [sp, #112]
2bd711b6c:     	add	sp, sp, #208
2bd711b70:     	<unknown>
### 00000002bd71e8b8
00000002bd71e8b8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv>:
2bd71e8b8:     	hint	#27
2bd71e8bc:     	sub	sp, sp, #224
2bd71e8c0:     	stp	x28, x27, [sp, #128]
2bd71e8c4:     	stp	x26, x25, [sp, #144]
2bd71e8c8:     	stp	x24, x23, [sp, #160]
2bd71e8cc:     	stp	x22, x21, [sp, #176]
2bd71e8d0:     	stp	x20, x19, [sp, #192]
2bd71e8d4:     	stp	x29, x30, [sp, #208]
2bd71e8d8:     	add	x29, sp, #208
2bd71e8dc:     	mov	x22, x3
2bd71e8e0:     	mov	x21, x2
2bd71e8e4:     	mov	x20, x1
2bd71e8e8:     	mov	x19, x0
2bd71e8ec:     	stur	wzr, [x29, #-84]
2bd71e8f0:     	cbz	x0, 0x2bd71e9f8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x140>
2bd71e8f4:     	cbz	x20, 0x2bd71e9f8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x140>
2bd71e8f8:     	cbz	x21, 0x2bd71e9f8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x140>
2bd71e8fc:     	cbz	x22, 0x2bd71e9f8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x140>
2bd71e900:     	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd71e904:     	mov	x23, x0
2bd71e908:     	mov	x0, x22
2bd71e90c:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd71e910:     	cmp	x23, x0
2bd71e914:     	b.ne	0x2bd71ea90 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x1d8>
2bd71e918:     	sub	x2, x29, #84
2bd71e91c:     	mov	x0, x22
2bd71e920:     	mov	w1, #3
2bd71e924:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd71e928:     	ldur	w8, [x29, #-84]
2bd71e92c:     	sub	w9, w8, #1
2bd71e930:     	cmp	w9, #100
2bd71e934:     	b.hs	0x2bd71eba0 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x2e8>
2bd71e938:     	cmp	w8, #4
2bd71e93c:     	b.eq	0x2bd71e948 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x90>
2bd71e940:     	cmp	w8, #2
2bd71e944:     	b.ne	0x2bd71e954 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x9c>
2bd71e948:     	ldr	w9, [x19, #792]
2bd71e94c:     	cmp	w9, #1
2bd71e950:     	b.ne	0x2bd71eca8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x3f0>
2bd71e954:     	add	x9, x19, #19, lsl #12
2bd71e958:     	str	w8, [x9, #160]!
2bd71e95c:     	str	w8, [x19, #1748]
2bd71e960:     	mov	w8, #1
2bd71e964:     	strb	w8, [x19, #2447]
2bd71e968:     	mov	w0, #30
2bd71e96c:     	mov	w1, #7
2bd71e970:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71e974:     	cbz	w0, 0x2bd71ee00 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x548>
2bd71e978:     	mov	w0, #30
2bd71e97c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71e980:     	mov	x22, x0
2bd71e984:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71e988:     	mov	x21, x0
2bd71e98c:     	mov	w0, #7
2bd71e990:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71e994:     	ldr	x8, [x19, #64]
2bd71e998:     	ldr	x9, [x20]
2bd71e99c:     	ldur	w10, [x29, #-84]
2bd71e9a0:     	cbz	w22, 0x2bd71ed8c <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x4d4>
2bd71e9a4:     	stp	x9, x10, [sp, #40]
2bd71e9a8:     	stp	x19, x8, [sp, #24]
2bd71e9ac:     	str	x0, [sp, #16]
2bd71e9b0:     	mov	w22, #30
2bd71e9b4:     	adrp	x0, #532480
2bd71e9b8:     	add	x0, x0, #1098
2bd71e9bc:     	stp	x21, x22, [sp]
2bd71e9c0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71e9c4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71e9c8:     	mov	x21, x0
2bd71e9cc:     	mov	w0, #7
2bd71e9d0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71e9d4:     	ldr	x8, [x19, #64]
2bd71e9d8:     	ldr	x9, [x20]
2bd71e9dc:     	ldur	w10, [x29, #-84]
2bd71e9e0:     	stp	x9, x10, [sp, #40]
2bd71e9e4:     	stp	x19, x8, [sp, #24]
2bd71e9e8:     	stp	x22, x0, [sp, #8]
2bd71e9ec:     	adrp	x1, #532480
2bd71e9f0:     	add	x1, x1, #1138
2bd71e9f4:     	b	0x2bd71eda4 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x4ec>
2bd71e9f8:     	mov	w0, #30
2bd71e9fc:     	mov	w1, #4
2bd71ea00:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ea04:     	cbz	w0, 0x2bd71eb98 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x2e0>
2bd71ea08:     	mov	w0, #30
2bd71ea0c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71ea10:     	mov	x24, x0
2bd71ea14:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ea18:     	mov	x23, x0
2bd71ea1c:     	mov	w0, #4
2bd71ea20:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ea24:     	cbz	w24, 0x2bd71eb58 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x2a0>
2bd71ea28:     	stp	x21, x22, [sp, #64]
2bd71ea2c:     	stp	x19, x20, [sp, #48]
2bd71ea30:     	adrp	x24, #516096
2bd71ea34:     	add	x24, x24, #3789
2bd71ea38:     	mov	w25, #16855
2bd71ea3c:     	stp	x25, x24, [sp, #32]
2bd71ea40:     	adrp	x26, #614400
2bd71ea44:     	add	x26, x26, #3925
2bd71ea48:     	stp	x0, x26, [sp, #16]
2bd71ea4c:     	mov	w27, #30
2bd71ea50:     	adrp	x0, #479232
2bd71ea54:     	add	x0, x0, #2616
2bd71ea58:     	stp	x23, x27, [sp]
2bd71ea5c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71ea60:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ea64:     	mov	x23, x0
2bd71ea68:     	mov	w0, #4
2bd71ea6c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ea70:     	stp	x21, x22, [sp, #64]
2bd71ea74:     	stp	x19, x20, [sp, #48]
2bd71ea78:     	stp	x25, x24, [sp, #32]
2bd71ea7c:     	stp	x0, x26, [sp, #16]
2bd71ea80:     	adrp	x1, #479232
2bd71ea84:     	add	x1, x1, #2725
2bd71ea88:     	str	x27, [sp, #8]
2bd71ea8c:     	b	0x2bd71eb8c <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x2d4>
2bd71ea90:     	mov	w0, #30
2bd71ea94:     	mov	w1, #4
2bd71ea98:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ea9c:     	cbz	w0, 0x2bd71eca0 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x3e8>
2bd71eaa0:     	mov	w0, #30
2bd71eaa4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71eaa8:     	mov	x25, x0
2bd71eaac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71eab0:     	mov	x23, x0
2bd71eab4:     	mov	w0, #4
2bd71eab8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71eabc:     	mov	x24, x0
2bd71eac0:     	ldr	x26, [x19, #64]
2bd71eac4:     	mov	x0, x22
2bd71eac8:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd71eacc:     	cbz	w25, 0x2bd71ec5c <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x3a4>
2bd71ead0:     	stp	x22, x0, [sp, #80]
2bd71ead4:     	stp	x20, x21, [sp, #64]
2bd71ead8:     	stp	x19, x26, [sp, #48]
2bd71eadc:     	adrp	x8, #516096
2bd71eae0:     	add	x8, x8, #3931
2bd71eae4:     	mov	w26, #16865
2bd71eae8:     	stp	x26, x8, [sp, #32]
2bd71eaec:     	adrp	x27, #614400
2bd71eaf0:     	add	x27, x27, #3925
2bd71eaf4:     	stp	x24, x27, [sp, #16]
2bd71eaf8:     	mov	w28, #30
2bd71eafc:     	adrp	x0, #516096
2bd71eb00:     	add	x0, x0, #3862
2bd71eb04:     	stp	x23, x28, [sp]
2bd71eb08:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71eb0c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71eb10:     	mov	x23, x0
2bd71eb14:     	mov	w0, #4
2bd71eb18:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71eb1c:     	mov	x24, x0
2bd71eb20:     	ldr	x25, [x19, #64]
2bd71eb24:     	mov	x0, x22
2bd71eb28:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd71eb2c:     	stp	x22, x0, [sp, #80]
2bd71eb30:     	stp	x20, x21, [sp, #64]
2bd71eb34:     	stp	x19, x25, [sp, #48]
2bd71eb38:     	adrp	x8, #516096
2bd71eb3c:     	add	x8, x8, #3931
2bd71eb40:     	stp	x26, x8, [sp, #32]
2bd71eb44:     	stp	x24, x27, [sp, #16]
2bd71eb48:     	adrp	x1, #516096
2bd71eb4c:     	add	x1, x1, #3974
2bd71eb50:     	str	x28, [sp, #8]
2bd71eb54:     	b	0x2bd71ec94 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x3dc>
2bd71eb58:     	stp	x21, x22, [sp, #64]
2bd71eb5c:     	stp	x19, x20, [sp, #48]
2bd71eb60:     	adrp	x8, #516096
2bd71eb64:     	add	x8, x8, #3789
2bd71eb68:     	mov	w9, #16855
2bd71eb6c:     	stp	x9, x8, [sp, #32]
2bd71eb70:     	adrp	x8, #614400
2bd71eb74:     	add	x8, x8, #3925
2bd71eb78:     	stp	x0, x8, [sp, #16]
2bd71eb7c:     	mov	w8, #30
2bd71eb80:     	adrp	x1, #479232
2bd71eb84:     	add	x1, x1, #2725
2bd71eb88:     	str	x8, [sp, #8]
2bd71eb8c:     	str	x23, [sp]
2bd71eb90:     	mov	w0, #3
2bd71eb94:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71eb98:     	mov	w0, #-1001
2bd71eb9c:     	b	0x2bd71ee00 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x548>
2bd71eba0:     	mov	w0, #30
2bd71eba4:     	mov	w1, #4
2bd71eba8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ebac:     	cbz	w0, 0x2bd71edfc <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x544>
2bd71ebb0:     	mov	w0, #30
2bd71ebb4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71ebb8:     	mov	x24, x0
2bd71ebbc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ebc0:     	mov	x23, x0
2bd71ebc4:     	mov	w0, #4
2bd71ebc8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ebcc:     	ldr	x8, [x19, #64]
2bd71ebd0:     	ldur	w9, [x29, #-84]
2bd71ebd4:     	cbz	w24, 0x2bd71ed4c <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x494>
2bd71ebd8:     	mov	w24, #100
2bd71ebdc:     	stp	xzr, x24, [sp, #96]
2bd71ebe0:     	stp	x22, x9, [sp, #80]
2bd71ebe4:     	stp	x20, x21, [sp, #64]
2bd71ebe8:     	stp	x19, x8, [sp, #48]
2bd71ebec:     	adrp	x25, #544768
2bd71ebf0:     	add	x25, x25, #1713
2bd71ebf4:     	mov	w26, #16874
2bd71ebf8:     	stp	x26, x25, [sp, #32]
2bd71ebfc:     	adrp	x27, #614400
2bd71ec00:     	add	x27, x27, #3925
2bd71ec04:     	stp	x0, x27, [sp, #16]
2bd71ec08:     	mov	w28, #30
2bd71ec0c:     	adrp	x0, #520192
2bd71ec10:     	add	x0, x0, #1255
2bd71ec14:     	stp	x23, x28, [sp]
2bd71ec18:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71ec1c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ec20:     	mov	x23, x0
2bd71ec24:     	mov	w0, #4
2bd71ec28:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ec2c:     	ldr	x8, [x19, #64]
2bd71ec30:     	ldur	w9, [x29, #-84]
2bd71ec34:     	stp	xzr, x24, [sp, #96]
2bd71ec38:     	stp	x22, x9, [sp, #80]
2bd71ec3c:     	stp	x20, x21, [sp, #64]
2bd71ec40:     	stp	x19, x8, [sp, #48]
2bd71ec44:     	stp	x26, x25, [sp, #32]
2bd71ec48:     	stp	x0, x27, [sp, #16]
2bd71ec4c:     	adrp	x1, #520192
2bd71ec50:     	add	x1, x1, #1368
2bd71ec54:     	str	x28, [sp, #8]
2bd71ec58:     	b	0x2bd71edf0 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x538>
2bd71ec5c:     	stp	x22, x0, [sp, #80]
2bd71ec60:     	stp	x20, x21, [sp, #64]
2bd71ec64:     	stp	x19, x26, [sp, #48]
2bd71ec68:     	adrp	x8, #516096
2bd71ec6c:     	add	x8, x8, #3931
2bd71ec70:     	mov	w9, #16865
2bd71ec74:     	stp	x9, x8, [sp, #32]
2bd71ec78:     	adrp	x8, #614400
2bd71ec7c:     	add	x8, x8, #3925
2bd71ec80:     	stp	x24, x8, [sp, #16]
2bd71ec84:     	mov	w8, #30
2bd71ec88:     	adrp	x1, #516096
2bd71ec8c:     	add	x1, x1, #3974
2bd71ec90:     	str	x8, [sp, #8]
2bd71ec94:     	str	x23, [sp]
2bd71ec98:     	mov	w0, #3
2bd71ec9c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71eca0:     	mov	w0, #-2003
2bd71eca4:     	b	0x2bd71ee00 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x548>
2bd71eca8:     	mov	w0, #30
2bd71ecac:     	mov	w1, #4
2bd71ecb0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ecb4:     	cbz	w0, 0x2bd71edfc <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x544>
2bd71ecb8:     	mov	w0, #30
2bd71ecbc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71ecc0:     	mov	x24, x0
2bd71ecc4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ecc8:     	mov	x23, x0
2bd71eccc:     	mov	w0, #4
2bd71ecd0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ecd4:     	ldr	x8, [x20]
2bd71ecd8:     	cbz	w24, 0x2bd71edb8 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x500>
2bd71ecdc:     	stp	x21, x22, [sp, #72]
2bd71ece0:     	stp	x19, x20, [sp, #56]
2bd71ece4:     	adrp	x24, #528384
2bd71ece8:     	add	x24, x24, #1717
2bd71ecec:     	mov	w25, #16882
2bd71ecf0:     	stp	x24, x8, [sp, #40]
2bd71ecf4:     	adrp	x26, #614400
2bd71ecf8:     	add	x26, x26, #3925
2bd71ecfc:     	stp	x26, x25, [sp, #24]
2bd71ed00:     	str	x0, [sp, #16]
2bd71ed04:     	mov	w27, #30
2bd71ed08:     	adrp	x0, #614400
2bd71ed0c:     	add	x0, x0, #3949
2bd71ed10:     	stp	x23, x27, [sp]
2bd71ed14:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71ed18:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ed1c:     	mov	x23, x0
2bd71ed20:     	mov	w0, #4
2bd71ed24:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ed28:     	ldr	x8, [x20]
2bd71ed2c:     	stp	x21, x22, [sp, #72]
2bd71ed30:     	stp	x19, x20, [sp, #56]
2bd71ed34:     	stp	x24, x8, [sp, #40]
2bd71ed38:     	stp	x26, x25, [sp, #24]
2bd71ed3c:     	stp	x27, x0, [sp, #8]
2bd71ed40:     	adrp	x1, #614400
2bd71ed44:     	add	x1, x1, #4025
2bd71ed48:     	b	0x2bd71edf0 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x538>
2bd71ed4c:     	mov	w10, #100
2bd71ed50:     	stp	xzr, x10, [sp, #96]
2bd71ed54:     	stp	x22, x9, [sp, #80]
2bd71ed58:     	stp	x20, x21, [sp, #64]
2bd71ed5c:     	stp	x19, x8, [sp, #48]
2bd71ed60:     	adrp	x8, #544768
2bd71ed64:     	add	x8, x8, #1713
2bd71ed68:     	mov	w9, #16874
2bd71ed6c:     	stp	x9, x8, [sp, #32]
2bd71ed70:     	adrp	x8, #614400
2bd71ed74:     	add	x8, x8, #3925
2bd71ed78:     	stp	x0, x8, [sp, #16]
2bd71ed7c:     	mov	w8, #30
2bd71ed80:     	adrp	x1, #520192
2bd71ed84:     	add	x1, x1, #1368
2bd71ed88:     	b	0x2bd71edec <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x534>
2bd71ed8c:     	stp	x9, x10, [sp, #40]
2bd71ed90:     	stp	x19, x8, [sp, #24]
2bd71ed94:     	mov	w8, #30
2bd71ed98:     	adrp	x1, #532480
2bd71ed9c:     	add	x1, x1, #1138
2bd71eda0:     	stp	x8, x0, [sp, #8]
2bd71eda4:     	str	x21, [sp]
2bd71eda8:     	mov	w0, #3
2bd71edac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71edb0:     	mov	w0, #0
2bd71edb4:     	b	0x2bd71ee00 <__Z23AVE_Prop_HEVC_SetRCModePvS_PK10__CFStringPKv+0x548>
2bd71edb8:     	stp	x21, x22, [sp, #72]
2bd71edbc:     	stp	x19, x20, [sp, #56]
2bd71edc0:     	str	x8, [sp, #48]
2bd71edc4:     	adrp	x8, #528384
2bd71edc8:     	add	x8, x8, #1717
2bd71edcc:     	mov	w9, #16882
2bd71edd0:     	stp	x9, x8, [sp, #32]
2bd71edd4:     	adrp	x8, #614400
2bd71edd8:     	add	x8, x8, #3925
2bd71eddc:     	stp	x0, x8, [sp, #16]
2bd71ede0:     	mov	w8, #30
2bd71ede4:     	adrp	x1, #614400
2bd71ede8:     	add	x1, x1, #4025
2bd71edec:     	str	x8, [sp, #8]
2bd71edf0:     	str	x23, [sp]
2bd71edf4:     	mov	w0, #3
2bd71edf8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71edfc:     	mov	w0, #-2004
2bd71ee00:     	ldp	x29, x30, [sp, #208]
2bd71ee04:     	ldp	x20, x19, [sp, #192]
2bd71ee08:     	ldp	x22, x21, [sp, #176]
2bd71ee0c:     	ldp	x24, x23, [sp, #160]
2bd71ee10:     	ldp	x26, x25, [sp, #144]
2bd71ee14:     	ldp	x28, x27, [sp, #128]
2bd71ee18:     	add	sp, sp, #224
2bd71ee1c:     	<unknown>
### 00000002bd71ee20
00000002bd71ee20 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_>:
2bd71ee20:     	hint	#27
2bd71ee24:     	sub	sp, sp, #208
2bd71ee28:     	stp	x28, x27, [sp, #112]
2bd71ee2c:     	stp	x26, x25, [sp, #128]
2bd71ee30:     	stp	x24, x23, [sp, #144]
2bd71ee34:     	stp	x22, x21, [sp, #160]
2bd71ee38:     	stp	x20, x19, [sp, #176]
2bd71ee3c:     	stp	x29, x30, [sp, #192]
2bd71ee40:     	add	x29, sp, #192
2bd71ee44:     	mov	x23, x4
2bd71ee48:     	mov	x22, x3
2bd71ee4c:     	mov	x21, x2
2bd71ee50:     	mov	x20, x1
2bd71ee54:     	mov	x19, x0
2bd71ee58:     	cbz	x0, 0x2bd71ef20 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x100>
2bd71ee5c:     	cbz	x20, 0x2bd71ef20 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x100>
2bd71ee60:     	cbz	x22, 0x2bd71ef20 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x100>
2bd71ee64:     	cbz	x23, 0x2bd71ef20 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x100>
2bd71ee68:     	ldr	w8, [x19, #1748]
2bd71ee6c:     	stur	w8, [x29, #-84]
2bd71ee70:     	sub	x2, x29, #84
2bd71ee74:     	mov	x0, x21
2bd71ee78:     	mov	w1, #3
2bd71ee7c:     	bl	0x2c00fab60 <_vsnprintf+0x2c00fab60>
2bd71ee80:     	cbz	x0, 0x2bd71efbc <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x19c>
2bd71ee84:     	mov	x24, x0
2bd71ee88:     	str	x0, [x23]
2bd71ee8c:     	mov	w0, #30
2bd71ee90:     	mov	w1, #7
2bd71ee94:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ee98:     	cbz	w0, 0x2bd71f130 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x310>
2bd71ee9c:     	mov	w0, #30
2bd71eea0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71eea4:     	mov	x22, x0
2bd71eea8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71eeac:     	mov	x21, x0
2bd71eeb0:     	mov	w0, #7
2bd71eeb4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71eeb8:     	ldr	x8, [x19, #64]
2bd71eebc:     	ldr	x9, [x20]
2bd71eec0:     	ldur	w10, [x29, #-84]
2bd71eec4:     	cbz	w22, 0x2bd71f0b8 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x298>
2bd71eec8:     	stp	x10, x24, [sp, #48]
2bd71eecc:     	stp	x8, x9, [sp, #32]
2bd71eed0:     	stp	x0, x19, [sp, #16]
2bd71eed4:     	mov	w22, #30
2bd71eed8:     	adrp	x0, #520192
2bd71eedc:     	add	x0, x0, #341
2bd71eee0:     	stp	x21, x22, [sp]
2bd71eee4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71eee8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71eeec:     	mov	x21, x0
2bd71eef0:     	mov	w0, #7
2bd71eef4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71eef8:     	ldr	x8, [x19, #64]
2bd71eefc:     	ldr	x9, [x20]
2bd71ef00:     	ldur	w10, [x29, #-84]
2bd71ef04:     	stp	x10, x24, [sp, #48]
2bd71ef08:     	stp	x8, x9, [sp, #32]
2bd71ef0c:     	stp	x0, x19, [sp, #16]
2bd71ef10:     	adrp	x1, #520192
2bd71ef14:     	add	x1, x1, #384
2bd71ef18:     	str	x22, [sp, #8]
2bd71ef1c:     	b	0x2bd71f0d4 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x2b4>
2bd71ef20:     	mov	w0, #30
2bd71ef24:     	mov	w1, #4
2bd71ef28:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71ef2c:     	cbz	w0, 0x2bd71f0b0 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x290>
2bd71ef30:     	mov	w0, #30
2bd71ef34:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71ef38:     	mov	x25, x0
2bd71ef3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ef40:     	mov	x24, x0
2bd71ef44:     	mov	w0, #4
2bd71ef48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ef4c:     	cbz	w25, 0x2bd71f070 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x250>
2bd71ef50:     	stp	x22, x23, [sp, #72]
2bd71ef54:     	stp	x20, x21, [sp, #56]
2bd71ef58:     	adrp	x25, #516096
2bd71ef5c:     	add	x25, x25, #3789
2bd71ef60:     	mov	w26, #16921
2bd71ef64:     	stp	x25, x19, [sp, #40]
2bd71ef68:     	adrp	x27, #618496
2bd71ef6c:     	add	x27, x27, #4
2bd71ef70:     	stp	x27, x26, [sp, #24]
2bd71ef74:     	str	x0, [sp, #16]
2bd71ef78:     	mov	w28, #30
2bd71ef7c:     	adrp	x0, #520192
2bd71ef80:     	add	x0, x0, #31
2bd71ef84:     	stp	x24, x28, [sp]
2bd71ef88:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71ef8c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71ef90:     	mov	x24, x0
2bd71ef94:     	mov	w0, #4
2bd71ef98:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71ef9c:     	stp	x22, x23, [sp, #72]
2bd71efa0:     	stp	x20, x21, [sp, #56]
2bd71efa4:     	stp	x25, x19, [sp, #40]
2bd71efa8:     	stp	x27, x26, [sp, #24]
2bd71efac:     	stp	x28, x0, [sp, #8]
2bd71efb0:     	adrp	x1, #520192
2bd71efb4:     	add	x1, x1, #119
2bd71efb8:     	b	0x2bd71f0a4 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x284>
2bd71efbc:     	mov	w0, #30
2bd71efc0:     	mov	w1, #4
2bd71efc4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd71efc8:     	cbz	w0, 0x2bd71f12c <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x30c>
2bd71efcc:     	mov	w0, #30
2bd71efd0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd71efd4:     	mov	x25, x0
2bd71efd8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71efdc:     	mov	x24, x0
2bd71efe0:     	mov	w0, #4
2bd71efe4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71efe8:     	ldr	x8, [x19, #64]
2bd71efec:     	ldur	w9, [x29, #-84]
2bd71eff0:     	cbz	w25, 0x2bd71f0e8 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x2c8>
2bd71eff4:     	stp	x23, x9, [sp, #88]
2bd71eff8:     	stp	x21, x22, [sp, #72]
2bd71effc:     	stp	x8, x20, [sp, #56]
2bd71f000:     	adrp	x25, #516096
2bd71f004:     	add	x25, x25, #252
2bd71f008:     	mov	w26, #16931
2bd71f00c:     	stp	x25, x19, [sp, #40]
2bd71f010:     	adrp	x27, #614400
2bd71f014:     	add	x27, x27, #4
2bd71f018:     	stp	x27, x26, [sp, #24]
2bd71f01c:     	str	x0, [sp, #16]
2bd71f020:     	mov	w28, #30
2bd71f024:     	adrp	x0, #516096
2bd71f028:     	add	x0, x0, #177
2bd71f02c:     	stp	x24, x28, [sp]
2bd71f030:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd71f034:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd71f038:     	mov	x24, x0
2bd71f03c:     	mov	w0, #4
2bd71f040:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd71f044:     	ldr	x8, [x19, #64]
2bd71f048:     	ldur	w9, [x29, #-84]
2bd71f04c:     	stp	x23, x9, [sp, #88]
2bd71f050:     	stp	x21, x22, [sp, #72]
2bd71f054:     	stp	x8, x20, [sp, #56]
2bd71f058:     	stp	x25, x19, [sp, #40]
2bd71f05c:     	stp	x27, x26, [sp, #24]
2bd71f060:     	stp	x28, x0, [sp, #8]
2bd71f064:     	adrp	x1, #516096
2bd71f068:     	add	x1, x1, #267
2bd71f06c:     	b	0x2bd71f120 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x300>
2bd71f070:     	stp	x22, x23, [sp, #72]
2bd71f074:     	stp	x20, x21, [sp, #56]
2bd71f078:     	adrp	x8, #512000
2bd71f07c:     	add	x8, x8, #3789
2bd71f080:     	mov	w9, #16921
2bd71f084:     	stp	x8, x19, [sp, #40]
2bd71f088:     	adrp	x8, #614400
2bd71f08c:     	add	x8, x8, #4
2bd71f090:     	stp	x8, x9, [sp, #24]
2bd71f094:     	mov	w8, #30
2bd71f098:     	adrp	x1, #516096
2bd71f09c:     	add	x1, x1, #119
2bd71f0a0:     	stp	x8, x0, [sp, #8]
2bd71f0a4:     	str	x24, [sp]
2bd71f0a8:     	mov	w0, #3
2bd71f0ac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71f0b0:     	mov	w0, #-1001
2bd71f0b4:     	b	0x2bd71f130 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x310>
2bd71f0b8:     	stp	x10, x24, [sp, #48]
2bd71f0bc:     	stp	x8, x9, [sp, #32]
2bd71f0c0:     	stp	x0, x19, [sp, #16]
2bd71f0c4:     	mov	w8, #30
2bd71f0c8:     	adrp	x1, #516096
2bd71f0cc:     	add	x1, x1, #384
2bd71f0d0:     	str	x8, [sp, #8]
2bd71f0d4:     	str	x21, [sp]
2bd71f0d8:     	mov	w0, #3
2bd71f0dc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71f0e0:     	mov	w0, #0
2bd71f0e4:     	b	0x2bd71f130 <__Z23AVE_Prop_HEVC_GetRCModePvS_PK13__CFAllocatorPK10__CFStringS_+0x310>
2bd71f0e8:     	stp	x23, x9, [sp, #88]
2bd71f0ec:     	stp	x21, x22, [sp, #72]
2bd71f0f0:     	stp	x8, x20, [sp, #56]
2bd71f0f4:     	adrp	x8, #516096
2bd71f0f8:     	add	x8, x8, #252
2bd71f0fc:     	mov	w9, #16931
2bd71f100:     	stp	x8, x19, [sp, #40]
2bd71f104:     	adrp	x8, #614400
2bd71f108:     	add	x8, x8, #4
2bd71f10c:     	stp	x8, x9, [sp, #24]
2bd71f110:     	mov	w8, #30
2bd71f114:     	adrp	x1, #516096
2bd71f118:     	add	x1, x1, #267
2bd71f11c:     	stp	x8, x0, [sp, #8]
2bd71f120:     	str	x24, [sp]
2bd71f124:     	mov	w0, #3
2bd71f128:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd71f12c:     	mov	w0, #-1003
2bd71f130:     	ldp	x29, x30, [sp, #192]
2bd71f134:     	ldp	x20, x19, [sp, #176]
2bd71f138:     	ldp	x22, x21, [sp, #160]
2bd71f13c:     	ldp	x24, x23, [sp, #144]
2bd71f140:     	ldp	x26, x25, [sp, #128]
2bd71f144:     	ldp	x28, x27, [sp, #112]
2bd71f148:     	add	sp, sp, #208
2bd71f14c:     	<unknown>
### 00000002bd6ba24c
00000002bd6ba24c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv>:
2bd6ba24c:     	hint	#27
2bd6ba250:     	sub	sp, sp, #208
2bd6ba254:     	stp	x28, x27, [sp, #112]
2bd6ba258:     	stp	x26, x25, [sp, #128]
2bd6ba25c:     	stp	x24, x23, [sp, #144]
2bd6ba260:     	stp	x22, x21, [sp, #160]
2bd6ba264:     	stp	x20, x19, [sp, #176]
2bd6ba268:     	stp	x29, x30, [sp, #192]
2bd6ba26c:     	add	x29, sp, #192
2bd6ba270:     	mov	x22, x3
2bd6ba274:     	mov	x21, x2
2bd6ba278:     	mov	x20, x1
2bd6ba27c:     	mov	x19, x0
2bd6ba280:     	stur	wzr, [x29, #-84]
2bd6ba284:     	cbz	x0, 0x2bd6ba2d8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd6ba288:     	cbz	x20, 0x2bd6ba2d8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd6ba28c:     	cbz	x21, 0x2bd6ba2d8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd6ba290:     	cbz	x22, 0x2bd6ba2d8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x8c>
2bd6ba294:     	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6ba298:     	mov	x23, x0
2bd6ba29c:     	mov	x0, x22
2bd6ba2a0:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6ba2a4:     	cmp	x23, x0
2bd6ba2a8:     	b.ne	0x2bd6ba370 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x124>
2bd6ba2ac:     	ldr	x1, [x20]
2bd6ba2b0:     	sub	x2, x29, #84
2bd6ba2b4:     	mov	x0, #0
2bd6ba2b8:     	bl	0x2bd634874 <__Z15AVE_DW_GetInt32PKcS0_Pi>
2bd6ba2bc:     	cbz	w0, 0x2bd6ba480 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x234>
2bd6ba2c0:     	sub	x2, x29, #84
2bd6ba2c4:     	mov	x0, x22
2bd6ba2c8:     	mov	w1, #3
2bd6ba2cc:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6ba2d0:     	mov	w25, #1
2bd6ba2d4:     	b	0x2bd6ba484 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x238>
2bd6ba2d8:     	mov	w0, #30
2bd6ba2dc:     	mov	w1, #4
2bd6ba2e0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba2e4:     	cbz	w0, 0x2bd6ba478 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x22c>
2bd6ba2e8:     	mov	w0, #30
2bd6ba2ec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba2f0:     	mov	x24, x0
2bd6ba2f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba2f8:     	mov	x23, x0
2bd6ba2fc:     	mov	w0, #4
2bd6ba300:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba304:     	cbz	w24, 0x2bd6ba438 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x1ec>
2bd6ba308:     	stp	x21, x22, [sp, #64]
2bd6ba30c:     	stp	x19, x20, [sp, #48]
2bd6ba310:     	adrp	x24, #925696
2bd6ba314:     	add	x24, x24, #3789
2bd6ba318:     	mov	w25, #9162
2bd6ba31c:     	stp	x25, x24, [sp, #32]
2bd6ba320:     	adrp	x26, #950272
2bd6ba324:     	add	x26, x26, #1405
2bd6ba328:     	stp	x0, x26, [sp, #16]
2bd6ba32c:     	mov	w27, #30
2bd6ba330:     	adrp	x0, #888832
2bd6ba334:     	add	x0, x0, #2616
2bd6ba338:     	stp	x23, x27, [sp]
2bd6ba33c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba340:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba344:     	mov	x23, x0
2bd6ba348:     	mov	w0, #4
2bd6ba34c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba350:     	stp	x21, x22, [sp, #64]
2bd6ba354:     	stp	x19, x20, [sp, #48]
2bd6ba358:     	stp	x25, x24, [sp, #32]
2bd6ba35c:     	stp	x0, x26, [sp, #16]
2bd6ba360:     	adrp	x1, #888832
2bd6ba364:     	add	x1, x1, #2725
2bd6ba368:     	str	x27, [sp, #8]
2bd6ba36c:     	b	0x2bd6ba46c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x220>
2bd6ba370:     	mov	w0, #30
2bd6ba374:     	mov	w1, #4
2bd6ba378:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba37c:     	cbz	w0, 0x2bd6ba67c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x430>
2bd6ba380:     	mov	w0, #30
2bd6ba384:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba388:     	mov	x25, x0
2bd6ba38c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba390:     	mov	x23, x0
2bd6ba394:     	mov	w0, #4
2bd6ba398:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba39c:     	mov	x24, x0
2bd6ba3a0:     	ldr	x26, [x19, #64]
2bd6ba3a4:     	mov	x0, x22
2bd6ba3a8:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6ba3ac:     	cbz	w25, 0x2bd6ba638 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x3ec>
2bd6ba3b0:     	stp	x22, x0, [sp, #80]
2bd6ba3b4:     	stp	x20, x21, [sp, #64]
2bd6ba3b8:     	stp	x19, x26, [sp, #48]
2bd6ba3bc:     	adrp	x8, #925696
2bd6ba3c0:     	add	x8, x8, #3931
2bd6ba3c4:     	mov	w26, #9172
2bd6ba3c8:     	stp	x26, x8, [sp, #32]
2bd6ba3cc:     	adrp	x27, #950272
2bd6ba3d0:     	add	x27, x27, #1405
2bd6ba3d4:     	stp	x24, x27, [sp, #16]
2bd6ba3d8:     	mov	w28, #30
2bd6ba3dc:     	adrp	x0, #925696
2bd6ba3e0:     	add	x0, x0, #3862
2bd6ba3e4:     	stp	x23, x28, [sp]
2bd6ba3e8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba3ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba3f0:     	mov	x23, x0
2bd6ba3f4:     	mov	w0, #4
2bd6ba3f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba3fc:     	mov	x24, x0
2bd6ba400:     	ldr	x25, [x19, #64]
2bd6ba404:     	mov	x0, x22
2bd6ba408:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6ba40c:     	stp	x22, x0, [sp, #80]
2bd6ba410:     	stp	x20, x21, [sp, #64]
2bd6ba414:     	stp	x19, x25, [sp, #48]
2bd6ba418:     	adrp	x8, #925696
2bd6ba41c:     	add	x8, x8, #3931
2bd6ba420:     	stp	x26, x8, [sp, #32]
2bd6ba424:     	stp	x24, x27, [sp, #16]
2bd6ba428:     	adrp	x1, #925696
2bd6ba42c:     	add	x1, x1, #3974
2bd6ba430:     	str	x28, [sp, #8]
2bd6ba434:     	b	0x2bd6ba670 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x424>
2bd6ba438:     	stp	x21, x22, [sp, #64]
2bd6ba43c:     	stp	x19, x20, [sp, #48]
2bd6ba440:     	adrp	x8, #925696
2bd6ba444:     	add	x8, x8, #3789
2bd6ba448:     	mov	w9, #9162
2bd6ba44c:     	stp	x9, x8, [sp, #32]
2bd6ba450:     	adrp	x8, #950272
2bd6ba454:     	add	x8, x8, #1405
2bd6ba458:     	stp	x0, x8, [sp, #16]
2bd6ba45c:     	mov	w8, #30
2bd6ba460:     	adrp	x1, #888832
2bd6ba464:     	add	x1, x1, #2725
2bd6ba468:     	str	x8, [sp, #8]
2bd6ba46c:     	str	x23, [sp]
2bd6ba470:     	mov	w0, #3
2bd6ba474:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba478:     	mov	w21, #-1001
2bd6ba47c:     	b	0x2bd6ba8c4 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x678>
2bd6ba480:     	mov	w25, #0
2bd6ba484:     	ldur	w8, [x29, #-84]
2bd6ba488:     	tbnz	w8, #31, 0x2bd6ba558 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x30c>
2bd6ba48c:     	ldr	w9, [x19, #4132]
2bd6ba490:     	tbnz	w9, #31, 0x2bd6ba608 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x3bc>
2bd6ba494:     	cmp	w8, w9
2bd6ba498:     	b.eq	0x2bd6ba608 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x3bc>
2bd6ba49c:     	mov	w0, #30
2bd6ba4a0:     	mov	w1, #4
2bd6ba4a4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba4a8:     	cbz	w0, 0x2bd6ba7c8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x57c>
2bd6ba4ac:     	mov	w0, #30
2bd6ba4b0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba4b4:     	mov	x24, x0
2bd6ba4b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba4bc:     	mov	x23, x0
2bd6ba4c0:     	mov	w0, #4
2bd6ba4c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba4c8:     	ldr	x8, [x19, #64]
2bd6ba4cc:     	ldur	w9, [x29, #-84]
2bd6ba4d0:     	ldr	w10, [x19, #4132]
2bd6ba4d4:     	cbz	w24, 0x2bd6ba784 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x538>
2bd6ba4d8:     	stp	x9, x10, [sp, #88]
2bd6ba4dc:     	stp	x21, x22, [sp, #72]
2bd6ba4e0:     	stp	x8, x20, [sp, #56]
2bd6ba4e4:     	adrp	x24, #950272
2bd6ba4e8:     	add	x24, x24, #1514
2bd6ba4ec:     	mov	w25, #9192
2bd6ba4f0:     	stp	x24, x19, [sp, #40]
2bd6ba4f4:     	adrp	x26, #950272
2bd6ba4f8:     	add	x26, x26, #1405
2bd6ba4fc:     	stp	x26, x25, [sp, #24]
2bd6ba500:     	str	x0, [sp, #16]
2bd6ba504:     	mov	w27, #30
2bd6ba508:     	adrp	x0, #950272
2bd6ba50c:     	add	x0, x0, #1439
2bd6ba510:     	stp	x23, x27, [sp]
2bd6ba514:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba518:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba51c:     	mov	x23, x0
2bd6ba520:     	mov	w0, #4
2bd6ba524:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba528:     	ldr	x8, [x19, #64]
2bd6ba52c:     	ldur	w9, [x29, #-84]
2bd6ba530:     	ldr	w10, [x19, #4132]
2bd6ba534:     	stp	x9, x10, [sp, #88]
2bd6ba538:     	stp	x21, x22, [sp, #72]
2bd6ba53c:     	stp	x8, x20, [sp, #56]
2bd6ba540:     	stp	x24, x19, [sp, #40]
2bd6ba544:     	stp	x26, x25, [sp, #24]
2bd6ba548:     	stp	x27, x0, [sp, #8]
2bd6ba54c:     	adrp	x1, #950272
2bd6ba550:     	add	x1, x1, #1557
2bd6ba554:     	b	0x2bd6ba7bc <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x570>
2bd6ba558:     	mov	w0, #30
2bd6ba55c:     	mov	w1, #4
2bd6ba560:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba564:     	cbz	w0, 0x2bd6ba77c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x530>
2bd6ba568:     	mov	w0, #30
2bd6ba56c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba570:     	mov	x24, x0
2bd6ba574:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba578:     	mov	x23, x0
2bd6ba57c:     	mov	w0, #4
2bd6ba580:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba584:     	ldr	x8, [x19, #64]
2bd6ba588:     	ldur	w9, [x29, #-84]
2bd6ba58c:     	cbz	w24, 0x2bd6ba738 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x4ec>
2bd6ba590:     	stp	x22, x9, [sp, #80]
2bd6ba594:     	stp	x20, x21, [sp, #64]
2bd6ba598:     	stp	x19, x8, [sp, #48]
2bd6ba59c:     	adrp	x24, #950272
2bd6ba5a0:     	add	x24, x24, #1427
2bd6ba5a4:     	mov	w25, #9187
2bd6ba5a8:     	stp	x25, x24, [sp, #32]
2bd6ba5ac:     	adrp	x26, #950272
2bd6ba5b0:     	add	x26, x26, #1405
2bd6ba5b4:     	stp	x0, x26, [sp, #16]
2bd6ba5b8:     	mov	w27, #30
2bd6ba5bc:     	adrp	x0, #933888
2bd6ba5c0:     	add	x0, x0, #247
2bd6ba5c4:     	stp	x23, x27, [sp]
2bd6ba5c8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba5cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba5d0:     	mov	x23, x0
2bd6ba5d4:     	mov	w0, #4
2bd6ba5d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba5dc:     	ldr	x8, [x19, #64]
2bd6ba5e0:     	ldur	w9, [x29, #-84]
2bd6ba5e4:     	stp	x22, x9, [sp, #80]
2bd6ba5e8:     	stp	x20, x21, [sp, #64]
2bd6ba5ec:     	stp	x19, x8, [sp, #48]
2bd6ba5f0:     	stp	x25, x24, [sp, #32]
2bd6ba5f4:     	stp	x0, x26, [sp, #16]
2bd6ba5f8:     	adrp	x1, #933888
2bd6ba5fc:     	add	x1, x1, #322
2bd6ba600:     	str	x27, [sp, #8]
2bd6ba604:     	b	0x2bd6ba770 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x524>
2bd6ba608:     	str	w8, [x19, #4132]
2bd6ba60c:     	cmp	w8, #19
2bd6ba610:     	b.le	0x2bd6ba684 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x438>
2bd6ba614:     	cmp	w8, #20
2bd6ba618:     	b.eq	0x2bd6ba720 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x4d4>
2bd6ba61c:     	cmp	w8, #37
2bd6ba620:     	b.eq	0x2bd6ba720 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x4d4>
2bd6ba624:     	cmp	w8, #38
2bd6ba628:     	b.ne	0x2bd6ba690 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x444>
2bd6ba62c:     	mov	w21, #0
2bd6ba630:     	str	w8, [x19, #2540]
2bd6ba634:     	b	0x2bd6ba808 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x5bc>
2bd6ba638:     	stp	x22, x0, [sp, #80]
2bd6ba63c:     	stp	x20, x21, [sp, #64]
2bd6ba640:     	stp	x19, x26, [sp, #48]
2bd6ba644:     	adrp	x8, #925696
2bd6ba648:     	add	x8, x8, #3931
2bd6ba64c:     	mov	w9, #9172
2bd6ba650:     	stp	x9, x8, [sp, #32]
2bd6ba654:     	adrp	x8, #950272
2bd6ba658:     	add	x8, x8, #1405
2bd6ba65c:     	stp	x24, x8, [sp, #16]
2bd6ba660:     	mov	w8, #30
2bd6ba664:     	adrp	x1, #925696
2bd6ba668:     	add	x1, x1, #3974
2bd6ba66c:     	str	x8, [sp, #8]
2bd6ba670:     	str	x23, [sp]
2bd6ba674:     	mov	w0, #3
2bd6ba678:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba67c:     	mov	w21, #-2003
2bd6ba680:     	b	0x2bd6ba8c4 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x678>
2bd6ba684:     	cbz	w8, 0x2bd6ba7d0 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x584>
2bd6ba688:     	cmp	w8, #1
2bd6ba68c:     	b.eq	0x2bd6ba62c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x3e0>
2bd6ba690:     	mov	w0, #30
2bd6ba694:     	mov	w1, #4
2bd6ba698:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba69c:     	cbz	w0, 0x2bd6ba804 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x5b8>
2bd6ba6a0:     	mov	w0, #30
2bd6ba6a4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba6a8:     	mov	x24, x0
2bd6ba6ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba6b0:     	mov	x23, x0
2bd6ba6b4:     	mov	w0, #4
2bd6ba6b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba6bc:     	ldur	w8, [x29, #-84]
2bd6ba6c0:     	ldr	x9, [x19, #64]
2bd6ba6c4:     	cbz	w24, 0x2bd6ba7dc <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x590>
2bd6ba6c8:     	stp	x21, x22, [sp, #56]
2bd6ba6cc:     	stp	x9, x20, [sp, #40]
2bd6ba6d0:     	stp	x8, x19, [sp, #24]
2bd6ba6d4:     	str	x0, [sp, #16]
2bd6ba6d8:     	mov	w24, #30
2bd6ba6dc:     	adrp	x0, #950272
2bd6ba6e0:     	add	x0, x0, #1631
2bd6ba6e4:     	stp	x23, x24, [sp]
2bd6ba6e8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba6ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba6f0:     	mov	x23, x0
2bd6ba6f4:     	mov	w0, #4
2bd6ba6f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba6fc:     	ldr	x8, [x19, #64]
2bd6ba700:     	ldur	w9, [x29, #-84]
2bd6ba704:     	stp	x21, x22, [sp, #56]
2bd6ba708:     	stp	x8, x20, [sp, #40]
2bd6ba70c:     	stp	x9, x19, [sp, #24]
2bd6ba710:     	stp	x24, x0, [sp, #8]
2bd6ba714:     	adrp	x1, #950272
2bd6ba718:     	add	x1, x1, #1713
2bd6ba71c:     	b	0x2bd6ba7f8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x5ac>
2bd6ba720:     	mov	w21, #0
2bd6ba724:     	str	w8, [x19, #2540]
2bd6ba728:     	ldr	x8, [x19, #1720]
2bd6ba72c:     	orr	x8, x8, #0x80
2bd6ba730:     	str	x8, [x19, #1720]
2bd6ba734:     	b	0x2bd6ba808 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x5bc>
2bd6ba738:     	stp	x22, x9, [sp, #80]
2bd6ba73c:     	stp	x20, x21, [sp, #64]
2bd6ba740:     	stp	x19, x8, [sp, #48]
2bd6ba744:     	adrp	x8, #950272
2bd6ba748:     	add	x8, x8, #1427
2bd6ba74c:     	mov	w9, #9187
2bd6ba750:     	stp	x9, x8, [sp, #32]
2bd6ba754:     	adrp	x8, #950272
2bd6ba758:     	add	x8, x8, #1405
2bd6ba75c:     	stp	x0, x8, [sp, #16]
2bd6ba760:     	mov	w8, #30
2bd6ba764:     	adrp	x1, #933888
2bd6ba768:     	add	x1, x1, #322
2bd6ba76c:     	str	x8, [sp, #8]
2bd6ba770:     	str	x23, [sp]
2bd6ba774:     	mov	w0, #3
2bd6ba778:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba77c:     	mov	w21, #-2004
2bd6ba780:     	b	0x2bd6ba8c4 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x678>
2bd6ba784:     	stp	x9, x10, [sp, #88]
2bd6ba788:     	stp	x21, x22, [sp, #72]
2bd6ba78c:     	stp	x8, x20, [sp, #56]
2bd6ba790:     	adrp	x8, #950272
2bd6ba794:     	add	x8, x8, #1514
2bd6ba798:     	mov	w9, #9192
2bd6ba79c:     	stp	x8, x19, [sp, #40]
2bd6ba7a0:     	adrp	x8, #950272
2bd6ba7a4:     	add	x8, x8, #1405
2bd6ba7a8:     	stp	x8, x9, [sp, #24]
2bd6ba7ac:     	mov	w8, #30
2bd6ba7b0:     	adrp	x1, #950272
2bd6ba7b4:     	add	x1, x1, #1557
2bd6ba7b8:     	stp	x8, x0, [sp, #8]
2bd6ba7bc:     	str	x23, [sp]
2bd6ba7c0:     	mov	w0, #3
2bd6ba7c4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba7c8:     	mov	w21, #-1002
2bd6ba7cc:     	b	0x2bd6ba8c4 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x678>
2bd6ba7d0:     	mov	w21, #0
2bd6ba7d4:     	str	wzr, [x19, #2540]
2bd6ba7d8:     	b	0x2bd6ba808 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x5bc>
2bd6ba7dc:     	stp	x21, x22, [sp, #56]
2bd6ba7e0:     	stp	x9, x20, [sp, #40]
2bd6ba7e4:     	stp	x8, x19, [sp, #24]
2bd6ba7e8:     	mov	w8, #30
2bd6ba7ec:     	adrp	x1, #950272
2bd6ba7f0:     	add	x1, x1, #1713
2bd6ba7f4:     	stp	x8, x0, [sp, #8]
2bd6ba7f8:     	str	x23, [sp]
2bd6ba7fc:     	mov	w0, #3
2bd6ba800:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba804:     	mov	w21, #-2004
2bd6ba808:     	mov	w0, #30
2bd6ba80c:     	mov	w1, #7
2bd6ba810:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba814:     	cbz	w0, 0x2bd6ba8c4 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x678>
2bd6ba818:     	mov	w0, #30
2bd6ba81c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba820:     	mov	x23, x0
2bd6ba824:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba828:     	mov	x22, x0
2bd6ba82c:     	mov	w0, #7
2bd6ba830:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba834:     	ldr	x8, [x19, #64]
2bd6ba838:     	ldr	x9, [x20]
2bd6ba83c:     	ldur	w10, [x29, #-84]
2bd6ba840:     	cbz	w23, 0x2bd6ba89c <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x650>
2bd6ba844:     	stp	x25, x10, [sp, #48]
2bd6ba848:     	stp	x8, x9, [sp, #32]
2bd6ba84c:     	stp	x0, x19, [sp, #16]
2bd6ba850:     	mov	w23, #30
2bd6ba854:     	adrp	x0, #925696
2bd6ba858:     	add	x0, x0, #4042
2bd6ba85c:     	stp	x22, x23, [sp]
2bd6ba860:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba864:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba868:     	mov	x22, x0
2bd6ba86c:     	mov	w0, #7
2bd6ba870:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba874:     	ldr	x8, [x19, #64]
2bd6ba878:     	ldr	x9, [x20]
2bd6ba87c:     	ldur	w10, [x29, #-84]
2bd6ba880:     	stp	x25, x10, [sp, #48]
2bd6ba884:     	stp	x8, x9, [sp, #32]
2bd6ba888:     	stp	x0, x19, [sp, #16]
2bd6ba88c:     	adrp	x1, #925696
2bd6ba890:     	add	x1, x1, #4085
2bd6ba894:     	str	x23, [sp, #8]
2bd6ba898:     	b	0x2bd6ba8b8 <__Z21AVE_Prop_AVC_SetUsagePvS_PK10__CFStringPKv+0x66c>
2bd6ba89c:     	stp	x25, x10, [sp, #48]
2bd6ba8a0:     	stp	x8, x9, [sp, #32]
2bd6ba8a4:     	stp	x0, x19, [sp, #16]
2bd6ba8a8:     	mov	w8, #30
2bd6ba8ac:     	adrp	x1, #925696
2bd6ba8b0:     	add	x1, x1, #4085
2bd6ba8b4:     	str	x8, [sp, #8]
2bd6ba8b8:     	str	x22, [sp]
2bd6ba8bc:     	mov	w0, #3
2bd6ba8c0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6ba8c4:     	mov	x0, x21
2bd6ba8c8:     	ldp	x29, x30, [sp, #192]
2bd6ba8cc:     	ldp	x20, x19, [sp, #176]
2bd6ba8d0:     	ldp	x22, x21, [sp, #160]
2bd6ba8d4:     	ldp	x24, x23, [sp, #144]
2bd6ba8d8:     	ldp	x26, x25, [sp, #128]
2bd6ba8dc:     	ldp	x28, x27, [sp, #112]
2bd6ba8e0:     	add	sp, sp, #208
2bd6ba8e4:     	<unknown>
### 00000002bd6ba8e8
00000002bd6ba8e8 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_>:
2bd6ba8e8:     	hint	#27
2bd6ba8ec:     	sub	sp, sp, #208
2bd6ba8f0:     	stp	x28, x27, [sp, #112]
2bd6ba8f4:     	stp	x26, x25, [sp, #128]
2bd6ba8f8:     	stp	x24, x23, [sp, #144]
2bd6ba8fc:     	stp	x22, x21, [sp, #160]
2bd6ba900:     	stp	x20, x19, [sp, #176]
2bd6ba904:     	stp	x29, x30, [sp, #192]
2bd6ba908:     	add	x29, sp, #192
2bd6ba90c:     	mov	x23, x4
2bd6ba910:     	mov	x22, x3
2bd6ba914:     	mov	x21, x2
2bd6ba918:     	mov	x20, x1
2bd6ba91c:     	mov	x19, x0
2bd6ba920:     	cbz	x0, 0x2bd6ba9ec <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x104>
2bd6ba924:     	cbz	x20, 0x2bd6ba9ec <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x104>
2bd6ba928:     	cbz	x22, 0x2bd6ba9ec <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x104>
2bd6ba92c:     	cbz	x23, 0x2bd6ba9ec <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x104>
2bd6ba930:     	ldr	w8, [x19, #4132]
2bd6ba934:     	bic	w8, w8, w8, asr #31
2bd6ba938:     	stur	w8, [x29, #-84]
2bd6ba93c:     	sub	x2, x29, #84
2bd6ba940:     	mov	x0, x21
2bd6ba944:     	mov	w1, #3
2bd6ba948:     	bl	0x2c00fab60 <_vsnprintf+0x2c00fab60>
2bd6ba94c:     	cbz	x0, 0x2bd6baa88 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x1a0>
2bd6ba950:     	mov	x24, x0
2bd6ba954:     	str	x0, [x23]
2bd6ba958:     	mov	w0, #30
2bd6ba95c:     	mov	w1, #7
2bd6ba960:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba964:     	cbz	w0, 0x2bd6babfc <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x314>
2bd6ba968:     	mov	w0, #30
2bd6ba96c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6ba970:     	mov	x22, x0
2bd6ba974:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba978:     	mov	x21, x0
2bd6ba97c:     	mov	w0, #7
2bd6ba980:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba984:     	ldr	x8, [x19, #64]
2bd6ba988:     	ldr	x9, [x20]
2bd6ba98c:     	ldur	w10, [x29, #-84]
2bd6ba990:     	cbz	w22, 0x2bd6bab84 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x29c>
2bd6ba994:     	stp	x10, x24, [sp, #48]
2bd6ba998:     	stp	x8, x9, [sp, #32]
2bd6ba99c:     	stp	x0, x19, [sp, #16]
2bd6ba9a0:     	mov	w22, #30
2bd6ba9a4:     	adrp	x0, #929792
2bd6ba9a8:     	add	x0, x0, #341
2bd6ba9ac:     	stp	x21, x22, [sp]
2bd6ba9b0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6ba9b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6ba9b8:     	mov	x21, x0
2bd6ba9bc:     	mov	w0, #7
2bd6ba9c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6ba9c4:     	ldr	x8, [x19, #64]
2bd6ba9c8:     	ldr	x9, [x20]
2bd6ba9cc:     	ldur	w10, [x29, #-84]
2bd6ba9d0:     	stp	x10, x24, [sp, #48]
2bd6ba9d4:     	stp	x8, x9, [sp, #32]
2bd6ba9d8:     	stp	x0, x19, [sp, #16]
2bd6ba9dc:     	adrp	x1, #929792
2bd6ba9e0:     	add	x1, x1, #384
2bd6ba9e4:     	str	x22, [sp, #8]
2bd6ba9e8:     	b	0x2bd6baba0 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x2b8>
2bd6ba9ec:     	mov	w0, #30
2bd6ba9f0:     	mov	w1, #4
2bd6ba9f4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6ba9f8:     	cbz	w0, 0x2bd6bab7c <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x294>
2bd6ba9fc:     	mov	w0, #30
2bd6baa00:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6baa04:     	mov	x25, x0
2bd6baa08:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6baa0c:     	mov	x24, x0
2bd6baa10:     	mov	w0, #4
2bd6baa14:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6baa18:     	cbz	w25, 0x2bd6bab3c <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x254>
2bd6baa1c:     	stp	x22, x23, [sp, #72]
2bd6baa20:     	stp	x20, x21, [sp, #56]
2bd6baa24:     	adrp	x25, #925696
2bd6baa28:     	add	x25, x25, #3789
2bd6baa2c:     	mov	w26, #9260
2bd6baa30:     	stp	x25, x19, [sp, #40]
2bd6baa34:     	adrp	x27, #950272
2bd6baa38:     	add	x27, x27, #1794
2bd6baa3c:     	stp	x27, x26, [sp, #24]
2bd6baa40:     	str	x0, [sp, #16]
2bd6baa44:     	mov	w28, #30
2bd6baa48:     	adrp	x0, #929792
2bd6baa4c:     	add	x0, x0, #31
2bd6baa50:     	stp	x24, x28, [sp]
2bd6baa54:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6baa58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6baa5c:     	mov	x24, x0
2bd6baa60:     	mov	w0, #4
2bd6baa64:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6baa68:     	stp	x22, x23, [sp, #72]
2bd6baa6c:     	stp	x20, x21, [sp, #56]
2bd6baa70:     	stp	x25, x19, [sp, #40]
2bd6baa74:     	stp	x27, x26, [sp, #24]
2bd6baa78:     	stp	x28, x0, [sp, #8]
2bd6baa7c:     	adrp	x1, #929792
2bd6baa80:     	add	x1, x1, #119
2bd6baa84:     	b	0x2bd6bab70 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x288>
2bd6baa88:     	mov	w0, #30
2bd6baa8c:     	mov	w1, #4
2bd6baa90:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6baa94:     	cbz	w0, 0x2bd6babf8 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x310>
2bd6baa98:     	mov	w0, #30
2bd6baa9c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6baaa0:     	mov	x25, x0
2bd6baaa4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6baaa8:     	mov	x24, x0
2bd6baaac:     	mov	w0, #4
2bd6baab0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6baab4:     	ldr	x8, [x19, #64]
2bd6baab8:     	ldur	w9, [x29, #-84]
2bd6baabc:     	cbz	w25, 0x2bd6babb4 <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x2cc>
2bd6baac0:     	stp	x23, x9, [sp, #88]
2bd6baac4:     	stp	x21, x22, [sp, #72]
2bd6baac8:     	stp	x8, x20, [sp, #56]
2bd6baacc:     	adrp	x25, #929792
2bd6baad0:     	add	x25, x25, #252
2bd6baad4:     	mov	w26, #9278
2bd6baad8:     	stp	x25, x19, [sp, #40]
2bd6baadc:     	adrp	x27, #950272
2bd6baae0:     	add	x27, x27, #1794
2bd6baae4:     	stp	x27, x26, [sp, #24]
2bd6baae8:     	str	x0, [sp, #16]
2bd6baaec:     	mov	w28, #30
2bd6baaf0:     	adrp	x0, #929792
2bd6baaf4:     	add	x0, x0, #177
2bd6baaf8:     	stp	x24, x28, [sp]
2bd6baafc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6bab00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6bab04:     	mov	x24, x0
2bd6bab08:     	mov	w0, #4
2bd6bab0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6bab10:     	ldr	x8, [x19, #64]
2bd6bab14:     	ldur	w9, [x29, #-84]
2bd6bab18:     	stp	x23, x9, [sp, #88]
2bd6bab1c:     	stp	x21, x22, [sp, #72]
2bd6bab20:     	stp	x8, x20, [sp, #56]
2bd6bab24:     	stp	x25, x19, [sp, #40]
2bd6bab28:     	stp	x27, x26, [sp, #24]
2bd6bab2c:     	stp	x28, x0, [sp, #8]
2bd6bab30:     	adrp	x1, #929792
2bd6bab34:     	add	x1, x1, #267
2bd6bab38:     	b	0x2bd6babec <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x304>
2bd6bab3c:     	stp	x22, x23, [sp, #72]
2bd6bab40:     	stp	x20, x21, [sp, #56]
2bd6bab44:     	adrp	x8, #925696
2bd6bab48:     	add	x8, x8, #3789
2bd6bab4c:     	mov	w9, #9260
2bd6bab50:     	stp	x8, x19, [sp, #40]
2bd6bab54:     	adrp	x8, #950272
2bd6bab58:     	add	x8, x8, #1794
2bd6bab5c:     	stp	x8, x9, [sp, #24]
2bd6bab60:     	mov	w8, #30
2bd6bab64:     	adrp	x1, #929792
2bd6bab68:     	add	x1, x1, #119
2bd6bab6c:     	stp	x8, x0, [sp, #8]
2bd6bab70:     	str	x24, [sp]
2bd6bab74:     	mov	w0, #3
2bd6bab78:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6bab7c:     	mov	w0, #-1001
2bd6bab80:     	b	0x2bd6babfc <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x314>
2bd6bab84:     	stp	x10, x24, [sp, #48]
2bd6bab88:     	stp	x8, x9, [sp, #32]
2bd6bab8c:     	stp	x0, x19, [sp, #16]
2bd6bab90:     	mov	w8, #30
2bd6bab94:     	adrp	x1, #929792
2bd6bab98:     	add	x1, x1, #384
2bd6bab9c:     	str	x8, [sp, #8]
2bd6baba0:     	str	x21, [sp]
2bd6baba4:     	mov	w0, #3
2bd6baba8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6babac:     	mov	w0, #0
2bd6babb0:     	b	0x2bd6babfc <__Z21AVE_Prop_AVC_GetUsagePvS_PK13__CFAllocatorPK10__CFStringS_+0x314>
2bd6babb4:     	stp	x23, x9, [sp, #88]
2bd6babb8:     	stp	x21, x22, [sp, #72]
2bd6babbc:     	stp	x8, x20, [sp, #56]
2bd6babc0:     	adrp	x8, #929792
2bd6babc4:     	add	x8, x8, #252
2bd6babc8:     	mov	w9, #9278
2bd6babcc:     	stp	x8, x19, [sp, #40]
2bd6babd0:     	adrp	x8, #950272
2bd6babd4:     	add	x8, x8, #1794
2bd6babd8:     	stp	x8, x9, [sp, #24]
2bd6babdc:     	mov	w8, #30
2bd6babe0:     	adrp	x1, #929792
2bd6babe4:     	add	x1, x1, #267
2bd6babe8:     	stp	x8, x0, [sp, #8]
2bd6babec:     	str	x24, [sp]
2bd6babf0:     	mov	w0, #3
2bd6babf4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6babf8:     	mov	w0, #-1003
2bd6babfc:     	ldp	x29, x30, [sp, #192]
2bd6bac00:     	ldp	x20, x19, [sp, #176]
2bd6bac04:     	ldp	x22, x21, [sp, #160]
2bd6bac08:     	ldp	x24, x23, [sp, #144]
2bd6bac0c:     	ldp	x26, x25, [sp, #128]
2bd6bac10:     	ldp	x28, x27, [sp, #112]
2bd6bac14:     	add	sp, sp, #208
2bd6bac18:     	<unknown>
### 00000002bd6c718c
00000002bd6c718c <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv>:
2bd6c718c:     	hint	#27
2bd6c7190:     	sub	sp, sp, #224
2bd6c7194:     	stp	x28, x27, [sp, #128]
2bd6c7198:     	stp	x26, x25, [sp, #144]
2bd6c719c:     	stp	x24, x23, [sp, #160]
2bd6c71a0:     	stp	x22, x21, [sp, #176]
2bd6c71a4:     	stp	x20, x19, [sp, #192]
2bd6c71a8:     	stp	x29, x30, [sp, #208]
2bd6c71ac:     	add	x29, sp, #208
2bd6c71b0:     	mov	x22, x3
2bd6c71b4:     	mov	x21, x2
2bd6c71b8:     	mov	x20, x1
2bd6c71bc:     	mov	x19, x0
2bd6c71c0:     	stur	wzr, [x29, #-84]
2bd6c71c4:     	cbz	x0, 0x2bd6c72ac <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x120>
2bd6c71c8:     	cbz	x20, 0x2bd6c72ac <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x120>
2bd6c71cc:     	cbz	x21, 0x2bd6c72ac <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x120>
2bd6c71d0:     	cbz	x22, 0x2bd6c72ac <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x120>
2bd6c71d4:     	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6c71d8:     	mov	x23, x0
2bd6c71dc:     	mov	x0, x22
2bd6c71e0:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6c71e4:     	cmp	x23, x0
2bd6c71e8:     	b.ne	0x2bd6c7344 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x1b8>
2bd6c71ec:     	sub	x2, x29, #84
2bd6c71f0:     	mov	x0, x22
2bd6c71f4:     	mov	w1, #3
2bd6c71f8:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6c71fc:     	ldur	w8, [x29, #-84]
2bd6c7200:     	sub	w9, w8, #1
2bd6c7204:     	cmp	w9, #100
2bd6c7208:     	b.hs	0x2bd6c7454 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x2c8>
2bd6c720c:     	str	w8, [x19, #4928]
2bd6c7210:     	str	w8, [x19, #1748]
2bd6c7214:     	mov	w8, #1
2bd6c7218:     	strb	w8, [x19, #2447]
2bd6c721c:     	mov	w0, #30
2bd6c7220:     	mov	w1, #7
2bd6c7224:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6c7228:     	cbz	w0, 0x2bd6c75d8 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x44c>
2bd6c722c:     	mov	w0, #30
2bd6c7230:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6c7234:     	mov	x22, x0
2bd6c7238:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c723c:     	mov	x21, x0
2bd6c7240:     	mov	w0, #7
2bd6c7244:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c7248:     	ldr	x8, [x19, #64]
2bd6c724c:     	ldr	x9, [x20]
2bd6c7250:     	ldur	w10, [x29, #-84]
2bd6c7254:     	cbz	w22, 0x2bd6c755c <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x3d0>
2bd6c7258:     	stp	x9, x10, [sp, #40]
2bd6c725c:     	stp	x19, x8, [sp, #24]
2bd6c7260:     	str	x0, [sp, #16]
2bd6c7264:     	mov	w22, #30
2bd6c7268:     	adrp	x0, #888832
2bd6c726c:     	add	x0, x0, #1098
2bd6c7270:     	stp	x21, x22, [sp]
2bd6c7274:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6c7278:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c727c:     	mov	x21, x0
2bd6c7280:     	mov	w0, #7
2bd6c7284:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c7288:     	ldr	x8, [x19, #64]
2bd6c728c:     	ldr	x9, [x20]
2bd6c7290:     	ldur	w10, [x29, #-84]
2bd6c7294:     	stp	x9, x10, [sp, #40]
2bd6c7298:     	stp	x19, x8, [sp, #24]
2bd6c729c:     	stp	x22, x0, [sp, #8]
2bd6c72a0:     	adrp	x1, #888832
2bd6c72a4:     	add	x1, x1, #1138
2bd6c72a8:     	b	0x2bd6c7574 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x3e8>
2bd6c72ac:     	mov	w0, #30
2bd6c72b0:     	mov	w1, #4
2bd6c72b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6c72b8:     	cbz	w0, 0x2bd6c744c <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x2c0>
2bd6c72bc:     	mov	w0, #30
2bd6c72c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6c72c4:     	mov	x24, x0
2bd6c72c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c72cc:     	mov	x23, x0
2bd6c72d0:     	mov	w0, #4
2bd6c72d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c72d8:     	cbz	w24, 0x2bd6c740c <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x280>
2bd6c72dc:     	stp	x21, x22, [sp, #64]
2bd6c72e0:     	stp	x19, x20, [sp, #48]
2bd6c72e4:     	adrp	x24, #872448
2bd6c72e8:     	add	x24, x24, #3789
2bd6c72ec:     	mov	w25, #12073
2bd6c72f0:     	stp	x25, x24, [sp, #32]
2bd6c72f4:     	adrp	x26, #901120
2bd6c72f8:     	add	x26, x26, #1690
2bd6c72fc:     	stp	x0, x26, [sp, #16]
2bd6c7300:     	mov	w27, #30
2bd6c7304:     	adrp	x0, #835584
2bd6c7308:     	add	x0, x0, #2616
2bd6c730c:     	stp	x23, x27, [sp]
2bd6c7310:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6c7314:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c7318:     	mov	x23, x0
2bd6c731c:     	mov	w0, #4
2bd6c7320:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c7324:     	stp	x21, x22, [sp, #64]
2bd6c7328:     	stp	x19, x20, [sp, #48]
2bd6c732c:     	stp	x25, x24, [sp, #32]
2bd6c7330:     	stp	x0, x26, [sp, #16]
2bd6c7334:     	adrp	x1, #835584
2bd6c7338:     	add	x1, x1, #2725
2bd6c733c:     	str	x27, [sp, #8]
2bd6c7340:     	b	0x2bd6c7440 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x2b4>
2bd6c7344:     	mov	w0, #30
2bd6c7348:     	mov	w1, #4
2bd6c734c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6c7350:     	cbz	w0, 0x2bd6c7554 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x3c8>
2bd6c7354:     	mov	w0, #30
2bd6c7358:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6c735c:     	mov	x25, x0
2bd6c7360:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c7364:     	mov	x23, x0
2bd6c7368:     	mov	w0, #4
2bd6c736c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c7370:     	mov	x24, x0
2bd6c7374:     	ldr	x26, [x19, #64]
2bd6c7378:     	mov	x0, x22
2bd6c737c:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6c7380:     	cbz	w25, 0x2bd6c7510 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x384>
2bd6c7384:     	stp	x22, x0, [sp, #80]
2bd6c7388:     	stp	x20, x21, [sp, #64]
2bd6c738c:     	stp	x19, x26, [sp, #48]
2bd6c7390:     	adrp	x8, #872448
2bd6c7394:     	add	x8, x8, #3931
2bd6c7398:     	mov	w26, #12083
2bd6c739c:     	stp	x26, x8, [sp, #32]
2bd6c73a0:     	adrp	x27, #901120
2bd6c73a4:     	add	x27, x27, #1690
2bd6c73a8:     	stp	x24, x27, [sp, #16]
2bd6c73ac:     	mov	w28, #30
2bd6c73b0:     	adrp	x0, #872448
2bd6c73b4:     	add	x0, x0, #3862
2bd6c73b8:     	stp	x23, x28, [sp]
2bd6c73bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6c73c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c73c4:     	mov	x23, x0
2bd6c73c8:     	mov	w0, #4
2bd6c73cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c73d0:     	mov	x24, x0
2bd6c73d4:     	ldr	x25, [x19, #64]
2bd6c73d8:     	mov	x0, x22
2bd6c73dc:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6c73e0:     	stp	x22, x0, [sp, #80]
2bd6c73e4:     	stp	x20, x21, [sp, #64]
2bd6c73e8:     	stp	x19, x25, [sp, #48]
2bd6c73ec:     	adrp	x8, #872448
2bd6c73f0:     	add	x8, x8, #3931
2bd6c73f4:     	stp	x26, x8, [sp, #32]
2bd6c73f8:     	stp	x24, x27, [sp, #16]
2bd6c73fc:     	adrp	x1, #872448
2bd6c7400:     	add	x1, x1, #3974
2bd6c7404:     	str	x28, [sp, #8]
2bd6c7408:     	b	0x2bd6c7548 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x3bc>
2bd6c740c:     	stp	x21, x22, [sp, #64]
2bd6c7410:     	stp	x19, x20, [sp, #48]
2bd6c7414:     	adrp	x8, #872448
2bd6c7418:     	add	x8, x8, #3789
2bd6c741c:     	mov	w9, #12073
2bd6c7420:     	stp	x9, x8, [sp, #32]
2bd6c7424:     	adrp	x8, #901120
2bd6c7428:     	add	x8, x8, #1690
2bd6c742c:     	stp	x0, x8, [sp, #16]
2bd6c7430:     	mov	w8, #30
2bd6c7434:     	adrp	x1, #835584
2bd6c7438:     	add	x1, x1, #2725
2bd6c743c:     	str	x8, [sp, #8]
2bd6c7440:     	str	x23, [sp]
2bd6c7444:     	mov	w0, #3
2bd6c7448:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6c744c:     	mov	w0, #-1001
2bd6c7450:     	b	0x2bd6c75d8 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x44c>
2bd6c7454:     	mov	w0, #30
2bd6c7458:     	mov	w1, #4
2bd6c745c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6c7460:     	cbz	w0, 0x2bd6c75d4 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x448>
2bd6c7464:     	mov	w0, #30
2bd6c7468:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6c746c:     	mov	x24, x0
2bd6c7470:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c7474:     	mov	x23, x0
2bd6c7478:     	mov	w0, #4
2bd6c747c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c7480:     	ldr	x8, [x19, #64]
2bd6c7484:     	ldur	w9, [x29, #-84]
2bd6c7488:     	cbz	w24, 0x2bd6c7588 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x3fc>
2bd6c748c:     	mov	w24, #100
2bd6c7490:     	stp	xzr, x24, [sp, #96]
2bd6c7494:     	stp	x22, x9, [sp, #80]
2bd6c7498:     	stp	x20, x21, [sp, #64]
2bd6c749c:     	stp	x19, x8, [sp, #48]
2bd6c74a0:     	adrp	x25, #901120
2bd6c74a4:     	add	x25, x25, #1713
2bd6c74a8:     	mov	w26, #12092
2bd6c74ac:     	stp	x26, x25, [sp, #32]
2bd6c74b0:     	adrp	x27, #901120
2bd6c74b4:     	add	x27, x27, #1690
2bd6c74b8:     	stp	x0, x27, [sp, #16]
2bd6c74bc:     	mov	w28, #30
2bd6c74c0:     	adrp	x0, #876544
2bd6c74c4:     	add	x0, x0, #1255
2bd6c74c8:     	stp	x23, x28, [sp]
2bd6c74cc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6c74d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6c74d4:     	mov	x23, x0
2bd6c74d8:     	mov	w0, #4
2bd6c74dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6c74e0:     	ldr	x8, [x19, #64]
2bd6c74e4:     	ldur	w9, [x29, #-84]
2bd6c74e8:     	stp	xzr, x24, [sp, #96]
2bd6c74ec:     	stp	x22, x9, [sp, #80]
2bd6c74f0:     	stp	x20, x21, [sp, #64]
2bd6c74f4:     	stp	x19, x8, [sp, #48]
2bd6c74f8:     	stp	x26, x25, [sp, #32]
2bd6c74fc:     	stp	x0, x27, [sp, #16]
2bd6c7500:     	adrp	x1, #876544
2bd6c7504:     	add	x1, x1, #1368
2bd6c7508:     	str	x28, [sp, #8]
2bd6c750c:     	b	0x2bd6c75c8 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x43c>
2bd6c7510:     	stp	x22, x0, [sp, #80]
2bd6c7514:     	stp	x20, x21, [sp, #64]
2bd6c7518:     	stp	x19, x26, [sp, #48]
2bd6c751c:     	adrp	x8, #872448
2bd6c7520:     	add	x8, x8, #3931
2bd6c7524:     	mov	w9, #12083
2bd6c7528:     	stp	x9, x8, [sp, #32]
2bd6c752c:     	adrp	x8, #901120
2bd6c7530:     	add	x8, x8, #1690
2bd6c7534:     	stp	x24, x8, [sp, #16]
2bd6c7538:     	mov	w8, #30
2bd6c753c:     	adrp	x1, #872448
2bd6c7540:     	add	x1, x1, #3974
2bd6c7544:     	str	x8, [sp, #8]
2bd6c7548:     	str	x23, [sp]
2bd6c754c:     	mov	w0, #3
2bd6c7550:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6c7554:     	mov	w0, #-2003
2bd6c7558:     	b	0x2bd6c75d8 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x44c>
2bd6c755c:     	stp	x9, x10, [sp, #40]
2bd6c7560:     	stp	x19, x8, [sp, #24]
2bd6c7564:     	mov	w8, #30
2bd6c7568:     	adrp	x1, #888832
2bd6c756c:     	add	x1, x1, #1138
2bd6c7570:     	stp	x8, x0, [sp, #8]
2bd6c7574:     	str	x21, [sp]
2bd6c7578:     	mov	w0, #3
2bd6c757c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6c7580:     	mov	w0, #0
2bd6c7584:     	b	0x2bd6c75d8 <__Z22AVE_Prop_AVC_SetRCModePvS_PK10__CFStringPKv+0x44c>
2bd6c7588:     	mov	w10, #100
2bd6c758c:     	stp	xzr, x10, [sp, #96]
2bd6c7590:     	stp	x22, x9, [sp, #80]
2bd6c7594:     	stp	x20, x21, [sp, #64]
2bd6c7598:     	stp	x19, x8, [sp, #48]
2bd6c759c:     	adrp	x8, #901120
2bd6c75a0:     	add	x8, x8, #1713
2bd6c75a4:     	mov	w9, #12092
2bd6c75a8:     	stp	x9, x8, [sp, #32]
2bd6c75ac:     	adrp	x8, #901120
2bd6c75b0:     	add	x8, x8, #1690
2bd6c75b4:     	stp	x0, x8, [sp, #16]
2bd6c75b8:     	mov	w8, #30
2bd6c75bc:     	adrp	x1, #876544
2bd6c75c0:     	add	x1, x1, #1368
2bd6c75c4:     	str	x8, [sp, #8]
2bd6c75c8:     	str	x23, [sp]
2bd6c75cc:     	mov	w0, #3
2bd6c75d0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6c75d4:     	mov	w0, #-2004
2bd6c75d8:     	ldp	x29, x30, [sp, #208]
2bd6c75dc:     	ldp	x20, x19, [sp, #192]
2bd6c75e0:     	ldp	x22, x21, [sp, #176]
2bd6c75e4:     	ldp	x24, x23, [sp, #160]
2bd6c75e8:     	ldp	x26, x25, [sp, #144]
2bd6c75ec:     	ldp	x28, x27, [sp, #128]
2bd6c75f0:     	add	sp, sp, #224
2bd6c75f4:     	<unknown>
