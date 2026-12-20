00000002bd673f0c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC>:
2bd673f0c:     	hint	#27
2bd673f10:     	sub	sp, sp, #224
2bd673f14:     	stp	d9, d8, [sp, #112]
2bd673f18:     	stp	x28, x27, [sp, #128]
2bd673f1c:     	stp	x26, x25, [sp, #144]
2bd673f20:     	stp	x24, x23, [sp, #160]
2bd673f24:     	stp	x22, x21, [sp, #176]
2bd673f28:     	stp	x20, x19, [sp, #192]
2bd673f2c:     	stp	x29, x30, [sp, #208]
2bd673f30:     	add	x29, sp, #208
2bd673f34:     	mov	x19, x0
2bd673f38:     	mov	w0, #12
2bd673f3c:     	mov	w1, #7
2bd673f40:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd673f44:     	cbz	w0, 0x2bd673fb4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xa8>
2bd673f48:     	mov	w0, #12
2bd673f4c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd673f50:     	mov	x21, x0
2bd673f54:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd673f58:     	mov	x20, x0
2bd673f5c:     	mov	w0, #7
2bd673f60:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd673f64:     	cbz	w21, 0x2bd673f98 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x8c>
2bd673f68:     	mov	w21, #12
2bd673f6c:     	stp	x21, x0, [sp, #8]
2bd673f70:     	str	x20, [sp]
2bd673f74:     	adrp	x0, #1286144
2bd673f78:     	add	x0, x0, #3669
2bd673f7c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd673f80:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd673f84:     	mov	x20, x0
2bd673f88:     	mov	w0, #7
2bd673f8c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd673f90:     	stp	x21, x0, [sp, #8]
2bd673f94:     	b	0x2bd673fa0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x94>
2bd673f98:     	mov	w8, #12
2bd673f9c:     	stp	x8, x0, [sp, #8]
2bd673fa0:     	str	x20, [sp]
2bd673fa4:     	adrp	x1, #1286144
2bd673fa8:     	add	x1, x1, #3723
2bd673fac:     	mov	w0, #3
2bd673fb0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd673fb4:     	mov	w0, #12
2bd673fb8:     	mov	w1, #7
2bd673fbc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd673fc0:     	cbz	w0, 0x2bd674030 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x124>
2bd673fc4:     	mov	w0, #12
2bd673fc8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd673fcc:     	mov	x21, x0
2bd673fd0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd673fd4:     	mov	x20, x0
2bd673fd8:     	mov	w0, #7
2bd673fdc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd673fe0:     	cbz	w21, 0x2bd674014 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x108>
2bd673fe4:     	mov	w21, #12
2bd673fe8:     	stp	x21, x0, [sp, #8]
2bd673fec:     	str	x20, [sp]
2bd673ff0:     	adrp	x0, #1286144
2bd673ff4:     	add	x0, x0, #3897
2bd673ff8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd673ffc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674000:     	mov	x20, x0
2bd674004:     	mov	w0, #7
2bd674008:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67400c:     	stp	x21, x0, [sp, #8]
2bd674010:     	b	0x2bd67401c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x110>
2bd674014:     	mov	w8, #12
2bd674018:     	stp	x8, x0, [sp, #8]
2bd67401c:     	str	x20, [sp]
2bd674020:     	adrp	x1, #1282048
2bd674024:     	add	x1, x1, #3955
2bd674028:     	mov	w0, #3
2bd67402c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674030:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd674034:     	mov	x20, x0
2bd674038:     	ldr	w8, [x0, #80]
2bd67403c:     	cmn	w8, #1
2bd674040:     	b.lt	0x2bd674048 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x13c>
2bd674044:     	str	w8, [x19, #708]
2bd674048:     	mov	w0, #16
2bd67404c:     	mov	w1, #8
2bd674050:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674054:     	cbz	w0, 0x2bd674120 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x214>
2bd674058:     	mov	w0, #16
2bd67405c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674060:     	mov	x22, x0
2bd674064:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674068:     	mov	x21, x0
2bd67406c:     	mov	w0, #8
2bd674070:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674074:     	ldr	w8, [x19, #2540]
2bd674078:     	ldr	w9, [x19, #708]
2bd67407c:     	ldrb	w10, [x19, #2447]
2bd674080:     	adrp	x23, #1191936
2bd674084:     	add	x23, x23, #3624
2bd674088:     	ldr	w11, [x19, #1748]
2bd67408c:     	cbz	w22, 0x2bd6740f4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1e8>
2bd674090:     	stp	x10, x11, [sp, #56]
2bd674094:     	stp	x8, x9, [sp, #40]
2bd674098:     	mov	w22, #3181
2bd67409c:     	stp	x23, x22, [sp, #24]
2bd6740a0:     	str	x0, [sp, #16]
2bd6740a4:     	mov	w24, #16
2bd6740a8:     	adrp	x0, #1191936
2bd6740ac:     	add	x0, x0, #3681
2bd6740b0:     	stp	x21, x24, [sp]
2bd6740b4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6740b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6740bc:     	mov	x21, x0
2bd6740c0:     	mov	w0, #8
2bd6740c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6740c8:     	ldrb	w8, [x19, #2447]
2bd6740cc:     	ldr	w9, [x19, #2540]
2bd6740d0:     	ldr	w10, [x19, #708]
2bd6740d4:     	ldr	w11, [x19, #1748]
2bd6740d8:     	stp	x8, x11, [sp, #56]
2bd6740dc:     	stp	x9, x10, [sp, #40]
2bd6740e0:     	stp	x23, x22, [sp, #24]
2bd6740e4:     	stp	x24, x0, [sp, #8]
2bd6740e8:     	adrp	x1, #1191936
2bd6740ec:     	add	x1, x1, #3754
2bd6740f0:     	b	0x2bd674114 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x208>
2bd6740f4:     	stp	x10, x11, [sp, #56]
2bd6740f8:     	stp	x8, x9, [sp, #40]
2bd6740fc:     	mov	w9, #3181
2bd674100:     	stp	x23, x9, [sp, #24]
2bd674104:     	mov	w8, #16
2bd674108:     	adrp	x1, #1191936
2bd67410c:     	add	x1, x1, #3754
2bd674110:     	stp	x8, x0, [sp, #8]
2bd674114:     	str	x21, [sp]
2bd674118:     	mov	w0, #3
2bd67411c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674120:     	add	x8, x19, #17, lsl #12
2bd674124:     	add	x27, x8, #3232
2bd674128:     	ldr	x8, [x19, #1704]
2bd67412c:     	tbnz	w8, #10, 0x2bd674140 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x234>
2bd674130:     	ldr	w9, [x19, #1748]
2bd674134:     	cmp	w9, #8
2bd674138:     	b.ne	0x2bd674140 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x234>
2bd67413c:     	strb	wzr, [x19, #2447]
2bd674140:     	ldr	w9, [x19, #708]
2bd674144:     	cmp	w9, #1
2bd674148:     	b.ne	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd67414c:     	ldr	w9, [x19, #1952]
2bd674150:     	cbz	w9, 0x2bd674178 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x26c>
2bd674154:     	ldr	w10, [x27, #1928]
2bd674158:     	cmp	w10, #0
2bd67415c:     	b.gt	0x2bd67418c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x280>
2bd674160:     	cmp	w9, #3
2bd674164:     	b.lt	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd674168:     	ldr	w9, [x19, #1956]
2bd67416c:     	cmp	w9, #3
2bd674170:     	b.ge	0x2bd67418c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x280>
2bd674174:     	b	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd674178:     	ldr	w10, [x19, #1748]
2bd67417c:     	cmp	w10, #20
2bd674180:     	b.eq	0x2bd674154 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x248>
2bd674184:     	cmp	w10, #3
2bd674188:     	b.eq	0x2bd674154 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x248>
2bd67418c:     	ldr	w9, [x19, #40]
2bd674190:     	cmp	w9, #2
2bd674194:     	b.eq	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd674198:     	ldr	w9, [x19, #2540]
2bd67419c:     	cbnz	w9, 0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd6741a0:     	ldrb	w9, [x19, #2447]
2bd6741a4:     	tbnz	w9, #0, 0x2bd6741b0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x2a4>
2bd6741a8:     	mov	w9, #1
2bd6741ac:     	str	w9, [x19, #1748]
2bd6741b0:     	ldr	x9, [x19, #688]
2bd6741b4:     	orr	x9, x9, #0x1000
2bd6741b8:     	str	x9, [x19, #688]
2bd6741bc:     	str	wzr, [x19, #2160]
2bd6741c0:     	ldr	w11, [x19, #2036]
2bd6741c4:     	orr	w9, w11, #0x30
2bd6741c8:     	str	w9, [x19, #2036]
2bd6741cc:     	ldr	w9, [x19, #704]
2bd6741d0:     	and	w9, w9, #0xfffffffd
2bd6741d4:     	str	w9, [x19, #704]
2bd6741d8:     	ldr	w9, [x20, #760]
2bd6741dc:     	cmp	w9, #1
2bd6741e0:     	b.lt	0x2bd6742a0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x394>
2bd6741e4:     	ldr	w9, [x19, #752]
2bd6741e8:     	add	w9, w9, #15
2bd6741ec:     	asr	w9, w9, #4
2bd6741f0:     	ldr	w10, [x19, #748]
2bd6741f4:     	add	w10, w10, #15
2bd6741f8:     	asr	w12, w10, #4
2bd6741fc:     	ldr	w10, [x19, #1728]
2bd674200:     	mul	w10, w10, w9
2bd674204:     	mul	w14, w10, w12
2bd674208:     	add	w13, w12, #31
2bd67420c:     	and	w10, w13, #0xffffffe0
2bd674210:     	and	x15, x8, #0xffffffffffffffef
2bd674214:     	mov	w16, #32768
2bd674218:     	movk	w16, #2812, lsl #16
2bd67421c:     	cmp	w14, w16
2bd674220:     	mov	w14, #16
2bd674224:     	csel	x14, x14, xzr, hi
2bd674228:     	orr	x14, x14, x15
2bd67422c:     	str	x14, [x19, #1704]
2bd674230:     	orr	w11, w11, #0x70
2bd674234:     	str	w11, [x19, #2036]
2bd674238:     	cmp	w10, #128
2bd67423c:     	b.hi	0x2bd674250 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x344>
2bd674240:     	mul	w14, w10, w9
2bd674244:     	mov	w15, #11521
2bd674248:     	cmp	w14, w15
2bd67424c:     	b.lo	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd674250:     	cmp	w9, #68
2bd674254:     	b.hi	0x2bd67426c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x360>
2bd674258:     	cmp	w12, #121
2bd67425c:     	b.hs	0x2bd67426c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x360>
2bd674260:     	lsr	w12, w13, #5
2bd674264:     	mul	w12, w12, w9
2bd674268:     	b	0x2bd674288 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x37c>
2bd67426c:     	add	w12, w12, #1
2bd674270:     	lsr	w12, w12, #1
2bd674274:     	add	w12, w12, #31
2bd674278:     	lsr	w12, w12, #5
2bd67427c:     	add	w13, w9, #1
2bd674280:     	lsr	w13, w13, #1
2bd674284:     	mul	w12, w12, w13
2bd674288:     	cmp	w9, #192
2bd67428c:     	b.hi	0x2bd6742ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a0>
2bd674290:     	cmp	w10, #256
2bd674294:     	b.hi	0x2bd6742ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a0>
2bd674298:     	cmp	w12, #288
2bd67429c:     	b.hi	0x2bd6742ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a0>
2bd6742a0:     	orr	x8, x8, #0x10
2bd6742a4:     	str	x8, [x19, #1704]
2bd6742a8:     	b	0x2bd6742b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x3a8>
2bd6742ac:     	and	w8, w11, #0xffffffbf
2bd6742b0:     	str	w8, [x19, #2036]
2bd6742b4:     	ldr	w0, [x20, #76]
2bd6742b8:     	ldr	w1, [x27, #1568]
2bd6742bc:     	ldr	w2, [x20, #760]
2bd6742c0:     	ldr	w3, [x27, #1920]
2bd6742c4:     	bl	0x2bd63a430 <__Z26AVE_Enc_DecideMaxFrameRateiiii>
2bd6742c8:     	str	w0, [x19, #716]
2bd6742cc:     	ldr	w8, [x20, #968]
2bd6742d0:     	and	w8, w8, #0x30
2bd6742d4:     	ldr	w9, [x19, #2036]
2bd6742d8:     	orr	w8, w9, w8
2bd6742dc:     	ldr	w9, [x20, #972]
2bd6742e0:     	mvn	w9, w9
2bd6742e4:     	orr	w9, w9, #0xffffffcf
2bd6742e8:     	and	w8, w8, w9
2bd6742ec:     	str	w8, [x19, #2036]
2bd6742f0:     	mov	w0, #12
2bd6742f4:     	mov	w1, #7
2bd6742f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6742fc:     	cbz	w0, 0x2bd674388 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x47c>
2bd674300:     	mov	w0, #12
2bd674304:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674308:     	mov	x21, x0
2bd67430c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674310:     	mov	x20, x0
2bd674314:     	mov	w0, #7
2bd674318:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67431c:     	cbz	w21, 0x2bd674360 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x454>
2bd674320:     	adrp	x21, #1191936
2bd674324:     	add	x21, x21, #4072
2bd674328:     	stp	x21, x19, [sp, #24]
2bd67432c:     	mov	w22, #12
2bd674330:     	stp	x22, x0, [sp, #8]
2bd674334:     	str	x20, [sp]
2bd674338:     	adrp	x0, #1171456
2bd67433c:     	add	x0, x0, #2652
2bd674340:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674344:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674348:     	mov	x20, x0
2bd67434c:     	mov	w0, #7
2bd674350:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674354:     	stp	x21, x19, [sp, #24]
2bd674358:     	stp	x22, x0, [sp, #8]
2bd67435c:     	b	0x2bd674374 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x468>
2bd674360:     	adrp	x8, #1191936
2bd674364:     	add	x8, x8, #4072
2bd674368:     	stp	x8, x19, [sp, #24]
2bd67436c:     	mov	w8, #12
2bd674370:     	stp	x8, x0, [sp, #8]
2bd674374:     	str	x20, [sp]
2bd674378:     	adrp	x1, #1171456
2bd67437c:     	add	x1, x1, #2702
2bd674380:     	mov	w0, #3
2bd674384:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674388:     	mov	w21, #37156
2bd67438c:     	mov	w22, #28698
2bd674390:     	mov	w23, #21196
2bd674394:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd674398:     	mov	x20, x0
2bd67439c:     	ldr	w0, [x0, #744]
2bd6743a0:     	bl	0x2bd675d04 <__Z16HEVC_FindProfilei>
2bd6743a4:     	cbz	w0, 0x2bd6743ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x4a0>
2bd6743a8:     	str	w0, [x27, #4]
2bd6743ac:     	ldr	w0, [x20, #748]
2bd6743b0:     	bl	0x2bd675d84 <__Z14HEVC_FindLeveli>
2bd6743b4:     	cbz	w0, 0x2bd6743bc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x4b0>
2bd6743b8:     	str	w0, [x27, #8]
2bd6743bc:     	add	x25, x19, x21
2bd6743c0:     	add	x26, x19, x22
2bd6743c4:     	add	x28, x19, x23
2bd6743c8:     	ldr	w0, [x20, #752]
2bd6743cc:     	bl	0x2bd675d50 <__Z13HEVC_FindTieri>
2bd6743d0:     	cbz	w0, 0x2bd6743d8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x4cc>
2bd6743d4:     	str	w0, [x27]
2bd6743d8:     	ldr	w8, [x27, #4]
2bd6743dc:     	cbz	w8, 0x2bd6744c4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x5b8>
2bd6743e0:     	str	w8, [x19, #2456]
2bd6743e4:     	mov	w0, #30
2bd6743e8:     	mov	w1, #6
2bd6743ec:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6743f0:     	cbz	w0, 0x2bd67447c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x570>
2bd6743f4:     	mov	w0, #30
2bd6743f8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6743fc:     	mov	x21, x0
2bd674400:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674404:     	mov	x20, x0
2bd674408:     	mov	w0, #6
2bd67440c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674410:     	ldr	w8, [x27, #4]
2bd674414:     	ldr	w9, [x19, #14128]
2bd674418:     	cbz	w21, 0x2bd67445c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x550>
2bd67441c:     	stp	x8, x9, [sp, #24]
2bd674420:     	mov	w21, #30
2bd674424:     	stp	x21, x0, [sp, #8]
2bd674428:     	str	x20, [sp]
2bd67442c:     	adrp	x0, #1196032
2bd674430:     	add	x0, x0, #36
2bd674434:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674438:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd67443c:     	mov	x20, x0
2bd674440:     	mov	w0, #6
2bd674444:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674448:     	ldr	w8, [x27, #4]
2bd67444c:     	ldr	w9, [x19, #14128]
2bd674450:     	stp	x8, x9, [sp, #24]
2bd674454:     	stp	x21, x0, [sp, #8]
2bd674458:     	b	0x2bd674468 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x55c>
2bd67445c:     	stp	x8, x9, [sp, #24]
2bd674460:     	mov	w8, #30
2bd674464:     	stp	x8, x0, [sp, #8]
2bd674468:     	str	x20, [sp]
2bd67446c:     	adrp	x1, #1196032
2bd674470:     	add	x1, x1, #91
2bd674474:     	mov	w0, #3
2bd674478:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd67447c:     	ldr	w8, [x27, #4]
2bd674480:     	sub	w8, w8, #1
2bd674484:     	cmp	w8, #9
2bd674488:     	b.hi	0x2bd67456c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x660>
2bd67448c:     	mov	w9, #999
2bd674490:     	lsr	w9, w9, w8
2bd674494:     	tbz	w9, #0, 0x2bd67456c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x660>
2bd674498:     	adrp	x9, #1028096
2bd67449c:     	add	x9, x9, #288
2bd6744a0:     	ldr	x9, [x9, w8, uxtw #3]
2bd6744a4:     	adrp	x10, #1028096
2bd6744a8:     	add	x10, x10, #368
2bd6744ac:     	ldr	w10, [x10, w8, uxtw #2]
2bd6744b0:     	adrp	x11, #1028096
2bd6744b4:     	add	x11, x11, #408
2bd6744b8:     	ldr	x8, [x11, w8, uxtw #3]
2bd6744bc:     	str	w10, [x19, x9]
2bd6744c0:     	str	w10, [x19, x8]
2bd6744c4:     	ldr	w8, [x19, #776]
2bd6744c8:     	cmp	w8, #2
2bd6744cc:     	b.ne	0x2bd6746ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7a0>
2bd6744d0:     	ldr	w8, [x27]
2bd6744d4:     	cbz	w8, 0x2bd674668 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x75c>
2bd6744d8:     	mov	w0, #30
2bd6744dc:     	mov	w1, #6
2bd6744e0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6744e4:     	cbz	w0, 0x2bd674660 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x754>
2bd6744e8:     	mov	w0, #30
2bd6744ec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6744f0:     	mov	x21, x0
2bd6744f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6744f8:     	mov	x20, x0
2bd6744fc:     	mov	w0, #6
2bd674500:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674504:     	ldr	w8, [x27]
2bd674508:     	ldr	w9, [x19, #14124]
2bd67450c:     	cbz	w21, 0x2bd674630 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x724>
2bd674510:     	stp	x8, x9, [sp, #40]
2bd674514:     	mov	w21, #6041
2bd674518:     	adrp	x22, #1191936
2bd67451c:     	add	x22, x22, #4072
2bd674520:     	stp	x22, x21, [sp, #24]
2bd674524:     	str	x0, [sp, #16]
2bd674528:     	mov	w23, #30
2bd67452c:     	adrp	x0, #1286144
2bd674530:     	add	x0, x0, #133
2bd674534:     	stp	x20, x23, [sp]
2bd674538:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd67453c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674540:     	mov	x20, x0
2bd674544:     	mov	w0, #6
2bd674548:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67454c:     	ldr	w8, [x27]
2bd674550:     	ldr	w9, [x19, #14124]
2bd674554:     	stp	x8, x9, [sp, #40]
2bd674558:     	stp	x22, x21, [sp, #24]
2bd67455c:     	stp	x23, x0, [sp, #8]
2bd674560:     	adrp	x1, #1286144
2bd674564:     	add	x1, x1, #189
2bd674568:     	b	0x2bd674654 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x748>
2bd67456c:     	mov	w0, #3
2bd674570:     	mov	w1, #4
2bd674574:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674578:     	cbz	w0, 0x2bd674628 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x71c>
2bd67457c:     	mov	w0, #3
2bd674580:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674584:     	mov	x21, x0
2bd674588:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd67458c:     	mov	x20, x0
2bd674590:     	mov	w0, #4
2bd674594:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674598:     	ldr	w8, [x27, #4]
2bd67459c:     	adrp	x23, #1175552
2bd6745a0:     	add	x23, x23, #1566
2bd6745a4:     	adrp	x22, #1191936
2bd6745a8:     	add	x22, x22, #4072
2bd6745ac:     	cbz	w21, 0x2bd674600 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x6f4>
2bd6745b0:     	stp	x23, x8, [sp, #40]
2bd6745b4:     	mov	w21, #6028
2bd6745b8:     	stp	x22, x21, [sp, #24]
2bd6745bc:     	str	x0, [sp, #16]
2bd6745c0:     	mov	w24, #3
2bd6745c4:     	adrp	x0, #1282048
2bd6745c8:     	add	x0, x0, #4012
2bd6745cc:     	stp	x20, x24, [sp]
2bd6745d0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6745d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6745d8:     	mov	x20, x0
2bd6745dc:     	mov	w0, #4
2bd6745e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6745e4:     	ldr	w8, [x27, #4]
2bd6745e8:     	stp	x23, x8, [sp, #40]
2bd6745ec:     	stp	x22, x21, [sp, #24]
2bd6745f0:     	stp	x24, x0, [sp, #8]
2bd6745f4:     	adrp	x1, #1286144
2bd6745f8:     	add	x1, x1, #25
2bd6745fc:     	b	0x2bd67461c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x710>
2bd674600:     	stp	x23, x8, [sp, #40]
2bd674604:     	mov	w8, #6028
2bd674608:     	stp	x22, x8, [sp, #24]
2bd67460c:     	mov	w8, #3
2bd674610:     	adrp	x1, #1286144
2bd674614:     	add	x1, x1, #25
2bd674618:     	stp	x8, x0, [sp, #8]
2bd67461c:     	str	x20, [sp]
2bd674620:     	mov	w0, #3
2bd674624:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674628:     	mov	w22, #-12902
2bd67462c:     	b	0x2bd674b5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc50>
2bd674630:     	stp	x8, x9, [sp, #40]
2bd674634:     	mov	w9, #6041
2bd674638:     	adrp	x8, #1191936
2bd67463c:     	add	x8, x8, #4072
2bd674640:     	stp	x8, x9, [sp, #24]
2bd674644:     	mov	w8, #30
2bd674648:     	adrp	x1, #1286144
2bd67464c:     	add	x1, x1, #189
2bd674650:     	stp	x8, x0, [sp, #8]
2bd674654:     	str	x20, [sp]
2bd674658:     	mov	w0, #3
2bd67465c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674660:     	ldr	w8, [x27]
2bd674664:     	str	w8, [x19, #14124]
2bd674668:     	ldrsw	x8, [x19, #748]
2bd67466c:     	ldr	w9, [x19, #752]
2bd674670:     	add	w9, w9, #15
2bd674674:     	sbfx	x9, x9, #4, #28
2bd674678:     	ldrsw	x10, [x19, #1728]
2bd67467c:     	lsl	x8, x8, #4
2bd674680:     	add	x8, x8, #240
2bd674684:     	and	x8, x8, #0xffffffffffffff00
2bd674688:     	mul	x8, x8, x10
2bd67468c:     	mul	x8, x8, x9
2bd674690:     	mov	w9, #49152
2bd674694:     	movk	w9, #7593, lsl #16
2bd674698:     	cmp	x8, x9
2bd67469c:     	b.lt	0x2bd6746ac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7a0>
2bd6746a0:     	mov	w8, #2
2bd6746a4:     	str	w8, [x19, #14124]
2bd6746a8:     	str	w8, [x19, #3164]
2bd6746ac:     	ldr	w8, [x19, #1748]
2bd6746b0:     	cmp	w8, #2
2bd6746b4:     	b.eq	0x2bd6746c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7b4>
2bd6746b8:     	cmp	w8, #4
2bd6746bc:     	b.ne	0x2bd6748c4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x9b8>
2bd6746c0:     	ldr	w9, [x19, #2540]
2bd6746c4:     	cmp	w9, #37
2bd6746c8:     	b.eq	0x2bd6746d0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7c4>
2bd6746cc:     	cbnz	w9, 0x2bd6748c8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x9bc>
2bd6746d0:     	str	wzr, [x19, #2540]
2bd6746d4:     	ldr	x9, [x19, #1704]
2bd6746d8:     	and	x9, x9, #0xffffffffffffffef
2bd6746dc:     	str	x9, [x19, #1704]
2bd6746e0:     	mov	w9, #1
2bd6746e4:     	strb	w9, [x19, #2216]
2bd6746e8:     	str	wzr, [x19, #2160]
2bd6746ec:     	ldr	w9, [x19, #2036]
2bd6746f0:     	and	w9, w9, #0xffffffbf
2bd6746f4:     	str	w9, [x19, #2036]
2bd6746f8:     	cmp	w8, #4
2bd6746fc:     	b.eq	0x2bd674708 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7fc>
2bd674700:     	cmp	w8, #2
2bd674704:     	b.ne	0x2bd674af0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbe4>
2bd674708:     	mov	x0, x19
2bd67470c:     	bl	0x2bd675dd0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC>
2bd674710:     	ldr	w8, [x19, #1992]
2bd674714:     	and	w8, w8, #0xfffffffd
2bd674718:     	str	w8, [x19, #1992]
2bd67471c:     	str	wzr, [x19, #2160]
2bd674720:     	ldr	w8, [x19, #2036]
2bd674724:     	and	w8, w8, #0xffffffbf
2bd674728:     	str	w8, [x19, #2036]
2bd67472c:     	mov	w8, #1
2bd674730:     	strb	w8, [x19, #2216]
2bd674734:     	ldr	w8, [x19, #1936]
2bd674738:     	and	w8, w8, #0xfffffeff
2bd67473c:     	str	w8, [x19, #1936]
2bd674740:     	ldr	w8, [x19, #708]
2bd674744:     	ldr	x9, [x19, #1704]
2bd674748:     	and	x9, x9, #0xfffffffffffffffd
2bd67474c:     	cmp	w8, #1
2bd674750:     	mov	w8, #2
2bd674754:     	csel	x8, x8, xzr, eq
2bd674758:     	orr	x8, x9, x8
2bd67475c:     	str	x8, [x19, #1704]
2bd674760:     	ldr	w8, [x19, #2052]
2bd674764:     	cmn	w8, #13
2bd674768:     	b.gt	0x2bd674774 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x868>
2bd67476c:     	mov	w8, #51
2bd674770:     	str	w8, [x19, #2052]
2bd674774:     	ldr	w8, [x19, #1852]
2bd674778:     	cmn	w8, #13
2bd67477c:     	b.gt	0x2bd674788 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x87c>
2bd674780:     	mov	w8, #51
2bd674784:     	str	w8, [x19, #1852]
2bd674788:     	ldr	w8, [x27, #1892]
2bd67478c:     	cmp	w8, #0
2bd674790:     	b.gt	0x2bd6747b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x8a8>
2bd674794:     	ldr	d0, [x27, #1904]
2bd674798:     	fcmp	d0, #0.0
2bd67479c:     	b.hi	0x2bd6747b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x8a8>
2bd6747a0:     	adrp	x8, #1015808
2bd6747a4:     	ldr	d0, [x8, #3656]
2bd6747a8:     	str	d0, [x19, #1960]
2bd6747ac:     	fmov.2d	v0, #-1.00000000
2bd6747b0:     	str	q0, [x19, #1968]
2bd6747b4:     	ldr	w8, [x27, #1720]
2bd6747b8:     	cmp	w8, #0
2bd6747bc:     	b.gt	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6747c0:     	ldrb	w8, [x27, #16]
2bd6747c4:     	cmp	w8, #1
2bd6747c8:     	b.ne	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6747cc:     	ldr	w9, [x19, #1776]
2bd6747d0:     	cmp	w9, #1
2bd6747d4:     	b.lt	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6747d8:     	stp	x28, x25, [sp, #96]
2bd6747dc:     	mov	x28, #0
2bd6747e0:     	add	x20, x19, #1784
2bd6747e4:     	mov	w8, #2147483647
2bd6747e8:     	mov	w25, #30
2bd6747ec:     	fmov	d8, #1.50000000
2bd6747f0:     	adrp	x21, #1196032
2bd6747f4:     	add	x21, x21, #489
2bd6747f8:     	add	x24, x20, x28, lsl #4
2bd6747fc:     	ldp	d0, d1, [x24]
2bd674800:     	fdiv	d0, d0, d1
2bd674804:     	fcvtzu	w10, d0
2bd674808:     	cmp	w8, w10
2bd67480c:     	b.ls	0x2bd67489c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x990>
2bd674810:     	mov	w0, #30
2bd674814:     	mov	w1, #6
2bd674818:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd67481c:     	cbz	w0, 0x2bd674888 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x97c>
2bd674820:     	mov	w0, #30
2bd674824:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674828:     	mov	x23, x0
2bd67482c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674830:     	mov	x22, x0
2bd674834:     	mov	w0, #6
2bd674838:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67483c:     	ldp	d0, d1, [x24]
2bd674840:     	cbz	w23, 0x2bd674870 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x964>
2bd674844:     	stp	d0, d1, [sp, #32]
2bd674848:     	stp	x0, x28, [sp, #16]
2bd67484c:     	stp	x22, x25, [sp]
2bd674850:     	adrp	x0, #1196032
2bd674854:     	add	x0, x0, #413
2bd674858:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd67485c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674860:     	mov	x22, x0
2bd674864:     	mov	w0, #6
2bd674868:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67486c:     	ldp	d0, d1, [x24]
2bd674870:     	stp	d0, d1, [sp, #32]
2bd674874:     	stp	x0, x28, [sp, #16]
2bd674878:     	stp	x22, x25, [sp]
2bd67487c:     	mov	w0, #3
2bd674880:     	mov	x1, x21
2bd674884:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674888:     	ldp	d0, d1, [x24]
2bd67488c:     	fdiv	d0, d0, d8
2bd674890:     	fdiv	d0, d0, d1
2bd674894:     	fcvtzu	w8, d0
2bd674898:     	ldr	w9, [x19, #1776]
2bd67489c:     	add	x28, x28, #1
2bd6748a0:     	cmp	x28, w9, sxtw
2bd6748a4:     	b.lt	0x2bd6747f8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x8ec>
2bd6748a8:     	mov	w9, #2147483647
2bd6748ac:     	cmp	w8, w9
2bd6748b0:     	ldp	x28, x25, [sp, #96]
2bd6748b4:     	b.eq	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6748b8:     	mov	w22, #0
2bd6748bc:     	str	w8, [x19, #1752]
2bd6748c0:     	b	0x2bd674b5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc50>
2bd6748c4:     	ldr	w9, [x19, #2540]
2bd6748c8:     	cmp	w9, #19
2bd6748cc:     	b.gt	0x2bd674968 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xa5c>
2bd6748d0:     	cbz	w9, 0x2bd6746f8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x7ec>
2bd6748d4:     	cmp	w9, #1
2bd6748d8:     	b.ne	0x2bd674af0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbe4>
2bd6748dc:     	mov	w8, #46757
2bd6748e0:     	add	x8, x19, x8
2bd6748e4:     	mov	w9, #65536
2bd6748e8:     	str	w9, [x19, #2036]
2bd6748ec:     	mov	w9, #20
2bd6748f0:     	str	w9, [x19, #1748]
2bd6748f4:     	mov	w9, #1
2bd6748f8:     	strb	w9, [x19, #2447]
2bd6748fc:     	ldr	x10, [x19, #688]
2bd674900:     	and	x10, x10, #0xffffffffffffefff
2bd674904:     	str	x10, [x19, #688]
2bd674908:     	strb	wzr, [x19, #2185]
2bd67490c:     	ldr	w10, [x19, #1936]
2bd674910:     	and	w10, w10, #0xfffffeff
2bd674914:     	str	w10, [x19, #1936]
2bd674918:     	ldr	w10, [x19, #1952]
2bd67491c:     	cmp	w10, #1
2bd674920:     	b.lt	0x2bd67493c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xa30>
2bd674924:     	adrp	x10, #1015808
2bd674928:     	ldr	d0, [x10, #4064]
2bd67492c:     	str	d0, [x19, #1952]
2bd674930:     	str	w9, [x19, #7044]
2bd674934:     	str	w9, [x19, #14640]
2bd674938:     	strb	w9, [x25]
2bd67493c:     	str	wzr, [x19, #2464]
2bd674940:     	strb	w9, [x26, #2141]
2bd674944:     	strb	w9, [x8]
2bd674948:     	ldrb	w8, [x19, #1992]
2bd67494c:     	tbz	w8, #0, 0x2bd674958 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xa4c>
2bd674950:     	mov	w8, #1
2bd674954:     	sturh	w8, [x26, #71]
2bd674958:     	ldrb	w8, [x19, #1720]
2bd67495c:     	tbnz	w8, #7, 0x2bd6752e0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x13d4>
2bd674960:     	mov	w8, #0
2bd674964:     	b	0x2bd675308 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x13fc>
2bd674968:     	cmp	w9, #20
2bd67496c:     	b.eq	0x2bd6750dc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x11d0>
2bd674970:     	cmp	w9, #37
2bd674974:     	b.ne	0x2bd674af0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbe4>
2bd674978:     	ldrb	w8, [x19, #1720]
2bd67497c:     	tbz	w8, #7, 0x2bd67499c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xa90>
2bd674980:     	mov	w8, #1
2bd674984:     	strb	w8, [x28]
2bd674988:     	strb	w8, [x28, #141]
2bd67498c:     	strb	w8, [x28, #143]
2bd674990:     	adrp	x8, #1024000
2bd674994:     	ldr	q0, [x8, #4016]
2bd674998:     	stur	q0, [x28, #152]
2bd67499c:     	mov	w8, #60
2bd6749a0:     	str	w8, [x19, #1728]
2bd6749a4:     	adrp	x8, #1015808
2bd6749a8:     	ldr	d0, [x8, #3688]
2bd6749ac:     	str	d0, [x19, #1960]
2bd6749b0:     	fmov.2d	v0, #-1.00000000
2bd6749b4:     	str	q0, [x19, #1968]
2bd6749b8:     	ldr	x8, [x19, #1704]
2bd6749bc:     	orr	x8, x8, #0x2
2bd6749c0:     	str	x8, [x19, #1704]
2bd6749c4:     	ldr	w8, [x19, #2036]
2bd6749c8:     	and	w8, w8, #0xffffffbf
2bd6749cc:     	str	w8, [x19, #2036]
2bd6749d0:     	ldr	w8, [x19, #1992]
2bd6749d4:     	orr	w8, w8, #0x2
2bd6749d8:     	str	w8, [x19, #1992]
2bd6749dc:     	ldr	w8, [x27, #1720]
2bd6749e0:     	cmp	w8, #0
2bd6749e4:     	b.gt	0x2bd674adc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbd0>
2bd6749e8:     	ldrb	w8, [x27, #16]
2bd6749ec:     	cmp	w8, #1
2bd6749f0:     	b.ne	0x2bd674adc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbd0>
2bd6749f4:     	ldr	w9, [x19, #1776]
2bd6749f8:     	cmp	w9, #1
2bd6749fc:     	b.lt	0x2bd674adc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbd0>
2bd674a00:     	stp	x28, x25, [sp, #96]
2bd674a04:     	mov	x28, #0
2bd674a08:     	add	x20, x19, #1784
2bd674a0c:     	mov	w8, #2147483647
2bd674a10:     	mov	w25, #30
2bd674a14:     	adrp	x21, #1196032
2bd674a18:     	add	x21, x21, #489
2bd674a1c:     	add	x24, x20, x28, lsl #4
2bd674a20:     	ldp	d0, d1, [x24]
2bd674a24:     	fdiv	d0, d0, d1
2bd674a28:     	fcvtzu	w10, d0
2bd674a2c:     	cmp	w8, w10
2bd674a30:     	b.ls	0x2bd674abc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbb0>
2bd674a34:     	mov	w0, #30
2bd674a38:     	mov	w1, #6
2bd674a3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674a40:     	cbz	w0, 0x2bd674aac <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xba0>
2bd674a44:     	mov	w0, #30
2bd674a48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674a4c:     	mov	x23, x0
2bd674a50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674a54:     	mov	x22, x0
2bd674a58:     	mov	w0, #6
2bd674a5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674a60:     	ldp	d0, d1, [x24]
2bd674a64:     	cbz	w23, 0x2bd674a94 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xb88>
2bd674a68:     	stp	d0, d1, [sp, #32]
2bd674a6c:     	stp	x0, x28, [sp, #16]
2bd674a70:     	stp	x22, x25, [sp]
2bd674a74:     	adrp	x0, #1196032
2bd674a78:     	add	x0, x0, #413
2bd674a7c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674a80:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674a84:     	mov	x22, x0
2bd674a88:     	mov	w0, #6
2bd674a8c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674a90:     	ldp	d0, d1, [x24]
2bd674a94:     	stp	d0, d1, [sp, #32]
2bd674a98:     	stp	x0, x28, [sp, #16]
2bd674a9c:     	stp	x22, x25, [sp]
2bd674aa0:     	mov	w0, #3
2bd674aa4:     	mov	x1, x21
2bd674aa8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674aac:     	ldp	d0, d1, [x24]
2bd674ab0:     	fdiv	d0, d0, d1
2bd674ab4:     	fcvtzu	w8, d0
2bd674ab8:     	ldr	w9, [x19, #1776]
2bd674abc:     	add	x28, x28, #1
2bd674ac0:     	cmp	x28, w9, sxtw
2bd674ac4:     	b.lt	0x2bd674a1c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xb10>
2bd674ac8:     	mov	w9, #2147483647
2bd674acc:     	cmp	w8, w9
2bd674ad0:     	ldp	x28, x25, [sp, #96]
2bd674ad4:     	b.eq	0x2bd674adc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xbd0>
2bd674ad8:     	str	w8, [x19, #1752]
2bd674adc:     	mov	w22, #0
2bd674ae0:     	ldr	w8, [x19, #1936]
2bd674ae4:     	and	w8, w8, #0xfffffeff
2bd674ae8:     	str	w8, [x19, #1936]
2bd674aec:     	b	0x2bd674b5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc50>
2bd674af0:     	ldr	w8, [x19, #88]
2bd674af4:     	cmp	w8, #28
2bd674af8:     	b.hi	0x2bd674b50 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc44>
2bd674afc:     	mov	w9, #1
2bd674b00:     	lsl	w8, w9, w8
2bd674b04:     	mov	w9, #58880
2bd674b08:     	movk	w9, #4924, lsl #16
2bd674b0c:     	tst	w8, w9
2bd674b10:     	b.eq	0x2bd674b50 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc44>
2bd674b14:     	ldr	x8, [x19, #696]
2bd674b18:     	and	x8, x8, #0xfffffffffffffffd
2bd674b1c:     	str	x8, [x19, #696]
2bd674b20:     	ldr	x9, [x19, #1704]
2bd674b24:     	orr	x8, x9, #0x10
2bd674b28:     	str	x8, [x19, #1704]
2bd674b2c:     	ldr	w8, [x19, #1992]
2bd674b30:     	tbnz	w8, #0, 0x2bd674b50 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc44>
2bd674b34:     	tbnz	w9, #10, 0x2bd674b50 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc44>
2bd674b38:     	mov	w9, #1
2bd674b3c:     	str	w9, [x19, #2180]
2bd674b40:     	orr	w8, w8, #0x1
2bd674b44:     	str	w8, [x19, #1992]
2bd674b48:     	sturh	w9, [x26, #71]
2bd674b4c:     	strb	w9, [x25]
2bd674b50:     	mov	x0, x19
2bd674b54:     	bl	0x2bd675dd0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC>
2bd674b58:     	mov	w22, #0
2bd674b5c:     	mov	w0, #12
2bd674b60:     	mov	w1, #7
2bd674b64:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674b68:     	cbz	w0, 0x2bd674bfc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xcf0>
2bd674b6c:     	mov	w0, #12
2bd674b70:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674b74:     	mov	x21, x0
2bd674b78:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674b7c:     	mov	x20, x0
2bd674b80:     	mov	w0, #7
2bd674b84:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674b88:     	cbz	w21, 0x2bd674bd0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xcc4>
2bd674b8c:     	stp	x19, x22, [sp, #32]
2bd674b90:     	adrp	x21, #1191936
2bd674b94:     	add	x21, x21, #4072
2bd674b98:     	stp	x0, x21, [sp, #16]
2bd674b9c:     	mov	w23, #12
2bd674ba0:     	stp	x20, x23, [sp]
2bd674ba4:     	adrp	x0, #1171456
2bd674ba8:     	add	x0, x0, #2949
2bd674bac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674bb0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674bb4:     	mov	x20, x0
2bd674bb8:     	mov	w0, #7
2bd674bbc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674bc0:     	stp	x19, x22, [sp, #32]
2bd674bc4:     	stp	x0, x21, [sp, #16]
2bd674bc8:     	str	x23, [sp, #8]
2bd674bcc:     	b	0x2bd674be8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xcdc>
2bd674bd0:     	stp	x19, x22, [sp, #32]
2bd674bd4:     	adrp	x8, #1191936
2bd674bd8:     	add	x8, x8, #4072
2bd674bdc:     	stp	x0, x8, [sp, #16]
2bd674be0:     	mov	w8, #12
2bd674be4:     	str	x8, [sp, #8]
2bd674be8:     	str	x20, [sp]
2bd674bec:     	adrp	x1, #1171456
2bd674bf0:     	add	x1, x1, #2980
2bd674bf4:     	mov	w0, #3
2bd674bf8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674bfc:     	mov	w0, #209
2bd674c00:     	mov	w1, #6
2bd674c04:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674c08:     	cbz	w0, 0x2bd674c94 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xd88>
2bd674c0c:     	mov	w0, #209
2bd674c10:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674c14:     	mov	x21, x0
2bd674c18:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674c1c:     	mov	x20, x0
2bd674c20:     	mov	w0, #6
2bd674c24:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674c28:     	cbz	w21, 0x2bd674c6c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xd60>
2bd674c2c:     	adrp	x21, #1286144
2bd674c30:     	add	x21, x21, #290
2bd674c34:     	stp	x21, x19, [sp, #24]
2bd674c38:     	mov	w22, #209
2bd674c3c:     	stp	x22, x0, [sp, #8]
2bd674c40:     	str	x20, [sp]
2bd674c44:     	adrp	x0, #1171456
2bd674c48:     	add	x0, x0, #2652
2bd674c4c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674c50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674c54:     	mov	x20, x0
2bd674c58:     	mov	w0, #6
2bd674c5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674c60:     	stp	x21, x19, [sp, #24]
2bd674c64:     	stp	x22, x0, [sp, #8]
2bd674c68:     	b	0x2bd674c80 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xd74>
2bd674c6c:     	adrp	x8, #1286144
2bd674c70:     	add	x8, x8, #290
2bd674c74:     	stp	x8, x19, [sp, #24]
2bd674c78:     	mov	w8, #209
2bd674c7c:     	stp	x8, x0, [sp, #8]
2bd674c80:     	str	x20, [sp]
2bd674c84:     	adrp	x1, #1171456
2bd674c88:     	add	x1, x1, #2702
2bd674c8c:     	mov	w0, #3
2bd674c90:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674c94:     	mov	w0, #209
2bd674c98:     	mov	w1, #7
2bd674c9c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674ca0:     	cbz	w0, 0x2bd674d6c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xe60>
2bd674ca4:     	mov	w0, #209
2bd674ca8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674cac:     	mov	x21, x0
2bd674cb0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674cb4:     	mov	x20, x0
2bd674cb8:     	mov	w0, #7
2bd674cbc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674cc0:     	ldr	w8, [x19, #14128]
2bd674cc4:     	ldr	w9, [x19, #14180]
2bd674cc8:     	ldp	w10, w11, [x27, #4]
2bd674ccc:     	cbz	w21, 0x2bd674d38 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xe2c>
2bd674cd0:     	stp	x10, x11, [sp, #56]
2bd674cd4:     	stp	x8, x9, [sp, #40]
2bd674cd8:     	mov	w21, #3310
2bd674cdc:     	adrp	x22, #1286144
2bd674ce0:     	add	x22, x22, #290
2bd674ce4:     	stp	x22, x21, [sp, #24]
2bd674ce8:     	str	x0, [sp, #16]
2bd674cec:     	mov	w23, #209
2bd674cf0:     	adrp	x0, #1196032
2bd674cf4:     	add	x0, x0, #2181
2bd674cf8:     	stp	x20, x23, [sp]
2bd674cfc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674d00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674d04:     	mov	x20, x0
2bd674d08:     	mov	w0, #7
2bd674d0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674d10:     	ldr	w8, [x19, #14128]
2bd674d14:     	ldr	w9, [x19, #14180]
2bd674d18:     	ldp	w10, w11, [x27, #4]
2bd674d1c:     	stp	x10, x11, [sp, #56]
2bd674d20:     	stp	x8, x9, [sp, #40]
2bd674d24:     	stp	x22, x21, [sp, #24]
2bd674d28:     	stp	x23, x0, [sp, #8]
2bd674d2c:     	adrp	x1, #1196032
2bd674d30:     	add	x1, x1, #2266
2bd674d34:     	b	0x2bd674d60 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xe54>
2bd674d38:     	stp	x10, x11, [sp, #56]
2bd674d3c:     	stp	x8, x9, [sp, #40]
2bd674d40:     	mov	w9, #3310
2bd674d44:     	adrp	x8, #1286144
2bd674d48:     	add	x8, x8, #290
2bd674d4c:     	stp	x8, x9, [sp, #24]
2bd674d50:     	mov	w8, #209
2bd674d54:     	adrp	x1, #1196032
2bd674d58:     	add	x1, x1, #2266
2bd674d5c:     	stp	x8, x0, [sp, #8]
2bd674d60:     	str	x20, [sp]
2bd674d64:     	mov	w0, #3
2bd674d68:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674d6c:     	mov	w0, #209
2bd674d70:     	mov	w1, #7
2bd674d74:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674d78:     	cbz	w0, 0x2bd674e68 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf5c>
2bd674d7c:     	mov	w0, #209
2bd674d80:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674d84:     	mov	x21, x0
2bd674d88:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674d8c:     	mov	x20, x0
2bd674d90:     	mov	w0, #7
2bd674d94:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674d98:     	ldr	w8, [x19, #748]
2bd674d9c:     	ldr	w9, [x19, #752]
2bd674da0:     	ldr	w10, [x19, #1752]
2bd674da4:     	ldr	w11, [x19, #1748]
2bd674da8:     	ldr	w12, [x19, #1728]
2bd674dac:     	ldr	w13, [x19, #2540]
2bd674db0:     	cbz	w21, 0x2bd674e30 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf24>
2bd674db4:     	stp	x12, x13, [sp, #72]
2bd674db8:     	stp	x10, x11, [sp, #56]
2bd674dbc:     	stp	x8, x9, [sp, #40]
2bd674dc0:     	mov	w21, #3314
2bd674dc4:     	adrp	x22, #1286144
2bd674dc8:     	add	x22, x22, #290
2bd674dcc:     	stp	x22, x21, [sp, #24]
2bd674dd0:     	str	x0, [sp, #16]
2bd674dd4:     	mov	w23, #209
2bd674dd8:     	adrp	x0, #1286144
2bd674ddc:     	add	x0, x0, #311
2bd674de0:     	stp	x20, x23, [sp]
2bd674de4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674de8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674dec:     	mov	x20, x0
2bd674df0:     	mov	w0, #7
2bd674df4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674df8:     	ldr	w8, [x19, #748]
2bd674dfc:     	ldr	w9, [x19, #752]
2bd674e00:     	ldr	w10, [x19, #1752]
2bd674e04:     	ldr	w11, [x19, #1748]
2bd674e08:     	ldr	w12, [x19, #1728]
2bd674e0c:     	ldr	w13, [x19, #2540]
2bd674e10:     	stp	x12, x13, [sp, #72]
2bd674e14:     	stp	x10, x11, [sp, #56]
2bd674e18:     	stp	x8, x9, [sp, #40]
2bd674e1c:     	stp	x22, x21, [sp, #24]
2bd674e20:     	stp	x23, x0, [sp, #8]
2bd674e24:     	adrp	x1, #1286144
2bd674e28:     	add	x1, x1, #399
2bd674e2c:     	b	0x2bd674e5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf50>
2bd674e30:     	stp	x12, x13, [sp, #72]
2bd674e34:     	stp	x10, x11, [sp, #56]
2bd674e38:     	stp	x8, x9, [sp, #40]
2bd674e3c:     	mov	w9, #3314
2bd674e40:     	adrp	x8, #1286144
2bd674e44:     	add	x8, x8, #290
2bd674e48:     	stp	x8, x9, [sp, #24]
2bd674e4c:     	mov	w8, #209
2bd674e50:     	adrp	x1, #1286144
2bd674e54:     	add	x1, x1, #399
2bd674e58:     	stp	x8, x0, [sp, #8]
2bd674e5c:     	str	x20, [sp]
2bd674e60:     	mov	w0, #3
2bd674e64:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd674e68:     	ldr	w8, [x19, #1748]
2bd674e6c:     	cmp	w8, #1
2bd674e70:     	b.lt	0x2bd674e90 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf84>
2bd674e74:     	mov	w5, #0
2bd674e78:     	cmp	w8, #3
2bd674e7c:     	b.eq	0x2bd674e94 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf88>
2bd674e80:     	cmp	w8, #8
2bd674e84:     	b.eq	0x2bd674e94 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf88>
2bd674e88:     	ldr	w5, [x19, #1752]
2bd674e8c:     	b	0x2bd674e94 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xf88>
2bd674e90:     	mov	w5, #0
2bd674e94:     	ldr	w0, [x19, #14128]
2bd674e98:     	ldr	w1, [x19, #14124]
2bd674e9c:     	ldr	w2, [x19, #748]
2bd674ea0:     	ldr	w3, [x19, #752]
2bd674ea4:     	ldr	w4, [x19, #1728]
2bd674ea8:     	bl	0x2bd676080 <__Z14HEVC_FindLevel15_E_HEVC_Profile12_E_HEVC_Tieriiii>
2bd674eac:     	cbz	w0, 0x2bd674f78 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x106c>
2bd674eb0:     	mov	x21, x0
2bd674eb4:     	ldr	w8, [x19, #14180]
2bd674eb8:     	cmp	w8, w0
2bd674ebc:     	csel	w8, w8, w0, gt
2bd674ec0:     	str	w8, [x19, #14180]
2bd674ec4:     	str	w8, [x19, #3220]
2bd674ec8:     	ldr	w9, [x27, #8]
2bd674ecc:     	cbz	w9, 0x2bd675000 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x10f4>
2bd674ed0:     	cmp	w9, w8
2bd674ed4:     	b.ge	0x2bd674ff8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x10ec>
2bd674ed8:     	ldr	w10, [x19, #1728]
2bd674edc:     	cmp	w10, #1
2bd674ee0:     	b.lt	0x2bd674ff8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x10ec>
2bd674ee4:     	mov	w0, #209
2bd674ee8:     	mov	w1, #5
2bd674eec:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674ef0:     	cbz	w0, 0x2bd67539c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1490>
2bd674ef4:     	mov	w0, #209
2bd674ef8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674efc:     	mov	x22, x0
2bd674f00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674f04:     	mov	x20, x0
2bd674f08:     	mov	w0, #5
2bd674f0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674f10:     	ldr	w8, [x27, #8]
2bd674f14:     	ldr	w9, [x19, #14180]
2bd674f18:     	cbz	w22, 0x2bd67536c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1460>
2bd674f1c:     	stp	x8, x9, [sp, #40]
2bd674f20:     	mov	w22, #3345
2bd674f24:     	adrp	x23, #1286144
2bd674f28:     	add	x23, x23, #290
2bd674f2c:     	stp	x23, x22, [sp, #24]
2bd674f30:     	str	x0, [sp, #16]
2bd674f34:     	mov	w24, #209
2bd674f38:     	adrp	x0, #1286144
2bd674f3c:     	add	x0, x0, #515
2bd674f40:     	stp	x20, x24, [sp]
2bd674f44:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674f48:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674f4c:     	mov	x20, x0
2bd674f50:     	mov	w0, #5
2bd674f54:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674f58:     	ldr	w8, [x27, #8]
2bd674f5c:     	ldr	w9, [x19, #14180]
2bd674f60:     	stp	x8, x9, [sp, #40]
2bd674f64:     	stp	x23, x22, [sp, #24]
2bd674f68:     	stp	x24, x0, [sp, #8]
2bd674f6c:     	adrp	x1, #1286144
2bd674f70:     	add	x1, x1, #599
2bd674f74:     	b	0x2bd675390 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1484>
2bd674f78:     	mov	w0, #209
2bd674f7c:     	mov	w1, #4
2bd674f80:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd674f84:     	cbz	w0, 0x2bd6750d4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x11c8>
2bd674f88:     	mov	w0, #209
2bd674f8c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd674f90:     	mov	x21, x0
2bd674f94:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674f98:     	mov	x20, x0
2bd674f9c:     	mov	w0, #4
2bd674fa0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674fa4:     	cbz	w21, 0x2bd67509c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1190>
2bd674fa8:     	adrp	x21, #1286144
2bd674fac:     	add	x21, x21, #486
2bd674fb0:     	mov	w22, #3330
2bd674fb4:     	stp	x22, x21, [sp, #32]
2bd674fb8:     	adrp	x23, #1286144
2bd674fbc:     	add	x23, x23, #290
2bd674fc0:     	stp	x0, x23, [sp, #16]
2bd674fc4:     	mov	w24, #209
2bd674fc8:     	stp	x20, x24, [sp]
2bd674fcc:     	adrp	x0, #1196032
2bd674fd0:     	add	x0, x0, #2513
2bd674fd4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd674fd8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd674fdc:     	mov	x20, x0
2bd674fe0:     	mov	w0, #4
2bd674fe4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd674fe8:     	stp	x22, x21, [sp, #32]
2bd674fec:     	stp	x0, x23, [sp, #16]
2bd674ff0:     	str	x24, [sp, #8]
2bd674ff4:     	b	0x2bd6750c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x11b4>
2bd674ff8:     	cmp	w8, w9
2bd674ffc:     	b.ne	0x2bd675008 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x10fc>
2bd675000:     	mov	w20, #0
2bd675004:     	b	0x2bd6753a0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1494>
2bd675008:     	mov	w0, #209
2bd67500c:     	mov	w1, #6
2bd675010:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd675014:     	cbz	w0, 0x2bd675358 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x144c>
2bd675018:     	mov	w0, #209
2bd67501c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675020:     	mov	x22, x0
2bd675024:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675028:     	mov	x20, x0
2bd67502c:     	mov	w0, #6
2bd675030:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675034:     	ldr	w8, [x27, #8]
2bd675038:     	ldr	w9, [x19, #14180]
2bd67503c:     	adrp	x23, #1282048
2bd675040:     	add	x23, x23, #290
2bd675044:     	cbz	w22, 0x2bd675330 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1424>
2bd675048:     	stp	x8, x9, [sp, #40]
2bd67504c:     	mov	w22, #3353
2bd675050:     	stp	x23, x22, [sp, #24]
2bd675054:     	str	x0, [sp, #16]
2bd675058:     	mov	w24, #209
2bd67505c:     	adrp	x0, #1282048
2bd675060:     	add	x0, x0, #682
2bd675064:     	stp	x20, x24, [sp]
2bd675068:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd67506c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675070:     	mov	x20, x0
2bd675074:     	mov	w0, #6
2bd675078:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67507c:     	ldr	w8, [x27, #8]
2bd675080:     	ldr	w9, [x19, #14180]
2bd675084:     	stp	x8, x9, [sp, #40]
2bd675088:     	stp	x23, x22, [sp, #24]
2bd67508c:     	stp	x24, x0, [sp, #8]
2bd675090:     	adrp	x1, #1282048
2bd675094:     	add	x1, x1, #800
2bd675098:     	b	0x2bd67534c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1440>
2bd67509c:     	adrp	x8, #1282048
2bd6750a0:     	add	x8, x8, #486
2bd6750a4:     	mov	w9, #3330
2bd6750a8:     	stp	x9, x8, [sp, #32]
2bd6750ac:     	adrp	x8, #1282048
2bd6750b0:     	add	x8, x8, #290
2bd6750b4:     	stp	x0, x8, [sp, #16]
2bd6750b8:     	mov	w8, #209
2bd6750bc:     	str	x8, [sp, #8]
2bd6750c0:     	str	x20, [sp]
2bd6750c4:     	adrp	x1, #1191936
2bd6750c8:     	add	x1, x1, #2583
2bd6750cc:     	mov	w0, #3
2bd6750d0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6750d4:     	mov	w20, #-1001
2bd6750d8:     	b	0x2bd675498 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x158c>
2bd6750dc:     	mov	x0, x19
2bd6750e0:     	bl	0x2bd675dd0 <__ZL41AVE_NewDefaultsBasedOnProfileUsageDefaultP19_S_AVE_Session_HEVC>
2bd6750e4:     	ldrb	w8, [x19, #1720]
2bd6750e8:     	tbz	w8, #7, 0x2bd675108 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x11fc>
2bd6750ec:     	mov	w8, #1
2bd6750f0:     	strb	w8, [x28]
2bd6750f4:     	strb	w8, [x28, #141]
2bd6750f8:     	strb	w8, [x28, #143]
2bd6750fc:     	adrp	x8, #1019904
2bd675100:     	ldr	q0, [x8, #4016]
2bd675104:     	stur	q0, [x28, #152]
2bd675108:     	ldr	w8, [x19, #1992]
2bd67510c:     	and	w8, w8, #0xfffffffd
2bd675110:     	str	w8, [x19, #1992]
2bd675114:     	str	wzr, [x19, #2160]
2bd675118:     	ldr	w8, [x19, #2036]
2bd67511c:     	and	w8, w8, #0xffffffbf
2bd675120:     	str	w8, [x19, #2036]
2bd675124:     	mov	w8, #1
2bd675128:     	strb	w8, [x19, #2216]
2bd67512c:     	ldr	w8, [x19, #1936]
2bd675130:     	and	w8, w8, #0xfffffeff
2bd675134:     	str	w8, [x19, #1936]
2bd675138:     	ldr	w8, [x19, #708]
2bd67513c:     	ldr	x9, [x19, #1704]
2bd675140:     	and	x9, x9, #0xfffffffffffffffd
2bd675144:     	cmp	w8, #1
2bd675148:     	mov	w8, #2
2bd67514c:     	csel	x8, x8, xzr, eq
2bd675150:     	orr	x8, x9, x8
2bd675154:     	str	x8, [x19, #1704]
2bd675158:     	ldr	w8, [x19, #2052]
2bd67515c:     	cmn	w8, #13
2bd675160:     	b.gt	0x2bd67516c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1260>
2bd675164:     	mov	w8, #51
2bd675168:     	str	w8, [x19, #2052]
2bd67516c:     	ldr	w8, [x19, #1852]
2bd675170:     	cmn	w8, #13
2bd675174:     	b.gt	0x2bd675180 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1274>
2bd675178:     	mov	w8, #51
2bd67517c:     	str	w8, [x19, #1852]
2bd675180:     	ldr	w8, [x27, #1892]
2bd675184:     	cmp	w8, #0
2bd675188:     	b.gt	0x2bd6751c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x12b4>
2bd67518c:     	ldr	d0, [x27, #1904]
2bd675190:     	fcmp	d0, #0.0
2bd675194:     	b.hi	0x2bd6751c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x12b4>
2bd675198:     	ldr	w8, [x27, #1896]
2bd67519c:     	tbz	w8, #31, 0x2bd6751c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x12b4>
2bd6751a0:     	ldr	d0, [x27, #1912]
2bd6751a4:     	fcmp	d0, #0.0
2bd6751a8:     	b.hi	0x2bd6751c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x12b4>
2bd6751ac:     	adrp	x8, #1011712
2bd6751b0:     	ldr	d0, [x8, #3688]
2bd6751b4:     	str	d0, [x19, #1960]
2bd6751b8:     	fmov.2d	v0, #-1.00000000
2bd6751bc:     	str	q0, [x19, #1968]
2bd6751c0:     	ldr	w8, [x27, #1720]
2bd6751c4:     	cmp	w8, #0
2bd6751c8:     	b.gt	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6751cc:     	ldrb	w8, [x27, #16]
2bd6751d0:     	cmp	w8, #1
2bd6751d4:     	b.ne	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6751d8:     	ldr	w9, [x19, #1776]
2bd6751dc:     	cmp	w9, #1
2bd6751e0:     	b.lt	0x2bd674b58 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc4c>
2bd6751e4:     	str	x25, [sp, #104]
2bd6751e8:     	mov	x24, x28
2bd6751ec:     	mov	x28, #0
2bd6751f0:     	add	x20, x19, #1784
2bd6751f4:     	mov	w8, #2147483647
2bd6751f8:     	fmov	d8, #8.00000000
2bd6751fc:     	mov	w21, #30
2bd675200:     	fmov	d9, #1.50000000
2bd675204:     	add	x25, x20, x28, lsl #4
2bd675208:     	ldp	d0, d1, [x25]
2bd67520c:     	fmul	d0, d0, d8
2bd675210:     	fdiv	d0, d0, d1
2bd675214:     	fcvtzu	w10, d0
2bd675218:     	cmp	w8, w10
2bd67521c:     	b.ls	0x2bd6752b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x13a8>
2bd675220:     	mov	w0, #30
2bd675224:     	mov	w1, #6
2bd675228:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd67522c:     	cbz	w0, 0x2bd67529c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1390>
2bd675230:     	mov	w0, #30
2bd675234:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675238:     	mov	x23, x0
2bd67523c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675240:     	mov	x22, x0
2bd675244:     	mov	w0, #6
2bd675248:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67524c:     	ldp	d0, d1, [x25]
2bd675250:     	cbz	w23, 0x2bd675280 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1374>
2bd675254:     	stp	d0, d1, [sp, #32]
2bd675258:     	stp	x0, x28, [sp, #16]
2bd67525c:     	stp	x22, x21, [sp]
2bd675260:     	adrp	x0, #1191936
2bd675264:     	add	x0, x0, #413
2bd675268:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd67526c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675270:     	mov	x22, x0
2bd675274:     	mov	w0, #6
2bd675278:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67527c:     	ldp	d0, d1, [x25]
2bd675280:     	stp	d0, d1, [sp, #32]
2bd675284:     	stp	x0, x28, [sp, #16]
2bd675288:     	stp	x22, x21, [sp]
2bd67528c:     	mov	w0, #3
2bd675290:     	adrp	x1, #1191936
2bd675294:     	add	x1, x1, #489
2bd675298:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd67529c:     	ldp	d0, d1, [x25]
2bd6752a0:     	fmul	d0, d0, d8
2bd6752a4:     	fdiv	d0, d0, d9
2bd6752a8:     	fdiv	d0, d0, d1
2bd6752ac:     	fcvtzu	w8, d0
2bd6752b0:     	ldr	w9, [x19, #1776]
2bd6752b4:     	add	x28, x28, #1
2bd6752b8:     	cmp	x28, w9, sxtw
2bd6752bc:     	b.lt	0x2bd675204 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x12f8>
2bd6752c0:     	mov	w9, #2147483647
2bd6752c4:     	cmp	w8, w9
2bd6752c8:     	mov	x28, x24
2bd6752cc:     	mov	w22, #0
2bd6752d0:     	b.eq	0x2bd6752d8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x13cc>
2bd6752d4:     	str	w8, [x19, #1752]
2bd6752d8:     	ldr	x25, [sp, #104]
2bd6752dc:     	b	0x2bd674b5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc50>
2bd6752e0:     	mov	w8, #1
2bd6752e4:     	strb	w8, [x28]
2bd6752e8:     	mov	w9, #257
2bd6752ec:     	strh	w9, [x28, #142]
2bd6752f0:     	strb	w8, [x28, #144]
2bd6752f4:     	adrp	x9, #1019904
2bd6752f8:     	ldr	q0, [x9, #4032]
2bd6752fc:     	str	q0, [x19, #21344]
2bd675300:     	mov	w9, #15
2bd675304:     	str	w9, [x28, #164]
2bd675308:     	mov	w22, #0
2bd67530c:     	strb	w8, [x28, #141]
2bd675310:     	ldr	x8, [x19, #1712]
2bd675314:     	mov	x9, #-843
2bd675318:     	movk	x9, #64576, lsl #32
2bd67531c:     	and	x8, x8, x9
2bd675320:     	str	x8, [x19, #1712]
2bd675324:     	mov	w8, #1
2bd675328:     	strb	w8, [x26]
2bd67532c:     	b	0x2bd674b5c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0xc50>
2bd675330:     	stp	x8, x9, [sp, #40]
2bd675334:     	mov	w9, #3353
2bd675338:     	stp	x23, x9, [sp, #24]
2bd67533c:     	mov	w8, #209
2bd675340:     	adrp	x1, #1282048
2bd675344:     	add	x1, x1, #800
2bd675348:     	stp	x8, x0, [sp, #8]
2bd67534c:     	str	x20, [sp]
2bd675350:     	mov	w0, #3
2bd675354:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd675358:     	mov	w20, #0
2bd67535c:     	ldr	w8, [x27, #8]
2bd675360:     	str	w8, [x19, #14180]
2bd675364:     	str	w8, [x19, #3220]
2bd675368:     	b	0x2bd6753a4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1498>
2bd67536c:     	stp	x8, x9, [sp, #40]
2bd675370:     	mov	w9, #3345
2bd675374:     	adrp	x8, #1282048
2bd675378:     	add	x8, x8, #290
2bd67537c:     	stp	x8, x9, [sp, #24]
2bd675380:     	mov	w8, #209
2bd675384:     	adrp	x1, #1282048
2bd675388:     	add	x1, x1, #599
2bd67538c:     	stp	x8, x0, [sp, #8]
2bd675390:     	str	x20, [sp]
2bd675394:     	mov	w0, #3
2bd675398:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd67539c:     	mov	w20, #-1001
2bd6753a0:     	ldr	w8, [x19, #14180]
2bd6753a4:     	cmp	w8, #18
2bd6753a8:     	b.ne	0x2bd6753d4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x14c8>
2bd6753ac:     	mov	w8, #2
2bd6753b0:     	str	w8, [x19, #3164]
2bd6753b4:     	str	w8, [x19, #14124]
2bd6753b8:     	mov	w8, #14220
2bd6753bc:     	add	x8, x19, x8
2bd6753c0:     	mov	w9, #16843009
2bd6753c4:     	str	w9, [x19, #3260]
2bd6753c8:     	strh	w9, [x19, #3264]
2bd6753cc:     	str	w9, [x19, #14220]
2bd6753d0:     	strh	w9, [x8, #4]
2bd6753d4:     	mov	w0, #209
2bd6753d8:     	mov	w1, #7
2bd6753dc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6753e0:     	cbz	w0, 0x2bd675498 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x158c>
2bd6753e4:     	mov	w0, #209
2bd6753e8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6753ec:     	mov	x23, x0
2bd6753f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6753f4:     	mov	x22, x0
2bd6753f8:     	mov	w0, #7
2bd6753fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675400:     	ldr	w8, [x19, #14180]
2bd675404:     	cbz	w23, 0x2bd675468 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x155c>
2bd675408:     	stp	x8, x21, [sp, #40]
2bd67540c:     	mov	w23, #3374
2bd675410:     	adrp	x24, #1282048
2bd675414:     	add	x24, x24, #290
2bd675418:     	stp	x24, x23, [sp, #24]
2bd67541c:     	str	x0, [sp, #16]
2bd675420:     	mov	x27, x25
2bd675424:     	mov	w25, #209
2bd675428:     	adrp	x0, #1191936
2bd67542c:     	add	x0, x0, #3042
2bd675430:     	stp	x22, x25, [sp]
2bd675434:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd675438:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd67543c:     	mov	x22, x0
2bd675440:     	mov	w0, #7
2bd675444:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675448:     	ldr	w8, [x19, #14180]
2bd67544c:     	stp	x8, x21, [sp, #40]
2bd675450:     	stp	x24, x23, [sp, #24]
2bd675454:     	stp	x25, x0, [sp, #8]
2bd675458:     	adrp	x1, #1191936
2bd67545c:     	add	x1, x1, #3092
2bd675460:     	mov	x25, x27
2bd675464:     	b	0x2bd67548c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1580>
2bd675468:     	stp	x8, x21, [sp, #40]
2bd67546c:     	mov	w9, #3374
2bd675470:     	adrp	x8, #1282048
2bd675474:     	add	x8, x8, #290
2bd675478:     	stp	x8, x9, [sp, #24]
2bd67547c:     	mov	w8, #209
2bd675480:     	adrp	x1, #1191936
2bd675484:     	add	x1, x1, #3092
2bd675488:     	stp	x8, x0, [sp, #8]
2bd67548c:     	str	x22, [sp]
2bd675490:     	mov	w0, #3
2bd675494:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd675498:     	mov	w0, #209
2bd67549c:     	mov	w1, #6
2bd6754a0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6754a4:     	cbz	w0, 0x2bd67553c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1630>
2bd6754a8:     	mov	w0, #209
2bd6754ac:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6754b0:     	mov	x22, x0
2bd6754b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6754b8:     	mov	x21, x0
2bd6754bc:     	mov	w0, #6
2bd6754c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6754c4:     	cbz	w22, 0x2bd67550c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1600>
2bd6754c8:     	stp	x19, x20, [sp, #32]
2bd6754cc:     	adrp	x22, #1282048
2bd6754d0:     	add	x22, x22, #290
2bd6754d4:     	stp	x0, x22, [sp, #16]
2bd6754d8:     	mov	w23, #209
2bd6754dc:     	stp	x21, x23, [sp]
2bd6754e0:     	adrp	x0, #1167360
2bd6754e4:     	add	x0, x0, #2949
2bd6754e8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6754ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6754f0:     	mov	x21, x0
2bd6754f4:     	mov	w0, #6
2bd6754f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6754fc:     	stp	x19, x20, [sp, #32]
2bd675500:     	stp	x0, x22, [sp, #16]
2bd675504:     	str	x23, [sp, #8]
2bd675508:     	b	0x2bd675528 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x161c>
2bd67550c:     	mov	x8, x20
2bd675510:     	stp	x19, x8, [sp, #32]
2bd675514:     	adrp	x8, #1282048
2bd675518:     	add	x8, x8, #290
2bd67551c:     	stp	x0, x8, [sp, #16]
2bd675520:     	mov	w8, #209
2bd675524:     	str	x8, [sp, #8]
2bd675528:     	str	x21, [sp]
2bd67552c:     	adrp	x1, #1167360
2bd675530:     	add	x1, x1, #2980
2bd675534:     	mov	w0, #3
2bd675538:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd67553c:     	cbz	w20, 0x2bd6755c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x16b4>
2bd675540:     	mov	w0, #3
2bd675544:     	mov	w1, #4
2bd675548:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd67554c:     	cbz	w0, 0x2bd675cdc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1dd0>
2bd675550:     	mov	w0, #3
2bd675554:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675558:     	mov	x21, x0
2bd67555c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675560:     	mov	x19, x0
2bd675564:     	mov	w0, #4
2bd675568:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd67556c:     	cbz	w21, 0x2bd675694 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1788>
2bd675570:     	adrp	x21, #1167360
2bd675574:     	add	x21, x21, #3586
2bd675578:     	mov	w22, #7480
2bd67557c:     	stp	x22, x21, [sp, #32]
2bd675580:     	adrp	x23, #1187840
2bd675584:     	add	x23, x23, #3477
2bd675588:     	stp	x0, x23, [sp, #16]
2bd67558c:     	mov	w24, #3
2bd675590:     	stp	x19, x24, [sp]
2bd675594:     	adrp	x0, #1277952
2bd675598:     	add	x0, x0, #3776
2bd67559c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6755a0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6755a4:     	mov	x19, x0
2bd6755a8:     	mov	w0, #4
2bd6755ac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6755b0:     	stp	x22, x21, [sp, #32]
2bd6755b4:     	stp	x0, x23, [sp, #16]
2bd6755b8:     	str	x24, [sp, #8]
2bd6755bc:     	b	0x2bd6756b8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17ac>
2bd6755c0:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd6755c4:     	mov	x20, x0
2bd6755c8:     	ldr	w8, [x0, #912]
2bd6755cc:     	tbnz	w8, #31, 0x2bd6755e0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x16d4>
2bd6755d0:     	str	w8, [x19, #1960]
2bd6755d4:     	cmp	w8, #1
2bd6755d8:     	b.ne	0x2bd6755e0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x16d4>
2bd6755dc:     	str	wzr, [x19, #1948]
2bd6755e0:     	ldr	w8, [x20, #916]
2bd6755e4:     	tbnz	w8, #31, 0x2bd6755ec <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x16e0>
2bd6755e8:     	str	w8, [x19, #1964]
2bd6755ec:     	ldr	d0, [x20, #920]
2bd6755f0:     	fcmp	d0, #0.0
2bd6755f4:     	b.lt	0x2bd6755fc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x16f0>
2bd6755f8:     	str	d0, [x19, #1968]
2bd6755fc:     	ldr	d0, [x20, #928]
2bd675600:     	fcmp	d0, #0.0
2bd675604:     	b.lt	0x2bd67560c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1700>
2bd675608:     	str	d0, [x19, #1976]
2bd67560c:     	ldr	w21, [x19, #732]
2bd675610:     	ldr	x8, [x19, #688]
2bd675614:     	ldp	x9, x10, [x20, #32]
2bd675618:     	orr	x8, x8, x9
2bd67561c:     	bic	x8, x8, x10
2bd675620:     	str	x8, [x19, #688]
2bd675624:     	ldr	x8, [x19, #696]
2bd675628:     	ldrb	w9, [x20, #48]
2bd67562c:     	tbz	w9, #4, 0x2bd675638 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x172c>
2bd675630:     	orr	x8, x8, #0x10
2bd675634:     	str	x8, [x19, #696]
2bd675638:     	ldr	x9, [x20, #56]
2bd67563c:     	tbz	w9, #4, 0x2bd675648 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x173c>
2bd675640:     	and	x8, x8, #0xffffffffffffffef
2bd675644:     	str	x8, [x19, #696]
2bd675648:     	tbnz	w8, #4, 0x2bd675658 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x174c>
2bd67564c:     	mov	x10, x21
2bd675650:     	tbnz	w9, #4, 0x2bd6756fc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17f0>
2bd675654:     	b	0x2bd675704 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17f8>
2bd675658:     	ldr	w8, [x20, #4]
2bd67565c:     	cmp	w8, #1
2bd675660:     	b.ne	0x2bd6756c8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17bc>
2bd675664:     	add	x8, x19, #19, lsl #12
2bd675668:     	add	x8, x8, #384
2bd67566c:     	ldr	w0, [x19, #80]
2bd675670:     	ldr	w1, [x19, #32]
2bd675674:     	ldr	w3, [x19, #776]
2bd675678:     	ldr	w4, [x8]
2bd67567c:     	mov	x2, x21
2bd675680:     	bl	0x2bd768d98 <__Z17AVE_MCTF_Validate12_E_AVE_DevID17_E_AVE_ClientTypej14_E_AVE_EncTypej>
2bd675684:     	ldr	w8, [x19, #732]
2bd675688:     	cbz	w0, 0x2bd6756d0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17c4>
2bd67568c:     	and	w10, w8, #0xfffffc3f
2bd675690:     	b	0x2bd6756d4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17c8>
2bd675694:     	adrp	x8, #1167360
2bd675698:     	add	x8, x8, #3586
2bd67569c:     	mov	w9, #7480
2bd6756a0:     	stp	x9, x8, [sp, #32]
2bd6756a4:     	adrp	x8, #1187840
2bd6756a8:     	add	x8, x8, #3477
2bd6756ac:     	stp	x0, x8, [sp, #16]
2bd6756b0:     	mov	w8, #3
2bd6756b4:     	str	x8, [sp, #8]
2bd6756b8:     	str	x19, [sp]
2bd6756bc:     	adrp	x1, #1277952
2bd6756c0:     	add	x1, x1, #3837
2bd6756c4:     	b	0x2bd675cd4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1dc8>
2bd6756c8:     	orr	w10, w21, #0x3c0
2bd6756cc:     	b	0x2bd6756d4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17c8>
2bd6756d0:     	orr	w10, w8, #0x3c0
2bd6756d4:     	str	w10, [x19, #732]
2bd6756d8:     	ldr	x8, [x19, #696]
2bd6756dc:     	tbz	w8, #5, 0x2bd6756e8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17dc>
2bd6756e0:     	mov	w9, #1
2bd6756e4:     	strb	w9, [x19, #2906]
2bd6756e8:     	ldr	x9, [x20, #56]
2bd6756ec:     	tbnz	w9, #5, 0x2bd675bb8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1cac>
2bd6756f0:     	tbnz	w8, #7, 0x2bd675bc0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1cb4>
2bd6756f4:     	tbnz	w9, #7, 0x2bd675bcc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1cc0>
2bd6756f8:     	tbz	w9, #4, 0x2bd675704 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17f8>
2bd6756fc:     	and	w10, w10, #0xfffffc3f
2bd675700:     	str	w10, [x19, #732]
2bd675704:     	ldr	w10, [x20, #1120]
2bd675708:     	tbnz	w10, #31, 0x2bd675710 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1804>
2bd67570c:     	str	w10, [x19, #2908]
2bd675710:     	ldr	w10, [x20, #1124]
2bd675714:     	tbnz	w10, #31, 0x2bd67571c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1810>
2bd675718:     	str	w10, [x19, #2116]
2bd67571c:     	ldr	x10, [x19, #688]
2bd675720:     	ubfx	w11, w10, #9, #1
2bd675724:     	strb	w11, [x26, #73]
2bd675728:     	tbz	w10, #17, 0x2bd675734 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1828>
2bd67572c:     	mov	w11, #1
2bd675730:     	strb	w11, [x19, #2185]
2bd675734:     	ldr	x11, [x20, #40]
2bd675738:     	tbnz	w11, #17, 0x2bd6757e4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x18d8>
2bd67573c:     	tbnz	w10, #18, 0x2bd6757ec <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x18e0>
2bd675740:     	tbnz	w11, #18, 0x2bd6757f8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x18ec>
2bd675744:     	tbnz	w10, #19, 0x2bd675800 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x18f4>
2bd675748:     	tbz	w11, #19, 0x2bd675758 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x184c>
2bd67574c:     	ldr	w10, [x19, #2036]
2bd675750:     	and	w10, w10, #0xfffffdff
2bd675754:     	str	w10, [x19, #2036]
2bd675758:     	ldr	x10, [x20, #48]
2bd67575c:     	orr	x8, x10, x8
2bd675760:     	bic	x8, x8, x9
2bd675764:     	str	x8, [x19, #696]
2bd675768:     	ldr	x8, [x20, #728]
2bd67576c:     	ldr	x9, [x19, #1704]
2bd675770:     	orr	x8, x9, x8
2bd675774:     	ldr	x9, [x20, #736]
2bd675778:     	bic	x8, x8, x9
2bd67577c:     	str	x8, [x19, #1704]
2bd675780:     	ldr	x8, [x20, #768]
2bd675784:     	ldr	x9, [x19, #1736]
2bd675788:     	orr	x8, x9, x8
2bd67578c:     	ldr	x9, [x20, #776]
2bd675790:     	bic	x8, x8, x9
2bd675794:     	str	x8, [x19, #1736]
2bd675798:     	ldr	w8, [x20, #992]
2bd67579c:     	ldr	w9, [x19, #2056]
2bd6757a0:     	orr	w8, w9, w8
2bd6757a4:     	ldr	w9, [x20, #996]
2bd6757a8:     	bic	w8, w8, w9
2bd6757ac:     	str	w8, [x19, #2056]
2bd6757b0:     	ldr	w8, [x20, #936]
2bd6757b4:     	tbz	w8, #0, 0x2bd6757d4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x18c8>
2bd6757b8:     	mov	w9, #1
2bd6757bc:     	str	w9, [x19, #2180]
2bd6757c0:     	ldr	w10, [x19, #1992]
2bd6757c4:     	orr	w10, w10, #0x1
2bd6757c8:     	str	w10, [x19, #1992]
2bd6757cc:     	sturh	w9, [x26, #71]
2bd6757d0:     	strb	w9, [x25]
2bd6757d4:     	ldr	w9, [x20, #940]
2bd6757d8:     	tbnz	w9, #0, 0x2bd675814 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1908>
2bd6757dc:     	ldr	w10, [x19, #1992]
2bd6757e0:     	b	0x2bd675828 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x191c>
2bd6757e4:     	strb	wzr, [x19, #2185]
2bd6757e8:     	tbz	w10, #18, 0x2bd675740 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1834>
2bd6757ec:     	mov	w12, #1
2bd6757f0:     	strb	w12, [x19, #2186]
2bd6757f4:     	tbz	w11, #18, 0x2bd675744 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1838>
2bd6757f8:     	strb	wzr, [x19, #2186]
2bd6757fc:     	tbz	w10, #19, 0x2bd675748 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x183c>
2bd675800:     	ldr	w10, [x19, #2036]
2bd675804:     	orr	w10, w10, #0x200
2bd675808:     	str	w10, [x19, #2036]
2bd67580c:     	tbnz	w11, #19, 0x2bd67574c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1840>
2bd675810:     	b	0x2bd675758 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x184c>
2bd675814:     	str	wzr, [x19, #2180]
2bd675818:     	ldr	w10, [x19, #1992]
2bd67581c:     	and	w10, w10, #0xfffffffe
2bd675820:     	sturh	wzr, [x26, #71]
2bd675824:     	strb	wzr, [x25]
2bd675828:     	ldr	w11, [x20, #968]
2bd67582c:     	ldr	w12, [x19, #2036]
2bd675830:     	orr	w12, w12, w11
2bd675834:     	ldr	w13, [x20, #972]
2bd675838:     	bic	w12, w12, w13
2bd67583c:     	mov	w14, #262
2bd675840:     	and	w11, w11, w14
2bd675844:     	orr	w11, w12, w11
2bd675848:     	mov	w12, #-263
2bd67584c:     	orn	w12, w12, w13
2bd675850:     	and	w11, w11, w12
2bd675854:     	str	w11, [x19, #2036]
2bd675858:     	ldr	w11, [x20, #888]
2bd67585c:     	ldr	w12, [x19, #1936]
2bd675860:     	orr	w11, w12, w11
2bd675864:     	ldr	w12, [x20, #892]
2bd675868:     	bic	w11, w11, w12
2bd67586c:     	str	w11, [x19, #1936]
2bd675870:     	orr	w8, w10, w8
2bd675874:     	bic	w8, w8, w9
2bd675878:     	str	w8, [x19, #1992]
2bd67587c:     	ldr	w8, [x19, #704]
2bd675880:     	ldp	w9, w10, [x20, #64]
2bd675884:     	orr	w8, w8, w9
2bd675888:     	bic	w8, w8, w10
2bd67588c:     	str	w8, [x19, #704]
2bd675890:     	ldrb	w8, [x20, #412]
2bd675894:     	tbz	w8, #3, 0x2bd6758a0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1994>
2bd675898:     	mov	w8, #134217728
2bd67589c:     	str	w8, [x19, #2160]
2bd6758a0:     	ldr	w8, [x20, #800]
2bd6758a4:     	cmp	w8, #1
2bd6758a8:     	b.lt	0x2bd6758b0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x19a4>
2bd6758ac:     	str	w8, [x19, #1752]
2bd6758b0:     	ldr	w8, [x20, #1048]
2bd6758b4:     	cmp	w8, #1
2bd6758b8:     	b.lt	0x2bd6758c0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x19b4>
2bd6758bc:     	str	w8, [x19, #2080]
2bd6758c0:     	ldr	w22, [x20, #1044]
2bd6758c4:     	ldr	w0, [x19, #80]
2bd6758c8:     	mov	w1, #1
2bd6758cc:     	mov	w2, #2
2bd6758d0:     	mov	x3, x22
2bd6758d4:     	bl	0x2bd61c448 <__Z30AVE_DevCap_FindSearchRangeMode12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypei>
2bd6758d8:     	cbz	x0, 0x2bd6758e0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x19d4>
2bd6758dc:     	str	w22, [x19, #2084]
2bd6758e0:     	ldr	w8, [x20, #908]
2bd6758e4:     	cmp	w8, #1
2bd6758e8:     	b.lt	0x2bd6758f0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x19e4>
2bd6758ec:     	str	w8, [x19, #1984]
2bd6758f0:     	ldr	w8, [x20]
2bd6758f4:     	tbnz	w8, #31, 0x2bd6758fc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x19f0>
2bd6758f8:     	str	w8, [x19, #2588]
2bd6758fc:     	ldr	w8, [x20, #760]
2bd675900:     	cmp	w8, #1
2bd675904:     	b.lt	0x2bd67590c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a00>
2bd675908:     	str	w8, [x19, #1728]
2bd67590c:     	ldr	w8, [x20, #784]
2bd675910:     	cmn	w8, #13
2bd675914:     	b.eq	0x2bd67591c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a10>
2bd675918:     	str	w8, [x19, #1848]
2bd67591c:     	ldr	w8, [x20, #788]
2bd675920:     	cmn	w8, #13
2bd675924:     	b.eq	0x2bd67592c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a20>
2bd675928:     	str	w8, [x19, #1852]
2bd67592c:     	ldr	w8, [x20, #984]
2bd675930:     	cmn	w8, #13
2bd675934:     	b.eq	0x2bd67593c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a30>
2bd675938:     	str	w8, [x19, #2048]
2bd67593c:     	ldr	w8, [x20, #988]
2bd675940:     	cmn	w8, #13
2bd675944:     	b.eq	0x2bd67594c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a40>
2bd675948:     	str	w8, [x19, #2052]
2bd67594c:     	ldr	w8, [x20, #804]
2bd675950:     	cmn	w8, #13
2bd675954:     	b.eq	0x2bd67595c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a50>
2bd675958:     	str	w8, [x19, #1760]
2bd67595c:     	ldr	w8, [x20, #808]
2bd675960:     	cmn	w8, #13
2bd675964:     	b.eq	0x2bd67596c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a60>
2bd675968:     	str	w8, [x19, #1764]
2bd67596c:     	ldr	w8, [x20, #812]
2bd675970:     	cmn	w8, #13
2bd675974:     	b.eq	0x2bd67597c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a70>
2bd675978:     	str	w8, [x19, #1768]
2bd67597c:     	ldr	w8, [x20, #1056]
2bd675980:     	cmp	w8, #4
2bd675984:     	b.hi	0x2bd67598c <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1a80>
2bd675988:     	str	w8, [x19, #2508]
2bd67598c:     	ldr	w8, [x20, #1064]
2bd675990:     	cbz	w8, 0x2bd6759f4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1ae8>
2bd675994:     	mov	x9, #0
2bd675998:     	add	x8, x19, #2228
2bd67599c:     	mov	w10, #1
2bd6759a0:     	mov	x11, #4636737291354636288
2bd6759a4:     	fmov	d0, x11
2bd6759a8:     	fmov	d1, #1.00000000
2bd6759ac:     	fmov	d2, #25.00000000
2bd6759b0:     	movi.2d	v3, #0000000000000000
2bd6759b4:     	mov	x11, x10
2bd6759b8:     	ldr	w10, [x20, #1064]
2bd6759bc:     	scvtf	d4, w10
2bd6759c0:     	fdiv	d4, d4, d0
2bd6759c4:     	fadd	d4, d4, d1
2bd6759c8:     	ldr	w10, [x8, x9, lsl #2]
2bd6759cc:     	scvtf	d5, w10
2bd6759d0:     	fmul	d4, d4, d5
2bd6759d4:     	fcmp	d4, d2
2bd6759d8:     	fccmp	d4, d3, #8, lt
2bd6759dc:     	fcsel	d4, d5, d4, mi
2bd6759e0:     	fcvtzs	w10, d4
2bd6759e4:     	str	w10, [x8, x9, lsl #2]
2bd6759e8:     	mov	w9, #1
2bd6759ec:     	mov	w10, #0
2bd6759f0:     	tbnz	w11, #0, 0x2bd6759b4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1aa8>
2bd6759f4:     	ldr	w8, [x20, #1060]
2bd6759f8:     	tbnz	w8, #31, 0x2bd675a04 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1af8>
2bd6759fc:     	str	w8, [x19, #2228]
2bd675a00:     	str	w8, [x19, #2232]
2bd675a04:     	ldr	w8, [x20, #756]
2bd675a08:     	tbnz	w8, #31, 0x2bd675a18 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b0c>
2bd675a0c:     	str	w8, [x19, #2464]
2bd675a10:     	mov	w8, #1
2bd675a14:     	strb	w8, [x19, #2501]
2bd675a18:     	ldr	w8, [x20, #1040]
2bd675a1c:     	cmp	w8, #1
2bd675a20:     	b.lt	0x2bd675a28 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b1c>
2bd675a24:     	str	w8, [x19, #856]
2bd675a28:     	ldr	x8, [x20, #1008]
2bd675a2c:     	ldr	x9, [x19, #1712]
2bd675a30:     	orr	x8, x9, x8
2bd675a34:     	ldr	x9, [x20, #1016]
2bd675a38:     	bic	x8, x8, x9
2bd675a3c:     	str	x8, [x19, #1712]
2bd675a40:     	ldrb	w10, [x19, #690]
2bd675a44:     	tbz	w10, #0, 0x2bd675a68 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b5c>
2bd675a48:     	mov	w10, #8132
2bd675a4c:     	add	x10, x19, x10
2bd675a50:     	mov	w11, #1
2bd675a54:     	strb	w11, [x19, #2576]
2bd675a58:     	strb	w11, [x10]
2bd675a5c:     	strb	w11, [x28, #76]
2bd675a60:     	orr	x8, x8, #0x1e
2bd675a64:     	str	x8, [x19, #1712]
2bd675a68:     	tbz	w9, #31, 0x2bd675a78 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b6c>
2bd675a6c:     	strb	wzr, [x19, #2576]
2bd675a70:     	and	x8, x8, #0xffffffffffffffe1
2bd675a74:     	str	x8, [x19, #1712]
2bd675a78:     	ldr	w8, [x20, #796]
2bd675a7c:     	cmp	w8, #1
2bd675a80:     	b.lt	0x2bd675a88 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b7c>
2bd675a84:     	str	w8, [x19, #1748]
2bd675a88:     	ldr	w8, [x20, #800]
2bd675a8c:     	cmp	w8, #1
2bd675a90:     	b.lt	0x2bd675a98 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1b8c>
2bd675a94:     	str	w8, [x19, #1752]
2bd675a98:     	ldr	w8, [x20, #792]
2bd675a9c:     	tbnz	w8, #31, 0x2bd675ab0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1ba4>
2bd675aa0:     	str	w8, [x19, #1744]
2bd675aa4:     	ldr	x8, [x19, #1704]
2bd675aa8:     	orr	x8, x8, #0x400
2bd675aac:     	str	x8, [x19, #1704]
2bd675ab0:     	ldr	d0, [x20, #816]
2bd675ab4:     	fcmp	d0, #0.0
2bd675ab8:     	b.lt	0x2bd675ac0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1bb4>
2bd675abc:     	str	d0, [x19, #1816]
2bd675ac0:     	ldr	w8, [x20, #1528]
2bd675ac4:     	cmp	w8, #1
2bd675ac8:     	b.lt	0x2bd675ad0 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1bc4>
2bd675acc:     	str	w8, [x19, #736]
2bd675ad0:     	ldr	w2, [x19, #732]
2bd675ad4:     	cmp	w21, w2
2bd675ad8:     	b.eq	0x2bd675c14 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1d08>
2bd675adc:     	ldr	w0, [x19, #80]
2bd675ae0:     	ldr	w1, [x19, #32]
2bd675ae4:     	ldr	w4, [x19, #2580]
2bd675ae8:     	ldr	w5, [x19, #2584]
2bd675aec:     	ldr	w6, [x19, #748]
2bd675af0:     	ldr	w7, [x19, #752]
2bd675af4:     	ldr	w8, [x19, #14596]
2bd675af8:     	add	w8, w8, #8
2bd675afc:     	ldr	w9, [x19, #14600]
2bd675b00:     	add	w9, w9, #8
2bd675b04:     	cmp	w8, w9
2bd675b08:     	csel	w8, w8, w9, hi
2bd675b0c:     	ldr	x9, [x19, #16]
2bd675b10:     	str	x9, [sp, #16]
2bd675b14:     	mov	w9, #1
2bd675b18:     	str	w9, [sp, #12]
2bd675b1c:     	mov	x9, #83700322664448
2bd675b20:     	movk	x9, #16716, lsl #48
2bd675b24:     	stur	x9, [sp, #4]
2bd675b28:     	str	w8, [sp]
2bd675b2c:     	mov	w3, #2
2bd675b30:     	bl	0x2bd61d72c <__Z25AVE_UpdatePixelBufferDict12_E_AVE_DevID17_E_AVE_ClientTypej14_E_AVE_EncTypeiiiiiijiPv>
2bd675b34:     	cbz	w0, 0x2bd675c14 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1d08>
2bd675b38:     	mov	w0, #30
2bd675b3c:     	mov	w1, #4
2bd675b40:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd675b44:     	cbz	w0, 0x2bd675c14 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1d08>
2bd675b48:     	mov	w0, #30
2bd675b4c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675b50:     	mov	x21, x0
2bd675b54:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675b58:     	mov	x20, x0
2bd675b5c:     	mov	w0, #4
2bd675b60:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675b64:     	cbz	w21, 0x2bd675bdc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1cd0>
2bd675b68:     	adrp	x21, #1167360
2bd675b6c:     	add	x21, x21, #3586
2bd675b70:     	mov	w22, #6945
2bd675b74:     	stp	x22, x21, [sp, #32]
2bd675b78:     	adrp	x23, #1282048
2bd675b7c:     	add	x23, x23, #917
2bd675b80:     	stp	x0, x23, [sp, #16]
2bd675b84:     	mov	w24, #30
2bd675b88:     	stp	x20, x24, [sp]
2bd675b8c:     	adrp	x0, #1191936
2bd675b90:     	add	x0, x0, #3141
2bd675b94:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd675b98:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675b9c:     	mov	x20, x0
2bd675ba0:     	mov	w0, #4
2bd675ba4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675ba8:     	stp	x22, x21, [sp, #32]
2bd675bac:     	stp	x0, x23, [sp, #16]
2bd675bb0:     	str	x24, [sp, #8]
2bd675bb4:     	b	0x2bd675c00 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1cf4>
2bd675bb8:     	strb	wzr, [x19, #2906]
2bd675bbc:     	tbz	w8, #7, 0x2bd6756f4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17e8>
2bd675bc0:     	mov	w11, #1
2bd675bc4:     	str	w11, [x19, #2236]
2bd675bc8:     	tbz	w9, #7, 0x2bd6756f8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17ec>
2bd675bcc:     	mov	w11, #2
2bd675bd0:     	str	w11, [x19, #2236]
2bd675bd4:     	tbnz	w9, #4, 0x2bd6756fc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17f0>
2bd675bd8:     	b	0x2bd675704 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x17f8>
2bd675bdc:     	adrp	x8, #1167360
2bd675be0:     	add	x8, x8, #3586
2bd675be4:     	mov	w9, #6945
2bd675be8:     	stp	x9, x8, [sp, #32]
2bd675bec:     	adrp	x8, #1282048
2bd675bf0:     	add	x8, x8, #917
2bd675bf4:     	stp	x0, x8, [sp, #16]
2bd675bf8:     	mov	w8, #30
2bd675bfc:     	str	x8, [sp, #8]
2bd675c00:     	str	x20, [sp]
2bd675c04:     	adrp	x1, #1191936
2bd675c08:     	add	x1, x1, #3224
2bd675c0c:     	mov	w0, #3
2bd675c10:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd675c14:     	mov	x0, x19
2bd675c18:     	bl	0x2bd64f6cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC>
2bd675c1c:     	mov	x20, x0
2bd675c20:     	cbz	w0, 0x2bd675cdc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1dd0>
2bd675c24:     	mov	w0, #3
2bd675c28:     	mov	w1, #4
2bd675c2c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd675c30:     	cbz	w0, 0x2bd675cdc <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1dd0>
2bd675c34:     	mov	w0, #3
2bd675c38:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd675c3c:     	mov	x21, x0
2bd675c40:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675c44:     	mov	x19, x0
2bd675c48:     	mov	w0, #4
2bd675c4c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675c50:     	cbz	w21, 0x2bd675ca4 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1d98>
2bd675c54:     	adrp	x21, #1167360
2bd675c58:     	add	x21, x21, #3586
2bd675c5c:     	mov	w22, #7495
2bd675c60:     	stp	x22, x21, [sp, #32]
2bd675c64:     	adrp	x23, #1187840
2bd675c68:     	add	x23, x23, #3477
2bd675c6c:     	stp	x0, x23, [sp, #16]
2bd675c70:     	mov	w24, #3
2bd675c74:     	stp	x19, x24, [sp]
2bd675c78:     	adrp	x0, #1171456
2bd675c7c:     	add	x0, x0, #1087
2bd675c80:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd675c84:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd675c88:     	mov	x19, x0
2bd675c8c:     	mov	w0, #4
2bd675c90:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd675c94:     	stp	x22, x21, [sp, #32]
2bd675c98:     	stp	x0, x23, [sp, #16]
2bd675c9c:     	str	x24, [sp, #8]
2bd675ca0:     	b	0x2bd675cc8 <__ZL25AVE_ManageSessionSettingsP19_S_AVE_Session_HEVC+0x1dbc>
2bd675ca4:     	adrp	x8, #1167360
2bd675ca8:     	add	x8, x8, #3586
2bd675cac:     	mov	w9, #7495
2bd675cb0:     	stp	x9, x8, [sp, #32]
2bd675cb4:     	adrp	x8, #1187840
2bd675cb8:     	add	x8, x8, #3477
2bd675cbc:     	stp	x0, x8, [sp, #16]
2bd675cc0:     	mov	w8, #3
2bd675cc4:     	str	x8, [sp, #8]
2bd675cc8:     	str	x19, [sp]
2bd675ccc:     	adrp	x1, #1171456
2bd675cd0:     	add	x1, x1, #1157
2bd675cd4:     	mov	w0, #3
2bd675cd8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd675cdc:     	mov	x0, x20
2bd675ce0:     	ldp	x29, x30, [sp, #208]
2bd675ce4:     	ldp	x20, x19, [sp, #192]
2bd675ce8:     	ldp	x22, x21, [sp, #176]
2bd675cec:     	ldp	x24, x23, [sp, #160]
2bd675cf0:     	ldp	x26, x25, [sp, #144]
2bd675cf4:     	ldp	x28, x27, [sp, #128]
2bd675cf8:     	ldp	d9, d8, [sp, #112]
2bd675cfc:     	add	sp, sp, #224
2bd675d00:     	<unknown>

00000002bd675d04 <__Z16HEVC_FindProfilei>:
