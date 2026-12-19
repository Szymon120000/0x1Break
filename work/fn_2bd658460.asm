00000002bd658460 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>:
2bd658460:     	hint	#27
2bd658464:     	sub	sp, sp, #192
2bd658468:     	stp	x28, x27, [sp, #96]
2bd65846c:     	stp	x26, x25, [sp, #112]
2bd658470:     	stp	x24, x23, [sp, #128]
2bd658474:     	stp	x22, x21, [sp, #144]
2bd658478:     	stp	x20, x19, [sp, #160]
2bd65847c:     	stp	x29, x30, [sp, #176]
2bd658480:     	add	x29, sp, #176
2bd658484:     	mov	x21, x2
2bd658488:     	mov	x20, x1
2bd65848c:     	mov	x19, x0
2bd658490:     	mov	w0, #36
2bd658494:     	mov	w1, #6
2bd658498:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65849c:     	cbz	w0, 0x2bd658570 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x110>
2bd6584a0:     	mov	w0, #36
2bd6584a4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6584a8:     	mov	x23, x0
2bd6584ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6584b0:     	mov	x22, x0
2bd6584b4:     	mov	w0, #6
2bd6584b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6584bc:     	ldr	x8, [x19]
2bd6584c0:     	ldr	x9, [x19, #40]
2bd6584c4:     	cbz	w23, 0x2bd658534 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0xd4>
2bd6584c8:     	stp	x20, x21, [sp, #64]
2bd6584cc:     	stp	x8, x9, [sp, #48]
2bd6584d0:     	adrp	x23, #1466368
2bd6584d4:     	add	x23, x23, #2324
2bd6584d8:     	stp	x23, x19, [sp, #32]
2bd6584dc:     	adrp	x24, #1470464
2bd6584e0:     	add	x24, x24, #2408
2bd6584e4:     	stp	x0, x24, [sp, #16]
2bd6584e8:     	mov	w25, #36
2bd6584ec:     	adrp	x0, #1466368
2bd6584f0:     	add	x0, x0, #943
2bd6584f4:     	stp	x22, x25, [sp]
2bd6584f8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6584fc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658500:     	mov	x22, x0
2bd658504:     	mov	w0, #6
2bd658508:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65850c:     	ldr	x8, [x19]
2bd658510:     	ldr	x9, [x19, #40]
2bd658514:     	stp	x20, x21, [sp, #64]
2bd658518:     	stp	x8, x9, [sp, #48]
2bd65851c:     	stp	x23, x19, [sp, #32]
2bd658520:     	stp	x0, x24, [sp, #16]
2bd658524:     	adrp	x1, #1466368
2bd658528:     	add	x1, x1, #990
2bd65852c:     	str	x25, [sp, #8]
2bd658530:     	b	0x2bd658564 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x104>
2bd658534:     	stp	x20, x21, [sp, #64]
2bd658538:     	stp	x8, x9, [sp, #48]
2bd65853c:     	adrp	x8, #1466368
2bd658540:     	add	x8, x8, #2324
2bd658544:     	stp	x8, x19, [sp, #32]
2bd658548:     	adrp	x8, #1470464
2bd65854c:     	add	x8, x8, #2408
2bd658550:     	stp	x0, x8, [sp, #16]
2bd658554:     	mov	w8, #36
2bd658558:     	adrp	x1, #1466368
2bd65855c:     	add	x1, x1, #990
2bd658560:     	str	x8, [sp, #8]
2bd658564:     	str	x22, [sp]
2bd658568:     	mov	w0, #3
2bd65856c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658570:     	cbz	x20, 0x2bd658664 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x204>
2bd658574:     	cbz	x21, 0x2bd658664 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x204>
2bd658578:     	ldr	x0, [x19, #24]
2bd65857c:     	bl	0x2bd656b10 <__ZN12AVE_USurface5GetIDEv>
2bd658580:     	str	w0, [x20, #40]
2bd658584:     	ldr	x0, [x19, #40]
2bd658588:     	mov	x1, x20
2bd65858c:     	mov	x2, x21
2bd658590:     	bl	0x2bd658e94 <__Z12AVE_UC_StartPvP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start>
2bd658594:     	mov	x22, x0
2bd658598:     	cbz	w0, 0x2bd658724 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2c4>
2bd65859c:     	mov	w23, #4
2bd6585a0:     	mov	w0, #36
2bd6585a4:     	mov	w1, #4
2bd6585a8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6585ac:     	cbz	w0, 0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd6585b0:     	mov	w0, #36
2bd6585b4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6585b8:     	mov	x24, x0
2bd6585bc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6585c0:     	mov	x23, x0
2bd6585c4:     	mov	w0, #4
2bd6585c8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6585cc:     	ldr	x8, [x19]
2bd6585d0:     	cbz	w24, 0x2bd658890 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x430>
2bd6585d4:     	stp	x21, x22, [sp, #80]
2bd6585d8:     	adrp	x9, #1286144
2bd6585dc:     	add	x9, x9, #3586
2bd6585e0:     	stp	x8, x20, [sp, #64]
2bd6585e4:     	stp	x9, x19, [sp, #48]
2bd6585e8:     	mov	w26, #834
2bd6585ec:     	adrp	x27, #1466368
2bd6585f0:     	add	x27, x27, #2324
2bd6585f4:     	stp	x27, x26, [sp, #32]
2bd6585f8:     	adrp	x28, #1470464
2bd6585fc:     	add	x28, x28, #2408
2bd658600:     	stp	x0, x28, [sp, #16]
2bd658604:     	mov	w25, #36
2bd658608:     	adrp	x0, #1466368
2bd65860c:     	add	x0, x0, #2332
2bd658610:     	stp	x23, x25, [sp]
2bd658614:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd658618:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65861c:     	mov	x24, x0
2bd658620:     	mov	w23, #4
2bd658624:     	mov	w0, #4
2bd658628:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65862c:     	ldr	x8, [x19]
2bd658630:     	stp	x21, x22, [sp, #80]
2bd658634:     	stp	x8, x20, [sp, #64]
2bd658638:     	adrp	x8, #1286144
2bd65863c:     	add	x8, x8, #3586
2bd658640:     	stp	x8, x19, [sp, #48]
2bd658644:     	stp	x27, x26, [sp, #32]
2bd658648:     	stp	x0, x28, [sp, #16]
2bd65864c:     	adrp	x1, #1466368
2bd658650:     	add	x1, x1, #2395
2bd658654:     	stp	x24, x25, [sp]
2bd658658:     	mov	w0, #3
2bd65865c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658660:     	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd658664:     	mov	w23, #4
2bd658668:     	mov	w0, #36
2bd65866c:     	mov	w1, #4
2bd658670:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd658674:     	cbz	w0, 0x2bd65877c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x31c>
2bd658678:     	mov	w0, #36
2bd65867c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658680:     	mov	x23, x0
2bd658684:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd658688:     	mov	x22, x0
2bd65868c:     	mov	w0, #4
2bd658690:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658694:     	ldr	x8, [x19]
2bd658698:     	cbz	w23, 0x2bd658730 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x2d0>
2bd65869c:     	stp	x20, x21, [sp, #72]
2bd6586a0:     	adrp	x24, #1466368
2bd6586a4:     	add	x24, x24, #1869
2bd6586a8:     	stp	x19, x8, [sp, #56]
2bd6586ac:     	mov	w25, #827
2bd6586b0:     	adrp	x26, #1466368
2bd6586b4:     	add	x26, x26, #2324
2bd6586b8:     	stp	x25, x24, [sp, #40]
2bd6586bc:     	adrp	x27, #1470464
2bd6586c0:     	add	x27, x27, #2408
2bd6586c4:     	stp	x27, x26, [sp, #24]
2bd6586c8:     	str	x0, [sp, #16]
2bd6586cc:     	mov	w28, #36
2bd6586d0:     	adrp	x0, #1466368
2bd6586d4:     	add	x0, x0, #499
2bd6586d8:     	stp	x22, x28, [sp]
2bd6586dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6586e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6586e4:     	mov	x22, x0
2bd6586e8:     	mov	w23, #4
2bd6586ec:     	mov	w0, #4
2bd6586f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6586f4:     	ldr	x8, [x19]
2bd6586f8:     	stp	x20, x21, [sp, #72]
2bd6586fc:     	stp	x19, x8, [sp, #56]
2bd658700:     	stp	x25, x24, [sp, #40]
2bd658704:     	stp	x27, x26, [sp, #24]
2bd658708:     	stp	x28, x0, [sp, #8]
2bd65870c:     	adrp	x1, #1466368
2bd658710:     	add	x1, x1, #577
2bd658714:     	str	x22, [sp]
2bd658718:     	mov	w0, #3
2bd65871c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658720:     	b	0x2bd65877c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x31c>
2bd658724:     	str	wzr, [x20, #40]
2bd658728:     	mov	w23, #6
2bd65872c:     	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>
2bd658730:     	stp	x20, x21, [sp, #72]
2bd658734:     	stp	x19, x8, [sp, #56]
2bd658738:     	adrp	x8, #1466368
2bd65873c:     	add	x10, x8, #1869
2bd658740:     	mov	w8, #827
2bd658744:     	adrp	x9, #1466368
2bd658748:     	add	x9, x9, #2324
2bd65874c:     	stp	x8, x10, [sp, #40]
2bd658750:     	adrp	x8, #1470464
2bd658754:     	add	x8, x8, #2408
2bd658758:     	stp	x8, x9, [sp, #24]
2bd65875c:     	mov	w8, #36
2bd658760:     	adrp	x1, #1466368
2bd658764:     	add	x1, x1, #577
2bd658768:     	stp	x8, x0, [sp, #8]
2bd65876c:     	str	x22, [sp]
2bd658770:     	mov	w0, #3
2bd658774:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd658778:     	mov	w23, #4
2bd65877c:     	mov	w22, #-1001
2bd658780:     	mov	w0, #36
2bd658784:     	mov	x1, x23
2bd658788:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65878c:     	cbz	w0, 0x2bd65886c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x40c>
2bd658790:     	mov	w0, #36
2bd658794:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd658798:     	mov	x25, x0
2bd65879c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6587a0:     	mov	x24, x0
2bd6587a4:     	mov	x0, x23
2bd6587a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6587ac:     	ldr	x8, [x19]
2bd6587b0:     	ldr	x9, [x19, #40]
2bd6587b4:     	cbz	w25, 0x2bd65882c <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x3cc>
2bd6587b8:     	mov	x25, x22
2bd6587bc:     	stp	x21, x25, [sp, #72]
2bd6587c0:     	stp	x9, x20, [sp, #56]
2bd6587c4:     	stp	x19, x8, [sp, #40]
2bd6587c8:     	adrp	x26, #1466368
2bd6587cc:     	add	x26, x26, #2324
2bd6587d0:     	adrp	x27, #1470464
2bd6587d4:     	add	x27, x27, #2408
2bd6587d8:     	stp	x27, x26, [sp, #24]
2bd6587dc:     	str	x0, [sp, #16]
2bd6587e0:     	mov	w28, #36
2bd6587e4:     	adrp	x0, #1466368
2bd6587e8:     	add	x0, x0, #1193
2bd6587ec:     	stp	x24, x28, [sp]
2bd6587f0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6587f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6587f8:     	mov	x24, x0
2bd6587fc:     	mov	x0, x23
2bd658800:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd658804:     	ldr	x8, [x19]
2bd658808:     	ldr	x9, [x19, #40]
2bd65880c:     	stp	x21, x25, [sp, #72]
2bd658810:     	stp	x9, x20, [sp, #56]
2bd658814:     	stp	x19, x8, [sp, #40]
2bd658818:     	stp	x27, x26, [sp, #24]
2bd65881c:     	stp	x28, x0, [sp, #8]
2bd658820:     	adrp	x1, #1466368
2bd658824:     	add	x1, x1, #1242
2bd658828:     	b	0x2bd658860 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x400>
2bd65882c:     	mov	x10, x22
2bd658830:     	stp	x21, x10, [sp, #72]
2bd658834:     	stp	x9, x20, [sp, #56]
2bd658838:     	stp	x19, x8, [sp, #40]
2bd65883c:     	adrp	x8, #1466368
2bd658840:     	add	x9, x8, #2324
2bd658844:     	adrp	x8, #1470464
2bd658848:     	add	x8, x8, #2408
2bd65884c:     	stp	x8, x9, [sp, #24]
2bd658850:     	mov	w8, #36
2bd658854:     	adrp	x1, #1466368
2bd658858:     	add	x1, x1, #1242
2bd65885c:     	stp	x8, x0, [sp, #8]
2bd658860:     	str	x24, [sp]
2bd658864:     	mov	w0, #3
2bd658868:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65886c:     	mov	x0, x22
2bd658870:     	ldp	x29, x30, [sp, #176]
2bd658874:     	ldp	x20, x19, [sp, #160]
2bd658878:     	ldp	x22, x21, [sp, #144]
2bd65887c:     	ldp	x24, x23, [sp, #128]
2bd658880:     	ldp	x26, x25, [sp, #112]
2bd658884:     	ldp	x28, x27, [sp, #96]
2bd658888:     	add	sp, sp, #192
2bd65888c:     	<unknown>
2bd658890:     	mov	x9, x22
2bd658894:     	stp	x21, x9, [sp, #80]
2bd658898:     	stp	x8, x20, [sp, #64]
2bd65889c:     	adrp	x8, #1286144
2bd6588a0:     	add	x8, x8, #3586
2bd6588a4:     	stp	x8, x19, [sp, #48]
2bd6588a8:     	mov	w8, #834
2bd6588ac:     	adrp	x9, #1466368
2bd6588b0:     	add	x9, x9, #2324
2bd6588b4:     	stp	x9, x8, [sp, #32]
2bd6588b8:     	adrp	x8, #1470464
2bd6588bc:     	add	x8, x8, #2408
2bd6588c0:     	stp	x0, x8, [sp, #16]
2bd6588c4:     	mov	w8, #36
2bd6588c8:     	adrp	x1, #1466368
2bd6588cc:     	add	x1, x1, #2395
2bd6588d0:     	stp	x23, x8, [sp]
2bd6588d4:     	mov	w0, #3
2bd6588d8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6588dc:     	mov	w23, #4
2bd6588e0:     	b	0x2bd658780 <__ZN7AVE_DAL7UCStartEP21S_AVE_UCInParam_StartP22S_AVE_UCOutParam_Start+0x320>

