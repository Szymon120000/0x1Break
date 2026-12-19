00000002bd658e94 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>:
2bd658e94:     	hint	#27
2bd658e98:     	sub	sp, sp, #192
2bd658e9c:     	stp	x28, x27, [sp, #96]
2bd658ea0:     	stp	x26, x25, [sp, #112]
2bd658ea4:     	stp	x24, x23, [sp, #128]
2bd658ea8:     	stp	x22, x21, [sp, #144]
2bd658eac:     	stp	x20, x19, [sp, #160]
2bd658eb0:     	stp	x29, x30, [sp, #176]
2bd658eb4:     	add	x29, sp, #176
2bd658eb8:     	mov	x21, x2
2bd658ebc:     	mov	x20, x1
2bd658ec0:     	mov	x19, x0
2bd658ec4:     	mov	w8, #336
2bd658ec8:     	str	x8, [sp, #88]
2bd658ecc:     	mov	w0, #35
2bd658ed0:     	mov	w1, #6
2bd658ed4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658ed8:     	cbz	w0, 0x2bd658f78 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xe4>
2bd658edc:     	mov	w0, #35
2bd658ee0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658ee4:     	mov	x23, x0
2bd658ee8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658eec:     	mov	x22, x0
2bd658ef0:     	mov	w0, #6
2bd658ef4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658ef8:     	cbz	w23, 0x2bd658f4c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xb8>
2bd658efc:     	stp	x20, x21, [sp, #40]
2bd658f00:     	adrp	x23, #1585152
2bd658f04:     	add	x23, x23, #2781
2bd658f08:     	stp	x23, x19, [sp, #24]
2bd658f0c:     	str	x0, [sp, #16]
2bd658f10:     	mov	w24, #35
2bd658f14:     	adrp	x0, #1286144
2bd658f18:     	add	x0, x0, #2344
2bd658f1c:     	stp	x22, x24, [sp]
2bd658f20:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658f24:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658f28:     	mov	x22, x0
2bd658f2c:     	mov	w0, #6
2bd658f30:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658f34:     	stp	x20, x21, [sp, #40]
2bd658f38:     	stp	x23, x19, [sp, #24]
2bd658f3c:     	stp	x24, x0, [sp, #8]
2bd658f40:     	adrp	x1, #1286144
2bd658f44:     	add	x1, x1, #2407
2bd658f48:     	b	0x2bd658f6c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xd8>
2bd658f4c:     	stp	x20, x21, [sp, #40]
2bd658f50:     	adrp	x8, #1585152
2bd658f54:     	add	x8, x8, #2781
2bd658f58:     	stp	x8, x19, [sp, #24]
2bd658f5c:     	mov	w8, #35
2bd658f60:     	adrp	x1, #1286144
2bd658f64:     	add	x1, x1, #2407
2bd658f68:     	stp	x8, x0, [sp, #8]
2bd658f6c:     	str	x22, [sp]
2bd658f70:     	mov	w0, #3
2bd658f74:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658f78:     	cbz	x19, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f7c:     	cbz	x20, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f80:     	cbz	x21, 0x2bd6590a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x214>
2bd658f84:     	ldp	x2, x3, [x20]
2bd658f88:     	ldr	x4, [x20, #16]
2bd658f8c:     	mov	w23, #44
2bd658f90:     	movk	w23, #11174, lsl #16
2bd658f94:     	mov	w0, #44
2bd658f98:     	movk	w0, #11174, lsl #16
2bd658f9c:     	mov	w1, #7
2bd658fa0:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd658fa4:     	add	x5, sp, #88
2bd658fa8:     	mov	x0, x19
2bd658fac:     	mov	w1, #5
2bd658fb0:     	mov	x2, x20
2bd658fb4:     	mov	w3, #11288
2bd658fb8:     	movk	w3, #1, lsl #16
2bd658fbc:     	mov	x4, x21
2bd658fc0:     	bl	0x2c0100660 <_vsnprintf+0x2c0100660>
2bd658fc4:     	mov	x24, x0
2bd658fc8:     	bl	0x2bd5faf78 <__Z20AVE_IOReturn2RetCodei>
2bd658fcc:     	mov	x22, x0
2bd658fd0:     	ldp	x2, x3, [x20]
2bd658fd4:     	sxtw	x4, w22
2bd658fd8:     	add	w0, w23, #4
2bd658fdc:     	mov	w1, #7
2bd658fe0:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd658fe4:     	cbz	w22, 0x2bd659150 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2bc>
2bd658fe8:     	mov	w23, #4
2bd658fec:     	mov	w0, #35
2bd658ff0:     	mov	w1, #4
2bd658ff4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658ff8:     	cbz	w0, 0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd658ffc:     	mov	w0, #35
2bd659000:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd659004:     	mov	x25, x0
2bd659008:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65900c:     	mov	x23, x0
2bd659010:     	mov	w0, #4
2bd659014:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659018:     	cbz	w25, 0x2bd659348 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x4b4>
2bd65901c:     	mov	x26, x22
2bd659020:     	stp	x24, x26, [sp, #72]
2bd659024:     	stp	x20, x21, [sp, #56]
2bd659028:     	adrp	x8, #1282048
2bd65902c:     	add	x8, x8, #3586
2bd659030:     	mov	w9, #375
2bd659034:     	stp	x8, x19, [sp, #40]
2bd659038:     	adrp	x27, #1581056
2bd65903c:     	add	x27, x27, #2781
2bd659040:     	stp	x27, x9, [sp, #24]
2bd659044:     	str	x0, [sp, #16]
2bd659048:     	mov	w28, #35
2bd65904c:     	adrp	x0, #1581056
2bd659050:     	add	x0, x0, #2794
2bd659054:     	stp	x23, x28, [sp]
2bd659058:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65905c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659060:     	mov	x25, x0
2bd659064:     	mov	w23, #4
2bd659068:     	mov	w0, #4
2bd65906c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659070:     	stp	x24, x26, [sp, #72]
2bd659074:     	stp	x20, x21, [sp, #56]
2bd659078:     	adrp	x8, #1282048
2bd65907c:     	add	x8, x8, #3586
2bd659080:     	stp	x8, x19, [sp, #40]
2bd659084:     	mov	w8, #375
2bd659088:     	stp	x27, x8, [sp, #24]
2bd65908c:     	stp	x28, x0, [sp, #8]
2bd659090:     	adrp	x1, #1581056
2bd659094:     	add	x1, x1, #2853
2bd659098:     	str	x25, [sp]
2bd65909c:     	mov	w0, #3
2bd6590a0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6590a4:     	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd6590a8:     	mov	w23, #4
2bd6590ac:     	mov	w0, #35
2bd6590b0:     	mov	w1, #4
2bd6590b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6590b8:     	cbz	w0, 0x2bd6591a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x314>
2bd6590bc:     	mov	w0, #35
2bd6590c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6590c4:     	mov	x23, x0
2bd6590c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6590cc:     	mov	x22, x0
2bd6590d0:     	mov	w0, #4
2bd6590d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6590d8:     	cbz	w23, 0x2bd659168 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2d4>
2bd6590dc:     	stp	x20, x21, [sp, #56]
2bd6590e0:     	adrp	x24, #1581056
2bd6590e4:     	add	x24, x24, #1825
2bd6590e8:     	mov	w25, #362
2bd6590ec:     	stp	x24, x19, [sp, #40]
2bd6590f0:     	adrp	x26, #1581056
2bd6590f4:     	add	x26, x26, #2781
2bd6590f8:     	stp	x26, x25, [sp, #24]
2bd6590fc:     	str	x0, [sp, #16]
2bd659100:     	mov	w27, #35
2bd659104:     	adrp	x0, #1282048
2bd659108:     	add	x0, x0, #2441
2bd65910c:     	stp	x22, x27, [sp]
2bd659110:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659114:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659118:     	mov	x22, x0
2bd65911c:     	mov	w23, #4
2bd659120:     	mov	w0, #4
2bd659124:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659128:     	stp	x20, x21, [sp, #56]
2bd65912c:     	stp	x24, x19, [sp, #40]
2bd659130:     	stp	x26, x25, [sp, #24]
2bd659134:     	stp	x27, x0, [sp, #8]
2bd659138:     	adrp	x1, #1282048
2bd65913c:     	add	x1, x1, #2527
2bd659140:     	str	x22, [sp]
2bd659144:     	mov	w0, #3
2bd659148:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65914c:     	b	0x2bd6591a8 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x314>
2bd659150:     	ldr	x8, [sp, #88]
2bd659154:     	cmp	x8, #335
2bd659158:     	b.ls	0x2bd65928c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3f8>
2bd65915c:     	mov	w22, #0
2bd659160:     	mov	w23, #6
2bd659164:     	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd659168:     	stp	x20, x21, [sp, #56]
2bd65916c:     	adrp	x8, #1581056
2bd659170:     	add	x8, x8, #1825
2bd659174:     	mov	w9, #362
2bd659178:     	stp	x8, x19, [sp, #40]
2bd65917c:     	adrp	x8, #1581056
2bd659180:     	add	x8, x8, #2781
2bd659184:     	stp	x8, x9, [sp, #24]
2bd659188:     	mov	w8, #35
2bd65918c:     	adrp	x1, #1282048
2bd659190:     	add	x1, x1, #2527
2bd659194:     	stp	x8, x0, [sp, #8]
2bd659198:     	str	x22, [sp]
2bd65919c:     	mov	w0, #3
2bd6591a0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6591a4:     	mov	w23, #4
2bd6591a8:     	mov	w22, #-1001
2bd6591ac:     	mov	w0, #35
2bd6591b0:     	mov	x1, x23
2bd6591b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6591b8:     	cbz	w0, 0x2bd659268 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3d4>
2bd6591bc:     	mov	w0, #35
2bd6591c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6591c4:     	mov	x25, x0
2bd6591c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6591cc:     	mov	x24, x0
2bd6591d0:     	mov	x0, x23
2bd6591d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6591d8:     	cbz	w25, 0x2bd659234 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3a0>
2bd6591dc:     	mov	x25, x22
2bd6591e0:     	stp	x21, x25, [sp, #48]
2bd6591e4:     	stp	x19, x20, [sp, #32]
2bd6591e8:     	adrp	x26, #1581056
2bd6591ec:     	add	x26, x26, #2781
2bd6591f0:     	stp	x0, x26, [sp, #16]
2bd6591f4:     	mov	w27, #35
2bd6591f8:     	adrp	x0, #1282048
2bd6591fc:     	add	x0, x0, #2579
2bd659200:     	stp	x24, x27, [sp]
2bd659204:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659208:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65920c:     	mov	x24, x0
2bd659210:     	mov	x0, x23
2bd659214:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659218:     	stp	x21, x25, [sp, #48]
2bd65921c:     	stp	x19, x20, [sp, #32]
2bd659220:     	stp	x0, x26, [sp, #16]
2bd659224:     	adrp	x1, #1282048
2bd659228:     	add	x1, x1, #2616
2bd65922c:     	str	x27, [sp, #8]
2bd659230:     	b	0x2bd65925c <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3c8>
2bd659234:     	mov	x8, x22
2bd659238:     	stp	x21, x8, [sp, #48]
2bd65923c:     	stp	x19, x20, [sp, #32]
2bd659240:     	adrp	x8, #1581056
2bd659244:     	add	x8, x8, #2781
2bd659248:     	stp	x0, x8, [sp, #16]
2bd65924c:     	mov	w8, #35
2bd659250:     	adrp	x1, #1282048
2bd659254:     	add	x1, x1, #2616
2bd659258:     	str	x8, [sp, #8]
2bd65925c:     	str	x24, [sp]
2bd659260:     	mov	w0, #3
2bd659264:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659268:     	mov	x0, x22
2bd65926c:     	ldp	x29, x30, [sp, #176]
2bd659270:     	ldp	x20, x19, [sp, #160]
2bd659274:     	ldp	x22, x21, [sp, #144]
2bd659278:     	ldp	x24, x23, [sp, #128]
2bd65927c:     	ldp	x26, x25, [sp, #112]
2bd659280:     	ldp	x28, x27, [sp, #96]
2bd659284:     	add	sp, sp, #192
2bd659288:     	<unknown>
2bd65928c:     	mov	w23, #4
2bd659290:     	mov	w0, #35
2bd659294:     	mov	w1, #4
2bd659298:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65929c:     	cbz	w0, 0x2bd6593dc <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x548>
2bd6592a0:     	mov	w0, #35
2bd6592a4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6592a8:     	mov	x23, x0
2bd6592ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6592b0:     	mov	x22, x0
2bd6592b4:     	mov	w0, #4
2bd6592b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6592bc:     	ldr	w8, [sp, #88]
2bd6592c0:     	cbz	w23, 0x2bd659394 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x500>
2bd6592c4:     	mov	w24, #336
2bd6592c8:     	stp	x8, x24, [sp, #72]
2bd6592cc:     	stp	x20, x21, [sp, #56]
2bd6592d0:     	adrp	x25, #1581056
2bd6592d4:     	add	x25, x25, #2911
2bd6592d8:     	mov	w26, #379
2bd6592dc:     	stp	x25, x19, [sp, #40]
2bd6592e0:     	adrp	x27, #1581056
2bd6592e4:     	add	x27, x27, #2781
2bd6592e8:     	stp	x27, x26, [sp, #24]
2bd6592ec:     	str	x0, [sp, #16]
2bd6592f0:     	mov	w28, #35
2bd6592f4:     	adrp	x0, #1581056
2bd6592f8:     	add	x0, x0, #1997
2bd6592fc:     	stp	x22, x28, [sp]
2bd659300:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd659304:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd659308:     	mov	x22, x0
2bd65930c:     	mov	w23, #4
2bd659310:     	mov	w0, #4
2bd659314:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd659318:     	ldr	x8, [sp, #88]
2bd65931c:     	stp	x8, x24, [sp, #72]
2bd659320:     	stp	x20, x21, [sp, #56]
2bd659324:     	stp	x25, x19, [sp, #40]
2bd659328:     	stp	x27, x26, [sp, #24]
2bd65932c:     	stp	x28, x0, [sp, #8]
2bd659330:     	adrp	x1, #1581056
2bd659334:     	add	x1, x1, #2103
2bd659338:     	str	x22, [sp]
2bd65933c:     	mov	w0, #3
2bd659340:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd659344:     	b	0x2bd6593dc <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x548>
2bd659348:     	mov	x8, x22
2bd65934c:     	stp	x24, x8, [sp, #72]
2bd659350:     	stp	x20, x21, [sp, #56]
2bd659354:     	adrp	x8, #1282048
2bd659358:     	add	x8, x8, #3586
2bd65935c:     	mov	w9, #375
2bd659360:     	stp	x8, x19, [sp, #40]
2bd659364:     	adrp	x8, #1581056
2bd659368:     	add	x8, x8, #2781
2bd65936c:     	stp	x8, x9, [sp, #24]
2bd659370:     	mov	w8, #35
2bd659374:     	adrp	x1, #1581056
2bd659378:     	add	x1, x1, #2853
2bd65937c:     	stp	x8, x0, [sp, #8]
2bd659380:     	str	x23, [sp]
2bd659384:     	mov	w0, #3
2bd659388:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65938c:     	mov	w23, #4
2bd659390:     	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>
2bd659394:     	mov	w9, #336
2bd659398:     	stp	x8, x9, [sp, #72]
2bd65939c:     	stp	x20, x21, [sp, #56]
2bd6593a0:     	adrp	x8, #1581056
2bd6593a4:     	add	x8, x8, #2911
2bd6593a8:     	mov	w9, #379
2bd6593ac:     	stp	x8, x19, [sp, #40]
2bd6593b0:     	adrp	x8, #1581056
2bd6593b4:     	add	x8, x8, #2781
2bd6593b8:     	stp	x8, x9, [sp, #24]
2bd6593bc:     	mov	w8, #35
2bd6593c0:     	adrp	x1, #1581056
2bd6593c4:     	add	x1, x1, #2103
2bd6593c8:     	stp	x8, x0, [sp, #8]
2bd6593cc:     	str	x22, [sp]
2bd6593d0:     	mov	w0, #3
2bd6593d4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6593d8:     	mov	w23, #4
2bd6593dc:     	mov	w22, #-1015
2bd6593e0:     	b	0x2bd6591ac <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x318>

