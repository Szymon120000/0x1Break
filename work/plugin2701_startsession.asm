
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd611e58 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension>:
2bd611e58:     	hint	#27
2bd611e5c:     	sub	sp, sp, #192
2bd611e60:     	stp	x28, x27, [sp, #96]
2bd611e64:     	stp	x26, x25, [sp, #112]
2bd611e68:     	stp	x24, x23, [sp, #128]
2bd611e6c:     	stp	x22, x21, [sp, #144]
2bd611e70:     	stp	x20, x19, [sp, #160]
2bd611e74:     	stp	x29, x30, [sp, #176]
2bd611e78:     	add	x29, sp, #176
2bd611e7c:     	mov	x20, x1
2bd611e80:     	mov	x19, x0
2bd611e84:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd611e88:     	mov	x22, x0
2bd611e8c:     	mov	w0, #12
2bd611e90:     	mov	w1, #6
2bd611e94:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd611e98:     	cbz	w0, 0x2bd611f2c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0xd4>
2bd611e9c:     	mov	w0, #12
2bd611ea0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd611ea4:     	mov	x23, x0
2bd611ea8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd611eac:     	mov	x21, x0
2bd611eb0:     	mov	w0, #6
2bd611eb4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd611eb8:     	cbz	w23, 0x2bd611f00 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0xa8>
2bd611ebc:     	stp	x19, x20, [sp, #32]
2bd611ec0:     	adrp	x23, #1671168
2bd611ec4:     	add	x23, x23, #2998
2bd611ec8:     	stp	x0, x23, [sp, #16]
2bd611ecc:     	mov	w24, #12
2bd611ed0:     	stp	x21, x24, [sp]
2bd611ed4:     	adrp	x0, #1576960
2bd611ed8:     	add	x0, x0, #3187
2bd611edc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd611ee0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd611ee4:     	mov	x21, x0
2bd611ee8:     	mov	w0, #6
2bd611eec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd611ef0:     	stp	x19, x20, [sp, #32]
2bd611ef4:     	stp	x0, x23, [sp, #16]
2bd611ef8:     	str	x24, [sp, #8]
2bd611efc:     	b	0x2bd611f18 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0xc0>
2bd611f00:     	stp	x19, x20, [sp, #32]
2bd611f04:     	adrp	x8, #1671168
2bd611f08:     	add	x8, x8, #2998
2bd611f0c:     	stp	x0, x8, [sp, #16]
2bd611f10:     	mov	w8, #12
2bd611f14:     	str	x8, [sp, #8]
2bd611f18:     	str	x21, [sp]
2bd611f1c:     	adrp	x1, #1576960
2bd611f20:     	add	x1, x1, #3248
2bd611f24:     	mov	w0, #3
2bd611f28:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd611f2c:     	cbz	x19, 0x2bd612044 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x1ec>
2bd611f30:     	cbz	x20, 0x2bd612044 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x1ec>
2bd611f34:     	add	x8, x19, #17, lsl #12
2bd611f38:     	add	x24, x8, #3252
2bd611f3c:     	ldr	w8, [x20]
2bd611f40:     	cmp	w8, #1
2bd611f44:     	b.lt	0x2bd6120d4 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x27c>
2bd611f48:     	ldr	w8, [x20, #4]
2bd611f4c:     	cmp	w8, #0
2bd611f50:     	b.le	0x2bd6120d4 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x27c>
2bd611f54:     	ldur	x21, [x24, #68]
2bd611f58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd611f5c:     	mov	x2, x0
2bd611f60:     	mov	x0, x21
2bd611f64:     	mov	w1, #3
2bd611f68:     	bl	0x2bd5fb43c <__Z26AVE_TimeStats_AddStartTimeP16_S_AVE_TimeStats20_E_AVE_TimeStats_Posx>
2bd611f6c:     	ldp	w8, w9, [x20]
2bd611f70:     	str	w8, [x19, #748]
2bd611f74:     	str	w9, [x19, #752]
2bd611f78:     	str	w8, [x19, #2580]
2bd611f7c:     	str	w9, [x19, #2584]
2bd611f80:     	mov	w21, #1
2bd611f84:     	str	w21, [x19, #780]
2bd611f88:     	mov	x0, x19
2bd611f8c:     	bl	0x2bd61db74 <__ZL21AVE_PrepareCropParamsP19_S_AVE_Session_HEVC>
2bd611f90:     	ldr	w0, [x19, #80]
2bd611f94:     	ldr	w3, [x19, #748]
2bd611f98:     	ldr	w4, [x19, #752]
2bd611f9c:     	mov	w1, #1
2bd611fa0:     	mov	w2, #2
2bd611fa4:     	mov	w5, #0
2bd611fa8:     	bl	0x2bd61d5d8 <__Z23AVE_Enc_CheckResolution12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypeiii>
2bd611fac:     	cbz	w0, 0x2bd6121d8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x380>
2bd611fb0:     	mov	w0, #12
2bd611fb4:     	mov	w1, #4
2bd611fb8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd611fbc:     	cbz	w0, 0x2bd6122fc <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a4>
2bd611fc0:     	mov	w0, #12
2bd611fc4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd611fc8:     	mov	x22, x0
2bd611fcc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd611fd0:     	mov	x21, x0
2bd611fd4:     	mov	w0, #4
2bd611fd8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd611fdc:     	ldr	x8, [x19, #64]
2bd611fe0:     	ldr	w9, [x19, #748]
2bd611fe4:     	ldr	w10, [x19, #752]
2bd611fe8:     	cbz	w22, 0x2bd6122bc <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x464>
2bd611fec:     	stp	x9, x10, [sp, #64]
2bd611ff0:     	stp	x19, x8, [sp, #48]
2bd611ff4:     	adrp	x22, #1576960
2bd611ff8:     	add	x22, x22, #3586
2bd611ffc:     	mov	w23, #6985
2bd612000:     	stp	x23, x22, [sp, #32]
2bd612004:     	adrp	x25, #1667072
2bd612008:     	add	x25, x25, #2998
2bd61200c:     	stp	x0, x25, [sp, #16]
2bd612010:     	mov	w26, #12
2bd612014:     	adrp	x0, #1572864
2bd612018:     	add	x0, x0, #3411
2bd61201c:     	stp	x21, x26, [sp]
2bd612020:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd612024:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612028:     	mov	x21, x0
2bd61202c:     	mov	w0, #4
2bd612030:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612034:     	ldr	x8, [x19, #64]
2bd612038:     	ldr	w9, [x19, #748]
2bd61203c:     	ldr	w10, [x19, #752]
2bd612040:     	b	0x2bd61215c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x304>
2bd612044:     	mov	w0, #12
2bd612048:     	mov	w1, #4
2bd61204c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd612050:     	cbz	w0, 0x2bd6121b8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x360>
2bd612054:     	mov	w0, #12
2bd612058:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61205c:     	mov	x22, x0
2bd612060:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612064:     	mov	x21, x0
2bd612068:     	mov	w0, #4
2bd61206c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612070:     	cbz	w22, 0x2bd61217c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x324>
2bd612074:     	stp	x19, x20, [sp, #48]
2bd612078:     	adrp	x22, #1572864
2bd61207c:     	add	x22, x22, #3329
2bd612080:     	mov	w23, #6962
2bd612084:     	stp	x23, x22, [sp, #32]
2bd612088:     	adrp	x24, #1667072
2bd61208c:     	add	x24, x24, #2998
2bd612090:     	stp	x0, x24, [sp, #16]
2bd612094:     	mov	w25, #12
2bd612098:     	adrp	x0, #1572864
2bd61209c:     	add	x0, x0, #3279
2bd6120a0:     	stp	x21, x25, [sp]
2bd6120a4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6120a8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6120ac:     	mov	x21, x0
2bd6120b0:     	mov	w0, #4
2bd6120b4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6120b8:     	stp	x19, x20, [sp, #48]
2bd6120bc:     	stp	x23, x22, [sp, #32]
2bd6120c0:     	stp	x0, x24, [sp, #16]
2bd6120c4:     	adrp	x1, #1572864
2bd6120c8:     	add	x1, x1, #3362
2bd6120cc:     	str	x25, [sp, #8]
2bd6120d0:     	b	0x2bd6121ac <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x354>
2bd6120d4:     	mov	w0, #12
2bd6120d8:     	mov	w1, #4
2bd6120dc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6120e0:     	cbz	w0, 0x2bd6122fc <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a4>
2bd6120e4:     	mov	w0, #12
2bd6120e8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6120ec:     	mov	x22, x0
2bd6120f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6120f4:     	mov	x21, x0
2bd6120f8:     	mov	w0, #4
2bd6120fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612100:     	ldr	x8, [x19, #64]
2bd612104:     	ldp	w9, w10, [x20]
2bd612108:     	cbz	w22, 0x2bd6121c0 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x368>
2bd61210c:     	stp	x9, x10, [sp, #64]
2bd612110:     	stp	x19, x8, [sp, #48]
2bd612114:     	adrp	x22, #1572864
2bd612118:     	add	x22, x22, #3480
2bd61211c:     	mov	w23, #6966
2bd612120:     	stp	x23, x22, [sp, #32]
2bd612124:     	adrp	x25, #1667072
2bd612128:     	add	x25, x25, #2998
2bd61212c:     	stp	x0, x25, [sp, #16]
2bd612130:     	mov	w26, #12
2bd612134:     	adrp	x0, #1572864
2bd612138:     	add	x0, x0, #3411
2bd61213c:     	stp	x21, x26, [sp]
2bd612140:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd612144:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612148:     	mov	x21, x0
2bd61214c:     	mov	w0, #4
2bd612150:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612154:     	ldr	x8, [x19, #64]
2bd612158:     	ldp	w9, w10, [x20]
2bd61215c:     	stp	x9, x10, [sp, #64]
2bd612160:     	stp	x19, x8, [sp, #48]
2bd612164:     	stp	x23, x22, [sp, #32]
2bd612168:     	stp	x0, x25, [sp, #16]
2bd61216c:     	adrp	x1, #1572864
2bd612170:     	add	x1, x1, #3518
2bd612174:     	str	x26, [sp, #8]
2bd612178:     	b	0x2bd6122f0 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x498>
2bd61217c:     	stp	x19, x20, [sp, #48]
2bd612180:     	adrp	x8, #1572864
2bd612184:     	add	x8, x8, #3329
2bd612188:     	mov	w9, #6962
2bd61218c:     	stp	x9, x8, [sp, #32]
2bd612190:     	adrp	x8, #1667072
2bd612194:     	add	x8, x8, #2998
2bd612198:     	stp	x0, x8, [sp, #16]
2bd61219c:     	mov	w8, #12
2bd6121a0:     	adrp	x1, #1572864
2bd6121a4:     	add	x1, x1, #3362
2bd6121a8:     	str	x8, [sp, #8]
2bd6121ac:     	str	x21, [sp]
2bd6121b0:     	mov	w0, #3
2bd6121b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6121b8:     	mov	w21, #-1001
2bd6121bc:     	b	0x2bd612340 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4e8>
2bd6121c0:     	stp	x9, x10, [sp, #64]
2bd6121c4:     	stp	x19, x8, [sp, #48]
2bd6121c8:     	adrp	x8, #1572864
2bd6121cc:     	add	x8, x8, #3480
2bd6121d0:     	mov	w9, #6966
2bd6121d4:     	b	0x2bd6122d0 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x478>
2bd6121d8:     	mov	x0, x19
2bd6121dc:     	bl	0x2bd61df10 <__ZL21AVE_SetEncoderDefaultP19_S_AVE_Session_HEVC>
2bd6121e0:     	ldr	w0, [x19, #80]
2bd6121e4:     	ldr	w1, [x19, #32]
2bd6121e8:     	ldr	w4, [x19, #2580]
2bd6121ec:     	ldr	w5, [x19, #2584]
2bd6121f0:     	ldr	w6, [x19, #748]
2bd6121f4:     	ldr	w7, [x19, #752]
2bd6121f8:     	ldr	w8, [x19, #14596]
2bd6121fc:     	add	w8, w8, #8
2bd612200:     	ldr	w9, [x19, #14600]
2bd612204:     	add	w9, w9, #8
2bd612208:     	cmp	w8, w9
2bd61220c:     	csel	w8, w8, w9, hi
2bd612210:     	ldr	x9, [x19, #16]
2bd612214:     	str	x9, [sp, #16]
2bd612218:     	str	w21, [sp, #12]
2bd61221c:     	mov	x9, #83700322664448
2bd612220:     	movk	x9, #16716, lsl #48
2bd612224:     	stur	x9, [sp, #4]
2bd612228:     	str	w8, [sp]
2bd61222c:     	mov	w2, #62
2bd612230:     	mov	w3, #2
2bd612234:     	bl	0x2bd61d72c <__Z25AVE_UpdatePixelBufferDict12_E_AVE_DevID17_E_AVE_ClientTypej14_E_AVE_EncTypeiiiiiijiPv>
2bd612238:     	cbz	w0, 0x2bd612418 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x5c0>
2bd61223c:     	mov	w0, #30
2bd612240:     	mov	w1, #4
2bd612244:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd612248:     	cbz	w0, 0x2bd6126a8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x850>
2bd61224c:     	mov	w0, #30
2bd612250:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd612254:     	mov	x22, x0
2bd612258:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61225c:     	mov	x21, x0
2bd612260:     	mov	w0, #4
2bd612264:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612268:     	cbz	w22, 0x2bd612670 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x818>
2bd61226c:     	adrp	x22, #1572864
2bd612270:     	add	x22, x22, #3586
2bd612274:     	mov	w23, #7003
2bd612278:     	stp	x23, x22, [sp, #32]
2bd61227c:     	adrp	x25, #1667072
2bd612280:     	add	x25, x25, #2998
2bd612284:     	stp	x0, x25, [sp, #16]
2bd612288:     	mov	w26, #30
2bd61228c:     	stp	x21, x26, [sp]
2bd612290:     	adrp	x0, #1597440
2bd612294:     	add	x0, x0, #3141
2bd612298:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61229c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6122a0:     	mov	x21, x0
2bd6122a4:     	mov	w0, #4
2bd6122a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6122ac:     	stp	x23, x22, [sp, #32]
2bd6122b0:     	stp	x0, x25, [sp, #16]
2bd6122b4:     	str	x26, [sp, #8]
2bd6122b8:     	b	0x2bd612694 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x83c>
2bd6122bc:     	stp	x9, x10, [sp, #64]
2bd6122c0:     	stp	x19, x8, [sp, #48]
2bd6122c4:     	adrp	x8, #1572864
2bd6122c8:     	add	x8, x8, #3586
2bd6122cc:     	mov	w9, #6985
2bd6122d0:     	stp	x9, x8, [sp, #32]
2bd6122d4:     	adrp	x8, #1667072
2bd6122d8:     	add	x8, x8, #2998
2bd6122dc:     	stp	x0, x8, [sp, #16]
2bd6122e0:     	mov	w8, #12
2bd6122e4:     	adrp	x1, #1572864
2bd6122e8:     	add	x1, x1, #3518
2bd6122ec:     	str	x8, [sp, #8]
2bd6122f0:     	str	x21, [sp]
2bd6122f4:     	mov	w0, #3
2bd6122f8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6122fc:     	mov	w21, #-2001
2bd612300:     	ldur	x22, [x24, #68]
2bd612304:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612308:     	mov	x2, x0
2bd61230c:     	mov	x0, x22
2bd612310:     	mov	w1, #3
2bd612314:     	bl	0x2bd5fbf24 <__Z24AVE_TimeStats_AddEndTimeP16_S_AVE_TimeStats20_E_AVE_TimeStats_Posx>
2bd612318:     	cbz	w21, 0x2bd612340 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4e8>
2bd61231c:     	ldur	x0, [x24, #84]
2bd612320:     	cbz	x0, 0x2bd612340 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4e8>
2bd612324:     	bl	0x2bd7379d0 <__ZN7AVE_VCPD1Ev>
2bd612328:     	mov	x1, #29896
2bd61232c:     	movk	x1, #31218, lsl #16
2bd612330:     	movk	x1, #3136, lsl #32
2bd612334:     	movk	x1, #264, lsl #48
2bd612338:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd61233c:     	stur	xzr, [x24, #84]
2bd612340:     	mov	w0, #12
2bd612344:     	mov	w1, #6
2bd612348:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61234c:     	cbz	w0, 0x2bd6123f4 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x59c>
2bd612350:     	mov	w0, #12
2bd612354:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd612358:     	mov	x23, x0
2bd61235c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612360:     	mov	x22, x0
2bd612364:     	mov	w0, #6
2bd612368:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61236c:     	cbz	w23, 0x2bd6123c4 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x56c>
2bd612370:     	mov	x23, x21
2bd612374:     	stp	x20, x23, [sp, #40]
2bd612378:     	adrp	x24, #1667072
2bd61237c:     	add	x24, x24, #2998
2bd612380:     	stp	x24, x19, [sp, #24]
2bd612384:     	str	x0, [sp, #16]
2bd612388:     	mov	w25, #12
2bd61238c:     	adrp	x0, #1576960
2bd612390:     	add	x0, x0, #53
2bd612394:     	stp	x22, x25, [sp]
2bd612398:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61239c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6123a0:     	mov	x22, x0
2bd6123a4:     	mov	w0, #6
2bd6123a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6123ac:     	stp	x20, x23, [sp, #40]
2bd6123b0:     	stp	x24, x19, [sp, #24]
2bd6123b4:     	stp	x25, x0, [sp, #8]
2bd6123b8:     	adrp	x1, #1576960
2bd6123bc:     	add	x1, x1, #87
2bd6123c0:     	b	0x2bd6123e8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x590>
2bd6123c4:     	mov	x8, x21
2bd6123c8:     	stp	x20, x8, [sp, #40]
2bd6123cc:     	adrp	x8, #1667072
2bd6123d0:     	add	x8, x8, #2998
2bd6123d4:     	stp	x8, x19, [sp, #24]
2bd6123d8:     	mov	w8, #12
2bd6123dc:     	adrp	x1, #1576960
2bd6123e0:     	add	x1, x1, #87
2bd6123e4:     	stp	x8, x0, [sp, #8]
2bd6123e8:     	str	x22, [sp]
2bd6123ec:     	mov	w0, #3
2bd6123f0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6123f4:     	mov	x0, x21
2bd6123f8:     	ldp	x29, x30, [sp, #176]
2bd6123fc:     	ldp	x20, x19, [sp, #160]
2bd612400:     	ldp	x22, x21, [sp, #144]
2bd612404:     	ldp	x24, x23, [sp, #128]
2bd612408:     	ldp	x26, x25, [sp, #112]
2bd61240c:     	ldp	x28, x27, [sp, #96]
2bd612410:     	add	sp, sp, #192
2bd612414:     	<unknown>
2bd612418:     	add	x8, x19, #19, lsl #12
2bd61241c:     	add	x8, x8, #388
2bd612420:     	adrp	x9, #1417216
2bd612424:     	ldr	d0, [x9, #3584]
2bd612428:     	str	d0, [x24]
2bd61242c:     	add	x9, x24, #1476
2bd612430:     	movi	d0, #0xffffffff00000000
2bd612434:     	str	d0, [x9]
2bd612438:     	stur	xzr, [x8, #12]
2bd61243c:     	add	x9, x19, #19, lsl #12
2bd612440:     	add	x21, x9, #408
2bd612444:     	strh	wzr, [x8]
2bd612448:     	adrp	x1, #1429504
2bd61244c:     	add	x1, x1, #32
2bd612450:     	add	x8, x19, #19, lsl #12
2bd612454:     	add	x0, x8, #392
2bd612458:     	mov	w2, #8
2bd61245c:     	bl	0x2c00f6a40 <_vsnprintf+0x2c00f6a40>
2bd612460:     	str	xzr, [x21, #112]
2bd612464:     	movi.2d	v0, #0000000000000000
2bd612468:     	stp	q0, q0, [x21, #80]
2bd61246c:     	stp	q0, q0, [x21, #48]
2bd612470:     	stp	q0, q0, [x21, #16]
2bd612474:     	str	q0, [x21]
2bd612478:     	ldur	x0, [x24, #60]
2bd61247c:     	ldr	w8, [x19, #1728]
2bd612480:     	cmp	w8, #1
2bd612484:     	mov	w9, #30
2bd612488:     	csel	w1, w9, w8, lt
2bd61248c:     	mov	w2, #0
2bd612490:     	mov	w3, #0
2bd612494:     	bl	0x2bd613274 <__ZN7AVE_FPS6UpdateEiii>
2bd612498:     	ldr	w8, [x22, #412]
2bd61249c:     	str	w8, [x19, #728]
2bd6124a0:     	ldr	w8, [x19, #2540]
2bd6124a4:     	cmp	w8, #1
2bd6124a8:     	b.ne	0x2bd6125a8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x750>
2bd6124ac:     	mov	x21, #29896
2bd6124b0:     	movk	x21, #31218, lsl #16
2bd6124b4:     	movk	x21, #3136, lsl #32
2bd6124b8:     	movk	x21, #264, lsl #48
2bd6124bc:     	mov	w0, #72
2bd6124c0:     	mov	x1, x21
2bd6124c4:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd6124c8:     	mov	x23, x0
2bd6124cc:     	bl	0x2bd737680 <__ZN7AVE_VCPC1Ev>
2bd6124d0:     	stur	x23, [x24, #84]
2bd6124d4:     	ldr	x1, [x19, #64]
2bd6124d8:     	ldr	w2, [x19, #776]
2bd6124dc:     	ldr	w3, [x19, #748]
2bd6124e0:     	ldr	w4, [x19, #752]
2bd6124e4:     	mov	x0, x23
2bd6124e8:     	bl	0x2bd7379fc <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii>
2bd6124ec:     	cbz	w0, 0x2bd6125a8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x750>
2bd6124f0:     	mov	x21, x0
2bd6124f4:     	mov	w0, #12
2bd6124f8:     	mov	w1, #4
2bd6124fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd612500:     	cbz	w0, 0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd612504:     	mov	w0, #12
2bd612508:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61250c:     	mov	x23, x0
2bd612510:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612514:     	mov	x22, x0
2bd612518:     	mov	w0, #4
2bd61251c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612520:     	ldr	x8, [x19, #64]
2bd612524:     	ldr	w9, [x19, #748]
2bd612528:     	ldr	w10, [x19, #752]
2bd61252c:     	cbz	w23, 0x2bd6127d8 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x980>
2bd612530:     	stp	x10, x21, [sp, #72]
2bd612534:     	stp	x8, x9, [sp, #56]
2bd612538:     	adrp	x23, #1572864
2bd61253c:     	add	x23, x23, #3586
2bd612540:     	mov	w25, #7036
2bd612544:     	stp	x23, x19, [sp, #40]
2bd612548:     	adrp	x26, #1667072
2bd61254c:     	add	x26, x26, #2998
2bd612550:     	stp	x26, x25, [sp, #24]
2bd612554:     	str	x0, [sp, #16]
2bd612558:     	mov	w27, #12
2bd61255c:     	adrp	x0, #1572864
2bd612560:     	add	x0, x0, #3732
2bd612564:     	stp	x22, x27, [sp]
2bd612568:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61256c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612570:     	mov	x22, x0
2bd612574:     	mov	w0, #4
2bd612578:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61257c:     	ldr	x8, [x19, #64]
2bd612580:     	ldr	w9, [x19, #748]
2bd612584:     	ldr	w10, [x19, #752]
2bd612588:     	stp	x10, x21, [sp, #72]
2bd61258c:     	stp	x8, x9, [sp, #56]
2bd612590:     	stp	x23, x19, [sp, #40]
2bd612594:     	stp	x26, x25, [sp, #24]
2bd612598:     	str	x0, [sp, #16]
2bd61259c:     	adrp	x1, #1572864
2bd6125a0:     	add	x1, x1, #3800
2bd6125a4:     	b	0x2bd612668 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x810>
2bd6125a8:     	ldr	x8, [x19, #16]
2bd6125ac:     	cmp	x8, #1
2bd6125b0:     	mov	w8, #3
2bd6125b4:     	csinc	w5, w8, wzr, ne
2bd6125b8:     	ldur	x0, [x24, #92]
2bd6125bc:     	ldr	x1, [x19, #64]
2bd6125c0:     	mov	x2, #0
2bd6125c4:     	mov	w3, #0
2bd6125c8:     	mov	w4, #2
2bd6125cc:     	bl	0x2bd61f9d0 <__ZN7AVE_SEI4InitEyyi14_E_AVE_EncTypej>
2bd6125d0:     	cbz	w0, 0x2bd6126b0 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x858>
2bd6125d4:     	mov	x21, x0
2bd6125d8:     	mov	w0, #12
2bd6125dc:     	mov	w1, #4
2bd6125e0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6125e4:     	cbz	w0, 0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd6125e8:     	mov	w0, #12
2bd6125ec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6125f0:     	mov	x23, x0
2bd6125f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6125f8:     	mov	x22, x0
2bd6125fc:     	mov	w0, #4
2bd612600:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612604:     	ldr	x8, [x19, #64]
2bd612608:     	cbz	w23, 0x2bd612760 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x908>
2bd61260c:     	stp	x19, x8, [sp, #48]
2bd612610:     	adrp	x23, #1572864
2bd612614:     	add	x23, x23, #3586
2bd612618:     	mov	w25, #7050
2bd61261c:     	stp	x25, x23, [sp, #32]
2bd612620:     	adrp	x26, #1667072
2bd612624:     	add	x26, x26, #2998
2bd612628:     	stp	x0, x26, [sp, #16]
2bd61262c:     	mov	w27, #12
2bd612630:     	adrp	x0, #1572864
2bd612634:     	add	x0, x0, #3867
2bd612638:     	stp	x22, x27, [sp]
2bd61263c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd612640:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612644:     	mov	x22, x0
2bd612648:     	mov	w0, #4
2bd61264c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612650:     	ldr	x8, [x19, #64]
2bd612654:     	stp	x19, x8, [sp, #48]
2bd612658:     	stp	x25, x23, [sp, #32]
2bd61265c:     	stp	x0, x26, [sp, #16]
2bd612660:     	adrp	x1, #1572864
2bd612664:     	add	x1, x1, #3937
2bd612668:     	str	x27, [sp, #8]
2bd61266c:     	b	0x2bd61284c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x9f4>
2bd612670:     	adrp	x8, #1572864
2bd612674:     	add	x8, x8, #3586
2bd612678:     	mov	w9, #7003
2bd61267c:     	stp	x9, x8, [sp, #32]
2bd612680:     	adrp	x8, #1667072
2bd612684:     	add	x8, x8, #2998
2bd612688:     	stp	x0, x8, [sp, #16]
2bd61268c:     	mov	w8, #30
2bd612690:     	str	x8, [sp, #8]
2bd612694:     	str	x21, [sp]
2bd612698:     	adrp	x1, #1597440
2bd61269c:     	add	x1, x1, #3224
2bd6126a0:     	mov	w0, #3
2bd6126a4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6126a8:     	mov	w21, #-12902
2bd6126ac:     	b	0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd6126b0:     	mov	x0, x19
2bd6126b4:     	bl	0x2bd646188 <__Z45AVE_Prop_HEVC_CreateSupportedPresetDictionaryP19_S_AVE_Session_HEVC>
2bd6126b8:     	cbz	w0, 0x2bd612790 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x938>
2bd6126bc:     	mov	x21, x0
2bd6126c0:     	mov	w0, #12
2bd6126c4:     	mov	w1, #4
2bd6126c8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6126cc:     	cbz	w0, 0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd6126d0:     	mov	w0, #12
2bd6126d4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6126d8:     	mov	x23, x0
2bd6126dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6126e0:     	mov	x22, x0
2bd6126e4:     	mov	w0, #4
2bd6126e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6126ec:     	ldr	x8, [x19, #64]
2bd6126f0:     	cbz	w23, 0x2bd612814 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x9bc>
2bd6126f4:     	mov	x23, x21
2bd6126f8:     	stp	x8, x23, [sp, #56]
2bd6126fc:     	adrp	x25, #1572864
2bd612700:     	add	x25, x25, #3586
2bd612704:     	mov	w26, #7058
2bd612708:     	stp	x25, x19, [sp, #40]
2bd61270c:     	adrp	x27, #1667072
2bd612710:     	add	x27, x27, #2998
2bd612714:     	stp	x27, x26, [sp, #24]
2bd612718:     	str	x0, [sp, #16]
2bd61271c:     	mov	w28, #12
2bd612720:     	adrp	x0, #1572864
2bd612724:     	add	x0, x0, #4006
2bd612728:     	stp	x22, x28, [sp]
2bd61272c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd612730:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd612734:     	mov	x22, x0
2bd612738:     	mov	w0, #4
2bd61273c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd612740:     	ldr	x8, [x19, #64]
2bd612744:     	stp	x8, x23, [sp, #56]
2bd612748:     	stp	x25, x19, [sp, #40]
2bd61274c:     	stp	x27, x26, [sp, #24]
2bd612750:     	stp	x28, x0, [sp, #8]
2bd612754:     	adrp	x1, #1572864
2bd612758:     	add	x1, x1, #4078
2bd61275c:     	b	0x2bd61284c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x9f4>
2bd612760:     	stp	x19, x8, [sp, #48]
2bd612764:     	adrp	x8, #1572864
2bd612768:     	add	x8, x8, #3586
2bd61276c:     	mov	w9, #7050
2bd612770:     	stp	x9, x8, [sp, #32]
2bd612774:     	adrp	x8, #1667072
2bd612778:     	add	x8, x8, #2998
2bd61277c:     	stp	x0, x8, [sp, #16]
2bd612780:     	mov	w8, #12
2bd612784:     	adrp	x1, #1572864
2bd612788:     	add	x1, x1, #3937
2bd61278c:     	b	0x2bd612848 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x9f0>
2bd612790:     	ldr	w8, [x22, #120]
2bd612794:     	cbz	w8, 0x2bd61279c <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x944>
2bd612798:     	str	w8, [x19, #2596]
2bd61279c:     	mov	x8, #0
2bd6127a0:     	add	x9, x22, #124
2bd6127a4:     	add	x10, x19, #2600
2bd6127a8:     	mov	w11, #6
2bd6127ac:     	mov	w12, #4
2bd6127b0:     	add	x13, x8, x8, lsl #1
2bd6127b4:     	orr	x13, x12, x13, lsl #4
2bd6127b8:     	ldr	w14, [x9, x13]
2bd6127bc:     	tbnz	w14, #31, 0x2bd6127c4 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x96c>
2bd6127c0:     	str	w14, [x10, x13]
2bd6127c4:     	add	x8, x8, #1
2bd6127c8:     	subs	x11, x11, #1
2bd6127cc:     	b.ne	0x2bd6127b0 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x958>
2bd6127d0:     	mov	w21, #0
2bd6127d4:     	b	0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd6127d8:     	mov	x11, x21
2bd6127dc:     	stp	x10, x11, [sp, #72]
2bd6127e0:     	stp	x8, x9, [sp, #56]
2bd6127e4:     	adrp	x8, #1572864
2bd6127e8:     	add	x8, x8, #3586
2bd6127ec:     	mov	w9, #7036
2bd6127f0:     	stp	x8, x19, [sp, #40]
2bd6127f4:     	adrp	x8, #1667072
2bd6127f8:     	add	x8, x8, #2998
2bd6127fc:     	stp	x8, x9, [sp, #24]
2bd612800:     	str	x0, [sp, #16]
2bd612804:     	mov	w8, #12
2bd612808:     	adrp	x1, #1572864
2bd61280c:     	add	x1, x1, #3800
2bd612810:     	b	0x2bd612848 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x9f0>
2bd612814:     	mov	x9, x21
2bd612818:     	stp	x8, x9, [sp, #56]
2bd61281c:     	adrp	x8, #1572864
2bd612820:     	add	x8, x8, #3586
2bd612824:     	mov	w9, #7058
2bd612828:     	stp	x8, x19, [sp, #40]
2bd61282c:     	adrp	x8, #1667072
2bd612830:     	add	x8, x8, #2998
2bd612834:     	stp	x8, x9, [sp, #24]
2bd612838:     	str	x0, [sp, #16]
2bd61283c:     	mov	w8, #12
2bd612840:     	adrp	x1, #1572864
2bd612844:     	add	x1, x1, #4078
2bd612848:     	str	x8, [sp, #8]
2bd61284c:     	str	x22, [sp]
2bd612850:     	mov	w0, #3
2bd612854:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd612858:     	b	0x2bd612300 <__Z29AVE_Session_HEVC_StartSessionP19_S_AVE_Session_HEVCP16_S_AVE_Dimension+0x4a8>
2bd61285c:     	mov	x19, x0
2bd612860:     	mov	x0, x23
2bd612864:     	mov	x1, x21
2bd612868:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd61286c:     	mov	x0, x19
2bd612870:     	bl	0x2c00e6200 <_vsnprintf+0x2c00e6200>
