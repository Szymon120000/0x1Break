
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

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
