00000002bd61a284 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>:
2bd61a284:     	hint	#27
2bd61a288:     	sub	sp, sp, #192
2bd61a28c:     	stp	x28, x27, [sp, #96]
2bd61a290:     	stp	x26, x25, [sp, #112]
2bd61a294:     	stp	x24, x23, [sp, #128]
2bd61a298:     	stp	x22, x21, [sp, #144]
2bd61a29c:     	stp	x20, x19, [sp, #160]
2bd61a2a0:     	stp	x29, x30, [sp, #176]
2bd61a2a4:     	add	x29, sp, #176
2bd61a2a8:     	mov	x21, x2
2bd61a2ac:     	mov	x20, x1
2bd61a2b0:     	mov	x19, x0
2bd61a2b4:     	mov	w0, #36
2bd61a2b8:     	mov	w1, #6
2bd61a2bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a2c0:     	cbz	w0, 0x2bd61a394 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x110>
2bd61a2c4:     	mov	w0, #36
2bd61a2c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a2cc:     	mov	x23, x0
2bd61a2d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a2d4:     	mov	x22, x0
2bd61a2d8:     	mov	w0, #6
2bd61a2dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a2e0:     	ldr	x8, [x19]
2bd61a2e4:     	ldr	x9, [x19, #40]
2bd61a2e8:     	cbz	w23, 0x2bd61a358 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xd4>
2bd61a2ec:     	stp	x20, x21, [sp, #64]
2bd61a2f0:     	stp	x8, x9, [sp, #48]
2bd61a2f4:     	adrp	x23, #1720320
2bd61a2f8:     	add	x23, x23, #2185
2bd61a2fc:     	stp	x23, x19, [sp, #32]
2bd61a300:     	adrp	x24, #1724416
2bd61a304:     	add	x24, x24, #2408
2bd61a308:     	stp	x0, x24, [sp, #16]
2bd61a30c:     	mov	w25, #36
2bd61a310:     	adrp	x0, #1720320
2bd61a314:     	add	x0, x0, #943
2bd61a318:     	stp	x22, x25, [sp]
2bd61a31c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a320:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a324:     	mov	x22, x0
2bd61a328:     	mov	w0, #6
2bd61a32c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a330:     	ldr	x8, [x19]
2bd61a334:     	ldr	x9, [x19, #40]
2bd61a338:     	stp	x20, x21, [sp, #64]
2bd61a33c:     	stp	x8, x9, [sp, #48]
2bd61a340:     	stp	x23, x19, [sp, #32]
2bd61a344:     	stp	x0, x24, [sp, #16]
2bd61a348:     	adrp	x1, #1720320
2bd61a34c:     	add	x1, x1, #990
2bd61a350:     	str	x25, [sp, #8]
2bd61a354:     	b	0x2bd61a388 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x104>
2bd61a358:     	stp	x20, x21, [sp, #64]
2bd61a35c:     	stp	x8, x9, [sp, #48]
2bd61a360:     	adrp	x8, #1720320
2bd61a364:     	add	x8, x8, #2185
2bd61a368:     	stp	x8, x19, [sp, #32]
2bd61a36c:     	adrp	x8, #1724416
2bd61a370:     	add	x8, x8, #2408
2bd61a374:     	stp	x0, x8, [sp, #16]
2bd61a378:     	mov	w8, #36
2bd61a37c:     	adrp	x1, #1720320
2bd61a380:     	add	x1, x1, #990
2bd61a384:     	str	x8, [sp, #8]
2bd61a388:     	str	x22, [sp]
2bd61a38c:     	mov	w0, #3
2bd61a390:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a394:     	cbz	x20, 0x2bd61a47c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x1f8>
2bd61a398:     	cbz	x21, 0x2bd61a47c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x1f8>
2bd61a39c:     	ldr	x0, [x19, #40]
2bd61a3a0:     	mov	x1, x20
2bd61a3a4:     	mov	x2, x21
2bd61a3a8:     	bl	0x2bd61a6f8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>
2bd61a3ac:     	mov	x22, x0
2bd61a3b0:     	cbz	w0, 0x2bd61a53c <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2b8>
2bd61a3b4:     	mov	w23, #4
2bd61a3b8:     	mov	w0, #36
2bd61a3bc:     	mov	w1, #4
2bd61a3c0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a3c4:     	cbz	w0, 0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a3c8:     	mov	w0, #36
2bd61a3cc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a3d0:     	mov	x24, x0
2bd61a3d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a3d8:     	mov	x23, x0
2bd61a3dc:     	mov	w0, #4
2bd61a3e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a3e4:     	ldr	x8, [x19]
2bd61a3e8:     	cbz	w24, 0x2bd61a6a4 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x420>
2bd61a3ec:     	stp	x21, x22, [sp, #80]
2bd61a3f0:     	adrp	x9, #1540096
2bd61a3f4:     	add	x9, x9, #3586
2bd61a3f8:     	stp	x8, x20, [sp, #64]
2bd61a3fc:     	stp	x9, x19, [sp, #48]
2bd61a400:     	mov	w26, #792
2bd61a404:     	adrp	x27, #1720320
2bd61a408:     	add	x27, x27, #2185
2bd61a40c:     	stp	x27, x26, [sp, #32]
2bd61a410:     	adrp	x28, #1724416
2bd61a414:     	add	x28, x28, #2408
2bd61a418:     	stp	x0, x28, [sp, #16]
2bd61a41c:     	mov	w25, #36
2bd61a420:     	adrp	x0, #1720320
2bd61a424:     	add	x0, x0, #2195
2bd61a428:     	stp	x23, x25, [sp]
2bd61a42c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a430:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a434:     	mov	x24, x0
2bd61a438:     	mov	w23, #4
2bd61a43c:     	mov	w0, #4
2bd61a440:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a444:     	ldr	x8, [x19]
2bd61a448:     	stp	x21, x22, [sp, #80]
2bd61a44c:     	stp	x8, x20, [sp, #64]
2bd61a450:     	adrp	x8, #1540096
2bd61a454:     	add	x8, x8, #3586
2bd61a458:     	stp	x8, x19, [sp, #48]
2bd61a45c:     	stp	x27, x26, [sp, #32]
2bd61a460:     	stp	x0, x28, [sp, #16]
2bd61a464:     	adrp	x1, #1720320
2bd61a468:     	add	x1, x1, #2260
2bd61a46c:     	stp	x24, x25, [sp]
2bd61a470:     	mov	w0, #3
2bd61a474:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a478:     	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a47c:     	mov	w23, #4
2bd61a480:     	mov	w0, #36
2bd61a484:     	mov	w1, #4
2bd61a488:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a48c:     	cbz	w0, 0x2bd61a590 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x30c>
2bd61a490:     	mov	w0, #36
2bd61a494:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a498:     	mov	x23, x0
2bd61a49c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a4a0:     	mov	x22, x0
2bd61a4a4:     	mov	w0, #4
2bd61a4a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a4ac:     	ldr	x8, [x19]
2bd61a4b0:     	cbz	w23, 0x2bd61a544 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2c0>
2bd61a4b4:     	stp	x20, x21, [sp, #72]
2bd61a4b8:     	adrp	x24, #1720320
2bd61a4bc:     	add	x24, x24, #1869
2bd61a4c0:     	stp	x19, x8, [sp, #56]
2bd61a4c4:     	mov	w25, #788
2bd61a4c8:     	adrp	x26, #1720320
2bd61a4cc:     	add	x26, x26, #2185
2bd61a4d0:     	stp	x25, x24, [sp, #40]
2bd61a4d4:     	adrp	x27, #1724416
2bd61a4d8:     	add	x27, x27, #2408
2bd61a4dc:     	stp	x27, x26, [sp, #24]
2bd61a4e0:     	str	x0, [sp, #16]
2bd61a4e4:     	mov	w28, #36
2bd61a4e8:     	adrp	x0, #1720320
2bd61a4ec:     	add	x0, x0, #1036
2bd61a4f0:     	stp	x22, x28, [sp]
2bd61a4f4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a4f8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a4fc:     	mov	x22, x0
2bd61a500:     	mov	w23, #4
2bd61a504:     	mov	w0, #4
2bd61a508:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a50c:     	ldr	x8, [x19]
2bd61a510:     	stp	x20, x21, [sp, #72]
2bd61a514:     	stp	x19, x8, [sp, #56]
2bd61a518:     	stp	x25, x24, [sp, #40]
2bd61a51c:     	stp	x27, x26, [sp, #24]
2bd61a520:     	stp	x28, x0, [sp, #8]
2bd61a524:     	adrp	x1, #1720320
2bd61a528:     	add	x1, x1, #1132
2bd61a52c:     	str	x22, [sp]
2bd61a530:     	mov	w0, #3
2bd61a534:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a538:     	b	0x2bd61a590 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x30c>
2bd61a53c:     	mov	w23, #6
2bd61a540:     	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>
2bd61a544:     	stp	x20, x21, [sp, #72]
2bd61a548:     	stp	x19, x8, [sp, #56]
2bd61a54c:     	adrp	x8, #1720320
2bd61a550:     	add	x10, x8, #1869
2bd61a554:     	mov	w8, #788
2bd61a558:     	adrp	x9, #1720320
2bd61a55c:     	add	x9, x9, #2185
2bd61a560:     	stp	x8, x10, [sp, #40]
2bd61a564:     	adrp	x8, #1724416
2bd61a568:     	add	x8, x8, #2408
2bd61a56c:     	stp	x8, x9, [sp, #24]
2bd61a570:     	mov	w8, #36
2bd61a574:     	adrp	x1, #1720320
2bd61a578:     	add	x1, x1, #1132
2bd61a57c:     	stp	x8, x0, [sp, #8]
2bd61a580:     	str	x22, [sp]
2bd61a584:     	mov	w0, #3
2bd61a588:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a58c:     	mov	w23, #4
2bd61a590:     	mov	w22, #-1001
2bd61a594:     	mov	w0, #36
2bd61a598:     	mov	x1, x23
2bd61a59c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a5a0:     	cbz	w0, 0x2bd61a680 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3fc>
2bd61a5a4:     	mov	w0, #36
2bd61a5a8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a5ac:     	mov	x25, x0
2bd61a5b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a5b4:     	mov	x24, x0
2bd61a5b8:     	mov	x0, x23
2bd61a5bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a5c0:     	ldr	x8, [x19]
2bd61a5c4:     	ldr	x9, [x19, #40]
2bd61a5c8:     	cbz	w25, 0x2bd61a640 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3bc>
2bd61a5cc:     	mov	x25, x22
2bd61a5d0:     	stp	x21, x25, [sp, #72]
2bd61a5d4:     	stp	x9, x20, [sp, #56]
2bd61a5d8:     	stp	x19, x8, [sp, #40]
2bd61a5dc:     	adrp	x26, #1720320
2bd61a5e0:     	add	x26, x26, #2185
2bd61a5e4:     	adrp	x27, #1724416
2bd61a5e8:     	add	x27, x27, #2408
2bd61a5ec:     	stp	x27, x26, [sp, #24]
2bd61a5f0:     	str	x0, [sp, #16]
2bd61a5f4:     	mov	w28, #36
2bd61a5f8:     	adrp	x0, #1720320
2bd61a5fc:     	add	x0, x0, #1193
2bd61a600:     	stp	x24, x28, [sp]
2bd61a604:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a608:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a60c:     	mov	x24, x0
2bd61a610:     	mov	x0, x23
2bd61a614:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a618:     	ldr	x8, [x19]
2bd61a61c:     	ldr	x9, [x19, #40]
2bd61a620:     	stp	x21, x25, [sp, #72]
2bd61a624:     	stp	x9, x20, [sp, #56]
2bd61a628:     	stp	x19, x8, [sp, #40]
2bd61a62c:     	stp	x27, x26, [sp, #24]
2bd61a630:     	stp	x28, x0, [sp, #8]
2bd61a634:     	adrp	x1, #1720320
2bd61a638:     	add	x1, x1, #1242
2bd61a63c:     	b	0x2bd61a674 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3f0>
2bd61a640:     	mov	x10, x22
2bd61a644:     	stp	x21, x10, [sp, #72]
2bd61a648:     	stp	x9, x20, [sp, #56]
2bd61a64c:     	stp	x19, x8, [sp, #40]
2bd61a650:     	adrp	x8, #1720320
2bd61a654:     	add	x9, x8, #2185
2bd61a658:     	adrp	x8, #1724416
2bd61a65c:     	add	x8, x8, #2408
2bd61a660:     	stp	x8, x9, [sp, #24]
2bd61a664:     	mov	w8, #36
2bd61a668:     	adrp	x1, #1720320
2bd61a66c:     	add	x1, x1, #1242
2bd61a670:     	stp	x8, x0, [sp, #8]
2bd61a674:     	str	x24, [sp]
2bd61a678:     	mov	w0, #3
2bd61a67c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a680:     	mov	x0, x22
2bd61a684:     	ldp	x29, x30, [sp, #176]
2bd61a688:     	ldp	x20, x19, [sp, #160]
2bd61a68c:     	ldp	x22, x21, [sp, #144]
2bd61a690:     	ldp	x24, x23, [sp, #128]
2bd61a694:     	ldp	x26, x25, [sp, #112]
2bd61a698:     	ldp	x28, x27, [sp, #96]
2bd61a69c:     	add	sp, sp, #192
2bd61a6a0:     	<unknown>
2bd61a6a4:     	mov	x9, x22
2bd61a6a8:     	stp	x21, x9, [sp, #80]
2bd61a6ac:     	stp	x8, x20, [sp, #64]
2bd61a6b0:     	adrp	x8, #1540096
2bd61a6b4:     	add	x8, x8, #3586
2bd61a6b8:     	stp	x8, x19, [sp, #48]
2bd61a6bc:     	mov	w8, #792
2bd61a6c0:     	adrp	x9, #1720320
2bd61a6c4:     	add	x9, x9, #2185
2bd61a6c8:     	stp	x9, x8, [sp, #32]
2bd61a6cc:     	adrp	x8, #1724416
2bd61a6d0:     	add	x8, x8, #2408
2bd61a6d4:     	stp	x0, x8, [sp, #16]
2bd61a6d8:     	mov	w8, #36
2bd61a6dc:     	adrp	x1, #1720320
2bd61a6e0:     	add	x1, x1, #2260
2bd61a6e4:     	stp	x23, x8, [sp]
2bd61a6e8:     	mov	w0, #3
2bd61a6ec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a6f0:     	mov	w23, #4
2bd61a6f4:     	b	0x2bd61a594 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x310>

