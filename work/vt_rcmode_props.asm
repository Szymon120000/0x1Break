
work/vt2701/VideoToolbox:	file format mach-o arm64


Disassembly of section __TEXT,__text:

000000018eaa4300 <_vtCompressionSessionIsPropertySupported>:
18eaa4300:     	hint	#27
18eaa4304:     	sub	sp, sp, #48
18eaa4308:     	stp	x20, x19, [sp, #16]
18eaa430c:     	stp	x29, x30, [sp, #32]
18eaa4310:     	add	x29, sp, #32
18eaa4314:     	mov	x19, x1
18eaa4318:     	str	xzr, [sp, #8]
18eaa431c:     	add	x1, sp, #8
18eaa4320:     	bl	0x18eaa3f74 <_VTCompressionSessionCopySupportedPropertyDictionary>
18eaa4324:     	ldr	x0, [sp, #8]
18eaa4328:     	cbz	x0, 0x18eaa4344 <_vtCompressionSessionIsPropertySupported+0x44>
18eaa432c:     	mov	x1, x19
18eaa4330:     	bl	0x1900cdec0 <_xpc_retain+0x1900cdec0>
18eaa4334:     	mov	x19, x0
18eaa4338:     	ldr	x0, [sp, #8]
18eaa433c:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eaa4340:     	b	0x18eaa4348 <_vtCompressionSessionIsPropertySupported+0x48>
18eaa4344:     	mov	w19, #0
18eaa4348:     	mov	x0, x19
18eaa434c:     	ldp	x29, x30, [sp, #32]
18eaa4350:     	ldp	x20, x19, [sp, #16]
18eaa4354:     	add	sp, sp, #48
18eaa4358:     	<unknown>

000000018eaa435c <_vtCoreAnalyticsSaveUserConfiguredCompressionProperty>:
18eaa435c:     	hint	#27
18eaa4360:     	stp	x22, x21, [sp, #-48]!
18eaa4364:     	stp	x20, x19, [sp, #16]
18eaa4368:     	stp	x29, x30, [sp, #32]
18eaa436c:     	add	x29, sp, #32
18eaa4370:     	mov	x20, x0
18eaa4374:     	ldr	x0, [x2, #952]
18eaa4378:     	cbz	x0, 0x18eaa43bc <_vtCoreAnalyticsSaveUserConfiguredCompressionProperty+0x60>
18eaa437c:     	mov	x21, x2
18eaa4380:     	mov	x19, x1
18eaa4384:     	mov	x1, x20
18eaa4388:     	bl	0x1900ce140 <_xpc_retain+0x1900ce140>
18eaa438c:     	cbz	w0, 0x18eaa43bc <_vtCoreAnalyticsSaveUserConfiguredCompressionProperty+0x60>
18eaa4390:     	ldr	x0, [x21, #960]
18eaa4394:     	mov	x1, x20
18eaa4398:     	mov	x2, x19
18eaa439c:     	ldp	x29, x30, [sp, #32]
18eaa43a0:     	ldp	x20, x19, [sp, #16]
18eaa43a4:     	ldp	x22, x21, [sp], #48
18eaa43a8:     	hint	#31
18eaa43ac:     	eor	x16, x30, x30, lsl #1
18eaa43b0:     	tbz	x16, #62, 0x18eaa43b8 <_vtCoreAnalyticsSaveUserConfiguredCompressionProperty+0x5c>
18eaa43b4:     	brk	#0xc471
18eaa43b8:     	b	0x1900f92d0 <_xpc_retain+0x1900f92d0>
18eaa43bc:     	ldp	x29, x30, [sp, #32]
18eaa43c0:     	ldp	x20, x19, [sp, #16]
18eaa43c4:     	ldp	x22, x21, [sp], #48
18eaa43c8:     	<unknown>

000000018eaa43cc <_vtCompressionSessionIsPropertyHandledByRateControl>:
18eaa43cc:     	hint	#27
18eaa43d0:     	sub	sp, sp, #48
18eaa43d4:     	stp	x20, x19, [sp, #16]
18eaa43d8:     	stp	x29, x30, [sp, #32]
18eaa43dc:     	add	x29, sp, #32
18eaa43e0:     	mov	x19, x1
18eaa43e4:     	str	xzr, [sp, #8]
18eaa43e8:     	ldr	x0, [x0, #880]
18eaa43ec:     	add	x1, sp, #8
18eaa43f0:     	bl	0x18ec50994 <_VTRateControlSessionCopySupportedPropertyDictionary>
18eaa43f4:     	ldr	x0, [sp, #8]
18eaa43f8:     	cbz	x0, 0x18eaa441c <_vtCompressionSessionIsPropertyHandledByRateControl+0x50>
18eaa43fc:     	mov	x1, x19
18eaa4400:     	bl	0x1900cdec0 <_xpc_retain+0x1900cdec0>
18eaa4404:     	cmp	w0, #0
18eaa4408:     	cset	w19, ne
18eaa440c:     	ldr	x0, [sp, #8]
18eaa4410:     	cbz	x0, 0x18eaa4420 <_vtCompressionSessionIsPropertyHandledByRateControl+0x54>
18eaa4414:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eaa4418:     	b	0x18eaa4420 <_vtCompressionSessionIsPropertyHandledByRateControl+0x54>
18eaa441c:     	mov	w19, #0
18eaa4420:     	mov	x0, x19
18eaa4424:     	ldp	x29, x30, [sp, #32]
18eaa4428:     	ldp	x20, x19, [sp, #16]
18eaa442c:     	add	sp, sp, #48
18eaa4430:     	<unknown>

000000018eaa4434 <_vtCompressionSessionIsPropertyHandledByVideoToolbox>:
18eaa4434:     	hint	#27
18eaa4438:     	sub	sp, sp, #48
18eaa443c:     	stp	x20, x19, [sp, #16]
18eaa4440:     	stp	x29, x30, [sp, #32]
18eaa4444:     	add	x29, sp, #32
18eaa4448:     	mov	x19, x0
18eaa444c:     	str	xzr, [sp, #8]
18eaa4450:     	add	x0, sp, #8
18eaa4454:     	bl	0x18eaa4264 <_vtCompressionSessionCopyPropertiesHandledByVideoToolbox>
18eaa4458:     	ldr	x20, [sp, #8]
18eaa445c:     	cbz	x20, 0x18eaa4480 <_vtCompressionSessionIsPropertyHandledByVideoToolbox+0x4c>
18eaa4460:     	mov	x0, x20
18eaa4464:     	mov	x1, x19
18eaa4468:     	bl	0x1900cdec0 <_xpc_retain+0x1900cdec0>
18eaa446c:     	cmp	w0, #0
18eaa4470:     	cset	w19, ne
18eaa4474:     	mov	x0, x20
18eaa4478:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eaa447c:     	b	0x18eaa4484 <_vtCompressionSessionIsPropertyHandledByVideoToolbox+0x50>
18eaa4480:     	mov	w19, #0
18eaa4484:     	mov	x0, x19
18eaa4488:     	ldp	x29, x30, [sp, #32]
18eaa448c:     	ldp	x20, x19, [sp, #16]
18eaa4490:     	add	sp, sp, #48
18eaa4494:     	<unknown>

000000018eaa4498 <_vtCompressionSessionValidatePixelAspectRatio>:
18eaa4498:     	hint	#27
18eaa449c:     	sub	sp, sp, #64
