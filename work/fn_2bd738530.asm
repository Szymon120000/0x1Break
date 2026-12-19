00000002bd738530 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray>:
2bd738530:     	hint	#27
2bd738534:     	sub	sp, sp, #208
2bd738538:     	stp	x28, x27, [sp, #112]
2bd73853c:     	stp	x26, x25, [sp, #128]
2bd738540:     	stp	x24, x23, [sp, #144]
2bd738544:     	stp	x22, x21, [sp, #160]
2bd738548:     	stp	x20, x19, [sp, #176]
2bd73854c:     	stp	x29, x30, [sp, #192]
2bd738550:     	add	x29, sp, #192
2bd738554:     	mov	x21, x3
2bd738558:     	mov	x22, x2
2bd73855c:     	mov	x20, x1
2bd738560:     	mov	x19, x0
2bd738564:     	mov	w0, #19
2bd738568:     	mov	w1, #8
2bd73856c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd738570:     	cbz	w0, 0x2bd738640 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x110>
2bd738574:     	mov	w0, #19
2bd738578:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd73857c:     	mov	x24, x0
2bd738580:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738584:     	mov	x23, x0
2bd738588:     	mov	w0, #8
2bd73858c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd738590:     	ldr	x8, [x19]
2bd738594:     	cbz	w24, 0x2bd738600 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0xd0>
2bd738598:     	stp	x22, x21, [sp, #64]
2bd73859c:     	stp	x8, x20, [sp, #48]
2bd7385a0:     	adrp	x24, #524288
2bd7385a4:     	add	x24, x24, #2818
2bd7385a8:     	stp	x24, x19, [sp, #32]
2bd7385ac:     	adrp	x25, #528384
2bd7385b0:     	add	x25, x25, #398
2bd7385b4:     	stp	x0, x25, [sp, #16]
2bd7385b8:     	mov	w26, #19
2bd7385bc:     	adrp	x0, #524288
2bd7385c0:     	add	x0, x0, #2769
2bd7385c4:     	stp	x23, x26, [sp]
2bd7385c8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd7385cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7385d0:     	mov	x23, x0
2bd7385d4:     	mov	w0, #8
2bd7385d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7385dc:     	ldr	x8, [x19]
2bd7385e0:     	stp	x22, x21, [sp, #64]
2bd7385e4:     	stp	x8, x20, [sp, #48]
2bd7385e8:     	stp	x24, x19, [sp, #32]
2bd7385ec:     	stp	x0, x25, [sp, #16]
2bd7385f0:     	adrp	x1, #524288
2bd7385f4:     	add	x1, x1, #2827
2bd7385f8:     	str	x26, [sp, #8]
2bd7385fc:     	b	0x2bd738634 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x104>
2bd738600:     	mov	x9, x22
2bd738604:     	stp	x9, x21, [sp, #64]
2bd738608:     	stp	x8, x20, [sp, #48]
2bd73860c:     	adrp	x8, #524288
2bd738610:     	add	x8, x8, #2818
2bd738614:     	stp	x8, x19, [sp, #32]
2bd738618:     	adrp	x8, #528384
2bd73861c:     	add	x8, x8, #398
2bd738620:     	stp	x0, x8, [sp, #16]
2bd738624:     	mov	w8, #19
2bd738628:     	adrp	x1, #524288
2bd73862c:     	add	x1, x1, #2827
2bd738630:     	str	x8, [sp, #8]
2bd738634:     	str	x23, [sp]
2bd738638:     	mov	w0, #3
2bd73863c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd738640:     	mov	w25, #20
2bd738644:     	movk	w25, #11174, lsl #16
2bd738648:     	ldr	x1, [x19]
2bd73864c:     	mov	w0, #20
2bd738650:     	movk	w0, #11174, lsl #16
2bd738654:     	mov	w2, #3
2bd738658:     	mov	x3, #0
2bd73865c:     	mov	x4, #0
2bd738660:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd738664:     	ldr	x8, [x19, #40]
2bd738668:     	cbz	x8, 0x2bd73868c <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x15c>
2bd73866c:     	ldp	w3, w1, [x19, #16]
2bd738670:     	ldr	w2, [x19, #12]
2bd738674:     	mov	x0, x20
2bd738678:     	mov	x4, x22
2bd73867c:     	<unknown>
2bd738680:     	cbz	x0, 0x2bd738698 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x168>
2bd738684:     	mov	w23, #0
2bd738688:     	b	0x2bd7387ac <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x27c>
2bd73868c:     	mov	x0, #0
2bd738690:     	mov	w23, #-1002
2bd738694:     	b	0x2bd7387ac <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x27c>
2bd738698:     	mov	w0, #19
2bd73869c:     	mov	w1, #5
2bd7386a0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7386a4:     	cbz	w0, 0x2bd7387a4 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x274>
2bd7386a8:     	mov	w0, #19
2bd7386ac:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7386b0:     	mov	x24, x0
2bd7386b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7386b8:     	mov	x23, x0
2bd7386bc:     	mov	w0, #5
2bd7386c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7386c4:     	ldr	x8, [x19]
2bd7386c8:     	ldp	w11, w9, [x19, #16]
2bd7386cc:     	ldr	w10, [x19, #12]
2bd7386d0:     	cbz	w24, 0x2bd73875c <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x22c>
2bd7386d4:     	mov	x24, x22
2bd7386d8:     	stp	x11, x24, [sp, #88]
2bd7386dc:     	stp	x9, x10, [sp, #72]
2bd7386e0:     	stp	x8, x20, [sp, #56]
2bd7386e4:     	mov	w8, #222
2bd7386e8:     	adrp	x27, #524288
2bd7386ec:     	add	x27, x27, #2818
2bd7386f0:     	stp	x8, x19, [sp, #40]
2bd7386f4:     	adrp	x28, #528384
2bd7386f8:     	add	x28, x28, #398
2bd7386fc:     	stp	x28, x27, [sp, #24]
2bd738700:     	str	x0, [sp, #16]
2bd738704:     	mov	w26, #19
2bd738708:     	adrp	x0, #524288
2bd73870c:     	add	x0, x0, #2875
2bd738710:     	stp	x23, x26, [sp]
2bd738714:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd738718:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd73871c:     	mov	x23, x0
2bd738720:     	mov	w0, #5
2bd738724:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd738728:     	ldr	x8, [x19]
2bd73872c:     	ldp	w11, w9, [x19, #16]
2bd738730:     	ldr	w10, [x19, #12]
2bd738734:     	stp	x11, x24, [sp, #88]
2bd738738:     	stp	x9, x10, [sp, #72]
2bd73873c:     	stp	x8, x20, [sp, #56]
2bd738740:     	mov	w8, #222
2bd738744:     	stp	x8, x19, [sp, #40]
2bd738748:     	stp	x28, x27, [sp, #24]
2bd73874c:     	stp	x26, x0, [sp, #8]
2bd738750:     	adrp	x1, #524288
2bd738754:     	add	x1, x1, #2948
2bd738758:     	b	0x2bd738798 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x268>
2bd73875c:     	mov	x12, x22
2bd738760:     	stp	x11, x12, [sp, #88]
2bd738764:     	stp	x9, x10, [sp, #72]
2bd738768:     	stp	x8, x20, [sp, #56]
2bd73876c:     	mov	w8, #222
2bd738770:     	adrp	x9, #524288
2bd738774:     	add	x9, x9, #2818
2bd738778:     	stp	x8, x19, [sp, #40]
2bd73877c:     	adrp	x8, #528384
2bd738780:     	add	x8, x8, #398
2bd738784:     	stp	x8, x9, [sp, #24]
2bd738788:     	mov	w8, #19
2bd73878c:     	adrp	x1, #524288
2bd738790:     	add	x1, x1, #2948
2bd738794:     	stp	x8, x0, [sp, #8]
2bd738798:     	str	x23, [sp]
2bd73879c:     	mov	w0, #3
2bd7387a0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7387a4:     	mov	x0, #0
2bd7387a8:     	mov	w23, #-1003
2bd7387ac:     	str	x0, [x21]
2bd7387b0:     	ldr	x1, [x19]
2bd7387b4:     	sxtw	x4, w23
2bd7387b8:     	add	w0, w25, #4
2bd7387bc:     	mov	w2, #3
2bd7387c0:     	mov	x3, #0
2bd7387c4:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd7387c8:     	mov	w0, #19
2bd7387cc:     	mov	w1, #8
2bd7387d0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7387d4:     	cbz	w0, 0x2bd7388b8 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x388>
2bd7387d8:     	mov	w0, #19
2bd7387dc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7387e0:     	mov	x25, x0
2bd7387e4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7387e8:     	mov	x24, x0
2bd7387ec:     	mov	w0, #8
2bd7387f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7387f4:     	ldr	x8, [x19]
2bd7387f8:     	cbz	w25, 0x2bd738878 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x348>
2bd7387fc:     	mov	x25, x23
2bd738800:     	stp	x21, x25, [sp, #72]
2bd738804:     	mov	x26, x22
2bd738808:     	stp	x20, x26, [sp, #56]
2bd73880c:     	stp	x19, x8, [sp, #40]
2bd738810:     	adrp	x27, #524288
2bd738814:     	add	x27, x27, #2818
2bd738818:     	adrp	x28, #528384
2bd73881c:     	add	x28, x28, #398
2bd738820:     	stp	x28, x27, [sp, #24]
2bd738824:     	str	x0, [sp, #16]
2bd738828:     	mov	w8, #19
2bd73882c:     	adrp	x0, #524288
2bd738830:     	add	x0, x0, #3020
2bd738834:     	stp	x24, x8, [sp]
2bd738838:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd73883c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd738840:     	mov	x22, x0
2bd738844:     	mov	w0, #8
2bd738848:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd73884c:     	ldr	x8, [x19]
2bd738850:     	stp	x21, x25, [sp, #72]
2bd738854:     	stp	x20, x26, [sp, #56]
2bd738858:     	stp	x19, x8, [sp, #40]
2bd73885c:     	stp	x28, x27, [sp, #24]
2bd738860:     	adrp	x1, #524288
2bd738864:     	add	x1, x1, #3071
2bd738868:     	mov	w8, #19
2bd73886c:     	stp	x8, x0, [sp, #8]
2bd738870:     	str	x22, [sp]
2bd738874:     	b	0x2bd7388b0 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray+0x380>
2bd738878:     	mov	x9, x23
2bd73887c:     	stp	x21, x9, [sp, #72]
2bd738880:     	stp	x20, x22, [sp, #56]
2bd738884:     	stp	x19, x8, [sp, #40]
2bd738888:     	adrp	x8, #524288
2bd73888c:     	add	x9, x8, #2818
2bd738890:     	adrp	x8, #528384
2bd738894:     	add	x8, x8, #398
2bd738898:     	stp	x8, x9, [sp, #24]
2bd73889c:     	mov	w8, #19
2bd7388a0:     	adrp	x1, #524288
2bd7388a4:     	add	x1, x1, #3071
2bd7388a8:     	stp	x8, x0, [sp, #8]
2bd7388ac:     	str	x24, [sp]
2bd7388b0:     	mov	w0, #3
2bd7388b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7388b8:     	mov	x0, x23
2bd7388bc:     	ldp	x29, x30, [sp, #192]
2bd7388c0:     	ldp	x20, x19, [sp, #176]
2bd7388c4:     	ldp	x22, x21, [sp, #160]
2bd7388c8:     	ldp	x24, x23, [sp, #144]
2bd7388cc:     	ldp	x26, x25, [sp, #128]
2bd7388d0:     	ldp	x28, x27, [sp, #112]
2bd7388d4:     	add	sp, sp, #208
2bd7388d8:     	<unknown>

