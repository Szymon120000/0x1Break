00000002bd613f74 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC>:
2bd613f74:     	hint	#27
2bd613f78:     	sub	sp, sp, #224
2bd613f7c:     	stp	x28, x27, [sp, #128]
2bd613f80:     	stp	x26, x25, [sp, #144]
2bd613f84:     	stp	x24, x23, [sp, #160]
2bd613f88:     	stp	x22, x21, [sp, #176]
2bd613f8c:     	stp	x20, x19, [sp, #192]
2bd613f90:     	stp	x29, x30, [sp, #208]
2bd613f94:     	add	x29, sp, #208
2bd613f98:     	mov	x19, x0
2bd613f9c:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd613fa0:     	mov	x20, x0
2bd613fa4:     	stur	wzr, [x29, #-84]
2bd613fa8:     	stur	xzr, [x29, #-96]
2bd613fac:     	mov	w0, #12
2bd613fb0:     	mov	w1, #7
2bd613fb4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd613fb8:     	cbz	w0, 0x2bd614044 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd0>
2bd613fbc:     	mov	w0, #12
2bd613fc0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd613fc4:     	mov	x22, x0
2bd613fc8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd613fcc:     	mov	x21, x0
2bd613fd0:     	mov	w0, #7
2bd613fd4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd613fd8:     	cbz	w22, 0x2bd61401c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa8>
2bd613fdc:     	adrp	x22, #1581056
2bd613fe0:     	add	x22, x22, #2058
2bd613fe4:     	stp	x22, x19, [sp, #24]
2bd613fe8:     	mov	w23, #12
2bd613fec:     	stp	x23, x0, [sp, #8]
2bd613ff0:     	str	x21, [sp]
2bd613ff4:     	adrp	x0, #1568768
2bd613ff8:     	add	x0, x0, #2652
2bd613ffc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614000:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614004:     	mov	x21, x0
2bd614008:     	mov	w0, #7
2bd61400c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614010:     	stp	x22, x19, [sp, #24]
2bd614014:     	stp	x23, x0, [sp, #8]
2bd614018:     	b	0x2bd614030 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xbc>
2bd61401c:     	adrp	x8, #1576960
2bd614020:     	add	x8, x8, #2058
2bd614024:     	stp	x8, x19, [sp, #24]
2bd614028:     	mov	w8, #12
2bd61402c:     	stp	x8, x0, [sp, #8]
2bd614030:     	str	x21, [sp]
2bd614034:     	adrp	x1, #1564672
2bd614038:     	add	x1, x1, #2702
2bd61403c:     	mov	w0, #3
2bd614040:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614044:     	ldr	d0, [x19, #3768]
2bd614048:     	fcmp	d0, #0.0
2bd61404c:     	b.lt	0x2bd6140d8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x164>
2bd614050:     	mov	x0, x19
2bd614054:     	bl	0x2bd68d408 <__Z19AVE_AVC_SetCQFactordP18_S_AVE_Session_AVC>
2bd614058:     	cbz	w0, 0x2bd6140d8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x164>
2bd61405c:     	mov	w0, #30
2bd614060:     	mov	w1, #5
2bd614064:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614068:     	cbz	w0, 0x2bd6140d8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x164>
2bd61406c:     	mov	w0, #30
2bd614070:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614074:     	mov	x22, x0
2bd614078:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61407c:     	mov	x21, x0
2bd614080:     	mov	w0, #5
2bd614084:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614088:     	cbz	w22, 0x2bd6140bc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x148>
2bd61408c:     	mov	w22, #30
2bd614090:     	stp	x22, x0, [sp, #8]
2bd614094:     	str	x21, [sp]
2bd614098:     	adrp	x0, #1576960
2bd61409c:     	add	x0, x0, #2088
2bd6140a0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6140a4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6140a8:     	mov	x21, x0
2bd6140ac:     	mov	w0, #5
2bd6140b0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6140b4:     	stp	x22, x0, [sp, #8]
2bd6140b8:     	b	0x2bd6140c4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x150>
2bd6140bc:     	mov	w8, #30
2bd6140c0:     	stp	x8, x0, [sp, #8]
2bd6140c4:     	str	x21, [sp]
2bd6140c8:     	adrp	x1, #1576960
2bd6140cc:     	add	x1, x1, #2222
2bd6140d0:     	mov	w0, #3
2bd6140d4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6140d8:     	ldr	w8, [x19, #4936]
2bd6140dc:     	str	w8, [x19, #3328]
2bd6140e0:     	ldr	w8, [x19, #3656]
2bd6140e4:     	str	w8, [x19, #3332]
2bd6140e8:     	ldr	w8, [x19, #3664]
2bd6140ec:     	str	w8, [x19, #3336]
2bd6140f0:     	ldr	w8, [x19, #3720]
2bd6140f4:     	str	w8, [x19, #3340]
2bd6140f8:     	ldr	w8, [x19, #3760]
2bd6140fc:     	str	w8, [x19, #3348]
2bd614100:     	ldr	w8, [x19, #3712]
2bd614104:     	str	w8, [x19, #3352]
2bd614108:     	ldr	w8, [x19, #3776]
2bd61410c:     	ldr	d0, [x19, #3752]
2bd614110:     	fcmp	d0, #0.0
2bd614114:     	str	w8, [x19, #3344]
2bd614118:     	b.lt	0x2bd6141a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x230>
2bd61411c:     	mov	x0, x19
2bd614120:     	bl	0x2bd68d1b4 <__Z18AVE_AVC_SetQualitydP18_S_AVE_Session_AVC>
2bd614124:     	cbz	w0, 0x2bd6141a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x230>
2bd614128:     	mov	w0, #30
2bd61412c:     	mov	w1, #5
2bd614130:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614134:     	cbz	w0, 0x2bd6141a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x230>
2bd614138:     	mov	w0, #30
2bd61413c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614140:     	mov	x22, x0
2bd614144:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614148:     	mov	x21, x0
2bd61414c:     	mov	w0, #5
2bd614150:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614154:     	cbz	w22, 0x2bd614188 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x214>
2bd614158:     	mov	w22, #30
2bd61415c:     	stp	x22, x0, [sp, #8]
2bd614160:     	str	x21, [sp]
2bd614164:     	adrp	x0, #1576960
2bd614168:     	add	x0, x0, #2355
2bd61416c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614170:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614174:     	mov	x21, x0
2bd614178:     	mov	w0, #5
2bd61417c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614180:     	stp	x22, x0, [sp, #8]
2bd614184:     	b	0x2bd614190 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21c>
2bd614188:     	mov	w8, #30
2bd61418c:     	stp	x8, x0, [sp, #8]
2bd614190:     	str	x21, [sp]
2bd614194:     	adrp	x1, #1576960
2bd614198:     	add	x1, x1, #2463
2bd61419c:     	mov	w0, #3
2bd6141a0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6141a4:     	ldr	w8, [x19, #1748]
2bd6141a8:     	and	w8, w8, #0xfffffffe
2bd6141ac:     	cmp	w8, #6
2bd6141b0:     	b.ne	0x2bd614280 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x30c>
2bd6141b4:     	ldr	w0, [x20, #824]
2bd6141b8:     	ldr	w1, [x19, #3724]
2bd6141bc:     	sub	x2, x29, #84
2bd6141c0:     	bl	0x2bd74de78 <__Z26AVE_RC_DecideVBVMaxBitRateiiPi>
2bd6141c4:     	cbz	w0, 0x2bd614278 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x304>
2bd6141c8:     	mov	x21, x0
2bd6141cc:     	mov	w0, #16
2bd6141d0:     	mov	w1, #4
2bd6141d4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6141d8:     	cbz	w0, 0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd6141dc:     	mov	w0, #16
2bd6141e0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6141e4:     	mov	x23, x0
2bd6141e8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6141ec:     	mov	x22, x0
2bd6141f0:     	mov	w0, #4
2bd6141f4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6141f8:     	ldr	x8, [x19, #64]
2bd6141fc:     	ldr	w9, [x20, #824]
2bd614200:     	ldr	w10, [x19, #3724]
2bd614204:     	cbz	w23, 0x2bd614538 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x5c4>
2bd614208:     	stp	x9, x10, [sp, #64]
2bd61420c:     	stp	x19, x8, [sp, #48]
2bd614210:     	adrp	x23, #1564672
2bd614214:     	add	x23, x23, #3586
2bd614218:     	mov	w24, #1721
2bd61421c:     	stp	x24, x23, [sp, #32]
2bd614220:     	adrp	x25, #1576960
2bd614224:     	add	x25, x25, #2058
2bd614228:     	stp	x0, x25, [sp, #16]
2bd61422c:     	mov	w26, #16
2bd614230:     	adrp	x0, #1576960
2bd614234:     	add	x0, x0, #2570
2bd614238:     	stp	x22, x26, [sp]
2bd61423c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614240:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614244:     	mov	x22, x0
2bd614248:     	mov	w0, #4
2bd61424c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614250:     	ldr	x8, [x19, #64]
2bd614254:     	ldr	w9, [x20, #824]
2bd614258:     	ldr	w10, [x19, #3724]
2bd61425c:     	stp	x9, x10, [sp, #64]
2bd614260:     	stp	x19, x8, [sp, #48]
2bd614264:     	stp	x24, x23, [sp, #32]
2bd614268:     	stp	x0, x25, [sp, #16]
2bd61426c:     	adrp	x1, #1576960
2bd614270:     	add	x1, x1, #2638
2bd614274:     	b	0x2bd614464 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x4f0>
2bd614278:     	ldur	w8, [x29, #-84]
2bd61427c:     	str	w8, [x19, #1824]
2bd614280:     	ldr	d0, [x20, #832]
2bd614284:     	ldr	d1, [x19, #4944]
2bd614288:     	ldr	d2, [x19, #3736]
2bd61428c:     	ldr	x0, [x19, #1704]
2bd614290:     	sub	x1, x29, #96
2bd614294:     	bl	0x2bd61c490 <__Z26AVE_RC_DecideVBVBufferSizedddyPd>
2bd614298:     	cbz	w0, 0x2bd61436c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3f8>
2bd61429c:     	mov	x21, x0
2bd6142a0:     	mov	w0, #16
2bd6142a4:     	mov	w1, #4
2bd6142a8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6142ac:     	cbz	w0, 0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd6142b0:     	mov	w0, #16
2bd6142b4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6142b8:     	mov	x23, x0
2bd6142bc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6142c0:     	mov	x22, x0
2bd6142c4:     	mov	w0, #4
2bd6142c8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6142cc:     	ldr	x8, [x19, #64]
2bd6142d0:     	ldr	d0, [x20, #832]
2bd6142d4:     	ldr	d1, [x19, #4944]
2bd6142d8:     	ldr	d2, [x19, #3736]
2bd6142dc:     	ldr	x9, [x19, #1736]
2bd6142e0:     	cbz	w23, 0x2bd61446c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x4f8>
2bd6142e4:     	str	x9, [sp, #88]
2bd6142e8:     	stp	d1, d2, [sp, #72]
2bd6142ec:     	str	d0, [sp, #64]
2bd6142f0:     	stp	x19, x8, [sp, #48]
2bd6142f4:     	adrp	x23, #1564672
2bd6142f8:     	add	x23, x23, #3586
2bd6142fc:     	mov	w24, #1732
2bd614300:     	stp	x24, x23, [sp, #32]
2bd614304:     	adrp	x25, #1576960
2bd614308:     	add	x25, x25, #2058
2bd61430c:     	stp	x0, x25, [sp, #16]
2bd614310:     	mov	w26, #16
2bd614314:     	adrp	x0, #1576960
2bd614318:     	add	x0, x0, #2705
2bd61431c:     	stp	x22, x26, [sp]
2bd614320:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614324:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614328:     	mov	x22, x0
2bd61432c:     	mov	w0, #4
2bd614330:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614334:     	ldr	x8, [x19, #64]
2bd614338:     	ldr	d0, [x20, #832]
2bd61433c:     	ldr	d1, [x19, #4944]
2bd614340:     	ldr	d2, [x19, #3736]
2bd614344:     	ldr	x9, [x19, #1736]
2bd614348:     	str	x9, [sp, #88]
2bd61434c:     	stp	d1, d2, [sp, #72]
2bd614350:     	str	d0, [sp, #64]
2bd614354:     	stp	x19, x8, [sp, #48]
2bd614358:     	stp	x24, x23, [sp, #32]
2bd61435c:     	stp	x0, x25, [sp, #16]
2bd614360:     	adrp	x1, #1576960
2bd614364:     	add	x1, x1, #2786
2bd614368:     	b	0x2bd614464 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x4f0>
2bd61436c:     	ldur	d3, [x29, #-96]
2bd614370:     	str	d3, [x19, #1832]
2bd614374:     	ldr	d0, [x20, #840]
2bd614378:     	ldr	d1, [x19, #4952]
2bd61437c:     	ldr	d2, [x19, #3744]
2bd614380:     	ldr	x0, [x19, #1704]
2bd614384:     	sub	x1, x29, #96
2bd614388:     	bl	0x2bd61ca84 <__Z28AVE_RC_DecideVBVInitialDelayddddyPd>
2bd61438c:     	cbz	w0, 0x2bd6144a8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x534>
2bd614390:     	mov	x21, x0
2bd614394:     	mov	w0, #16
2bd614398:     	mov	w1, #4
2bd61439c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6143a0:     	cbz	w0, 0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd6143a4:     	mov	w0, #16
2bd6143a8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6143ac:     	mov	x23, x0
2bd6143b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6143b4:     	mov	x22, x0
2bd6143b8:     	mov	w0, #4
2bd6143bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6143c0:     	ldr	x8, [x19, #64]
2bd6143c4:     	ldr	d0, [x20, #840]
2bd6143c8:     	ldr	d1, [x19, #4952]
2bd6143cc:     	ldr	d2, [x19, #3744]
2bd6143d0:     	ldr	d3, [x19, #1832]
2bd6143d4:     	ldr	x9, [x19, #1736]
2bd6143d8:     	cbz	w23, 0x2bd61456c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x5f8>
2bd6143dc:     	str	x9, [sp, #96]
2bd6143e0:     	stp	d2, d3, [sp, #80]
2bd6143e4:     	stp	d0, d1, [sp, #64]
2bd6143e8:     	stp	x19, x8, [sp, #48]
2bd6143ec:     	adrp	x23, #1564672
2bd6143f0:     	add	x23, x23, #3586
2bd6143f4:     	mov	w24, #1744
2bd6143f8:     	stp	x24, x23, [sp, #32]
2bd6143fc:     	adrp	x25, #1576960
2bd614400:     	add	x25, x25, #2058
2bd614404:     	stp	x0, x25, [sp, #16]
2bd614408:     	mov	w26, #16
2bd61440c:     	adrp	x0, #1576960
2bd614410:     	add	x0, x0, #2866
2bd614414:     	stp	x22, x26, [sp]
2bd614418:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61441c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614420:     	mov	x22, x0
2bd614424:     	mov	w0, #4
2bd614428:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61442c:     	ldr	x8, [x19, #64]
2bd614430:     	ldr	d0, [x20, #840]
2bd614434:     	ldr	d1, [x19, #4952]
2bd614438:     	ldr	d2, [x19, #3744]
2bd61443c:     	ldr	d3, [x19, #1832]
2bd614440:     	ldr	x9, [x19, #1736]
2bd614444:     	str	x9, [sp, #96]
2bd614448:     	stp	d2, d3, [sp, #80]
2bd61444c:     	stp	d0, d1, [sp, #64]
2bd614450:     	stp	x19, x8, [sp, #48]
2bd614454:     	stp	x24, x23, [sp, #32]
2bd614458:     	stp	x0, x25, [sp, #16]
2bd61445c:     	adrp	x1, #1576960
2bd614460:     	add	x1, x1, #2949
2bd614464:     	str	x26, [sp, #8]
2bd614468:     	b	0x2bd6145a8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x634>
2bd61446c:     	str	x9, [sp, #88]
2bd614470:     	stp	d1, d2, [sp, #72]
2bd614474:     	str	d0, [sp, #64]
2bd614478:     	stp	x19, x8, [sp, #48]
2bd61447c:     	adrp	x8, #1564672
2bd614480:     	add	x8, x8, #3586
2bd614484:     	mov	w9, #1732
2bd614488:     	stp	x9, x8, [sp, #32]
2bd61448c:     	adrp	x8, #1576960
2bd614490:     	add	x8, x8, #2058
2bd614494:     	stp	x0, x8, [sp, #16]
2bd614498:     	mov	w8, #16
2bd61449c:     	adrp	x1, #1576960
2bd6144a0:     	add	x1, x1, #2786
2bd6144a4:     	b	0x2bd6145a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x630>
2bd6144a8:     	ldur	d0, [x29, #-96]
2bd6144ac:     	str	d0, [x19, #1840]
2bd6144b0:     	ldr	w8, [x19, #88]
2bd6144b4:     	cmp	w8, #29
2bd6144b8:     	b.lt	0x2bd614764 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x7f0>
2bd6144bc:     	ldr	w8, [x19, #2036]
2bd6144c0:     	tbz	w8, #9, 0x2bd6146ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x738>
2bd6144c4:     	mov	w0, #16
2bd6144c8:     	mov	w1, #5
2bd6144cc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6144d0:     	cbz	w0, 0x2bd6146a0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x72c>
2bd6144d4:     	mov	w0, #16
2bd6144d8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6144dc:     	mov	x22, x0
2bd6144e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6144e4:     	mov	x21, x0
2bd6144e8:     	mov	w0, #5
2bd6144ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6144f0:     	cbz	w22, 0x2bd614670 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x6fc>
2bd6144f4:     	mov	w22, #1756
2bd6144f8:     	adrp	x23, #1576960
2bd6144fc:     	add	x23, x23, #2058
2bd614500:     	stp	x23, x22, [sp, #24]
2bd614504:     	mov	w24, #16
2bd614508:     	stp	x24, x0, [sp, #8]
2bd61450c:     	str	x21, [sp]
2bd614510:     	adrp	x0, #1576960
2bd614514:     	add	x0, x0, #3031
2bd614518:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61451c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614520:     	mov	x21, x0
2bd614524:     	mov	w0, #5
2bd614528:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61452c:     	stp	x23, x22, [sp, #24]
2bd614530:     	stp	x24, x0, [sp, #8]
2bd614534:     	b	0x2bd61468c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x718>
2bd614538:     	stp	x9, x10, [sp, #64]
2bd61453c:     	stp	x19, x8, [sp, #48]
2bd614540:     	adrp	x8, #1564672
2bd614544:     	add	x8, x8, #3586
2bd614548:     	mov	w9, #1721
2bd61454c:     	stp	x9, x8, [sp, #32]
2bd614550:     	adrp	x8, #1576960
2bd614554:     	add	x8, x8, #2058
2bd614558:     	stp	x0, x8, [sp, #16]
2bd61455c:     	mov	w8, #16
2bd614560:     	adrp	x1, #1576960
2bd614564:     	add	x1, x1, #2638
2bd614568:     	b	0x2bd6145a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x630>
2bd61456c:     	str	x9, [sp, #96]
2bd614570:     	stp	d2, d3, [sp, #80]
2bd614574:     	stp	d0, d1, [sp, #64]
2bd614578:     	stp	x19, x8, [sp, #48]
2bd61457c:     	adrp	x8, #1564672
2bd614580:     	add	x8, x8, #3586
2bd614584:     	mov	w9, #1744
2bd614588:     	stp	x9, x8, [sp, #32]
2bd61458c:     	adrp	x8, #1576960
2bd614590:     	add	x8, x8, #2058
2bd614594:     	stp	x0, x8, [sp, #16]
2bd614598:     	mov	w8, #16
2bd61459c:     	adrp	x1, #1576960
2bd6145a0:     	add	x1, x1, #2949
2bd6145a4:     	str	x8, [sp, #8]
2bd6145a8:     	str	x22, [sp]
2bd6145ac:     	mov	w0, #3
2bd6145b0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6145b4:     	mov	w0, #12
2bd6145b8:     	mov	w1, #7
2bd6145bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6145c0:     	cbz	w0, 0x2bd61464c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x6d8>
2bd6145c4:     	mov	w0, #12
2bd6145c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6145cc:     	mov	x22, x0
2bd6145d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6145d4:     	mov	x20, x0
2bd6145d8:     	mov	w0, #7
2bd6145dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6145e0:     	cbz	w22, 0x2bd614624 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x6b0>
2bd6145e4:     	adrp	x22, #1576960
2bd6145e8:     	add	x22, x22, #2058
2bd6145ec:     	stp	x22, x19, [sp, #24]
2bd6145f0:     	mov	w23, #12
2bd6145f4:     	stp	x23, x0, [sp, #8]
2bd6145f8:     	str	x20, [sp]
2bd6145fc:     	adrp	x0, #1576960
2bd614600:     	add	x0, x0, #1237
2bd614604:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614608:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61460c:     	mov	x20, x0
2bd614610:     	mov	w0, #7
2bd614614:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614618:     	stp	x22, x19, [sp, #24]
2bd61461c:     	stp	x23, x0, [sp, #8]
2bd614620:     	b	0x2bd614638 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x6c4>
2bd614624:     	adrp	x8, #1576960
2bd614628:     	add	x8, x8, #2058
2bd61462c:     	stp	x8, x19, [sp, #24]
2bd614630:     	mov	w8, #12
2bd614634:     	stp	x8, x0, [sp, #8]
2bd614638:     	str	x20, [sp]
2bd61463c:     	adrp	x1, #1576960
2bd614640:     	add	x1, x1, #1265
2bd614644:     	mov	w0, #3
2bd614648:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61464c:     	mov	x0, x21
2bd614650:     	ldp	x29, x30, [sp, #208]
2bd614654:     	ldp	x20, x19, [sp, #192]
2bd614658:     	ldp	x22, x21, [sp, #176]
2bd61465c:     	ldp	x24, x23, [sp, #160]
2bd614660:     	ldp	x26, x25, [sp, #144]
2bd614664:     	ldp	x28, x27, [sp, #128]
2bd614668:     	add	sp, sp, #224
2bd61466c:     	<unknown>
2bd614670:     	mov	w8, #1756
2bd614674:     	str	x8, [sp, #32]
2bd614678:     	adrp	x8, #1576960
2bd61467c:     	add	x8, x8, #2058
2bd614680:     	stp	x0, x8, [sp, #16]
2bd614684:     	mov	w8, #16
2bd614688:     	str	x8, [sp, #8]
2bd61468c:     	str	x21, [sp]
2bd614690:     	adrp	x1, #1576960
2bd614694:     	add	x1, x1, #3088
2bd614698:     	mov	w0, #3
2bd61469c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6146a0:     	ldr	w8, [x19, #2036]
2bd6146a4:     	and	w8, w8, #0xfffffdff
2bd6146a8:     	str	w8, [x19, #2036]
2bd6146ac:     	tbz	w8, #6, 0x2bd614760 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x7ec>
2bd6146b0:     	mov	w0, #16
2bd6146b4:     	mov	w1, #5
2bd6146b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6146bc:     	cbz	w0, 0x2bd614754 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x7e0>
2bd6146c0:     	mov	w0, #16
2bd6146c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6146c8:     	mov	x22, x0
2bd6146cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6146d0:     	mov	x21, x0
2bd6146d4:     	mov	w0, #5
2bd6146d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6146dc:     	cbz	w22, 0x2bd614724 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x7b0>
2bd6146e0:     	mov	w22, #1763
2bd6146e4:     	adrp	x23, #1576960
2bd6146e8:     	add	x23, x23, #2058
2bd6146ec:     	stp	x23, x22, [sp, #24]
2bd6146f0:     	mov	w24, #16
2bd6146f4:     	stp	x24, x0, [sp, #8]
2bd6146f8:     	str	x21, [sp]
2bd6146fc:     	adrp	x0, #1576960
2bd614700:     	add	x0, x0, #3144
2bd614704:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614708:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61470c:     	mov	x21, x0
2bd614710:     	mov	w0, #5
2bd614714:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614718:     	stp	x23, x22, [sp, #24]
2bd61471c:     	stp	x24, x0, [sp, #8]
2bd614720:     	b	0x2bd614740 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x7cc>
2bd614724:     	mov	w8, #1763
2bd614728:     	str	x8, [sp, #32]
2bd61472c:     	adrp	x8, #1576960
2bd614730:     	add	x8, x8, #2058
2bd614734:     	stp	x0, x8, [sp, #16]
2bd614738:     	mov	w8, #16
2bd61473c:     	str	x8, [sp, #8]
2bd614740:     	str	x21, [sp]
2bd614744:     	adrp	x1, #1576960
2bd614748:     	add	x1, x1, #3226
2bd61474c:     	mov	w0, #3
2bd614750:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614754:     	ldr	w8, [x19, #2036]
2bd614758:     	and	w8, w8, #0xffffffbf
2bd61475c:     	str	w8, [x19, #2036]
2bd614760:     	ldr	w8, [x19, #88]
2bd614764:     	cmp	w8, #16
2bd614768:     	b.ge	0x2bd61477c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x808>
2bd61476c:     	ldr	w8, [x19, #732]
2bd614770:     	and	w8, w8, #0xfffffc3f
2bd614774:     	str	w8, [x19, #732]
2bd614778:     	b	0x2bd614820 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x8ac>
2bd61477c:     	ldr	w9, [x19, #40]
2bd614780:     	ldr	w8, [x19, #732]
2bd614784:     	cmp	w9, #2
2bd614788:     	b.ne	0x2bd614794 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x820>
2bd61478c:     	and	w8, w8, #0xfffffc3f
2bd614790:     	str	w8, [x19, #732]
2bd614794:     	tst	w8, #0x3c0
2bd614798:     	b.eq	0x2bd614820 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x8ac>
2bd61479c:     	and	w8, w8, #0xfffffc3f
2bd6147a0:     	str	w8, [x19, #732]
2bd6147a4:     	mov	w0, #16
2bd6147a8:     	mov	w1, #5
2bd6147ac:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6147b0:     	cbz	w0, 0x2bd614820 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x8ac>
2bd6147b4:     	mov	w0, #16
2bd6147b8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6147bc:     	mov	x22, x0
2bd6147c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6147c4:     	mov	x21, x0
2bd6147c8:     	mov	w0, #5
2bd6147cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6147d0:     	cbz	w22, 0x2bd614804 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x890>
2bd6147d4:     	mov	w22, #16
2bd6147d8:     	stp	x22, x0, [sp, #8]
2bd6147dc:     	str	x21, [sp]
2bd6147e0:     	adrp	x0, #1576960
2bd6147e4:     	add	x0, x0, #3307
2bd6147e8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6147ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6147f0:     	mov	x21, x0
2bd6147f4:     	mov	w0, #5
2bd6147f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6147fc:     	stp	x22, x0, [sp, #8]
2bd614800:     	b	0x2bd61480c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x898>
2bd614804:     	mov	w8, #16
2bd614808:     	stp	x8, x0, [sp, #8]
2bd61480c:     	str	x21, [sp]
2bd614810:     	adrp	x1, #1576960
2bd614814:     	add	x1, x1, #3364
2bd614818:     	mov	w0, #3
2bd61481c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614820:     	ldr	w8, [x19, #1748]
2bd614824:     	cmp	w8, #4
2bd614828:     	b.eq	0x2bd6148dc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x968>
2bd61482c:     	cmp	w8, #20
2bd614830:     	b.ne	0x2bd614978 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa04>
2bd614834:     	ldr	w9, [x19, #2540]
2bd614838:     	cmp	w9, #1
2bd61483c:     	b.eq	0x2bd614978 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa04>
2bd614840:     	mov	w0, #3
2bd614844:     	mov	w1, #4
2bd614848:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61484c:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd614850:     	mov	w0, #3
2bd614854:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614858:     	mov	x21, x0
2bd61485c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614860:     	mov	x20, x0
2bd614864:     	mov	w0, #4
2bd614868:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61486c:     	ldr	w8, [x19, #2540]
2bd614870:     	ldr	w9, [x19, #1748]
2bd614874:     	cbz	w21, 0x2bd614cac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd38>
2bd614878:     	stp	x8, x9, [sp, #48]
2bd61487c:     	adrp	x21, #1568768
2bd614880:     	add	x21, x21, #1566
2bd614884:     	mov	w22, #1798
2bd614888:     	stp	x22, x21, [sp, #32]
2bd61488c:     	adrp	x23, #1576960
2bd614890:     	add	x23, x23, #2058
2bd614894:     	stp	x0, x23, [sp, #16]
2bd614898:     	mov	w24, #3
2bd61489c:     	adrp	x0, #1576960
2bd6148a0:     	add	x0, x0, #3420
2bd6148a4:     	stp	x20, x24, [sp]
2bd6148a8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6148ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6148b0:     	mov	x20, x0
2bd6148b4:     	mov	w0, #4
2bd6148b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6148bc:     	ldr	w8, [x19, #2540]
2bd6148c0:     	ldr	w9, [x19, #1748]
2bd6148c4:     	stp	x8, x9, [sp, #48]
2bd6148c8:     	stp	x22, x21, [sp, #32]
2bd6148cc:     	stp	x0, x23, [sp, #16]
2bd6148d0:     	adrp	x1, #1576960
2bd6148d4:     	add	x1, x1, #3504
2bd6148d8:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd6148dc:     	ldr	x9, [x19, #3360]
2bd6148e0:     	cbz	x9, 0x2bd614978 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa04>
2bd6148e4:     	mov	w0, #3
2bd6148e8:     	mov	w1, #4
2bd6148ec:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6148f0:     	cbz	w0, 0x2bd61524c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12d8>
2bd6148f4:     	mov	w0, #3
2bd6148f8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6148fc:     	mov	x21, x0
2bd614900:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614904:     	mov	x20, x0
2bd614908:     	mov	w0, #4
2bd61490c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614910:     	ldr	w8, [x19, #2540]
2bd614914:     	cbz	w21, 0x2bd614b9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xc28>
2bd614918:     	adrp	x21, #1568768
2bd61491c:     	add	x21, x21, #1566
2bd614920:     	mov	w22, #1807
2bd614924:     	stp	x21, x8, [sp, #40]
2bd614928:     	adrp	x23, #1576960
2bd61492c:     	add	x23, x23, #2058
2bd614930:     	stp	x23, x22, [sp, #24]
2bd614934:     	str	x0, [sp, #16]
2bd614938:     	mov	w24, #3
2bd61493c:     	adrp	x0, #1576960
2bd614940:     	add	x0, x0, #3587
2bd614944:     	stp	x20, x24, [sp]
2bd614948:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61494c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614950:     	mov	x20, x0
2bd614954:     	mov	w0, #4
2bd614958:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61495c:     	ldr	w8, [x19, #2540]
2bd614960:     	stp	x21, x8, [sp, #40]
2bd614964:     	stp	x23, x22, [sp, #24]
2bd614968:     	stp	x24, x0, [sp, #8]
2bd61496c:     	adrp	x1, #1576960
2bd614970:     	add	x1, x1, #3682
2bd614974:     	b	0x2bd614bcc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xc58>
2bd614978:     	ldr	w9, [x19, #3792]
2bd61497c:     	tbz	w9, #31, 0x2bd6149ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa38>
2bd614980:     	cmp	w8, #8
2bd614984:     	b.hi	0x2bd6149ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa38>
2bd614988:     	mov	w9, #1
2bd61498c:     	lsl	w9, w9, w8
2bd614990:     	mov	w10, #352
2bd614994:     	tst	w9, w10
2bd614998:     	b.eq	0x2bd6149ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa38>
2bd61499c:     	ldr	x9, [x19, #1704]
2bd6149a0:     	orr	x9, x9, #0x400
2bd6149a4:     	str	x9, [x19, #1704]
2bd6149a8:     	str	wzr, [x19, #1744]
2bd6149ac:     	ldrb	w9, [x19, #1705]
2bd6149b0:     	tbnz	w9, #2, 0x2bd6149bc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa48>
2bd6149b4:     	ldr	w9, [x19, #1952]
2bd6149b8:     	b	0x2bd6149ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa78>
2bd6149bc:     	ldr	x9, [x19, #1736]
2bd6149c0:     	orr	x9, x9, #0x4
2bd6149c4:     	str	x9, [x19, #1736]
2bd6149c8:     	ldr	w9, [x19, #1952]
2bd6149cc:     	cmp	w9, #2
2bd6149d0:     	b.ne	0x2bd6149dc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa68>
2bd6149d4:     	mov	w9, #3
2bd6149d8:     	str	w9, [x19, #1952]
2bd6149dc:     	cmp	w8, #4
2bd6149e0:     	b.ne	0x2bd6149ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xa78>
2bd6149e4:     	ldr	w8, [x20, #796]
2bd6149e8:     	cbz	w8, 0x2bd614b1c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xba8>
2bd6149ec:     	cbz	w9, 0x2bd614a74 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xb00>
2bd6149f0:     	ldr	w8, [x19, #88]
2bd6149f4:     	cmp	w8, #3
2bd6149f8:     	b.ge	0x2bd614a7c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xb08>
2bd6149fc:     	mov	w0, #16
2bd614a00:     	mov	w1, #5
2bd614a04:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614a08:     	cbz	w0, 0x2bd614bf4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xc80>
2bd614a0c:     	mov	w0, #16
2bd614a10:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614a14:     	mov	x22, x0
2bd614a18:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614a1c:     	mov	x21, x0
2bd614a20:     	mov	w0, #5
2bd614a24:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614a28:     	ldr	w8, [x19, #1952]
2bd614a2c:     	ldr	w9, [x19, #88]
2bd614a30:     	cbz	w22, 0x2bd614bd4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xc60>
2bd614a34:     	stp	x8, x9, [sp, #24]
2bd614a38:     	mov	w22, #16
2bd614a3c:     	stp	x22, x0, [sp, #8]
2bd614a40:     	str	x21, [sp]
2bd614a44:     	adrp	x0, #1576960
2bd614a48:     	add	x0, x0, #3919
2bd614a4c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614a50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614a54:     	mov	x21, x0
2bd614a58:     	mov	w0, #5
2bd614a5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614a60:     	ldr	w8, [x19, #1952]
2bd614a64:     	ldr	w9, [x19, #88]
2bd614a68:     	stp	x8, x9, [sp, #24]
2bd614a6c:     	stp	x22, x0, [sp, #8]
2bd614a70:     	b	0x2bd614be0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xc6c>
2bd614a74:     	mov	w9, #1
2bd614a78:     	b	0x2bd614c14 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xca0>
2bd614a7c:     	cmp	w9, #3
2bd614a80:     	b.le	0x2bd614b14 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xba0>
2bd614a84:     	mov	w0, #16
2bd614a88:     	mov	w1, #5
2bd614a8c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614a90:     	cbz	w0, 0x2bd614d10 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd9c>
2bd614a94:     	mov	w0, #16
2bd614a98:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614a9c:     	mov	x22, x0
2bd614aa0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614aa4:     	mov	x21, x0
2bd614aa8:     	mov	w0, #5
2bd614aac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614ab0:     	ldr	w8, [x19, #1952]
2bd614ab4:     	cbz	w22, 0x2bd614cdc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd68>
2bd614ab8:     	mov	w22, #3
2bd614abc:     	stp	x8, x22, [sp, #40]
2bd614ac0:     	mov	w23, #1872
2bd614ac4:     	adrp	x24, #1576960
2bd614ac8:     	add	x24, x24, #2058
2bd614acc:     	stp	x24, x23, [sp, #24]
2bd614ad0:     	str	x0, [sp, #16]
2bd614ad4:     	mov	w25, #16
2bd614ad8:     	adrp	x0, #1581056
2bd614adc:     	add	x0, x0, #0
2bd614ae0:     	stp	x21, x25, [sp]
2bd614ae4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614ae8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614aec:     	mov	x21, x0
2bd614af0:     	mov	w0, #5
2bd614af4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614af8:     	ldr	w8, [x19, #1952]
2bd614afc:     	stp	x8, x22, [sp, #40]
2bd614b00:     	stp	x24, x23, [sp, #24]
2bd614b04:     	stp	x25, x0, [sp, #8]
2bd614b08:     	adrp	x1, #1581056
2bd614b0c:     	add	x1, x1, #105
2bd614b10:     	b	0x2bd614d04 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd90>
2bd614b14:     	mov	w9, #0
2bd614b18:     	b	0x2bd614c14 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xca0>
2bd614b1c:     	mov	w0, #3
2bd614b20:     	mov	w1, #4
2bd614b24:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614b28:     	cbz	w0, 0x2bd61524c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12d8>
2bd614b2c:     	mov	w0, #3
2bd614b30:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614b34:     	mov	x21, x0
2bd614b38:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614b3c:     	mov	x20, x0
2bd614b40:     	mov	w0, #4
2bd614b44:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614b48:     	cbz	w21, 0x2bd615214 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12a0>
2bd614b4c:     	adrp	x21, #1568768
2bd614b50:     	add	x21, x21, #1566
2bd614b54:     	mov	w22, #1841
2bd614b58:     	stp	x22, x21, [sp, #32]
2bd614b5c:     	adrp	x23, #1576960
2bd614b60:     	add	x23, x23, #2058
2bd614b64:     	stp	x0, x23, [sp, #16]
2bd614b68:     	mov	w24, #3
2bd614b6c:     	stp	x20, x24, [sp]
2bd614b70:     	adrp	x0, #1576960
2bd614b74:     	add	x0, x0, #3776
2bd614b78:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614b7c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614b80:     	mov	x20, x0
2bd614b84:     	mov	w0, #4
2bd614b88:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614b8c:     	stp	x22, x21, [sp, #32]
2bd614b90:     	stp	x0, x23, [sp, #16]
2bd614b94:     	str	x24, [sp, #8]
2bd614b98:     	b	0x2bd615238 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12c4>
2bd614b9c:     	str	x8, [sp, #48]
2bd614ba0:     	adrp	x8, #1568768
2bd614ba4:     	add	x8, x8, #1566
2bd614ba8:     	mov	w9, #1807
2bd614bac:     	stp	x9, x8, [sp, #32]
2bd614bb0:     	adrp	x8, #1576960
2bd614bb4:     	add	x8, x8, #2058
2bd614bb8:     	stp	x0, x8, [sp, #16]
2bd614bbc:     	mov	w8, #3
2bd614bc0:     	adrp	x1, #1576960
2bd614bc4:     	add	x1, x1, #3682
2bd614bc8:     	str	x8, [sp, #8]
2bd614bcc:     	str	x20, [sp]
2bd614bd0:     	b	0x2bd615244 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12d0>
2bd614bd4:     	stp	x8, x9, [sp, #24]
2bd614bd8:     	mov	w8, #16
2bd614bdc:     	stp	x8, x0, [sp, #8]
2bd614be0:     	str	x21, [sp]
2bd614be4:     	adrp	x1, #1576960
2bd614be8:     	add	x1, x1, #4008
2bd614bec:     	mov	w0, #3
2bd614bf0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614bf4:     	adrp	x8, #1409024
2bd614bf8:     	ldr	d0, [x8, #3640]
2bd614bfc:     	str	d0, [x19, #1952]
2bd614c00:     	mov	w9, #1
2bd614c04:     	str	w9, [x19, #1984]
2bd614c08:     	ldr	w8, [x19, #1936]
2bd614c0c:     	and	w8, w8, #0xfffffbff
2bd614c10:     	str	w8, [x19, #1936]
2bd614c14:     	ldr	w8, [x19, #1936]
2bd614c18:     	tbz	w8, #10, 0x2bd614d1c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xda8>
2bd614c1c:     	tbz	w9, #0, 0x2bd614d1c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xda8>
2bd614c20:     	mov	w0, #16
2bd614c24:     	mov	w1, #5
2bd614c28:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614c2c:     	cbz	w0, 0x2bd614c9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd28>
2bd614c30:     	mov	w0, #16
2bd614c34:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614c38:     	mov	x22, x0
2bd614c3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614c40:     	mov	x21, x0
2bd614c44:     	mov	w0, #5
2bd614c48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614c4c:     	cbz	w22, 0x2bd614c80 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd0c>
2bd614c50:     	mov	w22, #16
2bd614c54:     	stp	x22, x0, [sp, #8]
2bd614c58:     	str	x21, [sp]
2bd614c5c:     	adrp	x0, #1581056
2bd614c60:     	add	x0, x0, #209
2bd614c64:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614c68:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614c6c:     	mov	x21, x0
2bd614c70:     	mov	w0, #5
2bd614c74:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614c78:     	stp	x22, x0, [sp, #8]
2bd614c7c:     	b	0x2bd614c88 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xd14>
2bd614c80:     	mov	w8, #16
2bd614c84:     	stp	x8, x0, [sp, #8]
2bd614c88:     	str	x21, [sp]
2bd614c8c:     	adrp	x1, #1581056
2bd614c90:     	add	x1, x1, #299
2bd614c94:     	mov	w0, #3
2bd614c98:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614c9c:     	ldr	w8, [x19, #1936]
2bd614ca0:     	and	w8, w8, #0xfffffbff
2bd614ca4:     	str	w8, [x19, #1936]
2bd614ca8:     	b	0x2bd614d1c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xda8>
2bd614cac:     	stp	x8, x9, [sp, #48]
2bd614cb0:     	adrp	x8, #1568768
2bd614cb4:     	add	x8, x8, #1566
2bd614cb8:     	mov	w9, #1798
2bd614cbc:     	stp	x9, x8, [sp, #32]
2bd614cc0:     	adrp	x8, #1576960
2bd614cc4:     	add	x8, x8, #2058
2bd614cc8:     	stp	x0, x8, [sp, #16]
2bd614ccc:     	mov	w8, #3
2bd614cd0:     	adrp	x1, #1576960
2bd614cd4:     	add	x1, x1, #3504
2bd614cd8:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd614cdc:     	mov	w9, #3
2bd614ce0:     	stp	x8, x9, [sp, #40]
2bd614ce4:     	mov	w9, #1872
2bd614ce8:     	adrp	x8, #1576960
2bd614cec:     	add	x8, x8, #2058
2bd614cf0:     	stp	x8, x9, [sp, #24]
2bd614cf4:     	mov	w8, #16
2bd614cf8:     	adrp	x1, #1581056
2bd614cfc:     	add	x1, x1, #105
2bd614d00:     	stp	x8, x0, [sp, #8]
2bd614d04:     	str	x21, [sp]
2bd614d08:     	mov	w0, #3
2bd614d0c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd614d10:     	mov	w8, #3
2bd614d14:     	str	w8, [x19, #1952]
2bd614d18:     	ldr	w8, [x19, #1936]
2bd614d1c:     	ldr	w9, [x19, #1960]
2bd614d20:     	cmp	w9, #1
2bd614d24:     	b.ne	0x2bd614d58 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xde4>
2bd614d28:     	str	wzr, [x19, #1964]
2bd614d2c:     	fmov.2d	v0, #-1.00000000
2bd614d30:     	str	q0, [x19, #1968]
2bd614d34:     	add	x9, x19, #1948
2bd614d38:     	movi.2d	v0, #0000000000000000
2bd614d3c:     	str	d0, [x9]
2bd614d40:     	mov	w9, #1
2bd614d44:     	str	w9, [x19, #1956]
2bd614d48:     	and	w8, w8, #0xfffffbff
2bd614d4c:     	str	w8, [x19, #1936]
2bd614d50:     	str	w9, [x19, #1984]
2bd614d54:     	b	0x2bd614d8c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe18>
2bd614d58:     	cmp	w9, #0
2bd614d5c:     	b.gt	0x2bd614d8c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe18>
2bd614d60:     	ldr	w9, [x19, #1964]
2bd614d64:     	cmp	w9, #0
2bd614d68:     	b.gt	0x2bd614d8c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe18>
2bd614d6c:     	ldr	d0, [x19, #1968]
2bd614d70:     	fcmp	d0, #0.0
2bd614d74:     	b.hi	0x2bd614d8c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe18>
2bd614d78:     	ldr	d0, [x19, #1976]
2bd614d7c:     	fcmp	d0, #0.0
2bd614d80:     	b.hi	0x2bd614d8c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe18>
2bd614d84:     	mov	w9, #30
2bd614d88:     	str	w9, [x19, #1960]
2bd614d8c:     	ldr	w9, [x19, #1952]
2bd614d90:     	cbnz	w9, 0x2bd614d9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe28>
2bd614d94:     	and	w8, w8, #0xfffffbff
2bd614d98:     	str	w8, [x19, #1936]
2bd614d9c:     	ldr	w9, [x19, #4960]
2bd614da0:     	ldr	w10, [x19, #4964]
2bd614da4:     	orr	w9, w10, w9
2bd614da8:     	tbnz	w9, #10, 0x2bd614dc0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe4c>
2bd614dac:     	tbz	w8, #10, 0x2bd614dc0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe4c>
2bd614db0:     	ldrb	w9, [x19, #1705]
2bd614db4:     	tbz	w9, #2, 0x2bd614dc0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe4c>
2bd614db8:     	and	w8, w8, #0xfffffbff
2bd614dbc:     	str	w8, [x19, #1936]
2bd614dc0:     	ldr	w8, [x19, #1848]
2bd614dc4:     	cmn	w8, #13
2bd614dc8:     	b.gt	0x2bd614de0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe6c>
2bd614dcc:     	ldrsb	w8, [x19, #3173]
2bd614dd0:     	mov	w9, #-6
2bd614dd4:     	mov	w10, #48
2bd614dd8:     	madd	w8, w8, w9, w10
2bd614ddc:     	str	w8, [x19, #1848]
2bd614de0:     	ldr	w8, [x19, #1852]
2bd614de4:     	cmn	w8, #13
2bd614de8:     	b.gt	0x2bd614e04 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xe90>
2bd614dec:     	ldr	w8, [x19, #1748]
2bd614df0:     	cmp	w8, #20
2bd614df4:     	mov	w8, #48
2bd614df8:     	mov	w9, #51
2bd614dfc:     	csel	w8, w9, w8, eq
2bd614e00:     	str	w8, [x19, #1852]
2bd614e04:     	ldr	w8, [x19, #2048]
2bd614e08:     	cmn	w8, #13
2bd614e0c:     	b.gt	0x2bd614e24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xeb0>
2bd614e10:     	ldrsb	w8, [x19, #3173]
2bd614e14:     	mov	w9, #-6
2bd614e18:     	mov	w10, #48
2bd614e1c:     	madd	w8, w8, w9, w10
2bd614e20:     	str	w8, [x19, #2048]
2bd614e24:     	ldr	w8, [x19, #2052]
2bd614e28:     	cmn	w8, #13
2bd614e2c:     	b.gt	0x2bd614e48 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xed4>
2bd614e30:     	ldr	w8, [x19, #1748]
2bd614e34:     	cmp	w8, #20
2bd614e38:     	mov	w8, #48
2bd614e3c:     	mov	w9, #51
2bd614e40:     	csel	w8, w9, w8, eq
2bd614e44:     	str	w8, [x19, #2052]
2bd614e48:     	ldrsb	w1, [x19, #3173]
2bd614e4c:     	add	x0, x19, #2048
2bd614e50:     	bl	0x2bd61d4cc <__Z16AVE_CheckQPRangeP12_S_AVE_Rangei>
2bd614e54:     	cbz	w0, 0x2bd614ef4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0xf80>
2bd614e58:     	mov	w0, #3
2bd614e5c:     	mov	w1, #4
2bd614e60:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614e64:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd614e68:     	mov	w0, #3
2bd614e6c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614e70:     	mov	x21, x0
2bd614e74:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614e78:     	mov	x20, x0
2bd614e7c:     	mov	w0, #4
2bd614e80:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614e84:     	ldr	w8, [x19, #2048]
2bd614e88:     	ldr	w9, [x19, #2052]
2bd614e8c:     	cbz	w21, 0x2bd614fa4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1030>
2bd614e90:     	stp	x8, x9, [sp, #48]
2bd614e94:     	adrp	x21, #1568768
2bd614e98:     	add	x21, x21, #1566
2bd614e9c:     	mov	w22, #1961
2bd614ea0:     	stp	x22, x21, [sp, #32]
2bd614ea4:     	adrp	x23, #1576960
2bd614ea8:     	add	x23, x23, #2058
2bd614eac:     	stp	x0, x23, [sp, #16]
2bd614eb0:     	mov	w24, #3
2bd614eb4:     	adrp	x0, #1581056
2bd614eb8:     	add	x0, x0, #388
2bd614ebc:     	stp	x20, x24, [sp]
2bd614ec0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614ec4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614ec8:     	mov	x20, x0
2bd614ecc:     	mov	w0, #4
2bd614ed0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614ed4:     	ldr	w8, [x19, #2048]
2bd614ed8:     	ldr	w9, [x19, #2052]
2bd614edc:     	stp	x8, x9, [sp, #48]
2bd614ee0:     	stp	x22, x21, [sp, #32]
2bd614ee4:     	stp	x0, x23, [sp, #16]
2bd614ee8:     	adrp	x1, #1581056
2bd614eec:     	add	x1, x1, #450
2bd614ef0:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd614ef4:     	ldrsb	w1, [x19, #3173]
2bd614ef8:     	add	x0, x19, #1848
2bd614efc:     	bl	0x2bd61d4cc <__Z16AVE_CheckQPRangeP12_S_AVE_Rangei>
2bd614f00:     	cbz	w0, 0x2bd614fd4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1060>
2bd614f04:     	mov	w0, #3
2bd614f08:     	mov	w1, #4
2bd614f0c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd614f10:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd614f14:     	mov	w0, #3
2bd614f18:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd614f1c:     	mov	x21, x0
2bd614f20:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614f24:     	mov	x20, x0
2bd614f28:     	mov	w0, #4
2bd614f2c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614f30:     	ldr	w8, [x19, #1848]
2bd614f34:     	ldr	w9, [x19, #1852]
2bd614f38:     	cbz	w21, 0x2bd615150 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x11dc>
2bd614f3c:     	stp	x8, x9, [sp, #48]
2bd614f40:     	adrp	x21, #1568768
2bd614f44:     	add	x21, x21, #1566
2bd614f48:     	mov	w22, #1971
2bd614f4c:     	stp	x22, x21, [sp, #32]
2bd614f50:     	adrp	x23, #1576960
2bd614f54:     	add	x23, x23, #2058
2bd614f58:     	stp	x0, x23, [sp, #16]
2bd614f5c:     	mov	w24, #3
2bd614f60:     	adrp	x0, #1581056
2bd614f64:     	add	x0, x0, #511
2bd614f68:     	stp	x20, x24, [sp]
2bd614f6c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd614f70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd614f74:     	mov	x20, x0
2bd614f78:     	mov	w0, #4
2bd614f7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd614f80:     	ldr	w8, [x19, #1848]
2bd614f84:     	ldr	w9, [x19, #1852]
2bd614f88:     	stp	x8, x9, [sp, #48]
2bd614f8c:     	stp	x22, x21, [sp, #32]
2bd614f90:     	stp	x0, x23, [sp, #16]
2bd614f94:     	adrp	x1, #1581056
2bd614f98:     	add	x1, x1, #572
2bd614f9c:     	str	x24, [sp, #8]
2bd614fa0:     	b	0x2bd616fbc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3048>
2bd614fa4:     	stp	x8, x9, [sp, #48]
2bd614fa8:     	adrp	x8, #1568768
2bd614fac:     	add	x8, x8, #1566
2bd614fb0:     	mov	w9, #1961
2bd614fb4:     	stp	x9, x8, [sp, #32]
2bd614fb8:     	adrp	x8, #1576960
2bd614fbc:     	add	x8, x8, #2058
2bd614fc0:     	stp	x0, x8, [sp, #16]
2bd614fc4:     	mov	w8, #3
2bd614fc8:     	adrp	x1, #1581056
2bd614fcc:     	add	x1, x1, #450
2bd614fd0:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd614fd4:     	add	x8, x19, #2048
2bd614fd8:     	add	x9, x19, #2052
2bd614fdc:     	ldr	d0, [x19, #1848]
2bd614fe0:     	ld1r.2s	{ v1 }, [x8]
2bd614fe4:     	smax.2s	v0, v0, v1
2bd614fe8:     	ld1r.2s	{ v1 }, [x9]
2bd614fec:     	smin.2s	v0, v0, v1
2bd614ff0:     	str	d0, [x19, #1848]
2bd614ff4:     	ldr	w8, [x19, #856]
2bd614ff8:     	cmp	w8, #33
2bd614ffc:     	b.ge	0x2bd6150b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1140>
2bd615000:     	cbz	w8, 0x2bd615180 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x120c>
2bd615004:     	ldr	w8, [x19, #3152]
2bd615008:     	cmp	w8, #4
2bd61500c:     	b.eq	0x2bd6152ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1378>
2bd615010:     	cmp	w8, #2
2bd615014:     	b.ne	0x2bd615554 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x15e0>
2bd615018:     	ldr	w8, [x19, #3244]
2bd61501c:     	cbz	w8, 0x2bd6152ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1378>
2bd615020:     	mov	w0, #16
2bd615024:     	mov	w1, #5
2bd615028:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61502c:     	cbz	w0, 0x2bd6152e8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1374>
2bd615030:     	mov	w0, #16
2bd615034:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615038:     	mov	x22, x0
2bd61503c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615040:     	mov	x21, x0
2bd615044:     	mov	w0, #5
2bd615048:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61504c:     	ldr	w8, [x19, #3244]
2bd615050:     	ldr	w9, [x19, #3152]
2bd615054:     	cbz	w22, 0x2bd6152b8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1344>
2bd615058:     	stp	x8, x9, [sp, #40]
2bd61505c:     	mov	w22, #2005
2bd615060:     	adrp	x23, #1572864
2bd615064:     	add	x23, x23, #2058
2bd615068:     	stp	x23, x22, [sp, #24]
2bd61506c:     	str	x0, [sp, #16]
2bd615070:     	mov	w24, #16
2bd615074:     	adrp	x0, #1576960
2bd615078:     	add	x0, x0, #1032
2bd61507c:     	stp	x21, x24, [sp]
2bd615080:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615084:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615088:     	mov	x21, x0
2bd61508c:     	mov	w0, #5
2bd615090:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615094:     	ldr	w8, [x19, #3244]
2bd615098:     	ldr	w9, [x19, #3152]
2bd61509c:     	stp	x8, x9, [sp, #40]
2bd6150a0:     	stp	x23, x22, [sp, #24]
2bd6150a4:     	stp	x24, x0, [sp, #8]
2bd6150a8:     	adrp	x1, #1576960
2bd6150ac:     	add	x1, x1, #1123
2bd6150b0:     	b	0x2bd6152dc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1368>
2bd6150b4:     	mov	w0, #3
2bd6150b8:     	mov	w1, #4
2bd6150bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6150c0:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd6150c4:     	mov	w0, #3
2bd6150c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6150cc:     	mov	x21, x0
2bd6150d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6150d4:     	mov	x20, x0
2bd6150d8:     	mov	w0, #4
2bd6150dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6150e0:     	ldr	w8, [x19, #856]
2bd6150e4:     	cbz	w21, 0x2bd615254 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x12e0>
2bd6150e8:     	mov	w21, #32
2bd6150ec:     	stp	x8, x21, [sp, #48]
2bd6150f0:     	adrp	x22, #1576960
2bd6150f4:     	add	x22, x22, #721
2bd6150f8:     	mov	w23, #1990
2bd6150fc:     	stp	x23, x22, [sp, #32]
2bd615100:     	adrp	x24, #1572864
2bd615104:     	add	x24, x24, #2058
2bd615108:     	stp	x0, x24, [sp, #16]
2bd61510c:     	mov	w25, #3
2bd615110:     	adrp	x0, #1576960
2bd615114:     	add	x0, x0, #632
2bd615118:     	stp	x20, x25, [sp]
2bd61511c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615120:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615124:     	mov	x20, x0
2bd615128:     	mov	w0, #4
2bd61512c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615130:     	ldr	w8, [x19, #856]
2bd615134:     	stp	x8, x21, [sp, #48]
2bd615138:     	stp	x23, x22, [sp, #32]
2bd61513c:     	stp	x0, x24, [sp, #16]
2bd615140:     	adrp	x1, #1576960
2bd615144:     	add	x1, x1, #792
2bd615148:     	str	x25, [sp, #8]
2bd61514c:     	b	0x2bd616fbc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3048>
2bd615150:     	stp	x8, x9, [sp, #48]
2bd615154:     	adrp	x8, #1564672
2bd615158:     	add	x8, x8, #1566
2bd61515c:     	mov	w9, #1971
2bd615160:     	stp	x9, x8, [sp, #32]
2bd615164:     	adrp	x8, #1572864
2bd615168:     	add	x8, x8, #2058
2bd61516c:     	stp	x0, x8, [sp, #16]
2bd615170:     	mov	w8, #3
2bd615174:     	adrp	x1, #1576960
2bd615178:     	add	x1, x1, #572
2bd61517c:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd615180:     	mov	w0, #3
2bd615184:     	mov	w1, #4
2bd615188:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61518c:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd615190:     	mov	w0, #3
2bd615194:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615198:     	mov	x21, x0
2bd61519c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6151a0:     	mov	x20, x0
2bd6151a4:     	mov	w0, #4
2bd6151a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6151ac:     	ldr	w8, [x19, #856]
2bd6151b0:     	cbz	w21, 0x2bd615288 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1314>
2bd6151b4:     	adrp	x21, #1576960
2bd6151b8:     	add	x21, x21, #935
2bd6151bc:     	mov	w22, #1991
2bd6151c0:     	stp	x21, x8, [sp, #40]
2bd6151c4:     	adrp	x23, #1572864
2bd6151c8:     	add	x23, x23, #2058
2bd6151cc:     	stp	x23, x22, [sp, #24]
2bd6151d0:     	str	x0, [sp, #16]
2bd6151d4:     	mov	w24, #3
2bd6151d8:     	adrp	x0, #1576960
2bd6151dc:     	add	x0, x0, #880
2bd6151e0:     	stp	x20, x24, [sp]
2bd6151e4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6151e8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6151ec:     	mov	x20, x0
2bd6151f0:     	mov	w0, #4
2bd6151f4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6151f8:     	ldr	w8, [x19, #856]
2bd6151fc:     	stp	x21, x8, [sp, #40]
2bd615200:     	stp	x23, x22, [sp, #24]
2bd615204:     	str	x0, [sp, #16]
2bd615208:     	adrp	x1, #1576960
2bd61520c:     	add	x1, x1, #978
2bd615210:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd615214:     	adrp	x8, #1564672
2bd615218:     	add	x8, x8, #1566
2bd61521c:     	mov	w9, #1841
2bd615220:     	stp	x9, x8, [sp, #32]
2bd615224:     	adrp	x8, #1572864
2bd615228:     	add	x8, x8, #2058
2bd61522c:     	stp	x0, x8, [sp, #16]
2bd615230:     	mov	w8, #3
2bd615234:     	str	x8, [sp, #8]
2bd615238:     	str	x20, [sp]
2bd61523c:     	adrp	x1, #1572864
2bd615240:     	add	x1, x1, #3848
2bd615244:     	mov	w0, #3
2bd615248:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61524c:     	mov	w21, #-1000
2bd615250:     	b	0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd615254:     	mov	w9, #32
2bd615258:     	stp	x8, x9, [sp, #48]
2bd61525c:     	adrp	x8, #1576960
2bd615260:     	add	x8, x8, #721
2bd615264:     	mov	w9, #1990
2bd615268:     	stp	x9, x8, [sp, #32]
2bd61526c:     	adrp	x8, #1572864
2bd615270:     	add	x8, x8, #2058
2bd615274:     	stp	x0, x8, [sp, #16]
2bd615278:     	mov	w8, #3
2bd61527c:     	adrp	x1, #1576960
2bd615280:     	add	x1, x1, #792
2bd615284:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd615288:     	str	x8, [sp, #48]
2bd61528c:     	adrp	x8, #1576960
2bd615290:     	add	x8, x8, #935
2bd615294:     	mov	w9, #1991
2bd615298:     	stp	x9, x8, [sp, #32]
2bd61529c:     	adrp	x8, #1572864
2bd6152a0:     	add	x8, x8, #2058
2bd6152a4:     	stp	x0, x8, [sp, #16]
2bd6152a8:     	mov	w8, #3
2bd6152ac:     	adrp	x1, #1576960
2bd6152b0:     	add	x1, x1, #978
2bd6152b4:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd6152b8:     	stp	x8, x9, [sp, #40]
2bd6152bc:     	mov	w9, #2005
2bd6152c0:     	adrp	x8, #1572864
2bd6152c4:     	add	x8, x8, #2058
2bd6152c8:     	stp	x8, x9, [sp, #24]
2bd6152cc:     	mov	w8, #16
2bd6152d0:     	adrp	x1, #1576960
2bd6152d4:     	add	x1, x1, #1123
2bd6152d8:     	stp	x8, x0, [sp, #8]
2bd6152dc:     	str	x21, [sp]
2bd6152e0:     	mov	w0, #3
2bd6152e4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6152e8:     	str	wzr, [x19, #3244]
2bd6152ec:     	ldrb	w8, [x19, #3267]
2bd6152f0:     	cbz	w8, 0x2bd6153bc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1448>
2bd6152f4:     	mov	w0, #16
2bd6152f8:     	mov	w1, #5
2bd6152fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615300:     	cbz	w0, 0x2bd6153b8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1444>
2bd615304:     	mov	w0, #16
2bd615308:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61530c:     	mov	x22, x0
2bd615310:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615314:     	mov	x21, x0
2bd615318:     	mov	w0, #5
2bd61531c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615320:     	ldrsb	w8, [x19, #3267]
2bd615324:     	ldr	w9, [x19, #3152]
2bd615328:     	cbz	w22, 0x2bd615388 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1414>
2bd61532c:     	stp	x8, x9, [sp, #40]
2bd615330:     	mov	w22, #2016
2bd615334:     	adrp	x23, #1572864
2bd615338:     	add	x23, x23, #2058
2bd61533c:     	stp	x23, x22, [sp, #24]
2bd615340:     	str	x0, [sp, #16]
2bd615344:     	mov	w24, #16
2bd615348:     	adrp	x0, #1576960
2bd61534c:     	add	x0, x0, #1213
2bd615350:     	stp	x21, x24, [sp]
2bd615354:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615358:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61535c:     	mov	x21, x0
2bd615360:     	mov	w0, #5
2bd615364:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615368:     	ldrsb	x8, [x19, #3267]
2bd61536c:     	ldr	w9, [x19, #3152]
2bd615370:     	stp	x8, x9, [sp, #40]
2bd615374:     	stp	x23, x22, [sp, #24]
2bd615378:     	stp	x24, x0, [sp, #8]
2bd61537c:     	adrp	x1, #1576960
2bd615380:     	add	x1, x1, #1303
2bd615384:     	b	0x2bd6153ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1438>
2bd615388:     	stp	x8, x9, [sp, #40]
2bd61538c:     	mov	w9, #2016
2bd615390:     	adrp	x8, #1572864
2bd615394:     	add	x8, x8, #2058
2bd615398:     	stp	x8, x9, [sp, #24]
2bd61539c:     	mov	w8, #16
2bd6153a0:     	adrp	x1, #1576960
2bd6153a4:     	add	x1, x1, #1303
2bd6153a8:     	stp	x8, x0, [sp, #8]
2bd6153ac:     	str	x21, [sp]
2bd6153b0:     	mov	w0, #3
2bd6153b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6153b8:     	strb	wzr, [x19, #3267]
2bd6153bc:     	ldrb	w8, [x19, #3268]
2bd6153c0:     	cbz	w8, 0x2bd61548c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1518>
2bd6153c4:     	mov	w0, #16
2bd6153c8:     	mov	w1, #5
2bd6153cc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6153d0:     	cbz	w0, 0x2bd615488 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1514>
2bd6153d4:     	mov	w0, #16
2bd6153d8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6153dc:     	mov	x22, x0
2bd6153e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6153e4:     	mov	x21, x0
2bd6153e8:     	mov	w0, #5
2bd6153ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6153f0:     	ldrsb	w8, [x19, #3268]
2bd6153f4:     	ldr	w9, [x19, #3152]
2bd6153f8:     	cbz	w22, 0x2bd615458 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x14e4>
2bd6153fc:     	stp	x8, x9, [sp, #40]
2bd615400:     	mov	w22, #2025
2bd615404:     	adrp	x23, #1572864
2bd615408:     	add	x23, x23, #2058
2bd61540c:     	stp	x23, x22, [sp, #24]
2bd615410:     	str	x0, [sp, #16]
2bd615414:     	mov	w24, #16
2bd615418:     	adrp	x0, #1576960
2bd61541c:     	add	x0, x0, #1392
2bd615420:     	stp	x21, x24, [sp]
2bd615424:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615428:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61542c:     	mov	x21, x0
2bd615430:     	mov	w0, #5
2bd615434:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615438:     	ldrsb	x8, [x19, #3268]
2bd61543c:     	ldr	w9, [x19, #3152]
2bd615440:     	stp	x8, x9, [sp, #40]
2bd615444:     	stp	x23, x22, [sp, #24]
2bd615448:     	stp	x24, x0, [sp, #8]
2bd61544c:     	adrp	x1, #1576960
2bd615450:     	add	x1, x1, #1490
2bd615454:     	b	0x2bd61547c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1508>
2bd615458:     	stp	x8, x9, [sp, #40]
2bd61545c:     	mov	w9, #2025
2bd615460:     	adrp	x8, #1572864
2bd615464:     	add	x8, x8, #2058
2bd615468:     	stp	x8, x9, [sp, #24]
2bd61546c:     	mov	w8, #16
2bd615470:     	adrp	x1, #1576960
2bd615474:     	add	x1, x1, #1490
2bd615478:     	stp	x8, x0, [sp, #8]
2bd61547c:     	str	x21, [sp]
2bd615480:     	mov	w0, #3
2bd615484:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615488:     	strb	wzr, [x19, #3268]
2bd61548c:     	mov	x25, #0
2bd615490:     	add	x26, x19, #3269
2bd615494:     	mov	w27, #8
2bd615498:     	mov	w28, #16
2bd61549c:     	mov	w21, #2036
2bd6154a0:     	adrp	x22, #1572864
2bd6154a4:     	add	x22, x22, #2058
2bd6154a8:     	ldrsb	w8, [x26, x25]
2bd6154ac:     	cmp	w8, #1
2bd6154b0:     	b.lt	0x2bd615544 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x15d0>
2bd6154b4:     	mov	w0, #16
2bd6154b8:     	mov	w1, #5
2bd6154bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6154c0:     	cbz	w0, 0x2bd615540 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x15cc>
2bd6154c4:     	mov	w0, #16
2bd6154c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6154cc:     	mov	x24, x0
2bd6154d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6154d4:     	mov	x23, x0
2bd6154d8:     	mov	w0, #5
2bd6154dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6154e0:     	ldrsb	w8, [x26, x25]
2bd6154e4:     	ldr	w9, [x19, #3152]
2bd6154e8:     	cbz	w24, 0x2bd615520 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x15ac>
2bd6154ec:     	stp	x8, x9, [sp, #40]
2bd6154f0:     	stp	x22, x21, [sp, #24]
2bd6154f4:     	stp	x28, x0, [sp, #8]
2bd6154f8:     	str	x23, [sp]
2bd6154fc:     	adrp	x0, #1576960
2bd615500:     	add	x0, x0, #1587
2bd615504:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615508:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61550c:     	mov	x23, x0
2bd615510:     	mov	w0, #5
2bd615514:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615518:     	ldrsb	x8, [x26, x25]
2bd61551c:     	ldr	w9, [x19, #3152]
2bd615520:     	stp	x8, x9, [sp, #40]
2bd615524:     	stp	x22, x21, [sp, #24]
2bd615528:     	stp	x28, x0, [sp, #8]
2bd61552c:     	str	x23, [sp]
2bd615530:     	mov	w0, #3
2bd615534:     	adrp	x1, #1576960
2bd615538:     	add	x1, x1, #1679
2bd61553c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615540:     	strb	wzr, [x26, x25]
2bd615544:     	add	x25, x25, #1
2bd615548:     	subs	x27, x27, #1
2bd61554c:     	b.ne	0x2bd6154a8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1534>
2bd615550:     	ldr	w8, [x19, #3152]
2bd615554:     	cmp	w8, #6
2bd615558:     	ccmp	w8, #0, #4, ne
2bd61555c:     	b.ne	0x2bd615788 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1814>
2bd615560:     	ldr	w21, [x19, #3168]
2bd615564:     	mov	w0, #16
2bd615568:     	mov	w1, #6
2bd61556c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615570:     	cmp	w21, #3
2bd615574:     	b.eq	0x2bd615604 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1690>
2bd615578:     	cmp	w21, #2
2bd61557c:     	b.ne	0x2bd615688 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1714>
2bd615580:     	cbz	w0, 0x2bd615744 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x17d0>
2bd615584:     	mov	w0, #16
2bd615588:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61558c:     	mov	x22, x0
2bd615590:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615594:     	mov	x21, x0
2bd615598:     	mov	w0, #6
2bd61559c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6155a0:     	ldr	w8, [x19, #3152]
2bd6155a4:     	cbz	w22, 0x2bd615710 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x179c>
2bd6155a8:     	mov	w22, #8
2bd6155ac:     	stp	x8, x22, [sp, #40]
2bd6155b0:     	mov	w23, #2060
2bd6155b4:     	adrp	x24, #1572864
2bd6155b8:     	add	x24, x24, #2058
2bd6155bc:     	stp	x24, x23, [sp, #24]
2bd6155c0:     	str	x0, [sp, #16]
2bd6155c4:     	mov	w25, #16
2bd6155c8:     	adrp	x0, #1576960
2bd6155cc:     	add	x0, x0, #1770
2bd6155d0:     	stp	x21, x25, [sp]
2bd6155d4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6155d8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6155dc:     	mov	x21, x0
2bd6155e0:     	mov	w0, #6
2bd6155e4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6155e8:     	ldr	w8, [x19, #3152]
2bd6155ec:     	stp	x8, x22, [sp, #40]
2bd6155f0:     	stp	x24, x23, [sp, #24]
2bd6155f4:     	stp	x25, x0, [sp, #8]
2bd6155f8:     	adrp	x1, #1576960
2bd6155fc:     	add	x1, x1, #1810
2bd615600:     	b	0x2bd615738 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x17c4>
2bd615604:     	cbz	w0, 0x2bd615780 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x180c>
2bd615608:     	mov	w0, #16
2bd61560c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615610:     	mov	x22, x0
2bd615614:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615618:     	mov	x21, x0
2bd61561c:     	mov	w0, #6
2bd615620:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615624:     	ldr	w8, [x19, #3152]
2bd615628:     	cbz	w22, 0x2bd61574c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x17d8>
2bd61562c:     	mov	w22, #9
2bd615630:     	stp	x8, x22, [sp, #40]
2bd615634:     	mov	w23, #2066
2bd615638:     	adrp	x24, #1572864
2bd61563c:     	add	x24, x24, #2058
2bd615640:     	stp	x24, x23, [sp, #24]
2bd615644:     	str	x0, [sp, #16]
2bd615648:     	mov	w25, #16
2bd61564c:     	adrp	x0, #1576960
2bd615650:     	add	x0, x0, #1770
2bd615654:     	stp	x21, x25, [sp]
2bd615658:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61565c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615660:     	mov	x21, x0
2bd615664:     	mov	w0, #6
2bd615668:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61566c:     	ldr	w8, [x19, #3152]
2bd615670:     	stp	x8, x22, [sp, #40]
2bd615674:     	stp	x24, x23, [sp, #24]
2bd615678:     	stp	x25, x0, [sp, #8]
2bd61567c:     	adrp	x1, #1576960
2bd615680:     	add	x1, x1, #1810
2bd615684:     	b	0x2bd615774 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1800>
2bd615688:     	cbz	w0, 0x2bd615788 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1814>
2bd61568c:     	mov	w0, #16
2bd615690:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615694:     	mov	x22, x0
2bd615698:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61569c:     	mov	x21, x0
2bd6156a0:     	mov	w0, #6
2bd6156a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6156a8:     	ldr	w8, [x19, #3168]
2bd6156ac:     	ldr	w9, [x19, #3152]
2bd6156b0:     	cbz	w22, 0x2bd615e4c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ed8>
2bd6156b4:     	stp	x8, x9, [sp, #40]
2bd6156b8:     	mov	w22, #2072
2bd6156bc:     	adrp	x23, #1572864
2bd6156c0:     	add	x23, x23, #2058
2bd6156c4:     	stp	x23, x22, [sp, #24]
2bd6156c8:     	str	x0, [sp, #16]
2bd6156cc:     	mov	w24, #16
2bd6156d0:     	adrp	x0, #1576960
2bd6156d4:     	add	x0, x0, #1849
2bd6156d8:     	stp	x21, x24, [sp]
2bd6156dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6156e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6156e4:     	mov	x21, x0
2bd6156e8:     	mov	w0, #6
2bd6156ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6156f0:     	ldr	w8, [x19, #3168]
2bd6156f4:     	ldr	w9, [x19, #3152]
2bd6156f8:     	stp	x8, x9, [sp, #40]
2bd6156fc:     	stp	x23, x22, [sp, #24]
2bd615700:     	stp	x24, x0, [sp, #8]
2bd615704:     	adrp	x1, #1576960
2bd615708:     	add	x1, x1, #1904
2bd61570c:     	b	0x2bd615e70 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1efc>
2bd615710:     	mov	w9, #8
2bd615714:     	stp	x8, x9, [sp, #40]
2bd615718:     	mov	w9, #2060
2bd61571c:     	adrp	x8, #1572864
2bd615720:     	add	x8, x8, #2058
2bd615724:     	stp	x8, x9, [sp, #24]
2bd615728:     	mov	w8, #16
2bd61572c:     	adrp	x1, #1576960
2bd615730:     	add	x1, x1, #1810
2bd615734:     	stp	x8, x0, [sp, #8]
2bd615738:     	str	x21, [sp]
2bd61573c:     	mov	w0, #3
2bd615740:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615744:     	mov	w8, #8
2bd615748:     	b	0x2bd615784 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1810>
2bd61574c:     	mov	w9, #9
2bd615750:     	stp	x8, x9, [sp, #40]
2bd615754:     	mov	w9, #2066
2bd615758:     	adrp	x8, #1572864
2bd61575c:     	add	x8, x8, #2058
2bd615760:     	stp	x8, x9, [sp, #24]
2bd615764:     	mov	w8, #16
2bd615768:     	adrp	x1, #1576960
2bd61576c:     	add	x1, x1, #1810
2bd615770:     	stp	x8, x0, [sp, #8]
2bd615774:     	str	x21, [sp]
2bd615778:     	mov	w0, #3
2bd61577c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615780:     	mov	w8, #9
2bd615784:     	str	w8, [x19, #3152]
2bd615788:     	ldr	w0, [x20, #1048]
2bd61578c:     	ldr	w1, [x19, #4104]
2bd615790:     	ldr	w2, [x19, #80]
2bd615794:     	ldr	w3, [x19, #32]
2bd615798:     	ldr	w5, [x19, #3168]
2bd61579c:     	ldr	w6, [x19, #3504]
2bd6157a0:     	ldr	w7, [x19, #2540]
2bd6157a4:     	ldr	w8, [x19, #708]
2bd6157a8:     	ldrsw	x9, [x19, #748]
2bd6157ac:     	ldr	w10, [x19, #752]
2bd6157b0:     	add	w11, w10, #15
2bd6157b4:     	sbfx	x11, x11, #4, #28
2bd6157b8:     	ldrsw	x12, [x19, #1728]
2bd6157bc:     	lsl	x13, x9, #4
2bd6157c0:     	add	x13, x13, #240
2bd6157c4:     	and	x13, x13, #0xffffffffffffff00
2bd6157c8:     	mul	x12, x13, x12
2bd6157cc:     	mul	x11, x12, x11
2bd6157d0:     	stp	w9, w10, [sp, #16]
2bd6157d4:     	str	w8, [sp]
2bd6157d8:     	str	x11, [sp, #8]
2bd6157dc:     	mov	w4, #1
2bd6157e0:     	bl	0x2bd61d1f4 <__Z28AVE_Enc_DecideThroughputModeii12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncType12_E_ChromaFmtiiixii>
2bd6157e4:     	str	w0, [x19, #2080]
2bd6157e8:     	ldr	w8, [x19, #88]
2bd6157ec:     	cmp	w8, #29
2bd6157f0:     	b.lt	0x2bd615828 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18b4>
2bd6157f4:     	ldr	w8, [x19, #708]
2bd6157f8:     	cbnz	w8, 0x2bd615828 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18b4>
2bd6157fc:     	ldr	w8, [x19, #3504]
2bd615800:     	cmp	w8, #1
2bd615804:     	b.lt	0x2bd615828 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18b4>
2bd615808:     	ldr	x8, [x19, #1704]
2bd61580c:     	orr	x8, x8, #0x10
2bd615810:     	str	x8, [x19, #1704]
2bd615814:     	str	wzr, [x19, #1952]
2bd615818:     	ldr	w8, [x19, #1936]
2bd61581c:     	mov	w9, #-1281
2bd615820:     	and	w8, w8, w9
2bd615824:     	str	w8, [x19, #1936]
2bd615828:     	ldr	w8, [x19, #2004]
2bd61582c:     	cmp	w8, #1
2bd615830:     	b.le	0x2bd615908 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1994>
2bd615834:     	ldr	w8, [x19, #2540]
2bd615838:     	sub	w9, w8, #37
2bd61583c:     	cmp	w9, #2
2bd615840:     	b.lo	0x2bd615868 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18f4>
2bd615844:     	cbz	w8, 0x2bd615854 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18e0>
2bd615848:     	cmp	w8, #20
2bd61584c:     	b.eq	0x2bd615868 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18f4>
2bd615850:     	b	0x2bd615908 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1994>
2bd615854:     	ldr	w8, [x19, #1748]
2bd615858:     	cmp	w8, #4
2bd61585c:     	b.eq	0x2bd615868 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x18f4>
2bd615860:     	cmp	w8, #2
2bd615864:     	b.ne	0x2bd615908 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1994>
2bd615868:     	mov	w0, #16
2bd61586c:     	mov	w1, #5
2bd615870:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615874:     	cbz	w0, 0x2bd615900 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x198c>
2bd615878:     	mov	w0, #16
2bd61587c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615880:     	mov	x22, x0
2bd615884:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615888:     	mov	x21, x0
2bd61588c:     	mov	w0, #5
2bd615890:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615894:     	ldr	w8, [x19, #2540]
2bd615898:     	ldr	w9, [x19, #2004]
2bd61589c:     	cbz	w22, 0x2bd6158e0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x196c>
2bd6158a0:     	stp	x8, x9, [sp, #24]
2bd6158a4:     	mov	w22, #16
2bd6158a8:     	stp	x22, x0, [sp, #8]
2bd6158ac:     	str	x21, [sp]
2bd6158b0:     	adrp	x0, #1576960
2bd6158b4:     	add	x0, x0, #1958
2bd6158b8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6158bc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6158c0:     	mov	x21, x0
2bd6158c4:     	mov	w0, #5
2bd6158c8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6158cc:     	ldr	w8, [x19, #2540]
2bd6158d0:     	ldr	w9, [x19, #2004]
2bd6158d4:     	stp	x8, x9, [sp, #24]
2bd6158d8:     	stp	x22, x0, [sp, #8]
2bd6158dc:     	b	0x2bd6158ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1978>
2bd6158e0:     	stp	x8, x9, [sp, #24]
2bd6158e4:     	mov	w8, #16
2bd6158e8:     	stp	x8, x0, [sp, #8]
2bd6158ec:     	str	x21, [sp]
2bd6158f0:     	adrp	x1, #1576960
2bd6158f4:     	add	x1, x1, #2029
2bd6158f8:     	mov	w0, #3
2bd6158fc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615900:     	mov	w8, #1
2bd615904:     	str	w8, [x19, #2004]
2bd615908:     	ldrb	w8, [x19, #689]
2bd61590c:     	tbz	w8, #1, 0x2bd616034 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x20c0>
2bd615910:     	ldr	w8, [x19, #2540]
2bd615914:     	cmp	w8, #38
2bd615918:     	b.hi	0x2bd615a48 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ad4>
2bd61591c:     	mov	w9, #1
2bd615920:     	lsl	x9, x9, x8
2bd615924:     	mov	x10, #2
2bd615928:     	movk	x10, #16, lsl #16
2bd61592c:     	movk	x10, #96, lsl #32
2bd615930:     	tst	x9, x10
2bd615934:     	b.eq	0x2bd6159b8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1a44>
2bd615938:     	mov	w0, #16
2bd61593c:     	mov	w1, #5
2bd615940:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615944:     	cbz	w0, 0x2bd615a3c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ac8>
2bd615948:     	mov	w0, #16
2bd61594c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615950:     	mov	x22, x0
2bd615954:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615958:     	mov	x21, x0
2bd61595c:     	mov	w0, #5
2bd615960:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615964:     	ldr	w8, [x19, #2540]
2bd615968:     	cbz	w22, 0x2bd615a0c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1a98>
2bd61596c:     	mov	w22, #2151
2bd615970:     	stp	x22, x8, [sp, #32]
2bd615974:     	adrp	x23, #1572864
2bd615978:     	add	x23, x23, #2058
2bd61597c:     	stp	x0, x23, [sp, #16]
2bd615980:     	mov	w24, #16
2bd615984:     	stp	x21, x24, [sp]
2bd615988:     	adrp	x0, #1576960
2bd61598c:     	add	x0, x0, #2099
2bd615990:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615994:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615998:     	mov	x21, x0
2bd61599c:     	mov	w0, #5
2bd6159a0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6159a4:     	ldr	w8, [x19, #2540]
2bd6159a8:     	stp	x22, x8, [sp, #32]
2bd6159ac:     	stp	x0, x23, [sp, #16]
2bd6159b0:     	str	x24, [sp, #8]
2bd6159b4:     	b	0x2bd615a28 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ab4>
2bd6159b8:     	cbnz	x8, 0x2bd615a48 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ad4>
2bd6159bc:     	ldr	w8, [x19, #1748]
2bd6159c0:     	cmp	w8, #4
2bd6159c4:     	b.eq	0x2bd6159d0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1a5c>
2bd6159c8:     	cmp	w8, #2
2bd6159cc:     	b.ne	0x2bd615a48 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ad4>
2bd6159d0:     	mov	w0, #16
2bd6159d4:     	mov	w1, #5
2bd6159d8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6159dc:     	cbz	w0, 0x2bd615a3c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ac8>
2bd6159e0:     	mov	w0, #16
2bd6159e4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6159e8:     	mov	x22, x0
2bd6159ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6159f0:     	mov	x21, x0
2bd6159f4:     	mov	w0, #5
2bd6159f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6159fc:     	ldr	w8, [x19, #2540]
2bd615a00:     	cbz	w22, 0x2bd616924 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29b0>
2bd615a04:     	mov	w22, #2164
2bd615a08:     	b	0x2bd615970 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x19fc>
2bd615a0c:     	mov	w9, #2151
2bd615a10:     	stp	x9, x8, [sp, #32]
2bd615a14:     	adrp	x8, #1572864
2bd615a18:     	add	x8, x8, #2058
2bd615a1c:     	stp	x0, x8, [sp, #16]
2bd615a20:     	mov	w8, #16
2bd615a24:     	str	x8, [sp, #8]
2bd615a28:     	str	x21, [sp]
2bd615a2c:     	adrp	x1, #1576960
2bd615a30:     	add	x1, x1, #2182
2bd615a34:     	mov	w0, #3
2bd615a38:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615a3c:     	ldr	x8, [x19, #688]
2bd615a40:     	and	x8, x8, #0xfffffffffffffdff
2bd615a44:     	str	x8, [x19, #688]
2bd615a48:     	ldr	w8, [x19, #3152]
2bd615a4c:     	cmp	w8, #9
2bd615a50:     	b.eq	0x2bd615b14 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ba0>
2bd615a54:     	mov	w0, #16
2bd615a58:     	mov	w1, #5
2bd615a5c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615a60:     	cbz	w0, 0x2bd615b04 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1b90>
2bd615a64:     	mov	w0, #16
2bd615a68:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615a6c:     	mov	x22, x0
2bd615a70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615a74:     	mov	x21, x0
2bd615a78:     	mov	w0, #5
2bd615a7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615a80:     	ldr	w8, [x19, #3152]
2bd615a84:     	cbz	w22, 0x2bd615ad4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1b60>
2bd615a88:     	mov	w22, #2178
2bd615a8c:     	stp	x22, x8, [sp, #32]
2bd615a90:     	adrp	x23, #1572864
2bd615a94:     	add	x23, x23, #2058
2bd615a98:     	stp	x0, x23, [sp, #16]
2bd615a9c:     	mov	w24, #16
2bd615aa0:     	stp	x21, x24, [sp]
2bd615aa4:     	adrp	x0, #1576960
2bd615aa8:     	add	x0, x0, #2264
2bd615aac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615ab0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615ab4:     	mov	x21, x0
2bd615ab8:     	mov	w0, #5
2bd615abc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615ac0:     	ldr	w8, [x19, #3152]
2bd615ac4:     	stp	x22, x8, [sp, #32]
2bd615ac8:     	stp	x0, x23, [sp, #16]
2bd615acc:     	str	x24, [sp, #8]
2bd615ad0:     	b	0x2bd615af0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1b7c>
2bd615ad4:     	mov	w9, #2178
2bd615ad8:     	stp	x9, x8, [sp, #32]
2bd615adc:     	adrp	x8, #1572864
2bd615ae0:     	add	x8, x8, #2058
2bd615ae4:     	stp	x0, x8, [sp, #16]
2bd615ae8:     	mov	w8, #16
2bd615aec:     	str	x8, [sp, #8]
2bd615af0:     	str	x21, [sp]
2bd615af4:     	adrp	x1, #1576960
2bd615af8:     	add	x1, x1, #2350
2bd615afc:     	mov	w0, #3
2bd615b00:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615b04:     	mov	w8, #9
2bd615b08:     	str	w8, [x19, #3152]
2bd615b0c:     	mov	w8, #17
2bd615b10:     	str	w8, [x19, #3160]
2bd615b14:     	ldr	w8, [x19, #1748]
2bd615b18:     	cmp	w8, #3
2bd615b1c:     	b.eq	0x2bd615bd8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1c64>
2bd615b20:     	mov	w0, #16
2bd615b24:     	mov	w1, #5
2bd615b28:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615b2c:     	cbz	w0, 0x2bd615bd0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1c5c>
2bd615b30:     	mov	w0, #16
2bd615b34:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615b38:     	mov	x22, x0
2bd615b3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615b40:     	mov	x21, x0
2bd615b44:     	mov	w0, #5
2bd615b48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615b4c:     	ldr	w8, [x19, #1748]
2bd615b50:     	cbz	w22, 0x2bd615ba0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1c2c>
2bd615b54:     	mov	w22, #2188
2bd615b58:     	stp	x22, x8, [sp, #32]
2bd615b5c:     	adrp	x23, #1572864
2bd615b60:     	add	x23, x23, #2058
2bd615b64:     	stp	x0, x23, [sp, #16]
2bd615b68:     	mov	w24, #16
2bd615b6c:     	stp	x21, x24, [sp]
2bd615b70:     	adrp	x0, #1576960
2bd615b74:     	add	x0, x0, #2435
2bd615b78:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615b7c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615b80:     	mov	x21, x0
2bd615b84:     	mov	w0, #5
2bd615b88:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615b8c:     	ldr	w8, [x19, #1748]
2bd615b90:     	stp	x22, x8, [sp, #32]
2bd615b94:     	stp	x0, x23, [sp, #16]
2bd615b98:     	str	x24, [sp, #8]
2bd615b9c:     	b	0x2bd615bbc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1c48>
2bd615ba0:     	mov	w9, #2188
2bd615ba4:     	stp	x9, x8, [sp, #32]
2bd615ba8:     	adrp	x8, #1572864
2bd615bac:     	add	x8, x8, #2058
2bd615bb0:     	stp	x0, x8, [sp, #16]
2bd615bb4:     	mov	w8, #16
2bd615bb8:     	str	x8, [sp, #8]
2bd615bbc:     	str	x21, [sp]
2bd615bc0:     	adrp	x1, #1576960
2bd615bc4:     	add	x1, x1, #2528
2bd615bc8:     	mov	w0, #3
2bd615bcc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615bd0:     	mov	w8, #3
2bd615bd4:     	str	w8, [x19, #1748]
2bd615bd8:     	ldr	w8, [x19, #2036]
2bd615bdc:     	cbz	w8, 0x2bd615c94 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1d20>
2bd615be0:     	mov	w0, #16
2bd615be4:     	mov	w1, #5
2bd615be8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615bec:     	cbz	w0, 0x2bd615c90 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1d1c>
2bd615bf0:     	mov	w0, #16
2bd615bf4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615bf8:     	mov	x22, x0
2bd615bfc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615c00:     	mov	x21, x0
2bd615c04:     	mov	w0, #5
2bd615c08:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615c0c:     	ldr	w8, [x19, #2036]
2bd615c10:     	cbz	w22, 0x2bd615c60 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1cec>
2bd615c14:     	mov	w22, #2197
2bd615c18:     	stp	x22, x8, [sp, #32]
2bd615c1c:     	adrp	x23, #1572864
2bd615c20:     	add	x23, x23, #2058
2bd615c24:     	stp	x0, x23, [sp, #16]
2bd615c28:     	mov	w24, #16
2bd615c2c:     	stp	x21, x24, [sp]
2bd615c30:     	adrp	x0, #1576960
2bd615c34:     	add	x0, x0, #2620
2bd615c38:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615c3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615c40:     	mov	x21, x0
2bd615c44:     	mov	w0, #5
2bd615c48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615c4c:     	ldr	w8, [x19, #2036]
2bd615c50:     	stp	x22, x8, [sp, #32]
2bd615c54:     	stp	x0, x23, [sp, #16]
2bd615c58:     	str	x24, [sp, #8]
2bd615c5c:     	b	0x2bd615c7c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1d08>
2bd615c60:     	mov	w9, #2197
2bd615c64:     	stp	x9, x8, [sp, #32]
2bd615c68:     	adrp	x8, #1572864
2bd615c6c:     	add	x8, x8, #2058
2bd615c70:     	stp	x0, x8, [sp, #16]
2bd615c74:     	mov	w8, #16
2bd615c78:     	str	x8, [sp, #8]
2bd615c7c:     	str	x21, [sp]
2bd615c80:     	adrp	x1, #1576960
2bd615c84:     	add	x1, x1, #2739
2bd615c88:     	mov	w0, #3
2bd615c8c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615c90:     	str	wzr, [x19, #2036]
2bd615c94:     	ldrb	w8, [x19, #2056]
2bd615c98:     	tst	w8, #0x1e
2bd615c9c:     	b.eq	0x2bd615d54 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1de0>
2bd615ca0:     	mov	w0, #16
2bd615ca4:     	mov	w1, #5
2bd615ca8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615cac:     	cbz	w0, 0x2bd615d50 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ddc>
2bd615cb0:     	mov	w0, #16
2bd615cb4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615cb8:     	mov	x22, x0
2bd615cbc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615cc0:     	mov	x21, x0
2bd615cc4:     	mov	w0, #5
2bd615cc8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615ccc:     	ldr	w8, [x19, #2056]
2bd615cd0:     	cbz	w22, 0x2bd615d20 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1dac>
2bd615cd4:     	mov	w22, #2207
2bd615cd8:     	stp	x22, x8, [sp, #32]
2bd615cdc:     	adrp	x23, #1572864
2bd615ce0:     	add	x23, x23, #2058
2bd615ce4:     	stp	x0, x23, [sp, #16]
2bd615ce8:     	mov	w24, #16
2bd615cec:     	stp	x21, x24, [sp]
2bd615cf0:     	adrp	x0, #1576960
2bd615cf4:     	add	x0, x0, #2857
2bd615cf8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615cfc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615d00:     	mov	x21, x0
2bd615d04:     	mov	w0, #5
2bd615d08:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615d0c:     	ldr	w8, [x19, #2056]
2bd615d10:     	stp	x22, x8, [sp, #32]
2bd615d14:     	stp	x0, x23, [sp, #16]
2bd615d18:     	str	x24, [sp, #8]
2bd615d1c:     	b	0x2bd615d3c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1dc8>
2bd615d20:     	mov	w9, #2207
2bd615d24:     	stp	x9, x8, [sp, #32]
2bd615d28:     	adrp	x8, #1572864
2bd615d2c:     	add	x8, x8, #2058
2bd615d30:     	stp	x0, x8, [sp, #16]
2bd615d34:     	mov	w8, #16
2bd615d38:     	str	x8, [sp, #8]
2bd615d3c:     	str	x21, [sp]
2bd615d40:     	adrp	x1, #1576960
2bd615d44:     	add	x1, x1, #3000
2bd615d48:     	mov	w0, #3
2bd615d4c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615d50:     	str	wzr, [x19, #2056]
2bd615d54:     	ldrsb	w8, [x19, #3173]
2bd615d58:     	mov	w9, #-6
2bd615d5c:     	mov	w10, #48
2bd615d60:     	madd	w8, w8, w9, w10
2bd615d64:     	str	w8, [x19, #2052]
2bd615d68:     	str	w8, [x19, #2048]
2bd615d6c:     	str	w8, [x19, #1852]
2bd615d70:     	str	w8, [x19, #1848]
2bd615d74:     	str	w8, [x19, #1768]
2bd615d78:     	str	w8, [x19, #1764]
2bd615d7c:     	str	w8, [x19, #1760]
2bd615d80:     	ldr	w8, [x19, #3244]
2bd615d84:     	cmp	w8, #1
2bd615d88:     	b.ne	0x2bd615eb4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1f40>
2bd615d8c:     	ldr	w8, [x19, #748]
2bd615d90:     	asr	w8, w8, #4
2bd615d94:     	add	w8, w8, #31
2bd615d98:     	and	w8, w8, #0xffffffe0
2bd615d9c:     	cmp	w8, #256
2bd615da0:     	b.gt	0x2bd615db8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1e44>
2bd615da4:     	ldr	w9, [x19, #752]
2bd615da8:     	asr	w9, w9, #4
2bd615dac:     	mul	w8, w9, w8
2bd615db0:     	cmp	w8, #12, lsl #12
2bd615db4:     	b.le	0x2bd615eb4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1f40>
2bd615db8:     	mov	w0, #16
2bd615dbc:     	mov	w1, #5
2bd615dc0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615dc4:     	cbz	w0, 0x2bd615eb0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1f3c>
2bd615dc8:     	mov	w0, #16
2bd615dcc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615dd0:     	mov	x22, x0
2bd615dd4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615dd8:     	mov	x21, x0
2bd615ddc:     	mov	w0, #5
2bd615de0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615de4:     	ldr	w8, [x19, #748]
2bd615de8:     	ldr	w9, [x19, #752]
2bd615dec:     	cbz	w22, 0x2bd615e80 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1f0c>
2bd615df0:     	stp	x8, x9, [sp, #40]
2bd615df4:     	mov	w22, #2233
2bd615df8:     	adrp	x23, #1572864
2bd615dfc:     	add	x23, x23, #2058
2bd615e00:     	stp	x23, x22, [sp, #24]
2bd615e04:     	str	x0, [sp, #16]
2bd615e08:     	mov	w24, #16
2bd615e0c:     	adrp	x0, #1576960
2bd615e10:     	add	x0, x0, #3142
2bd615e14:     	stp	x21, x24, [sp]
2bd615e18:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615e1c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615e20:     	mov	x21, x0
2bd615e24:     	mov	w0, #5
2bd615e28:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615e2c:     	ldr	w8, [x19, #748]
2bd615e30:     	ldr	w9, [x19, #752]
2bd615e34:     	stp	x8, x9, [sp, #40]
2bd615e38:     	stp	x23, x22, [sp, #24]
2bd615e3c:     	stp	x24, x0, [sp, #8]
2bd615e40:     	adrp	x1, #1576960
2bd615e44:     	add	x1, x1, #3248
2bd615e48:     	b	0x2bd615ea4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1f30>
2bd615e4c:     	stp	x8, x9, [sp, #40]
2bd615e50:     	mov	w9, #2072
2bd615e54:     	adrp	x8, #1572864
2bd615e58:     	add	x8, x8, #2058
2bd615e5c:     	stp	x8, x9, [sp, #24]
2bd615e60:     	mov	w8, #16
2bd615e64:     	adrp	x1, #1576960
2bd615e68:     	add	x1, x1, #1904
2bd615e6c:     	stp	x8, x0, [sp, #8]
2bd615e70:     	str	x21, [sp]
2bd615e74:     	mov	w0, #3
2bd615e78:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615e7c:     	b	0x2bd615788 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1814>
2bd615e80:     	stp	x8, x9, [sp, #40]
2bd615e84:     	mov	w9, #2233
2bd615e88:     	adrp	x8, #1572864
2bd615e8c:     	add	x8, x8, #2058
2bd615e90:     	stp	x8, x9, [sp, #24]
2bd615e94:     	mov	w8, #16
2bd615e98:     	adrp	x1, #1576960
2bd615e9c:     	add	x1, x1, #3248
2bd615ea0:     	stp	x8, x0, [sp, #8]
2bd615ea4:     	str	x21, [sp]
2bd615ea8:     	mov	w0, #3
2bd615eac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615eb0:     	str	wzr, [x19, #3244]
2bd615eb4:     	ldr	w8, [x19, #2160]
2bd615eb8:     	cbz	w8, 0x2bd615f70 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ffc>
2bd615ebc:     	mov	w0, #16
2bd615ec0:     	mov	w1, #5
2bd615ec4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615ec8:     	cbz	w0, 0x2bd615f6c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1ff8>
2bd615ecc:     	mov	w0, #16
2bd615ed0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615ed4:     	mov	x22, x0
2bd615ed8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615edc:     	mov	x21, x0
2bd615ee0:     	mov	w0, #5
2bd615ee4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615ee8:     	ldr	w8, [x19, #2160]
2bd615eec:     	cbz	w22, 0x2bd615f3c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1fc8>
2bd615ef0:     	mov	w22, #2244
2bd615ef4:     	stp	x22, x8, [sp, #32]
2bd615ef8:     	adrp	x23, #1572864
2bd615efc:     	add	x23, x23, #2058
2bd615f00:     	stp	x0, x23, [sp, #16]
2bd615f04:     	mov	w24, #16
2bd615f08:     	stp	x21, x24, [sp]
2bd615f0c:     	adrp	x0, #1576960
2bd615f10:     	add	x0, x0, #3353
2bd615f14:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615f18:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615f1c:     	mov	x21, x0
2bd615f20:     	mov	w0, #5
2bd615f24:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615f28:     	ldr	w8, [x19, #2160]
2bd615f2c:     	stp	x22, x8, [sp, #32]
2bd615f30:     	stp	x0, x23, [sp, #16]
2bd615f34:     	str	x24, [sp, #8]
2bd615f38:     	b	0x2bd615f58 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1fe4>
2bd615f3c:     	mov	w9, #2244
2bd615f40:     	stp	x9, x8, [sp, #32]
2bd615f44:     	adrp	x8, #1572864
2bd615f48:     	add	x8, x8, #2058
2bd615f4c:     	stp	x0, x8, [sp, #16]
2bd615f50:     	mov	w8, #16
2bd615f54:     	str	x8, [sp, #8]
2bd615f58:     	str	x21, [sp]
2bd615f5c:     	adrp	x1, #1576960
2bd615f60:     	add	x1, x1, #3486
2bd615f64:     	mov	w0, #3
2bd615f68:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd615f6c:     	str	wzr, [x19, #2160]
2bd615f70:     	ldrb	w8, [x19, #2036]
2bd615f74:     	tbz	w8, #6, 0x2bd616034 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x20c0>
2bd615f78:     	mov	w0, #16
2bd615f7c:     	mov	w1, #5
2bd615f80:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd615f84:     	cbz	w0, 0x2bd616028 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x20b4>
2bd615f88:     	mov	w0, #16
2bd615f8c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd615f90:     	mov	x22, x0
2bd615f94:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615f98:     	mov	x21, x0
2bd615f9c:     	mov	w0, #5
2bd615fa0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615fa4:     	ldr	w8, [x19, #2036]
2bd615fa8:     	cbz	w22, 0x2bd615ff8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2084>
2bd615fac:     	mov	w22, #2253
2bd615fb0:     	stp	x22, x8, [sp, #32]
2bd615fb4:     	adrp	x23, #1572864
2bd615fb8:     	add	x23, x23, #2058
2bd615fbc:     	stp	x0, x23, [sp, #16]
2bd615fc0:     	mov	w24, #16
2bd615fc4:     	stp	x21, x24, [sp]
2bd615fc8:     	adrp	x0, #1576960
2bd615fcc:     	add	x0, x0, #3618
2bd615fd0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd615fd4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd615fd8:     	mov	x21, x0
2bd615fdc:     	mov	w0, #5
2bd615fe0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd615fe4:     	ldr	w8, [x19, #2036]
2bd615fe8:     	stp	x22, x8, [sp, #32]
2bd615fec:     	stp	x0, x23, [sp, #16]
2bd615ff0:     	str	x24, [sp, #8]
2bd615ff4:     	b	0x2bd616014 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x20a0>
2bd615ff8:     	mov	w9, #2253
2bd615ffc:     	stp	x9, x8, [sp, #32]
2bd616000:     	adrp	x8, #1568768
2bd616004:     	add	x8, x8, #2058
2bd616008:     	stp	x0, x8, [sp, #16]
2bd61600c:     	mov	w8, #16
2bd616010:     	str	x8, [sp, #8]
2bd616014:     	str	x21, [sp]
2bd616018:     	adrp	x1, #1572864
2bd61601c:     	add	x1, x1, #3741
2bd616020:     	mov	w0, #3
2bd616024:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616028:     	ldr	w8, [x19, #2036]
2bd61602c:     	and	w8, w8, #0xffffffbf
2bd616030:     	str	w8, [x19, #2036]
2bd616034:     	ldr	w8, [x19, #2588]
2bd616038:     	ldr	w9, [x19, #1728]
2bd61603c:     	cmp	w8, w9
2bd616040:     	b.ge	0x2bd6160b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2140>
2bd616044:     	ldr	w9, [x19, #1952]
2bd616048:     	cbz	w9, 0x2bd616100 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x218c>
2bd61604c:     	cmp	w8, #0
2bd616050:     	b.le	0x2bd616100 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x218c>
2bd616054:     	mov	w0, #16
2bd616058:     	mov	w1, #5
2bd61605c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616060:     	cbz	w0, 0x2bd6160e0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x216c>
2bd616064:     	mov	w0, #16
2bd616068:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61606c:     	mov	x22, x0
2bd616070:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616074:     	mov	x21, x0
2bd616078:     	mov	w0, #5
2bd61607c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616080:     	cbz	w22, 0x2bd6160c4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2150>
2bd616084:     	mov	w22, #16
2bd616088:     	stp	x22, x0, [sp, #8]
2bd61608c:     	str	x21, [sp]
2bd616090:     	adrp	x0, #1572864
2bd616094:     	add	x0, x0, #3863
2bd616098:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61609c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6160a0:     	mov	x21, x0
2bd6160a4:     	mov	w0, #5
2bd6160a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6160ac:     	stp	x22, x0, [sp, #8]
2bd6160b0:     	b	0x2bd6160cc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2158>
2bd6160b4:     	str	wzr, [x19, #2588]
2bd6160b8:     	mov	w8, #1
2bd6160bc:     	str	w8, [x19, #1984]
2bd6160c0:     	b	0x2bd616100 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x218c>
2bd6160c4:     	mov	w8, #16
2bd6160c8:     	stp	x8, x0, [sp, #8]
2bd6160cc:     	str	x21, [sp]
2bd6160d0:     	adrp	x1, #1572864
2bd6160d4:     	add	x1, x1, #3956
2bd6160d8:     	mov	w0, #3
2bd6160dc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6160e0:     	adrp	x8, #1400832
2bd6160e4:     	ldr	d0, [x8, #3640]
2bd6160e8:     	str	d0, [x19, #1952]
2bd6160ec:     	mov	w8, #1
2bd6160f0:     	str	w8, [x19, #1984]
2bd6160f4:     	ldr	w8, [x19, #1936]
2bd6160f8:     	and	w8, w8, #0xfffffbff
2bd6160fc:     	str	w8, [x19, #1936]
2bd616100:     	ldr	w0, [x19, #80]
2bd616104:     	ldr	w3, [x19, #2084]
2bd616108:     	mov	w1, #1
2bd61610c:     	mov	w2, #1
2bd616110:     	bl	0x2bd61c448 <__Z30AVE_DevCap_FindSearchRangeMode12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypei>
2bd616114:     	cbz	x0, 0x2bd6162c0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x234c>
2bd616118:     	ldrb	w8, [x19, #2505]
2bd61611c:     	cmp	w8, #1
2bd616120:     	b.ne	0x2bd616168 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21f4>
2bd616124:     	ldrb	w8, [x19, #2446]
2bd616128:     	tbnz	w8, #0, 0x2bd616168 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21f4>
2bd61612c:     	ldr	w8, [x19, #1748]
2bd616130:     	cmp	w8, #4
2bd616134:     	b.eq	0x2bd616168 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21f4>
2bd616138:     	ldr	x8, [x19, #3360]
2bd61613c:     	cbnz	x8, 0x2bd616168 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21f4>
2bd616140:     	ldrb	w8, [x19, #2506]
2bd616144:     	tbnz	w8, #0, 0x2bd616168 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21f4>
2bd616148:     	ldrb	w8, [x19, #2552]
2bd61614c:     	cmp	w8, #1
2bd616150:     	b.ne	0x2bd61615c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x21e8>
2bd616154:     	str	wzr, [x19, #2056]
2bd616158:     	str	wzr, [x19, #2036]
2bd61615c:     	ldr	x8, [x19, #688]
2bd616160:     	orr	x8, x8, #0x1000
2bd616164:     	str	x8, [x19, #688]
2bd616168:     	ldrb	w8, [x19, #2552]
2bd61616c:     	tbnz	w8, #0, 0x2bd616184 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2210>
2bd616170:     	ldrh	w8, [x19, #732]
2bd616174:     	tst	w8, #0x3c0
2bd616178:     	b.ne	0x2bd616184 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2210>
2bd61617c:     	ldr	x8, [x19, #3360]
2bd616180:     	cbz	x8, 0x2bd616600 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x268c>
2bd616184:     	str	wzr, [x19, #1744]
2bd616188:     	ldr	x8, [x19, #1704]
2bd61618c:     	and	x8, x8, #0xfffffffffffffbff
2bd616190:     	str	x8, [x19, #1704]
2bd616194:     	ldr	w8, [x19, #2036]
2bd616198:     	tbz	w8, #6, 0x2bd616204 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2290>
2bd61619c:     	ldr	w9, [x19, #748]
2bd6161a0:     	asr	w10, w9, #4
2bd6161a4:     	ldr	w9, [x19, #752]
2bd6161a8:     	asr	w9, w9, #4
2bd6161ac:     	add	w11, w10, #31
2bd6161b0:     	and	w11, w11, #0xffffffe0
2bd6161b4:     	cmp	w11, #128
2bd6161b8:     	b.gt	0x2bd6161cc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2258>
2bd6161bc:     	mul	w11, w11, w9
2bd6161c0:     	mov	w12, #11521
2bd6161c4:     	cmp	w11, w12
2bd6161c8:     	b.lt	0x2bd616204 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2290>
2bd6161cc:     	add	w10, w10, #1
2bd6161d0:     	asr	w10, w10, #1
2bd6161d4:     	add	w10, w10, #31
2bd6161d8:     	and	w10, w10, #0xffffffe0
2bd6161dc:     	cmp	w10, #128
2bd6161e0:     	b.gt	0x2bd6161fc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2288>
2bd6161e4:     	add	w9, w9, #1
2bd6161e8:     	asr	w9, w9, #1
2bd6161ec:     	mul	w9, w10, w9
2bd6161f0:     	mov	w10, #11521
2bd6161f4:     	cmp	w9, w10
2bd6161f8:     	b.lt	0x2bd616204 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2290>
2bd6161fc:     	and	w8, w8, #0xffffffbf
2bd616200:     	str	w8, [x19, #2036]
2bd616204:     	tbz	w8, #4, 0x2bd61645c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x24e8>
2bd616208:     	ldr	w9, [x19, #1748]
2bd61620c:     	cmp	w9, #20
2bd616210:     	b.hi	0x2bd6163b0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x243c>
2bd616214:     	mov	w10, #1
2bd616218:     	lsl	w10, w10, w9
2bd61621c:     	mov	w11, #9
2bd616220:     	movk	w11, #16, lsl #16
2bd616224:     	tst	w10, w11
2bd616228:     	b.eq	0x2bd6163b0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x243c>
2bd61622c:     	mov	w0, #16
2bd616230:     	mov	w1, #5
2bd616234:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616238:     	cbz	w0, 0x2bd6163a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2430>
2bd61623c:     	mov	w0, #16
2bd616240:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616244:     	mov	x22, x0
2bd616248:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61624c:     	mov	x21, x0
2bd616250:     	mov	w0, #5
2bd616254:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616258:     	ldr	w8, [x19, #1748]
2bd61625c:     	ldr	w9, [x19, #2036]
2bd616260:     	cbz	w22, 0x2bd616374 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2400>
2bd616264:     	stp	x8, x9, [sp, #40]
2bd616268:     	mov	w22, #2392
2bd61626c:     	adrp	x23, #1568768
2bd616270:     	add	x23, x23, #2058
2bd616274:     	stp	x23, x22, [sp, #24]
2bd616278:     	str	x0, [sp, #16]
2bd61627c:     	mov	w24, #16
2bd616280:     	adrp	x0, #1576960
2bd616284:     	add	x0, x0, #76
2bd616288:     	stp	x21, x24, [sp]
2bd61628c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616290:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616294:     	mov	x21, x0
2bd616298:     	mov	w0, #5
2bd61629c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6162a0:     	ldr	w8, [x19, #1748]
2bd6162a4:     	ldr	w9, [x19, #2036]
2bd6162a8:     	stp	x8, x9, [sp, #40]
2bd6162ac:     	stp	x23, x22, [sp, #24]
2bd6162b0:     	stp	x24, x0, [sp, #8]
2bd6162b4:     	adrp	x1, #1576960
2bd6162b8:     	add	x1, x1, #181
2bd6162bc:     	b	0x2bd616398 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2424>
2bd6162c0:     	mov	w0, #3
2bd6162c4:     	mov	w1, #4
2bd6162c8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6162cc:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd6162d0:     	mov	w0, #3
2bd6162d4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6162d8:     	mov	x21, x0
2bd6162dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6162e0:     	mov	x20, x0
2bd6162e4:     	mov	w0, #4
2bd6162e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6162ec:     	cbz	w21, 0x2bd616340 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x23cc>
2bd6162f0:     	adrp	x21, #1576960
2bd6162f4:     	add	x21, x21, #6
2bd6162f8:     	mov	w22, #2312
2bd6162fc:     	stp	x22, x21, [sp, #32]
2bd616300:     	adrp	x23, #1568768
2bd616304:     	add	x23, x23, #2058
2bd616308:     	stp	x0, x23, [sp, #16]
2bd61630c:     	mov	w24, #3
2bd616310:     	stp	x20, x24, [sp]
2bd616314:     	adrp	x0, #1572864
2bd616318:     	add	x0, x0, #4048
2bd61631c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616320:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616324:     	mov	x20, x0
2bd616328:     	mov	w0, #4
2bd61632c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616330:     	stp	x22, x21, [sp, #32]
2bd616334:     	stp	x0, x23, [sp, #16]
2bd616338:     	str	x24, [sp, #8]
2bd61633c:     	b	0x2bd616364 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x23f0>
2bd616340:     	adrp	x8, #1576960
2bd616344:     	add	x8, x8, #6
2bd616348:     	mov	w9, #2312
2bd61634c:     	stp	x9, x8, [sp, #32]
2bd616350:     	adrp	x8, #1568768
2bd616354:     	add	x8, x8, #2058
2bd616358:     	stp	x0, x8, [sp, #16]
2bd61635c:     	mov	w8, #3
2bd616360:     	str	x8, [sp, #8]
2bd616364:     	str	x20, [sp]
2bd616368:     	adrp	x1, #1576960
2bd61636c:     	add	x1, x1, #23
2bd616370:     	b	0x2bd616fc0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x304c>
2bd616374:     	stp	x8, x9, [sp, #40]
2bd616378:     	mov	w9, #2392
2bd61637c:     	adrp	x8, #1568768
2bd616380:     	add	x8, x8, #2058
2bd616384:     	stp	x8, x9, [sp, #24]
2bd616388:     	mov	w8, #16
2bd61638c:     	adrp	x1, #1576960
2bd616390:     	add	x1, x1, #181
2bd616394:     	stp	x8, x0, [sp, #8]
2bd616398:     	str	x21, [sp]
2bd61639c:     	mov	w0, #3
2bd6163a0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6163a4:     	mov	w8, #0
2bd6163a8:     	str	wzr, [x19, #2036]
2bd6163ac:     	ldr	w9, [x19, #1748]
2bd6163b0:     	cmp	w9, #100
2bd6163b4:     	b.ne	0x2bd61645c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x24e8>
2bd6163b8:     	mov	w0, #3
2bd6163bc:     	mov	w1, #4
2bd6163c0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6163c4:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd6163c8:     	mov	w0, #3
2bd6163cc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6163d0:     	mov	x21, x0
2bd6163d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6163d8:     	mov	x20, x0
2bd6163dc:     	mov	w0, #4
2bd6163e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6163e4:     	ldr	w8, [x19, #1748]
2bd6163e8:     	ldr	w9, [x19, #2036]
2bd6163ec:     	cbz	w21, 0x2bd61661c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x26a8>
2bd6163f0:     	stp	x8, x9, [sp, #64]
2bd6163f4:     	mov	w21, #2401
2bd6163f8:     	adrp	x22, #1568768
2bd6163fc:     	add	x22, x22, #2058
2bd616400:     	stp	x22, x21, [sp, #48]
2bd616404:     	adrp	x23, #1576960
2bd616408:     	add	x23, x23, #406
2bd61640c:     	stp	x21, x23, [sp, #32]
2bd616410:     	stp	x0, x22, [sp, #16]
2bd616414:     	mov	w24, #3
2bd616418:     	adrp	x0, #1576960
2bd61641c:     	add	x0, x0, #285
2bd616420:     	stp	x20, x24, [sp]
2bd616424:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616428:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61642c:     	mov	x20, x0
2bd616430:     	mov	w0, #4
2bd616434:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616438:     	ldr	w8, [x19, #1748]
2bd61643c:     	ldr	w9, [x19, #2036]
2bd616440:     	stp	x8, x9, [sp, #64]
2bd616444:     	stp	x22, x21, [sp, #48]
2bd616448:     	stp	x21, x23, [sp, #32]
2bd61644c:     	stp	x0, x22, [sp, #16]
2bd616450:     	adrp	x1, #1576960
2bd616454:     	add	x1, x1, #469
2bd616458:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd61645c:     	mov	w9, #32784
2bd616460:     	and	w9, w8, w9
2bd616464:     	cmp	w9, #8, lsl #12
2bd616468:     	b.ne	0x2bd616484 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2510>
2bd61646c:     	ldr	w9, [x19, #1748]
2bd616470:     	cmp	w9, #1
2bd616474:     	b.ne	0x2bd616484 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2510>
2bd616478:     	mov	w9, #-32785
2bd61647c:     	and	w8, w8, w9
2bd616480:     	str	w8, [x19, #2036]
2bd616484:     	ldrb	w9, [x19, #1705]
2bd616488:     	tbz	w9, #2, 0x2bd616578 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2604>
2bd61648c:     	ldr	w9, [x19, #1744]
2bd616490:     	cmp	w9, #1
2bd616494:     	b.lt	0x2bd6164a4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2530>
2bd616498:     	ldr	w9, [x19, #1936]
2bd61649c:     	orr	w9, w9, #0x30000
2bd6164a0:     	str	w9, [x19, #1936]
2bd6164a4:     	mov	w9, #-81
2bd6164a8:     	and	w8, w8, w9
2bd6164ac:     	ldr	w9, [x19, #1748]
2bd6164b0:     	cmp	w9, #8
2bd6164b4:     	b.eq	0x2bd6164c0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x254c>
2bd6164b8:     	cmp	w9, #6
2bd6164bc:     	b.ne	0x2bd6164c4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2550>
2bd6164c0:     	orr	w8, w8, #0x30
2bd6164c4:     	ldr	w9, [x20, #968]
2bd6164c8:     	orr	w8, w8, w9
2bd6164cc:     	ldr	w9, [x20, #972]
2bd6164d0:     	bic	w8, w8, w9
2bd6164d4:     	str	w8, [x19, #2036]
2bd6164d8:     	ldr	w8, [x20, #980]
2bd6164dc:     	cbz	w8, 0x2bd6164e4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2570>
2bd6164e0:     	str	w8, [x19, #2044]
2bd6164e4:     	ldr	w8, [x20, #888]
2bd6164e8:     	ldr	w9, [x19, #1936]
2bd6164ec:     	orr	w8, w9, w8
2bd6164f0:     	ldr	w9, [x20, #892]
2bd6164f4:     	bic	w8, w8, w9
2bd6164f8:     	str	w8, [x19, #1936]
2bd6164fc:     	mov	w0, #16
2bd616500:     	mov	w1, #6
2bd616504:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616508:     	cbz	w0, 0x2bd616578 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2604>
2bd61650c:     	mov	w0, #16
2bd616510:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616514:     	mov	x22, x0
2bd616518:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61651c:     	mov	x21, x0
2bd616520:     	mov	w0, #6
2bd616524:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616528:     	cbz	w22, 0x2bd61655c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x25e8>
2bd61652c:     	mov	w22, #16
2bd616530:     	stp	x22, x0, [sp, #8]
2bd616534:     	str	x21, [sp]
2bd616538:     	adrp	x0, #1576960
2bd61653c:     	add	x0, x0, #589
2bd616540:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616544:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616548:     	mov	x21, x0
2bd61654c:     	mov	w0, #6
2bd616550:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616554:     	stp	x22, x0, [sp, #8]
2bd616558:     	b	0x2bd616564 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x25f0>
2bd61655c:     	mov	w8, #16
2bd616560:     	stp	x8, x0, [sp, #8]
2bd616564:     	str	x21, [sp]
2bd616568:     	adrp	x1, #1576960
2bd61656c:     	add	x1, x1, #669
2bd616570:     	mov	w0, #3
2bd616574:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616578:     	ldr	w8, [x19, #2208]
2bd61657c:     	cmp	w8, #1
2bd616580:     	b.eq	0x2bd6166a8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2734>
2bd616584:     	ldr	w9, [x19, #1748]
2bd616588:     	cbz	w9, 0x2bd616678 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2704>
2bd61658c:     	cmp	w9, #20
2bd616590:     	b.eq	0x2bd616678 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2704>
2bd616594:     	mov	w0, #16
2bd616598:     	mov	w1, #5
2bd61659c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6165a0:     	cbz	w0, 0x2bd616670 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x26fc>
2bd6165a4:     	mov	w0, #16
2bd6165a8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6165ac:     	mov	x22, x0
2bd6165b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6165b4:     	mov	x21, x0
2bd6165b8:     	mov	w0, #5
2bd6165bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6165c0:     	ldr	w8, [x19, #1748]
2bd6165c4:     	cbz	w22, 0x2bd616650 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x26dc>
2bd6165c8:     	stp	x0, x8, [sp, #16]
2bd6165cc:     	mov	w22, #16
2bd6165d0:     	stp	x21, x22, [sp]
2bd6165d4:     	adrp	x0, #1576960
2bd6165d8:     	add	x0, x0, #748
2bd6165dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6165e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6165e4:     	mov	x21, x0
2bd6165e8:     	mov	w0, #5
2bd6165ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6165f0:     	ldr	w8, [x19, #1748]
2bd6165f4:     	stp	x0, x8, [sp, #16]
2bd6165f8:     	str	x22, [sp, #8]
2bd6165fc:     	b	0x2bd61665c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x26e8>
2bd616600:     	ldrb	w8, [x19, #1705]
2bd616604:     	tbz	w8, #2, 0x2bd616194 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2220>
2bd616608:     	str	wzr, [x19, #2588]
2bd61660c:     	ldr	x8, [x19, #1720]
2bd616610:     	orr	x8, x8, #0x40
2bd616614:     	str	x8, [x19, #1720]
2bd616618:     	b	0x2bd616194 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2220>
2bd61661c:     	stp	x8, x9, [sp, #64]
2bd616620:     	mov	w8, #2401
2bd616624:     	adrp	x9, #1568768
2bd616628:     	add	x9, x9, #2058
2bd61662c:     	adrp	x10, #1576960
2bd616630:     	add	x10, x10, #406
2bd616634:     	stp	x9, x8, [sp, #48]
2bd616638:     	stp	x8, x10, [sp, #32]
2bd61663c:     	stp	x0, x9, [sp, #16]
2bd616640:     	mov	w8, #3
2bd616644:     	adrp	x1, #1576960
2bd616648:     	add	x1, x1, #469
2bd61664c:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd616650:     	stp	x0, x8, [sp, #16]
2bd616654:     	mov	w8, #16
2bd616658:     	str	x8, [sp, #8]
2bd61665c:     	str	x21, [sp]
2bd616660:     	adrp	x1, #1576960
2bd616664:     	add	x1, x1, #844
2bd616668:     	mov	w0, #3
2bd61666c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616670:     	mov	w8, #1
2bd616674:     	str	w8, [x19, #2208]
2bd616678:     	mov	x9, #0
2bd61667c:     	mov	w22, #0
2bd616680:     	add	x10, x19, #3256
2bd616684:     	mov	w11, #8
2bd616688:     	ldrb	w12, [x10, x9]
2bd61668c:     	cmp	w12, #243
2bd616690:     	cinc	w22, w22, ne
2bd616694:     	add	x9, x9, #1
2bd616698:     	subs	x11, x11, #1
2bd61669c:     	b.ne	0x2bd616688 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2714>
2bd6166a0:     	cmp	w8, w22
2bd6166a4:     	b.ne	0x2bd616778 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2804>
2bd6166a8:     	ldr	w10, [x19, #88]
2bd6166ac:     	cmp	w10, #3
2bd6166b0:     	b.lt	0x2bd6166bc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2748>
2bd6166b4:     	mov	w8, #1
2bd6166b8:     	strb	w8, [x19, #2185]
2bd6166bc:     	ldr	w9, [x19, #708]
2bd6166c0:     	cmp	w9, #1
2bd6166c4:     	b.ne	0x2bd6166d4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2760>
2bd6166c8:     	ldr	w8, [x19, #704]
2bd6166cc:     	and	w8, w8, #0xfffffffd
2bd6166d0:     	str	w8, [x19, #704]
2bd6166d4:     	ldrb	w8, [x19, #728]
2bd6166d8:     	tbnz	w8, #3, 0x2bd6166e4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2770>
2bd6166dc:     	ldr	w8, [x19, #2440]
2bd6166e0:     	cbz	w8, 0x2bd6166ec <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2778>
2bd6166e4:     	mov	w8, #134217728
2bd6166e8:     	str	w8, [x19, #2160]
2bd6166ec:     	ldrb	w8, [x19, #1736]
2bd6166f0:     	tbz	w8, #4, 0x2bd616708 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2794>
2bd6166f4:     	ldr	w8, [x19, #3796]
2bd6166f8:     	str	w8, [x19, #1728]
2bd6166fc:     	ldr	w8, [x19, #1936]
2bd616700:     	and	w8, w8, #0xfffffbff
2bd616704:     	str	w8, [x19, #1936]
2bd616708:     	ldr	x8, [x19, #1704]
2bd61670c:     	ldrh	w11, [x19, #732]
2bd616710:     	tst	w11, #0x3c0
2bd616714:     	b.eq	0x2bd616a24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ab0>
2bd616718:     	orr	x8, x8, #0x10
2bd61671c:     	str	x8, [x19, #1704]
2bd616720:     	ldr	w11, [x19, #2076]
2bd616724:     	cbnz	w11, 0x2bd616730 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x27bc>
2bd616728:     	mov	w11, #3
2bd61672c:     	str	w11, [x19, #2076]
2bd616730:     	ldr	x11, [x19, #696]
2bd616734:     	and	x11, x11, #0xfffffffffffffffd
2bd616738:     	str	x11, [x19, #696]
2bd61673c:     	ldr	w11, [x19, #3168]
2bd616740:     	cmp	w11, #1
2bd616744:     	b.ne	0x2bd61680c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2898>
2bd616748:     	ldr	w11, [x19, #2908]
2bd61674c:     	cmp	w10, #29
2bd616750:     	b.lt	0x2bd6168a0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x292c>
2bd616754:     	tbz	w11, #31, 0x2bd616930 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29bc>
2bd616758:     	cmp	w9, #1
2bd61675c:     	b.lt	0x2bd61692c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29b8>
2bd616760:     	ldr	w10, [x19, #2460]
2bd616764:     	cmp	w10, #2
2bd616768:     	b.ne	0x2bd61692c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29b8>
2bd61676c:     	mov	w11, #0
2bd616770:     	str	wzr, [x19, #2112]
2bd616774:     	b	0x2bd616934 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29c0>
2bd616778:     	mov	w0, #3
2bd61677c:     	mov	w1, #4
2bd616780:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616784:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd616788:     	mov	w0, #3
2bd61678c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616790:     	mov	x21, x0
2bd616794:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616798:     	mov	x20, x0
2bd61679c:     	mov	w0, #4
2bd6167a0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6167a4:     	ldr	w8, [x19, #2208]
2bd6167a8:     	cbz	w21, 0x2bd6168ac <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2938>
2bd6167ac:     	stp	x8, x22, [sp, #48]
2bd6167b0:     	adrp	x21, #1576960
2bd6167b4:     	add	x21, x21, #1047
2bd6167b8:     	mov	w23, #2484
2bd6167bc:     	stp	x23, x21, [sp, #32]
2bd6167c0:     	adrp	x24, #1568768
2bd6167c4:     	add	x24, x24, #2058
2bd6167c8:     	stp	x0, x24, [sp, #16]
2bd6167cc:     	mov	w25, #3
2bd6167d0:     	adrp	x0, #1576960
2bd6167d4:     	add	x0, x0, #939
2bd6167d8:     	stp	x20, x25, [sp]
2bd6167dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6167e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6167e4:     	mov	x20, x0
2bd6167e8:     	mov	w0, #4
2bd6167ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6167f0:     	ldr	w8, [x19, #2208]
2bd6167f4:     	stp	x8, x22, [sp, #48]
2bd6167f8:     	stp	x23, x21, [sp, #32]
2bd6167fc:     	stp	x0, x24, [sp, #16]
2bd616800:     	adrp	x1, #1576960
2bd616804:     	add	x1, x1, #1104
2bd616808:     	b	0x2bd615148 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x11d4>
2bd61680c:     	mov	w0, #3
2bd616810:     	mov	w1, #4
2bd616814:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616818:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd61681c:     	mov	w0, #3
2bd616820:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616824:     	mov	x21, x0
2bd616828:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61682c:     	mov	x20, x0
2bd616830:     	mov	w0, #4
2bd616834:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616838:     	ldr	w8, [x19, #3168]
2bd61683c:     	cbz	w21, 0x2bd6168dc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2968>
2bd616840:     	adrp	x21, #1576960
2bd616844:     	add	x21, x21, #1289
2bd616848:     	mov	w22, #2542
2bd61684c:     	stp	x21, x8, [sp, #40]
2bd616850:     	adrp	x23, #1568768
2bd616854:     	add	x23, x23, #2058
2bd616858:     	stp	x23, x22, [sp, #24]
2bd61685c:     	str	x0, [sp, #16]
2bd616860:     	mov	w24, #3
2bd616864:     	adrp	x0, #1576960
2bd616868:     	add	x0, x0, #1211
2bd61686c:     	stp	x20, x24, [sp]
2bd616870:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616874:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616878:     	mov	x20, x0
2bd61687c:     	mov	w0, #4
2bd616880:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616884:     	ldr	w8, [x19, #3168]
2bd616888:     	stp	x21, x8, [sp, #40]
2bd61688c:     	stp	x23, x22, [sp, #24]
2bd616890:     	str	x0, [sp, #16]
2bd616894:     	adrp	x1, #1576960
2bd616898:     	add	x1, x1, #1336
2bd61689c:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd6168a0:     	tbnz	w11, #31, 0x2bd61690c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2998>
2bd6168a4:     	str	w11, [x19, #2112]
2bd6168a8:     	b	0x2bd61695c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29e8>
2bd6168ac:     	stp	x8, x22, [sp, #48]
2bd6168b0:     	adrp	x8, #1576960
2bd6168b4:     	add	x8, x8, #1047
2bd6168b8:     	mov	w9, #2484
2bd6168bc:     	stp	x9, x8, [sp, #32]
2bd6168c0:     	adrp	x8, #1568768
2bd6168c4:     	add	x8, x8, #2058
2bd6168c8:     	stp	x0, x8, [sp, #16]
2bd6168cc:     	mov	w8, #3
2bd6168d0:     	adrp	x1, #1576960
2bd6168d4:     	add	x1, x1, #1104
2bd6168d8:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd6168dc:     	str	x8, [sp, #48]
2bd6168e0:     	adrp	x8, #1576960
2bd6168e4:     	add	x8, x8, #1289
2bd6168e8:     	mov	w9, #2542
2bd6168ec:     	stp	x9, x8, [sp, #32]
2bd6168f0:     	adrp	x8, #1568768
2bd6168f4:     	add	x8, x8, #2058
2bd6168f8:     	stp	x0, x8, [sp, #16]
2bd6168fc:     	mov	w8, #3
2bd616900:     	adrp	x1, #1576960
2bd616904:     	add	x1, x1, #1336
2bd616908:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd61690c:     	mov	w9, #1
2bd616910:     	str	w9, [x19, #2112]
2bd616914:     	ldr	w9, [x19, #2116]
2bd616918:     	cmp	w9, #1
2bd61691c:     	b.ge	0x2bd616970 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29fc>
2bd616920:     	b	0x2bd616a24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ab0>
2bd616924:     	mov	w9, #2164
2bd616928:     	b	0x2bd615a10 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1a9c>
2bd61692c:     	mov	w11, #1
2bd616930:     	str	w11, [x19, #2112]
2bd616934:     	ldr	w10, [x19, #2116]
2bd616938:     	cmn	w10, #1
2bd61693c:     	b.ne	0x2bd61695c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29e8>
2bd616940:     	cmp	w9, #1
2bd616944:     	b.lt	0x2bd61695c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29e8>
2bd616948:     	ldr	w9, [x19, #2460]
2bd61694c:     	cmp	w9, #2
2bd616950:     	b.ne	0x2bd61695c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x29e8>
2bd616954:     	mov	w9, #5
2bd616958:     	str	w9, [x19, #2116]
2bd61695c:     	ldr	w9, [x19, #2116]
2bd616960:     	cmp	w9, #1
2bd616964:     	b.lt	0x2bd616a24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ab0>
2bd616968:     	cmp	w11, #1
2bd61696c:     	b.ne	0x2bd616a24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ab0>
2bd616970:     	mov	w0, #16
2bd616974:     	mov	w1, #5
2bd616978:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61697c:     	cbz	w0, 0x2bd616a18 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2aa4>
2bd616980:     	mov	w0, #16
2bd616984:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616988:     	mov	x22, x0
2bd61698c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616990:     	mov	x21, x0
2bd616994:     	mov	w0, #5
2bd616998:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61699c:     	ldr	x8, [x19, #16]
2bd6169a0:     	ldr	w9, [x19, #2112]
2bd6169a4:     	ldr	w10, [x19, #2116]
2bd6169a8:     	cbz	w22, 0x2bd6169f4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2a80>
2bd6169ac:     	stp	x9, x10, [sp, #32]
2bd6169b0:     	stp	x0, x8, [sp, #16]
2bd6169b4:     	mov	w22, #16
2bd6169b8:     	stp	x21, x22, [sp]
2bd6169bc:     	adrp	x0, #1576960
2bd6169c0:     	add	x0, x0, #1413
2bd6169c4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6169c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6169cc:     	mov	x21, x0
2bd6169d0:     	mov	w0, #5
2bd6169d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6169d8:     	ldr	x8, [x19, #16]
2bd6169dc:     	ldr	w9, [x19, #2112]
2bd6169e0:     	ldr	w10, [x19, #2116]
2bd6169e4:     	stp	x9, x10, [sp, #32]
2bd6169e8:     	stp	x0, x8, [sp, #16]
2bd6169ec:     	str	x22, [sp, #8]
2bd6169f0:     	b	0x2bd616a04 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2a90>
2bd6169f4:     	stp	x9, x10, [sp, #32]
2bd6169f8:     	stp	x0, x8, [sp, #16]
2bd6169fc:     	mov	w8, #16
2bd616a00:     	str	x8, [sp, #8]
2bd616a04:     	str	x21, [sp]
2bd616a08:     	adrp	x1, #1576960
2bd616a0c:     	add	x1, x1, #1499
2bd616a10:     	mov	w0, #3
2bd616a14:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616a18:     	mov	w8, #-1
2bd616a1c:     	str	w8, [x19, #2116]
2bd616a20:     	ldr	x8, [x19, #1704]
2bd616a24:     	tbz	w8, #10, 0x2bd616a40 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2acc>
2bd616a28:     	ldr	w8, [x19, #88]
2bd616a2c:     	cmp	w8, #8
2bd616a30:     	b.lt	0x2bd616a40 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2acc>
2bd616a34:     	ldr	x8, [x19, #696]
2bd616a38:     	and	x8, x8, #0xfffffffffffffffd
2bd616a3c:     	str	x8, [x19, #696]
2bd616a40:     	ldr	w8, [x19, #2076]
2bd616a44:     	cmp	w8, #1
2bd616a48:     	b.lt	0x2bd616adc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2b68>
2bd616a4c:     	ldrb	w8, [x19, #696]
2bd616a50:     	tbz	w8, #1, 0x2bd616adc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2b68>
2bd616a54:     	mov	w0, #16
2bd616a58:     	mov	w1, #5
2bd616a5c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616a60:     	cbz	w0, 0x2bd616ad0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2b5c>
2bd616a64:     	mov	w0, #16
2bd616a68:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616a6c:     	mov	x22, x0
2bd616a70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616a74:     	mov	x21, x0
2bd616a78:     	mov	w0, #5
2bd616a7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616a80:     	cbz	w22, 0x2bd616ab4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2b40>
2bd616a84:     	mov	w22, #16
2bd616a88:     	stp	x22, x0, [sp, #8]
2bd616a8c:     	str	x21, [sp]
2bd616a90:     	adrp	x0, #1576960
2bd616a94:     	add	x0, x0, #1584
2bd616a98:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616a9c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616aa0:     	mov	x21, x0
2bd616aa4:     	mov	w0, #5
2bd616aa8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616aac:     	stp	x22, x0, [sp, #8]
2bd616ab0:     	b	0x2bd616abc <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2b48>
2bd616ab4:     	mov	w8, #16
2bd616ab8:     	stp	x8, x0, [sp, #8]
2bd616abc:     	str	x21, [sp]
2bd616ac0:     	adrp	x1, #1576960
2bd616ac4:     	add	x1, x1, #1653
2bd616ac8:     	mov	w0, #3
2bd616acc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616ad0:     	ldr	x8, [x19, #696]
2bd616ad4:     	and	x8, x8, #0xfffffffffffffffd
2bd616ad8:     	str	x8, [x19, #696]
2bd616adc:     	ldr	w0, [x19, #5112]
2bd616ae0:     	ldr	w1, [x19, #80]
2bd616ae4:     	ldr	w2, [x19, #32]
2bd616ae8:     	ldr	w4, [x19, #3168]
2bd616aec:     	ldr	w8, [x19, #732]
2bd616af0:     	tst	w8, #0x3c0
2bd616af4:     	cset	w5, ne
2bd616af8:     	ldr	w8, [x19, #2112]
2bd616afc:     	ldrsw	x9, [x19, #748]
2bd616b00:     	ldr	w10, [x19, #752]
2bd616b04:     	add	w10, w10, #15
2bd616b08:     	sbfx	x10, x10, #4, #28
2bd616b0c:     	ldrsw	x11, [x19, #1728]
2bd616b10:     	lsl	x9, x9, #4
2bd616b14:     	add	x9, x9, #240
2bd616b18:     	and	x9, x9, #0xffffffffffffff00
2bd616b1c:     	mul	x9, x9, x11
2bd616b20:     	mul	x9, x9, x10
2bd616b24:     	str	x9, [sp]
2bd616b28:     	add	w7, w8, #1
2bd616b2c:     	mov	w3, #1
2bd616b30:     	mov	x6, x4
2bd616b34:     	bl	0x2bd74e65c <__Z28AVE_Enc_DecideConcurrentModei12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncType12_E_ChromaFmtiS2_ix>
2bd616b38:     	str	w0, [x19, #2088]
2bd616b3c:     	ldrh	w8, [x19, #732]
2bd616b40:     	tst	w8, #0x3c0
2bd616b44:     	b.eq	0x2bd616b70 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2bfc>
2bd616b48:     	cmp	w0, #2
2bd616b4c:     	b.lo	0x2bd616b74 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2c00>
2bd616b50:     	b.ne	0x2bd616b78 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2c04>
2bd616b54:     	ldr	w0, [x19, #5112]
2bd616b58:     	ldr	w1, [x19, #80]
2bd616b5c:     	ldr	w2, [x19, #3168]
2bd616b60:     	ldr	w8, [x19, #2112]
2bd616b64:     	add	w3, w8, #1
2bd616b68:     	bl	0x2bd7682b4 <__Z29AVE_MCTF_DecideConcurrentModei12_E_AVE_DevID12_E_ChromaFmti>
2bd616b6c:     	b	0x2bd616b74 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2c00>
2bd616b70:     	mov	w0, #0
2bd616b74:     	str	w0, [x19, #2068]
2bd616b78:     	ldr	x8, [x19, #696]
2bd616b7c:     	ldr	w9, [x19, #1936]
2bd616b80:     	and	w9, w9, #0xfffeffff
2bd616b84:     	tst	x8, #0x2
2bd616b88:     	mov	w8, #65536
2bd616b8c:     	csel	w8, w8, wzr, eq
2bd616b90:     	orr	w8, w9, w8
2bd616b94:     	str	w8, [x19, #1936]
2bd616b98:     	ldr	w8, [x19, #732]
2bd616b9c:     	orr	w8, w8, #0x3e
2bd616ba0:     	str	w8, [x19, #732]
2bd616ba4:     	ldr	w9, [x19, #2076]
2bd616ba8:     	cbnz	w9, 0x2bd616bb4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2c40>
2bd616bac:     	and	w8, w8, #0xfffffff7
2bd616bb0:     	str	w8, [x19, #732]
2bd616bb4:     	ldr	x8, [x19, #5048]
2bd616bb8:     	ldr	x9, [x19, #1712]
2bd616bbc:     	bic	x8, x9, x8
2bd616bc0:     	ldr	x9, [x20, #1008]
2bd616bc4:     	orr	x8, x9, x8
2bd616bc8:     	ldr	x9, [x20, #1016]
2bd616bcc:     	bic	x8, x8, x9
2bd616bd0:     	str	x8, [x19, #1712]
2bd616bd4:     	ldr	w0, [x19, #1760]
2bd616bd8:     	ldrsb	w1, [x19, #3173]
2bd616bdc:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd616be0:     	cbz	w0, 0x2bd616c78 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2d04>
2bd616be4:     	mov	w0, #3
2bd616be8:     	mov	w1, #4
2bd616bec:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616bf0:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd616bf4:     	mov	w0, #3
2bd616bf8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616bfc:     	mov	x21, x0
2bd616c00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616c04:     	mov	x20, x0
2bd616c08:     	mov	w0, #4
2bd616c0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616c10:     	ldr	w8, [x19, #1760]
2bd616c14:     	cbz	w21, 0x2bd616d1c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2da8>
2bd616c18:     	adrp	x21, #1560576
2bd616c1c:     	add	x21, x21, #1566
2bd616c20:     	mov	w22, #2679
2bd616c24:     	stp	x21, x8, [sp, #40]
2bd616c28:     	adrp	x23, #1568768
2bd616c2c:     	add	x23, x23, #2058
2bd616c30:     	stp	x23, x22, [sp, #24]
2bd616c34:     	str	x0, [sp, #16]
2bd616c38:     	mov	w24, #3
2bd616c3c:     	adrp	x0, #1576960
2bd616c40:     	add	x0, x0, #1721
2bd616c44:     	stp	x20, x24, [sp]
2bd616c48:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616c4c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616c50:     	mov	x20, x0
2bd616c54:     	mov	w0, #4
2bd616c58:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616c5c:     	ldr	w8, [x19, #1760]
2bd616c60:     	stp	x21, x8, [sp, #40]
2bd616c64:     	stp	x23, x22, [sp, #24]
2bd616c68:     	str	x0, [sp, #16]
2bd616c6c:     	adrp	x1, #1576960
2bd616c70:     	add	x1, x1, #1776
2bd616c74:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd616c78:     	ldr	w0, [x19, #1764]
2bd616c7c:     	ldrsb	w1, [x19, #3173]
2bd616c80:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd616c84:     	cbz	w0, 0x2bd616d4c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2dd8>
2bd616c88:     	mov	w0, #3
2bd616c8c:     	mov	w1, #4
2bd616c90:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616c94:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd616c98:     	mov	w0, #3
2bd616c9c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616ca0:     	mov	x21, x0
2bd616ca4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616ca8:     	mov	x20, x0
2bd616cac:     	mov	w0, #4
2bd616cb0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616cb4:     	ldr	w8, [x19, #1764]
2bd616cb8:     	cbz	w21, 0x2bd616df0 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2e7c>
2bd616cbc:     	adrp	x21, #1560576
2bd616cc0:     	add	x21, x21, #1566
2bd616cc4:     	mov	w22, #2686
2bd616cc8:     	stp	x21, x8, [sp, #40]
2bd616ccc:     	adrp	x23, #1568768
2bd616cd0:     	add	x23, x23, #2058
2bd616cd4:     	stp	x23, x22, [sp, #24]
2bd616cd8:     	str	x0, [sp, #16]
2bd616cdc:     	mov	w24, #3
2bd616ce0:     	adrp	x0, #1576960
2bd616ce4:     	add	x0, x0, #1830
2bd616ce8:     	stp	x20, x24, [sp]
2bd616cec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616cf0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616cf4:     	mov	x20, x0
2bd616cf8:     	mov	w0, #4
2bd616cfc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616d00:     	ldr	w8, [x19, #1764]
2bd616d04:     	stp	x21, x8, [sp, #40]
2bd616d08:     	stp	x23, x22, [sp, #24]
2bd616d0c:     	str	x0, [sp, #16]
2bd616d10:     	adrp	x1, #1576960
2bd616d14:     	add	x1, x1, #1885
2bd616d18:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd616d1c:     	str	x8, [sp, #48]
2bd616d20:     	adrp	x8, #1560576
2bd616d24:     	add	x8, x8, #1566
2bd616d28:     	mov	w9, #2679
2bd616d2c:     	stp	x9, x8, [sp, #32]
2bd616d30:     	adrp	x8, #1568768
2bd616d34:     	add	x8, x8, #2058
2bd616d38:     	stp	x0, x8, [sp, #16]
2bd616d3c:     	mov	w8, #3
2bd616d40:     	adrp	x1, #1576960
2bd616d44:     	add	x1, x1, #1776
2bd616d48:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd616d4c:     	ldr	w0, [x19, #1768]
2bd616d50:     	ldrsb	w1, [x19, #3173]
2bd616d54:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd616d58:     	cbz	w0, 0x2bd616e20 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2eac>
2bd616d5c:     	mov	w0, #3
2bd616d60:     	mov	w1, #4
2bd616d64:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616d68:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd616d6c:     	mov	w0, #3
2bd616d70:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616d74:     	mov	x21, x0
2bd616d78:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616d7c:     	mov	x20, x0
2bd616d80:     	mov	w0, #4
2bd616d84:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616d88:     	ldr	w8, [x19, #1768]
2bd616d8c:     	cbz	w21, 0x2bd616ef4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2f80>
2bd616d90:     	adrp	x21, #1560576
2bd616d94:     	add	x21, x21, #1566
2bd616d98:     	mov	w22, #2693
2bd616d9c:     	stp	x21, x8, [sp, #40]
2bd616da0:     	adrp	x23, #1568768
2bd616da4:     	add	x23, x23, #2058
2bd616da8:     	stp	x23, x22, [sp, #24]
2bd616dac:     	str	x0, [sp, #16]
2bd616db0:     	mov	w24, #3
2bd616db4:     	adrp	x0, #1576960
2bd616db8:     	add	x0, x0, #1939
2bd616dbc:     	stp	x20, x24, [sp]
2bd616dc0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616dc4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616dc8:     	mov	x20, x0
2bd616dcc:     	mov	w0, #4
2bd616dd0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616dd4:     	ldr	w8, [x19, #1768]
2bd616dd8:     	stp	x21, x8, [sp, #40]
2bd616ddc:     	stp	x23, x22, [sp, #24]
2bd616de0:     	str	x0, [sp, #16]
2bd616de4:     	adrp	x1, #1576960
2bd616de8:     	add	x1, x1, #1994
2bd616dec:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd616df0:     	str	x8, [sp, #48]
2bd616df4:     	adrp	x8, #1560576
2bd616df8:     	add	x8, x8, #1566
2bd616dfc:     	mov	w9, #2686
2bd616e00:     	stp	x9, x8, [sp, #32]
2bd616e04:     	adrp	x8, #1568768
2bd616e08:     	add	x8, x8, #2058
2bd616e0c:     	stp	x0, x8, [sp, #16]
2bd616e10:     	mov	w8, #3
2bd616e14:     	adrp	x1, #1576960
2bd616e18:     	add	x1, x1, #1885
2bd616e1c:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd616e20:     	ldr	w0, [x19, #80]
2bd616e24:     	ldr	w3, [x19, #748]
2bd616e28:     	ldr	w4, [x19, #752]
2bd616e2c:     	ldr	w8, [x19, #1960]
2bd616e30:     	cmp	w8, #1
2bd616e34:     	cset	w5, ne
2bd616e38:     	mov	w1, #1
2bd616e3c:     	mov	w2, #1
2bd616e40:     	bl	0x2bd61d5d8 <__Z23AVE_Enc_CheckResolution12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypeiii>
2bd616e44:     	cbz	w0, 0x2bd616f24 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2fb0>
2bd616e48:     	mov	w0, #3
2bd616e4c:     	mov	w1, #4
2bd616e50:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd616e54:     	cbz	w0, 0x2bd616fc8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3054>
2bd616e58:     	mov	w0, #3
2bd616e5c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd616e60:     	mov	x21, x0
2bd616e64:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616e68:     	mov	x20, x0
2bd616e6c:     	mov	w0, #4
2bd616e70:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616e74:     	ldr	w8, [x19, #748]
2bd616e78:     	ldr	w9, [x19, #752]
2bd616e7c:     	ldr	w10, [x19, #1960]
2bd616e80:     	cbz	w21, 0x2bd616f88 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3014>
2bd616e84:     	stp	x9, x10, [sp, #56]
2bd616e88:     	adrp	x21, #1560576
2bd616e8c:     	add	x21, x21, #1566
2bd616e90:     	mov	w22, #2705
2bd616e94:     	stp	x21, x8, [sp, #40]
2bd616e98:     	adrp	x23, #1568768
2bd616e9c:     	add	x23, x23, #2058
2bd616ea0:     	stp	x23, x22, [sp, #24]
2bd616ea4:     	str	x0, [sp, #16]
2bd616ea8:     	mov	w24, #3
2bd616eac:     	adrp	x0, #1576960
2bd616eb0:     	add	x0, x0, #2048
2bd616eb4:     	stp	x20, x24, [sp]
2bd616eb8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd616ebc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd616ec0:     	mov	x20, x0
2bd616ec4:     	mov	w0, #4
2bd616ec8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd616ecc:     	ldr	w8, [x19, #748]
2bd616ed0:     	ldr	w9, [x19, #752]
2bd616ed4:     	ldr	w10, [x19, #1960]
2bd616ed8:     	stp	x9, x10, [sp, #56]
2bd616edc:     	stp	x21, x8, [sp, #40]
2bd616ee0:     	stp	x23, x22, [sp, #24]
2bd616ee4:     	str	x0, [sp, #16]
2bd616ee8:     	adrp	x1, #1576960
2bd616eec:     	add	x1, x1, #2118
2bd616ef0:     	b	0x2bd614f9c <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x1028>
2bd616ef4:     	str	x8, [sp, #48]
2bd616ef8:     	adrp	x8, #1560576
2bd616efc:     	add	x8, x8, #1566
2bd616f00:     	mov	w9, #2693
2bd616f04:     	stp	x9, x8, [sp, #32]
2bd616f08:     	adrp	x8, #1568768
2bd616f0c:     	add	x8, x8, #2058
2bd616f10:     	stp	x0, x8, [sp, #16]
2bd616f14:     	mov	w8, #3
2bd616f18:     	adrp	x1, #1576960
2bd616f1c:     	add	x1, x1, #1994
2bd616f20:     	b	0x2bd616fb8 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3044>
2bd616f24:     	ldr	w8, [x19, #3852]
2bd616f28:     	cmp	w8, #1
2bd616f2c:     	b.lt	0x2bd616f68 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ff4>
2bd616f30:     	ldr	w8, [x19, #2588]
2bd616f34:     	cmp	w8, #1
2bd616f38:     	b.lt	0x2bd616f68 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ff4>
2bd616f3c:     	ldr	w9, [x19, #1728]
2bd616f40:     	cmp	w8, w9
2bd616f44:     	b.gt	0x2bd616f68 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x2ff4>
2bd616f48:     	str	wzr, [x19, #1944]
2bd616f4c:     	udiv	w8, w9, w8
2bd616f50:     	str	w8, [x19, #1948]
2bd616f54:     	adrp	x8, #1400832
2bd616f58:     	ldr	d0, [x8, #3648]
2bd616f5c:     	str	d0, [x19, #1952]
2bd616f60:     	mov	w8, #1
2bd616f64:     	str	w8, [x19, #1984]
2bd616f68:     	ldr	x8, [x19, #1736]
2bd616f6c:     	tbnz	x8, #34, 0x2bd616f78 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x3004>
2bd616f70:     	mov	w21, #0
2bd616f74:     	b	0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd616f78:     	mov	w21, #0
2bd616f7c:     	and	x8, x8, #0xfffffffffffffff7
2bd616f80:     	str	x8, [x19, #1736]
2bd616f84:     	b	0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>
2bd616f88:     	stp	x9, x10, [sp, #56]
2bd616f8c:     	str	x8, [sp, #48]
2bd616f90:     	adrp	x8, #1560576
2bd616f94:     	add	x8, x8, #1566
2bd616f98:     	mov	w9, #2705
2bd616f9c:     	stp	x9, x8, [sp, #32]
2bd616fa0:     	adrp	x8, #1568768
2bd616fa4:     	add	x8, x8, #2058
2bd616fa8:     	stp	x0, x8, [sp, #16]
2bd616fac:     	mov	w8, #3
2bd616fb0:     	adrp	x1, #1576960
2bd616fb4:     	add	x1, x1, #2118
2bd616fb8:     	str	x8, [sp, #8]
2bd616fbc:     	str	x20, [sp]
2bd616fc0:     	mov	w0, #3
2bd616fc4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd616fc8:     	mov	w21, #-1001
2bd616fcc:     	b	0x2bd6145b4 <__ZL29AVE_ValidateEncoderParametersP18_S_AVE_Session_AVC+0x640>

