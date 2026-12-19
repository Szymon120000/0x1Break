00000002bd60c41c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv>:
2bd60c41c:     	hint	#27
2bd60c420:     	stp	x28, x27, [sp, #-96]!
2bd60c424:     	stp	x26, x25, [sp, #16]
2bd60c428:     	stp	x24, x23, [sp, #32]
2bd60c42c:     	stp	x22, x21, [sp, #48]
2bd60c430:     	stp	x20, x19, [sp, #64]
2bd60c434:     	stp	x29, x30, [sp, #80]
2bd60c438:     	add	x29, sp, #80
2bd60c43c:     	sub	sp, sp, #2064
2bd60c440:     	mov	x27, x2
2bd60c444:     	mov	x20, x1
2bd60c448:     	mov	x19, x0
2bd60c44c:     	adrp	x8, #179073024
2bd60c450:     	ldr	x8, [x8, #3984]
2bd60c454:     	ldr	x8, [x8]
2bd60c458:     	stur	x8, [x29, #-96]
2bd60c45c:     	add	x0, sp, #152
2bd60c460:     	mov	w1, #1896
2bd60c464:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd60c468:     	str	xzr, [sp, #144]
2bd60c46c:     	movi.2d	v0, #0000000000000000
2bd60c470:     	stp	q0, q0, [sp, #112]
2bd60c474:     	str	q0, [sp, #96]
2bd60c478:     	mov	w0, #40
2bd60c47c:     	mov	w1, #6
2bd60c480:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c484:     	cbz	w0, 0x2bd60c52c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x110>
2bd60c488:     	mov	w0, #40
2bd60c48c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c490:     	mov	x22, x0
2bd60c494:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c498:     	mov	x21, x0
2bd60c49c:     	mov	w0, #6
2bd60c4a0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c4a4:     	cbz	w22, 0x2bd60c4fc <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0xe0>
2bd60c4a8:     	stp	x19, x20, [sp, #32]
2bd60c4ac:     	adrp	x22, #1884160
2bd60c4b0:     	add	x22, x22, #452
2bd60c4b4:     	stp	x0, x22, [sp, #16]
2bd60c4b8:     	mov	w23, #40
2bd60c4bc:     	stp	x21, x23, [sp]
2bd60c4c0:     	adrp	x0, #1884160
2bd60c4c4:     	add	x0, x0, #418
2bd60c4c8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60c4cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c4d0:     	mov	x21, x0
2bd60c4d4:     	mov	w0, #6
2bd60c4d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c4dc:     	stp	x19, x20, [sp, #32]
2bd60c4e0:     	stp	x0, x22, [sp, #16]
2bd60c4e4:     	stp	x21, x23, [sp]
2bd60c4e8:     	adrp	x1, #1884160
2bd60c4ec:     	add	x1, x1, #471
2bd60c4f0:     	mov	w0, #3
2bd60c4f4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c4f8:     	b	0x2bd60c52c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x110>
2bd60c4fc:     	mov	x8, x20
2bd60c500:     	mov	x9, x19
2bd60c504:     	stp	x9, x8, [sp, #32]
2bd60c508:     	adrp	x8, #1884160
2bd60c50c:     	add	x8, x8, #452
2bd60c510:     	stp	x0, x8, [sp, #16]
2bd60c514:     	mov	w8, #40
2bd60c518:     	stp	x21, x8, [sp]
2bd60c51c:     	adrp	x1, #1884160
2bd60c520:     	add	x1, x1, #471
2bd60c524:     	mov	w0, #3
2bd60c528:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c52c:     	mov	x1, #37450
2bd60c530:     	movk	x1, #20430, lsl #16
2bd60c534:     	movk	x1, #64, lsl #32
2bd60c538:     	movk	x1, #258, lsl #48
2bd60c53c:     	mov	w0, #10904
2bd60c540:     	movk	w0, #1, lsl #16
2bd60c544:     	bl	0x2c00e9100 <_vsnprintf+0x2c00e9100>
2bd60c548:     	cbz	x0, 0x2bd60c674 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x258>
2bd60c54c:     	mov	x22, x0
2bd60c550:     	mov	x24, #26599
2bd60c554:     	movk	x24, #36642, lsl #16
2bd60c558:     	movk	x24, #3136, lsl #32
2bd60c55c:     	movk	x24, #262, lsl #48
2bd60c560:     	mov	w1, #10904
2bd60c564:     	movk	w1, #1, lsl #16
2bd60c568:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd60c56c:     	mov	w0, #48
2bd60c570:     	mov	x1, x24
2bd60c574:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd60c578:     	mov	x23, x0
2bd60c57c:     	bl	0x2bd63c634 <__ZN11AVE_DevInfoD1Ev>
2bd60c580:     	mov	x26, #8749
2bd60c584:     	movk	x26, #6632, lsl #16
2bd60c588:     	movk	x26, #3136, lsl #32
2bd60c58c:     	movk	x26, #266, lsl #48
2bd60c590:     	mov	w0, #136
2bd60c594:     	mov	x1, x26
2bd60c598:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd60c59c:     	mov	x25, x0
2bd60c5a0:     	bl	0x2bd63c60c <__ZN7AVE_DALC1Ev>
2bd60c5a4:     	mov	x0, x25
2bd60c5a8:     	bl	0x2bd60f51c <__ZN7AVE_DAL4InitEv>
2bd60c5ac:     	cbz	w0, 0x2bd60c714 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x2f8>
2bd60c5b0:     	mov	x21, x0
2bd60c5b4:     	mov	w0, #40
2bd60c5b8:     	mov	w1, #4
2bd60c5bc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c5c0:     	cbz	w0, 0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c5c4:     	mov	w0, #40
2bd60c5c8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c5cc:     	mov	x28, x0
2bd60c5d0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c5d4:     	mov	x27, x0
2bd60c5d8:     	mov	w0, #4
2bd60c5dc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c5e0:     	cbz	w28, 0x2bd60c800 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x3e4>
2bd60c5e4:     	adrp	x8, #1597440
2bd60c5e8:     	add	x8, x8, #3586
2bd60c5ec:     	mov	w24, #337
2bd60c5f0:     	stp	x8, x21, [sp, #40]
2bd60c5f4:     	adrp	x26, #1884160
2bd60c5f8:     	add	x26, x26, #452
2bd60c5fc:     	stp	x26, x24, [sp, #24]
2bd60c600:     	str	x0, [sp, #16]
2bd60c604:     	mov	w28, #40
2bd60c608:     	adrp	x0, #1884160
2bd60c60c:     	add	x0, x0, #609
2bd60c610:     	stp	x27, x28, [sp]
2bd60c614:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60c618:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c61c:     	mov	x27, x0
2bd60c620:     	mov	w0, #4
2bd60c624:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c628:     	adrp	x8, #1597440
2bd60c62c:     	add	x8, x8, #3586
2bd60c630:     	stp	x8, x21, [sp, #40]
2bd60c634:     	stp	x26, x24, [sp, #24]
2bd60c638:     	mov	x24, #26599
2bd60c63c:     	movk	x24, #36642, lsl #16
2bd60c640:     	movk	x24, #3136, lsl #32
2bd60c644:     	movk	x24, #262, lsl #48
2bd60c648:     	mov	x26, #8749
2bd60c64c:     	movk	x26, #6632, lsl #16
2bd60c650:     	movk	x26, #3136, lsl #32
2bd60c654:     	movk	x26, #266, lsl #48
2bd60c658:     	stp	x28, x0, [sp, #8]
2bd60c65c:     	adrp	x1, #1884160
2bd60c660:     	add	x1, x1, #663
2bd60c664:     	str	x27, [sp]
2bd60c668:     	mov	w0, #3
2bd60c66c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c670:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c674:     	mov	w0, #40
2bd60c678:     	mov	w1, #4
2bd60c67c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c680:     	cbz	w0, 0x2bd60c880 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x464>
2bd60c684:     	mov	w0, #40
2bd60c688:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c68c:     	mov	x22, x0
2bd60c690:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c694:     	mov	x21, x0
2bd60c698:     	mov	w0, #4
2bd60c69c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c6a0:     	cbz	w22, 0x2bd60c840 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x424>
2bd60c6a4:     	mov	x22, x20
2bd60c6a8:     	mov	x23, x19
2bd60c6ac:     	stp	x23, x22, [sp, #48]
2bd60c6b0:     	adrp	x24, #1597440
2bd60c6b4:     	add	x24, x24, #2777
2bd60c6b8:     	mov	w25, #323
2bd60c6bc:     	stp	x25, x24, [sp, #32]
2bd60c6c0:     	adrp	x26, #1884160
2bd60c6c4:     	add	x26, x26, #452
2bd60c6c8:     	stp	x0, x26, [sp, #16]
2bd60c6cc:     	mov	w27, #40
2bd60c6d0:     	adrp	x0, #1884160
2bd60c6d4:     	add	x0, x0, #504
2bd60c6d8:     	stp	x21, x27, [sp]
2bd60c6dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60c6e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c6e4:     	mov	x21, x0
2bd60c6e8:     	mov	w0, #4
2bd60c6ec:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c6f0:     	stp	x23, x22, [sp, #48]
2bd60c6f4:     	stp	x25, x24, [sp, #32]
2bd60c6f8:     	stp	x0, x26, [sp, #16]
2bd60c6fc:     	adrp	x1, #1884160
2bd60c700:     	add	x1, x1, #557
2bd60c704:     	stp	x21, x27, [sp]
2bd60c708:     	mov	w0, #3
2bd60c70c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c710:     	b	0x2bd60c880 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x464>
2bd60c714:     	mov	x0, x25
2bd60c718:     	mov	x1, x19
2bd60c71c:     	bl	0x2bd60bfac <__ZN7AVE_DAL8UCCreateEj>
2bd60c720:     	cbz	w0, 0x2bd60c888 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x46c>
2bd60c724:     	mov	x21, x0
2bd60c728:     	mov	w0, #40
2bd60c72c:     	mov	w1, #4
2bd60c730:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c734:     	cbz	w0, 0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c738:     	mov	w0, #40
2bd60c73c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c740:     	mov	x28, x0
2bd60c744:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c748:     	mov	x27, x0
2bd60c74c:     	mov	w0, #4
2bd60c750:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c754:     	cbz	w28, 0x2bd60c980 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x564>
2bd60c758:     	mov	x28, x20
2bd60c75c:     	mov	x20, x21
2bd60c760:     	mov	x24, x19
2bd60c764:     	stp	x24, x20, [sp, #48]
2bd60c768:     	adrp	x8, #1597440
2bd60c76c:     	add	x8, x8, #3586
2bd60c770:     	mov	w9, #341
2bd60c774:     	stp	x9, x8, [sp, #32]
2bd60c778:     	adrp	x26, #1884160
2bd60c77c:     	add	x26, x26, #452
2bd60c780:     	stp	x0, x26, [sp, #16]
2bd60c784:     	mov	w8, #40
2bd60c788:     	adrp	x0, #1884160
2bd60c78c:     	add	x0, x0, #716
2bd60c790:     	stp	x27, x8, [sp]
2bd60c794:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60c798:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c79c:     	mov	x27, x0
2bd60c7a0:     	mov	w0, #4
2bd60c7a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c7a8:     	stp	x24, x20, [sp, #48]
2bd60c7ac:     	mov	x20, x28
2bd60c7b0:     	mov	x24, #26599
2bd60c7b4:     	movk	x24, #36642, lsl #16
2bd60c7b8:     	movk	x24, #3136, lsl #32
2bd60c7bc:     	movk	x24, #262, lsl #48
2bd60c7c0:     	adrp	x8, #1597440
2bd60c7c4:     	add	x9, x8, #3586
2bd60c7c8:     	mov	w8, #341
2bd60c7cc:     	stp	x8, x9, [sp, #32]
2bd60c7d0:     	stp	x0, x26, [sp, #16]
2bd60c7d4:     	mov	x26, #8749
2bd60c7d8:     	movk	x26, #6632, lsl #16
2bd60c7dc:     	movk	x26, #3136, lsl #32
2bd60c7e0:     	movk	x26, #266, lsl #48
2bd60c7e4:     	adrp	x1, #1884160
2bd60c7e8:     	add	x1, x1, #772
2bd60c7ec:     	mov	w8, #40
2bd60c7f0:     	stp	x27, x8, [sp]
2bd60c7f4:     	mov	w0, #3
2bd60c7f8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c7fc:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c800:     	mov	x8, x21
2bd60c804:     	str	x8, [sp, #48]
2bd60c808:     	adrp	x8, #1597440
2bd60c80c:     	add	x8, x8, #3586
2bd60c810:     	mov	w9, #337
2bd60c814:     	stp	x9, x8, [sp, #32]
2bd60c818:     	adrp	x8, #1884160
2bd60c81c:     	add	x8, x8, #452
2bd60c820:     	stp	x0, x8, [sp, #16]
2bd60c824:     	mov	w8, #40
2bd60c828:     	adrp	x1, #1884160
2bd60c82c:     	add	x1, x1, #663
2bd60c830:     	stp	x27, x8, [sp]
2bd60c834:     	mov	w0, #3
2bd60c838:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c83c:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c840:     	mov	x8, x20
2bd60c844:     	mov	x9, x19
2bd60c848:     	stp	x9, x8, [sp, #48]
2bd60c84c:     	adrp	x8, #1597440
2bd60c850:     	add	x8, x8, #2777
2bd60c854:     	mov	w9, #323
2bd60c858:     	stp	x9, x8, [sp, #32]
2bd60c85c:     	adrp	x8, #1884160
2bd60c860:     	add	x8, x8, #452
2bd60c864:     	stp	x0, x8, [sp, #16]
2bd60c868:     	mov	w8, #40
2bd60c86c:     	adrp	x1, #1884160
2bd60c870:     	add	x1, x1, #557
2bd60c874:     	stp	x21, x8, [sp]
2bd60c878:     	mov	w0, #3
2bd60c87c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c880:     	mov	w21, #-1003
2bd60c884:     	b	0x2bd60cbc8 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x7ac>
2bd60c888:     	mov	w8, #35200
2bd60c88c:     	movk	w8, #1800, lsl #16
2bd60c890:     	str	x8, [sp, #176]
2bd60c894:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c898:     	str	x0, [sp, #184]
2bd60c89c:     	str	w20, [sp, #2040]
2bd60c8a0:     	add	x1, sp, #152
2bd60c8a4:     	add	x2, sp, #96
2bd60c8a8:     	mov	x0, x25
2bd60c8ac:     	bl	0x2bd60f94c <__ZN7AVE_DAL6UCOpenEP20S_AVE_UCInParam_OpenP21S_AVE_UCOutParam_Open>
2bd60c8b0:     	mov	x21, x0
2bd60c8b4:     	cbz	w0, 0x2bd60c9c4 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x5a8>
2bd60c8b8:     	mov	w0, #40
2bd60c8bc:     	mov	w1, #4
2bd60c8c0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c8c4:     	cbz	w0, 0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c8c8:     	mov	w0, #40
2bd60c8cc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c8d0:     	mov	x28, x0
2bd60c8d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c8d8:     	mov	x27, x0
2bd60c8dc:     	mov	w0, #4
2bd60c8e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c8e4:     	mov	x8, x21
2bd60c8e8:     	cbz	w28, 0x2bd60cac8 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x6ac>
2bd60c8ec:     	str	x8, [sp, #64]
2bd60c8f0:     	mov	x8, x20
2bd60c8f4:     	mov	x9, x19
2bd60c8f8:     	stp	x9, x8, [sp, #48]
2bd60c8fc:     	adrp	x9, #1597440
2bd60c900:     	add	x9, x9, #3586
2bd60c904:     	mov	w8, #351
2bd60c908:     	stp	x8, x9, [sp, #32]
2bd60c90c:     	adrp	x28, #1884160
2bd60c910:     	add	x28, x28, #452
2bd60c914:     	stp	x0, x28, [sp, #16]
2bd60c918:     	mov	w8, #40
2bd60c91c:     	adrp	x0, #1884160
2bd60c920:     	add	x0, x0, #827
2bd60c924:     	stp	x27, x8, [sp]
2bd60c928:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60c92c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60c930:     	mov	x27, x0
2bd60c934:     	mov	w0, #4
2bd60c938:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60c93c:     	mov	x8, x21
2bd60c940:     	str	x8, [sp, #64]
2bd60c944:     	mov	x8, x20
2bd60c948:     	mov	x9, x19
2bd60c94c:     	stp	x9, x8, [sp, #48]
2bd60c950:     	mov	w8, #351
2bd60c954:     	adrp	x9, #1597440
2bd60c958:     	add	x9, x9, #3586
2bd60c95c:     	stp	x8, x9, [sp, #32]
2bd60c960:     	stp	x0, x28, [sp, #16]
2bd60c964:     	mov	w8, #40
2bd60c968:     	adrp	x1, #1884160
2bd60c96c:     	add	x1, x1, #886
2bd60c970:     	stp	x27, x8, [sp]
2bd60c974:     	mov	w0, #3
2bd60c978:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c97c:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c980:     	mov	x8, x21
2bd60c984:     	mov	x9, x19
2bd60c988:     	stp	x9, x8, [sp, #48]
2bd60c98c:     	adrp	x8, #1597440
2bd60c990:     	add	x8, x8, #3586
2bd60c994:     	mov	w9, #341
2bd60c998:     	stp	x9, x8, [sp, #32]
2bd60c99c:     	adrp	x8, #1884160
2bd60c9a0:     	add	x8, x8, #452
2bd60c9a4:     	stp	x0, x8, [sp, #16]
2bd60c9a8:     	mov	w8, #40
2bd60c9ac:     	adrp	x1, #1884160
2bd60c9b0:     	add	x1, x1, #772
2bd60c9b4:     	stp	x27, x8, [sp]
2bd60c9b8:     	mov	w0, #3
2bd60c9bc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60c9c0:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c9c4:     	ldr	w1, [sp, #128]
2bd60c9c8:     	ldr	x2, [sp, #136]
2bd60c9cc:     	ldr	w3, [sp, #144]
2bd60c9d0:     	mov	x0, x23
2bd60c9d4:     	bl	0x2bd612874 <__ZN11AVE_DevInfo4InitE12_E_AVE_DevIDyi>
2bd60c9d8:     	mov	x21, x0
2bd60c9dc:     	cbz	w0, 0x2bd60cb10 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x6f4>
2bd60c9e0:     	mov	w0, #40
2bd60c9e4:     	mov	w1, #4
2bd60c9e8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60c9ec:     	cbz	w0, 0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60c9f0:     	mov	w0, #40
2bd60c9f4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60c9f8:     	mov	x28, x0
2bd60c9fc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60ca00:     	mov	x27, x0
2bd60ca04:     	mov	w0, #4
2bd60ca08:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60ca0c:     	ldr	w8, [sp, #128]
2bd60ca10:     	ldr	x9, [sp, #136]
2bd60ca14:     	ldr	w10, [sp, #144]
2bd60ca18:     	mov	x11, x21
2bd60ca1c:     	cbz	w28, 0x2bd60cb50 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x734>
2bd60ca20:     	stp	x10, x11, [sp, #80]
2bd60ca24:     	stp	x8, x9, [sp, #64]
2bd60ca28:     	mov	x8, x20
2bd60ca2c:     	mov	x9, x19
2bd60ca30:     	stp	x9, x8, [sp, #48]
2bd60ca34:     	adrp	x9, #1597440
2bd60ca38:     	add	x9, x9, #3586
2bd60ca3c:     	mov	w8, #356
2bd60ca40:     	stp	x8, x9, [sp, #32]
2bd60ca44:     	adrp	x28, #1884160
2bd60ca48:     	add	x28, x28, #452
2bd60ca4c:     	stp	x0, x28, [sp, #16]
2bd60ca50:     	mov	w8, #40
2bd60ca54:     	adrp	x0, #1884160
2bd60ca58:     	add	x0, x0, #944
2bd60ca5c:     	stp	x27, x8, [sp]
2bd60ca60:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60ca64:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60ca68:     	mov	x27, x0
2bd60ca6c:     	mov	w0, #4
2bd60ca70:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60ca74:     	ldr	x8, [sp, #136]
2bd60ca78:     	mov	x9, x21
2bd60ca7c:     	ldr	w10, [sp, #128]
2bd60ca80:     	ldr	w11, [sp, #144]
2bd60ca84:     	stp	x11, x9, [sp, #80]
2bd60ca88:     	stp	x10, x8, [sp, #64]
2bd60ca8c:     	mov	x8, x20
2bd60ca90:     	mov	x9, x19
2bd60ca94:     	stp	x9, x8, [sp, #48]
2bd60ca98:     	mov	w8, #356
2bd60ca9c:     	adrp	x9, #1597440
2bd60caa0:     	add	x9, x9, #3586
2bd60caa4:     	stp	x8, x9, [sp, #32]
2bd60caa8:     	stp	x0, x28, [sp, #16]
2bd60caac:     	mov	w8, #40
2bd60cab0:     	adrp	x1, #1884160
2bd60cab4:     	add	x1, x1, #1027
2bd60cab8:     	stp	x27, x8, [sp]
2bd60cabc:     	mov	w0, #3
2bd60cac0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60cac4:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60cac8:     	str	x8, [sp, #64]
2bd60cacc:     	mov	x8, x20
2bd60cad0:     	mov	x9, x19
2bd60cad4:     	stp	x9, x8, [sp, #48]
2bd60cad8:     	adrp	x8, #1597440
2bd60cadc:     	add	x8, x8, #3586
2bd60cae0:     	mov	w9, #351
2bd60cae4:     	stp	x9, x8, [sp, #32]
2bd60cae8:     	adrp	x8, #1884160
2bd60caec:     	add	x8, x8, #452
2bd60caf0:     	stp	x0, x8, [sp, #16]
2bd60caf4:     	mov	w8, #40
2bd60caf8:     	adrp	x1, #1884160
2bd60cafc:     	add	x1, x1, #886
2bd60cb00:     	stp	x27, x8, [sp]
2bd60cb04:     	mov	w0, #3
2bd60cb08:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60cb0c:     	b	0x2bd60cb98 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x77c>
2bd60cb10:     	ldr	x8, [sp, #96]
2bd60cb14:     	str	x8, [x22]
2bd60cb18:     	ldr	w0, [sp, #128]
2bd60cb1c:     	str	w0, [x22, #12]
2bd60cb20:     	ldr	x8, [sp, #136]
2bd60cb24:     	str	x8, [x22, #16]
2bd60cb28:     	ldr	w8, [sp, #144]
2bd60cb2c:     	str	w8, [x22, #24]
2bd60cb30:     	bl	0x2bd5fbf04 <__Z14AVE_DevID2Type12_E_AVE_DevID>
2bd60cb34:     	mov	w21, #0
2bd60cb38:     	str	w0, [x22, #28]
2bd60cb3c:     	and	w8, w19, #0xf
2bd60cb40:     	str	w8, [x22, #8]
2bd60cb44:     	stp	x23, x25, [x22, #32]
2bd60cb48:     	str	x22, [x27]
2bd60cb4c:     	b	0x2bd60cbc8 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x7ac>
2bd60cb50:     	stp	x10, x11, [sp, #80]
2bd60cb54:     	stp	x8, x9, [sp, #64]
2bd60cb58:     	mov	x8, x20
2bd60cb5c:     	mov	x9, x19
2bd60cb60:     	stp	x9, x8, [sp, #48]
2bd60cb64:     	adrp	x8, #1597440
2bd60cb68:     	add	x8, x8, #3586
2bd60cb6c:     	mov	w9, #356
2bd60cb70:     	stp	x9, x8, [sp, #32]
2bd60cb74:     	adrp	x8, #1884160
2bd60cb78:     	add	x8, x8, #452
2bd60cb7c:     	stp	x0, x8, [sp, #16]
2bd60cb80:     	mov	w8, #40
2bd60cb84:     	adrp	x1, #1884160
2bd60cb88:     	add	x1, x1, #1027
2bd60cb8c:     	stp	x27, x8, [sp]
2bd60cb90:     	mov	w0, #3
2bd60cb94:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60cb98:     	mov	x0, x25
2bd60cb9c:     	bl	0x2bd63f928 <__ZN7AVE_DAL9UCDestroyEv>
2bd60cba0:     	mov	x0, x25
2bd60cba4:     	bl	0x2bd640114 <__ZN7AVE_DALD1Ev>
2bd60cba8:     	mov	x1, x26
2bd60cbac:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd60cbb0:     	mov	x0, x23
2bd60cbb4:     	bl	0x2bd63c634 <__ZN11AVE_DevInfoD1Ev>
2bd60cbb8:     	mov	x1, x24
2bd60cbbc:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd60cbc0:     	mov	x0, x22
2bd60cbc4:     	bl	0x2c00e6440 <_vsnprintf+0x2c00e6440>
2bd60cbc8:     	mov	w0, #40
2bd60cbcc:     	mov	w1, #6
2bd60cbd0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd60cbd4:     	cbz	w0, 0x2bd60cc9c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x880>
2bd60cbd8:     	mov	w0, #40
2bd60cbdc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd60cbe0:     	mov	x23, x0
2bd60cbe4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60cbe8:     	mov	x22, x0
2bd60cbec:     	mov	w0, #6
2bd60cbf0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60cbf4:     	mov	x8, x21
2bd60cbf8:     	cbz	w23, 0x2bd60cc6c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x850>
2bd60cbfc:     	str	x8, [sp, #48]
2bd60cc00:     	mov	x8, x20
2bd60cc04:     	mov	x9, x19
2bd60cc08:     	stp	x9, x8, [sp, #32]
2bd60cc0c:     	adrp	x23, #1884160
2bd60cc10:     	add	x23, x23, #452
2bd60cc14:     	stp	x0, x23, [sp, #16]
2bd60cc18:     	mov	w8, #40
2bd60cc1c:     	adrp	x0, #1884160
2bd60cc20:     	add	x0, x0, #1109
2bd60cc24:     	stp	x22, x8, [sp]
2bd60cc28:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd60cc2c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd60cc30:     	mov	x22, x0
2bd60cc34:     	mov	w0, #6
2bd60cc38:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd60cc3c:     	mov	x8, x21
2bd60cc40:     	str	x8, [sp, #48]
2bd60cc44:     	mov	x8, x20
2bd60cc48:     	stp	x19, x8, [sp, #32]
2bd60cc4c:     	stp	x0, x23, [sp, #16]
2bd60cc50:     	mov	w8, #40
2bd60cc54:     	adrp	x1, #1884160
2bd60cc58:     	add	x1, x1, #1145
2bd60cc5c:     	stp	x22, x8, [sp]
2bd60cc60:     	mov	w0, #3
2bd60cc64:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60cc68:     	b	0x2bd60cc9c <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x880>
2bd60cc6c:     	str	x8, [sp, #48]
2bd60cc70:     	mov	x8, x20
2bd60cc74:     	stp	x19, x8, [sp, #32]
2bd60cc78:     	adrp	x8, #1884160
2bd60cc7c:     	add	x8, x8, #452
2bd60cc80:     	stp	x0, x8, [sp, #16]
2bd60cc84:     	mov	w8, #40
2bd60cc88:     	adrp	x1, #1884160
2bd60cc8c:     	add	x1, x1, #1145
2bd60cc90:     	stp	x22, x8, [sp]
2bd60cc94:     	mov	w0, #3
2bd60cc98:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd60cc9c:     	ldur	x8, [x29, #-96]
2bd60cca0:     	adrp	x9, #179073024
2bd60cca4:     	ldr	x9, [x9, #3984]
2bd60cca8:     	ldr	x9, [x9]
2bd60ccac:     	cmp	x9, x8
2bd60ccb0:     	b.ne	0x2bd60ccd8 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x8bc>
2bd60ccb4:     	mov	x0, x21
2bd60ccb8:     	add	sp, sp, #2064
2bd60ccbc:     	ldp	x29, x30, [sp, #80]
2bd60ccc0:     	ldp	x20, x19, [sp, #64]
2bd60ccc4:     	ldp	x22, x21, [sp, #48]
2bd60ccc8:     	ldp	x24, x23, [sp, #32]
2bd60cccc:     	ldp	x26, x25, [sp, #16]
2bd60ccd0:     	ldp	x28, x27, [sp], #96
2bd60ccd4:     	<unknown>
2bd60ccd8:     	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
2bd60ccdc:     	mov	x19, x0
2bd60cce0:     	mov	x0, x25
2bd60cce4:     	mov	x1, x26
2bd60cce8:     	b	0x2bd60ccf8 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x8dc>
2bd60ccec:     	mov	x19, x0
2bd60ccf0:     	mov	x0, x23
2bd60ccf4:     	mov	x1, x24
2bd60ccf8:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd60ccfc:     	b	0x2bd60cd04 <__Z18AVE_USL_Drv_Createj14_E_AVE_EncTypePPv+0x8e8>
2bd60cd00:     	mov	x19, x0
2bd60cd04:     	mov	x0, x19
2bd60cd08:     	bl	0x2c00e6200 <_vsnprintf+0x2c00e6200>

