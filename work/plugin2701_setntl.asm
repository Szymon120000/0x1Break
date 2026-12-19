
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6f4370 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv>:
2bd6f4370:     	hint	#27
2bd6f4374:     	sub	sp, sp, #208
2bd6f4378:     	stp	x28, x27, [sp, #112]
2bd6f437c:     	stp	x26, x25, [sp, #128]
2bd6f4380:     	stp	x24, x23, [sp, #144]
2bd6f4384:     	stp	x22, x21, [sp, #160]
2bd6f4388:     	stp	x20, x19, [sp, #176]
2bd6f438c:     	stp	x29, x30, [sp, #192]
2bd6f4390:     	add	x29, sp, #192
2bd6f4394:     	mov	x22, x3
2bd6f4398:     	mov	x21, x2
2bd6f439c:     	mov	x20, x1
2bd6f43a0:     	mov	x19, x0
2bd6f43a4:     	stur	wzr, [x29, #-84]
2bd6f43a8:     	cbz	x0, 0x2bd6f43fc <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x8c>
2bd6f43ac:     	cbz	x20, 0x2bd6f43fc <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x8c>
2bd6f43b0:     	cbz	x21, 0x2bd6f43fc <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x8c>
2bd6f43b4:     	cbz	x22, 0x2bd6f43fc <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x8c>
2bd6f43b8:     	bl	0x2c00ef8a0 <_vsnprintf+0x2c00ef8a0>
2bd6f43bc:     	mov	x23, x0
2bd6f43c0:     	mov	x0, x22
2bd6f43c4:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f43c8:     	cmp	x23, x0
2bd6f43cc:     	b.ne	0x2bd6f4494 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x124>
2bd6f43d0:     	ldr	x1, [x20]
2bd6f43d4:     	sub	x2, x29, #84
2bd6f43d8:     	mov	x0, #0
2bd6f43dc:     	bl	0x2bd634874 <__Z15AVE_DW_GetInt32PKcS0_Pi>
2bd6f43e0:     	cbz	w0, 0x2bd6f45a4 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x234>
2bd6f43e4:     	sub	x2, x29, #84
2bd6f43e8:     	mov	x0, x22
2bd6f43ec:     	mov	w1, #3
2bd6f43f0:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6f43f4:     	mov	w23, #1
2bd6f43f8:     	b	0x2bd6f45a8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x238>
2bd6f43fc:     	mov	w0, #30
2bd6f4400:     	mov	w1, #4
2bd6f4404:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f4408:     	cbz	w0, 0x2bd6f459c <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x22c>
2bd6f440c:     	mov	w0, #30
2bd6f4410:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f4414:     	mov	x24, x0
2bd6f4418:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f441c:     	mov	x23, x0
2bd6f4420:     	mov	w0, #4
2bd6f4424:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f4428:     	cbz	w24, 0x2bd6f455c <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x1ec>
2bd6f442c:     	stp	x21, x22, [sp, #64]
2bd6f4430:     	stp	x19, x20, [sp, #48]
2bd6f4434:     	adrp	x24, #688128
2bd6f4438:     	add	x24, x24, #3789
2bd6f443c:     	mov	w25, #6086
2bd6f4440:     	stp	x25, x24, [sp, #32]
2bd6f4444:     	adrp	x26, #770048
2bd6f4448:     	add	x26, x26, #1160
2bd6f444c:     	stp	x0, x26, [sp, #16]
2bd6f4450:     	mov	w27, #30
2bd6f4454:     	adrp	x0, #651264
2bd6f4458:     	add	x0, x0, #2616
2bd6f445c:     	stp	x23, x27, [sp]
2bd6f4460:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f4464:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f4468:     	mov	x23, x0
2bd6f446c:     	mov	w0, #4
2bd6f4470:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f4474:     	stp	x21, x22, [sp, #64]
2bd6f4478:     	stp	x19, x20, [sp, #48]
2bd6f447c:     	stp	x25, x24, [sp, #32]
2bd6f4480:     	stp	x0, x26, [sp, #16]
2bd6f4484:     	adrp	x1, #651264
2bd6f4488:     	add	x1, x1, #2725
2bd6f448c:     	str	x27, [sp, #8]
2bd6f4490:     	b	0x2bd6f4590 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x220>
2bd6f4494:     	mov	w0, #30
2bd6f4498:     	mov	w1, #4
2bd6f449c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f44a0:     	cbz	w0, 0x2bd6f4748 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x3d8>
2bd6f44a4:     	mov	w0, #30
2bd6f44a8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f44ac:     	mov	x25, x0
2bd6f44b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f44b4:     	mov	x23, x0
2bd6f44b8:     	mov	w0, #4
2bd6f44bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f44c0:     	mov	x24, x0
2bd6f44c4:     	ldr	x26, [x19, #64]
2bd6f44c8:     	mov	x0, x22
2bd6f44cc:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f44d0:     	cbz	w25, 0x2bd6f4704 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x394>
2bd6f44d4:     	stp	x22, x0, [sp, #80]
2bd6f44d8:     	stp	x20, x21, [sp, #64]
2bd6f44dc:     	stp	x19, x26, [sp, #48]
2bd6f44e0:     	adrp	x8, #688128
2bd6f44e4:     	add	x8, x8, #3931
2bd6f44e8:     	mov	w26, #6096
2bd6f44ec:     	stp	x26, x8, [sp, #32]
2bd6f44f0:     	adrp	x27, #770048
2bd6f44f4:     	add	x27, x27, #1160
2bd6f44f8:     	stp	x24, x27, [sp, #16]
2bd6f44fc:     	mov	w28, #30
2bd6f4500:     	adrp	x0, #688128
2bd6f4504:     	add	x0, x0, #3862
2bd6f4508:     	stp	x23, x28, [sp]
2bd6f450c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f4510:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f4514:     	mov	x23, x0
2bd6f4518:     	mov	w0, #4
2bd6f451c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f4520:     	mov	x24, x0
2bd6f4524:     	ldr	x25, [x19, #64]
2bd6f4528:     	mov	x0, x22
2bd6f452c:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f4530:     	stp	x22, x0, [sp, #80]
2bd6f4534:     	stp	x20, x21, [sp, #64]
2bd6f4538:     	stp	x19, x25, [sp, #48]
2bd6f453c:     	adrp	x8, #688128
2bd6f4540:     	add	x8, x8, #3931
2bd6f4544:     	stp	x26, x8, [sp, #32]
2bd6f4548:     	stp	x24, x27, [sp, #16]
2bd6f454c:     	adrp	x1, #688128
2bd6f4550:     	add	x1, x1, #3974
2bd6f4554:     	str	x28, [sp, #8]
2bd6f4558:     	b	0x2bd6f473c <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x3cc>
2bd6f455c:     	stp	x21, x22, [sp, #64]
2bd6f4560:     	stp	x19, x20, [sp, #48]
2bd6f4564:     	adrp	x8, #688128
2bd6f4568:     	add	x8, x8, #3789
2bd6f456c:     	mov	w9, #6086
2bd6f4570:     	stp	x9, x8, [sp, #32]
2bd6f4574:     	adrp	x8, #770048
2bd6f4578:     	add	x8, x8, #1160
2bd6f457c:     	stp	x0, x8, [sp, #16]
2bd6f4580:     	mov	w8, #30
2bd6f4584:     	adrp	x1, #651264
2bd6f4588:     	add	x1, x1, #2725
2bd6f458c:     	str	x8, [sp, #8]
2bd6f4590:     	str	x23, [sp]
2bd6f4594:     	mov	w0, #3
2bd6f4598:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f459c:     	mov	w0, #-1001
2bd6f45a0:     	b	0x2bd6f47c8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x458>
2bd6f45a4:     	mov	w23, #0
2bd6f45a8:     	ldur	w8, [x29, #-84]
2bd6f45ac:     	cmp	w8, #0
2bd6f45b0:     	b.le	0x2bd6f4654 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x2e4>
2bd6f45b4:     	add	x9, x19, #18, lsl #12
2bd6f45b8:     	add	x9, x9, #1080
2bd6f45bc:     	str	w8, [x9]
2bd6f45c0:     	mov	w0, #30
2bd6f45c4:     	mov	w1, #7
2bd6f45c8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f45cc:     	cbz	w0, 0x2bd6f47c8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x458>
2bd6f45d0:     	mov	w0, #30
2bd6f45d4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f45d8:     	mov	x22, x0
2bd6f45dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f45e0:     	mov	x21, x0
2bd6f45e4:     	mov	w0, #7
2bd6f45e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f45ec:     	ldr	x8, [x19, #64]
2bd6f45f0:     	ldr	x9, [x20]
2bd6f45f4:     	ldur	w10, [x29, #-84]
2bd6f45f8:     	cbz	w22, 0x2bd6f4750 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x3e0>
2bd6f45fc:     	stp	x23, x10, [sp, #48]
2bd6f4600:     	stp	x8, x9, [sp, #32]
2bd6f4604:     	stp	x0, x19, [sp, #16]
2bd6f4608:     	mov	w22, #30
2bd6f460c:     	adrp	x0, #688128
2bd6f4610:     	add	x0, x0, #4042
2bd6f4614:     	stp	x21, x22, [sp]
2bd6f4618:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f461c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f4620:     	mov	x21, x0
2bd6f4624:     	mov	w0, #7
2bd6f4628:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f462c:     	ldr	x8, [x19, #64]
2bd6f4630:     	ldr	x9, [x20]
2bd6f4634:     	ldur	w10, [x29, #-84]
2bd6f4638:     	stp	x23, x10, [sp, #48]
2bd6f463c:     	stp	x8, x9, [sp, #32]
2bd6f4640:     	stp	x0, x19, [sp, #16]
2bd6f4644:     	adrp	x1, #688128
2bd6f4648:     	add	x1, x1, #4085
2bd6f464c:     	str	x22, [sp, #8]
2bd6f4650:     	b	0x2bd6f476c <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x3fc>
2bd6f4654:     	mov	w0, #30
2bd6f4658:     	mov	w1, #4
2bd6f465c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f4660:     	cbz	w0, 0x2bd6f47c4 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x454>
2bd6f4664:     	mov	w0, #30
2bd6f4668:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f466c:     	mov	x24, x0
2bd6f4670:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f4674:     	mov	x23, x0
2bd6f4678:     	mov	w0, #4
2bd6f467c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f4680:     	ldr	x8, [x19, #64]
2bd6f4684:     	ldur	w9, [x29, #-84]
2bd6f4688:     	cbz	w24, 0x2bd6f4780 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x410>
2bd6f468c:     	stp	x22, x9, [sp, #80]
2bd6f4690:     	stp	x20, x21, [sp, #64]
2bd6f4694:     	stp	x19, x8, [sp, #48]
2bd6f4698:     	adrp	x24, #770048
2bd6f469c:     	add	x24, x24, #1200
2bd6f46a0:     	mov	w25, #6111
2bd6f46a4:     	stp	x25, x24, [sp, #32]
2bd6f46a8:     	adrp	x26, #770048
2bd6f46ac:     	add	x26, x26, #1160
2bd6f46b0:     	stp	x0, x26, [sp, #16]
2bd6f46b4:     	mov	w27, #30
2bd6f46b8:     	adrp	x0, #696320
2bd6f46bc:     	add	x0, x0, #247
2bd6f46c0:     	stp	x23, x27, [sp]
2bd6f46c4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f46c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f46cc:     	mov	x23, x0
2bd6f46d0:     	mov	w0, #4
2bd6f46d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f46d8:     	ldr	x8, [x19, #64]
2bd6f46dc:     	ldur	w9, [x29, #-84]
2bd6f46e0:     	stp	x22, x9, [sp, #80]
2bd6f46e4:     	stp	x20, x21, [sp, #64]
2bd6f46e8:     	stp	x19, x8, [sp, #48]
2bd6f46ec:     	stp	x25, x24, [sp, #32]
2bd6f46f0:     	stp	x0, x26, [sp, #16]
2bd6f46f4:     	adrp	x1, #696320
2bd6f46f8:     	add	x1, x1, #322
2bd6f46fc:     	str	x27, [sp, #8]
2bd6f4700:     	b	0x2bd6f47b8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x448>
2bd6f4704:     	stp	x22, x0, [sp, #80]
2bd6f4708:     	stp	x20, x21, [sp, #64]
2bd6f470c:     	stp	x19, x26, [sp, #48]
2bd6f4710:     	adrp	x8, #688128
2bd6f4714:     	add	x8, x8, #3931
2bd6f4718:     	mov	w9, #6096
2bd6f471c:     	stp	x9, x8, [sp, #32]
2bd6f4720:     	adrp	x8, #770048
2bd6f4724:     	add	x8, x8, #1160
2bd6f4728:     	stp	x24, x8, [sp, #16]
2bd6f472c:     	mov	w8, #30
2bd6f4730:     	adrp	x1, #688128
2bd6f4734:     	add	x1, x1, #3974
2bd6f4738:     	str	x8, [sp, #8]
2bd6f473c:     	str	x23, [sp]
2bd6f4740:     	mov	w0, #3
2bd6f4744:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f4748:     	mov	w0, #-2003
2bd6f474c:     	b	0x2bd6f47c8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x458>
2bd6f4750:     	stp	x23, x10, [sp, #48]
2bd6f4754:     	stp	x8, x9, [sp, #32]
2bd6f4758:     	stp	x0, x19, [sp, #16]
2bd6f475c:     	mov	w8, #30
2bd6f4760:     	adrp	x1, #688128
2bd6f4764:     	add	x1, x1, #4085
2bd6f4768:     	str	x8, [sp, #8]
2bd6f476c:     	str	x21, [sp]
2bd6f4770:     	mov	w0, #3
2bd6f4774:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f4778:     	mov	w0, #0
2bd6f477c:     	b	0x2bd6f47c8 <__Z39AVE_Prop_HEVC_SetNumberOfTemporalLayersPvS_PK10__CFStringPKv+0x458>
2bd6f4780:     	stp	x22, x9, [sp, #80]
2bd6f4784:     	stp	x20, x21, [sp, #64]
2bd6f4788:     	stp	x19, x8, [sp, #48]
2bd6f478c:     	adrp	x8, #770048
2bd6f4790:     	add	x8, x8, #1200
2bd6f4794:     	mov	w9, #6111
2bd6f4798:     	stp	x9, x8, [sp, #32]
2bd6f479c:     	adrp	x8, #770048
2bd6f47a0:     	add	x8, x8, #1160
2bd6f47a4:     	stp	x0, x8, [sp, #16]
2bd6f47a8:     	mov	w8, #30
2bd6f47ac:     	adrp	x1, #696320
2bd6f47b0:     	add	x1, x1, #322
2bd6f47b4:     	str	x8, [sp, #8]
2bd6f47b8:     	str	x23, [sp]
2bd6f47bc:     	mov	w0, #3
2bd6f47c0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f47c4:     	mov	w0, #-2004
2bd6f47c8:     	ldp	x29, x30, [sp, #192]
2bd6f47cc:     	ldp	x20, x19, [sp, #176]
2bd6f47d0:     	ldp	x22, x21, [sp, #160]
2bd6f47d4:     	ldp	x24, x23, [sp, #144]
2bd6f47d8:     	ldp	x26, x25, [sp, #128]
2bd6f47dc:     	ldp	x28, x27, [sp, #112]
2bd6f47e0:     	add	sp, sp, #208
2bd6f47e4:     	<unknown>
