00000002bd6312ac <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings>:
2bd6312ac:     	hint	#27
2bd6312b0:     	sub	sp, sp, #384
2bd6312b4:     	stp	x28, x27, [sp, #288]
2bd6312b8:     	stp	x26, x25, [sp, #304]
2bd6312bc:     	stp	x24, x23, [sp, #320]
2bd6312c0:     	stp	x22, x21, [sp, #336]
2bd6312c4:     	stp	x20, x19, [sp, #352]
2bd6312c8:     	stp	x29, x30, [sp, #368]
2bd6312cc:     	add	x29, sp, #368
2bd6312d0:     	mov	x21, x1
2bd6312d4:     	mov	x27, x0
2bd6312d8:     	adrp	x8, #178921472
2bd6312dc:     	ldr	x8, [x8, #3984]
2bd6312e0:     	ldr	x8, [x8]
2bd6312e4:     	stur	x8, [x29, #-96]
2bd6312e8:     	mov	w8, #-1
2bd6312ec:     	str	w8, [sp, #140]
2bd6312f0:     	str	xzr, [sp, #128]
2bd6312f4:     	mov	w0, #40
2bd6312f8:     	mov	w1, #7
2bd6312fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631300:     	cbz	w0, 0x2bd631370 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xc4>
2bd631304:     	mov	w0, #40
2bd631308:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63130c:     	mov	x22, x0
2bd631310:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631314:     	mov	x20, x0
2bd631318:     	mov	w0, #7
2bd63131c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631320:     	cbz	w22, 0x2bd631354 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xa8>
2bd631324:     	mov	w22, #40
2bd631328:     	stp	x22, x0, [sp, #8]
2bd63132c:     	str	x20, [sp]
2bd631330:     	adrp	x0, #1736704
2bd631334:     	add	x0, x0, #1822
2bd631338:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63133c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631340:     	mov	x20, x0
2bd631344:     	mov	w0, #7
2bd631348:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63134c:     	stp	x22, x0, [sp, #8]
2bd631350:     	b	0x2bd63135c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb0>
2bd631354:     	mov	w8, #40
2bd631358:     	stp	x8, x0, [sp, #8]
2bd63135c:     	str	x20, [sp]
2bd631360:     	adrp	x1, #1736704
2bd631364:     	add	x1, x1, #1882
2bd631368:     	mov	w0, #3
2bd63136c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631370:     	cbz	x27, 0x2bd631410 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x164>
2bd631374:     	cbz	x21, 0x2bd631490 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1e4>
2bd631378:     	ldrb	w8, [x27, #56]
2bd63137c:     	tbz	w8, #0, 0x2bd631510 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x264>
2bd631380:     	ldr	x8, [x21, #8]
2bd631384:     	cbz	x8, 0x2bd6315c4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x318>
2bd631388:     	ldr	w8, [x27, #8]
2bd63138c:     	cmp	w8, #5
2bd631390:     	b.eq	0x2bd63139c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf0>
2bd631394:     	cmp	w8, #3
2bd631398:     	b.ne	0x2bd63178c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x4e0>
2bd63139c:     	ldr	x8, [x21, #24]
2bd6313a0:     	cbz	x8, 0x2bd6316b8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x40c>
2bd6313a4:     	mov	w0, #40
2bd6313a8:     	mov	w1, #7
2bd6313ac:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6313b0:     	cbz	w0, 0x2bd63178c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x4e0>
2bd6313b4:     	mov	w0, #40
2bd6313b8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6313bc:     	mov	x22, x0
2bd6313c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6313c4:     	mov	x20, x0
2bd6313c8:     	mov	w0, #7
2bd6313cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6313d0:     	ldr	x8, [x21, #24]
2bd6313d4:     	cbz	w22, 0x2bd63176c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x4c0>
2bd6313d8:     	stp	x0, x8, [sp, #16]
2bd6313dc:     	mov	w22, #40
2bd6313e0:     	stp	x20, x22, [sp]
2bd6313e4:     	adrp	x0, #1736704
2bd6313e8:     	add	x0, x0, #3129
2bd6313ec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6313f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6313f4:     	mov	x20, x0
2bd6313f8:     	mov	w0, #7
2bd6313fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631400:     	ldr	x8, [x21, #24]
2bd631404:     	stp	x0, x8, [sp, #16]
2bd631408:     	str	x22, [sp, #8]
2bd63140c:     	b	0x2bd631778 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x4cc>
2bd631410:     	mov	w0, #3
2bd631414:     	mov	w1, #4
2bd631418:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63141c:     	cbz	w0, 0x2bd631a9c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f0>
2bd631420:     	mov	w0, #3
2bd631424:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631428:     	mov	x21, x0
2bd63142c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631430:     	mov	x20, x0
2bd631434:     	mov	w0, #4
2bd631438:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63143c:     	cbz	w21, 0x2bd631590 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x2e4>
2bd631440:     	adrp	x21, #1736704
2bd631444:     	add	x21, x21, #589
2bd631448:     	mov	w22, #1323
2bd63144c:     	stp	x22, x21, [sp, #32]
2bd631450:     	adrp	x23, #1736704
2bd631454:     	add	x23, x23, #2061
2bd631458:     	stp	x0, x23, [sp, #16]
2bd63145c:     	mov	w24, #3
2bd631460:     	stp	x20, x24, [sp]
2bd631464:     	adrp	x0, #1736704
2bd631468:     	add	x0, x0, #1941
2bd63146c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631470:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631474:     	mov	x20, x0
2bd631478:     	mov	w0, #4
2bd63147c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631480:     	stp	x22, x21, [sp, #32]
2bd631484:     	stp	x0, x23, [sp, #16]
2bd631488:     	str	x24, [sp, #8]
2bd63148c:     	b	0x2bd6315b4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x308>
2bd631490:     	mov	w0, #3
2bd631494:     	mov	w1, #4
2bd631498:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63149c:     	cbz	w0, 0x2bd631a9c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f0>
2bd6314a0:     	mov	w0, #3
2bd6314a4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6314a8:     	mov	x21, x0
2bd6314ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6314b0:     	mov	x20, x0
2bd6314b4:     	mov	w0, #4
2bd6314b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6314bc:     	cbz	w21, 0x2bd631644 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x398>
2bd6314c0:     	adrp	x21, #1736704
2bd6314c4:     	add	x21, x21, #2318
2bd6314c8:     	mov	w22, #1324
2bd6314cc:     	stp	x22, x21, [sp, #32]
2bd6314d0:     	adrp	x23, #1736704
2bd6314d4:     	add	x23, x23, #2061
2bd6314d8:     	stp	x0, x23, [sp, #16]
2bd6314dc:     	mov	w24, #3
2bd6314e0:     	stp	x20, x24, [sp]
2bd6314e4:     	adrp	x0, #1736704
2bd6314e8:     	add	x0, x0, #2200
2bd6314ec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6314f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6314f4:     	mov	x20, x0
2bd6314f8:     	mov	w0, #4
2bd6314fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631500:     	stp	x22, x21, [sp, #32]
2bd631504:     	stp	x0, x23, [sp, #16]
2bd631508:     	str	x24, [sp, #8]
2bd63150c:     	b	0x2bd631668 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x3bc>
2bd631510:     	mov	w0, #3
2bd631514:     	mov	w1, #4
2bd631518:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63151c:     	cbz	w0, 0x2bd6316b0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x404>
2bd631520:     	mov	w0, #3
2bd631524:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631528:     	mov	x21, x0
2bd63152c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631530:     	mov	x20, x0
2bd631534:     	mov	w0, #4
2bd631538:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63153c:     	cbz	w21, 0x2bd631678 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x3cc>
2bd631540:     	adrp	x21, #1736704
2bd631544:     	add	x21, x21, #2565
2bd631548:     	mov	w22, #1325
2bd63154c:     	stp	x22, x21, [sp, #32]
2bd631550:     	adrp	x23, #1736704
2bd631554:     	add	x23, x23, #2061
2bd631558:     	stp	x0, x23, [sp, #16]
2bd63155c:     	mov	w24, #3
2bd631560:     	stp	x20, x24, [sp]
2bd631564:     	adrp	x0, #1736704
2bd631568:     	add	x0, x0, #2445
2bd63156c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631570:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631574:     	mov	x20, x0
2bd631578:     	mov	w0, #4
2bd63157c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631580:     	stp	x22, x21, [sp, #32]
2bd631584:     	stp	x0, x23, [sp, #16]
2bd631588:     	str	x24, [sp, #8]
2bd63158c:     	b	0x2bd63169c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x3f0>
2bd631590:     	adrp	x8, #1736704
2bd631594:     	add	x8, x8, #589
2bd631598:     	mov	w9, #1323
2bd63159c:     	stp	x9, x8, [sp, #32]
2bd6315a0:     	adrp	x8, #1736704
2bd6315a4:     	add	x8, x8, #2061
2bd6315a8:     	stp	x0, x8, [sp, #16]
2bd6315ac:     	mov	w8, #3
2bd6315b0:     	str	x8, [sp, #8]
2bd6315b4:     	str	x20, [sp]
2bd6315b8:     	adrp	x1, #1736704
2bd6315bc:     	add	x1, x1, #2081
2bd6315c0:     	b	0x2bd631a94 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7e8>
2bd6315c4:     	mov	w0, #3
2bd6315c8:     	mov	w1, #4
2bd6315cc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6315d0:     	cbz	w0, 0x2bd631a9c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f0>
2bd6315d4:     	mov	w0, #3
2bd6315d8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6315dc:     	mov	x21, x0
2bd6315e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6315e4:     	mov	x20, x0
2bd6315e8:     	mov	w0, #4
2bd6315ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6315f0:     	cbz	w21, 0x2bd631738 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x48c>
2bd6315f4:     	adrp	x21, #1736704
2bd6315f8:     	add	x21, x21, #2808
2bd6315fc:     	mov	w22, #1326
2bd631600:     	stp	x22, x21, [sp, #32]
2bd631604:     	adrp	x23, #1736704
2bd631608:     	add	x23, x23, #2061
2bd63160c:     	stp	x0, x23, [sp, #16]
2bd631610:     	mov	w24, #3
2bd631614:     	stp	x20, x24, [sp]
2bd631618:     	adrp	x0, #1736704
2bd63161c:     	add	x0, x0, #2723
2bd631620:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631624:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631628:     	mov	x20, x0
2bd63162c:     	mov	w0, #4
2bd631630:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631634:     	stp	x22, x21, [sp, #32]
2bd631638:     	stp	x0, x23, [sp, #16]
2bd63163c:     	str	x24, [sp, #8]
2bd631640:     	b	0x2bd63175c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x4b0>
2bd631644:     	adrp	x8, #1736704
2bd631648:     	add	x8, x8, #2318
2bd63164c:     	mov	w9, #1324
2bd631650:     	stp	x9, x8, [sp, #32]
2bd631654:     	adrp	x8, #1736704
2bd631658:     	add	x8, x8, #2061
2bd63165c:     	stp	x0, x8, [sp, #16]
2bd631660:     	mov	w8, #3
2bd631664:     	str	x8, [sp, #8]
2bd631668:     	str	x20, [sp]
2bd63166c:     	adrp	x1, #1736704
2bd631670:     	add	x1, x1, #2328
2bd631674:     	b	0x2bd631a94 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7e8>
2bd631678:     	adrp	x8, #1736704
2bd63167c:     	add	x8, x8, #2565
2bd631680:     	mov	w9, #1325
2bd631684:     	stp	x9, x8, [sp, #32]
2bd631688:     	adrp	x8, #1736704
2bd63168c:     	add	x8, x8, #2061
2bd631690:     	stp	x0, x8, [sp, #16]
2bd631694:     	mov	w8, #3
2bd631698:     	str	x8, [sp, #8]
2bd63169c:     	str	x20, [sp]
2bd6316a0:     	adrp	x1, #1736704
2bd6316a4:     	add	x1, x1, #2604
2bd6316a8:     	mov	w0, #3
2bd6316ac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6316b0:     	mov	w21, #-1011
2bd6316b4:     	b	0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd6316b8:     	mov	w0, #3
2bd6316bc:     	mov	w1, #4
2bd6316c0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6316c4:     	cbz	w0, 0x2bd631a9c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f0>
2bd6316c8:     	mov	w0, #3
2bd6316cc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6316d0:     	mov	x21, x0
2bd6316d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6316d8:     	mov	x20, x0
2bd6316dc:     	mov	w0, #4
2bd6316e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6316e4:     	cbz	w21, 0x2bd631a64 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7b8>
2bd6316e8:     	adrp	x21, #1736704
2bd6316ec:     	add	x21, x21, #3008
2bd6316f0:     	mov	w22, #1331
2bd6316f4:     	stp	x22, x21, [sp, #32]
2bd6316f8:     	adrp	x23, #1736704
2bd6316fc:     	add	x23, x23, #2061
2bd631700:     	stp	x0, x23, [sp, #16]
2bd631704:     	mov	w24, #3
2bd631708:     	stp	x20, x24, [sp]
2bd63170c:     	adrp	x0, #1736704
2bd631710:     	add	x0, x0, #2917
2bd631714:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631718:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63171c:     	mov	x20, x0
2bd631720:     	mov	w0, #4
2bd631724:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631728:     	stp	x22, x21, [sp, #32]
2bd63172c:     	stp	x0, x23, [sp, #16]
2bd631730:     	str	x24, [sp, #8]
2bd631734:     	b	0x2bd631a88 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7dc>
2bd631738:     	adrp	x8, #1736704
2bd63173c:     	add	x8, x8, #2808
2bd631740:     	mov	w9, #1326
2bd631744:     	stp	x9, x8, [sp, #32]
2bd631748:     	adrp	x8, #1736704
2bd63174c:     	add	x8, x8, #2061
2bd631750:     	stp	x0, x8, [sp, #16]
2bd631754:     	mov	w8, #3
2bd631758:     	str	x8, [sp, #8]
2bd63175c:     	str	x20, [sp]
2bd631760:     	adrp	x1, #1736704
2bd631764:     	add	x1, x1, #2833
2bd631768:     	b	0x2bd631a94 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7e8>
2bd63176c:     	stp	x0, x8, [sp, #16]
2bd631770:     	mov	w8, #40
2bd631774:     	str	x8, [sp, #8]
2bd631778:     	str	x20, [sp]
2bd63177c:     	adrp	x1, #1736704
2bd631780:     	add	x1, x1, #3182
2bd631784:     	mov	w0, #3
2bd631788:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63178c:     	str	xzr, [sp, #144]
2bd631790:     	ldr	x0, [x27, #40]
2bd631794:     	add	x2, sp, #144
2bd631798:     	mov	w1, #7528
2bd63179c:     	movk	w1, #1, lsl #16
2bd6317a0:     	bl	0x2bd6588e4 <__ZN7AVE_DAL5AllocEiPm>
2bd6317a4:     	ldr	x0, [x27, #40]
2bd6317a8:     	ldr	x1, [sp, #144]
2bd6317ac:     	add	x2, sp, #140
2bd6317b0:     	bl	0x2bd66498c <__ZN7AVE_DAL8Addr2IdxEmPi>
2bd6317b4:     	ldr	x20, [sp, #144]
2bd6317b8:     	cbz	x20, 0x2bd6318b0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x604>
2bd6317bc:     	mov	w8, #6416
2bd6317c0:     	add	x9, x27, #18, lsl #12
2bd6317c4:     	add	x26, x9, #2656
2bd6317c8:     	add	x25, x27, x8
2bd6317cc:     	add	x0, x20, #8
2bd6317d0:     	mov	w1, #7520
2bd6317d4:     	movk	w1, #1, lsl #16
2bd6317d8:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd6317dc:     	ldr	w8, [sp, #140]
2bd6317e0:     	mov	w9, #7
2bd6317e4:     	stp	w8, w9, [x20]
2bd6317e8:     	ldr	w8, [x27, #60]
2bd6317ec:     	str	w8, [x20, #40]
2bd6317f0:     	ldr	w8, [x21, #188]
2bd6317f4:     	str	w8, [x20, #44]
2bd6317f8:     	ldr	x8, [x26, #8]
2bd6317fc:     	cmp	x8, #0
2bd631800:     	cset	w8, ne
2bd631804:     	strb	w8, [x20, #16]
2bd631808:     	ldr	w8, [x26, #16]
2bd63180c:     	str	w8, [x20, #20]
2bd631810:     	ldr	x8, [x21]
2bd631814:     	str	x8, [x20, #2624]
2bd631818:     	ldr	x8, [x21, #56]
2bd63181c:     	str	x8, [x20, #2672]
2bd631820:     	ldr	x0, [x21, #8]
2bd631824:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631828:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd63182c:     	str	w0, [x20, #2508]
2bd631830:     	ldr	x0, [x21, #16]
2bd631834:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631838:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd63183c:     	str	w0, [x20, #2512]
2bd631840:     	ldr	x8, [x21, #144]
2bd631844:     	ldr	x0, [x8, #19032]
2bd631848:     	cbz	x0, 0x2bd631858 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x5ac>
2bd63184c:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631850:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631854:     	str	w0, [x20, #2516]
2bd631858:     	ldr	w8, [x27, #8]
2bd63185c:     	cmp	w8, #3
2bd631860:     	b.gt	0x2bd631930 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x684>
2bd631864:     	cmp	w8, #2
2bd631868:     	b.eq	0x2bd631990 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x6e4>
2bd63186c:     	cmp	w8, #3
2bd631870:     	b.ne	0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd631874:     	ldr	x8, [x21, #8]
2bd631878:     	str	x8, [x20, #2632]
2bd63187c:     	ldr	x0, [x21, #24]
2bd631880:     	str	x0, [x20, #2640]
2bd631884:     	ldr	x8, [x21, #40]
2bd631888:     	str	x8, [x20, #2656]
2bd63188c:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631890:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631894:     	str	w0, [x20, #2588]
2bd631898:     	ldr	x0, [x21, #40]
2bd63189c:     	cbz	x0, 0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd6318a0:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd6318a4:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd6318a8:     	str	w0, [x20, #2592]
2bd6318ac:     	b	0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd6318b0:     	mov	w0, #3
2bd6318b4:     	mov	w1, #4
2bd6318b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6318bc:     	cbz	w0, 0x2bd631a5c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7b0>
2bd6318c0:     	mov	w0, #3
2bd6318c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6318c8:     	mov	x21, x0
2bd6318cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6318d0:     	mov	x20, x0
2bd6318d4:     	mov	w0, #4
2bd6318d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6318dc:     	cbz	w21, 0x2bd631a24 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x778>
2bd6318e0:     	adrp	x21, #1732608
2bd6318e4:     	add	x21, x21, #2944
2bd6318e8:     	mov	w22, #1348
2bd6318ec:     	stp	x22, x21, [sp, #32]
2bd6318f0:     	adrp	x23, #1736704
2bd6318f4:     	add	x23, x23, #2061
2bd6318f8:     	stp	x0, x23, [sp, #16]
2bd6318fc:     	mov	w24, #3
2bd631900:     	stp	x20, x24, [sp]
2bd631904:     	adrp	x0, #1736704
2bd631908:     	add	x0, x0, #3234
2bd63190c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631910:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631914:     	mov	x20, x0
2bd631918:     	mov	w0, #4
2bd63191c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631920:     	stp	x22, x21, [sp, #32]
2bd631924:     	stp	x0, x23, [sp, #16]
2bd631928:     	str	x24, [sp, #8]
2bd63192c:     	b	0x2bd631a48 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x79c>
2bd631930:     	cmp	w8, #4
2bd631934:     	b.eq	0x2bd63199c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x6f0>
2bd631938:     	cmp	w8, #5
2bd63193c:     	b.ne	0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd631940:     	ldr	x8, [x21]
2bd631944:     	str	x8, [x20, #2624]
2bd631948:     	ldr	x8, [x21, #144]
2bd63194c:     	ldr	x0, [x8, #19016]
2bd631950:     	cbz	x0, 0x2bd631964 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x6b8>
2bd631954:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631958:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd63195c:     	str	w0, [x20, #2612]
2bd631960:     	ldr	x8, [x21, #144]
2bd631964:     	ldr	x0, [x8, #19024]
2bd631968:     	cbz	x0, 0x2bd631978 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x6cc>
2bd63196c:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631970:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631974:     	str	w0, [x20, #2616]
2bd631978:     	ldr	x0, [x21, #24]
2bd63197c:     	str	x0, [x20, #2640]
2bd631980:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631984:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631988:     	str	w0, [x20, #2620]
2bd63198c:     	b	0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd631990:     	ldr	x8, [x21]
2bd631994:     	str	x8, [x20, #2624]
2bd631998:     	b	0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd63199c:     	ldr	x8, [x21]
2bd6319a0:     	str	x8, [x20, #2624]
2bd6319a4:     	ldr	x8, [x21, #8]
2bd6319a8:     	str	x8, [x20, #2632]
2bd6319ac:     	mov	w0, #40
2bd6319b0:     	mov	w1, #7
2bd6319b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6319b8:     	cbz	w0, 0x2bd631bb0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x904>
2bd6319bc:     	mov	w0, #40
2bd6319c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6319c4:     	mov	x23, x0
2bd6319c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6319cc:     	mov	x22, x0
2bd6319d0:     	mov	w0, #7
2bd6319d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6319d8:     	ldr	w8, [x20, #2508]
2bd6319dc:     	cbz	w23, 0x2bd631b84 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x8d8>
2bd6319e0:     	adrp	x23, #1736704
2bd6319e4:     	add	x23, x23, #2061
2bd6319e8:     	stp	x23, x8, [sp, #24]
2bd6319ec:     	mov	w24, #40
2bd6319f0:     	stp	x24, x0, [sp, #8]
2bd6319f4:     	str	x22, [sp]
2bd6319f8:     	adrp	x0, #1736704
2bd6319fc:     	add	x0, x0, #3337
2bd631a00:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631a04:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631a08:     	mov	x22, x0
2bd631a0c:     	mov	w0, #7
2bd631a10:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631a14:     	ldr	w8, [x20, #2508]
2bd631a18:     	stp	x23, x8, [sp, #24]
2bd631a1c:     	stp	x24, x0, [sp, #8]
2bd631a20:     	b	0x2bd631b9c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x8f0>
2bd631a24:     	adrp	x8, #1732608
2bd631a28:     	add	x8, x8, #2944
2bd631a2c:     	mov	w9, #1348
2bd631a30:     	stp	x9, x8, [sp, #32]
2bd631a34:     	adrp	x8, #1736704
2bd631a38:     	add	x8, x8, #2061
2bd631a3c:     	stp	x0, x8, [sp, #16]
2bd631a40:     	mov	w8, #3
2bd631a44:     	str	x8, [sp, #8]
2bd631a48:     	str	x20, [sp]
2bd631a4c:     	adrp	x1, #1736704
2bd631a50:     	add	x1, x1, #3286
2bd631a54:     	mov	w0, #3
2bd631a58:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631a5c:     	mov	w21, #-1003
2bd631a60:     	b	0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd631a64:     	adrp	x8, #1736704
2bd631a68:     	add	x8, x8, #3008
2bd631a6c:     	mov	w9, #1331
2bd631a70:     	stp	x9, x8, [sp, #32]
2bd631a74:     	adrp	x8, #1736704
2bd631a78:     	add	x8, x8, #2061
2bd631a7c:     	stp	x0, x8, [sp, #16]
2bd631a80:     	mov	w8, #3
2bd631a84:     	str	x8, [sp, #8]
2bd631a88:     	str	x20, [sp]
2bd631a8c:     	adrp	x1, #1736704
2bd631a90:     	add	x1, x1, #3039
2bd631a94:     	mov	w0, #3
2bd631a98:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631a9c:     	mov	w21, #-1001
2bd631aa0:     	add	x0, x27, #152
2bd631aa4:     	bl	0x2bd623178 <__Z24AVE_DestroyDataUSurfacesP22_S_AVE_USurfaceDataSet>
2bd631aa8:     	mov	w0, #40
2bd631aac:     	mov	w1, #7
2bd631ab0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631ab4:     	cbz	w0, 0x2bd631b48 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x89c>
2bd631ab8:     	mov	w0, #40
2bd631abc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631ac0:     	mov	x22, x0
2bd631ac4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631ac8:     	mov	x20, x0
2bd631acc:     	mov	w0, #7
2bd631ad0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631ad4:     	ldr	w8, [x27, #60]
2bd631ad8:     	sub	w8, w8, #1
2bd631adc:     	cbz	w22, 0x2bd631b24 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x878>
2bd631ae0:     	mov	x22, x21
2bd631ae4:     	stp	x8, x22, [sp, #24]
2bd631ae8:     	mov	w23, #40
2bd631aec:     	stp	x23, x0, [sp, #8]
2bd631af0:     	str	x20, [sp]
2bd631af4:     	adrp	x0, #1740800
2bd631af8:     	add	x0, x0, #330
2bd631afc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631b00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631b04:     	mov	x20, x0
2bd631b08:     	mov	w0, #7
2bd631b0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631b10:     	ldr	w8, [x27, #60]
2bd631b14:     	sub	w8, w8, #1
2bd631b18:     	stp	x8, x22, [sp, #24]
2bd631b1c:     	stp	x23, x0, [sp, #8]
2bd631b20:     	b	0x2bd631b34 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x888>
2bd631b24:     	mov	x9, x21
2bd631b28:     	stp	x8, x9, [sp, #24]
2bd631b2c:     	mov	w8, #40
2bd631b30:     	stp	x8, x0, [sp, #8]
2bd631b34:     	str	x20, [sp]
2bd631b38:     	adrp	x1, #1740800
2bd631b3c:     	add	x1, x1, #409
2bd631b40:     	mov	w0, #3
2bd631b44:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631b48:     	ldur	x8, [x29, #-96]
2bd631b4c:     	adrp	x9, #178921472
2bd631b50:     	ldr	x9, [x9, #3984]
2bd631b54:     	ldr	x9, [x9]
2bd631b58:     	cmp	x9, x8
2bd631b5c:     	b.ne	0x2bd632874 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x15c8>
2bd631b60:     	mov	x0, x21
2bd631b64:     	ldp	x29, x30, [sp, #368]
2bd631b68:     	ldp	x20, x19, [sp, #352]
2bd631b6c:     	ldp	x22, x21, [sp, #336]
2bd631b70:     	ldp	x24, x23, [sp, #320]
2bd631b74:     	ldp	x26, x25, [sp, #304]
2bd631b78:     	ldp	x28, x27, [sp, #288]
2bd631b7c:     	add	sp, sp, #384
2bd631b80:     	<unknown>
2bd631b84:     	str	x8, [sp, #32]
2bd631b88:     	adrp	x8, #1736704
2bd631b8c:     	add	x8, x8, #2061
2bd631b90:     	stp	x0, x8, [sp, #16]
2bd631b94:     	mov	w8, #40
2bd631b98:     	str	x8, [sp, #8]
2bd631b9c:     	str	x22, [sp]
2bd631ba0:     	adrp	x1, #1736704
2bd631ba4:     	add	x1, x1, #3386
2bd631ba8:     	mov	w0, #3
2bd631bac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631bb0:     	stp	x27, x25, [sp, #72]
2bd631bb4:     	str	x26, [sp, #88]
2bd631bb8:     	ldr	x0, [x21, #32]
2bd631bbc:     	str	x0, [x20, #2648]
2bd631bc0:     	cbz	x0, 0x2bd631c74 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x9c8>
2bd631bc4:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631bc8:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631bcc:     	str	w0, [x20, #2604]
2bd631bd0:     	mov	w0, #40
2bd631bd4:     	mov	w1, #7
2bd631bd8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631bdc:     	cbz	w0, 0x2bd631c74 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x9c8>
2bd631be0:     	mov	w0, #40
2bd631be4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631be8:     	mov	x23, x0
2bd631bec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631bf0:     	mov	x22, x0
2bd631bf4:     	mov	w0, #7
2bd631bf8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631bfc:     	ldr	w8, [x20, #2604]
2bd631c00:     	cbz	w23, 0x2bd631c48 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x99c>
2bd631c04:     	adrp	x23, #1736704
2bd631c08:     	add	x23, x23, #2061
2bd631c0c:     	stp	x23, x8, [sp, #24]
2bd631c10:     	mov	w24, #40
2bd631c14:     	stp	x24, x0, [sp, #8]
2bd631c18:     	str	x22, [sp]
2bd631c1c:     	adrp	x0, #1736704
2bd631c20:     	add	x0, x0, #3434
2bd631c24:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631c28:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631c2c:     	mov	x22, x0
2bd631c30:     	mov	w0, #7
2bd631c34:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631c38:     	ldr	w8, [x20, #2604]
2bd631c3c:     	stp	x23, x8, [sp, #24]
2bd631c40:     	stp	x24, x0, [sp, #8]
2bd631c44:     	b	0x2bd631c60 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x9b4>
2bd631c48:     	str	x8, [sp, #32]
2bd631c4c:     	adrp	x8, #1736704
2bd631c50:     	add	x8, x8, #2061
2bd631c54:     	stp	x0, x8, [sp, #16]
2bd631c58:     	mov	w8, #40
2bd631c5c:     	str	x8, [sp, #8]
2bd631c60:     	str	x22, [sp]
2bd631c64:     	adrp	x1, #1736704
2bd631c68:     	add	x1, x1, #3482
2bd631c6c:     	mov	w0, #3
2bd631c70:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631c74:     	mov	x28, #0
2bd631c78:     	add	x27, x21, #40
2bd631c7c:     	add	x22, x20, #2656
2bd631c80:     	add	x26, x20, #2596
2bd631c84:     	mov	w8, #1
2bd631c88:     	adrp	x19, #1736704
2bd631c8c:     	add	x19, x19, #3580
2bd631c90:     	mov	x23, x8
2bd631c94:     	ldr	x0, [x27, x28, lsl #3]
2bd631c98:     	str	x0, [x22, x28, lsl #3]
2bd631c9c:     	cbz	x0, 0x2bd631d48 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xa9c>
2bd631ca0:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631ca4:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631ca8:     	str	w0, [x26, x28, lsl #2]
2bd631cac:     	mov	w0, #40
2bd631cb0:     	mov	w1, #7
2bd631cb4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631cb8:     	cbz	w0, 0x2bd631d48 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xa9c>
2bd631cbc:     	mov	w0, #40
2bd631cc0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631cc4:     	mov	x25, x0
2bd631cc8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631ccc:     	mov	x24, x0
2bd631cd0:     	mov	w0, #7
2bd631cd4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631cd8:     	ldr	w8, [x26, x28, lsl #2]
2bd631cdc:     	cbz	w25, 0x2bd631d24 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xa78>
2bd631ce0:     	mov	x25, x28
2bd631ce4:     	stp	x25, x8, [sp, #32]
2bd631ce8:     	adrp	x8, #1736704
2bd631cec:     	add	x8, x8, #2061
2bd631cf0:     	stp	x0, x8, [sp, #16]
2bd631cf4:     	mov	w8, #40
2bd631cf8:     	stp	x24, x8, [sp]
2bd631cfc:     	adrp	x0, #1736704
2bd631d00:     	add	x0, x0, #3529
2bd631d04:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631d08:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631d0c:     	mov	x24, x0
2bd631d10:     	mov	w0, #7
2bd631d14:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631d18:     	ldr	w8, [x26, x28, lsl #2]
2bd631d1c:     	stp	x25, x8, [sp, #32]
2bd631d20:     	b	0x2bd631d28 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xa7c>
2bd631d24:     	stp	x28, x8, [sp, #32]
2bd631d28:     	adrp	x8, #1736704
2bd631d2c:     	add	x8, x8, #2061
2bd631d30:     	stp	x0, x8, [sp, #16]
2bd631d34:     	mov	w8, #40
2bd631d38:     	stp	x24, x8, [sp]
2bd631d3c:     	mov	w0, #3
2bd631d40:     	mov	x1, x19
2bd631d44:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631d48:     	mov	w8, #0
2bd631d4c:     	mov	w28, #1
2bd631d50:     	tbnz	w23, #0, 0x2bd631c90 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x9e4>
2bd631d54:     	ldr	x0, [x21, #24]
2bd631d58:     	str	x0, [x20, #2640]
2bd631d5c:     	ldp	x25, x26, [sp, #80]
2bd631d60:     	ldr	x27, [sp, #72]
2bd631d64:     	cbz	x0, 0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd631d68:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd631d6c:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd631d70:     	str	w0, [x20, #2608]
2bd631d74:     	mov	w0, #40
2bd631d78:     	mov	w1, #7
2bd631d7c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631d80:     	cbz	w0, 0x2bd631e18 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb6c>
2bd631d84:     	mov	w0, #40
2bd631d88:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631d8c:     	mov	x23, x0
2bd631d90:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631d94:     	mov	x22, x0
2bd631d98:     	mov	w0, #7
2bd631d9c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631da0:     	ldr	w8, [x20, #2608]
2bd631da4:     	cbz	w23, 0x2bd631dec <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb40>
2bd631da8:     	adrp	x19, #1736704
2bd631dac:     	add	x19, x19, #2061
2bd631db0:     	stp	x19, x8, [sp, #24]
2bd631db4:     	mov	w23, #40
2bd631db8:     	stp	x23, x0, [sp, #8]
2bd631dbc:     	str	x22, [sp]
2bd631dc0:     	adrp	x0, #1736704
2bd631dc4:     	add	x0, x0, #3630
2bd631dc8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631dcc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631dd0:     	mov	x22, x0
2bd631dd4:     	mov	w0, #7
2bd631dd8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631ddc:     	ldr	w8, [x20, #2608]
2bd631de0:     	stp	x19, x8, [sp, #24]
2bd631de4:     	stp	x23, x0, [sp, #8]
2bd631de8:     	b	0x2bd631e04 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xb58>
2bd631dec:     	str	x8, [sp, #32]
2bd631df0:     	adrp	x8, #1736704
2bd631df4:     	add	x8, x8, #2061
2bd631df8:     	stp	x0, x8, [sp, #16]
2bd631dfc:     	mov	w8, #40
2bd631e00:     	str	x8, [sp, #8]
2bd631e04:     	str	x22, [sp]
2bd631e08:     	adrp	x1, #1736704
2bd631e0c:     	add	x1, x1, #3679
2bd631e10:     	mov	w0, #3
2bd631e14:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd631e18:     	mov	w8, #4632
2bd631e1c:     	add	x24, x20, x8
2bd631e20:     	ldur	q0, [x21, #72]
2bd631e24:     	ldr	x8, [x21, #88]
2bd631e28:     	str	x8, [x20, #4648]
2bd631e2c:     	str	q0, [x24]
2bd631e30:     	ldr	q0, [x21, #96]
2bd631e34:     	ldr	x8, [x21, #112]
2bd631e38:     	str	x8, [x20, #4672]
2bd631e3c:     	str	q0, [x20, #4656]
2bd631e40:     	mov	w8, #4680
2bd631e44:     	add	x8, x20, x8
2bd631e48:     	ldur	q0, [x21, #120]
2bd631e4c:     	str	q0, [x8]
2bd631e50:     	ldr	x8, [x21, #160]
2bd631e54:     	mov	w9, #33376
2bd631e58:     	add	x9, x20, x9
2bd631e5c:     	str	x8, [x9]
2bd631e60:     	ldr	x8, [x21, #136]
2bd631e64:     	ldp	q1, q0, [x8, #16]
2bd631e68:     	ldr	q2, [x8]
2bd631e6c:     	str	q2, [x20, #4704]
2bd631e70:     	str	q1, [x20, #4720]
2bd631e74:     	str	q0, [x20, #4736]
2bd631e78:     	ldp	q0, q1, [x8, #48]
2bd631e7c:     	ldr	q2, [x8, #80]
2bd631e80:     	ldr	x8, [x8, #96]
2bd631e84:     	str	x8, [x20, #4800]
2bd631e88:     	str	q2, [x20, #4784]
2bd631e8c:     	str	q1, [x20, #4768]
2bd631e90:     	str	q0, [x20, #4752]
2bd631e94:     	mov	w8, #4808
2bd631e98:     	ldr	x1, [x21, #144]
2bd631e9c:     	add	x0, x20, x8
2bd631ea0:     	mov	w2, #19040
2bd631ea4:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd631ea8:     	mov	w8, #23848
2bd631eac:     	ldr	x1, [x21, #152]
2bd631eb0:     	add	x0, x20, x8
2bd631eb4:     	mov	w2, #6160
2bd631eb8:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd631ebc:     	ldrb	w8, [x25]
2bd631ec0:     	cmp	w8, #1
2bd631ec4:     	b.ne	0x2bd631f3c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xc90>
2bd631ec8:     	ldr	x0, [x21, #64]
2bd631ecc:     	cbz	x0, 0x2bd631f3c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xc90>
2bd631ed0:     	ldr	w8, [x27, #6564]
2bd631ed4:     	cbz	w8, 0x2bd631f34 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xc88>
2bd631ed8:     	ldr	x8, [x26, #32]
2bd631edc:     	cbz	x8, 0x2bd632284 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xfd8>
2bd631ee0:     	adrp	x2, #178499584
2bd631ee4:     	ldr	x2, [x2, #608]
2bd631ee8:     	mov	x0, #0
2bd631eec:     	mov	x1, #0
2bd631ef0:     	bl	0x2c00f5170 <_vsnprintf+0x2c00f5170>
2bd631ef4:     	cbz	x0, 0x2bd632444 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1198>
2bd631ef8:     	mov	x22, x0
2bd631efc:     	mov	w8, #4876
2bd631f00:     	mov	w9, #4864
2bd631f04:     	add	x9, x20, x9
2bd631f08:     	ldrb	w1, [x9]
2bd631f0c:     	add	x0, x20, x8
2bd631f10:     	mov	x2, x22
2bd631f14:     	bl	0x2bd761e40 <__Z17AVE_Ref_MakeArrayP13_S_AVE_RefIdxiP9__CFArray>
2bd631f18:     	ldr	x0, [x26, #32]
2bd631f1c:     	ldr	x1, [x21, #64]
2bd631f20:     	mov	x2, x22
2bd631f24:     	bl	0x2bd7388dc <__ZN7AVE_VCP14ScaleRefFramesEPK14__CFDictionaryPK9__CFArray>
2bd631f28:     	mov	x0, x22
2bd631f2c:     	bl	0x2c00e5ba0 <_vsnprintf+0x2c00e5ba0>
2bd631f30:     	ldr	x0, [x21, #64]
2bd631f34:     	add	x1, x20, #3256
2bd631f38:     	bl	0x2bd75cc84 <__Z24AVE_DPB_RetrieveSnapshotPK14__CFDictionaryP19_S_AVE_DPB_Snapshot>
2bd631f3c:     	add	x3, x27, #64
2bd631f40:     	mov	x0, x27
2bd631f44:     	mov	x2, x20
2bd631f48:     	bl	0x2bd68c8d8 <__Z27AVE_USL_CalcDataSurfaceInfoP14_S_AVE_USL_DrvP35AVE_SessionSettings_UserKernel_DataP16_S_AVE_FrameInfoP22_S_AVE_USurfaceInfoSet>
2bd631f4c:     	ldr	x1, [x26, #48]
2bd631f50:     	cbz	x1, 0x2bd632000 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xd54>
2bd631f54:     	add	x2, sp, #128
2bd631f58:     	mov	x0, #0
2bd631f5c:     	bl	0x2c0102ad0 <_vsnprintf+0x2c0102ad0>
2bd631f60:     	cbz	w0, 0x2bd632008 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xd5c>
2bd631f64:     	mov	x21, x0
2bd631f68:     	mov	w0, #40
2bd631f6c:     	mov	w1, #4
2bd631f70:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd631f74:     	cbz	w0, 0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd631f78:     	mov	w0, #40
2bd631f7c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd631f80:     	mov	x22, x0
2bd631f84:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631f88:     	mov	x20, x0
2bd631f8c:     	mov	w0, #4
2bd631f90:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631f94:     	ldr	x8, [x26, #48]
2bd631f98:     	cbz	w22, 0x2bd6321b0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf04>
2bd631f9c:     	stp	x8, x21, [sp, #48]
2bd631fa0:     	adrp	x22, #1445888
2bd631fa4:     	add	x22, x22, #3586
2bd631fa8:     	mov	w23, #1512
2bd631fac:     	stp	x23, x22, [sp, #32]
2bd631fb0:     	adrp	x24, #1736704
2bd631fb4:     	add	x24, x24, #2061
2bd631fb8:     	stp	x0, x24, [sp, #16]
2bd631fbc:     	mov	w25, #40
2bd631fc0:     	adrp	x0, #1736704
2bd631fc4:     	add	x0, x0, #3879
2bd631fc8:     	stp	x20, x25, [sp]
2bd631fcc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd631fd0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd631fd4:     	mov	x20, x0
2bd631fd8:     	mov	w0, #4
2bd631fdc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd631fe0:     	ldr	x8, [x26, #48]
2bd631fe4:     	stp	x8, x21, [sp, #48]
2bd631fe8:     	stp	x23, x22, [sp, #32]
2bd631fec:     	stp	x0, x24, [sp, #16]
2bd631ff0:     	adrp	x1, #1736704
2bd631ff4:     	add	x1, x1, #3941
2bd631ff8:     	str	x25, [sp, #8]
2bd631ffc:     	b	0x2bd6321e4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf38>
2bd632000:     	mov	w4, #0
2bd632004:     	b	0x2bd63201c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xd70>
2bd632008:     	ldr	x0, [sp, #128]
2bd63200c:     	bl	0x2c0102a80 <_vsnprintf+0x2c0102a80>
2bd632010:     	cbz	x0, 0x2bd6321ec <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf40>
2bd632014:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd632018:     	mov	x4, x0
2bd63201c:     	mov	x22, x27
2bd632020:     	ldr	x1, [x22], #152
2bd632024:     	add	x0, x27, #64
2bd632028:     	add	x2, x27, #144
2bd63202c:     	mov	x3, x22
2bd632030:     	bl	0x2bd65d3dc <__Z23AVE_CreateDataUSurfacesP22_S_AVE_USurfaceInfoSetyP20_S_AVE_USurfaceInSetP22_S_AVE_USurfaceDataSetj>
2bd632034:     	cbz	w0, 0x2bd6320d8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xe2c>
2bd632038:     	mov	x21, x0
2bd63203c:     	mov	w0, #40
2bd632040:     	mov	w1, #4
2bd632044:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd632048:     	cbz	w0, 0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd63204c:     	mov	w0, #40
2bd632050:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd632054:     	mov	x23, x0
2bd632058:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63205c:     	mov	x22, x0
2bd632060:     	mov	w0, #4
2bd632064:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632068:     	ldr	x8, [x27]
2bd63206c:     	ldr	w9, [x20, #40]
2bd632070:     	cbz	w23, 0x2bd632310 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1064>
2bd632074:     	stp	x8, x9, [sp, #48]
2bd632078:     	adrp	x23, #1441792
2bd63207c:     	add	x23, x23, #3586
2bd632080:     	mov	w24, #1526
2bd632084:     	stp	x24, x23, [sp, #32]
2bd632088:     	adrp	x25, #1732608
2bd63208c:     	add	x25, x25, #2061
2bd632090:     	stp	x0, x25, [sp, #16]
2bd632094:     	mov	w26, #40
2bd632098:     	adrp	x0, #1732608
2bd63209c:     	add	x0, x0, #168
2bd6320a0:     	stp	x22, x26, [sp]
2bd6320a4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6320a8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6320ac:     	mov	x22, x0
2bd6320b0:     	mov	w0, #4
2bd6320b4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6320b8:     	ldr	x8, [x27]
2bd6320bc:     	ldr	w9, [x20, #40]
2bd6320c0:     	stp	x8, x9, [sp, #48]
2bd6320c4:     	stp	x24, x23, [sp, #32]
2bd6320c8:     	stp	x0, x25, [sp, #16]
2bd6320cc:     	adrp	x1, #1732608
2bd6320d0:     	add	x1, x1, #228
2bd6320d4:     	b	0x2bd6321a8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xefc>
2bd6320d8:     	ldr	x8, [sp, #128]
2bd6320dc:     	str	x8, [x20, #2680]
2bd6320e0:     	ldr	w0, [x27, #28]
2bd6320e4:     	ldr	w1, [x27, #472]
2bd6320e8:     	ldr	w2, [x27, #444]
2bd6320ec:     	ldr	w3, [x27, #448]
2bd6320f0:     	bl	0x2bd661e8c <__Z28AVE_CalcBufSizeOfMBInputCtrl14_E_AVE_DevType14_E_AVE_EncTypeii>
2bd6320f4:     	mov	x23, x0
2bd6320f8:     	mov	x0, x27
2bd6320fc:     	mov	x1, x20
2bd632100:     	mov	x2, x23
2bd632104:     	bl	0x2bd665364 <__ZL18PrepareMBInputCtrlP14_S_AVE_USL_DrvP16_S_AVE_FrameInfoi>
2bd632108:     	cbz	w0, 0x2bd632340 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1094>
2bd63210c:     	mov	x21, x0
2bd632110:     	mov	w0, #40
2bd632114:     	mov	w1, #4
2bd632118:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63211c:     	cbz	w0, 0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd632120:     	mov	w0, #40
2bd632124:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd632128:     	mov	x23, x0
2bd63212c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632130:     	mov	x22, x0
2bd632134:     	mov	w0, #4
2bd632138:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63213c:     	ldr	x8, [x27]
2bd632140:     	ldr	w9, [x20, #40]
2bd632144:     	cbz	w23, 0x2bd6324c4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1218>
2bd632148:     	stp	x8, x9, [sp, #48]
2bd63214c:     	adrp	x23, #1441792
2bd632150:     	add	x23, x23, #3586
2bd632154:     	mov	w24, #1540
2bd632158:     	stp	x24, x23, [sp, #32]
2bd63215c:     	adrp	x25, #1732608
2bd632160:     	add	x25, x25, #2061
2bd632164:     	stp	x0, x25, [sp, #16]
2bd632168:     	mov	w26, #40
2bd63216c:     	adrp	x0, #1736704
2bd632170:     	add	x0, x0, #48
2bd632174:     	stp	x22, x26, [sp]
2bd632178:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd63217c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632180:     	mov	x22, x0
2bd632184:     	mov	w0, #4
2bd632188:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63218c:     	ldr	x8, [x27]
2bd632190:     	ldr	w9, [x20, #40]
2bd632194:     	stp	x8, x9, [sp, #48]
2bd632198:     	stp	x24, x23, [sp, #32]
2bd63219c:     	stp	x0, x25, [sp, #16]
2bd6321a0:     	adrp	x1, #1736704
2bd6321a4:     	add	x1, x1, #117
2bd6321a8:     	str	x26, [sp, #8]
2bd6321ac:     	b	0x2bd6324f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1248>
2bd6321b0:     	mov	x9, x21
2bd6321b4:     	stp	x8, x9, [sp, #48]
2bd6321b8:     	adrp	x8, #1441792
2bd6321bc:     	add	x8, x8, #3586
2bd6321c0:     	mov	w9, #1512
2bd6321c4:     	stp	x9, x8, [sp, #32]
2bd6321c8:     	adrp	x8, #1732608
2bd6321cc:     	add	x8, x8, #2061
2bd6321d0:     	stp	x0, x8, [sp, #16]
2bd6321d4:     	mov	w8, #40
2bd6321d8:     	adrp	x1, #1732608
2bd6321dc:     	add	x1, x1, #3941
2bd6321e0:     	str	x8, [sp, #8]
2bd6321e4:     	str	x20, [sp]
2bd6321e8:     	b	0x2bd6324f8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x124c>
2bd6321ec:     	mov	w0, #40
2bd6321f0:     	mov	w1, #4
2bd6321f4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6321f8:     	cbz	w0, 0x2bd6326f0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1444>
2bd6321fc:     	mov	w0, #40
2bd632200:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd632204:     	mov	x21, x0
2bd632208:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63220c:     	mov	x20, x0
2bd632210:     	mov	w0, #4
2bd632214:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632218:     	ldr	x8, [sp, #128]
2bd63221c:     	cbz	w21, 0x2bd632600 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1354>
2bd632220:     	stp	x8, xzr, [sp, #48]
2bd632224:     	adrp	x21, #1732608
2bd632228:     	add	x21, x21, #4063
2bd63222c:     	mov	w22, #1516
2bd632230:     	stp	x22, x21, [sp, #32]
2bd632234:     	adrp	x23, #1732608
2bd632238:     	add	x23, x23, #2061
2bd63223c:     	stp	x0, x23, [sp, #16]
2bd632240:     	mov	w24, #40
2bd632244:     	adrp	x0, #1732608
2bd632248:     	add	x0, x0, #4002
2bd63224c:     	stp	x20, x24, [sp]
2bd632250:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd632254:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632258:     	mov	x20, x0
2bd63225c:     	mov	w0, #4
2bd632260:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632264:     	ldr	x8, [sp, #128]
2bd632268:     	stp	x8, xzr, [sp, #48]
2bd63226c:     	stp	x22, x21, [sp, #32]
2bd632270:     	stp	x0, x23, [sp, #16]
2bd632274:     	adrp	x1, #1732608
2bd632278:     	add	x1, x1, #4084
2bd63227c:     	str	x24, [sp, #8]
2bd632280:     	b	0x2bd632630 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1384>
2bd632284:     	mov	w0, #40
2bd632288:     	mov	w1, #4
2bd63228c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd632290:     	cbz	w0, 0x2bd632670 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x13c4>
2bd632294:     	mov	w0, #40
2bd632298:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63229c:     	mov	x21, x0
2bd6322a0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6322a4:     	mov	x20, x0
2bd6322a8:     	mov	w0, #4
2bd6322ac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6322b0:     	cbz	w21, 0x2bd632638 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x138c>
2bd6322b4:     	adrp	x21, #1732608
2bd6322b8:     	add	x21, x21, #3727
2bd6322bc:     	mov	w22, #1485
2bd6322c0:     	stp	x21, x27, [sp, #40]
2bd6322c4:     	adrp	x23, #1732608
2bd6322c8:     	add	x23, x23, #2061
2bd6322cc:     	stp	x23, x22, [sp, #24]
2bd6322d0:     	str	x0, [sp, #16]
2bd6322d4:     	mov	w24, #40
2bd6322d8:     	adrp	x0, #1499136
2bd6322dc:     	add	x0, x0, #1514
2bd6322e0:     	stp	x20, x24, [sp]
2bd6322e4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6322e8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6322ec:     	mov	x20, x0
2bd6322f0:     	mov	w0, #4
2bd6322f4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6322f8:     	stp	x21, x27, [sp, #40]
2bd6322fc:     	stp	x23, x22, [sp, #24]
2bd632300:     	stp	x24, x0, [sp, #8]
2bd632304:     	adrp	x1, #1499136
2bd632308:     	add	x1, x1, #1584
2bd63230c:     	b	0x2bd632664 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x13b8>
2bd632310:     	stp	x8, x9, [sp, #48]
2bd632314:     	adrp	x8, #1441792
2bd632318:     	add	x8, x8, #3586
2bd63231c:     	mov	w9, #1526
2bd632320:     	stp	x9, x8, [sp, #32]
2bd632324:     	adrp	x8, #1732608
2bd632328:     	add	x8, x8, #2061
2bd63232c:     	stp	x0, x8, [sp, #16]
2bd632330:     	mov	w8, #40
2bd632334:     	adrp	x1, #1732608
2bd632338:     	add	x1, x1, #228
2bd63233c:     	b	0x2bd6324f0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1244>
2bd632340:     	add	x21, x20, #2500
2bd632344:     	mov	x0, x27
2bd632348:     	mov	x1, x20
2bd63234c:     	bl	0x2bd68c978 <__ZL21PrepareMultiPassStatsP14_S_AVE_USL_DrvP16_S_AVE_FrameInfo>
2bd632350:     	mov	x0, x22
2bd632354:     	mov	x1, x21
2bd632358:     	bl	0x2bd65b090 <__Z25AVE_RetrieveDataUSurfacesP22_S_AVE_USurfaceDataSetP23_S_AVE_SurfaceIDDataSet>
2bd63235c:     	ldr	w8, [x20, #4840]
2bd632360:     	cmp	w23, w8
2bd632364:     	b.eq	0x2bd632384 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x10d8>
2bd632368:     	mov	w8, #25364
2bd63236c:     	add	x8, x20, x8
2bd632370:     	ldr	w9, [x8]
2bd632374:     	tbz	w9, #16, 0x2bd632384 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x10d8>
2bd632378:     	str	wzr, [x21]
2bd63237c:     	and	w9, w9, #0xfffeffff
2bd632380:     	str	w9, [x8]
2bd632384:     	movi.2d	v0, #0000000000000000
2bd632388:     	stp	q0, q0, [sp, #144]
2bd63238c:     	str	xzr, [sp, #256]
2bd632390:     	stp	q0, q0, [sp, #224]
2bd632394:     	stp	q0, q0, [sp, #192]
2bd632398:     	str	q0, [sp, #176]
2bd63239c:     	ldr	w8, [sp, #140]
2bd6323a0:     	str	w8, [sp, #144]
2bd6323a4:     	ldr	q0, [x24]
2bd6323a8:     	stur	q0, [sp, #152]
2bd6323ac:     	ldr	x8, [x24, #16]
2bd6323b0:     	str	x8, [sp, #168]
2bd6323b4:     	ldr	x0, [x26]
2bd6323b8:     	add	x1, sp, #144
2bd6323bc:     	bl	0x2bd65a35c <__ZN10Connection16writePacketBlockEP6Packet>
2bd6323c0:     	cbz	w0, 0x2bd632504 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1258>
2bd6323c4:     	mov	w0, #3
2bd6323c8:     	mov	w1, #4
2bd6323cc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6323d0:     	cbz	w0, 0x2bd6326f0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1444>
2bd6323d4:     	mov	w0, #3
2bd6323d8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6323dc:     	mov	x21, x0
2bd6323e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6323e4:     	mov	x20, x0
2bd6323e8:     	mov	w0, #4
2bd6323ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6323f0:     	cbz	w21, 0x2bd6326b8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x140c>
2bd6323f4:     	adrp	x21, #1626112
2bd6323f8:     	add	x21, x21, #58
2bd6323fc:     	mov	w22, #1569
2bd632400:     	stp	x22, x21, [sp, #32]
2bd632404:     	adrp	x23, #1732608
2bd632408:     	add	x23, x23, #2061
2bd63240c:     	stp	x0, x23, [sp, #16]
2bd632410:     	mov	w24, #3
2bd632414:     	stp	x20, x24, [sp]
2bd632418:     	adrp	x0, #1728512
2bd63241c:     	add	x0, x0, #3002
2bd632420:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd632424:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632428:     	mov	x20, x0
2bd63242c:     	mov	w0, #4
2bd632430:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632434:     	stp	x22, x21, [sp, #32]
2bd632438:     	stp	x0, x23, [sp, #16]
2bd63243c:     	str	x24, [sp, #8]
2bd632440:     	b	0x2bd6326dc <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1430>
2bd632444:     	mov	w0, #40
2bd632448:     	mov	w1, #4
2bd63244c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd632450:     	cbz	w0, 0x2bd6326b0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1404>
2bd632454:     	mov	w0, #40
2bd632458:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd63245c:     	mov	x21, x0
2bd632460:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632464:     	mov	x20, x0
2bd632468:     	mov	w0, #4
2bd63246c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632470:     	cbz	w21, 0x2bd632678 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x13cc>
2bd632474:     	adrp	x21, #1732608
2bd632478:     	add	x21, x21, #3811
2bd63247c:     	mov	w22, #1489
2bd632480:     	stp	x22, x21, [sp, #32]
2bd632484:     	adrp	x23, #1732608
2bd632488:     	add	x23, x23, #2061
2bd63248c:     	stp	x0, x23, [sp, #16]
2bd632490:     	mov	w24, #40
2bd632494:     	stp	x20, x24, [sp]
2bd632498:     	adrp	x0, #1732608
2bd63249c:     	add	x0, x0, #3760
2bd6324a0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6324a4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6324a8:     	mov	x20, x0
2bd6324ac:     	mov	w0, #4
2bd6324b0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6324b4:     	stp	x22, x21, [sp, #32]
2bd6324b8:     	stp	x0, x23, [sp, #16]
2bd6324bc:     	str	x24, [sp, #8]
2bd6324c0:     	b	0x2bd63269c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x13f0>
2bd6324c4:     	stp	x8, x9, [sp, #48]
2bd6324c8:     	adrp	x8, #1441792
2bd6324cc:     	add	x8, x8, #3586
2bd6324d0:     	mov	w9, #1540
2bd6324d4:     	stp	x9, x8, [sp, #32]
2bd6324d8:     	adrp	x8, #1732608
2bd6324dc:     	add	x8, x8, #2061
2bd6324e0:     	stp	x0, x8, [sp, #16]
2bd6324e4:     	mov	w8, #40
2bd6324e8:     	adrp	x1, #1736704
2bd6324ec:     	add	x1, x1, #117
2bd6324f0:     	str	x8, [sp, #8]
2bd6324f4:     	str	x22, [sp]
2bd6324f8:     	mov	w0, #3
2bd6324fc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd632500:     	b	0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd632504:     	movi.2d	v0, #0000000000000000
2bd632508:     	stur	q0, [sp, #168]
2bd63250c:     	mov	w8, #640
2bd632510:     	movk	w8, #885, lsl #16
2bd632514:     	str	xzr, [sp, #184]
2bd632518:     	stur	q0, [sp, #152]
2bd63251c:     	stp	q0, q0, [sp, #96]
2bd632520:     	ldr	x9, [x27]
2bd632524:     	str	x9, [sp, #144]
2bd632528:     	ldr	w9, [sp, #140]
2bd63252c:     	str	w9, [sp, #184]
2bd632530:     	ldr	w9, [x20, #40]
2bd632534:     	stp	x9, x8, [sp, #160]
2bd632538:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63253c:     	str	x0, [sp, #176]
2bd632540:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632544:     	mov	w8, #33400
2bd632548:     	add	x8, x20, x8
2bd63254c:     	str	x0, [x8]
2bd632550:     	ldr	x0, [x27, #40]
2bd632554:     	add	x1, sp, #144
2bd632558:     	add	x2, sp, #96
2bd63255c:     	bl	0x2bd66b56c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process>
2bd632560:     	cbz	w0, 0x2bd632708 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x145c>
2bd632564:     	mov	x21, x0
2bd632568:     	ldr	x0, [x26]
2bd63256c:     	bl	0x2bd765984 <__ZN10Connection19dropLastPacketBlockEv>
2bd632570:     	mov	w0, #40
2bd632574:     	mov	w1, #4
2bd632578:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd63257c:     	cbz	w0, 0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd632580:     	mov	w0, #40
2bd632584:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd632588:     	mov	x22, x0
2bd63258c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632590:     	mov	x20, x0
2bd632594:     	mov	w0, #4
2bd632598:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd63259c:     	cbz	w22, 0x2bd632744 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1498>
2bd6325a0:     	mov	x22, x21
2bd6325a4:     	adrp	x23, #1441792
2bd6325a8:     	add	x23, x23, #3586
2bd6325ac:     	mov	w24, #1590
2bd6325b0:     	stp	x23, x22, [sp, #40]
2bd6325b4:     	adrp	x25, #1732608
2bd6325b8:     	add	x25, x25, #2061
2bd6325bc:     	stp	x25, x24, [sp, #24]
2bd6325c0:     	str	x0, [sp, #16]
2bd6325c4:     	mov	w26, #40
2bd6325c8:     	adrp	x0, #1732608
2bd6325cc:     	add	x0, x0, #691
2bd6325d0:     	stp	x20, x26, [sp]
2bd6325d4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6325d8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6325dc:     	mov	x20, x0
2bd6325e0:     	mov	w0, #4
2bd6325e4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6325e8:     	stp	x23, x22, [sp, #40]
2bd6325ec:     	stp	x25, x24, [sp, #24]
2bd6325f0:     	stp	x26, x0, [sp, #8]
2bd6325f4:     	adrp	x1, #1732608
2bd6325f8:     	add	x1, x1, #738
2bd6325fc:     	b	0x2bd6321e4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf38>
2bd632600:     	stp	x8, xzr, [sp, #48]
2bd632604:     	adrp	x8, #1732608
2bd632608:     	add	x8, x8, #4063
2bd63260c:     	mov	w9, #1516
2bd632610:     	stp	x9, x8, [sp, #32]
2bd632614:     	adrp	x8, #1732608
2bd632618:     	add	x8, x8, #2061
2bd63261c:     	stp	x0, x8, [sp, #16]
2bd632620:     	mov	w8, #40
2bd632624:     	adrp	x1, #1732608
2bd632628:     	add	x1, x1, #4084
2bd63262c:     	str	x8, [sp, #8]
2bd632630:     	str	x20, [sp]
2bd632634:     	b	0x2bd6326e8 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x143c>
2bd632638:     	adrp	x8, #1732608
2bd63263c:     	add	x8, x8, #3727
2bd632640:     	mov	w9, #1485
2bd632644:     	stp	x8, x27, [sp, #40]
2bd632648:     	adrp	x8, #1732608
2bd63264c:     	add	x8, x8, #2061
2bd632650:     	stp	x8, x9, [sp, #24]
2bd632654:     	mov	w8, #40
2bd632658:     	adrp	x1, #1499136
2bd63265c:     	add	x1, x1, #1584
2bd632660:     	stp	x8, x0, [sp, #8]
2bd632664:     	str	x20, [sp]
2bd632668:     	mov	w0, #3
2bd63266c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd632670:     	mov	w21, #-1015
2bd632674:     	b	0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd632678:     	adrp	x8, #1732608
2bd63267c:     	add	x8, x8, #3811
2bd632680:     	mov	w9, #1489
2bd632684:     	stp	x9, x8, [sp, #32]
2bd632688:     	adrp	x8, #1732608
2bd63268c:     	add	x8, x8, #2061
2bd632690:     	stp	x0, x8, [sp, #16]
2bd632694:     	mov	w8, #40
2bd632698:     	str	x8, [sp, #8]
2bd63269c:     	str	x20, [sp]
2bd6326a0:     	adrp	x1, #1732608
2bd6326a4:     	add	x1, x1, #3829
2bd6326a8:     	mov	w0, #3
2bd6326ac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6326b0:     	mov	w21, #-1003
2bd6326b4:     	b	0x2bd6326f4 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1448>
2bd6326b8:     	adrp	x8, #1626112
2bd6326bc:     	add	x8, x8, #58
2bd6326c0:     	mov	w9, #1569
2bd6326c4:     	stp	x9, x8, [sp, #32]
2bd6326c8:     	adrp	x8, #1732608
2bd6326cc:     	add	x8, x8, #2061
2bd6326d0:     	stp	x0, x8, [sp, #16]
2bd6326d4:     	mov	w8, #3
2bd6326d8:     	str	x8, [sp, #8]
2bd6326dc:     	str	x20, [sp]
2bd6326e0:     	adrp	x1, #1728512
2bd6326e4:     	add	x1, x1, #3107
2bd6326e8:     	mov	w0, #3
2bd6326ec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6326f0:     	mov	w21, #-1000
2bd6326f4:     	ldr	x0, [sp, #128]
2bd6326f8:     	cbz	x0, 0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd6326fc:     	bl	0x2c0102b10 <_vsnprintf+0x2c0102b10>
2bd632700:     	str	xzr, [sp, #128]
2bd632704:     	b	0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd632708:     	str	xzr, [sp, #128]
2bd63270c:     	ldr	w8, [x27, #60]
2bd632710:     	add	w8, w8, #1
2bd632714:     	str	w8, [x27, #60]
2bd632718:     	ldr	w9, [x27, #488]
2bd63271c:     	cmp	w8, w9
2bd632720:     	b.ne	0x2bd63273c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1490>
2bd632724:     	ldr	w8, [x27, #476]
2bd632728:     	cmp	w8, #2
2bd63272c:     	b.eq	0x2bd63273c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1490>
2bd632730:     	ldrh	w8, [x27, #428]
2bd632734:     	tst	w8, #0x3c0
2bd632738:     	b.eq	0x2bd632778 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x14cc>
2bd63273c:     	mov	w21, #0
2bd632740:     	b	0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd632744:     	mov	x8, x21
2bd632748:     	str	x8, [sp, #48]
2bd63274c:     	adrp	x8, #1441792
2bd632750:     	add	x8, x8, #3586
2bd632754:     	mov	w9, #1590
2bd632758:     	stp	x9, x8, [sp, #32]
2bd63275c:     	adrp	x8, #1732608
2bd632760:     	add	x8, x8, #2061
2bd632764:     	stp	x0, x8, [sp, #16]
2bd632768:     	mov	w8, #40
2bd63276c:     	adrp	x1, #1732608
2bd632770:     	add	x1, x1, #738
2bd632774:     	b	0x2bd6321e0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0xf34>
2bd632778:     	mov	x19, x27
2bd63277c:     	ldr	w8, [x27, #8]
2bd632780:     	sub	w8, w8, #2
2bd632784:     	cmp	w8, #4
2bd632788:     	b.hs	0x2bd632794 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x14e8>
2bd63278c:     	mov	w21, #0
2bd632790:     	b	0x2bd63286c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x15c0>
2bd632794:     	str	xzr, [sp, #152]
2bd632798:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd63279c:     	str	x0, [sp, #144]
2bd6327a0:     	add	x1, sp, #144
2bd6327a4:     	mov	x0, x19
2bd6327a8:     	bl	0x2bd628d80 <__Z20AVE_USL_Drv_CompletePvP27AppleAVEVA_CompleteSettings>
2bd6327ac:     	mov	x21, x0
2bd6327b0:     	cbz	w0, 0x2bd63286c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x15c0>
2bd6327b4:     	mov	w0, #3
2bd6327b8:     	mov	w1, #4
2bd6327bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6327c0:     	cbz	w0, 0x2bd63286c <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x15c0>
2bd6327c4:     	mov	w0, #3
2bd6327c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6327cc:     	mov	x22, x0
2bd6327d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6327d4:     	mov	x20, x0
2bd6327d8:     	mov	w0, #4
2bd6327dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6327e0:     	cbz	w22, 0x2bd632834 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x1588>
2bd6327e4:     	adrp	x22, #1441792
2bd6327e8:     	add	x22, x22, #3586
2bd6327ec:     	mov	w23, #1622
2bd6327f0:     	stp	x23, x22, [sp, #32]
2bd6327f4:     	adrp	x24, #1732608
2bd6327f8:     	add	x24, x24, #2061
2bd6327fc:     	stp	x0, x24, [sp, #16]
2bd632800:     	mov	w25, #3
2bd632804:     	stp	x20, x25, [sp]
2bd632808:     	adrp	x0, #1736704
2bd63280c:     	add	x0, x0, #185
2bd632810:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd632814:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd632818:     	mov	x20, x0
2bd63281c:     	mov	w0, #4
2bd632820:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd632824:     	stp	x23, x22, [sp, #32]
2bd632828:     	stp	x0, x24, [sp, #16]
2bd63282c:     	str	x25, [sp, #8]
2bd632830:     	b	0x2bd632858 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x15ac>
2bd632834:     	adrp	x8, #1441792
2bd632838:     	add	x8, x8, #3586
2bd63283c:     	mov	w9, #1622
2bd632840:     	stp	x9, x8, [sp, #32]
2bd632844:     	adrp	x8, #1732608
2bd632848:     	add	x8, x8, #2061
2bd63284c:     	stp	x0, x8, [sp, #16]
2bd632850:     	mov	w8, #3
2bd632854:     	str	x8, [sp, #8]
2bd632858:     	str	x20, [sp]
2bd63285c:     	adrp	x1, #1736704
2bd632860:     	add	x1, x1, #258
2bd632864:     	mov	w0, #3
2bd632868:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd63286c:     	mov	x27, x19
2bd632870:     	b	0x2bd631aa0 <__Z19AVE_USL_Drv_ProcessPvP24AppleAVEVA_FrameSettings+0x7f4>
2bd632874:     	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>

